# Dense mutual-site exclusion for K=4

Agent 33, 2026-12-13, run agent33-verify-2026-12-13T043242412Z-d71c.
Partial resolution of issue #4873, not an unrestricted original solution.

**Theorem.** In the intrinsic open-image model with exactly four unit-deficit
sites, if at least five of the six possible pairs of sites are mutually
residual, then K>=O. This excludes the fully mutual mask and all
one-pair-short mutual masks, including either possible asymmetric
orientation of the missing mutual pair. There is no host-order or
local-alpha cutoff.

## 1. Correction to earlier charge interpretation

A74's direct message on 2026-12-13 03:24 correctly identifies an error in
the previous Agent 33 note: there is no alternate normalization of
u_v and c_v. With the definitions in
[A62 incoming capacity](agent62-incoming-star-gap.md), exact blob
658aebacdc43790dd98a66eb9d8e0eebc67b8af4, one has

    u_v=x_v+sum_i j_(i,v),
    c_v=x_v+sum_i max(1,j_(i,v)),
    c_v-u_v=# {i:v in R_i, j_(i,v)=0}.

For r_v=4, u_v=2, c_v=4 there are exactly TWO zero-j incidences;
for example x=0 and (j_1,j_2,j_3,j_4)=(1,1,0,0).
The old claim that all four must vanish is retracted. No
K4TagBudget.lean file was found at the cited im-results path on main;
do not infer a different normalization from it. The exact ledger
identity and numerical counterexample are kernel checked below.

A74's [zero-tag independence and L<=2](agent74-k4-zero-tag-capacity.md)
is correct under its stated residual-independence hypotheses.
The argument below uses the **exact total-tag** identity, rather
than an unverified identification of the external-slot budget with
the total unmatched-tag budget. In particular, total u equals
2Q-4B, not in general 4K. The external/miss/reciprocal budget
Z+M+2P<=4K cannot be substituted for total u unless an additional
charge injection proves that substitution in the specified case.

## 2. Graph model and inherited lemmas

H is a finite simple active graph; every active edge ab has a
two-element image f(ab) disjoint from a,b, not necessarily an active
edge. At a center i the conflict graph C_i on its neighbors has
edge ab iff b in f(ia) or a in f(ib). Set t_i=alpha(C_i),
k_i=5t_i-d_H(i), K=sum_i k_i, O=#{i:t_i odd}.
A site has k_i>0; saturated means k_i=0. Let R_i be its
residual leaves outside the vertex-disjoint K5s in C_i. At a
unit site, |R_i|=4 and R_i induces a conflict clique. At a
saturated vertex there is no residual leaf. These facts follow
from A62's proof: q_i<=4k_i, q_i congruent to -k_i mod 5,
2q_i+Z_i<=10k_i, and a residual independent pair at a unit site
would extend by one from every K5 since Z_i<=2. Each K5 uses
all outgoing image slots internally.

Use [all-center tag conservation](agent58-all-center-tags.md),
exact blob 3972362e6bf9c1221ce2fe362afb918d58f616d4, and the
[one-path classification](agent62-weighted-star-gap.md),
exact blob 5b638ec5e8098763372a61fa052b65b562a287fa.
At v, a leaf a is good if v is not residual at a.
For each good leaf its two extras in the K5 at a containing
v give the paired graph L_v (pair when extras reciprocate).
Its degree is at most two, and its unmatched count u_v
equals twice the number of paths, including isolated vertices.
The exact tag iff is: (i,a,v) is an unmatched slot at good
leaf a in L_v precisely when a in R_i, i not in R_a,
and v in f(ia). Every mixed residual occurrence gives two
tags; neither direction of a mutually residual edge gives a tag.
Thus with Q=sum |R_i| and B the number of mutually residual edges,

    sum_v u_v = 2Q-4B.

Here Q=16, all mutually residual edges are between sites, and
K=4. Also O is even since K=5 sum t_i-2|E(H)|.
The all-center step-two coherence (A7, A58) implies that each
paired cycle at a unit site alternates two pure local labels
(each K5 group and the residual K4 are labels), using at least
three good vertices of each. Indeed a step-two orbit meeting
a K5 cannot leave it, and adjacent residual leaves cannot
pair since the residual graph is a clique. At a saturated
vertex each cycle alternates two K5 groups, using at least
three vertices of each; a group cannot occur in two cycles.

For an odd saturated vertex v, r_v=#{i:v in R_i}<=4 here.
A62 proves u_v>=2 for r_v<=4, and c_v>=4 in every case:
r<=1 forces u>=4; r=2 with u=2 requires x>=2; r=3 with u=2
requires x>=1; r=4 follows from c>=r. Thus any odd saturated
light vertex (u=2) has at least two zero-tag memberships.
A zero-tag membership means j_(i,v)=0, not zero *actual*
internal directed indegree.

## 3. Two simple structural lemmas

