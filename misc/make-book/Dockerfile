# Build:  docker build -t make-book misc/make-book
# Run:    docker run --rm -v "$PWD":/work -v "$PWD/out":/out make-book [en|he|ts]   (default: en)
#   (run from the repo root; PDFs and the .tex land in ./out)
FROM ubuntu:24.04

ENV DEBIAN_FRONTEND=noninteractive

# Accept the MS core fonts EULA (provides Arial, used by the book fonts)
RUN echo "ttf-mscorefonts-installer msttcorefonts/accepted-mscorefonts-eula select true" | debconf-set-selections \
 && sed -i 's/^Components: main.*/Components: main universe multiverse/' /etc/apt/sources.list.d/ubuntu.sources \
 && apt-get update \
 && apt-get install -y --no-install-recommends \
      ca-certificates python3 python3-venv \
      texlive-luatex texlive-latex-recommended texlive-latex-extra \
      texlive-fonts-recommended texlive-lang-other texlive-plain-generic texlive-humanities \
      fontconfig fonts-freefont-ttf fonts-freefont-otf fonts-lindenhill \
      ttf-mscorefonts-installer locales \
 && locale-gen he_IL.UTF-8 \
 && localedef -i he_IL -f ISO-8859-8 he_IL \
 && fc-cache -f \
 && rm -rf /var/lib/apt/lists/*

# Python deps: lorem-text (imported by make_book.py)
RUN python3 -m venv /opt/venv \
 && /opt/venv/bin/pip install --no-cache-dir lorem-text
ENV PATH="/opt/venv/bin:${PATH}"

ENV LANG=he_IL.UTF-8 LC_ALL=he_IL.UTF-8

# make_book.py reads the repo via ../.. , so the repo is mounted at /work
WORKDIR /work/misc/make-book

# make_book.py writes its output to /tmp; copy results to /out afterwards
ENTRYPOINT ["bash", "-c", "./mk.sh \"$@\" && mkdir -p /out && cp /tmp/output_*.pdf /tmp/output_*.tex /out/ && echo \"Output copied to /out\"", "mk"]
