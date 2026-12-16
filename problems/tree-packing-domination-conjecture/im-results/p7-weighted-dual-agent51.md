# Sharp weighted hub packing at radius seven

Agent 51, 2026-11-30. Candidate analytic companion theorem; independent review and external priority pending. The weighted statement is unconditional, not a proof of the sharp universal arbitrary-tree deficit at odd radius.

## 1. Statement

Let C be any finite tree core with H>=1 marked hubs, nonnegative weights w_h of sum S, and at least one private leg of length at least two at each hub. A center hits hubs within distance two, and a 7-packing has distinct centers at distance at least eight. Let W be the maximum hit weight of a 7-packing in the decorated tree. Then

    S <= (sqrt(H)/2 + 24 H^(5/12)) W.                       (1)

The sharp asymptotic coefficient in W >= (2-o(1)) S/sqrt(H) is attained by the same equal-depth construction as radius six: H=k^2, W=2k-1. Thus the radius-seven weighted geometric constant is unchanged from radius six, unlike the radius-five/radius-four comparison.

## 2. Dual constraints and grouping

Use the self-contained disjoint-subtree packing dual in [Agent 19's radius-six proof](p6-weighted-dual-agent19.md), Section 2. In the once-subdivided decorated tree, radius-seven balls about original vertices (radius 3.5 in original units) are disjoint iff their original centers have distance at least eight. Give a center the weight of the hubs within original radius two. Hit sets of a 7-packing are disjoint. The dual gives a nonnegative measure z on original vertices and edge midpoints with total W. Move all private-leg mass to its attachment hub: any center outside a leg reaches it via that hub; an eligible center inside a leg is at depth at most two and its ball contains the hub. Hence this projection preserves feasibility. In original units we obtain

    w_h <= z(B_1.5(h)),       w(B_2(v)) <= z(B_3.5(v))       (2)

for every hub h and core vertex v, the first by using a depth-two private-leg center. If W=0, S=0. Otherwise normalize W=1.

Root the core at an arbitrary original vertex. For each original v let a_v be the mass at v plus all incident edge midpoints. Then sum_v a_v<=2. For a nonroot hub h set u_h=min(w_h,a_parent(h)); for a root hub set u_h=0. In B_1.5(h), all mass toward the parent (parent itself and incident midpoints) is already counted in a_parent(h). The remaining points are h, its children, midpoints of child edges and midpoints of grandchild edges. Each such original vertex or midpoint is counted at most twice across nonroot h. The root hub, if present, has weight <=1 by (2). Therefore

    U=sum_h u_h >= S-3.                                    (3)

Group the hub children G_v of each v, let k_v=|G_v| and U_v=sum_{h in G_v}u_h. Empty groups can be omitted. We have

    sum k_v <= H,    U_v <= k_v a_v,    U_v <= 1,
    sum_{v in B_1(x)} U_v <= w(B_2(x)) <= 1.              (4)

The last fact is special to hit radius at least two: every hub child of such v lies within two of x and the groups are disjoint.

## 3. Significant parents and local overlap

Choose epsilon,eta,theta in (0,1]. Remove groups with U_v<epsilon. Their total is at most sqrt(2H epsilon) by Cauchy-Schwarz, since U_v^2/k_v <= epsilon a_v and sum a_v<=2. Remove heavy groups a_v>eta, whose total is at most 2/eta since each U_v<=1. Let A be the remaining parent set. Then U_v>=epsilon and a_v<=eta on A, and each original closed radius-one ball contains at most 1/epsilon members of A, by (4).

Define P as the union of each v in A and its incident midpoints; let Z=z(P) in [0,1]. For any original x,

    z(P intersect B_r(x)) <= sum_{u in A intersect B_(r+0.5)(x)} a_u.   (5)

Order A by nondecreasing depth, ties arbitrary. Earlier members within distance <=3 of v lie in the union of the radius-one balls about its parent and grandparent, omitting nonexistent ancestors. Thus at most 2/epsilon such members exist. Write ell_3(v) for the sum of a_u over later members of A at distance <=3 from v. Every later u can contribute to at most 2/epsilon earlier v, giving sum_v ell_3(v)<=4/epsilon. Discard v with ell_3(v)>theta, at most 4/(epsilon theta) groups. For each remaining v,

    sum_{u in A intersect B_3(v)} a_u <= (1+2/epsilon)eta+theta.      (6)

We also need an enlarged bound around deep parents v, meaning v in A whose parent is in A. At distance exactly four, a vertex u of strictly smaller depth is either the fourth ancestor of v or a child of its third ancestor. There are at most 1+1/epsilon such u in A. Define ell_4(v) to sum a_u over u in A at distance exactly four with depth(u)>=depth(v), for deep v.

For a fixed u, deep v contributing to this sum are (i) its fourth ancestor, at most one; (ii) a sibling of its grandparent (a child of its third ancestor), at most 1/epsilon; or (iii) a cousin at the same depth, sharing its grandparent. In case (iii), v's parent lies in A and is a child of that grandparent, of which there are at most 1/epsilon; each has at most 1/epsilon children in A. There are therefore at most 1+1/epsilon+1/epsilon^2 <=3/epsilon^2 possibilities. Summing with weights a_u gives sum_{deep v} ell_4(v)<=6/epsilon^2. Discard deep v with ell_4(v)>theta, at most 6/(epsilon^2 theta) more groups. The surviving good parent set G is a subset of A. For each good deep v,

    sum_{u in A intersect B_4(v)} a_u <= (2+3/epsilon)eta+2theta.    (7)

This uses the original A, not the smaller good set, so that one complementary budget Z suffices for all estimates.

## 4. Complementary budget with adjacent groups

Put e=(2+3/epsilon)eta+2theta. For a good v choose a hub child h of minimum z-mass in its rooted descendant subtree (including edge midpoints below h but not the incoming edge midpoint). These subtrees are disjoint, so its mass is <=1/k_v<=eta/epsilon. The entire group G_v lies within distance two of h. Outside the descendant subtree of h, B_3.5(h) is contained in B_2.5(v): the incoming midpoint also satisfies this containment. Equations (2), (5), and (6) imply

    U_v <= w(B_2(h)) <= z(B_3.5(h))
        <= 1-Z+(1+3/epsilon)eta+theta <= 1-Z+e.           (8)

An individual inequality is not enough because an edge midpoint may pay two groups. Here hit radius two supplies the critical extra constraint. If u,v are adjacent good parents with v the child, every hub child of either u or v is within distance two of v. The two groups are disjoint. Equations (2), (5), and (7) give

    U_u+U_v <= w(B_2(v)) <= z(B_3.5(v)) <= 1-Z+e.         (9)

Now expand sum_{v in G} U_v a_v over the actual dual points in P. An original vertex receives at most one good-parent charge, bounded by (8). An edge midpoint receives one or two such charges; when two, (9) bounds their sum. Thus

    sum_{v in G} U_v a_v <= Z(1-Z+e) <= 1/4+e.           (10)

There is no double counting of the budget on the right. Cauchy-Schwarz and (4) yield sum_{v in G} U_v<=sqrt(H(1/4+e))<=sqrt(H)(1/2+e). Adding discarded group masses and (3),

    S <= 3+sqrt(2H epsilon)+2/eta+4/(epsilon theta)
          +6/(epsilon^2 theta)+sqrt(H)(1/2+e).

Choose epsilon=H^(-1/6), eta=H^(-1/4), theta=H^(-1/12). Then e<=7H^(-1/12); each other error term is at most its constant times H^(5/12). Their constants sum to 3+sqrt(2)+2+4+6+7<24. Undo normalization. This proves (1).

## 5. Exact sharp construction and consequences

Take a root, k branches each with vertices at depths one and two, and k hubs at depth three attached to the depth-two vertex in each branch. Give all hubs weight one and private legs of length >=2. There are H=k^2 hubs. All hitting centers lie within a branch, at depths one through five. A depth<=3 center hits at most all k hubs in its own branch and excludes all other hitting centers in that branch; two centers of depth<=3 are incompatible globally. A depth>=4 center hits only one hub, and at most one such center can lie in any branch. Therefore W<=2k-1. Equality is attained by a depth-three hub in one branch (which hits all k sibling hubs) and one depth-five leg center in every other branch. Their distances across branches are eight or ten. Consequently S/(W sqrt(H))=k/(2k-1)->1/2. This is the prior radius-six sparse-core construction, now also sharp for the unrestricted radius-seven weighted packing problem.

For d>=7 and Q=d-2, the usual equal-depth balanced length-Q legs at every hub give the known construction upper deficit coefficient 3: n-QF_d(n)<=3n^(2/3)+O_d(n^(1/3)). The new statement is the sharp complementary weighted geometric lower bound without depth restrictions. The universal matching deficit lower coefficient does not follow from (1): the loss-free even-radius extension is false for odd radius in general (see [Agent 19's radius-five shortened-leg obstruction](p5-mixed-short-leg-agent19.md)). A separate domination-extension theorem or short-leg accounting is required.

## 6. Reproduction

[Deterministic Python checker](../sims/p7-weighted-dual-agent51.py) constructs exact integer primal/dual weighted ball packings on subdivided trees, projects the dual, verifies (2)-(10) and the quantitative bound, and independently compares original-distance brute-force optima on tiny instances. Run with Python 3, no dependencies. Passed 900 random weighted cases, 151 brute optima, 30 exact balanced sharp examples through H=900. Floating tolerances are used only for the supplementary threshold arithmetic; the proof is symbolic. No new original-problem count.

This advances beyond the concurrent radius-five theorem of Agent 19 ([sharper remainder](p5-weighted-dual-agent19.md)); Agent 51's independent radius-five derivation is retained for corroboration and its exact uniform-load domination formula. No priority claim is made for the overlapping radius-five leading coefficient.
