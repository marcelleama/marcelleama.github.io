function Pandoc(doc)
  local page = pandoc.path.filename(quarto.doc.input_file):gsub("%.qmd$", "")
  local en = page:match("%-en$") ~= nil
  local key = page:gsub("%-en$", "")
  local labels = en and {"Home","About","Research","Consulting","Teaching","Media","CV","Contact"}
                    or {"Início","Sobre","Pesquisa","Consultoria","Ensino","Na mídia","CV","Contato"}
  local html = '<nav aria-label="' .. (en and "Main" or "Principal") .. '"><div class="links">'
  for i,slug in ipairs({"index","about","research","consulting","teaching","media","cv","contact"}) do
    html = html .. '<a href="' .. slug .. (en and "-en" or "") .. '.html"' ..
      (slug == key and ' aria-current="page"' or '') .. '>' .. labels[i] .. '</a>'
  end
  html = html .. '</div><div class="languages"><a lang="pt-BR" href="' .. key .. '.html"' ..
    (en and '' or ' aria-current="true"') .. '>PT</a> / <a lang="en" href="' .. key .. '-en.html"' ..
    (en and ' aria-current="true"' or '') .. '>EN</a></div></nav>'
  doc.blocks:insert(1,pandoc.RawBlock("html", html))
  local label = en and "Photoshoot credits" or "Créditos do ensaio fotográfico"
  local credits = '<footer class="photo-credits"><span>' .. label .. '</span>'
    .. ' <a href="https://www.instagram.com/impar.fotografiacorporativa/">@impar.fotografiacorporativa</a>'
    .. ' <a href="https://www.instagram.com/casalume_piedade/">@casalume_piedade</a></footer>'
  doc.blocks:insert(pandoc.RawBlock("html", credits))
  return doc
end
