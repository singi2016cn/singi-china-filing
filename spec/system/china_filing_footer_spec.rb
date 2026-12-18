# frozen_string_literal: true

RSpec.describe "China filing footer" do
  let!(:theme_component) { upload_theme_component }

  before do
    theme_component.update_setting(:icp_number, "京ICP备12345678号")
    theme_component.update_setting(:police_number, "京公网安备 11000002000088号")
    theme_component.update_setting(
      :police_url,
      "http://www.beian.gov.cn/portal/registerSystemInfo?recordcode=31011002002436",
    )
    theme_component.update_setting(:show_copyright, true)
    theme_component.update_setting(:copyright_text, "版权所有")
    theme_component.save!
  end

  it "displays filing information on the latest route" do
    visit("/latest")

    expect(page.current_url).not_to include("preview_theme_id")
    expect(page).to have_css(".china-filing-footer")
    expect(page).to have_css(
      ".china-filing-footer__link[href='https://beian.miit.gov.cn/']",
      text: "京ICP备12345678号",
    )
    expect(page).to have_css(
      ".china-filing-footer__link[href='http://www.beian.gov.cn/portal/registerSystemInfo?recordcode=31011002002436']",
      text: "京公网安备 11000002000088号",
    )
    police_link =
      page.find(
        ".china-filing-footer__link[href='http://www.beian.gov.cn/portal/registerSystemInfo?recordcode=31011002002436']",
      )
    expect(police_link.text.strip).to eq("京公网安备 11000002000088号")
    expect(page.evaluate_script(<<~JS)).to eq(true)
        (() => {
          const footer = document.querySelector(".china-filing-footer");
          const link = document.querySelector(
            ".china-filing-footer__link[href='http://www.beian.gov.cn/portal/registerSystemInfo?recordcode=31011002002436']",
          );
          return getComputedStyle(link).color === getComputedStyle(footer).color;
        })()
      JS
    police_link.hover
    expect(page.evaluate_script(<<~JS)).to eq("underline")
        (() => {
          const link = document.querySelector(
            ".china-filing-footer__link[href='http://www.beian.gov.cn/portal/registerSystemInfo?recordcode=31011002002436']",
          );
          return getComputedStyle(link).textDecorationLine;
        })()
      JS
    expect(page).to have_css(".china-filing-footer__item", text: "版权所有")
    expect(page).to have_css(".china-filing-footer__badge[src]")
    expect(page.evaluate_script(<<~JS)).to eq(true)
          (() => {
            const badge = document.querySelector(".china-filing-footer__badge");
            return badge?.complete && badge.naturalWidth > 0;
          })()
        JS
  end

  it "hides the police badge when disabled" do
    theme_component.update_setting(:show_police_badge, false)
    theme_component.save!

    visit("/latest")

    expect(page).to have_css(".china-filing-footer")
    expect(page).not_to have_css(".china-filing-footer__badge")
  end
end
