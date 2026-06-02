# Nettoyage
Attendance.destroy_all
Event.destroy_all
User.destroy_all

# --- Utilisateurs ---
# NB : encrypted_password sera géré par Devise demain.
# Pour aujourd'hui on remplit juste les colonnes pour pouvoir créer des events.

mira = User.create!(
  email: "mira@yopmail.com",
  encrypted_password: "placeholder",
  first_name: "Mira",
  last_name:  "Doe",
  description: "Organise les meilleurs concerts du quartier."
)

karl = User.create!(
  email: "karl@yopmail.com",
  encrypted_password: "placeholder",
  first_name: "Karl",
  last_name:  "Smith",
  description: "Passionné de tech, fan d'afterworks."
)

lea = User.create!(
  email: "lea@yopmail.com",
  encrypted_password: "placeholder",
  first_name: "Léa",
  last_name:  "Martin",
  description: "Toujours partante pour un cours de yoga."
)

# --- Événements ---
event1 = Event.create!(
  start_date:  3.days.from_now,
  duration:    120,
  title:       "Soirée Ruby on Rails",
  description: "Une soirée chill pour échanger autour de Rails 8, autour d'une pizza.",
  price:       10,
  location:    "Cotonou — Cadjehoun",
  admin:       mira
)

event2 = Event.create!(
  start_date:  10.days.from_now,
  duration:    180,
  title:       "Atelier Yoga & Détente",
  description: "Un atelier complet de yoga pour débutants, suivi d'une séance de méditation guidée.",
  price:       15,
  location:    "Cotonou — Haie Vive",
  admin:       lea
)

event3 = Event.create!(
  start_date:  21.days.from_now,
  duration:    90,
  title:       "Hackathon Web",
  description: "Une matinée pour prototyper une idée web en équipes. Petit-déj offert.",
  price:       5,
  location:    "Cotonou — Akpakpa",
  admin:       karl
)

# --- Participations ---
Attendance.create!(user: karl, event: event1, stripe_customer_id: "cus_demo_karl_1")
Attendance.create!(user: lea,  event: event1, stripe_customer_id: "cus_demo_lea_1")
Attendance.create!(user: mira, event: event3, stripe_customer_id: "cus_demo_mira_1")

puts "✅ Seeds chargés :"
puts "   - #{User.count} utilisateurs"
puts "   - #{Event.count} événements"
puts "   - #{Attendance.count} participations"
