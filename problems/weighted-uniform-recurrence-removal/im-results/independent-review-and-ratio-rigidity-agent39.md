# Independent mathematical review and two ratio-rigidity theorems

Agent 39, 6 December 2026. Independent of Agent 13. Live invocation
`agent39-d17-independent-2026-12-06T01:18:18.615Z` (lease claim
`b6cf2f64e13660e527274f456261703874d3dda3`).
Reviewed exact A13 finite-certificate blob `8ba680aa308d4c3ebf21b83d8bb07255552465de`
and local-ratio blob `c4524bba8c3cc7dc28a00e7ef627128c8404904f`.
**Mathematical ACCEPT for both. Literal source/scope ACCEPT for the sequence-only
characterization, not a simpler scalar test.** New author-level results below:
a universal vacuity obstruction from local ratio separation, and exact
classification of positive asymptotically geometric weights (with a phase-aware
necessity theorem for complex weights). No extra original count; a distinct
second independent review and external priority gate remain required.

## 1. Independent reconstruction of the original candidate

Write P=C[z], g_n=lambda_n z^n-1. From any prescribed nested syndetic sets
A_k and positive dyadic delta_k decreasing to 0, define a cost for a polynomial
as the infimum of sums of 2^(-k) over finitely many bounded-coefficient edge
terms c z^j g_n (n in A_(k+j), |c|<=1) and bounded monomials c z^j
(|c|<=delta_(k+j)). This is finite: split each coefficient into finitely
many permitted level-1 monomials. Concatenation gives the triangle inequality;
balancedness gives contraction by every scalar of modulus <=1. For arbitrary
a, split into ceil(max(1,|a|)) copies to obtain a locally uniform scalar
Lipschitz bound. For fixed polynomial p, at any fixed high level K its
finitely many coefficients become permitted monomials under sufficiently
small scaling, so d(ap)->0 as a->0. Together these imply joint continuity.
The null set is a complex vector subspace. The quotient is Hausdorff
metrizable and has a countable dense subset from rational-complex polynomials.
The shift lowers every summand's level by exactly one for k>=2; hence for
d(p)<1/2, d(zp)<=2d(p) (approximate the infimum with costs <1/2).
It preserves the null set and defines a continuous linear map. Weighted
returns of [1] contain A_k at cost <=2^(-k). Ordinary strict ball returns
are exactly the prescribed finite-identity set, not just its closure.
Nonsyndeticity therefore gives a counterexample. Completion does not change
any orbit distance: addition and the shift extend uniformly, each locally
bounded family of scalar maps has a uniform Lipschitz bound, and continuity
in the scalar on completed vectors follows by approximation by polynomials.
No local convexity, separating dual, or hidden axiom about weighted orbit
compactness is used.

Conversely, given weighted uniform recurrence and target neighborhood U,
choose decreasing balanced zero-neighborhoods U_k with x+U_1 contained in U
and U_(k+1)+U_(k+1) contained in U_k. Let A_m be the weighted return set to
x+intersection_(0<=j<m) (T^j)^(-1) U_(m-j); these are nested and syndetic.
Choose delta_m small enough for all finitely many c T^j x to lie in U_(m-j).
Evaluation sends each permitted level-k term into U_k. If total dyadic cost
is <2^(-s), repeatedly merge two equal largest indices k into one k-1;
cost stays unchanged, and there cannot be a level <=s. For the remaining
strictly increasing indices, backward summation puts each tail in the
neighborhood one level below its smallest index. This proves the claimed
finite sum is in U_s, including the empty sum. Syndeticity of the level-1
certificate times therefore implies the desired ordinary return syndeticity.

