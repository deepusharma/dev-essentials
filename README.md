# dev-essentials

Shared dev resources and setup scripts.

## Structure
```
node/          # Node.js packages
python/        # Python wheels/packages  
software/      # Installers and executables
scripts/       # Install helper scripts
manifest.json  # Index of all available packages
```

## How to use

### Prisma Engines (Node.js - Windows)
```powershell
git clone https://github.com/YOURNAME/dev-essentials
cd dev-essentials
.\scripts\install-prisma-engines.ps1 -ProjectPath "C:\dev\yourproject"
```

## How to add a new package
1. Download on a machine with open internet
2. Zip the relevant files
3. Place in the correct folder (node/python/software)
4. Add an entry to manifest.json
5. Add an install script under scripts/ if needed
6. Commit and push

## Package Index
| Package | Version | Platform | Type | Notes |
|---------|---------|----------|------|-------|
| prisma-engines | 6.19.2 | windows | node | Prisma ORM engine binaries |
