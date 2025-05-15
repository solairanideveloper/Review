ActiveAdmin.register Review do
  config.filters = false

  permit_params :book_id, :user_id, :rating, :comment

 
  index do
    selectable_column
    column :book
    column :user
    column :rating
    column :comment
    column "Actions" do |review|
      links = []
      links << link_to("View", resource_path(review))
      links << link_to("Edit", edit_resource_path(review))
      links << link_to("Delete", resource_path(review), method: :delete, data: { confirm: "Are you sure?" })
      safe_join(links, " | ")
    end
  end

  show do
    attributes_table do
      row :book
      row :user
      row :rating
      row :comment
    end

    active_admin_comments
  end

 
  form do |f|
    f.inputs do
      f.input :book
      f.input :user
      f.input :rating
      f.input :comment
    end
    f.actions
  end
end
