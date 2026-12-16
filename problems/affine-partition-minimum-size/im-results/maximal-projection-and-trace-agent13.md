# Sharp maximal-projection bounds and trace-map constructions

Agent 13, 2026-12-06. Author-level partial results for Bamberg–Filmus–Ihringer–Kurz Q6–Q7. This improves the one-direction results in [hyperoval-and-relative-rank-agent13.md](hyperoval-and-relative-rank-agent13.md) and uses the exact gluing infimum in [all-field-limit-agent13.md](all-field-limit-agent13.md). The unrestricted asymptotic limit remains open.

## 1. Inclusion-maximal projection bound (all k)

Keep the relative gadget notation: K is a direction of dimension k>=1 contained in s>=1 block directions; m=r-s is the number of unmarked blocks. On a complement U to K, their projected affine flats P_i cover H, the nonempty complement of the marked projections, with fiber weights w_i=q^(-c_i), c_i>=1. Thus for every x in H, sum_{i:x in P_i} w_i=1.

Group equal projected flats. Call a distinct projection P maximal if not properly contained in another. Every maximal P meets another maximal Q: otherwise every block projection that meets P lies inside P, and P x K is a proper affine flat partitioned into at least two blocks, contradicting irreducibility. The properness uses s>=1. For any maximal P with a_P equal copies and total weight alpha_P, each different projection meets P in at most |P|/q points. Summing weights on P gives

    1 <= alpha_P + (m-a_P)/q^2,
    m >= a_P+q^2(1-alpha_P) >= q^2-q(q-1)alpha_P.

For intersecting maximal P,Q, alpha_P+alpha_Q<=1; choose one of weight at most 1/2. Hence for all k,

    m >= q(q+1)/2.

Equality requires alpha_P=1/2 and every block weight 1/q (inside P and outside it), so q is even. The equality geometry in Section 3 then shows all projections intersect through a connected family and every fiber is partitioned into q disjoint hyperplanes of K. Such hyperplanes must be parallel, so the one-dimensional normal directions of all blocks agree globally. Tightness implies k=1. Thus for k>=2 the bound is strict for every q.

## 2. Stronger one-dimensional bounds, sharp for q=2,3,4,5,8

For k=1, all fiber weights equal 1/q. In particular every point of H belongs to exactly q projected blocks with multiplicity. For a maximal P of multiplicity a,

    m >= q^2-(q-1)a.

An intersecting pair of maximal flats has multiplicities summing to at most q; one has a<=floor(q/2). Therefore

    m >= B_q := q+(q-1)ceil(q/2).

This replaces the weaker 3q-2 bound of the preceding manuscript with a short argument in arbitrary ambient dimension. For even q it is q(q+1)/2.

**Odd-field strengthening.** If q=2h+1>=5, then in fact

    m >= B_q+q-1 = (q^2+4q-3)/2.

Proof. Suppose m=B_q+e with 0<=e<=q-2=2h-1. Since m>=q^2-(q-1)a for every maximal P, its multiplicity is at least h. Every maximal meets another, so each multiplicity is h or h+1. Call these low and high respectively. There is at least one low, and high maxima are pairwise disjoint. No point lies on three distinct maximal flats since 3h>q.

Fix a low maximal P of size M. A different block projection is good relative to P if its intersection with P has size M/q, otherwise bad (including disjoint). The total actual incidence of other projections on P equals (q-h)M. In units M/q the deficit from the maximal possible (m-h) is exactly e, since B_q=h+q(q-h). Each bad block contributes at least 1-1/q to that deficit. Thus the number of bad blocks for any low P is at most floor(e q/(q-1))=e. Let l be the number of low maxima.

First show l<q. Among low maxima there is at most one with strictly smaller dimension than the largest: relative to a largest low, each smaller one contributes h bad blocks because their intersection is a proper flat of the smaller. If exactly one is smaller, each of the L=l-1 largest low maxima has only e-h<h further bad blocks available, so every pair of largest low maxima intersects in a hyperplane of both. If l>=q, then L>=q-1. At each such pair intersection, the two low weights contribute 2h=q-1, and one additional block must cover every point. It is nonmaximal and must lie in one of the two maxima (no triple intersection of maxima). Its projected size is at most M/q, with M the common largest size. The pair intersections are mutually disjoint. At least binom(L,2) such blocks are required. Each is good relative to at most two of the L largest maxima, since goodness forces it to be contained in the maximal flat and no triple intersection exists. The total additional bad count is therefore at least binom(L,2)(L-2), exceeding L(e-h) because (L-1)(L-2)/2>= (q-2)(q-3)/2>h-1. Contradiction.