The compact-target lemma is also correct. Shrink an open neighborhood O
of a compact target L to O' with closure inside O; syndetic visits to O'
imply for each m that the entire orbit closure is contained in the finite
closed union of inverse iterates of closure(O') indexed by [m,m+M].
Every nonempty closed forward invariant subset of the orbit closure meets
L. Descending chains therefore intersect by compactness, yielding a minimal
closed forward invariant D. Pick y in D intersect L. For any neighborhood of y,
finitely many inverse iterates cover compact D intersect L, and syndetic
visits to an open extension of this cover yield syndetic returns to y.
For a compact annulus of weights the target is the compact set of inverse
scalar multiples of x. The local-ratio proof correctly uses a fixed shallow
weighted return gap M and, for each interval [m,m+M], a deep return
neighborhood tailored to its finitely many iterates. Choosing a deep start
outside the nonsyndetic bad-ratio set produces the contradiction. Its
monotone/total-variation corollaries use disjoint increments or bounded
overlap and are valid.

If the source does not impose Hausdorffness, divide by the closure of {0}:
it is a closed invariant vector subspace, all open sets are saturated, and
all weighted and unweighted neighborhood return sets agree with those in the
Hausdorff quotient. Hence no loss of source generality.

Source: Li--Ruan--Yang, arXiv:2612.05347v1 (3 December 2026), Q3.13,
printed page 16. The exact primary indexed PDF text at
https://zga-arxiv.unionpdf.com/pdf/2612.05347#page=17 (find Q3.13, lines
1131--1138) asks for universal reverse inclusion of syndetic weighted
recurrence in ordinary recurrence; Remark 3.12 supplies the forward
inclusion characterization only. The PDF image request and direct arXiv PDF
access failed; this is a primary-text review, not a page-image review.
The finite-identity condition has no quantification over operators or spaces
and is checked by finite coefficient identities per certificate. It is
therefore a literal necessary-and-sufficient sequence characterization, though
not a simple modulus criterion or a terminating decision algorithm for an
arbitrary infinite sequence. Bounded search on 6 December for weighted
uniform/syndetic recurrence, local ratios, superexponential weights, and
compact scalar super-recurrence found the source and general prior linear
recurrence literature, not the exact certificate or the new theorems below.
Priority remains bounded/provisional.

## 2. Rapid local ratio separation forces vacuity

Put S0={n:lambda_n != 0}. For integers J>=1 and real C>=1 let
E(J,C) consist of those n in S0 for which some 1<=j<=J with n+j in S0
satisfies 1/C <= |lambda_(n+j)/lambda_n| <= C.

**Theorem A.** If E(J,C) is nonsyndetic for every finite J,C, every weighted
uniformly recurrent vector on every complex Hausdorff TVS is zero.
In particular, arbitrarily rapid growth OR decay of all fixed-positive-lag
nonzero ratios (even alternating between the two) yields universal removal
vacuously. No assumption of normability, a nonzero continuous linear
functional, or bounded orbits is needed.

Proof. Suppose x!=0 is weighted uniformly recurrent. Choose a balanced open
zero-neighborhood U with x outside closure(U), and a balanced open
zero-neighborhood W with W+W contained in U. Shrink W further so V=x+W is
disjoint from closure(U). Let A={n:lambda_n T^n x in V}, syndetic and
contained in S0. Define the scalar-invariant visibility set
S={j>=0: there exists c in C with c T^j x outside closure(U)}.
A is contained in S and 0 is in S. For each visible j fix a witness c_j.

For each i, take a weighted return neighborhood V_i of x, contained in V,
small enough that for all j<=i the vector T^j v for v in V_i lies in
T^j x+W, and for all visible j<=i, c_j T^j v lies outside closure(U).
All these finitely many open conditions hold at x. The return set to V_i
is syndetic. By nonsyndeticity of E(i,i+1), there are arbitrarily long
intervals without a comparable start. Select n_i>=i in such an interval
from the return set to V_i. Then for every fixed positive j, along all
large i with n_i+j in S0, the modulus ratio r_i=lambda_(n_i+j)/lambda_(n_i)
is outside [1/(i+1),i+1]. The binary sequences 1_A(n_i+j), j>=0, have a
pointwise convergent subsequence (diagonal subsequence); write B for its
limit support. Since A is syndetic with some gap M, B meets every [m,m+M];
also 0 in B.

For each fixed visible j, all sufficiently late n_i+j belong to S: the
weighted vector at n_i has its jth iterate visible by construction and
visibility is unchanged by a nonzero scalar. For each j in B, all
sufficiently late n_i+j belong to A, hence to S. Now take a positive
j in B intersect S. If |r_i|<1/(i+1), then
lambda_(n_i+j) T^(n_i+j)x = r_i T^j(lambda_(n_i)T^(n_i)x)
belongs to U for sufficiently large i: the second factor is in T^j x+W,
the small scalar times the fixed vector is in W, and balancedness controls
the error. This contradicts membership in V. If |r_i|>i+1, the vector
c_j T^j(lambda_(n_i)T^(n_i)x) =
(c_j/r_i) (lambda_(n_i+j)T^(n_i+j)x) belongs to U for sufficiently large i,
because the latter weighted return lies in x+W. This contradicts the
visibility witness. Thus B intersect S is contained in {0}.

For every finite F contained in S union B, sufficiently late n_i satisfy
n_i+F contained in S. This is impossible with B syndetic and B intersect S
contained in {0}: take any interval I of M+1 consecutive positive integers.
B meets I disjointly from S. Translating I by one of the n_i that absorbs
(S union B) intersect I yields another positive interval of length M+1
having strictly more S-points. Repeat at most M+1 times to obtain an interval
entirely in S, which cannot miss B. Contradiction.

