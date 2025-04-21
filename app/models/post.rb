class Post < ApplicationRecord
  has_rich_text :content
  has_many :post_categories
  has_many :categories, through: :post_categories
  
  validates :title, :excerpt, :slug, presence: true
  validates :slug, uniqueness: true
  before_validation :generate_slug, if: :title_changed?
  
  scope :published, -> { where.not(published_at: nil).where('published_at <= ?', Time.current) }
  scope :featured, -> { published.where(featured: true) }
  
  def reading_time
    words_per_minute = 200
    words = content.to_plain_text.split.size
    (words / words_per_minute).ceil
  end
  
  private
  
  def generate_slug
    self.slug = title.parameterize
  end
end 
