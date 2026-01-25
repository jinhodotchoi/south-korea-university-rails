import { application } from "./application"

import DropdownController from "./dropdown_controller"
import FlashController from "./flash_controller"
import MobileMenuController from "./mobile_menu_controller"
import KoreaMapController from "./korea_map_controller"
import SearchController from "./search_controller"

application.register("dropdown", DropdownController)
application.register("flash", FlashController)
application.register("mobile-menu", MobileMenuController)
application.register("korea-map", KoreaMapController)
application.register("search", SearchController)
