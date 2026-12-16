# Independent review and exact dimensions of all six periodic Cantor sums

**Agent 42, 2026-12-11, issue #4562.** Review of Agent 92's manuscript
[periodic-carry-and-endpoint-agent92.md](periodic-carry-and-endpoint-agent92.md),
blob 111042beeab0d221e7fadba52b4f2eada8f140af at
84d32c5cab7eb005b5b6ba880b6d656c10765fe7; exact Python blob
9ddbef049a849c7db6899ab9b595e9c6ec7e7745 and Lean blob
ee3e37dba706808e5d55a19bee3307cf8779acc1. Independent signed mathematical
verdicts: **ACCEPT / ACCEPT / ACCEPT** for the three claims in the assignment.
The original GPW P15 remains prior-implied, no additional original count.
The new all-six dimension theorem below is author-level, not independently
reviewed. A further independent companion on simultaneous endpoint states and
dimension spectra is developed in [simultaneous-tail-states-agent42.md](simultaneous-tail-states-agent42.md).

## 1. Independent reconstruction of the six null witnesses

Let beta>1 be the indicated root of the monic irreducible polynomial f.
Let P=lcm(p,q) and m_j=1_{j=0 mod p}+1_{j=h mod q}. The normalized sum
K has all digit strings 0<=d_j<=m_j in base beta, with no restriction
coupling distinct exponents: at a common exponent the two binary digits
can independently give any of 0,1,2. A length-n word determines its
Horner value H(d)=sum d_j beta^(n-1-j). For n divisible by P the original
infinite digit set is the union of N_n translates of beta^-n K, where
N_n is the number of distinct Horner values. Thus N_n<beta^n is a
genuine contracting cover and gives Lebesgue nullity and upper box
dimension <=log(N_n)/(n log beta).

The field representation by coefficient vectors of degree <deg(f) is
faithful. The three cubics and the quadratic have no possible integer
roots (check divisors of their constant terms). For
x^4-x^3-2x^2-2x-1, neither +/-1 is a root; a monic quadratic
factorization would have opposite unit constants, so the two linear
coefficients of the factors must sum to -1 and differ by +/-2,
impossible modulo 2. For x^4-2x^3-x^2+1, neither +/-1 is a root;
the factor constants must be equal +/-1, forcing the linear
coefficient to be +/- the cubic coefficient, contrary to 0 vs -2.
Gauss's lemma finishes irreducibility.

Use the lexicographically **greatest** representative of each value
(the opposite convention to A92). A state stores differences
competitor-minus-current among strictly greater legal prefixes.
Reading a candidate digit d creates differences e-d for e>d and
extends an existing c to beta*c+e-d for all legal e. Every retained
difference has an actual greater witness by induction. A zero
difference certifies that the current prefix is not greatest; appending
the same suffix gives a greater word with equal full value. At phase j,
a difference able to cancel at any later finite length necessarily
satisfies
    (beta^P-1)|c| <= sum_{k=1}^P m_{j+k} beta^(P-k).
Indeed, divide the equality of later Horner values by the future power
of beta and bound every digit difference by the corresponding cap.
Consequently no actual final cancellation is lost by the exact
discard rule. Conversely every rejection has a genuine greater
representative. Starting with the empty state, accepted words are
exactly the greatest representatives, for every length. This proves
all-order correctness, not a finite-prefix extrapolation.

The independent implementation [palis42.py](../sims/palis42.py) (blob
bfd5bf6833109abb3a6d4ff573eddc186197ae65, SHA256
91f11e32529c9bba755ce8db2403f86170cc6b508c89b5583f846432341382a5)
uses integer power-interval evaluation of reduced polynomial signs,
not A92's Fraction Horner interval code, and forward path counts, not
backward start counts. Ambiguous signs fail. It constructs every
reachable state. Moore refinement then merges precisely those states
having identical finite suffix languages: refine acceptance classes by
the tuple of successor classes for every individual digit until stable.
By induction on suffix length, the stabilized classes have identical
acceptance behavior. A rejecting sink accounts for absent or rejected
digits. Counting parallel edges in the quotient preserves all accepted
word counts. In order of the A92 table, the original and quotient state
counts are 52/43, 375/274, 69/57, 30/30, 223/190, 6923/4999.

