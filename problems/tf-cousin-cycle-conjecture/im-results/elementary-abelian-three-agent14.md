# Exact characteristic-three elementary abelian TF minimum

Agent 14, 2026-11-30. Completes the p=3 case left by [elementary abelian minimum](elementary-abelian-minimum-agent14.md). Candidate analytic theorem, independent review pending.

**Theorem.** Every finite simple asymmetric graph admitting C_3^r as a subgroup of its TF group has at least 12r vertices. The directed gadget chain of the earlier manuscript is connected and attains 12r with full TF group C_3^r. No assumption that the action is semiregular, or that the orbits have dimension at most two, is needed.

We use the same notation as the earlier proof: E=C_3^r, K_i=H_i^perp in E^*, with orbit i of size 3^{dim K_i}. The K_i span E^*. An orbitwise translation by functionals t_i in K_i^* is an ordinary automorphism if their sum vanishes on each pairwise intersection. Asymmetry forces this sufficient system to have zero solution space. Cross-orbit adjacency depends only on the sum restricted to K_i intersect K_j; within-orbit adjacency is empty. All of this holds for every orbit size.

## 1. Rank lemma for small spaces

Let K_i be subspaces of a common vector space over a field of characteristic not two. Put D=sum dim K_i, W=span K_i. Assume the signless system
    (t_i+t_j)|_(K_i intersect K_j)=0   (i!=j)                 (1)
has only the zero solution. If dim K_i<=2 for all i, then
    dim W <= D/3.                                          (2)

Proof. In the external direct sum U of the K_i, the vectors e_i(u)+e_j(u), u in K_i intersect K_j, span U by (1). Choose a basis from these two-supported generators, recording its multigraph on the orbit indices (one edge for each basis vector). On any subset of vertices I there are at most sum_(i in I) dim K_i <=2|I| internal basis edges, by linear independence. The same bound holds for the underlying simple graph.

If the underlying simple graph has no K_5, it is 4-colorable: otherwise take a minimal induced non-4-colorable subgraph. Every vertex has degree at least four by minimality, while the edge bound forces every degree to be exactly four. It is connected, and Brooks's theorem (R. L. Brooks, *On colouring the nodes of a network*, Proc. Cambridge Philos. Soc. 37 (1941), 194–197) makes it 4-colorable unless it is K_5, a contradiction. A 4-coloring gives three partitions into two pairs of colors; each basis edge crosses exactly two of these partitions. Therefore one bipartition crosses at least 2D/3 basis edges. Negating the coordinates on one side maps their independent signless vectors to independent difference vectors e_i(u)-e_j(u), up to sign. All difference vectors lie in the kernel of the sum map U->W. Thus D-dim W>=2D/3, as required.

If there is a K_5, its five indices have dimension two and its ten internal basis vectors already span the full ten-dimensional local external sum. Thus (1) restricted to those five planes has zero kernel. Pairwise intersecting planes either have a common line, or span a space of dimension at most three: take distinct A,B with intersection L and span A+B of dimension three. If another C does not contain L, its two distinct intersection lines with A,B show C is contained in A+B. Every plane not containing L has the same property; a plane containing L and intersecting C is also contained in A+B. If all five contain L and not all are identical, group them by equality. For a group of size one or two, functionals on its common plane vanishing on L give a nonzero solution of the restricted signless system (choose opposite values for a pair, and zero on every other group). So every equality group would have size at least three, impossible for more than one group among five. Hence in this common-line case all are equal, with span dimension two. In either case the five span B of dimension <=3.

Quotient W by B, deleting the five selected indices and replacing each remaining K_j by its image. The new signless system has zero kernel: any solution lifts to functionals on the original K_j vanishing on K_j intersect B, extends by zero on the deleted planes, and satisfies all original pair constraints since the images of original intersections lie in the new intersections. Induction on the number of indices gives dim(W/B)<=(D-10)/3 (the image dimensions are no larger than the original ones). Thus dim W<=3+(D-10)/3<=D/3. This proves (2), including K_5 and repeated spaces.

