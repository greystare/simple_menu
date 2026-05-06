import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["priceLabel"]

  submit() {
    this.element.requestSubmit()
  }

  updatePriceLabel(event) {
    if (this.hasPriceLabelTarget) {
      this.priceLabelTarget.textContent = `$${event.target.value}`
    }
  }
}