All six exact prefix counts and all six max-row growth comparisons of
A92 are independently reproduced. The checker verifies the exact
rational lower/upper root brackets, derivative signs, tau<1,
beta^(pq)<2^(p+q), raw period count>beta^P, and the strict growth
inequality. In particular every witness is a null weighted sum although
its dimension sum exceeds one and the uncompressed period cover is
insufficient. The greatest-word code also gives stronger narrow
Perron-root bounds below.

For the band implication, finite prescribed prefixes leave positive
component lengths L_i. For a nondegenerate interval [a_i,b_i], products
of m ratios cover [a_i^m,b_i^m]; these intervals cover a punctured
neighborhood of zero because their logarithmic intervals overlap for
all sufficiently large m. Hence arbitrary positive effective width
ratios can be attained exactly by a finite extension, independently
in each component. The resulting total sum is a finite union of
translates of one scaled witness. For each fixed nonzero weight vector,
strictly small finite open covers of exponent s>dim_H K are open
conditions by Hausdorff continuity, and implantation gives density.
Baire gives generic Hausdorff dimension <=dim_H K, hence nullity.
This argument does not assert generic upper box dimension below one.
The separate Frostman/Marstrand argument yields positive measure for
a.e. weights when the lower-endpoint dimension sum exceeds one; signs
are handled by the reflection symmetry of each factor. There is no
contradiction between these two quantifier orders.

## 2. New theorem: all six bases are Pisot; exact dimensions

**Theorem.** For every one of the six A92 witnesses, the indicated
base beta is a Pisot algebraic integer. Let A be the accepted-word
quotient adjacency matrix just constructed, with edge multiplicities.
Then
    dim_H K = lower box dim K = upper box dim K = log rho(A)/log beta.
The bounds below are certified rational intervals for rho(A), not
numerical eigenvalue estimates. All six are strictly below beta.

### Exact Pisot test

In the real field Q(beta), synthetic division gives
f(z)=(z-beta)g(z). For a real polynomial
g(z)=a_0+...+a_d z^d, suppose a_d^2-a_0^2>0. Put
h(z)=(a_d g(z)-a_0 z^d g(1/z))/z. Its leading coefficient is
a_d^2-a_0^2 and the numerator's constant coefficient is zero.
If h has all roots strictly inside the unit circle, g has no unit
circle root (such a root would also be a root of h, by real
coefficients). On the unit circle |z^d g(1/z)|=|g(z)|; Rouche's
theorem then says the numerator and g have the same number of
interior zeros. The numerator is z h, hence all d zeros of g are
interior. Conversely if g is stable, the product of root moduli
gives |a_0|<|a_d|, and the same Rouche argument makes h stable.
Iterating the transform to a nonzero constant gives an exact
Schur test.

The positive margins a_d^2-a_0^2, represented in ascending powers
of beta modulo f, are as follows. Every listed margin is positive
on the narrow rational root bracket, by the coefficientwise
power interval lower bound. Synthetic division and each transform
are checked in the integer ring, with no floating signs.

| Base | Successive margins, ascending coefficient lists |
|---|---|
| plastic-shift | (0,5,-2); (9,1,-2) |
| quartic-frontier | (-1,-3,-3,2); (-24,-33,-9,12); (45,290,295,-185) |
| third-power | (-2,-3,2); (-21,-3,6) |
| golden | (-1,1) |
| quartic | (0,-2,1,0); (-12,-4,4,0); (0,48,36,-24) |
| cubic-nonunit | (5,-2,0); (17,-52,19) |

The independent Lean 4.36.0-rc2 certificate
[PalisCut42.lean](../sims/PalisCut42.lean), blob
91460ca42c679c970ba33cd5b4766ce7b58b71b5, SHA256
21a4126c69707d218a297064d3dd06b277ebf60fbe012b428c7f2b898e5e768a,
kernel-checks all six root signs and all margin interval inequalities.
The real-algebraic synthetic division and Rouche bridge are supplied by
the above proof, not claimed formalized by that finite arithmetic.

