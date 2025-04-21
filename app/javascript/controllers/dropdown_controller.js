import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["menu", "icon"]

  toggle(event) {
    event.stopPropagation()
    
    // Toggle menu visibility with animation
    if (this.menuTarget.classList.contains("hidden")) {
      // Show menu
      this.menuTarget.classList.remove("hidden")
      // Trigger animation
      setTimeout(() => {
        this.menuTarget.classList.remove("opacity-0", "scale-95")
        this.menuTarget.classList.add("opacity-100", "scale-100")
      }, 10)
      // Rotate icon
      this.hasIconTarget && this.iconTarget.classList.add("rotate-180")
    } else {
      // Hide menu with animation
      this.menuTarget.classList.add("opacity-0", "scale-95")
      this.menuTarget.classList.remove("opacity-100", "scale-100")
      // Rotate icon back
      this.hasIconTarget && this.iconTarget.classList.remove("rotate-180")
      // Hide menu after animation
      setTimeout(() => {
        this.menuTarget.classList.add("hidden")
      }, 200)
    }
  }

  hide(event) {
    if (!this.element.contains(event.target) && !this.menuTarget.classList.contains("hidden")) {
      this.toggle(event)
    }
  }
} 
