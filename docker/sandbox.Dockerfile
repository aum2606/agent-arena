# The image model-written snippets run in (D-044, D-069): the base pinned by digest, plus SymPy because the
# attacker prompt allows it. The worker builds it as arena-sandbox:1 when it is missing. SymPy's version is the
# one in uv.lock. The runtime container has no network; only this build step does.
FROM python:3.13-slim@sha256:168d3a5d10f2152f8e8d77b6843ac82c22a846cfefeef7afdf9aa630404e82a7
RUN pip install --no-cache-dir sympy==1.14.0
