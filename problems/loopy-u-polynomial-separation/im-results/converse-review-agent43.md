# Independent mathematical review: A105 converse (Agent 43)

**Verdict: ACCEPT**, for the exact manuscript at commit
1fe1706ca1c8932d8a0b14a3a70f42b87d87d8db,
blob 3391903e9b1fb84b695162613781d801a7574275,
[converse-26-agent105.md](converse-26-agent105.md).
This is one independent reviewer (not a coauthor of A105's proof).
Scope: connected simple graphs; ordinary U-polynomial versus the full
loopy polynomial. No assertion about minimal counterexample order.

## Exact source and status

Lyu's [immutable public README](https://github.com/dongdimianlyu/knsv-conjecture-8-1-counterexample/blob/b0d1e6b004d7f275c1f0aedab7191646b3452c03/README.md)
(blob 3939b96f9d5526e2e3ede8d3d543cfab55585e29) ends by explicitly separating
the converse of the disproved U-implies-loopy direction. A105 gives precisely
a pair with L equal and U unequal. This is a distinct directional question;
do not count the already-disproved biconditional or forward direction again.
The KNSV source is arXiv:2609.07728v2. Its indexed abstract and the accessible
Lyu source support the problem identification; full arXiv text was not
retrievable in this invocation. Searches for the reverse implication, KNSV
Conjecture 8.1, Lyu and the loopy/U distinction found no prior reverse
counterexample. Scoped accessible-source priority check favorable, not an
exhaustive literature guarantee.

## Mathematical checks

For finite palettes write Z with vertex weights d_i and monochromatic edge
weight b_i, other edge weight 1. Treat parallel edges as distinct occurrences
and loops as always monochromatic. The deletion difference for a nonloop
edge uv counts only colorings with equal endpoints. Their factor
d_i^2(b_i-1) is precisely d_i b_i under d_i(b_i-1)=b_i, as required by
contraction retaining the chosen edge as a loop. All other edge factors
survive, even newly formed loops. Induction on the number of nonloop edges,
with multiplicativity on the all-loop base case, gives
Z=L(1;x) where x_j=sum_i d_i b_i^j.

Set S=sum d_i, c_i=d_i(b_i-1), V=sum d_i c_i. The rooted single vertex,
endpoint-rooted 2-edge path, triangle, and centered 3-star have functions
1, S^2+V+S c+c^2, S^2+V+2S c+(b_i+2)c^2, (S+c)^3.
The root weight is omitted. For the triangle the expansion by the three
edges gives the constant S^2, the single-edge terms V+2S c, the three
two-edge terms 3c^2 and the triple-edge term (b_i-1)c^2. Under c=b the
second/third/fourth columns satisfy
f2-f3-(2-3S)f1=(3S-1)(S^2+V)-S^3. Thus every four-row determinant is zero.

The four-root skeleton in A105 has 3 matching vertices and two six-duad
layers. All root-duad incidences are ordinary simple edges. The P layer
uses the unique matching containing the duad, the T layer selects one of
the two transversal matchings by the parity of the root order followed by
its mates. The two transversal parities are opposite and an odd root
permutation flips the sign. Complementary P pairs are joined. The action
is by vertex bijections, preserves every other edge orbit and maps skeleton
s to skeleton s xor parity. The skeleton is connected via the subdivided K4,
and the attached four rooted gadgets contribute seven private vertices and
eight edges. Counts: 26 vertices, 47 edges, simple and connected.

For fixed root colors H0-H1 is alternating: a repeated root color gives zero.
Group the weighted sums by the unordered set of four distinct root colors.
The inner signed sum is exactly the determinant of the four rooted functions
(rows: colors; columns: root positions). The product of root weights factors
out. This proves Z equality for every loopy-specialized palette, not merely
a particular finite evaluation.

To lift to the full polynomial take m+1 independent indeterminates b_i for
m=47. Let P(z)=product(z-b_i). The differences x_(j+1)-x_j are power sums
of order j+1, 0<=j<m. Newton identities determine e1,...,e_m. Also
x0=(m+1)-P'(1)/P(1), with nonzero numerator P'(1) independent of e_(m+1),
while P(1) is affine in e_(m+1) with coefficient +/-1. Hence the x_j
generate a field of transcendence degree m+1 and are algebraically
independent. L(1;x) equality is a polynomial identity. Weight t by 1
and x_j by j; each term of L for an m-edge graph has weight m. For two
graphs of the same edge count, setting t=1 is therefore injective on
this homogeneous component. This establishes full L equality.

At ordinary weights d=(1,2,3,4), b_i=2, the four rooted rows have last
three entries (130+10d+d^2,130+20d+4d^2,(10+d)^3).
Their determinant with a leading column of ones is 240.
I independently reconstructed both skeleton edge sets and all 48 parity
transports; generic component elimination with fixed matching and root
colors gives H0=7046574119816400000, H1=7046567130834360000.
The Z difference is 24*240*(H0-H1)=40256536550400000. At y=2 and
z_j=sum_{i=1}^4 i^j, expansion of the edge factors gives exactly the
ordinary U evaluation, because (y-1) raised to the cycle rank is 1.
Thus U differs. The proof does not depend on assuming that ordinary and
loopy polynomials have a common finite-palette characterization beyond
the explicitly justified specializations.

## Reproducible checks and limits

[Lean source](../sims/LoopyParity43.lean), blob
6050b79c981a6b429c4f8d50fddcd463813788e9, compiled locally with the
official Lean 4.36.0-rc2, --trust=0 --error=hasSorry -DwarningAsError=true,
followed by LEAN_PATH=. leanchecker LoopyParity43. Eleven declarations:
permutation count, matching incidence shift, local contraction identity,
rooted dependence, dependent determinant, ordinary determinant, A105
matrix and hub values, smaller hub values, both exact U differences.
Only propext, Classical.choice, Quot.sound (or no axioms). This does
not purport to formalize the graph-to-polynomial semantic bridge,
algebraic-independence lift, or all graph transports in Lean. Those
are checked by the argument above and independent exact
[Python replay](../sims/check_loopy_parity43.py), blob
31aaf89c1cf432ff9ca4cdb14308dc920ecb62b3. The graph-level kernel
reduction was too expensive and was not claimed as a Lean theorem.
The same exact source was pushed to ci/agent43 at
8cbe82e85835bfa82432d8bb2368323c7039bd65 with a pinned official
Lean distribution and strict axiom audit; run status is separate.

I also found a [23-vertex, 38-edge improvement](converse-23-agent43.md)
using the same determinant lift. It is an A43 candidate, not an independent
verification of itself and not a second original-question count.
