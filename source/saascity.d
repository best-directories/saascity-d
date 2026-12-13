module saascity;

import std.algorithm : canFind, startsWith;
import std.string : toLower, strip, splitLines;

enum string BASE_URL = "https://saascity.io";
enum string MCP_URL = "https://saascity.io/api/mcp";

struct ReadinessAudit {
    bool hasTitle;
    bool hasDescription;
    bool hasCanonical;
    bool hasOgTitle;
    bool hasOgImage;
    bool hasJsonLd;
    int score;
}

/// Audits raw HTML for essential SaaS pre-launch technical SEO and Open Graph tags.
ReadinessAudit auditHtml(string html) pure @safe {
    auto low = html.toLower();
    bool t = low.canFind("<title>") && low.canFind("</title>");
    bool d = low.canFind(`name="description"`) || low.canFind(`name='description'`);
    bool c = low.canFind(`rel="canonical"`) || low.canFind(`rel='canonical'`);
    bool ot = low.canFind(`property="og:title"`) || low.canFind(`property='og:title'`);
    bool oi = low.canFind(`property="og:image"`) || low.canFind(`property='og:image'`);
    bool ld = low.canFind("application/ld+json");
    int passed = (t ? 1 : 0) + (d ? 1 : 0) + (c ? 1 : 0) + (ot ? 1 : 0) + (oi ? 1 : 0) + (ld ? 1 : 0);
    return ReadinessAudit(t, d, c, ot, oi, ld, (passed * 100) / 6);
}

/// Returns true if robots.txt explicitly disallows `/` for the specified crawler user-agent.
bool crawlerDisallowed(string robotsTxt, string agent) pure @safe {
    auto target = agent.toLower();
    bool active = false;
    foreach (raw; robotsTxt.splitLines()) {
        auto line = raw.strip();
        if (line.length == 0 || line[0] == '#') continue;
        auto low = line.toLower();
        if (low.startsWith("user-agent:")) {
            auto ua = low["user-agent:".length .. $].strip();
            active = (ua == target || ua == "*");
        } else if (active && low.startsWith("disallow:")) {
            if (line["disallow:".length .. $].strip() == "/") return true;
        }
    }
    return false;
}
