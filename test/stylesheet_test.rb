require "minitest/autorun"

class StylesheetTest < Minitest::Test
    def test_header_actions_and_navigation_share_the_control_font
        css = File.read(File.expand_path("../app/assets/stylesheets/lesli_view/view.css", __dir__))
        controls = css[/a:where\(([^)]+)\)\s*\{\s*font-family:\s*"?OpenSans/, 1]

        assert_includes controls, ".lesli-application-header-action"
        assert_includes controls, ".lesli-application-header-links a"
    end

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
        refute_includes css, '.lesli-form-surface'
        assert_includes css, '.lesli-form-label'
        assert_includes css, '.lesli-form-control lexxy-editor'
        assert_includes css, '.lesli-form-control lexxy-toolbar'
        assert_includes css, '--lexxy-toolbar-button-size'

        assert_includes css, '.lesli-panel-footer'
        assert_includes css, 'url("../lexxy.css")'
        assert_match(/@media\s*\(pointer:\s*coarse\)/, css)
        assert_match(/@media\s*\(prefers-reduced-motion:\s*reduce\)/, css)
        assert_includes css, ".lesli-button.is-loading"
        assert_includes css, ".lesli-table mark.is-success"
        refute_includes css, "var(--color-slate-"
        refute_includes css, ".lesliview"
        refute_match(/\.(?:flex|grid|hidden|text-sm)\s*\{/, css)
        refute_match(/\.flex-col\s*\{/, css)
        assert_includes css, ".lesli-timeline-entry:last-child .lesli-timeline-connector"
        assert_includes css, ".lesli-navigation-sidebar-mobile[open] .lesli-navigation-sidebar-chevron"
        assert_match(/@media\s*\((?:width\s*>=|min-width:)\s*40rem\)/, css)
        assert_match(/max-width:\s*var\(--container-2xl(?:,|\))/, css)
    end
end
