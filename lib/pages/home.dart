import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

class Home extends StatelessComponent {
  const Home({super.key});

  @override
  Component build(BuildContext context) {
    return div(classes: 'landing-container', [
      // Header / Nav
      header(classes: 'navbar', [
        div(classes: 'logo-container', [
          img(src: 'images/logo.png', classes: 'logo'),
          span(classes: 'logo-text', [.text('Flutter Intl Editor')]),
        ]),
        a(href: 'https://github.com/romedlo/flutter-intl-editor', target: Target.blank, classes: 'btn btn-secondary', [
          span(classes: 'material-symbols-outlined', [.text('code')]),
          .text('Visit Repository'),
        ]),
      ]),

      // Hero Section
      section(classes: 'hero', [
        div(classes: 'hero-content', [
          h1(classes: 'hero-title', [
            span(classes: 'text-gradient', [.text('Localizations')]),
            .text(' made easy for'),
            span(classes: 'text-gradient', [.text(' Flutter')]),
          ]),
          p(classes: 'hero-subtitle', [
            .text(
              'A visual editor for .arb files right inside VS Code. Manage your translations efficiently with a easy-to-use table view, and features like grammar check, search, shortcuts, and more.',
            ),
          ]),
          div(classes: 'hero-actions', [
            a(href: 'https://marketplace.visualstudio.com/items?itemName=medlosoft.flutter-intl-editor', classes: 'btn btn-primary btn-large', [
              span(classes: 'material-symbols-outlined', [.text('download')]),
              .text('Download for VS Code'),
            ]),
            a(href: '#features', classes: 'btn btn-secondary btn-large', [
              span(classes: 'material-symbols-outlined', [.text('explore')]),
              .text('Explore Features'),
            ]),
          ]),
        ]),
        div(classes: 'hero-image-wrapper', [
          img(src: 'images/demo.gif', classes: 'hero-image'),
        ]),
      ]),

      // Features Section
      section(id: 'features', classes: 'features', [
        h2(classes: 'section-title', [.text('Supercharge your Workflow')]),
        div(classes: 'features-grid', [
          _buildFeatureCard(
            'Side-by-Side Table View',
            'Manage your translations in a clean, easy-to-read table with rows and columns for each language.',
            'table_view.png',
          ),
          _buildFeatureCard(
            'Built-in Grammar Check',
            'Avoid typos and mistakes with built-in grammar checking for your localized strings.',
            'grammar_check.png',
          ),
          _buildFeatureCard(
            'Spot Missing Translations',
            'Quickly identify and focus on incomplete localizations across all your supported languages.',
            'filter_missing.png',
          ),
          _buildFeatureCard(
            'Text Search',
            'Find exact keys or translation texts instantly, no matter how large your .arb files grow.',
            'search.png',
          ),
          _buildFeatureCard(
            'Templates & Variables',
            'Seamlessly manage messages, placeholders, and plural forms in your strings.',
            'placeholder.png',
          ),
           _buildFeatureCard(
            'Changes History',
            'Easily rollback mistakes with undo/redo support using keyboard shortcuts.',
            'control_z.png',
          ),
        ]),
      ]),

      // Comparison Section
      section(classes: 'mockup-section', [
        h2(classes: 'section-title', [.text('See the Difference')]),
        div(classes: 'browser-mockup', [
          div(classes: 'browser-header', [
            div(classes: 'browser-dot dot-red', []),
            div(classes: 'browser-dot dot-yellow', []),
            div(classes: 'browser-dot dot-green', []),
          ]),
          div(classes: 'comparison-container', attributes: {'onmousemove': 'updateSlider(event)'}, [
            img(src: 'images/after.png', classes: 'image-before'),
            img(src: 'images/before.png', classes: 'image-after'),
            div(classes: 'slider-line', [])
          ])
        ])
      ]),

      // Footer
      footer(classes: 'footer', [
        p([.text('Made with ❤️ by MedLoSoft 2026')]),
        div(classes: 'footer-links', [
          img(src: 'images/github-white-ic.webp', alt: 'GitHub', width: 24, height: 24),
          a(href: 'https://github.com/romedlo', target: Target.blank, classes: 'footer-link', [.text('GitHub')]),
          span([.text(' • ')]),
          img(src: 'images/linked-in-ic.webp', alt: 'LinkedIn', width: 32, height: 32),
          a(href: 'https://linkedin.com/in/robert-medlo', target: Target.blank, classes: 'footer-link', [
            .text('LinkedIn'),
          ]),
        ]),
      ]),

      script(src: 'app.js?v=2'),
    ]);
  }

  Component _buildFeatureCard(String title, String description, String image) {
    return div(classes: 'feature-card', [
      img(src: 'images/feat/$image', classes: 'feature-image'),
      h3(classes: 'feature-title', [.text(title)]),
      p(classes: 'feature-desc', [.text(description)]),
    ]);
  }
}
