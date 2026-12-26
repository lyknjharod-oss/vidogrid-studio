# frozen_string_literal: true

Gem::Specification.new do |spec|
  spec.name          = "vidogrid_studio"
  spec.version       = "0.1.0"
  spec.authors       = ["Lyknj Harod"]
  spec.email         = ["lyknjharod@gmail.com"]
  spec.summary       = "Shot-duration clamping, 6-ratio viewport geometry, and upfront credit reservation with failed-run refund math for AI video pipelines."
  spec.description   = "Independent studio utility for Vido Grid AI (https://vidogridai.video/), not affiliated with VidoGrid (vidogrid.ai)."
  spec.homepage      = "https://vidogridai.video/"
  spec.license       = "MIT"
  spec.required_ruby_version = ">= 2.6.0"
  spec.metadata["homepage_uri"] = "https://vidogridai.video/"
  spec.metadata["documentation_uri"] = "https://vidogridai.video/models"
  spec.files         = ["lib/vidogrid_studio.rb", "README.md", "LICENSE"]
  spec.require_paths = ["lib"]
end
