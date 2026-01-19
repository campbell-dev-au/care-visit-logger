class CareVisit < ApplicationRecord
  belongs_to :client

  # Visit types for aged care
  VISIT_TYPES = [
    "Personal Care",
    "Domestic Assistance",
    "Meal Preparation",
    "Social Support",
    "Respite Care",
    "Transport",
    "Nursing Care",
    "Allied Health"
].freeze

  # Validations
  validates :visit_date, presence: true
  validates :arrival_time, presence: true
  validates :visit_type, presence: true, inclusion: {
    in: VISIT_TYPES,
    message: "%{value} is not a valid visit type"
  }

  # Custom Validations
  validate :departure_after_arrival
  validate :visit_date_not_too_far_future

  # Scopes
  scope :recent, -> { order(visit_date: :desc, arrival_time: :desc) }
  scope :today, -> { where(visit_date: Date.current) }
  scope :this_week, -> {
    start_of_week = Date.current.beginning_of_week
    end_of_week = Date.current.end_of_week
    where(visit_date: start_of_week..end_of_week)
  }
  scope :by_type, ->(type) { where(visit_type: type) }

  # Instance methods
  def duration_minutes
    return nil unless arrival_time && departure_time
    ((departure_time - arrival_time) / 60).to_i
  end

  def duration_display
    mins = duration_minutes
    return "In progress" unless mins
    hours = mins / 60
    remaining_mins =  mins % 60
    if hours > 0
      "#{hours}h #{remaining_mins}m"
    else
      "#{mins}m"
    end
  end

  def formatted_date
    visit_date.strftime("%A, %d %B %Y") # Monday, 15 January 2024"
  end

  def time_range
    arr = arrival_time&.strftime("%H:%M")
    dep = departure_time&.strftime("%H:%M")
    "#{arr} - #{dep}"
  end

  def departure_after_arrival
    if departure_time.present? && arrival_time.present?
      if departure_time <= arrival_time
        errors.add(:departure_time, "must be after arrival time")
      end
    end
  end

  def visit_date_not_too_far_future
    if visit_date.present? && visit_date > 30.days.from_now
      errors.add(:visit_date, "cannot be more than 30 days in the future")
    end
  end
end