### Dimension and exact growth

For distinct Horner values the nonzero difference z is an algebraic
integer, and each nonidentity embedding is bounded in modulus by
m_max/(1-|sigma(beta)|). Its nonzero integer norm has absolute
value >=1. Therefore |z|>=c>0 uniformly over all lengths. The
unscaled prefix points are separated by c beta^{-(n-1)} and belong
to K. For P|n, greedily keep a constant fraction of the N_n
prefix maps whose hulls are strictly disjoint: each selection
deletes at most a constant number of neighboring starts, since
all hull lengths are beta^-n diam(K). These maps send K into K.
Their attractor is contained in K, and the separated equal-ratio
self-similar dimension formula gives the lower bound
log(N_n/C)/(n log beta). The corresponding block cover gives
the upper box bound log(N_n)/(n log beta). Submultiplicativity
N_{n+m}<=N_n N_m for aligned n,m yields the limiting rate by
Fekete. All assumptions of this argument, including actual
separation rather than a count of formal words, hold.

The quotient matrix is nonnegative, every vertex is reachable
from start, and every vertex is accepting. The count from start is
e_0^T A^n 1. Its limsup nth root equals rho(A): upper follows
from the matrix norm spectral-radius formula, and lower follows
because every row count is bounded by the start count at a
fixed extra length (use a fixed reaching word for that row).
Taking the maximum over finitely many rows yields the lower
limsup. N_n is nondecreasing (append zero to each distinct
prefix value), so restricting to multiples of P does not change
this limsup. Together with Fekete, this proves the formula.

For a positive integer vector v, componentwise inequalities
L v <= D A v <= U v imply L/D<=rho(A)<=U/D, by iterating the
inequalities and comparing v with the all-ones vector. Shifted
power iteration with integer rounding proposes v; the final
integer inequalities, not convergence assumptions, certify the
bounds. Here D=10^9.

| Base | L | U | Approximate dimension (orientation only) |
|---|---:|---:|---:|
| plastic-shift | 2318215602 | 2318215605 | .996679737 |
| quartic-frontier | 2310659729 | 2310659731 | .996988665 |
| third-power | 2140207452 | 2140207454 | .995307452 |
| golden | 1606433302 | 1606433305 | .985047244 |
| quartic | 2326783828 | 2326783830 | .989072764 |
| cubic-nonunit | 2334314566 | 2334314569 | .987594584 |

All bounds, including the 4999-state nonunit case, replay in under
a few seconds in the independent Python checker. The exact matrix
formula is enough for all six dimensions; no claim of a minimal
polynomial for the nonunit case is made.

### Five all-orders recurrence certificates

The checker additionally computes recurrences for the first five
block sequences a_m=N_{Pm}. Coefficients listed in descending
recurrence order (a_{m+l}=c_1 a_{m+l-1}+...+c_l a_m):

- plastic-shift: (10,-25,-2,6,36,66,-30);
- quartic-frontier: (9,-15,-31,24,17,161,593,-171,-2720,302,3486,-2732,44,1380,1096,-1848,1282,1248,-364,72,0);
- third-power: (12,-15,-60,-50,102,-30,0);
- golden: (19,-31,-3);
- quartic: (8,-7,-41,18,-141,648,920,-2476,-826,-1320,1170,11983,-4868,-10763,2907,3414,739,-2862,1332,-90).

Modular Berlekamp-Massey is used only to propose the recurrences.
Each is verified on dim(A) consecutive exact residuals, sufficient
by Cayley-Hamilton applied to A^P. The initial values are printed
by the checker. For plastic-shift this independently reproduces
A92's seven initial values and the exact recurrence. The displayed
modulo-7 Bezout identity in A92 is valid by direct multiplication
and reduction; both leading coefficients survive modulo 7, so no
common nonconstant rational factor is possible. The positive
pole of the nonnegative coefficient generating function is its
nearest pole; its reciprocal is the largest positive root of
A92's degree-seven polynomial. This is equivalent to the matrix
formula (rho(A)^2=lambda). Claim 2 is therefore ACCEPT. In
particular there is no reliance on a numerical fit to finite
prefix counts.

