import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["minInput", "maxInput", "track", "label"]

  connect() {
    this.update()
  }

  update(event) {
    let minVal = parseInt(this.minInputTarget.value)
    let maxVal = parseInt(this.maxInputTarget.value)

    // Prevent thumbs from crossing each other
    if (minVal >= maxVal) {
      if (event && event.target === this.minInputTarget) {
        this.minInputTarget.value = maxVal - 1
        minVal = maxVal - 1
      } else {
        this.maxInputTarget.value = minVal + 1
        maxVal = minVal + 1
      }
    }

    const min = parseInt(this.minInputTarget.min)
    const max = parseInt(this.maxInputTarget.max)

    // Calculate percentages for the active track
    const minPercent = ((minVal - min) / (max - min)) * 100
    const maxPercent = ((maxVal - min) / (max - min)) * 100

    this.trackTarget.style.left = `${minPercent}%`
    this.trackTarget.style.width = `${maxPercent - minPercent}%`

    if (this.hasLabelTarget) {
      this.labelTarget.textContent = `$${minVal} — $${maxVal}`
    }
  }
}