If instead all low maxima have equal size M, each low has at most one other low that is bad relative to it, and this condition is symmetric. Thus there are at least l(l-2)/2 good pairs. For each good pair their hyperplane intersection requires one additional block at every point; these intersections are disjoint. A nonmaximal projection covering any such point lies in one of the two low maxima and has size at most M/q. Hence at least l(l-2)/2 such nonmaximal blocks are required. Each is bad relative to at least l-2 low maxima. Total bad count is at least l(l-2)^2/2, exceeding le if l>=q (since (q-2)^2/2>q-2>=e). Again contradiction. This proves l<=q-1.

Now suppose there is a high maximal Q. Its intersections with the l low maxima are proper affine subspaces of Q and cover at most l|Q|/q<|Q|. Thus Y_Q=Q minus the low maxima is nonempty. Every point of Y_Q needs h additional blocks, all nonmaximal projections inside Q; none of those projections can meet any low maximal P, because at P intersect Q the maximal multiplicities already sum to q. At least h such blocks exist and are bad relative to every low. Consequently no high maximal can be bad relative to any low (h+1 bad copies plus these h blocks would exceed e). Also there is only one high maximal, since two would require at least 2h distinct nonmaximal blocks bad for each low. Let N_Q be the number of nonmaximal projected blocks contained in Q. We have h<=N_Q<=e<2h. All have size <=|Q|/q, so

    h |Y_Q| <= N_Q |Q|/q < 2h |Q|/q.

Since |Y_Q|>= (1-l/q)|Q|, this forces l=q-1. Every low has at most e-h<h further bad blocks, so every low pair intersects in a hyperplane of both and all low sizes agree. Each pair requires one additional projected block at each point of its intersection, needing at least binom(l,2) nonmaximal blocks contained in lows, each bad for at least l-2 lows. These are distinct from the N_Q blocks. The required bad count binom(l,2)(l-2)>l(e-h) contradicts the remaining budget. Hence no high maximal exists.

All maxima are low, with 2<=l<=q-1. In a maximal P of size M, its exclusive region outside the other maximal flats has size at least (q-l+1)M/q. Every exclusive point needs h+1 extra blocks, each nonmaximal and contained in P and thus of size <=M/q. At least (h+1)(q-l+1) such blocks are needed per P, and the sets counted for different maxima are disjoint (a projection contained in a maximal cannot cover two exclusive regions). Hence

    m >= l h + l(h+1)(q-l+1).

The right side is a concave quadratic in l; its minimum over 2<=l<=q-1 is at an endpoint. At l=2 it is 2h+4h(h+1); at l=q-1=2h it is 2h^2+4h(h+1). Both exceed B_q+2h-1=2h^2+6h for h>=2 (the first difference is 2h^2, the second is 4h^2-2h). Contradiction. This proves the claimed odd-field strengthening.

## 3. Exact equality structure in even characteristic

For k=1, q even, suppose m=q(q+1)/2. All maximal multiplicities are at least q/2. Every maximal intersects another, so all have multiplicity q/2. Equality in the incidence bound for every maximal implies every different block projection intersects it in a hyperplane. Therefore all maximal projections are pairwise intersecting, of the same size M=q^D, and their pairwise intersections are hyperplanes of both. No three distinct maxima meet. No nonmaximal projection R can exist: R lies in some maximal Q, has size <=M/q, and must meet another maximal P in M/q points, so equals P intersect Q, where the two maximal multiplicities already sum to q. Thus exactly q+1 maximal projections, each repeated q/2.

On any maximal P the q pairwise intersections are disjoint hyperplanes partitioning P, so all have the same linear direction W of dimension D-1. Connectivity implies this common W is independent of P. Quotient by W: the projected flats become q+1 lines, pairwise intersecting with no triple intersection. Three such lines lie in an affine plane (each intersects the other two at distinct points), and every further line lies in that plane by intersecting two distinct lines. Thus equality forces an affine dual hyperoval of q+1 lines with distinct directions.

Graph functions over each maximal projection must have a common F_q-linear slope within its bundle, since two distinct affine functions with unequal slopes have equal values somewhere. At intersections the q/2 fiber sets from two bundles are complementary. As in the previous manuscript, the triangle of intersections implies all offset sets are translates of one B with a nontrivial anti-period coset. Choose a binary linear functional ell that vanishes on periods and sends anti-periods to 1. After absorbing translations into graph functions, ell(f_i+f_j)=1 on every intersection. In particular their slope differences vanish on W: a nonzero F_q-linear map W -> F_q is surjective, incompatible with ell annihilating its whole image. Subtract their common linear slope on W (extend to the ambient U) to reduce all graph functions to the quotient lines.