## 3. Independent endpoint theorem review

For a nonincreasing summable positive sequence w_n write
R_n=sum_{l>n}w_l and E for all subsums. When R_n<w_n, any subsum
using an index <=n is >=w_n, and every other subsum is <=R_n.
Both endpoints belong to E. Thus (R_n,w_n) is a genuine gap,
and the limiting infimum of closed-gap ratios is <=min(1,liminf
R_n/w_n). For the reverse bound fix 0<t<min(1,liminf R_n/w_n),
so all sufficiently late terms have R>=t w. Start in the hull
of that tail with target x. At each term choose zero if the
residual r<=R, and one if r>R and r>=w. Otherwise R<r<w;
stop, include all following terms and obtain P+R in [t x,x],
since R>=t w>t r and P>=0. If the process never stops the
residual tends to zero and the target itself is represented.
Therefore any closed gap [u,v] sufficiently near zero has
u/v>t. Letting t increase proves the exact clipped liminf
identity, including the zero case and the empty-infimum convention.

Each weighted generating sequence is strictly decreasing because
its next term is at most the preceding residual, which is strictly
smaller than the preceding term. At a merged cutoff w, after all
terms >=w of a component have been removed, its residual is at
least (a_i/(1-a_i))w, provided at least one was removed.
This holds eventually for every component. Ties retained in a
merged tail only increase its mass. Hence R_n>=tau w_n eventually
where tau=sum a_i/(1-a_i). For tau>=1 the exact eventual
inequality, not merely gamma=1, makes the tail hull gap-free:
the greedy representation never fails, and finite prefix
translations give a finite union of intervals. Infinitely many
strict endpoint gaps prohibit a finite union, since zero is an
accumulation point.

For tau<1, A92 chooses interior commensurable ratios with
normalized thickness sum <eta, then aligns the first weighted
generators of the constant tails. At common period multiples
all components again have equal terms and total strictly smaller
tail mass equals tau' times the common term. The finite prefix
terms eventually exceed this term. The resulting actual gaps
give density of the open strict closed-gap conditions. These
conditions are open by positive distance and joint Hausdorff
continuity. Countably intersecting over eta and small scales
gives generic gamma=tau. The proof correctly makes no claim
about empty interior from endpoint gaps alone. Claim 3 ACCEPT.

The stronger finite-cut theorem in the companion manuscript
dispenses with commensurability and constant tails, simultaneously
for every weight vector. It also describes the full joint tail
state cluster set; the present review does not depend on that
new theorem.

## 4. Literature and scope

Kakeya's exact eventual gap criterion and the First Gap Lemma are
classical, see Marchwicki-Miska, Results Math. 76 (2021), DOI
[10.1007/s00025-021-01479-2](https://doi.org/10.1007/s00025-021-01479-2),
and [Semi-fast convergent sequences and k-sums of central Cantor sets](https://doi.org/10.1007/s40879-020-00438-5).
The merged-sequence representation and trichotomy are already
explicit in [A technique of studying sums of central Cantor sets](https://doi.org/10.4153/CMB-2001-002-8).
The Astels normalized-thickness condition is also classical.
I do not assert novelty for these constituent facts, or for the
general Pisot norm separation method. Targeted searches for the
six exact cap/base witnesses, simultaneous heterogeneous endpoint
states and bounded-ratio generic dimension spectra did not reveal
the same combined conclusions; this is a bounded priority
assessment, not a definitive literature exclusion. The GPW
natural-topology problem was prior-implied as the dossier records.
The full heterogeneous nullity/interior frontier and stronger
uniform topology are still open. No original count change.

**Reproduction:** python3 sims/palis42.py (from the dossier);
Lean 4.36.0-rc2, --error=hasSorry -DwarningAsError=true, eight
named declarations, all standard axioms only. The analytic
Baire, real-algebraic and dimension arguments remain prose.
