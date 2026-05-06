import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  connect() {
    // Prevent scrolling on the body when modal is open
    document.body.classList.add("overflow-hidden")
  }

  disconnect() {
    // Restore scrolling when modal is removed
    document.body.classList.remove("overflow-hidden")
  }

  closeBackground(e) {
    // Only close if clicking exactly on the overlay (this.element), not its children
    if (e.target === this.element) {
      this.close(e)
    }
  }

  close(e) {
    // Prevent default link behavior if triggered by a link
    if (e && e.type === "click") {
      e.preventDefault()
    }

    // Find the parent turbo-frame and clear it
    const frame = this.element.closest("turbo-frame")
    if (frame) {
      frame.innerHTML = ""
      frame.src = null
    }

    // Optionally update the URL back to root without reloading
    window.history.replaceState({}, "", "/")
  }

  closeWithKeyboard(e) {
    if (e.key === "Escape") {
      this.close()
    }
  }
}
