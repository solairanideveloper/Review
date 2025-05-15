ActiveAdmin.register Book do
  permit_params :title, :author, :genre, :description, :actions
end
