class PostsController < ApplicationController
  def index
    @featured_post = Post.featured.first
    @posts = Post.published.order(published_at: :desc)
    @categories = Category.all
  end
  
  def show
    @post = Post.find_by!(slug: params[:slug])
    @related_posts = Post.published
                        .where.not(id: @post.id)
                        .joins(:categories)
                        .where(categories: { id: @post.category_ids })
                        .distinct
                        .limit(3)
  end
end 