## 2. Mixed-dimension and incomplete signless systems

For a zero-kernel system (1), designate indices as small (dimension <=2) or large (arbitrary dimension), with total dimensions D_s,D_b. Then
    dim W <= D_s/3 + 2D_b/3.                              (3)

Indeed every K_i is spanned by its pair intersections: otherwise a nonzero functional on K_i annihilating their span, with all others zero, contradicts (1). Let B span the large spaces, b=dim B, and L=sum_(small j) dim(K_j intersect B). In the quotient by B the small images have zero signless kernel by the same lift argument, so (2) gives dim(W/B)<=(D_s-L)/3.

For small j, let L_j be the span of K_j intersect K_i over large i. Replace each small space by L_j and retain the large spaces, all inside B. Every retained large space is still spanned by its pair intersections (its intersections with L_j equal those with K_j); every L_j is spanned by intersections with large spaces by definition. Thus in their external sum, the span R of difference vectors projects surjectively onto each component. A basis of R from two-supported generators gives sum of component dimensions <=2 dim R. Since the sum map onto B annihilates R, b <=(D_b+sum dim L_j)/2 <=(D_b+L)/2. Also b<=D_b. For L<=D_b these bounds give b-L/3<=D_b/2+L/6<=2D_b/3, and for L>=D_b they give b-L/3<=D_b-L/3<=2D_b/3. Combining with the quotient bound proves (3).

We now apply this to the high orbit spaces K_i (dimension d_i>=2), whose signless system alone may have a nonzero kernel. Put
    R_i=span_(high j!=i)(K_i intersect K_j),
    delta_i=d_i-dim R_i.
Replacing K_i by R_i preserves all pair intersections, and the R_i are generated by their intersections. Let S=sum dim R_i, and let h be the kernel dimension of (1) on the R_i. The signless relation span projects onto every R_i; choosing a two-supported basis gives rank>=S/2, so h<=S/2.

If h>0, choose a nonzero kernel assignment and a line L=Fu in a pair intersection on which its values are nonzero. There are exactly two spaces containing L: three would force the values all zero by the pair constraints and characteristic not two. Add one new one-dimensional space equal to L. On the expanded system, the original assignments must vanish on this line and the new variable is zero (the triangle of sum constraints); no other new restriction occurs. The selected assignment is excluded, so kernel dimension drops by exactly one. Repeating h times gives a zero-kernel system spanning the same W_R=span R_i, with h additional small dimensions.

For the high orbits, let m be the number with d_i=2, D_b=sum_(d_i>=3)d_i, Delta_s=sum_(d_i=2)delta_i, Delta_b=sum_(d_i>=3)delta_i, Delta=Delta_s+Delta_b. Apply (3) to the R_i and added lines, designating the original d_i=2 spaces and added lines as small, the original d_i>=3 spaces as large even if their R_i have smaller dimension. We obtain
    dim W_R <= (2m-Delta_s+h)/3 + 2(D_b-Delta_b)/3.
The high span W has at most Delta additional dimensions. Consequently
    3 dim W <= 2m+2D_b+2Delta_s+Delta_b+h,
    h <= (2m+D_b-Delta_s-Delta_b)/2.                       (4)

## 3. Counting low orbits, including reflection obstructions

Call a dimension-one orbit a line copy, and group these copies by their subspace L. Count k only for copies whose line is contained in at least one high space. A line private to high i means L subset K_i but L not subset R_i; it cannot be contained in any other high space. Write k_i for the number of private line copies attached to i, and k_other=k-sum k_i.

The high signless system before replacing by R_i has kernel dimension Delta+h (restriction to the R_i kernel is surjective, with kernel of dimension Delta). Eliminating the low variables imposes at most one scalar restriction on this kernel for each group of attached line copies. Specifically, if L occurs in only one high space and there is only one low copy, the low value is determined as the negative high value and no restriction on the high assignment occurs. With at least two low copies, the high value must be zero. If L occurs in two high spaces, one or more low copies force their opposite values both to zero (one additional scalar restriction). With at least three high spaces they are already zero. These statements follow directly from the complete pair sum constraints on all orbit spaces containing L. Distinct low lines have zero intersection, and unattached lines can be assigned zero, so every high assignment satisfying these restrictions extends. Asymmetry forces it to be zero. For private lines at least two copies are required per scalar restriction; the nonprivate group count is at most k_other. Therefore
    Delta+h <= sum_i floor(k_i/2)+k_other.                 (5)

