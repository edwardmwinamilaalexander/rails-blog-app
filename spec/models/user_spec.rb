require 'rails_helper'

RSpec.describe Post, type: :model do

  # Association tests
  describe 'associations' do
    it { should belong_to(:user) }
    # If you have comments, you'd add:
    # it { should breakout_many(:comments).dependent(:destroy) }
  end

  # Validation tests
  describe 'validations' do
    it { should validate_presence_of(:title) }
    it { should validate_presence_of(:content) }

    # Testing your 10-character minimum requirement
    it { should validate_length_of(:content).is_at_least(10) }
  end

end