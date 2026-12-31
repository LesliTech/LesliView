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

  def index
    @statuses = { "Paid" => "success", "Pending" => "warning", "Overdue" => "danger" }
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
