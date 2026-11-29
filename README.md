# Analyzing-Amazon-Reviews-fixed

![CI](https://github.com/MedhatSedhom/Analyzing-Amazon-Reviews-fixed/actions/workflows/ci.yml/badge.svg)

Topic modelling of Amazon product reviews with **LDA (gensim / MALLET)** and **Brown clustering**, including a vagueness analysis. Upgraded version of my 2021 [Analyzing-Amazon-Reviews](https://github.com/MedhatSedhom/Analyzing-Amazon-Reviews).

## What changed

| Original (2021) | Fixed |
|---|---|
| Two near-identical Docker setups and two copies of the 85 MB dataset | one image, one `data/` folder, `docker compose up` |
| Ubuntu 20.04, Python 3.8, 70 pinned 2021 packages (gensim 3.8, notebook 6) | Python 3.12, gensim 4, notebook 7, 9 direct dependencies |
| MALLET and brown-cluster source copied into the repo | downloaded from their official sources at build time, credited below |
| Java 8, Jupyter as root | headless JRE, unprivileged user |
| no CI | GitHub Actions builds the image and smoke-tests the imports |

## Run

```sh
docker compose up --build
```

Open http://localhost:8888 and use the token printed in the terminal. Inside the container `MALLET_HOME` and `BROWN_CLUSTER` point to the installed tools.

## Third-party tools

- [brown-cluster](https://github.com/percyliang/brown-cluster) by Percy Liang
- [MALLET](http://mallet.cs.umass.edu) by UMass Amherst (Common Public License / EPL)

## License

The notebooks and code in this repo are MIT, see [LICENSE](LICENSE). Third-party tools keep their own licenses.
