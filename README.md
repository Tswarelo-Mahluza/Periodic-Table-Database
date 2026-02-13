# Periodic Table Database

A bash script that queries a PostgreSQL periodic table database for chemical element information.

## Usage

```bash
./element.sh <atomic_number|symbol|name>
```

## Examples

```bash
./element.sh 1              # Query by atomic number
./element.sh H              # Query by symbol
./element.sh Hydrogen       # Query by name
```

## Features

- Query elements by atomic number, symbol, or name
- Case-insensitive search
- Displays element properties including mass and melting/boiling points
- Error handling for non-existent elements

## Requirements

- PostgreSQL with periodic_table database
- psql command-line tool

## Database Schema

The script queries the following tables:
- `elements`: Contains atomic_number, symbol, and name
- `properties`: Contains atomic_mass, melting_point_celsius, boiling_point_celsius, and type_id
- `types`: Contains type_id and type (metal, nonmetal, metalloid)
