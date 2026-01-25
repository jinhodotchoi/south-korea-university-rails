import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["menu", "icon"]

  connect() {
    this.closeOnClickOutside = this.closeOnClickOutside.bind(this)
  }

  toggle(event) {
    event.stopPropagation()
    const isHidden = this.menuTarget.classList.contains("hidden")

    if (isHidden) {
      this.open()
    } else {
      this.close()
    }
  }

  open() {
    this.menuTarget.classList.remove("hidden")
    // Trigger animation
    requestAnimationFrame(() => {
      this.menuTarget.classList.add("animate-in", "fade-in", "zoom-in-95")
      this.menuTarget.classList.remove("animate-out", "fade-out", "zoom-out-95")
    })

    // Rotate icon if it exists
    if (this.hasIconTarget) {
      this.iconTarget.style.transform = "rotate(180deg)"
    }

    document.addEventListener("click", this.closeOnClickOutside)
  }

  close() {
    this.menuTarget.classList.add("animate-out", "fade-out", "zoom-out-95")
    this.menuTarget.classList.remove("animate-in", "fade-in", "zoom-in-95")

    // Rotate icon back if it exists
    if (this.hasIconTarget) {
      this.iconTarget.style.transform = "rotate(0deg)"
    }

    setTimeout(() => {
      this.menuTarget.classList.add("hidden")
    }, 150)

    document.removeEventListener("click", this.closeOnClickOutside)
  }

  closeOnClickOutside(event) {
    if (!this.element.contains(event.target)) {
      this.close()
    }
  }

  disconnect() {
    document.removeEventListener("click", this.closeOnClickOutside)
  }
}
