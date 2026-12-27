require "spec"
require "../src/ara5343"

describe Ara5343 do
  it "identifies itself in three languages" do
    Ara5343.summary("en").should contain("ARA 5343")
    Ara5343.summary("pt").should contain("ARA 5343")
    Ara5343.summary("es").should contain("ARA 5343")
  end

  it "has ideas in EN, PT and ES" do
    Ara5343::IDEAS.size.should eq(4)
    Ara5343::IDEAS.each do |idea|
      idea["en"].empty?.should be_false
      idea["pt"].empty?.should be_false
      idea["es"].empty?.should be_false
    end
  end

  it "computes budget, tasks and RSVPs" do
    Ara5343.budget_total([10.0, 2.5]).should eq(12.5)
    tasks = [Ara5343::Task.new("a", true), Ara5343::Task.new("b")]
    Ara5343.tasks_done(tasks).should eq(1)
    guests = [Ara5343::Guest.new("Ana", 1, true), Ara5343::Guest.new("Bob", 2)]
    Ara5343.confirmed_count(guests).should eq(1)
    Ara5343.guests_at_table(guests, 2).size.should eq(1)
  end

  it "counts down and sorts moments" do
    today = Time.utc(2026, 12, 24)
    Ara5343.countdown_days(today, today + 7.days).should eq(7)
    moments = [Ara5343::Moment.new("20:00", "toast"), Ara5343::Moment.new("19:00", "arrival")]
    Ara5343.sorted_moments(moments).first.note.should eq("arrival")
  end

  it "searches ideas and states privacy in three languages" do
    Ara5343.search_ideas("", "en").size.should eq(4)
    Ara5343.privacy_note("en").should contain("device")
    Ara5343.privacy_note("pt").should contain("aparelho")
    Ara5343.privacy_note("es").should contain("dispositivo")
  end
end
