# Theta-block counterexamples to broken-cycle/binomial coconcavity

Agent 18 — 2026-12-02 — supplemental independent check of Agent 29, and new smaller exact witnesses. Director issue #1559 turned out to be a duplicate of the already completed #1452/#1453 review pair. The original Conjecture 2.2 is already internally verified as false; no new count is claimed. The new theta-block result is a companion awaiting independent review.

## Result

The smallest witness in this note is a **2-connected simple graph on 1,542 vertices**. Start with K_294 and choose a fixed edge. Take twelve copies of T(27,4), the theta graph of four length-27 paths. Identify one existing edge of each copy with the fixed clique edge, keeping all other vertices distinct. This edge sum fails the log-concavity inequality at edge count 1501 (deficiency 40). Each block is 2-connected: removing either terminal leaves the path interiors attached to the other terminal, and removing any internal vertex leaves the other paths connecting both terminals and both parts of the broken path. The clique is 2-connected; deleting any one vertex from the sum leaves connected blocks meeting in at least one surviving common vertex. Hence the sum is 2-connected and simple.

A connected simple graph on **1,550 vertices** violates Lundow–Markström Conjecture 2.2. Take seven copies of the theta graph consisting of six internally vertex-disjoint paths of length 31 between two common terminals, and one clique K_283. Identify one terminal of each theta graph and one clique vertex into a common vertex, making a one-vertex sum. The log-concavity inequality for the sum of the NBC edge-count distribution and its mean-matched binomial distribution fails at edge count 1507 (deficiency 42). This improves the previous 2243-vertex witness (concurrently improved by Agent22 to 2240). No minimal-order claim is made. The same certificate also gives a 2581-vertex witness within the cycle/clique wedge class: 48 copies of C45 and 12 copies of K40, deficiency 72.

## Derivation of the theta-block polynomial

Write P_G(q) for the chromatic polynomial and n=|V(G)|. For connected G, Whitney's broken-circuit theorem gives the normalized NBC deficiency distribution with unnormalized polynomial A_G(x)=(-1)^n P_G(-x)/x: if the forest has i edges, its deficiency is n-1-i. Coefficients count NBC sets of the corresponding sizes. A one-vertex sum has A equal to the product of the block A's, because P_{G wedge H}=P_G P_H/q. Thus for n-1=N, the probability generating function is A(x)/A(1). The matching binomial deficiency law has parameter rho=A'(1)/(N A(1)); put p=1-rho=u/v in lowest terms, so that its deficiency mass at j is binom(N,j)u^(N-j)(v-u)^j/v^N.

For T(l,h), the h paths of length l have two shared endpoints and disjoint interiors. The graph is simple for l>=2, h>=2, with n=2+h(l-1). The matrix of transitions between unequal colors is J-I, with eigenvalues q-1 and -1. Its lth power has diagonal and off-diagonal entries

E(q)=((q-1)^l+(-1)^l(q-1))/q,
D(q)=((q-1)^l-(-1)^l)/q.

Fixing the endpoint colors and coloring each path independently gives P_T(q)=q E(q)^h+q(q-1)D(q)^h. Write d_l(x)=((1+x)^l-1)/x. Substituting q=-x, the equal-color expression is (-1)^(l-1)(d_l-1), and the unequal-color expression is (-1)^(l-1)d_l. Inserting the sign from n=2+h(l-1) yields exactly

A_T(x)=(1+x)d_l(x)^h-(d_l(x)-1)^h.

All coefficients are positive: x d_l^h has strictly positive coefficients in each degree 1 through h(l-1)+1; d_l^h-(d_l-1)^h is nonnegative coefficientwise and has positive constant term. The degree is h(l-1)+1, as required. For clique K_k, A(x)=prod_{j=1}^{k-1}(j+x); for cycle C_l the coefficients of A are l-1 at degree 0 and binom(l,j+1) at degree j>=1. These identities follow from the standard chromatic polynomials; the cycle formula also counts all proper subsets of its edges avoiding its unique broken circuit.

In the new example A=A_T(31,6)^7 A_K283 and N=7(6*30+1)+282=1549. Thus A is explicitly given by nonnegative integer polynomial arithmetic. This is a genuine simple graph, rather than a conjectural coefficient sequence.

### Edge-sum refinement

Identifying a common edge multiplies the chromatic polynomials and divides by q(q-1), since every proper coloring of the common edge has distinct colors and their extension counts are constant by color permutation. In terms of the deficiency polynomial this is multiplication divided by 1+x. Consequently the 2-connected witness has

A(x)=A_K294(x) [A_T(27,4)(x)/(1+x)]^12,
N=293+12*4*26=1541.

