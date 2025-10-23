RSpec.describe 'Avo::PostsController', type: :request do
  # fail
  it 'restricts to update unpublished posts' do
    post = Post.create(title: 'initial', published: false)
    put "/avo/resources/posts/#{post.id}", params: { post: { published: true, title: 'changed' } }

    expect(post.reload.title).to eq('initial')
    expect(response).to have_http_status(:forbidden)
  end

  # works good as expected
  it 'restricts to open edit form for unpublished posts' do
    post = Post.create(title: 'test', published: false)
    get "/avo/resources/posts/#{post.id}/edit"

    expect(response).to have_http_status(:found)
  end
end
