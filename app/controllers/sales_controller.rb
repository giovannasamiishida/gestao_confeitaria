class SalesController < ApplicationController
  def index
    @sales = Sale.order(created_at: :desc)
    @sale = Sale.new
  end

  def new
    @sale = Sale.new
  end

  def create
    @sale = Sale.new(sale_params)
    @sale.paid = params[:sale][:paid] == 'true' || params[:sale][:paid] == true
    
    if @sale.save
      redirect_to sales_path, notice: 'Venda cadastrada com sucesso!'
    else
      @sales = Sale.order(created_at: :desc)
      render :index, status: :unprocessable_entity
    end
  end

  private

  def sale_params
    params.require(:sale).permit(
      :product_name, :quantity, :unit_price,
      :client_name, :client_phone,
      :delivery_date, :pickup_or_delivery, :order_status,
      :payment_method,
      :event_type, :observation
    )
  end
end

