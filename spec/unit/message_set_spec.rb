# frozen_string_literal: true

RSpec.describe Dry::Validation::MessageSet do
  subject(:messages) { described_class.new([]) }

  let(:failure) do
    resolver = Dry::Validation::Contract.new(schema: proc {}).message_resolver
    resolver.(message: "is invalid", path: [:email], tokens: {})
  end

  it "refreshes the cached error hash when adding a failure" do
    expect(messages.to_h).to eql({})
    messages.add(failure)
    expect(messages.to_hash).to eql(email: ["is invalid"])
  end

  it "keeps schema errors when rebuilding a set with a different number of messages" do
    messages.add(failure).freeze
    missing = Dry::Schema::Message.new(text: "is missing", path: [:name], predicate: :key?, input: {})

    expect(messages.with([missing], full: true).to_h)
      .to eql(name: ["is missing"], email: ["email is invalid"])
    expect(messages.to_h).to eql(email: ["is invalid"])
  end
end
