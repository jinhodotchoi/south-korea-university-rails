import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["svg", "infoPanel", "tooltip", "tooltipName", "tooltipCount"]

  connect() {
    this.selectedRegion = null
  }

  selectRegion(event) {
    const regionCode = event.currentTarget.dataset.region || event.params?.region
    if (!regionCode) return

    // Update visual selection
    if (this.selectedRegion) {
      const prevPath = this.svgTarget.querySelector(`[data-region="${this.selectedRegion}"]`)
      if (prevPath) prevPath.classList.remove("ring-2", "ring-offset-2", "ring-primary-500")
    }

    const path = this.svgTarget.querySelector(`[data-region="${regionCode}"]`)
    if (path) {
      path.classList.add("ring-2", "ring-offset-2", "ring-primary-500")
      this.selectedRegion = regionCode
    }

    // Load region info via Turbo Frame
    const url = `/map/region/${regionCode}`
    const frame = document.querySelector("turbo-frame#region_info")
    if (frame) {
      frame.src = url
    }
  }

  hoverRegion(event) {
    const name = event.currentTarget.dataset.name
    const count = event.currentTarget.dataset.count || ""

    this.tooltipTarget.classList.remove("hidden")
    this.tooltipNameTarget.textContent = name
    this.tooltipCountTarget.textContent = count ? `${count}개 대학` : ""

    this.updateTooltipPosition(event)
  }

  unhoverRegion() {
    this.tooltipTarget.classList.add("hidden")
  }

  updateTooltipPosition(event) {
    const rect = this.element.getBoundingClientRect()
    const x = event.clientX - rect.left + 10
    const y = event.clientY - rect.top - 10

    this.tooltipTarget.style.left = `${x}px`
    this.tooltipTarget.style.top = `${y}px`
  }
}
