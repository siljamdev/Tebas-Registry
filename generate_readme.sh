#!/bin/sh

readme="README.md"

version=$(curl --ssl-no-revoke -fL -H "User-Agent: TebasRegistry" \
https://api.github.com/repos/siljamdev/Tebas/releases/latest \
| grep '"tag_name"' | sed 's/.*"tag_name": *"\([^"]*\)".*/\1/')

echo "Version found: $version"

cat > "$readme" << EOF
# Tebas Registry [![Publish](https://github.com/siljamdev/Tebas-Registry/actions/workflows/publish.yml/badge.svg)](https://github.com/siljamdev/Tebas-Registry/actions/workflows/publish.yml)  
Official template & plugin registry for [Tebas](https://github.com/siljamdev/Tebas)  
Built for Tebas $version  
Use the link \`https://github.com/siljamdev/Tebas-Registry\` for Tebas option \`registry.url\`  
Download files manually from the [Releases](https://github.com/siljamdev/Tebas-Registry/releases/latest)

## Contributing
Before making a PR, run \`build.sh\` with the latest tebas version installed and make sure all templates and plugins succesfully build  
Try to keep in mind the [design guidelines](https://github.com/siljamdev/Tebas/blob/main/documentation/designGuidelines.md)   

---

## Available Templates
EOF

for dir in templates/*/; do
    folder=$(basename "$dir")
    name=$(cat "$dir/name.txt" 2>/dev/null || echo "$folder")
    desc=$(cat "$dir/description.txt" 2>/dev/null)
    if [ -n "$desc" ]; then
        echo "- [$name](./templates/$folder): $desc" >> "$readme"
    else
        echo "- [$name](./templates/$folder)" >> "$readme"
    fi
done

echo "" >> "$readme"
echo "## Available Plugins" >> "$readme"

for dir in plugins/*/; do
    folder=$(basename "$dir")
    name=$(cat "$dir/name.txt" 2>/dev/null || echo "$folder")
    desc=$(cat "$dir/description.txt" 2>/dev/null)
    if [ -n "$desc" ]; then
        echo "- [$name](./plugins/$folder): $desc" >> "$readme"
    else
        echo "- [$name](./plugins/$folder)" >> "$readme"
    fi
done