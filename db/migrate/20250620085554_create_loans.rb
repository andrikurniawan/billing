class CreateLoans < ActiveRecord::Migration[8.0]
  def change
    create_table :loans do |t|
      t.string :loan_number, null: false, unique: true
      t.bigint :customer_id, null: false
      t.bigint :principal_amount, null: false
      t.decimal :annual_interest_rate, precision: 5, scale: 2, null: false, default: 0.10 # 10% default interest rate
      t.integer :loan_term, null: false, default: 50 # in weeks
      t.date :start_date, null: false

      t.timestamps
    end
  end
end
