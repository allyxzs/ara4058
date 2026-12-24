# Command-line demo for ARA 4058 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4058"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4058.summary(lang)
puts Ara4058.privacy_note(lang)
puts
puts "== Ideas =="
Ara4058::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4058.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4058.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4058.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4058::Task.new("venue", true), Ara4058::Task.new("cake")]
guests = [Ara4058::Guest.new("Ana", 1, true), Ara4058::Guest.new("Bob", 1)]
moments = [Ara4058::Moment.new("19:00", "arrival"), Ara4058::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4058.tasks_done(tasks)}/#{tasks.size} (#{Ara4058.progress(Ara4058.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4058.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4058.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4058.budget_share(195.5, guests.size)}"
puts Ara4058.retrospective(moments, lang)
puts Ara4058.welcome("Allyson", lang)
