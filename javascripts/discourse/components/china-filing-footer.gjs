import Component from "@glimmer/component";
import { settings, themePrefix } from "virtual:theme";
import { i18n } from "discourse-i18n";

const policeBadgeUrl = settings.theme_uploads?.["police-badge"];

function safeHttpUrl(value) {
  try {
    const url = new URL(value);
    return ["http:", "https:"].includes(url.protocol) ? url.href : null;
  } catch {
    return null;
  }
}

export default class ChinaFilingFooter extends Component {
  get hasIcp() {
    return settings.show_icp_filing && settings.icp_number;
  }

  get hasPolice() {
    return settings.show_police_filing && settings.police_number;
  }

  get hasCopyright() {
    return settings.show_copyright && settings.copyright_text;
  }

  get hasAny() {
    return this.hasIcp || this.hasPolice || this.hasCopyright;
  }

  get icpUrl() {
    return safeHttpUrl(settings.icp_url);
  }

  get policeUrl() {
    return safeHttpUrl(settings.police_url);
  }

  get policeBadgeUrl() {
    return settings.show_police_badge ? policeBadgeUrl : null;
  }

  <template>
    {{#if @outletArgs.showFooter}}
      {{#if this.hasAny}}
        <footer
          aria-label={{i18n (themePrefix "filing_information")}}
          class="china-filing-footer"
          ...attributes
        >
          {{#if this.hasCopyright}}
            <span class="china-filing-footer__item">
              {{settings.copyright_text}}
            </span>
          {{/if}}

          {{#if this.hasIcp}}
            {{#if this.icpUrl}}
              <a
                class="china-filing-footer__link"
                href={{this.icpUrl}}
                rel="noopener noreferrer"
                target="_blank"
              >
                {{i18n (themePrefix "icp_filing")}}
                {{settings.icp_number}}
              </a>
            {{else}}
              <span class="china-filing-footer__item">
                {{i18n (themePrefix "icp_filing")}}
                {{settings.icp_number}}
              </span>
            {{/if}}
          {{/if}}

          {{#if this.hasPolice}}
            {{#if this.policeUrl}}
              <a
                class="china-filing-footer__link"
                href={{this.policeUrl}}
                rel="noopener noreferrer"
                target="_blank"
              >
                {{#if this.policeBadgeUrl}}
                  <img
                    alt=""
                    class="china-filing-footer__badge"
                    src={{this.policeBadgeUrl}}
                  />
                {{/if}}
                {{i18n (themePrefix "police_filing")}}
                {{settings.police_number}}
              </a>
            {{else}}
              <span class="china-filing-footer__item">
                {{#if this.policeBadgeUrl}}
                  <img
                    alt=""
                    class="china-filing-footer__badge"
                    src={{this.policeBadgeUrl}}
                  />
                {{/if}}
                {{i18n (themePrefix "police_filing")}}
                {{settings.police_number}}
              </span>
            {{/if}}
          {{/if}}
        </footer>
      {{/if}}
    {{/if}}
  </template>
}
