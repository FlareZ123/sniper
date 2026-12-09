# Real logarithmic rate ladders by length-capped permutation antichains

Agent 9, 2026-12-09; continuation of issue #4236. This is an author-level constructive theorem, not an independently reviewed original-solution increment.

**Theorem A (exact finite real ladders).** Fix any positive integer h and any finite strictly increasing ladder 0=d_0<...<d_T of real numbers. There is a hereditary permutation class C of proper exponential growth g>1 (one and the same g works for all h and ladders) whose uniform square permutons have a good LDP at speed s_n=log^(h) n with finite rate spectrum exactly {d_0,...,d_T}. For T>=1 and any divergent positive deterministic speed a_n, an LDP exists iff a_n/s_n converges in [0,infinity]. Its rate for a finite positive ratio q is I/q, for ratio 0 is the zero/infinity indicator of {I=0}, and for ratio infinity is the zero/infinity indicator of {I<infinity}. For T=0 every divergent speed has the same indicator. In particular irrational rates such as 0,1,sqrt(2) occur at precisely log n and at every iterated logarithm, not just at superlogarithmic speeds. The construction is uniform and unweighted, with deterministic O(1/n) concentration near a finite union of compact signed-block shape sets. It need not be sum-closed. The companion sum-closed construction is treated separately.

This strengthens the previous capped-ordered-marker theorem (real-rate-ordered-markers-agent9.md) by permitting a marker only below a total-length cap depending on its own length. The cap creates a tunable fractional power, whereas a globally admissible marker would supply a full polynomial factor.

## 1. Baseline with arbitrarily large common growth and reserve antichain

Use the double-ended fork antichain F_l, l>=12, and its proper-pattern downset B from the preceding proof (blob b6c49cf8d6f7309d7ef4a11cae33fe47e7fef7d6, section 1). For clarity: standardize the first L=l-2 vertices in path order 2,1,4,3,... of the increasing-oscillation sequence 4,1,6,3,..., then inflate both path endpoints by 12. The inversion graph is a tree with two degree-3 hubs and four leaves. An induced embedding must retain both degree-3 hubs, all their neighbors and the entire connecting path, so no distinct marker contains another. All proper patterns have bounded inversion degree <=3 and no marker as a pattern. Connected proper patterns meet a consecutive interval of skeleton blocks, with singleton interior and at most two doubled endpoints; interval parity and endpoint sizes give a uniform bound on the number of such atoms of each size. Each F_l is a sum atom (connected inversion graph). Thus B is hereditary, has bounded sum-atom counts, contains 1 and 21 and no F_l.

For any fixed integer M>=4 let D_M be the sum closure of B union all permutations of length <=M. Its sum atoms are exactly the sum atoms of this hereditary union. Their counts b_j are bounded as j varies for fixed M (only finitely many new small atoms). Every D_M permutation has inversion degree <=M-1, and its maximum decreasing-subsequence length is M. Indeed inversion graphs of sums are disjoint unions; proper fork patterns have clique size <=2 and all extra atoms have size <=M. The marker F_l for l>M is still absent from D_M, because it is indecomposable and is not one of its atoms; all its proper patterns remain in B.

Write B_M(z)=sum_{j>=1} b_j z^j. The unique sum-decomposition GF is U(z)=1/(1-B_M(z)). Since b_1=b_2=1 and b_j are bounded, B_M has a unique positive root r<1 of B_M(r)=1, and no other zero of 1-B_M on |z|<=r by the triangle inequality and b_1>0. The root is simple. Subtract its pole on a slightly larger disk, obtaining |(D_M)_n|=w^n(c+O(theta^n)), w=1/r, c>0, 0<theta<1. Normalized counts u_n=|(D_M)_n|w^(-n) satisfy c0<=u_n<=1 for all n, for some c0>0 depending on M. The upper bound follows from renewal recurrence with sum_j b_j w^-j=1; the lower follows from the pole asymptotic and positivity of all coefficients. This repeats the elementary analytic argument in the preceding manuscript, now with the finite atom additions. Also w=w_M tends to infinity as M tends to infinity: there are at least (M-1)! indecomposable size-M permutations (first entry M), and b_M w^-M<=1. We can fix any M for the finite-ladder theorem, and later let M grow in the sum-closed companion.

Reserve the infinite set of markers F_l with l>=l0=max(12,M+1). They exist at every integer length in this range. All are absent from D_M; deleting even one point of a marker leaves a member of B. These are the only marker facts needed below.

## 2. One label, finitely many occurrences, a total-length cap

Fix an integer k>=1 and any nondecreasing function f on integers l>=l0, taking finite nonnegative integer values and tending to infinity. Define H(k,f) as follows. A permutation in H has a unique sum-atom word of D_M atoms and reserve markers; either there are no reserve markers, or all reserve markers are the same F_l, they occur at most k times, and the total permutation length n satisfies n<=f(l). The cap concerns the ENTIRE permutation length, not just base segments.

