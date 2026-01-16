class CreateCareVisits < ActiveRecord::Migration[8.1]
  def change
    create_table :care_visits do |t|
      t.references :client, null: false, foreign_key: true
      t.date :visit_date
      t.time :arrival_time
      t.time :departure_time
      t.string :visit_type
      t.text :tasks_completed
      t.text :notes

      t.timestamps
    end
  end
end
