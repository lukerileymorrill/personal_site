import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["menu"]

  toggleMenu() {
    // Toggle menu visibility with animation
    if (this.menuTarget.classList.contains("hidden")) {
      // Show menu
      this.menuTarget.classList.remove("hidden")
      // Add animation classes
      requestAnimationFrame(() => {
        this.menuTarget.classList.add("animate-slideIn")
      })
    } else {
      // Hide menu with animation
      this.menuTarget.classList.add("animate-slideOut")
      // Hide menu after animation
      setTimeout(() => {
        this.menuTarget.classList.add("hidden")
        this.menuTarget.classList.remove("animate-slideOut")
      }, 200)
    }
  }

  toggleSubmenu(event) {
    const button = event.currentTarget
    const menuId = button.getAttribute("aria-controls")
    const submenu = document.getElementById(menuId)
    const isExpanded = button.getAttribute("aria-expanded") === "true"
    
    // Toggle aria-expanded attribute
    button.setAttribute("aria-expanded", !isExpanded)
    
    // Toggle submenu with animation
    if (submenu.classList.contains("hidden")) {
      submenu.classList.remove("hidden")
      requestAnimationFrame(() => {
        submenu.classList.add("animate-fadeIn")
      })
    } else {
      submenu.classList.add("animate-fadeOut")
      setTimeout(() => {
        submenu.classList.add("hidden")
        submenu.classList.remove("animate-fadeOut")
      }, 200)
    }

    // Rotate arrow icon
    const icon = button.querySelector("svg")
    icon.style.transform = isExpanded ? "rotate(0deg)" : "rotate(180deg)"
    icon.style.transition = "transform 200ms ease-in-out"
  }
} 
