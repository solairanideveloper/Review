ActiveAdmin.register Book do
  permit_params :title, :author, :genre, :description

  config.filters = false

  index do
    selectable_column
    column :title
    column :author
    column :genre
    column :description
    column "Actions" do |book|
      links = []
      links << link_to("View", resource_path(book))
      links << link_to("Edit", edit_resource_path(book))
      links << link_to("Delete", resource_path(book), method: :delete, data: { confirm: "Are you sure?" })
      safe_join(links, " | ")
    end
  end  
  show do
    attributes_table do
      row :title
      row :author
      row :genre
      row :description
    end
    active_admin_comments  
  end

  form do |f|
    f.inputs do
      f.input :title
      f.input :author
      f.input :genre
      f.input :description
    end
    f.actions
  end
end
