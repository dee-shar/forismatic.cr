# forismatic.cr
Web-API for [forismatic.com](https://forismatic.com/en/) a free public API that provides inspirational quotes in various languages

## Example
```cr
require "./forismatic"

forismatic = Forismatic.new
random_quote = forismatic.get_random_quote()
puts random_quote
```
