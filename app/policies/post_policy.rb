class PostPolicy < ApplicationPolicy


  def create?
    user.present?
  end


  # Only the post owner OR an admin can update
  def update?
    user.present? && (record.user == user || user.admin?)
  end

  # Only the post owner OR an admin can delete
  def destroy?
    user.present? && (record.user == user || user.admin?)
  end

  class Scope < ApplicationPolicy::Scope
    def resolve
      scope.all
    end
  end
end
