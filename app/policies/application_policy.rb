class ApplicationPolicy
  include Avo::Pro::Concerns::PolicyHelpers

  attr_reader :user, :record

  # @param [User] user
  # @param [ApplicationRecord] record
  def initialize(user, record)
    @user = user
    @record = record
  end

  def index?
    false
  end

  def show?
    false
  end

  alias preview? show?

  def create?
    false
  end

  def new?
    create?
  end

  def update?
    false
  end

  def search?
    true
  end

  def edit?
    update?
  end

  def destroy?
    false
  end

  def act_on?
    true
  end

  def attach?
    false
  end

  def detach?
    false
  end

  def reorder?
    false
  end

  class Scope
    attr_reader :user, :scope

    def initialize(user, scope)
      @user = user
      @scope = scope
    end

    def resolve
      scope.all
    end
  end
end
