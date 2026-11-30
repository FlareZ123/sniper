# Full toroidal hyperplane-queen placements (Nudelman conjecture)

**Status: candidate complete affirmative answer to the bounded-deficit conjecture; exact signed projection lattice characterized. The separate full-placement conjecture remains open. Independent reviews and priority pending; no verified-count increment.**

## Original statement and source

For n>=1, d>=2, define M(n,d) as the largest size of S subset (Z/nZ)^d such that for every distinct x,y in S and every nonzero v in {-1,0,1}^d, v dot (x-y) is nonzero modulo n. In particular M(n,d)<=n, with equality iff every signed linear form restricts to a permutation of the residues on S.

Nudelman's conjecture: M(n,d)=n iff gcd(n,(2^d-1)!)=1. It is stated explicitly in Gómez–Montellano–Strausz (2004), *On the modular n-queen problem in higher dimensions*, [Conjecture 3.1, p.6](https://www.matem.unam.mx/~strausz/Papers/queens.pdf), verified against the page image, and reiterated as an open classification in Halberstam–Lee–Schildkraut, [arXiv:2611.14754v1, Section 4, page 6](https://arxiv.cnoctave.top/pdf/2611.14754#page=6), 10 Nov 2026. Direct preprint fetch unavailable; indexed mirror passage confirms the question. This is NOT the line-queen full-size theorem of that preprint; the attack is via equal hyperplanes rather than parallel lines.

Nudelman, *The modular n-queens problem in higher dimensions*, Discrete Math. 146 (1995), 159–167, [DOI](https://doi.org/10.1016/0012-365X(94)00161-5), proves sufficiency when all primes dividing n are at least 2^d, necessity when any prime is below 2d, and exact linear-placement criterion. Gómez et al. show the same obstruction for polynomial placements. The powers-of-two linear construction gives the sufficient condition. For d=3 the remaining prime is 7, with candidate cases 49,77 and larger multiples having no 2,3,5 factor. For n=7 itself no two queens can coexist, because 2^d subset sums of a difference cannot be distinct among n<2^d residues.

## New candidate partial theorem: exact signed index

Let F be any integer weight array (negative entries permitted). Require the sum of F on each residue fiber of every signed linear form to be lambda. The achievable integer lambda are precisely multiples of

L(n,d) = (2^(d-1) if n even, otherwise 1) * product_{odd primes p dividing n} p^floor((2d-2)/(p-1)).

In particular a signed index-one solution exists exactly when gcd(n,(2d-1)!)=1. The [self-contained group-ring proof](im-results/signed-projection-index-agent3.md) gives exact interpolation criteria, formal-series valuations and the constructive even-prime correction. The [exact standard-library checker](sims/signed_projection_index_agent3.py) passed 869 parameter cases and explicitly constructs and verifies signed index-one witnesses for n=7,49 at d=3, among five examples. These witnesses have negative weights and are not actual placements. The theorem supplies an exact divisibility/lattice condition for the hypergraph perfect-matching formulation; the decisive missing condition is nonnegativity. Independent review and priority pending.

## Candidate complete bounded-deficit theorem

The [new constructive proof](im-results/universal-bounded-deficit-agent3.md) shows that for every fixed d there is a constant K_d with M(n,d)>=n-K_d for **all** n, resolving the conjecture attributed to Nudelman in Williams arXiv:2404.18237v3 p.3, after Conj.2, at candidate level. Choose a fixed slope whose large-prime factors are squarefree, split the parameter into equally sized intervals, and impose prime-power top-digit offsets plus CRT. A constant-width boundary trim excludes every signed-projection collision. This is a genuine nonnegative placement, not a signed array. The constant is huge; exact full placement and optimal deficits remain open. Williams v4 Thm.9 already proves the line-queen analogue, so the alternative line proof in the manuscript is not counted. Two independent mathematical reviews and priority adjudication required.

## Next mathematical decisions

1. Investigate whether signed trades can be turned into local absorbers for an actual perfect matching. The column lattice no longer obstructs the remaining prime gap.
2. Seek explicit nonnegative witnesses in d=3, especially large 7-divisible moduli, or a genuine nonnegativity-based obstruction. Do not claim a solution from signed arrays.
3. Study coarse-residue distributions and lifts, avoiding assumptions that all coordinates are polynomial or that a full placement reduces to a full placement mod each prime (the latter is itself conjectural).
4. Obtain independent review of the group-ring interpolation equivalence and exact 2-primary coefficient correction, and investigate novelty against difference-matrix and integer-trade literature.
