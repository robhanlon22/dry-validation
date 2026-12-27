# frozen_string_literal: true

require "open3"

RSpec.describe Dry::Validation::MessageSet do
  it "serializes an empty set before any contract has been loaded" do
    output, error, status = Open3.capture3(
      RbConfig.ruby, "-I#{SPEC_ROOT.join("../lib")}", "-rdry/validation",
      "-e", "p Dry::Validation::MessageSet.new([]).to_h"
    )

    expect(status).to be_success, error
    expect(output.chomp).to eql("{}")
  end
end
