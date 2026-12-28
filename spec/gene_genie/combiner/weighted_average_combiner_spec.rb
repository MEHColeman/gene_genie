require 'gene_genie/combiner/weighted_average_combiner'
require 'gene_genie/gene'

require 'support/samples'

module GeneGenie
  module Combiner
    RSpec.describe WeightedAverageCombiner do
      let(:information)        { [{ a: 10, b: 20 }, { c: 30, d: 40 }] }
      let(:second_information) { [{ a: 30, b: 40 }, { c: 70, d: 60 }] }

      let(:first_gene) do
        GeneGenie::Gene.new(information:,
                            fitness_evaluator: sample_fitness_evaluator)
      end
      let(:second_gene) do
        GeneGenie::Gene.new(information: second_information,
                            fitness_evaluator: sample_fitness_evaluator)
      end

      subject { Combiner::WeightedAverageCombiner.new }

      describe '#combine' do
        it 'combines information from the specified genes to create a new gene' do
          new_gene_hashes = subject.call(first_gene, second_gene).to_hashes

          expect(new_gene_hashes[0][:a]).to be_between(10, 30)
          expect(new_gene_hashes[0][:b]).to be_between(20, 40)
          expect(new_gene_hashes[1][:c]).to be_between(30, 70)
          expect(new_gene_hashes[1][:d]).to be_between(40, 60)
        end

        it 'raises an error on choices that are not numbers' do
          words = Array.new(2) do |index|
            Gene.new(information: [{ a: %w[cat dog][index] }], fitness_evaluator: sample_fitness_evaluator)
          end

          expect { subject.call(*words) }.to raise_error NoMethodError
        end

        it 'returns a Gene' do
          expect(subject.call(first_gene, second_gene)).to be_kind_of Gene
        end
      end
    end
  end
end
