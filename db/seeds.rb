# Clear existing data
PostCategory.destroy_all
Post.destroy_all
Category.destroy_all

# Create categories
categories = [
  { name: "Web Development" },
  { name: "Ruby on Rails" },
  { name: "JavaScript" },
  { name: "DevOps" },
  { name: "Career" },
  { name: "API Design" }
]

categories.each do |category_attrs|
  Category.find_or_create_by!(category_attrs)
end

# Create posts
posts = [
  {
    title: "Mastering Nested Resources and Order Management in Rails APIs",
    excerpt: "A deep dive into handling complex nested resources and maintaining order integrity in Rails APIs, with practical examples and best practices.",
    published_at: Time.current,
    featured: true,
    content: <<~HTML
      <div class="prose">
        <figure class="image">
          <img src="/images/avatar.jpg" alt="Luke Morrill" class="w-32 h-32 rounded-full mx-auto mb-8">
        </figure>
        <h2>Introduction</h2>
        <p>Building robust APIs in Rails often involves handling complex nested resources and maintaining order integrity. In this post, we'll explore common challenges and solutions for managing nested resources and their ordering in Rails applications.</p>
        
        <h2>Understanding Nested Resources</h2>
        <p>Nested resources are a common pattern in Rails applications where one resource logically belongs to another. For example, you might have a Stack that contains multiple Bundles, each with their own Instructions.</p>
        
        <h3>Basic Structure</h3>
        <pre><code class="language-ruby">class Stack < ApplicationRecord
  has_many :stack_bundles
  has_many :bundles, through: :stack_bundles
end

class StackBundle < ApplicationRecord
  belongs_to :stack
  belongs_to :bundle
end

class Bundle < ApplicationRecord
  has_many :stack_bundles
  has_many :stacks, through: :stack_bundles
  has_many :instructions
end</code></pre>

        <h2>Handling Order Management</h2>
        <p>One of the most challenging aspects of working with nested resources is maintaining proper order, especially when creating or updating multiple records simultaneously.</p>

        <h3>Common Pitfalls</h3>
        <ul>
          <li>Order validation before records are saved</li>
          <li>Race conditions during concurrent updates</li>
          <li>Inconsistent order after deletions</li>
        </ul>

        <h3>Best Practices</h3>
        <pre><code class="language-ruby">class StackBundle < ApplicationRecord
  belongs_to :stack
  belongs_to :bundle
  
  validates :order, presence: true
  validates :order, numericality: { greater_than_or_equal_to: 0 }
  
  before_validation :set_default_order, if: :new_record?
  after_destroy :reorder_remaining
  
  private
  
  def set_default_order
    self.order ||= stack.stack_bundles.maximum(:order).to_i + 1
  end
  
  def reorder_remaining
    stack.stack_bundles
         .where('order > ?', order)
         .update_all('order = order - 1')
  end
end</code></pre>

        <h2>Handling Nested Creation</h2>
        <p>When creating nested resources, it's important to handle the order properly, especially when creating multiple records at once.</p>

        <h3>Controller Implementation</h3>
        <pre><code class="language-ruby">class StacksController < ApplicationController
  def create
    @stack = Stack.new(stack_params)
    
    ActiveRecord::Base.transaction do
      if @stack.save
        process_stack_bundles
        render json: @stack, status: :created
      else
        render json: @stack.errors, status: :unprocessable_entity
      end
    end
  end
  
  private
  
  def process_stack_bundles
    return unless params[:stack_bundles_attributes]
    
    params[:stack_bundles_attributes].each_with_index do |bundle_attrs, index|
      bundle_attrs[:order] = index
      @stack.stack_bundles.create!(bundle_attrs)
    end
  end
end</code></pre>

        <h2>Updating Existing Resources</h2>
        <p>When updating nested resources, you need to handle both existing and new records carefully.</p>

        <h3>Update Strategy</h3>
        <pre><code class="language-ruby">def update
  @stack = Stack.find(params[:id])
  
  ActiveRecord::Base.transaction do
    if @stack.update(stack_params)
      update_stack_bundles
      render json: @stack
    else
      render json: @stack.errors, status: :unprocessable_entity
    end
  end
end

private

def update_stack_bundles
  return unless params[:stack_bundles_attributes]
  
  params[:stack_bundles_attributes].each do |bundle_attrs|
    if bundle_attrs[:id]
      # Update existing bundle
      stack_bundle = @stack.stack_bundles.find(bundle_attrs[:id])
      stack_bundle.update!(bundle_attrs)
    else
      # Create new bundle
      @stack.stack_bundles.create!(bundle_attrs)
    end
  end
end</code></pre>

        <h2>Conclusion</h2>
        <p>Handling nested resources and order management in Rails APIs requires careful consideration of several factors:</p>
        <ul>
          <li>Proper validation and order assignment</li>
          <li>Transaction management for data integrity</li>
          <li>Careful handling of concurrent updates</li>
          <li>Maintaining order consistency after deletions</li>
        </ul>
        
        <p>By following these patterns and best practices, you can build robust APIs that handle complex nested resources effectively.</p>
      </div>
    HTML
  },
  {
    title: "Getting Started with Rails 8",
    excerpt: "A comprehensive guide to starting your journey with Rails 8, covering the latest features and best practices.",
    published_at: Time.current - 1.day,
    featured: false,
    content: <<~HTML
      <div class="prose">
        <figure class="image">
          <img src="/images/avatar.jpg" alt="Luke Morrill" class="w-32 h-32 rounded-full mx-auto mb-8">
        </figure>
        <h2>Introduction to Rails 8</h2>
        <p>Ruby on Rails has been a game-changer in web development since its inception. With Rails 8, the framework continues to evolve, bringing new features and improvements that make development even more efficient.</p>
        
        <h3>Key Features</h3>
        <ul>
          <li>Improved performance</li>
          <li>Enhanced security features</li>
          <li>Better developer experience</li>
          <li>Modern JavaScript integration</li>
        </ul>
        
        <h3>Getting Started</h3>
        <p>To begin your Rails 8 journey, you'll need to have Ruby installed on your system. The recommended version for Rails 8 is Ruby 3.2 or later.</p>
        
        <pre><code class="language-bash">gem install rails
rails new myapp
cd myapp
rails server</code></pre>
      </div>
    HTML
  },
  {
    title: "Building a Modern Web Application with Tailwind CSS",
    excerpt: "Learn how to create beautiful, responsive web applications using Tailwind CSS and its utility-first approach.",
    published_at: Time.current - 2.days,
    featured: false,
    content: <<~HTML
      <div class="prose">
        <figure class="image">
          <img src="/images/avatar.jpg" alt="Luke Morrill" class="w-32 h-32 rounded-full mx-auto mb-8">
        </figure>
        <h2>Why Tailwind CSS?</h2>
        <p>Tailwind CSS has revolutionized the way we think about styling web applications. Its utility-first approach allows for rapid development while maintaining consistency and flexibility.</p>
        
        <h3>Key Benefits</h3>
        <ul>
          <li>Rapid development</li>
          <li>Consistent design system</li>
          <li>Responsive by default</li>
          <li>Customizable theme</li>
        </ul>
        
        <h3>Getting Started</h3>
        <p>To start using Tailwind CSS in your project, you can install it via npm:</p>
        
        <pre><code class="language-bash">npm install -D tailwindcss
npx tailwindcss init</code></pre>
      </div>
    HTML
  },
  {
    title: "DevOps Best Practices for Rails Applications",
    excerpt: "A guide to implementing DevOps practices in your Rails applications, from development to deployment.",
    published_at: Time.current - 3.days,
    featured: false,
    content: <<~HTML
      <div class="prose">
        <figure class="image">
          <img src="/images/avatar.jpg" alt="Luke Morrill" class="w-32 h-32 rounded-full mx-auto mb-8">
        </figure>
        <h2>DevOps in Rails</h2>
        <p>Implementing DevOps practices in Rails applications can significantly improve your development workflow and deployment process.</p>
        
        <h3>Key Practices</h3>
        <ul>
          <li>Continuous Integration</li>
          <li>Automated Testing</li>
          <li>Infrastructure as Code</li>
          <li>Monitoring and Logging</li>
        </ul>
        
        <h3>Tools and Services</h3>
        <p>Here are some essential tools for implementing DevOps in your Rails applications:</p>
        
        <pre><code class="language-bash"># Example CI configuration
script:
  - bundle install
  - bundle exec rails db:create
  - bundle exec rails db:migrate
  - bundle exec rspec</code></pre>
      </div>
    HTML
  }
]

# Create posts and associate with categories
posts.each do |post_attrs|
  content = post_attrs.delete(:content)
  post = Post.create!(post_attrs)
  
  # Create rich text content
  post.content = ActionText::Content.new(content)
  post.save!
  
  # Associate with relevant categories
  if post.title.include?("Nested Resources")
    post.categories << Category.find_by(name: "Ruby on Rails")
    post.categories << Category.find_by(name: "API Design")
    post.categories << Category.find_by(name: "Web Development")
  elsif post.title.include?("Rails")
    post.categories << Category.find_by(name: "Ruby on Rails")
    post.categories << Category.find_by(name: "Web Development")
  elsif post.title.include?("Tailwind")
    post.categories << Category.find_by(name: "Web Development")
    post.categories << Category.find_by(name: "JavaScript")
  else
    post.categories << Category.find_by(name: "DevOps")
    post.categories << Category.find_by(name: "Career")
  end
end