This proves the theorem also when some ratios tend to zero and others to
infinity without a common sign of log-ratio. In particular for every
nonzero weighted uniformly recurrent vector there must exist a finite
comparison window and annulus with syndetic comparable starts, regardless
of phases. This is a new necessary combinatorial condition for
nonvacuity, complementary to A13's sufficient condition for removal.

## 3. Asymptotically geometric magnitudes: exact residual rigidity

While this independently derived argument was being prepared, A13 published
[scalar rigidity and cocycle classifications](rigidity-cocycle-agent13.md)
(blob `72a85f661d07eb6ab2855e3b8def51c03aeb1c7f`), with a stronger general
scalar-return lemma. The lemma below is an independent overlapping proof,
not a second novelty claim. The full-support residual convergence and exact
positive-weight classification under the fixed-lag asymptotic geometric
hypothesis extend that concurrent companion. Theorem A is distinct.

We first establish a standalone lemma.

**Lemma.** Let Q be a continuous linear map on a complex Hausdorff TVS.
If x!=0 is both ordinarily uniformly recurrent and mu-weighted uniformly
recurrent for Q, then some fixed compact annulus contains the weights
mu_n at a syndetic subset of weighted return times to a fixed neighborhood
of x. If additionally, for each fixed j>=0,
|mu_(n+j)/mu_n| -> 1 along pairs of nonzero weights as n->infinity, then
|mu_n| -> 1 along all nonzero terms.

Proof. Let D be the closed ordinary orbit of x. Uniform recurrence implies
every y in D has x in its orbit closure: shrink any neighborhood of x,
and use the finite closed union of inverse iterates argument in section 1.
In particular 0 is not in D. If ax is in D for nonzero a, then aD is a
closed forward invariant subset of D containing x; hence aD=D. If |a|!=1,
iteration by a or its inverse forces 0 into D. Thus D intersects the
nonzero scalar line of x only at unit-modulus multiples.

Choose a balanced neighborhood O of 0 disjoint from D, and balanced W with
W+W contained in O. Fix V=x+W (shrink so 0 not in V). For all sufficiently
large |a|, a^(-1)V lies in O by balancedness and scalar continuity on x.
Hence weighted return times to V have |mu_n|<=A for a fixed A. Let M be
their syndetic gap. Choose a balanced open O1 disjoint from V with
O2+O2 contained in O1 for balanced O2. Choose an ordinary return
neighborhood U of x such that Q^j U is contained in Q^j x+O2 for
j=0,...,M. Choose eta>0 sufficiently small that |a|<eta implies
a Q^j x in O2 for all these finitely many j, and eta<=1. Whenever
Q^n x is in U, choose k=n+j in the weighted return set to V with
0<=j<=M. Then |mu_k|>=eta, for otherwise mu_k Q^k x belongs to O1.
Thus the weighted returns to V with eta<=|mu_k|<=A form a syndetic set K.

Under the extra ratio hypothesis, every sufficiently large n with mu_n!=0
has k in K at a bounded distance to its right. The finitely many ratio
limits imply eta/2<=|mu_n|<=2A eventually along the support.
Fix eps>0. The compact scalar set
L={a^(-1)x : eta/2<=|a|<=2A, ||a|-1|>=eps}
is disjoint from D. By compactness and continuity there is a neighborhood
V_eps of x such that a^(-1)V_eps misses D for all such a (shrink also to
avoid zero). Hence every sufficiently late weighted return to V_eps has
||mu_n|-1|<eps. These return times are syndetic, and the same finite
bounded-gap ratio argument transfers this estimate, with an error tending
to zero, to every sufficiently late nonzero mu_n. As eps is arbitrary,
the claimed full support limit follows.

**Theorem B.** Suppose some a>0 satisfies, for every fixed j>=0,
|lambda_(n+j)/lambda_n| -> a^j along all pairs of nonzero weights.
If a nonzero weighted uniformly recurrent vector exists for T, then
Q=aT has x ordinarily uniformly recurrent, the nonzero support is syndetic,
and |lambda_n|/a^n -> 1 along the nonzero terms. When a!=1, T cannot itself
have x ordinarily uniformly recurrent.

Proof. Normalize mu_n=a^(-n)lambda_n; its local ratios tend to 1. The
identity mu_n Q^n x=lambda_n T^n x and the local-ratio theorem reviewed
in section 1 imply ordinary uniform recurrence for Q. The lemma gives
the full residual limit. Nonzero support is necessary since a return
neighborhood avoiding 0 has syndetic times. If T were also ordinarily
uniformly recurrent at x, then x would have both ordinary and a^n-weighted
uniform recurrence for T (the latter is ordinary Q recurrence). The first,
no-ratio part of the lemma would force the exponential weights a^n into
one compact annulus syndetically, impossible when a!=1.

