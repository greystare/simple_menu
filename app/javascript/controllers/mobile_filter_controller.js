import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = [ "overlay", "container" ]

  connect() {
    this.overlayTarget.classList.add("hidden")
  }

  open() {
    this.overlayTarget.classList.remove("hidden")
    // Force reflow
    void this.overlayTarget.offsetWidth
    
    // Add visible classes
    this.overlayTarget.classList.remove("opacity-0", "pointer-events-none")
    this.containerTarget.classList.remove("translate-y-full")
    
    document.body.classList.add("overflow-hidden")
  }

  close() {
    // Remove visible classes
    this.overlayTarget.classList.add("opacity-0", "pointer-events-none")
    this.containerTarget.classList.add("translate-y-full")
    
    document.body.classList.remove("overflow-hidden")

    // Wait for transition to finish before hiding
    setTimeout(() => {
      this.overlayTarget.classList.add("hidden")
    }, 300)
  }
}
