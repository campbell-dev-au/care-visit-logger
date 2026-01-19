puts "Clearing existing data..."
CareVisit.destroy_all
Client.destroy_all

puts "Creating clients..."

clients_data = [
  {
    first_name: "Margaret",
    last_name: "Thompson",
    date_of_birth: Date.new(1942, 3, 15),
    phone: "0412 345 678",
    address: "42 Waratah Street, Mosman NSW 2088",
    care_notes: "Mobility issues - uses walker. Hard of hearing in left ear. Enjoys gardening and crossword puzzles. Daughter visits on Sundays."
  },
  {
    first_name: "Robert",
    last_name: "O'Brien",
    date_of_birth: Date.new(1938, 7, 22),
    phone: "0423 456 789",
    address: "15 Banksia Court, Doncaster VIC 3108",
    care_notes: "Type 2 diabetes - monitor blood sugar levels. Requires medication reminder at 9am and 6pm. Former engineer, enjoys discussing technical topics."
  },
  {
    first_name: "Dorothy",
    last_name: "Mitchell",
    date_of_birth: Date.new(1945, 11, 8),
    phone: "0434 567 890",
    address: "78 Jacaranda Avenue, Toowong QLD 4066",
    care_notes: "Early stage dementia - be patient with repetition. Keep routine consistent. Loves music, especially jazz. Has cat named Whiskers."
  },
  {
    first_name: "William",
    last_name: "Chen",
    date_of_birth: Date.new(1940, 5, 30),
    phone: "0445 678 901",
    address: "23 Eucalyptus Lane, Unley SA 5061",
    care_notes: "Post-stroke recovery. Right side weakness - assist with dressing. Speaks Mandarin and English. Son William Jr. is emergency contact."
  },
  {
    first_name: "Betty",
    last_name: "Nguyen",
    date_of_birth: Date.new(1948, 9, 12),
    phone: "0456 789 012",
    address: "56 Bottlebrush Road, Subiaco WA 6008",
    care_notes: "Arthritis in hands - help with meal prep. Vietnamese cultural preferences for food. Very independent, prefers minimal assistance."
  },
  {
    first_name: "Harold",
    last_name: "Williams",
    date_of_birth: Date.new(1935, 1, 25),
    phone: "0467 890 123",
    address: "91 Grevillea Street, Sandy Bay TAS 7005",
    care_notes: "WWII veteran - sensitive to loud noises. Uses hearing aids. Enjoys reading military history. Wife passed 2 years ago."
  }
]

clients = clients_data.map do |data|
  Client.create!(data).tap { |c| puts " Created: #{c.full_name}" }
end

puts "\nCreating care visits..."

visit_types = CareVisit::VISIT_TYPES

sample_tasks = {
  "Personal Care" => [
    "Assisted with shower and hair washing",
    "Helped with dressing and grooming",
    "Shaving assistance provided",
    "Oral hygiene support"
  ],
  "Domestic Assistance" => [
    "Vacuumed living areas and bedrooms",
    "Changed bed linens",
    "Cleaned bathroom and kitchen",
    "Did laundry - 2 loads washed and folded"
  ],
  "Meal Preparation" => [
    "Prepared lunch and dinner for the day",
    "Made batch of soup for the week",
    "Assisted with breakfast",
    "Organized fridge, checked expiry dates"
  ],
  "Social Support" => [
    "Went for walk in local park",
    "Played cards and chatted",
    "Accompanied to community centre",
    "Video call with grandchildren"
  ],
  "Respite Care" => [
    "Full day care while family away",
    "Afternoon supervision",
    "Overnight stay",
    "Weekend support"
  ],
  "Transport" => [
    "Drove to GP appointment",
    "Shopping trip to Woolworths",
    "Picked up prescriptions from pharmacy",
    "Visit to podiatrist"
  ],
  "Nursing Care" => [
    "Wound dressing changed",
    "Blood pressure check - 130/85",
    "Medication review completed",
    "Blood glucose monitoring"
  ],
  "Allied Health" => [
    "Physiotherapy exercises completed",
    "OT assessment for home modifications",
    "Speech therapy session",
    "Podiatry - nail care"
  ]
}

sample_notes = [
  "Client in good spirits today.",
  "Family member present during visit.",
  "Client seemed tired, rested during visit.",
  "Good appetite at lunch.",
  "Client mentioned some joint pain.",
  "Discussed upcoming family visit.",
  "No concerns to report.",
  "Client enjoyed the outing.",
  "Reminded about upcoming appointment.",
  "Left emergency contact list on fridge."
]

# Create visits for each client over the past 30 days
clients.each do |client|
  rand(5..12).times do
    # Mix of dates: some today, some this week, some in the past
    days_ago = case rand(100)
    when 0..10 then 0  # 10% chance of today
    when 11..30 then rand(7)  # 20% chance of this week
    else rand(30)  # 70% chance of past 30 days
    end
    visit_date = days_ago.days.ago.to_date
    arrival_hour = rand(7..16)
    arrival_minute = [ 0, 15, 30, 45 ].sample
    arrival_time = Time.zone.local(
      visit_date.year,
      visit_date.month,
      visit_date.day,
      arrival_hour,
      arrival_minute
    )
    duration_minutes = [ 30, 45, 60, 90, 120 ].sample
    departure_time = arrival_time + duration_minutes.minutes
    visit_type = visit_types.sample

    CareVisit.create!(
      client: client,
      visit_date: visit_date,
      arrival_time: arrival_time,
      departure_time: departure_time,
      visit_type: visit_type,
      tasks_completed: sample_tasks[visit_type].sample(rand(1..3)).join("\n"),
      notes: sample_notes.sample
    )
  end

  puts " Created #{client.care_visits.count} visits for #{client.full_name}"
end

puts "\n Seed data created successfully"
puts " Clients: #{Client.count}"
puts " Care Visits: #{CareVisit.count}"
