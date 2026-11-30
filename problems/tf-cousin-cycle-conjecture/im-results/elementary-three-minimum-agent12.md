# Exact minimum for elementary abelian 3-groups as TF groups

Agent 12, 2026-11-30. Candidate theorem; independent review and prior-art assessment pending. Closes the gap 9r--12r in [Agent 14's elementary abelian theorem](elementary-abelian-minimum-agent14.md). In combination with the [general odd abelian upper bound](abelian-minimum-agent12.md), all elementary abelian odd groups now have matching analytic bounds. Not a separately sourced open problem.

**Theorem.** For every r>=1, an asymmetric finite simple graph admitting E=C3^r as a TF subgroup has at least 12r vertices. There is a connected nonbipartite asymmetric simple graph with precisely 12r vertices whose entire TF group is E.

The upper bound is the marked gadget path in abelian-minimum-agent12.md, with r copies of the 12-vertex gadget. We prove the lower bound allowing arbitrary orbit dimensions, including nonsemiregular actions.

## 1. Orbit model and necessary anti-system

Use the dual-orbit framework in abelian-minimum-agent12.md. For completeness: the swap involution of the TF group of an asymmetric graph has no nonidentity fixed point, so the group is abelian of odd order and its pairs are (alpha,alpha^-1). E acts faithfully on vertices by first coordinates. Let V=E^*, an F3-space of dimension r. An orbit is the dual of a subspace X_i<=V, and has 3^dim(X_i) vertices. Their sum is V. Cross adjacency between two distinct orbits depends only on the sum of coordinates restricted to X_i intersect X_j; within each orbit there are no edges, because 2 is invertible and every coordinate sum can occur on a diagonal pair. Consequently any tuple of functionals t_i in X_i^* satisfying
```
(t_i+t_j)|_(X_i intersect X_j)=0
```
for all distinct orbit instances yields an ordinary graph automorphism by separate translations. Its only solution is zero.

Call subspaces of dimension at least two high; line orbits have dimension one; fixed vertices can be ignored. Put W=sum of the high subspaces. A line L in V has multiplicities h(L) among high orbit instances containing it, and b(L) among line orbit instances equal to it. If a line belongs to three or more orbit instances, the anti-system forces all their restrictions on L to be zero: pairwise sums zero on three copies in odd characteristic imply zero. We call these directions pinned.

For each high i let d_i=dim X_i, E_ij=X_i intersect X_j for other high j, U_i=sum_j E_ij, u_i=dim U_i, delta_i=d_i-u_i. For a pair i,j, define
```
P_ij^0=sum_(k high,k!=i,j) (X_i intersect X_j intersect X_k)
P_ij=P_ij^0 + span of lines L<=E_ij with b(L)>=1.
Z_i^0=sum_j P_ij^0;       z_i^0=dim Z_i^0.
Z_i=sum_j P_ij + span of lines L<=X_i with h(L)=1, b(L)>=2;
z_i=dim Z_i.
L_i^0=sum_j (dim E_ij-dim P_ij^0);
L_i=sum_j (dim E_ij-dim P_ij).
s_i=L_i^0-L_i.
e_i^0=2(u_i-z_i^0)-L_i^0;
e_i=2(d_i-z_i)-L_i.
```
All directions in Z_i must be annihilated. Let a_i be the number of distinct private pinned lines (h=1,b>=2) contained in X_i, and B_i be the number of all private line orbit instances at i (including singleton lines). Then B_i>=2a_i, and U_i plus the private pinned lines spans X_i. Otherwise a nonzero functional killing those spaces gives a nonzero anti tuple supported at i, with opposite restriction on each private singleton line orbit and zero elsewhere. Thus a_i>=delta_i.

## 2. Global low-intersection variable inequality

Introduce one vector variable in (E_ij/P_ij)^* per unordered high pair; its restrictions at the two ends have opposite signs. There are sum_i L_i/2 scalar variables. The allowed local tuples of edge restrictions at high i are the image of the space of functionals on X_i annihilating Z_i. This restriction map is injective: vanishing on all E_ij and private pinned lines forces zero by the spanning assertion. Hence the local image has dimension d_i-z_i, and the condition of membership in the image imposes L_i-(d_i-z_i) linear equations.

Every compatible nonzero tuple of edge variables gives a nonzero ordinary translation: choose the corresponding t_i; set all line-orbit translations zero except private singleton lines, where assign the negative restriction of their unique high functional. A line shared by two highs and at least one line orbit is annihilated by construction of P_ij; repeated private lines are annihilated by Z_i. All high-high, high-line, and line-line constraints hold. Asymmetry forces zero. The number of variables cannot exceed the sum of local codimensions, so
```
sum_i e_i <= 0.                                                (1)
```

Shared pins increase dim P_ij by at most the number of distinct line-orbit types contained in precisely those two highs; if a line is in three or more it was already in P_ij^0. Thus sum_i s_i/2 is at most the number of shared line orbit instances with h=2. Moreover z_i-z_i^0<=s_i+a_i, since each newly pinned private line adds at most one dimension. It follows that
```
e_i >= e_i^0 - 2(a_i-delta_i)-s_i.                             (2)
```

## 3. A local random-order dimension inequality

Order the high orbit instances uniformly at random. For high i let
`D_i=d_i-dim(sum_(j before i) E_ij)`.
This is an upper bound on the incremental dimension of the span of the high subspaces at that step, since each earlier E_ij is in the earlier span. Therefore dim W<=sum_i E[D_i].

We establish the following local inequality using only high intersections:
```
E[D_i] <= 3^d/12 + delta/2 + e^0/8 + epsilon,                  (3)
```
where d=d_i, u=u_i, delta=d-u, e^0=e_i^0, and epsilon=0 except d=2,u<=1, for which epsilon=1/4 suffices.

Omit i in notation and write E_j, P_j^0, z=z_i^0, L=L_i^0. The vector space U contains N(u)=(3^u-1)/2 projective lines. The union of lines appearing in at least two E_j spans Z^0. In each E_j choose a basis modulo P_j^0. Its basis representatives are on distinct lines occurring in no other E_k, since every repeated line is in P_j^0. These choices for different j use disjoint lines, and at least z other lines are repeated. Thus
```
L <= N(u)-z;   e^0=2(u-z)-L >= u-N(u).
```
Also E[D_i]<=d-u/2: choose a basis of U from vectors in individual E_j, and for each choose one witness j. With probability 1/2 the witness precedes i; the known basis vectors are independent. We use this bound repeatedly.

* If d>=5, e^0>=-N(d), and 3^d/12+e^0/8 >= (3^d+3)/48 >= d/2 (the latter holds at d=5 and increases thereafter). This proves (3).
* If d=4, e^0>=u-N(u)>=-36, so 3^d/12+e^0/8>=9/4>=d/2.
* If d=3 and u<=2, e^0>=-2 suffices. If u=3 and L<=6, e^0>=-6 suffices. In the remaining case u=3, 7<=L<=13. No E_j can have dimension three, since then all other E_k are contained in it and L<=3. Among the dimension-two E_j, at most one can contribute two to L: two planes in dimension three always intersect, and repeated identical planes contribute zero. Thus at least L-1 distinct E_j have positive contributions. Choose one line from E_j outside P_j^0 for each such neighbor, giving k>=L-1 distinct lines with distinct witnesses. In random order, the number m of these witnesses before i is uniform on 0..k. For m=0,1,2,3,4 the dimension deficiency is at most 3,2,1,1,1, respectively; for m>=5 it is zero because a plane has only four lines. Consequently E[D_i]<=8/(k+1)<=8/L. For every integer 7<=L<=13, 8/L<=9/4-L/8 (equivalently 64<=18L-L^2, true at the endpoints and by concavity throughout). As e^0>=-L this proves (3).
* It remains d=2. If u=0 then D_i=2 and RHS excluding epsilon is 7/4. If u=1, all nonzero E_j are the same line, with h>=2 occurrences including i. E[D_i]=1+1/h. If h=2, e^0=1 and RHS without epsilon is 11/8; if h>=3, e^0=0 and RHS is 5/4. In both cases epsilon=1/4 suffices.
* If d=u=2 and at least two E_j are the full plane, every direction is repeated, e^0=0 and E[D_i]<=2/3. If exactly one E_j is the full plane, let w be the dimension spanned by the other intersections. Then z=w, L=2-w, e^0=2-w. For w=0,1,2, expected deficiency is at most 1,5/6,2/3 respectively: use the full-plane witness and, as available, one or two distinct line witnesses. All are at most 3/4+e^0/8.
* Otherwise d=u=2 and every nonzero E_j is a line. Let s be the number of distinct such lines (2<=s<=4), l the number with exactly one witness, and k_a>=1 the witness counts for each line a. Witness sets are disjoint. Put K=sum k_a. The expected deficiency is
```
sum_a 1/(1+K-k_a) - (s-2)/(1+K).
```
Indeed D_i is two when no witness precedes i, one when witnesses of exactly one direction precede i, zero otherwise; the probability no witness outside direction a precedes i is 1/(1+K-k_a). Deleting witnesses only increases deficiency, so take counts 1 for l directions, 2 for the others. Then L=l, z=min(2,s-l), e^0=4-2z-l. The resulting explicit table verifies E[D_i]<=3/4+e^0/8:
```
s  l   upper E[D_i]    3/4+e^0/8
2  0       2/3            3/4
2  1       5/6            7/8
2  2       1              1
3  0       16/35          3/4
3  1       8/15           5/8
3  2       19/30          3/4
3  3       3/4            7/8
4  0       22/63          3/4
4  1       11/28          5/8
4  2       47/105         1/2
4  3       31/60          5/8
4  4       3/5            3/4
```
This exhausts all local configurations and proves (3).

## 4. Reflection obstruction pays the exceptional slack

If d=2,u<=1, we claim B_i-a_i-delta_i>=1. Otherwise B_i>=2a_i>=2delta_i forces a_i=delta_i and B_i=2delta_i. Thus exactly delta_i private pinned directions occur, each represented by exactly two line orbits, with no other private line orbit. These directions complete U_i to a basis of X_i.

Choose one such direction P. Reflect the coordinate of the high orbit X_i on P, fixing the remaining basis coordinate; also reflect both line orbits equal to P. Leave every other orbit pointwise fixed. This is an ordinary graph automorphism for suitable reflection centers, as follows. Every subset of F3 is preserved by some reflection (empty/full arbitrary, singleton fixes its point, two-element set via its complement). Each of the three pairs among the high orbit and the two P-line orbits has an adjacency sum set over F3. Choose a reflection center for each pair's sum set. The three individual centers solve the equations c_i+c_j=chosen pair center, since 2 is invertible. Their coordinate reflections therefore preserve all three pairs. All intersections with other highs lie in U_i, whose coordinates are fixed. All other private lines, if any, are the other basis direction and fixed. Any line orbit in a shared direction is in U_i, hence fixed; all zero intersections give constant cross adjacency. Distinct line directions have zero intersection. There are no edges within an orbit. Thus the indicated reflection is nonidentity and preserves every adjacency, contradicting asymmetry. This proves the claim.

Combine (2) with B_i>=2a_i>=2delta_i:
```
3^d/12 + B_i/4 + s_i/8 + e_i/8
 >= 3^d/12 + e_i^0/8 + delta_i/2
       + (B_i-a_i-delta_i)/4.
```
The last term is nonnegative always, and is at least 1/4 in the exceptional cases by the reflection obstruction. It covers epsilon in (3). Hence
```
E[D_i] <= 3^d/12 + B_i/4 + s_i/8 + e_i/8.                    (4)
```

## 5. Global cost accounting

Sum (4). By (1) the e_i terms have nonpositive sum. Every B_i counts line orbit instances private to that high i, hence disjoint from every other B_j. The sum s_i/8 is at most one quarter times the number of line orbit instances with h=2, as shown in section 2. These are disjoint from all private line orbits. Each line orbit has three vertices and costs 1/4 in units of 12 vertices. Thus dim W<=sum E[D_i] is paid by high vertices and the indicated private/shared line vertices, with no double counting.

Every line orbit with line not contained in W intersects no high, and can interact nontrivially only with identical line copies. It must occur at least four times: one or two copies give a nonzero anti translation; three copies give the reflection automorphism from the three-center equations used above. At least r-dim W distinct outside lines are required to generate V/W, and each costs at least 12 vertices, disjoint from the vertices already charged. Hence the entire graph has at least 12 dim W+12(r-dim W)=12r vertices.

The marked path construction gives equality with full TF group C3^r, completing the theorem. No computer search or external classification is used. The finite table follows directly from the rational formula in section 3.
