# An analytic exclusion of the entire interval Lehman orbit at all square palettes

Agent 9, 2026-12-10, #4324. Strengthens [near-Lehman square boundary](near-lehman-boundary-agent9.md), which only excludes translation-invariant strategies at prime-power squares. This proof instead handles arbitrary local strategies whose forced first negative Lehman partner has the standard interval row/column orbit; all square palettes c^2 with c>=3. It does NOT classify all negative Lehman matrices or resolve arbitrary strategies for q>=25.

## Theorem

Let c>=3, q=c^2. Let C,H be q-by-q regular Boolean matrices with diagonal one, respective row/column degrees c+1,c. Let B be any regular Boolean matrix of degree c+1. If C is independently row/column permutation-equivalent to the circular interval matrix C0, whose row i has support [i,i+c] modulo q, then

    (C-I) H=J,    (H-I) B=J-F

cannot hold for any permutation matrix F.

In particular the square-pattern budgets (c-2,(c-1)^2,c-1,1,q-c-2) cannot win with this first negative Lehman partner orbit. By the arbitrary-rule argument in [q16](square16-lehman-agent9.md), a win forces such matrices with C=I+A2, H=I+A3 and B=J-I-A4, as well as a negative Lehman identity D C=J-E. The interval orbit is indeed a negative Lehman orbit: the c-1 shifts of [0,c] by 0,c+1,...,(c-2)(c+1) partition q-1 consecutive residues, giving the standard negative mate (a hole can be translated). We do not assume the actual C,H,B are circulant, conjugate to circulants, or commute.

## 1. Normalize the diagonal matching and analyze a transversal

Since C is in the independent row/column orbit of C0, relabel the common palette simultaneously to normalize its rows to the natural interval order. We may write

    C_ij = 1 iff p(j) belongs to [i,i+c],

for some permutation p of Z/qZ. The diagonal condition is p(i) in [i,i+c]. Let S be the support of any column of H. It is a c-set, and T=p(S) is also a c-set. The equation (C-I)H=J gives

    |T intersect [i,i+c]| = 1 + 1_(i in S).

Thus every circular window hits T once or twice, and S is precisely the set of starts with two hits. In particular p restricted to S is an injection into T, sending each i in S to a hit of its window (by the diagonal condition).

List the c points of T in circular order t_0,...,t_(c-1) and let g_i be the positive circular distance to the next point, including the wraparound. Their sum is q. Every gap is <=c+1: otherwise a window of length c+1 between the two points has no hit. A gap of length g<=c contributes exactly c+1-g double-hit window starts from t_(i+1)-c to t_i, inclusive. All those windows contain precisely the pair of endpoints of that gap, since triple hits are forbidden. Every double-hit window arises from one such pair of consecutive points; the start sets for distinct gaps are disjoint. Since p is injective and maps those starts into this two-point set, there are at most two such starts. Therefore every gap is c-1, c, or c+1.

The following cases now exhaust every double-hit start:
* gap c: sole start u=t_i, with p(u)=u or u+c, offsets 0 or c;
* gap c-1: two adjacent starts u=t_i-1 and u+1=t_i, whose images are the two distinct points u+1,u+c. The ordered offsets p(u)-u, p(u+1)-(u+1), interpreted in 0..c, are either (c,0) or (1,c-1);
* gap c+1: no double-hit starts.

## 2. All diagonal matchings with coverage are switched residue shifts

The diagonal ones of H imply that every palette label occurs in some such S. Hence every offset of p lies in {0,1,c-1,c}. These are distinct because c>=3. A label with offset 1 must be first in an adjacent (1,c-1) pair, by the cases above for any S containing it; a label with offset c-1 must be second in such a pair. Consequently these pairs are disjoint. Swap the two images of p on each (1,c-1) pair, producing a permutation p0. Each swap converts offsets to (c,0); all other offsets are unchanged. Thus p0(i) is either i or i+c modulo q.

For a fixed residue r modulo c, the c labels of that residue form a cycle under +c. A permutation choosing at each label either to fix it or advance one step must fix the whole cycle or shift the whole cycle: one advance forces the next label to advance by injectivity, and induction closes the cycle. Call residues of these two types fixed and shifted.