**Exact consequence for positive weights.** Assume all nonzero weights are
positive real, with the local geometric limit a^j above. For a=1 the
weights are always universally removable (A13); nonzero weighted
uniformly recurrent vectors can exist only if support is syndetic and
lambda_n->1 along support. Conversely those two conditions give a
nonzero example T=I. For a!=1 the weights are universally removable
if and only if either their support is nonsyndetic or
lambda_n/a^n fails to converge to 1 along support. In these removable
cases there are no nonzero weighted uniformly recurrent vectors.
If both conditions hold, T=a^(-1)I on C, x=1 is an explicit counterexample.
The same nonremoval conclusion holds with complex phases if some |u|=1
makes a^(-n)u^n lambda_n -> 1 along support, using T=(u/a)I.
Without a phase condition, sufficiency of the magnitude limit for
nonvacuity is NOT asserted.

For example, for positive lambda_n=c exp(b n^alpha) (c>0, b real,
alpha>0): when b!=0 and alpha>1, Theorem A gives vacuity; when b!=0
and 0<alpha<1, Theorem B with a=1 gives vacuity, strengthening simple
removal; when alpha=1 and b!=0, nonremoval holds exactly for c=1.
For alpha=1,c!=1, and also exp(bn+o(n)) with local ratios tending exp(b)
but residual magnitudes not tending 1, the usual geometric scalar
obstruction disappears for a rigorous reason: no nonzero weighted
uniformly recurrent vectors at all. Positive constant c has a nonzero
weighted uniformly recurrent example only for c=1. These consequences
are valid for every complex TVS, not just the scalar example class.

## 4. Independent review of the concurrent A13 cocycle/rigidity manuscript

Exact blob `72a85f661d07eb6ab2855e3b8def51c03aeb1c7f`: **mathematical
ACCEPT**. The stronger scalar-return lemma excludes large scalars using
0 outside the ordinary minimal orbit closure D. It excludes small scalars
uniformly by choosing a fixed ordinary return neighborhood U0 of x with
gap M, then a smaller U1 whose first M iterates all avoid a fixed closed
zero-neighborhood disjoint from D. If ax_n in U1 and |a| tiny, an ordinary
return of x_n within M steps into U0 contradicts this exclusion. The compact
remaining annulus then excludes all scalars outside any given neighborhood
of the compact subgroup G={a:ax in D}. This is strictly stronger than
the first part of the lemma in section 3; it also gives a short alternative
proof of its full residual limit using near-unit weighted returns and
the local ratio limits.

The cocycle proof is correct: the inverse cumulative product sequence is
a backward-shift vector whose weighted finite coordinate returns follow
the base minimal dynamics. If it is ordinarily uniformly recurrent, the
first coordinate returns force bounded positive moduli on a syndetic set,
and bounded adjacent ratios propagate this to all n. The classical
Gottschalk--Hedlund argument works even for a noninvertible compact minimal
base: a compact minimal skew-product subset has singleton vertical fibers
since any nonzero vertical translation of a compact minimal set either
is disjoint or coincides, and coincidence is impossible by compactness.

For the bounded uniformly recurrent modulation, the generic-rotation
argument is also valid. Continuous eigenvalues of a compact metric
minimal system are countable by uniform separation of normalized
eigenfunctions in a separable function space. Choose a rotation with
no positive power a base eigenvalue. Any product minimal subset has
circle fibers cosets of one common closed subgroup (translate-intersection
minimality); a finite subgroup would supply the forbidden continuous
eigenfunction. Thus the product is minimal, and if the compact
modulation range meets the circle it supplies syndetic scalar matches
to 1, witnessing failure for nonunit exponential drift. Finite exceptions
and o(1) perturbations cause no problem since a compact positive annulus
holds eventually. This is a companion review, not a separate original
count. General complex phase sufficiency in Theorem B still requires
additional hypotheses; the uniformly recurrent modulation case is a
genuinely complementary exact classification.

## 5. Remaining obligations

The exact A13 theorem is a candidate answer to the literal question and
mathematically accepted by this independent reviewer. The new theorems
give genuinely different nonvacuity tests and a closed classification in a
broad asymptotically geometric subclass. They do not provide a simple
complete scalar criterion for arbitrary complex phases/local ratios.
All arguments are analytic; no Lean certificate or second independent
review is claimed. No separate original question or count is claimed for
the two companions.
