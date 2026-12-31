require "minitest/autorun"

class StylesheetTest < Minitest::Test
    def test_compiled_styles_use_the_global_theme_without_prefixed_copies
        css = File.read(File.expand_path("../app/assets/stylesheets/lesli_view/view.css", __dir__))

        # Component rules use LesliAssets tokens without redefining the global theme.
        refute_includes css, "var(--lesliview-"
        refute_match(/--(?:lesliview-|color-|text-|spacing|lesli-)[\w-]*\s*:/, css)
        assert_includes css, "var(--lesli-color-primary)"
        assert_includes css, "var(--lesli-color-primary-soft)"
        assert_includes css, "var(--lesli-color-primary-strong)"
        assert_includes css, "var(--lesli-color-info-500)"
        refute_includes css, "var(--color-sky-"
        refute_includes css, "var(--color-blue-"
        assert_includes css, ".lesli-panel-dialog"
        assert_includes css, "@media (pointer: coarse)"
        assert_includes css, "@media (prefers-reduced-motion: reduce)"
        assert_includes css, ".lesli-button.is-loading"
        assert_includes css, ".lesli-table mark.is-success"
        refute_includes css, "var(--color-slate-"
        refute_includes css, ".lesliview"
        refute_match(/\.(?:flex|grid|hidden|text-sm)\s*\{/, css)
        refute_match(/\.flex-col\s*\{/, css)
        assert_includes css, ".lesli-timeline-entry:last-child .lesli-timeline-connector"
        assert_includes css, ".lesli-navigation-sidebar-mobile[open] .lesli-navigation-sidebar-chevron"
        assert_includes css, "@media (width >= 40rem)"
        assert_match(/max-width: var\(--container-2xl(?:,|\))/, css)
    end
end
