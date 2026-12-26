# Command-line demo for ARA 4493 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4493"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4493.summary(lang)
puts Ara4493.privacy_note(lang)
puts
puts "== Ideas =="
Ara4493::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4493.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4493.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4493.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4493::Task.new("venue", true), Ara4493::Task.new("cake")]
guests = [Ara4493::Guest.new("Ana", 1, true), Ara4493::Guest.new("Bob", 1)]
moments = [Ara4493::Moment.new("19:00", "arrival"), Ara4493::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4493.tasks_done(tasks)}/#{tasks.size} (#{Ara4493.progress(Ara4493.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4493.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4493.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4493.budget_share(195.5, guests.size)}"
puts Ara4493.retrospective(moments, lang)
puts Ara4493.welcome("Allyson", lang)