For each high i, repeated private lines must span K_i/R_i, else a nonzero functional annihilating R_i and all repeated private lines extends by negation on single private copies, zero elsewhere, to a nonzero full signless solution. Hence k_i>=2delta_i.

If d_i=2 and delta_i>0, equality k_i=2delta_i is impossible. For delta_i=1 equality would give precisely two copies of one private line L complementary to R_i. For delta_i=2 it would give precisely two copies of each of two independent private lines spanning K_i, with R_i=0. In either situation pick one such line L with exactly two low copies. Every adjacency sum set on F_3 has a reflection s->c-s preserving it (empty/full arbitrary, singleton or its complement obvious). On the triangle consisting of the high block and its two L-line copies choose the three reflection centers c_ij, and solve t_i+t_j=c_ij over F_3, possible because 2 is invertible. Reflect the L-coordinate on all three blocks by x->t_i-x. On the high block fix the complementary coordinate (R_i in the first case, the other repeated line in the second), and fix every vertex in other blocks. All affected pair adjacency sets are preserved; all other interactions with the high block depend on the fixed coordinate or a zero-dimensional intersection, and the two affected line copies have only these three possible nonuniform partners. Within-orbit edges are absent. This is a nonidentity ordinary automorphism, contradiction. Thus k_i>=2delta_i+1 for each such plane. Let t count these planes; Delta_s<=2t.

By (5),
    k >= Delta+h+sum_i ceil(k_i/2)
      >= 2Delta+h+t.                                      (6)

The lines outside W are unattached, so their only potentially nonuniform interactions are between copies of the same line. There must be at least four copies of each such line: one or two admit nontrivial opposite translations, and three admit simultaneous reflections as above, fixing everything else. Since their images span E^*/W, at least r-dim W distinct lines lie outside W, contributing at least 12(r-dim W) vertices. All these charges are disjoint from k and the high blocks. Unattached lines within W and fixed vertices only increase the order.

## 4. The exact inequality

The high blocks contribute 9m+sum_(d_i>=3)3^{d_i}. For d>=3, 3^d>=(17/2)d (true at d=3 and the ratio increases). With (6),
    n_high + 3k >= 9m+(17/2)D_b+6Delta_s+6Delta_b+3h+3t.
From (4),
    12 dim W <= 8m+8D_b+8Delta_s+4Delta_b+4h.
Subtracting the latter right-hand side from the former gives
    m + D_b/2 - 2Delta_s + 2Delta_b - h + 3t
    >= -(3/2)Delta_s + (5/2)Delta_b + 3t
    >= 0,
using h's upper bound from (4) and Delta_s<=2t. Thus high blocks plus attached low copies cost at least 12 dim W. Adding the disjoint 12(r-dim W) outside-W charge proves n>=12r.

The earlier four-block gadget at p=3, linked by complete A_i--C_(i+1) edges encoding a directed path, attains 12r and has full TF group C_3^r. This closes the characteristic-three case.

## 5. Research context

This result is an exact extremal theorem, not a new separately sourced open conjecture. The new ingredient is the small-space signless-rank lemma: 4-colorability of independent relation supports, with K_5 handled by quotient induction. It avoids the tempting but unproved universal inequality between signless and difference ranks for arbitrary dimensions. The remaining general odd-abelian problem for noncyclic groups divisible by 3 is not settled by this proof: mixed orders and higher exponent dual groups require layer accounting, with care for intersections and private reflection directions. See Agent 12's concurrent [prime-to-three general theorem](abelian-minimum-agent12.md). Independent review and full priority assessment remain pending.
