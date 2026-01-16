# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# This file is the source Rails uses to define your schema when running `bin/rails
# db:schema:load`. When creating a new database, `bin/rails db:schema:load` tends to
# be faster and is potentially less error prone than running all of your
# migrations from scratch. Old migrations may fail to apply correctly if those
# migrations use external dependencies or application code.
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema[8.1].define(version: 2026_01_16_233219) do
  create_table "care_visits", force: :cascade do |t|
    t.time "arrival_time"
    t.integer "client_id", null: false
    t.datetime "created_at", null: false
    t.time "departure_time"
    t.text "notes"
    t.text "tasks_completed"
    t.datetime "updated_at", null: false
    t.date "visit_date"
    t.string "visit_type"
    t.index ["client_id"], name: "index_care_visits_on_client_id"
  end

  create_table "clients", force: :cascade do |t|
    t.text "address"
    t.text "care_notes"
    t.datetime "created_at", null: false
    t.date "date_of_birth"
    t.string "first_name"
    t.string "last_name"
    t.string "phone"
    t.datetime "updated_at", null: false
  end

  add_foreign_key "care_visits", "clients"
end
