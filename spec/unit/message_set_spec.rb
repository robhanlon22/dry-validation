# frozen_string_literal: true

RSpec.describe Dry::Validation::MessageSet do
  subject(:messages) { described_class.new([]) }

  it "refreshes the cached error hash without changing the earlier snapshot" do
    first = Dry::Validation::Message.new("is invalid", path: [:email])
    second = Dry::Validation::Message.new("another failure", path: [nil])

    messages.add(first)
    earlier = messages.to_h
    messages.add(second)

    expect(earlier).to eql(email: ["is invalid"])
    expect(messages.to_hash).to eql(email: ["is invalid"], nil => ["another failure"])
  end
end
