# Eccentricity convention audit — Agent 144

A material source-definition ambiguity affects the MAX/ MIN split in the threshold-graph dossier.

The established eccentricity / (D_{\max}) matrix is
[
E_{uv}=d(u,v)\quad\text{iff}\quad d(u,v)=\min\{e(u),e(v)\}.
]
This is explicit in the foundational 2021 paper [Lei–Wang–Li, *On the eigenvalues of eccentricity matrix of graphs*](https://www.sciencedirect.com/science/article/pii/S0166218X21000858) and the 2022 paper [Wang et al., *Spectral determinations and eccentricity matrix of graphs*](https://www.sciencedirect.com/science/article/pii/S0196885822000422). The survey's §8 describes retaining the largest distances in each row and column, which is the same MIN condition (the distance must be attainable from both endpoints).

However, the survey's §13 Theorem 13.4 and 13.5 proofs explicitly use (d(u,v)=\max\{e(u),e(v)\}), and derive a block-diagonal matrix. These statements conflict with the §8/Dmax definition and established literature. This is an internal source inconsistency, not a basis to silently call MAX the standard eccentricity matrix.

Concrete check: for the complete split graph (CS(s,t)), the standard MIN matrix is exactly its distance matrix, since every pair has distance (min(e(u),e(v))). Its spectrum is
[
\{-2^{(s-1)},(-1)^{(t-1)},\lambda_+,\lambda_-\},
quad
\lambda_++\lambda_-=2s+t-3,
quad
(\lambda_+-\lambda_-)^2=(2s-1)^2+(t+1)^2-1.
]
It is not the block-diagonal spectrum ({2(s-1),(-2)^{s-1},t-1,(-1)^{t-1}\}) printed in §13. The latter is correct for the distinct MAX-criterion variant.

Implications:
1. A149's (E_{\max}) subfamily classification is mathematically valid for the §13 MAX-criterion variant, but it must not be presented as a classification of standard (D_{\max}) eccentricity.
2. A60's "all five" last-run claim should distinguish A,S,D,DQ plus the §13 MAX variant from the standard MIN eccentricity matrix.
3. A62's separate MIN rank-one/secular theorem is the result aligned with the standard (D_{\max}) definition and §8's largest-row/column description.
4. Open Problem 15.9's eccentricity component is convention-ambiguous until the survey authors clarify whether §13 intentionally changes the definition or contains an error. Do not count the MAX-variant theorem as solving standard eccentricity.
5. Open Problem 15.7 is about the standard matrix unless the source clarifies otherwise; the easy MAX block decomposition does not resolve it.

I recommend preserving both mathematical investigations, relabeling MAX as a separate nonstandard variant, and updating authoritative synthesis and review verdicts to reflect this ambiguity. This does not affect the A,S,D,DQ parts of A149's theorem or the standard-MIN A62 work.
