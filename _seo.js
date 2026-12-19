// Executado pelo Quarto após a renderização. A página inicial usa a raiz do domínio.
const dir = Deno.env.get("QUARTO_PROJECT_OUTPUT_DIR") || "_site";
const sitemap = dir + "/sitemap.xml";
const xml = await Deno.readTextFile(sitemap);
const base = xml.match(/<loc>(https:\/\/[^/]+\/)/)[1];
const home = base + "index.html";
await Deno.writeTextFile(sitemap, xml.replace("<loc>" + home + "</loc>", "<loc>" + base + "</loc>"));

for (const file of Deno.readDirSync(dir)) {
  if (!file.isFile || !file.name.endsWith(".html")) continue;
  const slug = file.name.replace(/(-en)?\.html$/, "");
  const pt = base + (slug === "index" ? "" : slug + ".html");
  const en = base + slug + "-en.html";
  const canonical = file.name.endsWith("-en.html") ? en : pt;
  const path = dir + "/" + file.name;
  const original = await Deno.readTextFile(path);
  const html = original.replace(/<!-- idiomas -->[\s\S]*?<!-- fim idiomas -->\n/g, "");
  const tags = [
    '<!-- idiomas -->',
    '<link rel="canonical" href="' + canonical + '">',
    '<link rel="alternate" hreflang="pt-BR" href="' + pt + '">',
    '<link rel="alternate" hreflang="en" href="' + en + '">',
    '<link rel="alternate" hreflang="x-default" href="' + pt + '">',
    '<!-- fim idiomas -->'
  ].join("\n");
  const result = html.replace("</head>", tags + "\n</head>");
  if (result !== original) await Deno.writeTextFile(path, result);
}
