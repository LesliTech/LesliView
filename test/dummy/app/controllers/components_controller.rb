# frozen_string_literal: true

# In-memory examples for the dummy host only.
class ComponentsController < ApplicationController
  INVOICES = [
    ["Monte Verde", "Paid", 1850], ["Taller Norte", "Pending", 3200],
    ["Estudio Prado", "Overdue", 875], ["Café del Lago", "Paid", 1450],
    ["Hotel Alameda", "Pending", 5200], ["Clínica Central", "Paid", 940],
    ["Mercado Sur", "Overdue", 2650], ["Imprenta Luna", "Paid", 1250],
    ["Grupo Sol", "Pending", 1800], ["Casa Rivera", "Paid", 4300]
  ].freeze

  FORM_EXAMPLES = { "login" => "Sign in", "customer" => "Customer details", "administration" => "Account settings" }.freeze

  def index
    @example = params[:form].presence_in(FORM_EXAMPLES.keys)
    return render :forms if @example

    @statuses = { "Paid" => "success", "Pending" => "warning", "Overdue" => "danger" }
    @tab = params[:tab].presence_in(%w[controls navigation])
    @views = [
      [nil, "Invoices", "ri-file-list-3-line"],
      ["Pending", "Pending", "ri-time-line"],
      ["Paid", "Paid", "ri-checkbox-circle-line"],
      ["Overdue", "Overdue", "ri-alarm-warning-line"]
    ].map do |status, label, icon|
      {
        label:, icon:, selected: params[:status].presence == status,
        path: components_path({ status:, search: params[:search].presence }.compact),
        count: INVOICES.count { |_, state, _| status.nil? || status == state }
      }
    end
    matches = INVOICES.each_with_index.select do |(client, status, _), index|
      (params[:status].blank? || params[:status] == status) &&
        "#{client} #{1048 - index}".downcase.include?(params[:search].to_s.downcase)
    end

    pages = [matches.size.fdiv(6).ceil, 1].max
    page = params[:page].to_i.clamp(1, pages)
    @invoices = matches.slice((page - 1) * 6, 6)
    @pagination = { page: page, pages: pages, total: matches.size, results: @invoices.size }
  end
end
