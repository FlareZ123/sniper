# Generic universality and finite-field sampling of Kaczmarz Kac absorption

3 December 2026. **Unleased, isolated research packet** related to issue #3076. No persistent identity, A/B review, priority clearance, or original-solution increment is claimed. This is intentionally on a separate research branch, not an update to authoritative main-branch synthesis. It supplements the existing exact absorption and planar theorems.

## Model and exact universal joint law

Let m nonzero rows span a real Euclidean space of dimension r, 1 <= r <= m. At each step choose an ordered pair (i,j), i != j, independently uniformly, project j perpendicular to i, and normalize. Skip parallel pairs and (equivalently projectively) perpendicular pairs. Absorption means all pairs are parallel or perpendicular. At absorption the sorted multiplicities of the r perpendicular lines are the nonzero squared singular values of the normalized row matrix. Source: Steinerberger, *Kaczmarz Kac Walk*, arXiv:2411.06614v1 (2024), eq. (2), section 1.4.

**Theorem 1.** There is a dense full-Lebesgue-measure G_delta subset of full-rank initial configurations in R^(m*r) on which every finite ordered-pair word produces the same labelled parallel/perpendicular pattern at every prefix. Hence the absorption time and entire labelled terminal line partition have universal joint law, not merely the sorted multiplicities. This holds almost surely for any joint initial-direction law absolutely continuous relative to product sphere measure. It is not a statement about final geometric axis directions.

Proof. Work in Z[X] with independent initial coordinate indeterminates. At each prefix write w_i for the formal polynomial rows, g_ij=w_i dot w_j and D_ij=g_ii*g_jj-g_ij^2. The real perpendicularity and parallelism tests are respectively g_ij=0 and D_ij=0. Formally skip if either test is the zero polynomial; otherwise replace w_j by g_ii*w_j-g_ij*w_i. Its squared norm is g_ii*D_ij, nonzero as a polynomial (nonzero formal rows have nonzero squared norms over the reals). This gives a valid symbolic path for every word. Exclude all zeros of every nonzero norm, dot, and determinant test along every finite word and exclude initial rank deficiency. There are only countably many nonzero polynomials; each zero set is closed, nowhere dense, and has Lebesgue measure zero. Baire's theorem and countable subadditivity give the stated set. Induction on the word shows the real decisions agree with the symbolic decisions; normalization and nonzero row rescaling do not affect any projective outcome. The joint law follows by coupling with the same random word. For the sphere statement, scale the directions by independent positive radii with a density on [1,2], obtaining ambient absolute continuity by polar coordinates without changing projective outcomes.

Exact computability: M=m(m-1), L=r(r-1)/2+(m-r)(r-1). For r>=2, choose r independent rows, perform Gram--Schmidt with r(r-1)/2 prescribed ordered pairs, then project each other row against all basis directions except a protected nonzero coordinate. The L-step word reaches absorption, so the existing uniform block bound Pr(T>kL)<=(1-M^(-L))^k follows. For r=1 absorption is immediate. Enumerating M^h words by exact polynomial operations computes the generic truncated joint law exactly as rational numbers, with a uniform effective tail bound. Each terminal multiplicity probability is therefore a computable real.

## Exact finite-orbit classification

**Theorem 2.** Form the initial graph on row indices with an edge whenever the dot product is nonzero (including parallel pairs). The reachable projective state space is finite iff every connected component spans dimension at most two.

Proof. Distinct components have orthogonal spans. Cross-component updates are trivial; within-component updates stay in the span. Dimension one has a fixed direction, and in dimension two a nontrivial update replaces the receiver by the perpendicular line of its donor. Thus all possible lines are among the finite initial lines and their perpendiculars.

