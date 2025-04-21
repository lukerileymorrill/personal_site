class Category < ApplicationRecord
  has_many :post_categories
  has_many :posts, through: :post_categories
  
  validates :name, :slug, presence: true
  validates :slug, uniqueness: true
  before_validation :generate_slug, if: :name_changed?
  
  private
  
  def generate_slug
    self.slug = name.parameterize
  end
end 
