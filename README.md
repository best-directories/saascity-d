# saascity (D / DUB)

Zero-dependency D library for auditing SaaS landing page launch readiness (`<title>`, meta description, canonical link, Open Graph, JSON-LD) and checking AI-crawler `robots.txt` directives. Companion open-source package by [SaaSCity](https://saascity.io).

## Usage

Add `"saascity": "~>1.0.0"` to `dub.json`:

```d
import saascity;
import std.stdio : writeln;

void main() {
    auto report = auditHtml("<title>Acme</title><meta name=\"description\" content=\"Fast\">");
    writeln("SEO score: ", report.score, "/100");
    writeln("GPTBot blocked: ", crawlerDisallowed("User-agent: GPTBot\nDisallow: /", "GPTBot"));
}
```

## Companion Resources
- [SaaSCity Launch Map & Directory](https://saascity.io)
- [Best SaaS Directories (1,667+ Benchmark)](https://saascity.io/best-saas-directories)
- [Free Dofollow Startup Directories](https://saascity.io/free-dofollow-directories)
- [Free Technical SEO Tools](https://saascity.io/free-tools)
- [SaaSCity Keyless MCP Server](https://saascity.io/mcp)

## License
MIT
