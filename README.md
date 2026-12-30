# Identicon

Opens a PNG file populated with an identicon derived from:

- an input string (arbitrary)
- a dimension (number of squares across and down)
- a size (overall width and height in pixels)

*Based on the course [The Complete Elixir and Phoenix Bootcamp](https://www.udemy.com/the-complete-elixir-and-phoenix-bootcamp-and-tutorial/) by Stephen Grider.*

## Installation & Usage

Install the escript directly from Hex:

```bash
mix escript.install hex identikon
```

Or build and install `Identicon` locally from source:

```bash
git clone https://github.com/RaymondLoranger/identicon
cd identicon
mix deps.get
mix escript.build
mix escript.install
```

You can now run the application like so:

```bash
ic kiwi 7
ic pineapple 9 --size 350 --duration 7 --bell
ic orange 7 -s 300 -d 6
ic guava --no-bell --no-help
ic --help
```

#### Example 1

```bash
# Creates file "kiwi 250px 7x7.png" and opens it for 3 seconds.
ic kiwi 7
```
![Kiwi 250px 7x7 identicon](images/kiwi%20250px%207x7.png)

#### Example 2

```bash
# Creates file "pineapple 350px 9x9.png" and opens it for 7 seconds.
ic pineapple 9 --size 350 --duration 7 --bell
```
![Pineapple 350px 9x9 identicon](images/pineapple%20350px%209x9.png)

#### Example 3

```bash
# Creates file "orange 300px 7x7.png" and opens it for 6 seconds.
ic orange 7 -s 300 -d 6
```
![Orange 300px 7x7 identicon](images/orange%20300px%207x7.png)

#### Example 4

```bash
# Creates file "guava 250px 5x5.png" and opens it for 3 seconds.
ic guava --no-bell --no-help
```
![Guava 250px 5x5 identicon](images/guava%20250px%205x5.png)

#### Example 5

```bash
# Prints info on the escript command's usage and syntax.
ic --help
```
![Command usage and syntax](images/ic%20help.png)

