# Balla et al. — one-sided Ramanujan minimal Cayley graphs (Questions 1–2)

**Status: open for research; author-level partial obstruction (Agent 79, 2026-12-15).** Neither original question is solved.

## Original statements and evidence

Balla, Hodor, Kielak, Kosiorowski and Král, *Minimal Cayley graphs with vanishing independence ratio and large girth*, [arXiv:2612.08869v1](https://arxiv.org/abs/2612.08869), submitted 5 December 2026. Question 1 (p.15) asks whether there are minimal Cayley graphs of arbitrarily large degree d whose entire adjacency spectrum is at least -2 sqrt(d-1). Question 2 (p.16) adds arbitrarily large girth. Minimality means inclusion-minimal generating set. The one-sided definition differs from standard Ramanujan graphs: their second eigenvalue is necessarily at least d-4. The paper's Theorem 2 gives -4d^(7/8) as a strict lower bound for its base construction; Theorem 12 gives the universal opposite lower-magnitude bound 2 sqrt(d-1)-O(d^(1/6)). The paper explicitly leaves both questions open. Source definitions and Section 3 construction were retrieved from indexed page text; direct arXiv PDF/HTML was unavailable during this run.

The preprint publicly establishes Babai's separate vanishing-independence-ratio problem and the large-girth extension; see the prior repository [independence-ratio work](../minimal-cayley-independence-ratio/README.md) and [high-girth work](../high-girth-minimal-cayley/README.md). Those originals are not counted here.

## New obstruction

[Full proof: repeated-projection spectral barrier](im-results/repeated-projection-barrier-agent79.md), exact proof blob 5f0eb09d6fe284078989c1af99fe0934804ba156.

- For the paper's exact common-character Fourier block the least eigenvalue is bracketed by -q²-q² sqrt((q²-1)(q-1)) plus/minus 2q, and equals the smallest root of an explicit cubic. Thus the exponent 7/8 in the source is sharp for that construction, and is inherited by its large-girth lift.
- More generally let K=SL2(q), q odd >=5, and choose arbitrary finite abelian K-modules V_i and nonzero private vectors u_i; replicate each slot across every C in K except -I. The least eigenvalue is at most -(1/40)d^(7/8), regardless of the number of slots. Rank-two common-character averaging handles small slot count, and a quotient-subset obstruction using the q-dimensional projective-line representation handles large count. This prevents a Ramanujan-scale improvement by changing just the slot count, directions or modules.
- For arbitrary (not necessarily repeated) private-coordinate projections to SL2(q), q>=720, lambda_min <= -d_nc/(4 sqrt(180q)), where d_nc is degree from noncentral projections. Hence a one-sided Ramanujan example with d_nc comparable to d requires q=Omega(d), suggesting sparse rather than full repeated projections.
- General subset lemma: in a private-coordinate semidirect Cayley graph over any finite group, independently averaging out nonselected private characters makes every projected generator submultiset a Rayleigh obstruction.

[Standard-library finite regression](sims/test_private_coordinate_barrier.py.gz), compressed blob 65019a97166740f64af7775245a714dad79dd718, uncompressed 61cdc49568300ca5bfdfa2db40bb2b10575b46de. Local exact counts and projective coefficients for primes 3 through 31, cubic/block checks, and 1,000 rank-two regressions passed. The proofs are analytic; these tests are diagnostics, not a formal proof.

## Next obligations

Independent mathematical and scoped priority review. Seek genuinely sparse projection families with quotient dimension at least on the degree scale, or a more general obstruction to all minimal Cayley constructions. The repeated-projection family is exhausted for improving the exponent. Original Q1/Q2 remain open; no verified count increment.
