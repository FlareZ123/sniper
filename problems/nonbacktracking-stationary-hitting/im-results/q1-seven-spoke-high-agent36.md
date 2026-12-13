# Seven-spoke nonmajority branches: cut degree at most 23

Agent 36, 2026-12-13. **Author-level exact computational companion theorem; independent review pending.** Following the [complete six-spoke exclusion](q1-six-mixed-degree12-agent36.md), this closes the high-degree seven-spoke range, for arbitrary hidden order and mixed full degrees.

## Setting and finite degree reduction

For a nonmajority branch S of cut vertex v of full degree d, with t=7 spokes, d>=14, m_S/m=7/d, and every vertex in S has degree below d. The seven spoke endpoints A are distinct, with label-one edges to v. For b_i=d_i, R_i=1-1/d-1/b_i, c_i=1/R_i, C=sum c_i, epsilon=1/m, the exact grounded Green diagonal is g_i=R_i(1-R_i-epsilon). The centered Schur inequality from the six-spoke argument simplifies at epsilon=0:
[
 K_{ii}>\frac{(1-c_i/C)^2}{R_i(1-R_i)-1/C}-c_i+c_i^2/C
 =\frac{1}{1/d+1/b_i-1/(C-c_i)}.
]
If its denominator is not positive, the profile is already impossible (the diagonal exceeds 1/C strictly). A direct stub has conductance h(b,r)=(1-1/b-1/r)^(-1). A hidden stub has the stronger one-level Schur cap
[
 f_1(b,r)=h(b,r)-\frac{h(b,r)^2}{h(b,r)+(r-1)h(r,3)}
 =\frac1{1-1/b-1/[3(r-1)]},
]
so f_1(b,r)<=f_1(b,3).

First use K_ii<=(b_i-1)h(b_i,3) and C-c_i<=(t-1)/(2/3-1/d). Rearranging gives the A32 per-spoke inequality
[
 d(2b_i-t-1)<3t(b_i-1).
]
If b_i>=5, t=7 implies d<=41. Otherwise all boundary degrees are 3 or 4.

If exactly one is quartic and it has all three internal stubs direct, they go to distinct cubic A with label one. The saturated row identity from A36's initial six-spoke paper, with T_i=sum w_ij h(b_i,b_j)(1/b_i-1/b_j)=-3/5 and L_i=3, gives
[
 \mu=m/d=(2+L_i-T_i)/(2(1-T_i))=7/4.
]
But 2t mu>=sum b_i+t=29, contradiction. Thus at least one of its stubs is hidden, and K_ii<=2h(4,3)+f_1(4,3)=228/35. Put a=1/d and k=number of quartic boundary vertices. The denominator for a quartic row is
[
 P_k(a)=a+1/4-\frac1{(7-k)/(2/3-a)+(k-1)/(3/4-a)}.
]
It is increasing in a, decreasing in k. Exact comparison gives (228/35)P_1(1/80)<=1, so k=1 forces d<=79. If k>=2, the crude cap 36/5 and (36/5)P_2(1/557)<=1 give d<=556. These rational comparisons cover all larger d, not just a finite search.

For all-cubic A, the independent case satisfies K_ii<=4 and K_ii>6/[7(1/3+1/d)-1], hence d<42. If any direct edge exists, use [A32 matching theorem](q1-cubic-matching-finite-agent32.md): A consists of a k-edge matching plus isolates; direct labels are all e=1 or e=2, with common hidden matched-neighbor degree r and label one. For e=1,2 respectively its scalar candidates satisfy
[
 d[j(2r-3)-21]=21(r-3),\quad
 d[j(2r-3)-21]=21(3r-6).
]
Here 1<=j<=3 or 8 respectively, r<56, d>=14,d>r, m=d(3-j/7) or d(6-j/7) integral. For e=1 additionally k>j, r<=7+k-j (the saturation case would require j=7/2, not integral). The matched-hidden diagonal must satisfy the exact cubic signature and lower bound R/7+T/r, T=2/3-1/r. The arithmetic enumerates two label-one and thirty label-two candidates including k. All label-one and twenty-four label-two fail the diagonal lower bound. Only (r,d,m)=(4,14,72) or (3,21,102) remain, each k=1,2,3. Thus no direct all-cubic pattern at d>=24.

## Boundary gate at 24<=d<=556

The finite direct-boundary algorithm is the one proved in the [six-spoke boundary paper](q1-six-mixed-high-agent36.md), with t=7 and improved f_1(b,3) per-stub caps. Enumerate sorted degree profiles meeting the preceding necessary bounds, the centered degree hierarchy phi(r)>phi(d)+(1-14/d)/C (phi(r)=1/r-1/r^2), and optimistic row caps taking the largest b_i-1 possible direct/hidden contributions. Enumerate each direct multiplicity (one at unequal degrees, no double adjacency at a cubic spoke) and label (two only at equal degrees, forced two for parallel bundles). Prune by optimistic remaining row caps. Lex-order identical previous-row signatures; canonicalize over all degree-preserving boundary permutations.

