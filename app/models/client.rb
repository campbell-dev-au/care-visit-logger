class Client < ApplicationRecord
  has_many :care_visits, dependent: :destroy

  # Validations
  validates :first_name, presence: true
  validates :last_name, presence: true
  validates :phone, format: {
    with: /\A[\d\s\-\+\(\)]+\z/,
    message: "can only contain numbers, spaces, and standard phone characters",
    allow_blank: true
  }
  validates :date_of_birth, presence: true

  # Custom validation
  validate :date_of_birth_in_past

  def full_name
    "#{first_name} #{last_name}"
  end

  def age
    return nil unless date_of_birth
    now = Date.today
    age = now.year - date_of_birth.year
    age -= 1 if now.yday < date_of_birth.yday
    age
  end

  private

  def date_of_birth_in_past
    if date_of_birth.present? && date_of_birth > Date.today
      errors.add(:date_of_birth, "must be in the past")
    end
  end
end