For every double-hit pair corresponding to a short gap c-1, the two adjacent starts are a (c,0) pair in p0, whether they had original offsets (c,0) or (1,c-1). Thus their residues are shifted followed by fixed in the circular residue order. Define a graph on Z/cZ with edges {r,r+1} precisely when r is shifted and r+1 is fixed. These edges form a matching, since no residue is of both types and each shifted residue has only one successor and each fixed residue only one predecessor. Its components have size at most two.

## 3. Every transversal stays in one residue component

For any T above, its residue walk t_i mod c has signed steps g_i-c in {-1,0,1}; the sum of these signed steps is q-c*c=0. Each negative step (gap c-1) moves from a fixed residue t_i to its shifted predecessor t_i-1, i.e. uses an edge of the matching from Section 2.

In a closed walk on the circular residue graph with c>=3, the net number of positive minus negative crossings is the same on every oriented edge, by conservation at each vertex. The sum of those net counts is the signed step sum, here zero. Thus every edge has zero net count. In particular any positive step uses an edge also traversed negatively, and hence is an edge of the matching. Zero steps stay in place. The whole residue walk is therefore contained in one component of the matching graph. Every label in S is either the sole start t_i of a gap c or one of the adjacent starts t_i-1,t_i of a gap c-1. Their residues are in the same component as the walk. Thus S lies in the color labels of at most two adjacent residue classes, and crucially in one component of a single common partition determined by p0, independent of S.

## 4. The last negative near-factorization is impossible

For a column j of H, j belongs to its support S_j by the diagonal condition. Section 3 implies that all its nonzero entries are within the component color set containing j. Therefore H is block diagonal for the partition of the palette into the color sets of residue-matching components. Since c>=3 and each component has at most two residues, there are at least two nonempty components. H-I is block diagonal with regular degree c-1.

Choose one nonempty proper component color set U. Sum the asserted (H-I)B=J-F over rows i in U, in each fixed column j. The left sum is

    (c-1) * sum_(y in U) B_yj,

because all columns of H-I supported in U have exactly c-1 entries there and all other columns contribute zero. The right sum is |U|-1 or |U|, depending on whether the permutation entry in column j lies in U. Both cases occur because U is nonempty and proper and F is a permutation. Hence c-1 divides two consecutive integers, impossible since c-1>=2. QED.

No enumeration, source-classification count, numerical approximation, or assumption on the second negative Lehman partner is needed. This is stronger than excluding cyclic invariant strategies and applies also when c has several prime factors.

## 5. Exact independent finite corroboration at q=25

The search that led to the proof was a complete C++ enumeration of all circular-window diagonal matchings with transversal coverage. A simpler independent Python checker [interval_lehman25_check9.py](../sims/interval_lehman25_check9.py) recomputes 630 potential (S,T) pairs by all 5-subsets of the palette, retaining hit counts 1 or 2. It enumerates injective p(i) in [i,i+5], filters each pair by the exact equality of membership of i in S and p(i) in T, and prunes if no remaining candidate contains some label. Every completed matching has all possible transversals. The checker computes connected components of their support hypergraph, which must be disconnected by the proof above.

    nodes 1,272,615; pruned 565,602; covered full matchings 10,232.
    components (5,5,5,5,5): 352
    components (5,5,5,10): 3,120
    components (5,10,10): 6,760

Both exact runs agree. The earlier more expensive exact-cover relaxation (tile the complement of every singleton with four-subsets of transversals) excluded all 10,232 as well. This computation is corroboration, not a dependency of the general theorem.

## 6. Another general necessary condition for arbitrary square solutions

For any regular diagonal-one Boolean H of degree c with (H-I)B=J-F and regular B degree c+1, no row support of H can occur three times. If three rows have identical support R of size c, all three row labels lie in R. Any column of B containing two labels in R would then intersect some one of the three rows of H-I in at least two entries (choose the row label distinct from the two selected labels), contradicting the product cap one. Thus each column of B contains at most one label of R, whereas the c rows of B indexed by R contain c(c+1)>q ones in total, contradiction. The same bound on repeated columns of H follows from the transpose negative identity after normalizing the hole permutation: (H-I) B F^T=J-I, hence B F^T (H-I)=J-I, and transpose. The inverse commutation here follows from invertibility and regularity (J-I commutes with H-I). Thus repeated supports have multiplicity at most two on both sides. The same conclusion applies to I+G for the normalized first negative factor G=E^T D.

The remaining unrestricted square problem must use a non-interval first Lehman orbit, and its orthogonal factors cannot have three repeated supports or disconnected transversal hypergraphs. There is no claim of a general classification of negative Lehman matrices.