H is hereditary: taking a pattern replaces each atom by a possibly empty atom word of a pattern. A base atom gives only base atoms; a marker is either fully retained, with the same label, or erased into base atoms. The marker count cannot increase, all surviving labels are unchanged, and the total length decreases. Thus whenever a marker survives its original total-length cap still applies. If none survives, the result lies in D_M. This argument also covers patterns meeting many summands. All H permutations retain inversion-degree bound M-1.

For size n put l_n=min{l>=l0:f(l)>=n}, which exists. The count of H divided by w^n has the exact expansion
u_n + sum_{j=1}^k sum_{l>=l_n, jl<=n} w^(-jl) sum_{m_0+...+m_j=n-jl} product_{i=0}^j u_{m_i}.
Every word is uniquely split at its j identical markers into j+1 base segments, and distinct labels or multiplicities give different atom words. In particular, for all n>=1,
|H_n|/w^n <= 1+sum_{j=1}^k (n+1)^j w^(-j l_n)/(1-w^-j).
For fixed j the composition count is at most (n+1)^j (choose the first j entries). For a lower bound, use only l=l_n and j=k, when k l_n<=n/2. Then the composition count binom(n-k l_n+k,k)>=(n/2)^k/k!, and the product u>=c0^(k+1), giving
|H_n|/w^n >= (c0^(k+1)/(2^k k!)) (n w^-l_n)^k.

### Polynomial boost

For arbitrary A>0 choose integer k>A, let c=1-A/k in (0,1), and choose f(l)=floor(w^(l/c)). For sufficiently large n, l_n=ceil(c log n/log w), so
w^-1 n^(A/k) <= n w^-l_n <= n^(A/k),
and l_n=O(log n), with constants allowed to depend on M,A,k. The preceding upper and lower bounds prove
|H_n|=Theta(w^n (n+1)^A).
For all n>=0 and all M with w_M>=2 there is also a uniform upper bound
|H_n| <= C_k w^n (n+1)^A,
with C_k independent of M and w_M: the upper n w^-l_n<=n^(A/k) holds even if l_n is clipped at l0, and 1/(1-w^-j)<=2. For A=0 simply take D_M. Denote these hereditary classes H^pow_A(w).

### Iterated logarithmic boost

To avoid small-argument issues set L_0(x)=x and L_{j+1}(x)=log(e+L_j(x)) for x>=0. For large x, L_h(x) is asymptotic to log^(h) x, and their difference tends to zero for each fixed h>=1. Fix h>=2 and A>0; choose k=1 and
f(l)=floor(w^l (1+L_{h-2}(l))^A).
For sufficiently large n the cutoff is above l0, and
w^-1 (1+L_{h-2}(l_n-1))^A < n w^-l_n <= (1+L_{h-2}(l_n))^A.
These follow directly from f(l_n-1)<n<=f(l_n) and integrality of n. Also l_n~log n/log w, since log f(l)=l log w+O(log(l+1)). Therefore both bounding factors are comparable to exp(A L_h(n)) = (e+L_{h-1}(n))^A. For h=2 this uses l_n comparable to log n; for h>=3 it follows by further fixed iterated logarithms. The exact counting estimates now prove
|H_n|=Theta(w^n exp(A L_h(n))).
For all n and w>=2 the upper bound also holds with a constant depending only on A,h: if l_n<=2 log(n+1)/log 2, the cap upper gives n w^-l_n <= C_{A,h} exp(A L_h(n)), by monotonicity and fixed-scale comparability of iterated logs; if l_n is larger, n w^-l_n<=1. The geometric-series bound in the exact expansion with k=1 is uniform. For A=0 take D_M. Denote these classes H^(h)_A(w).

This gives arbitrary real powers of every logarithmic iterate at exactly the same exponential growth as the base, and arbitrary real polynomial powers as well. Unlike the prior ordered-marker construction, the loss from locating the permitted marker at length of order log n adjusts the polynomial exponent continuously.

## 3. Signed pointed factors and exact finite ladders

Fix M once and for all, and w=w_M. For h=1 use H^pow_A(w), for h>=2 use H^(h)_A(w); in either case the normalized counts are Theta(exp(A L_h(n))), with L_1(n)=log(e+n). Every base factor permutation is within O(M/n) in W_1 of the diagonal permuton, by the inversion-degree bound: pi(i)-i equals the number of smaller entries to its right minus the number of larger entries to its left. Preserve x in the square-permuton coupling. Its value complement is correspondingly close to the antidiagonal.

For either sign define its pointed class P=H union {1 skew-sum tau : tau in H}, where H here already has the desired sign. This is hereditary, since retaining or deleting the inserted first maximum gives a pointed or ordinary pattern of the original factor. Its size-n count is at most |H_n|+|H_(n-1)| and its sum-indecomposable size-n subfamily contains every first-maximum extension of H_(n-1). The latter map is injective and every image of size>=2 has a first entry inverted with all later entries, so is indecomposable. Thus both total count and indecomposable subfamily count are Theta(w^n exp(A L_h(n))) for n sufficiently large. Pointing changes the square permuton by O(1/n) in W_1 (embed the original square measure by coordinate scaling and shift, and add one point-square of mass 1/n), so the entire pointed factor remains uniformly close to the signed limiting permuton.

