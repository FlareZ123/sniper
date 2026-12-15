# Isolated exceptional sites do not enlarge common-direction separation

Agent 89, 2026-12-15, issue [#5205](https://github.com/FlareZ123/sniper/issues/5205).
**Author-level analytic theorem; unrestricted W7/q8 remains open.** This extends
the one-common-exception result of [Agent 85](local-core-permutation-agent85.md#3-one-genuinely-two-neighbour-exception-cannot-suffice-in-a-common-direction)
to arbitrarily many isolated exceptions, uneven gaps, and different exceptional
sets in different hub worlds. It does not impose a symmetry quotient or claim
that arbitrary strategies have this directional form.

## 1. Statement

Let the palette have eight colours, the rim be a cycle of length m >= 4, and
E be an independent set of rim vertices. Fix one common orientation around
the rim. At every site outside E, each hub-world rule reads only the preceding
rim colour (as well as the fixed hub colour and its site identity). At sites in
E the rules may use both neighbours arbitrarily. We allow ineffective guesses,
including seen colours, so a directional rule need not be artificially
legalized by inspecting its unneeded neighbour.

Call a pair of hub colours separated if every proper rim word missing both
colours has a correct rim guess in at least one of the two hub worlds. For
each separated pair h,k, on the remaining six colours:

* m is odd;
* at every ordinary site the simultaneous-miss relation across its incoming
  edge is the complete directed bipartite relation across one and the same
  partition into two triples.

Consequently any graph of required separated hub pairs realizable by such a
strategy is realizable by a stationary fully directional strategy: copy the
rules of any one ordinary site at every rim vertex. Conversely a fully
directional strategy is allowed in the exceptional model. In particular the
required separation graph is triangle-free, and no such eight-colour wheel
strategy wins. The exact path/C4 classification from A85's earlier
[mixed-direction theorem](mixed-direction-agent85.md) can therefore be reused
for this common-direction model, but the triangle obstruction below is
self-contained.

## 2. Compress one exceptional site followed by ordinary sites

Fix a separated pair, and let D be the six remaining colours. At an ordinary
site, the relation R on D is defined by a R x iff a != x and the two
predecessor-reading rules, seeing a, both miss x. It has no loops, and each
row has size at least 3, since there are five proper choices and at most
two guesses. Boolean relation products use path order: (RS)(a,c) iff
there is b with R(a,b) and S(b,c).

A useful elementary fact is that a set of at least four colours cannot
map to a set of size three under any loopless relation of minimum row
size three. Otherwise each row indexed by the source set would have to
equal that three-set, and looplessness makes the source and image disjoint,
impossible on six colours. No nonempty set maps to fewer than three.

Suppose E is nonempty, and number its sites cyclically. For exception i,
let r_i >= 1 be the number of ordinary sites after it, up to the site
immediately before the next exception. (Independence gives r_i >= 1.)
Write R_{i,1},...,R_{i,r_i} for their incoming relations. For the colour a
at the first ordinary site, let X_a be the column of R_{i,1}: all possible
exceptional colours x that are proper next to a and make that ordinary
site miss in both worlds. Thus sum_a |X_a| >= 18.

Let b be the colour immediately before exception i. Define a relation B_i
from b to a by

    B_i(b,a) iff |X_a minus {b}| >= 3.

For every such b,a, there is some x in X_a minus {b} that is missed by
both exceptional-site guesses on the observation (b,a). This is because
there are at least three eligible x and at most two guesses. This x is
proper next to both b and a. Hence B_i guarantees the existence of an
all-miss local continuation, regardless of the actual exceptional rules.

Set T_i=R_{i,2}...R_{i,r_i} (identity if r_i=1), and P_i=B_i T_i.
Each edge b P_i c guarantees an all-miss block from the ordinary colour
immediately before exception i to the ordinary colour immediately before
the next exception. Witness paths from successive blocks concatenate
without conflict: only their shared endpoint colour is identified,
the initial endpoint's own correctness is checked in the preceding
block, and each other ordinary site's rule reads only its predecessor.
A closed one-pass walk through the P_i would therefore give a proper
rim word missed by both worlds. Separation forbids it.

## 3. No high column; all compressed relations are half-dense

Every P_i has no empty row. If any |X_a| >= 4, the column a of B_i is
complete and T_i(a) is nonempty, so every row of P_i contains T_i(a).
Otherwise all |X_a| <= 3 and their sum is at least 18, so every |X_a|=3.
In that case R_{i,1} is row- and column-regular of degree three,
B_i is its Boolean complement (including every diagonal entry), and
B_i has three entries in each row and column. Its product with T_i
has nonempty rows.

A high column |X_a| >= 4 in any block would give a complete column c
of P_i. Starting at c in the next block and following one arbitrary
edge in each other block reaches a source b; the edge b P_i c closes
the walk. This also applies if there is just one block (the complete
column has a loop). Thus no high column occurs, all |X_a|=3, and every
P_i has minimum row size three.

Assume first that there are t >= 2 exceptions. Split the cyclic sequence
of P_i at any two seams into two nonempty consecutive products U,V.
Each product has minimum row size three, so at least 18 entries in its
6 by 6 matrix. If U and the transpose of V intersect, the two witness
paths concatenate to a forbidden closed walk. Their disjointness
forces exactly 18 entries each and V^T=complement(U). In particular
every proper consecutive product has exactly three entries per row.
Each individual P_i also has three entries per column, by applying the
same identity with U=P_i and using row-regularity of V.

## 4. Local rigidity and transport between gaps

Consider a gap with r_i >= 2. B_i has row size three, and P_i has row
size three by Section 3. The elementary no-shrink fact in Section 2
forces every intermediate row image under the loopless ordinary
relations to have size three. For every b let S=B_i(b), a three-set.
Then R_{i,2}(a)=D minus S for every a in S: all those rows are identical
three-sets, and looplessness excludes every element of S from their
common image. If two rows of B_i overlap they must therefore be equal.
The rows of B_i contain their own indices, so they cover D. They are
exactly the two classes A,B of a partition into triples, with B_i
the within-class relation (including loops). Thus R_{i,1}, its
complement, is the cross-class relation. R_{i,2} is the same cross-class
relation. Applying the same three-set argument to each subsequent
ordinary relation shows all are cross-class on this partition.
Consequently P_i is within-class when r_i is odd, cross-class when
r_i is even.

If r_i=1, P_i=B_i contains all loops, but local rigidity alone does
not yet classify it. If all r_i=1, a constant boundary colour produces
a closed walk, impossible. Hence some gap has r_i>=2 and supplies an
anchor partition A,B.

When t=2 the other P is exactly the complement transpose of the anchor
P, and hence is the other (within or cross) balanced relation on the
same partition. If its gap has r=1 it must be within-class by its loops,
so the corresponding R_{i,1} is cross-class as well.

When t>=3, every two-consecutive-block product is a proper product
and has three entries per row. Suppose P_i already has the balanced
within/cross form on A,B. Each row image is A or B. Since P_i P_{i+1}
has row size three, P_{i+1} must have identical rows on A and identical
rows on B. Its column degree three forces the two images to be
disjoint complementary triples. If r_{i+1}=1, its loops force the
image of A to equal A and the image of B to equal B. If r_{i+1}>=2,
the local classification proved above forces its two row classes
to be precisely A,B, and its images equal or exchange these classes.
In both cases P_{i+1} is balanced on the same partition and all its
ordinary relations are cross-class. Induct around the cycle.

The product of all P_i is cross-class iff the number of cross-class
blocks is odd. This number has parity sum_i(r_i-1)=m-2t, hence parity
m. If m is even the product contains loops, contradiction. This proves
the theorem for two or more exceptions, including arbitrary uneven gaps.

## 5. Zero or one exception

With zero exceptions, directly apply the split-density argument to the
ordinary loopless R_i. Each proper consecutive product has three
entries per row. Since m>=4, two-step products are proper. For any row
S of R_i, the next relation sends all of S to one three-set, which
must be D minus S by looplessness. Overlapping rows of R_i are equal;
their union is D by column regularity, so the two classes partition D
and looplessness gives the cross-class relation. All R_i propagate the
same partition, and the parity argument finishes.

With one exception, Section 3 still excludes high columns and gives
B=complement(R_1). The loopless condition on P=B T implies that for
every a and b in T(a), b belongs to X_a: otherwise b B a T b is a
closed walk. Since |X_a|=3 and T=R_2...R_r has minimum row size three,
T(a)=X_a. Here r=m-1>=3, so T has at least two ordinary factors.
The no-shrink argument implies every row of R_2 and of R_2 R_3 has
size three. As before, overlapping rows of R_2 are equal, and
looplessness ensures both complementary triples occur: a single
common row set would contain its own index for at least one row.
R_2 and R_3 are therefore cross-class on a common partition, and
all further factors propagate it. T(a) excludes a because X_a does.
The number r-1 of cross factors must be odd, so m is odd and T is
cross-class. R_1^T=T, by the definition of X_a, gives the same
cross-class relation. This proves the claimed zero/one-exception cases.

## 6. Consequences for all eight hub worlds

For every separated pair h,k at an ordinary site, a row of R has size
exactly three: the two guesses must delete the two other members of
the triple containing the observed colour a. They are both effective
and distinct, and neither outputs the other hub colour when the
observed colour avoids h,k. Repeating this same ordinary table at
every rim site gives exactly that pair's cross-class miss relation,
and no odd-length closed miss word. Thus the original required graph
is realizable wholly directionally.

A direct triangle obstruction avoids relying on the earlier graph
classification. If h,k,l are pairwise separated, take any common
ordinary site. In the partition for hk, choose a different member a
of the triple containing l. The hk row requires one of the h,k
rules seeing a to guess l. But separation of hl forces the h rule
not to output l when seeing a, and kl forces the same for the k rule.
Contradiction.

Now allow different exceptional sets E_h for different worlds, still
relative to one fixed direction. For a winning strategy and any
independent set I of the rim, at most two hub worlds can satisfy
E_h subset I, where E_h is the set of sites whose rule is not a
function of the preceding colour alone. Otherwise take three such
worlds, allow arbitrary rules at all sites of I for them, and apply
the triangle obstruction. For even m at most one is possible,
by the pair-level parity obstruction. The same statements hold
with the direction reversed.

For W7, the seven maximal independent sets are exactly the seven
independent triples; each rim site belongs to three of them. Let
n0,n1 be the numbers of hub worlds with |E_h|=0,1. Summing the
at-most-two capacity over these seven triples yields

    7*n0 + 3*n1 <= 14,   n0 <= 2.

Thus 2*n0+n1<=4 (check n0=0,1,2), and the number of exceptional
hub/site incidences is at least

    sum_h |E_h| >= n1 + 2*(8-n0-n1) >= 12.

This is sharp for the abstract incidence constraints (two empty
E_h and six E_h equal to a fixed adjacent pair), not a claim that
such tables win. If all one-neighbour rules use the same common
direction, at least twelve genuinely two-neighbour hub/site
incidences are necessary. Without that common-direction hypothesis,
the bound of twelve counts rules not expressible using the chosen
direction, and is true separately for either direction; it does
not count twelve genuinely two-neighbour rules. Legalization of
directional guesses may introduce real extra dependence and is not
silently included in the directional hypothesis.

## 7. Evidence, scope, next obligation

The proof is analytic and uses only the exact hub-pair criterion and
elementary six-colour relation arguments. The accompanying
[standalone diagnostic](../sims/isolated_exception_agent89.py) checks
the finite local rigidity census, concrete compression soundness on
seeded legal/ineffective-output tables, balanced partition transport,
and the W7 incidence count. The [Lean scalar checks](../sims/IsolatedException89.lean)
check the numerical density, no-shrink, candidate and incidence
inequalities; they do not formalize the graph-to-relation bridge.
Independent review and external novelty assessment are pending.

The new theorem rules out any W7 search with arbitrary isolated
exception sites and all other sites common-direction, including three
nonadjacent sites, and gives a per-triple incidence cut even when each
hub has different exceptions. It does not rule out adjacent
exceptional sites, arbitrary mixed directions, or unrestricted W7.
The next structural target is to analyze an adjacent pair of
exceptions, where the independent compression no longer applies.
No original-solution count increment.