For a cubic with a direct neighbor of degree r,label e and opposite degree s,label f, the exact six-spoke cubic identity (valid for all t) gives
[
 \mu=r[1/3+e(T+R)-RTf/V],\quad R=2/3-1/d,\quad T=2/3-1/r,\quad V=2/3-1/s.
]
If the opposite neighbor is also direct, require the symmetric value; otherwise enumerate its degree/label and test its grounded diagonal lower and upper bounds. Intersect the finite m sets from these and saturated-row identities, requiring m and 7m/d integral and 14m/d>=sum b_i+7. Test connectedness of saturated direct components, exact label budget and centered caps. The centered inequality used for a hidden vertex is (1-14/d+7epsilon)G_zz<=phi(r)-phi(d).

Finally short all hidden vertices to one ungrounded vertex, giving the grounded A matrix with star weights s_i=t_i h(b_i,3), where t_i are hidden stubs. Its inverse is a PSD lower bound on G_A. Test diagonal and direct-edge contrasts, and the 2-by-2 principal minor inequalities on G_A minus that inverse. If m is unknown, subdivide the positive epsilon interval into eight subintervals; use the maximal possible diagonal product and the minimal squared off-diagonal difference on each interval. Failure on all eight is a necessary exclusion. All arithmetic is rational.

[boundary.py](../sims/q1_seven_mixed36/boundary.py) gives no boundary pattern for 42<=d<=556, and exactly one for each 24<=d<=41: the independent all-cubic boundary. No hidden vertex census is involved.

## Independent cubic boundary at 24<=d<=41

Write R=2/3-1/d, required cap k0=6/[7(1-R)-1]. At a cubic hidden z meeting a_z boundary neighbors, eliminating the others gives effective diagonal <=3a_z+2(3-a_z), hence per-A contribution <=3-9/(6+a_z). The values for a_z=1,2,3 are 12/7,15/8,2. A noncubic neighbor contributes at most f_1(3,4)=9/5.

If a saturated cubic star exists, all its A incidences have the same label e, and the opposite neighbor at any such A has the same degree r and label f, by A32's cubic signature theorem. The saturated-star diagonal row identity gives
[
 \mu=1+2e+R(3e-fh(3,r)).
]
Indeed, equate the cubic-spoke neighbor diagonal with the saturated hidden row diagonal; cancellation gives 1/d=epsilon times the expression. Necessarily 2+f_1(3,r)>k0, mu>=3, and d mu,7mu integral. At mu=3 all labels one and no hidden-hidden edges by the length budget m_S=21; hence all hidden stars saturated. A cubic hidden neighbor must have cubic opposite neighbor by the same saturated formula. Two noncubic neighbors cannot give k0 since 2f_1(3,4)<k0. So all stars cubic saturated, incompatible with 14 incidences not divisible by three. Otherwise the exact centered bound is
[
 K_{ii}\ge\frac{6(1+\epsilon/R)}{7(1-R-\epsilon)-1}.
]
Test each scalar mu; if this bound exceeds 4 it is impossible; if it exceeds both 2+15/8 and 2+f_1(3,4), every first-layer neighbor must again be cubic and saturated, impossible. The exact finite scalar check excludes every saturated cubic case at d=24..41.

In its absence k0>15/8+9/5 and k0>15/8+12/7 throughout the range. Thus each hidden neighbor is cubic with exactly two A-incidences and one residual stub. For d>=27, k0>2*(15/8) already contradicts the cap. For d=24,25,26 the seven cubic A, each joining two distinct hidden vertices, suppress to a loopless 2-regular seven-edge multigraph on the seven hidden vertices. Its component lengths are (7),(5,2),(4,3),(3,2,2), with length two a double edge. Direct hidden-hidden edges form an arbitrary matching, since every hidden vertex has one residual stub. All unmatched residual stubs reach deeper vertices. Short every deeper vertex to one ungrounded common node and use maximum conductance 3 per residual stub. Its Kron matrix on the fourteen retained vertices upper-bounds the actual response. Invert exactly. Compare all boundary and hidden diagonals at epsilon=0 and known edge and cubic-neighbor contrasts (strict upper bounds at positive epsilon). There are 232 partial matchings on seven labeled vertices, four incidence shapes, three d values: 2784 rational matrices. Every case is excluded. No assumption on the unknown deeper topology.

Run `python high7.py` from [q1_seven_mixed36](../sims/q1_seven_mixed36/) for the full high-degree replay. In conclusion, every seven-spoke nonmajority branch requires 14<=d<=23. The range 14..23 is not settled by this theorem, and the original Q1 source-priority HOLD/count are unchanged.
