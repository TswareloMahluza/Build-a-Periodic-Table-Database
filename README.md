# Periodic Table Database Project

This project contains a periodic table database and a script to query element information.

## Files

- `element.sh` - Bash script to query element information
- `periodic_table.sql` - Database dump with all schema and data

## Usage

```
./element.sh <atomic_number|symbol|name>
```

Examples:
- `./element.sh 1` - Query by atomic number
- `./element.sh H` - Query by symbol
- `./element.sh Hydrogen` - Query by name

## Database Schema

The database contains three tables:
- `elements` - Element names, symbols, and atomic numbers
- `types` - Element type categories (metal, nonmetal, metalloid)
- `properties` - Element physical properties including atomic mass, melting point, and boiling point