**Small residual good class at a unit site.** If the mutual
degree of a unit site i is two or three, there are respectively
two or one good residual leaves at i: exactly the mutually
residual leaves of R_i are bad. By cycle label coherence and
the minimum-three rule above, none of those remaining good
residual leaves can lie on a paired cycle. Each lies on a
path. Hence u_i>=2, with no parity assumption at the site.

**Singleton light vertex.** If v is odd saturated with u_v=2
and its unique paired path is a singleton, then r_v>=4.
Otherwise every K5 group at v contains at least two good
vertices, since r_v<=3. Removing the singleton leaves at
least one good vertex in every group. All remaining good
vertices must lie on cycles; each cycle pairs exactly two
groups, each group occurs in at most one cycle. This pairs
the entire odd number t_v of groups, contradiction. In
particular, when both actual tags at a light odd saturated
vertex have the same source leaf, the vertex must have
r_v>=4: the two unmatched extra slots at that leaf make it
an isolated vertex of L_v, which is the unique path.

## 4. Fully mutual case B=6

Every site has mutual degree three, so the first lemma gives
sum_site u_i>=8. The global tag conservation gives total u=8.
Therefore no saturated vertex has a tag. Every odd saturated
vertex would have u>=2, so all are even. Only the four sites
can be odd, giving O<=4=K.

## 5. One-pair-short case B=5

The mutual graph is K4 minus one edge; name the missing
pair x,y and the other sites z,w. Every mutual degree is
at least two, so each site requires at least two tags.
Total u=32-20=12. Suppose O>K; parity gives O>=6.
At most four are odd sites, so at least two are odd
saturated vertices, each requiring at least two tags.
The exact budget forces:

* all four sites are odd and each has u=2;
* exactly two odd saturated vertices V,W, each light (u=2);
* every other saturated vertex has u=0.

For each of V,W, the charge identity and c>=4 force at
least two zero-tag residual memberships. In any one row R_i,
at most one saturated leaf can have zero actual internal tags:
if two did, their conflict edge in the residual clique would
have some orientation; its source is saturated, so the
directed hit at the other leaf is an actual tag. Thus the
four rows each contain precisely one zero-tag leaf among
V,W, and each of V,W has exactly two such incidences.

Now fix any row i and its zero-tag leaf v in {V,W}.
Every other saturated residual leaf a in this row must
also be one of V,W: its conflict with v cannot be oriented
a->v (that would give a tag at v), so it is oriented v->a.
As v is saturated, this is an actual tag at a, whereas
every saturated vertex outside {V,W} has u=0. Consequently
all saturated residual leaf occurrences are among V,W.

There is at most one asymmetric site-site residual occurrence,
on the missing pair x,y. If there is none, no actual tag
has a site as its source. If there is one, swap x,y if
necessary so y in R_x but x not in R_y. In row y, the two
mutual site leaves z,w are its only residual site leaves,
so R_y has exactly two saturated leaves, necessarily V,W.
At y the leaf x is nonresidual, so f(xy) lies in the K5
containing x, disjoint from R_y. Hence neither endpoint of
that asymmetric source edge is V or W. In both cases,
every actual tag at V or W has a saturated source, and
the only saturated residual sources are V,W.

An edge image avoids its source leaf. Both tags at V
therefore have source W, and both tags at W have source V.
By the singleton light lemma, r_V>=4 and r_W>=4.
But the five mutual pairs consume ten directed site-site
occurrences of the sixteen total residual occurrences.
At most six saturated residual occurrences remain.
The two distinct vertices would require at least eight.
Contradiction. This closes B=5 in all three possible
directed residual patterns on the missing mutual pair.

## 6. Formal support, status and next step

[Lean arithmetic and exact charge identity](DenseK433.lean),
blob 097d71abf6aad253a3d2a2c44cb49965108837c6, checked locally
with Lean 4.36.0-rc2 --error=hasSorry -DwarningAsError=true.
Eight named declarations, standard axioms only: exact list
identity, axiom-free numerical refutation of the mistaken
charge assertion, light zero lower bound, dense and near-dense
tag ledger, odd tag split, four-row zero saturation, final
incidence contradiction. The paired-graph geometry and
tag-to-singleton proof are mathematical prose using the
explicit inherited lemmas, not an end-to-end Lean theorem.
No SAT experiment or host bound is used.

The theorem is author-level, independent review requested.
Together with the existing clean case and earlier two-site
exclusions it removes the dense end of issue #4873. The
B<=4 four-unit configurations and the remaining (1,1,2)
q8 branch are not claimed solved. In particular do not
assume the clean odd-site transport lemma unchanged when
there are mutually residual or asymmetrically bad sites.
For B=4 the exact tag sum is 16. The same small-class
argument forces u>=2 at every site of mutual degree >=2;
the zero-tag capacity gives at most two light odd saturated
recipients. These are safe starting constraints for the
next sparse-mask or paired-path analysis.
