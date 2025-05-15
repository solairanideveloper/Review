ActiveAdmin.register User do
  
  config.filters = false
 
 permit_params :name, :email, :bio, :admin

  index do
    selectable_column
    column :name
    column :email
    column :bio
    column :admin
     column "Actions" do |review|
      links = []
      links << link_to("View", resource_path(review))
      links << link_to("Edit", edit_resource_path(review))
      links << link_to("Delete", resource_path(review), method: :delete, data: { confirm: "Are you sure?" })
      safe_join(links, " | ")
    end
  end
end
