class MenusController < ApplicationController
  def index
    # For MVP, just grab the first menu or a specific one
    @menu = Menu.first
    return unless @menu

    @categories = @menu.menu_categories.includes(:menu_items).order(:id) # In real app use display_order

    # Start with all available items for this menu
    @items = MenuItem.where(menu_category: @categories).where(is_available: true).includes(:dietary_restrictions, :image_attachment)

    # Filter by Search
    if params[:query].present?
      @items = @items.where("name LIKE ? OR description LIKE ?", "%#{params[:query]}%", "%#{params[:query]}%")
    end

    # Filter by Category
    if params[:category].present?
      @items = @items.where(menu_category_id: params[:category])
    end

    # Group items by category for the view if no specific category selected,
    # or just show the list if searching/filtering.
    @grouped_items = @items.group_by(&:menu_category)
  end

  def show
    @menu_item = MenuItem.find(params[:id])
  end
end
