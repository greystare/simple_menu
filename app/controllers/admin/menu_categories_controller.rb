class Admin::MenuCategoriesController < Admin::BaseController
  before_action :set_menu_category, only: %i[ show edit update destroy ]

  def index
    @menu_categories = MenuCategory.all
  end

  def show
  end

  def new
    @menu_category = MenuCategory.new
  end

  def edit
  end

  def create
    @menu_category = MenuCategory.new(menu_category_params)

    if @menu_category.save
      redirect_to admin_menu_category_url(@menu_category), notice: "Menu category was successfully created."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def update
    if @menu_category.update(menu_category_params)
      redirect_to admin_menu_category_url(@menu_category), notice: "Menu category was successfully updated."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @menu_category.destroy!

    redirect_to admin_menu_categories_url, notice: "Menu category was successfully destroyed."
  end

  private
    def set_menu_category
      @menu_category = MenuCategory.find(params[:id])
    end

    def menu_category_params
      params.require(:menu_category).permit(:name, :menu_id)
    end
end
