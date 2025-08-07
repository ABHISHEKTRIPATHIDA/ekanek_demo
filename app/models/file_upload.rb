class FileUpload < ApplicationRecord
  belongs_to :user
  has_one_attached :uploaded_file

  validates :title, :uploaded_file, presence: true

  before_create :generate_tiny_url
  before_save :detect_file_type

  private

  def generate_tiny_url
    self.tiny_url = SecureRandom.hex(6)
  end

  def detect_file_type
    if uploaded_file.attached?
      self.file_type = uploaded_file.content_type
    end
  end
end
