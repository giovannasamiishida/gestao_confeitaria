class Sale < ApplicationRecord
  validates :product_name, presence: true
  validates :quantity, presence: true, numericality: { greater_than: 0 }
  validates :unit_price, presence: true, numericality: { greater_than: 0 }
  validates :client_name, presence: true
  validates :client_phone, presence: true
  validates :delivery_date, presence: true
  validates :pickup_or_delivery, presence: true, inclusion: { in: %w[retirada entrega] }
  validates :order_status, presence: true
  validates :payment_method, presence: true
  validates :paid, inclusion: { in: [true, false] }

  def total
    quantity * unit_price
  end

  def formatted_total
    "R$ #{sprintf('%.2f', total).gsub('.', ',')}"
  end

  def formatted_unit_price
    "R$ #{sprintf('%.2f', unit_price).gsub('.', ',')}"
  end

  def formatted_delivery_date
    delivery_date.strftime("%d/%m/%Y")
  end

  def paid_text
    paid ? "Pago" : "Não pago"
  end

  def payment_method_text
    {
      'dinheiro' => 'Dinheiro',
      'debito' => 'Cartão de Débito',
      'credito' => 'Cartão de Crédito',
      'pix' => 'PIX',
      'transferencia' => 'Transferência'
    }[payment_method] || payment_method
  end

  def order_status_text
    {
      'pendente' => 'Pendente',
      'em_producao' => 'Em produção',
      'pronto' => 'Pronto',
      'entregue' => 'Entregue',
      'cancelado' => 'Cancelado'
    }[order_status] || order_status
  end
end

