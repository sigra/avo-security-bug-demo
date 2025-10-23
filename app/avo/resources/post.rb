class Avo::Resources::Post < Avo::BaseResource
  self.title = :title
  self.authorization_policy = PostPolicy

  def fields
    field :id, as: :id
    field :title, as: :text
    field :published, as: :boolean
  end
end
