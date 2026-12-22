#!/bin/sh
# Zkopíruje aktuální 3D model na web (bez boční lišty, název RD Ostrožská Lhota) a nahraje na GitHub Pages.
cd "$(dirname "$0")" && cp ../3d_model/varianta_E_3D.html index.html && python3 - <<'PY'
import re
p='index.html'; h=open(p,encoding='utf-8').read()
a="@media(max-width:600px){header{padding:10px 12px}h1{font-size:19px}.seg button{padding:0 9px;font-size:14px}}\n</style>"
h=h.replace(a,a.replace("\n</style>","\n/* web: bez boční lišty */\naside{display:none!important}#app{grid-template-columns:290px minmax(0,1fr)!important}@media(max-width:900px){#app{grid-template-columns:minmax(0,1fr)!important}}\n@media(max-width:900px){#app{grid-template-rows:auto 75vh auto!important}}\n</style>"))
h=re.sub(r'<h1>.*?</h1>','<h1>RD Ostrožská Lhota</h1>',h,count=1,flags=re.S)
h=re.sub(r'<title>.*?</title>','<title>RD Ostrožská Lhota</title>',h,count=1)
open(p,'w',encoding='utf-8').write(h)
PY
git add index.html && git commit -qm "${1:-Aktualizace modelu}" && git push -q
