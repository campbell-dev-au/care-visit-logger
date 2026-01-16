class Client < ApplicationRecord
  has_many :care_visits, dependent: :destroy
end
