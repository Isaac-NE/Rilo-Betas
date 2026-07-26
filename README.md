# slugify

A tiny, dependency-free shell utility that turns arbitrary text into a clean
URL slug.

```bash
$ ./slugify.sh "Hello World"
hello-world

$ ./slugify.sh "  Special!!! Chars  "
special-chars
```

## Rules

- Lowercases all letters
- Replaces any run of non-alphanumeric characters with a single hyphen
- Trims leading and trailing hyphens

## Running the tests

```bash
./tests/test_slugify.sh
```
