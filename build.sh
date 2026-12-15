#!/bin/bash
# uso: build_sm.sh <fuente.html> <password> <salida index.html>
set -e
W=$(mktemp -d); cp "$1" $W/src.html; cd $W
npx -y staticrypt@3 src.html -p "$2" --short --remember false -d out --template-title "Sin Máscaras · Informe ejecutivo" --template-instructions "Documento confidencial. Introduce la contraseña que te ha enviado Closer Search." --template-button "Entrar" --template-placeholder "Contraseña" --template-color-primary "#C9A84C" --template-color-secondary "#060606" >/dev/null
python3 - "$W/out/src.html" "$3" <<'P'
import sys;s=open(sys.argv[1]).read()
head='<meta name="robots" content="noindex,nofollow,noarchive"><meta name="referrer" content="no-referrer"><script>if(window.top!==window.self){try{window.top.location=window.self.location}catch(e){document.documentElement.innerHTML=""}}</script>'
s=s.replace('<head>','<head>'+head,1);open(sys.argv[2],'w').write(s)
P