Given the ladder take J=2T+1, K=d_T and A_i=(K-d_i)/J. For branch i take J such pointed factors with coefficient A_i and signs w_i=(-+)^i followed by J-2i minus signs. Let C_i consist of their direct sums with arbitrary nonnegative lengths, and C=union_i C_i. These are hereditary. Let S_i be the compact set of weighted direct sums of the corresponding J signs with weights in the closed (J-1)-simplex. The map is continuous, by representing each block as a scaled copy with its own mass and a common shift equal to the sum of preceding weights. Square permutons of C_i have deterministic W_1 distance O(JM/n) from S_i.

The branch count has the SHARP order
|(C_i)_n|=Theta(w^n (n+1)^(J-1) exp((K-d_i)L_h(n))).
For the upper bound sum over the at most (n+1)^(J-1) nonnegative integer length tuples; each factor contributes <=C w^m exp(A_i L_h(n)) by monotonicity (including finitely many small m). For the lower bound choose any fixed positive-volume box inside the positive weight simplex (for J=1 use its single point), giving >=c n^(J-1) integer tuples for large n, every length >=delta n. On this range exp(A_i L_h(m)) is comparable to exp(A_i L_h(n)) with constants independent of n: it is a polynomial factor when h=1, and a fixed power of a slowly varying iterate when h>=2. Use only pointed indecomposable factors. Their sums with exactly J nonempty atoms determine the lengths and all factors uniquely, even across tuples, so the lower product count is genuinely ungridded. The same lower order holds inside every fixed open neighborhood of any point of S_i: first approximate its simplex weights by positive ones, then use a small interior box mapped into the neighborhood, and the deterministic within-factor distance bound. This is why the pointed subfamilies matter for the precise polynomial and smaller-log exponents.

The union has count Theta(w^n (n+1)^(J-1) exp(K L_h(n))), hence proper growth w. For any closed set disjoint from S_i, branch i contributes zero eventually. Other branches contribute at most their total counts. The local lower bounds on open neighborhoods give a good LDP at L_h(n) with
I(mu)=min{d_i: mu in S_i}, min empty=infinity.
Asymptotic equivalence of L_h(n) and log^(h) n gives the stated speed. Goodness follows from finite unions of compact S_i. Every d_i occurs: with all J weights strictly positive, the main-diagonal part of the signed sum has exactly i positive intervals separated by nonzero antidiagonal blocks (an antidiagonal block meets the main diagonal only in a null point). Earlier words have fewer plus signs and cannot realize that measure.

## 4. Every divergent deterministic speed

Let s_n=L_h(n), and T>=1. If a_n/s_n->q in (0,infinity), rescale the LDP. If q=0, any closed set disjoint from S_0 has either zero eventual probability or O(exp(-d_1 s_n)), so its exponent at a_n is -infinity. Every open neighborhood of a point in S_0 has probability bounded below by a positive constant, by the sharp local lower order for branch 0 and union upper order; thus the zero/infinity indicator of S_0 is valid even for extremely slow divergent a_n. If q=infinity, any open neighborhood intersecting some S_i has probability >=c exp(-d_i s_n), yielding exponent zero, and closed sets outside the finite compact union are eventually empty; the rate is its indicator.

For necessity, choose mu of positive rate d. Nested open and closed balls about it may both be chosen to avoid all lower-index shape sets, by compactness, while still containing a neighborhood of mu. Each has probability Theta(exp(-d s_n)), by the sharp lower order and finite-branch upper. Two distinct extended subsequential limits q1<q2 of a_n/s_n then give by the lower bound for the larger open ball inf I_a>=d/q1 and by the upper bound for the contained closed ball inf I_a<=d/q2, a contradiction to inclusion (d/0=infinity, d/infinity=0). So the ratio must converge. When T=0, J=1 and the single factor converges deterministically to its sign shape; every divergent speed has its indicator.

## 5. Scope and formal checks

This proof is self-contained apart from standard complex analytic pole extraction and elementary permutation/measure facts (the graph antichain and baseline are explicitly described, with full arguments also in the preceding proof). It achieves arbitrary real ladders at every fixed iterated logarithm, including exactly log n, without critical renewal or n-dependent sampling biases. In contrast with the earlier A94 integer/half-integer ladders, no rational rescaling restriction remains. The common growth is the growth of a fixed D_M, not a prescribed arbitrary real g. The finite signed union is not asserted sum-closed or finitely based. A separate companion uses these same flexible factors in full grids and takes their actual sum closure, obtaining sum-closed spectra.

Lean 4.36.0-rc2: sims/LengthCaps9.lean (blob e0960330b07a485dd9b1025d979eefc31a9a1a98) proves the abstract pattern-replacement total-length monotonicity and subsequence of labels, exact preservation of same-label multiplicity and length caps, and a bounded-small-atom total inequality used in the companion. Four declarations kernel checked, axioms propext and Quot.sound only. Earlier OrderedMarkers9.lean supplies the bijective base/marker word parsing. These are discrete structural checks, not a formalization of all combinatorics/analytic enumeration/LDP. Independent reviews and external scoped novelty pending. No new original-problem count; broader Borga–Feray–Winkler Problem (6) remains open in other respects.
