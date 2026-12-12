# CS 361 - Programming Languages

Joe Sharipov - Fall 2026

Code written for CS 361, organized by language. Each folder has its own
README with the list of files, the slide pages they cover, and how to run
them.

| Folder | Language | Contents |
|--------|----------|----------|
| [sml/](sml/) | Standard ML | All the SML code from the slides, the SML exercises and in-class code, with recorded output |
| [prolog/](prolog/) | Prolog | All the Prolog code from the slides and the Prolog exercises, with 81 unit tests |

## Testing

- **SML:** every file ends with my own test calls. `sml/outputs/` holds the
  output of running each file in SML/NJ.
- **Prolog:** every file ends with PlUnit tests. `prolog/run_tests.sh` runs
  them and saves the results in `prolog/outputs/`.

## Tools

- SML/NJ 110.99.8
- SWI-Prolog 11.0.2
