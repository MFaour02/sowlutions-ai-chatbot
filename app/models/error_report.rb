class ErrorReport < ApplicationRecord
  has_one_attached :screenshot
  validates :project, :error_code, :title, :solution, presence: true
end
