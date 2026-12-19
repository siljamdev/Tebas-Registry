# Tebas Registry [![Publish](https://github.com/siljamdev/Tebas-Registry/actions/workflows/publish.yml/badge.svg)](https://github.com/siljamdev/Tebas-Registry/actions/workflows/publish.yml)  
Official template & plugin registry for [Tebas](https://github.com/siljamdev/Tebas)  
Built for Tebas v1.2.0  
Use the link `https://github.com/siljamdev/Tebas-Registry` for Tebas option `registry.url`  
Download files manually from the [Releases](https://github.com/siljamdev/Tebas-Registry/releases/latest)

## Contributing
Before making a PR, run `build.sh` with the latest tebas version installed and make sure all templates and plugins succesfully build  
Try to keep in mind the [design guidelines](https://github.com/siljamdev/Tebas/blob/main/documentation/designGuidelines.md)   

---

## Available Templates
- [devkitpro3ds](./templates/devkitpro3ds): Create 3DS games with devkitPro
- [dotnet](./templates/dotnet): Create C# projects with dotnet SDK
- [fgrom](./templates/fgrom): Create & run fragroom shaders
- [gcc](./templates/gcc): c projects with incremental builds using gcc
- [html](./templates/html): Create web projects with html files
- [maketbtem](./templates/maketbtem): Template that helps you create Tebas templates that work with the make plugin
- [nasmgcc](./templates/nasmgcc): Build x86 assembly with nasm and c with gcc using make
- [python](./templates/python): Create & execute python projects
- [tbplg](./templates/tbplg): Template that helps you create Tebas plugins
- [tbtem](./templates/tbtem): Template that helps you create Tebas templates

## Available Plugins
- [git](./plugins/git): Handle .gitignore files and git repos
- [license](./plugins/license): Add a LICENSE to your project
- [make](./plugins/make): Build your projects with GNU make
- [projxp](./plugins/projxp): Project resources explorer
- [sharedxp](./plugins/sharedxp): Tebas shared resources explorer
- [stats](./plugins/stats): Visualize your projects stats
- [unirun](./plugins/unirun): Universal run commands
