class CreatePaymentSchedules < ActiveRecord::Migration[8.0]
  def change
    create_table :payment_schedules do |t|
      t.bigint :loan_id, null: false
      t.integer :week_number, null: false
      t.date :due_date, null: false
      t.decimal :payment_amount
      t.date :paid_at
      t.timestamps
    end
  end
end
