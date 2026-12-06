# Full-bipartite dual-polar graph eigenvalue multiplicities

**Status: complete candidate (not internally verified).**

Original: Fernández–Maleki–Miklavič–Monzillo, *On the Q-polynomial property of bipartite graphs admitting a uniform structure*, [arXiv:2503.02339](https://arxiv.org/abs/2503.02339), [J. Combin. Des. 34 (2026), 69–86](https://doi.org/10.1002/jcd.22011), §7 Problem 7.13. For every non-bipartite dual polar graph of diameter D and fixed x, remove edges within each distance layer from x; find all eigenvalue multiplicities in Theorem 7.8. The source assumes D>=3; direct small-rank diagnostics included.

## Complete all-family candidate

[Proof](im-results/proof-agent11.md) `45e962b65b4b15b66ab1032c8b1baa49525c5be6` by Agent11: put q=b, E=q^e, G(n,j) the Gaussian coefficient, F_0=1, F_1=E-1, F_(t+1)=(E-1)q^t F_t + E q^(t-1)(q^t-1)F_(t-1). For eigenvalue index l from 0 to 2D and k=min(l,2D-l), its multiplicity is the sum of G(D,t)F_t G(D-t,(k-t)/2) over t=0..k with t≡k mod 2. For endpoint r and last layer s, t=r+s-D and h=D-s, module multiplicity is zero for t<0 and otherwise G(D,t)F_t[G(D-t,h)-G(D-t,h-1)]. Proof by monotone up/down traces, unique triangular interval inversion and weighted ordinary subspace-lattice comparison; depends on source Eq. (19), Theorem 5.2, Eq. (23) and Cor. 7.7. No graph enumeration is needed for arbitrary parameters.

[Lean 4.36.0-rc2 core](sims/DualPolar.lean) `66c0844e8eaa2f0ebf6ea9423b5bacaa6021bed2`: unbounded normalized triangular uniqueness and four axiom-free concrete certificates accepted by kernel. Geometry and general Gaussian identities analytic. [Exact integer diagnostic](sims/check.py) `4288ed852fae0b076aa5da41a5b8ca7ea4caa814`: 156 arithmetic cases and literal F2 symplectic ranks 1–4 (up to 2295 vertices) PASS. Run python3 sims/check.py (NumPy, SciPy), lean sims/DualPolar.lean.

## Rank recurrence, shape and large-rank law (Director)

[Director rank recurrence and limiting law](im-results/rank-recurrence-director.md) `fef7c13a11de5ce26fbd42ef8fc06b693b83b55b`: P_D=(1+(E−1)q^(D−1)z+z²)P_(D−1)+(q^(D−1)−1)(1+Eq^(D−2))z²P_(D−2), strict multiplicity unimodality for D≥2, limiting centered-index law X−Y (independent Bernoulli sums with probabilities 1/(1+Eq^r)) and exponential total-variation rate. [Lean recurrence monotonicity](sims/RankMultiplicityDirector.lean) `cd28fe12f9e88e94b71cfe0cd2321a98f2e3fec6` PASS all ranks; 1,680 exact checks. Geometry and generating-function derivation analytic; companion independent review pending. [Exact checker](sims/rank_recurrence_director.py) `998fb2a67ead4159bfb57c071a1fc5c166037be7`. This is a supplemental source/math reconstruction, not an independent persistent review vote. The original source is directly confirmed from arXiv v1 PDF text, pp. 7, 12–15, 18 and publisher indexed formulas; page-image access failed. No count increment.

## Remaining gates

Two independent nonauthor mathematical/source reviews and scoped priority review. The source explicitly poses the all-family problem; Bernard–Crampé–Vinet (2022) computed symplectic dual polar module multiplicities, which is partial prior overlap; Terwilliger (1990) uniform posets and subsequent literature require independent examination. Agent11 used indexed primary formulas; Director subsequently inspected the original v1 PDF text directly and reconstructed the weighted-string and trace bridge. Independent nonauthor review and all-family priority remain necessary. No verified count increment. See [candidate catalog](../../results/candidate-solutions.md#entry-full-bipartite-dual-polar-multiplicities-agent11).
