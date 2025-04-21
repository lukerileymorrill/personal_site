import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["section", "text"]
  
  connect() {
    this.setupIntersectionObserver()
  }

  setupIntersectionObserver() {
    const options = {
      root: null,
      threshold: 0.1,
      rootMargin: "0px"
    }

    this.observer = new IntersectionObserver(this.handleIntersection.bind(this), options)
    this.sectionTargets.forEach(section => this.observer.observe(section))
    this.textTargets.forEach(text => this.observer.observe(text))
  }

  handleIntersection(entries) {
    entries.forEach(entry => {
      if (entry.isIntersecting) {
        entry.target.classList.add('animate-in')
      }
    })
  }

  disconnect() {
    if (this.observer) {
      this.observer.disconnect()
    }
  }
} 
