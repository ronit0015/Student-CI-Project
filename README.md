# Student-CI-Project

A small Python calculator used to practise Continuous Integration with Jenkins and GitHub webhooks (CMSC 426, In-Class Activity 3).

Every push to `main` makes GitHub notify Jenkins. Jenkins then pulls the code, runs the app and runs the unit tests. If any test fails, the build is marked as failed.

## Project layout

```
Student-CI-Project/
├── app/
│   ├── __init__.py
│   └── calculator.py      # add, subtract, multiply, divide
├── tests/
│   ├── __init__.py
│   └── test_calculator.py # unittest test cases
├── build.bat              # the commands Jenkins runs
├── .gitignore
└── README.md
```

## Requirements

- Python 3.8 or newer (no extra packages needed)
- Git
- Jenkins (LTS) with the Git and GitHub plugins, for the CI part

## Running it locally

From the project folder:

```
python -m app.calculator
python -m unittest discover -s tests -t . -v
```

Or run the same steps Jenkins runs:

```
build.bat
```
git add .
git commit -m "Experiment 2: update README"
git push

## How the CI works

1. A developer pushes a commit to GitHub.
2. GitHub sends a webhook (`push` event, `application/json`) to `https://<public-url>/github-webhook/`.
3. Jenkins job `Student-CI-Project` checks out the `main` branch.
4. Jenkins runs `build.bat`, which runs the app and then the tests.
5. If the tests pass, the build is SUCCESS. If they fail, `build.bat` exits with code 1 and the build is FAILURE.

## Notes

- No passwords, tokens or webhook secrets are stored in this repository.
