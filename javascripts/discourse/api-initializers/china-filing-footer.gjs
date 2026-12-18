import { apiInitializer } from "discourse/lib/api";
import ChinaFilingFooter from "../components/china-filing-footer.gjs";

export default apiInitializer((api) => {
  api.renderInOutlet("below-footer", ChinaFilingFooter);
});
