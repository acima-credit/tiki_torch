# frozen_string_literal: true

module Tiki
  module Torch
    describe Utils, :fast do
      describe '.dhms' do
        around do |example|
          deprecated = Warning[:deprecated]
          Warning[:deprecated] = true
          example.run
        ensure
          Warning[:deprecated] = deprecated
        end

        it 'formats seconds without a frozen string literal warning' do
          result = nil
          expect { result = described_class.dhms(90_061.5) }.not_to output.to_stderr
          expect(result).to eq '1d 1h 1m 2s'
        end
      end
    end
  end
end