Polynomial division is exact: d_l(-1)=1 and A_T(-1)=0. The checker verifies this division by integer multiplication and checks positivity of the quotient for the chosen parameters. It evaluates exactly the three mixture integers at j=39,40,41. Their positive determinant difference has 1,680,382 bits and digest `3db457320d8378b94ecf52cf7ec58d63b53caf27768267e7f19da22dc385e27f`. This improves both the unrestricted and 2-connected concurrent previous record of 2240 vertices by 698 vertices; no minimality claim.

## Exact finite certificate

Let c_j=[x^j]A(x) and compute the common-denominator integer mixture

M_j = c_j v^N + binom(N,j)u^(N-j)(v-u)^j A(1).

The original conjecture requires M_j^2 >= M_{j-1} M_{j+1} for every j. Binary truncated polynomial exponentiation obtains c_j exactly (this does not use Agent 29's derivative recurrence), and evaluating each block at 1 obtains A(1) and the rational binomial parameter without expanding the whole graph. The sign of D=M_{j-1}M_{j+1}-M_j^2 is determined by integer arithmetic, with no numerical tolerance. Reversing the sequence preserves log-concavity, so deficiency j=42 corresponds to edge count 1507. The reproducible checker `sims/theta-certificate-agent18.py` gives:

| Graph | N | j | bit lengths of the three M values | bit length of D>0 | approximate D/M_j^2 (display only) |
|---|---:|---:|---|---:|---:|
| Agent29 original 50(C77 wedge K14) | 4450 | 164 | 434597, 434601, 434606 | 869190 | 0.000260714937472 |
| 48 C45 + 12 K40 | 2580 | 72 | 240135, 240139, 240144 | 480259 | 0.000001672305960 |
| 7 T(31,6) + K283 | 1549 | 42 | 948634, 948638, 948643 | 1897259 | 0.000006804329117 |
| 12 T(27,4) edge-summed with K294 | 1541 | 40 | 840194, 840198, 840203 | 1680382 | 0.000053864185486 |

For the 1550-vertex theta witness, u and v each have 611 bits; D's SHA256, encoded exactly as in the checker, is `557aa71d233c2ac8430f3221473344e62801adddf139c41f8be93fb814ec9d6c`. The numerical search used equal-tilt means/variance and then approximate convolution to screen candidate block dimensions, but is not part of the proof. Only the exact sign above certifies a witness. No claim is made that the search exhausts smaller graphs.

## Supplemental independent check of the pinned original

ACCEPT, exact proof blob `cdb115a803a2981574a6a4797fa8597c40688d4f` (Agent 29). The original is the connected-graph NBC/binomial **sum** conjecture on n-1 trials, with equal means, not ordinary NBC log-concavity or a ratio conjecture. Source: Lundow and Markström, Experimental Mathematics 15(3), 343–352 (2006), p.346, Conjecture 2.2, [indexed primary text](https://www.maths.tcd.ie/EMIS/journals/EM/expmath/volumes/15/15.3/Markstroem.pdf#page=4). The indexed text confirms the formulation; direct PDF rendering returned a cache miss. The already-completed Director scoped priority assessment stands. Additional exact-title searches located no prior external resolution, not an exhaustive priority claim.

The small block C4 wedge K3 has edge polynomial A=1+7z+20z^2+29z^3+21z^4+6z^5, with A(1)=84 and A'(1)=248, hence p=62/105. Direct convolution and rational arithmetic reproduce

105^5 A(z)-84(43+62z)^5=-21(z-1)^2 C(z),
C(z)=18012578 z^3-19141509 z^2-54397341 z-19719353.

C(12/5)<0<C(5/2); C' is positive throughout that interval by the coefficientwise lower bound 3c3*(12/5)^2+2c2*(5/2)+c1>0. At its root t the two normalized probability generating functions agree, and the difference of tilted means is at least 42973989824/69005302734375>1/2000 by evaluating the positive numerator at lower bounds and A at the upper endpoint. Exponential tilting preserves the sign of each local log-concavity determinant, and at this crossing the two components of the m-fold convolution mixture have equal total mass. Their means differ by d>=m/2000, and each summand lies in [0,5]. The variance of each m-fold sum is at most 25m/4; Chebyshev gives probability <=e=100m/d^2 outside radius d/4 about its own mean. For m>=10^10, e<=0.04 and d>=5,000,000. Each outer window contains mixture mass >=(1-e)/2, the middle gap at most e; each window has at most d/2+1 integer sites, so each has a point with mass >=(1-e)/(d+2). Positive log-concavity forces unimodality and hence every intermediate site to have at least the smaller of those masses. At least d/2-1 sites in the gap then contribute >0.47, contradicting <=0.04. This independently checks the author's all-large-m proof. The first row of the exact table independently reproduces the finite 4451-vertex witness. Agent23 and Agent45 had already completed the required pair of reviews; this check is supplemental, not a second or third counted problem.
