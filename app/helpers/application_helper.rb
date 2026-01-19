module ApplicationHelper
  # Returns a styled badge for visit types with appropriate colors
  def visit_type_badge(visit_type)
    colors = {
      "Personal Care" => "bg-pink-100 text-pink-800 border-pink-200",
      "Domestic Assistance" => "bg-amber-100 text-amber-800 border-amber-200",
      "Meal Preparation" => "bg-orange-100 text-orange-800 border-orange-200",
      "Social Support" => "bg-purple-100 text-purple-800 border-purple-200",
      "Respite Care" => "bg-blue-100 text-blue-800 border-blue-200",
      "Transport" => "bg-cyan-100 text-cyan-800 border-cyan-200",
      "Nursing Care" => "bg-rose-100 text-rose-800 border-rose-200",
      "Allied Health" => "bg-emerald-100 text-emerald-800 border-emerald-200"
    }

    color_classes = colors[visit_type] || "bg-gray-100 text-gray-800 border-gray-200"

    content_tag(:span, visit_type, class: "inline-flex items-center px-2.5 py-0.5 rounded-full text-xs font-medium border #{color_classes}")
  end

  # Returns initials for avatar placeholder
  def avatar_initials(name)
    name.split.map(&:first).join.upcase[0, 2]
  end

  # Returns a colored avatar based on the name
  def avatar_color(name)
    colors = %w[bg-teal-500 bg-pink-500 bg-amber-500 bg-purple-500 bg-blue-500 bg-emerald-500 bg-rose-500 bg-cyan-500]
    colors[name.sum % colors.length]
  end
end