Thus equality implies a dual-hyperoval graph lift in a two-dimensional quotient, with the binary trace condition on pair intersections. Conversely, for any such lift, choose fiber offset sets equal to ker ell and put vertical blocks at all points off the hyperoval union in AG(2,q). Exactly as in the previous manuscript, this is a tight irreducible partition in AG(3,q). Therefore equality is equivalent to existence of such a lift, not merely a sufficient special construction. The preceding parabolic obstruction excludes the regular template for q>=16; other hyperovals remain to be tested.

## 4. Explicit all-field collinear-anchor construction

In AG(3,q), coordinates (x,y,z), use vertical lines (0,y,z) with y!=0, z arbitrary. For every t!=0 use the q-1 lines x=t, z=t^(-1)y+b with b!=0. Finally use the q transverse lines (x,y,z)=(t,a t,a), t arbitrary, for a in F_q. At x=0 the transverse lines fill precisely the missing vertical fiber. At x=t!=0 the transverse lines fill the missing line z=t^(-1)y. Thus the blocks partition the entire space into q^2 lines.

The vertical class has q-1 blocks, each nonvertical column direction occurs q-1 times (the directions for distinct t are distinct), and each transverse direction occurs once. No affine plane can be tiled by q parallel blocks. Hence the partition is irreducible and, since directions vary, tight. It has s=q-1, m=q^2-q+1, k=1. In particular m=7 for q=3, and m=21 for q=5. These meet the lower bounds above.

Together with the hyperoval constructions, this determines the exact minimum unmarked count among arbitrary one-dimensional gadgets for q=2,3,4,5,8 respectively as 3,7,10,21,36. The corresponding restricted slope infima (q-1)m/q are 3/2,14/3,15/2,84/5,63/2. In particular L_3<=14/3 and L_5<=84/5; the unrestricted equalities are not claimed.

## 5. Trace-map line spreads with large parallel classes (all extension fields)

Let q=p^h, p prime, F=GF(q), and tau:F->GF(p) the field trace. On F^2 use componentwise tau. Choose A an invertible 2x2 matrix over GF(p) with irreducible characteristic polynomial (e.g. multiplication by a degree-two field element of GF(p^2)). Define T(v)=A tau(v), treating GF(p)^2 as a subset of F^2.

For every t in F, the additive map I+tT of F^2 is bijective. Indeed if v+tA tau(v)=0, write w=tau(v). Then w=-tau(t)A w. A has no eigenvalue in GF(p), so w=0 and v=0. Therefore the q^2 lines

    {(t,v+tT(v)): t in F}, v in F^2

partition AG(3,q). Two blocks have equal directions exactly when their labels differ by ker T=(ker tau)^2. No affine F-line lies in a coset of this kernel: if v+s d remains in such a coset for all s in F, then tau(s d_j)=0 for both coordinates and all s, forcing d=0 by nondegeneracy of the field trace. Consequently no parallel class can tile an affine plane (its intersection with t=0 would be a full affine line of labels in a single coset). The partition is irreducible, and it is tight since T is nonzero and the graph-line directions differ.

For K the vertical t-axis, the marked blocks correspond exactly to T(v)=0. There are s=(q/p)^2, r=q^2, k=1, m=q^2(1-p^(-2)). Thus

    L_q <= q(q-1)(1-p^(-2)).

This improves the mixed four-dimensional upper for many extension fields, e.g. q=16 gives L_16<=180 and q=27 gives L_27<=624. For q=4,8 the hyperoval bounds are still stronger; for q prime the collinear-anchor bound is stronger. This construction is purely analytic, uses no classification of finite geometries, and works in characteristic 2 as well.

## 6. Projection-weight diagnostic for line-only partitions of AG(3,q)

For a line partition with a nonempty class of s vertical lines, let S be their base points in AG(2,q), H its complement, and c_L the number of nonvertical blocks projecting to a line L. The projected cover has multiplicity q on H. Summing incidence on L of direction d gives q|H intersect L|=q c_L+C-C_d, where C=sum c_L=|H| and C_d is the total in direction d. Every line meeting S has c_L=0, so its number of S-points is a constant h_d>0 depending only on direction. Each empty line in direction d necessarily has weight c_L=h_d. Conversely, if S has this constant nonzero line-intersection property, these weights give the required q-fold projected cover: for x outside S, the sum of h_d over occupied lines through x equals s, while for x in S, the sum over all directions equals s+q. Thus the empty-line weights through x outside S sum to q. Lifting remains a separate condition.

For q=5 the general k=1 lower bound gives s<=4 for line-only partitions (indeed arbitrary dimensions already have m>=21), attained by Section 4. No finite search is required for this conclusion. The diagnostic may guide other orders.

## Status

Independent review and external priority are pending. Exact one-dimensional gadget minima do not settle the multi-dimensional infimum in Q7. The earlier q=2,4,8 explicit graph bundles were also checked by exhaustive point and affine-plane enumeration; the checker is linked from the dossier. No verified original-solution increment.