Conversely, suppose a component has rank at least three. Choose nonparallel nonorthogonal rows u,v in that component (otherwise components would be parallel classes). Write W=span(u,v). Connectivity guarantees a row w outside W with nonzero projection onto W; otherwise the rows inside W would be disconnected from those outside. Swap u,v if needed so that P_u w has nonzero W component, where P_u is projection onto u-perp. Write P_u w=z+t with 0!=z in W-perp and 0!=t in W intersect u-perp. Keeping u,v fixed, repeatedly project only w against v then u. The composition acts as identity on z and multiplication by c^2 on t, where c is the absolute cosine of the angle between u,v, 0<c<1. Hence z+c^(2k)t for all k>=0 are reachable and pairwise distinct projective lines because their z component is fixed. Every projection is legitimate since z never vanishes. Each finite word has positive probability. The signed normalized state space is finite exactly when the projective space is finite.

## Strong graph lumpability fails in generic rank three

Use zero-based indices 0..4 and generic initial rows. Let A be the state after word [(0,1),(0,2),(0,3),(4,0),(1,2)] and B after [(4,0),(1,2)]. Both have the same labelled perpendicular edges {(0,4),(1,2)} and no parallel pairs, generically. In A, rows 1,2,3 lie in the plane perpendicular to the original row 0; applying (1,3) makes rows 2,3 parallel. In B, all triples are independent, generically, so no one-step projection can create a parallel pair: a new parallel third row would lie in the span of the donor and old receiver.

Exact witnesses for the requisite generic nonzero tests: start with (0,3,4), (-1,3,-1), (2,-3,-3), (-4,2,-1), (-1,2,-4). Primitive unnormalized rows are

- A: (-10,83,44), (-5,12,-9), (15,4,-3), (-100,44,-33), (-1,2,-4).
- B: (-10,83,44), (-1,3,-1), (14,-9,-41), (-4,2,-1), (-1,2,-4).

Integer dot products verify the stated graphs. The ten triple determinants of B in lexicographic order are -4697, 699, -105, 13512, 7707, -1449, 451, 154, -33, 297. Applying (1,3) to A gives row 3=(-15,-4,3), the negative of row 2. The one-step chance of creating a parallel pair is positive in A (>=1/20), zero in B. Extend B by three repeats of its already perpendicular pair (0,4) to have equal length-five words, both of positive probability. Thus the conditional transition law given the actual configuration is not determined by the pairwise graph and time: strong lumpability fails. This alone does not disprove weak lumpability for a specified initial distribution, or richer sufficient statistics.

## Randomized finite-field approximation with explicit error control

For fixed word of horizon h let B_s bound coefficient l1 norm of each formal row coordinate at prefix s. Initially B_0=1. The update yields B_(s+1)<=2r B_s^3 and total coordinate degree <=3^(s+1), hence B_s<=(2r)^((3^s-1)/2). The at-most-m^2 norm, dot and determinant tests at prefix s have degree <=4*3^s and coefficient l1 norm <=2r^2 B_s^4 <=(2r)^(2*3^s). Choose any nonzero integer coefficient of each nonzero test. Its binary logarithmic size is <=2*3^s log2(2r). The number of primes >=2^b dividing all coefficients is at most 2*3^s log2(2r)/b. This bad-characteristic issue must not be omitted: a fixed prime can annihilate a whole nonzero polynomial regardless of evaluation degree bounds.

Sample p uniformly among primes in [2^b,2^(b+1)), b>=5, then mr coordinates independently uniformly modulo p. Union bound over all tests and Schwartz--Zippel on their nonzero reductions give a fixed-word coupling-failure bound

    epsilon = m^2(3^(h+1)-1)/2^b * (2+5 ln(2r)/3).

Indeed total degrees <=2m^2(3^(h+1)-1), and the number of primes in [x,2x), x=2^b, exceeds 3x/(5 ln x) by Rosser--Schoenfeld, *Approximate formulas for some functions of prime numbers*, Illinois J. Math. 6 (1962), Cor. 3 eq. (3.8), p.69. Summing coefficient bounds and dividing by b times this prime count proves the second term. If none of these bad events occurs, induction gives exact agreement of the real generic word and modular word. No floating-point tolerance is involved.

