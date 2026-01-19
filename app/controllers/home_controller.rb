# class HomeController < ApplicationController
#   def index
#   end
# end

class HomeController < ApplicationController
  before_action :authenticate_user!
  def index
    if params[:query].present?
      @products = Product.search_by_term(params[:query])
    else
      @products = Product.all
    end
  end
end