class CreateSales < ActiveRecord::Migration[7.1]
  def change
    create_table :sales do |t|
      # Produto
      t.string :product_name, null: false
      t.integer :quantity, null: false
      t.decimal :unit_price, precision: 10, scale: 2, null: false

      # Cliente
      t.string :client_name, null: false
      t.string :client_phone, null: false

      # Informações da entrega
      t.date :delivery_date, null: false
      t.string :pickup_or_delivery, null: false
      t.string :order_status, null: false

      # Pagamento
      t.string :payment_method, null: false
      t.boolean :paid, default: false, null: false

      # Informações adicionais
      t.string :event_type
      t.text :observation

      t.timestamps
    end
  end
end