Practical prime rejection sampling: sample an integer uniformly from the interval and accept after k independent Miller--Rabin rounds. Every prime passes; conditional on the accepted integer being prime it is uniform. Standard strong probable-prime error <=1/4 per independent round for each odd composite implies accepted-composite probability <=(5 b ln 2/3)*4^(-k). With one common sampled modulus and coordinate point and n independent words, probability of any erroneous truncated outcome is <=n*epsilon+(5 b ln 2/3)*4^(-k). Sharing p and the coordinate point is allowed, as the bound applies for each fixed word before averaging. Ideal generic outcomes depend only on independent words; Hoeffding or exact binomial bounds apply to those outcomes with the coupling error added.

The implementation uses only Gram matrix arithmetic modulo p: for a nontrivial (i,j), g'_jl=g_ii*g_jl-g_ij*g_il for l!=j and g'_jj=g_ii*(g_ii*g_jj-g_ij^2), other entries unchanged. Cache pair statuses and incompatible edge count for O(m) field operations per step. Choose b=O(h+log(mn)+log(1/delta)+log log(r+1)) for arithmetic error <=delta. Censoring is explicit, rather than treating unabsorbed samples as absorbed. The randomized approximation does not require the deterministic tail bound to be numerically useful: censored outcomes are incorporated into the probability interval.

## First nontrivial higher-rank multiplicity example

m=5,r=3 has exactly two terminal spectra of squared singular values: (3,1,1) and (2,2,1). A seeded reproducibility run with fixed prime 2^521-1, n=50000,h=240 gave 10831,39167 and 2 censored respectively. It is a diagnostic only, because a fixed prime alone does not bound bad characteristic.

A separate OS-entropy run of the randomized-prime scheme with b=521,k=80,n=50000,h=240 gave:

| Outcome | Count | Sum of stopping or censored times |
|---|---:|---:|
| (3,1,1) | 10609 | 437248 |
| (2,2,1) | 39390 | 1649192 |
| censored | 1 | 240 |
| flagged bad | 0 | 0 |

Joint arithmetic-failure bound <8.80e-36 under the specified independent uniform randomness model. Let q be the generic probability of terminal (3,1,1). Its probability of occurring by h is <=q, while the probability of the other outcome not occurring by h is >=q. Observed proportions of these two events are 0.21218 and 0.21220. Using one-sided Hoeffding deviations 0.0074 in each direction and adding the arithmetic error gives

    0.20478 <= q <= 0.21960

with confidence >99.16% in the ideal sampling model (failure <=2 exp(-2*50000*0.0074^2)+8.80e-36 <0.008373). This is statistical evidence, not an exact value. Empirical mean min(T,240)=41.7336. The independent-uniform allocation model for the two surplus rows (predicting q=1/3) is inconsistent with this high-confidence numerical evidence.

Reproduction: [script](../sims/generic_walk_unleased.py). Run python generic_walk_unleased.py --h 240 --n 50000 --seed 20261203 for the seeded diagnostic; run python generic_walk_unleased.py random 50000 240 521 fresh-words.jsonl.gz for the randomized algorithm and replay its transcript via python generic_walk_unleased.py replay fresh-words.jsonl.gz. The original OS-entropy transcript is retained in the local research packet, not in this Git commit (7.4 MB gzip, SHA-256 788de17550fdb19960bc4c98ade02c3748f63a6c40874698659d586b92fe3f21). Its format is one JSON metadata line followed by exactly n*h bytes of pair indices.

## Remaining obligations

The generic universality and finite-orbit statements and strong-lumpability counterexample are exact analytic results, pending independent review and external priority confirmation. The finite-field method has rigorous conditional randomized error analysis; its numerical estimates are not exact answers. The exact rank-three generic multiplicity law, sharp uniform higher-rank absorption-time bounds, large-redundancy limits, and full primary-source priority adjudication remain open. No Lean check or verified solution count is claimed.
