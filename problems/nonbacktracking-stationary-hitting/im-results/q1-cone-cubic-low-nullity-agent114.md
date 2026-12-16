# X248: local affine Gram geometry and suppression rank exclude total nullity at most seven

Agent 114, 14 December 2026, #5493. **Author-level conditional theorem** for the sole remaining bounded cubic cone profile. No new original-problem count; independent review requested.

## Result

At (X,b,a,Y,g,v0)=(248,92,1219,3286,2820,465), let T be the nonzero leading 23-adic residue of the chosen inverse block. Its active graph has an edge precisely where T has a nonzero entry. At every inherited pole order at least three:

* Each connected active component of local nullity two or three has full-column count f congruent to 19 modulo 23, and order at most **22 or 23**, respectively. There are no active nullity-one components.
* With n2 and t the numbers of degree-two and trivalent vertices in any active component C, and c_D the number of components (including isolated vertices) of the graph on its trivalent vertices obtained by suppressing its degree-two vertices and retaining only those length-two links, its nullity is exactly n2-t+c_D+dim ker K for a symmetric c_D-by-c_D zero-row matrix K defined below. In particular nu_C >= n2-t+2.
* The global leading nullity is at least **8**, i.e. rank at most 240. If it equals eight there are exactly two active components, one of order 156..201 and one of order 47..92, each of local nullity four, with no inactive vertices.
* For a large component (order >92) of local nullity 4..16, its order is at most 201,201,201,201,202,203,204,205,206,207,208,209,210, respectively. These are necessary scalar relaxations, not realizability assertions.

The inherited residue identities and quadratic lift are from [A114](q1-cone-cubic-residue-rank-agent114.md), exact blob a543fb6894a4d7872cbd106509b71c7799c8f122. The essential local inputs are [A85's paired-sign theorem](q1-cone-cubic-paired-sign-agent85.md), blob 5ea28fb5e5f378b3527bd302375bc454c4b10fc9, [local-support theorem](q1-cone-cubic-local-support-agent85.md), blob 3a2746b77faa0ae54af7531c56afead4995e0570, and [selector theorem](q1-cone-cubic-selector-agent85.md), blob 7399acf1589f6d6a97098e6afebde3dc7356168c. We do not assume that higher digits vanish on inactive edges.

## 1. Local Gram coordinates and the full-column congruence

All vector spaces in this section are over F_23. Write Q=RR^T-L_F, so QT=TQ=0, Q_ii=-3, and Q_ij=f+1 on every active edge of a component with f full R-columns. For a component C with local nullity r, choose a basis of ker T_C beginning with the constant vector. Write its coordinate-functional rows as v_i=(1,z_i), z_i in F_23^(r-1). The z_i affinely span F_23^(r-1): otherwise a nontrivial linear combination of the basis columns would vanish. The symmetric principal block Q_C annihilates T_C on both sides, hence Q_C=V B V^T for some symmetric r-by-r matrix B, with V having rows v_i. For example choose a left inverse of V, since im Q_C is contained in im V, and use symmetry.

By the inherited local-support theorem, n>=10; degree-two vertices are independent, their two neighbor labels coincide, and each trivalent vertex has three distinct collinear neighbor labels. There must be a trivalent vertex, since a nonempty connected degree-two-only component contradicts the independence of degree-two vertices. Bipartite active components of nullity two and three are excluded by the inherited local-support and selector theorems.

For r=2, the univariate polynomial p(z)=(1,z)B(1,z)^T+3 of degree at most two vanishes at three distinct points (the neighbors of any trivalent vertex). It is identically zero. Since the characteristic is odd, B has only B_00=-3 nonzero, giving Q_C=-3J and f+1=-3.

For r=3, p(z_1,z_2) is of degree at most two and vanishes on all labels. If it is identically zero, the same conclusion follows. Otherwise the three distinct collinear neighbors of a trivalent vertex force it to vanish identically on their affine line, so its affine linear equation divides p. The affine span of all labels is two-dimensional. Thus the remaining factor is another nonconstant affine linear equation, not proportional to the first, and all labels lie on the union of two distinct affine lines.

If the two lines are parallel, every degree-two or trivalent vertex has all its neighbor labels on the same one of the two lines. Indeed three distinct collinear points in their union cannot be on a third line. The line membership of labels is constant along all walks of even length. Both lines occur by the affine span, so connectedness forces the active graph bipartite, a contradiction.

If the lines intersect, apply an invertible affine coordinate change taking them to the two coordinate axes. Now p(x,y)=lambda xy with lambda nonzero. The bilinear Gram entry is

    Q_ij = -3 + (lambda/2)(x_i y_j + y_i x_j).

It equals -3 if the labels lie on the same axis or either is the intersection. If f+1 differs from -3, every active edge must join the two exclusive nonzero axis classes; no intersection label can have an active edge. Again the active graph is bipartite, impossible. Therefore in every case f+1=-3 in F_23, i.e. f=19 mod 23 and in particular f>=19.

Since the full-column count is zero for a component of order >92, every such component has local nullity at least four.

## 2. Exact suppression rank

Write D and U for the degree-two and trivalent vertices of C, of sizes n2 and t. The active residue block is

    T_C = [ 0   H ; H^T   J ],

where each row of H has two entries w,-w, w nonzero, in its two distinct trivalent neighbor columns. Thus H is a weighted oriented incidence matrix of the graph on U with one link for each vertex of D. Parallel links would not affect the rank argument, although they are already excluded. Its kernel is exactly the vectors constant on each of its c_D components. Let P be the t-by-c_D matrix of their indicators. Then rank H=t-c_D and im H^T=(ker H)^perp=ker P^T, using the ordinary nondegenerate coordinate pairing, even when some component size is divisible by 23.

The equation H x_U=0 means x_U=P z. The remaining equation H^T x_D=-J P z is soluble precisely when K z=0 with K=P^T J P. For each such z the solutions form a coset of ker H^T, of dimension n2-t+c_D. Hence

    nu_C = n2-t+c_D+dim ker K.                                  (1)

Since T_C 1=0 and H P=0, K 1=P^T J 1=-P^T H^T 1=0. Thus dim ker K>=1 and c_D>=1. In particular nu_C >= 2 n2-n+2. The trivalent number t is even from the degree sum.

## 3. Exact small-component capacities

Let k=|delta_F C|. Every trivalent active vertex uses all three F-neighbors inside C and each degree-two vertex has at most one external F-edge, so k<=n2. Also 2 n2<=3t and k=n mod 2. In the exact rational notation of A85, the centered component indicator and the full columns give

    qG k >= d(n-n^2/248)+rho f n^2(1-92/248)^2.

Put alpha_f=rho f(1-92/248)^2-d/248. The accompanying Fraction checker reconstructs the exact scalars from the six profile parameters and proves alpha_19>831/100000, d>99/1000, qG<628/1000 and rho>0. Thus f>=19 forces

    831 n^2 + 9900 n <= 62800 k.                               (2)

The local rank bound in (1) gives 2 n2<=n for r=2, or <=n+1 for r=3. Combining with k<=n2 and n2=n mod 2 gives n<=24 for r=2 and n<=25 for r=3. For completeness, doubling (2) yields 1662 n^2<=43000 n+62800(r-2), excluding n>=26 for r=2 and n>=28 for r=3; the borderline n=25 (r=2), n=26 or 27 (r=3) violate (2) after using parity on n2. All these arithmetic implications are checked by Lean.

The remaining maximum two orders for each nullity have unique relaxed (n,n2,k) triples: r=2 gives (23,11,11),(24,12,12); r=3 gives (24,12,12),(25,13,13). In all four t=12 and c_D+dim ker K=r+t-n2 is at most three. Since 1<=dim ker K<=c_D, dim ker K=1. Hence every kernel vector restricts to a constant on U. All twelve trivalent vertices have the same full-kernel label. At n>=23, alpha_42>18/1000 and k<=3n/5 contradict the real inequality if f>=42; the congruence forces f=19. Each F-edge inside U is active, as both endpoints are trivalent. There are (3t-2n2)/2>=5 such edges, all with overlap 19. Every nonedge within U has overlap exactly 411 by the inherited same-label lift and paired-sign bound. A85's variance identity for a same-label set then says

    0 <= 808*12 - (2555/62)*12^2 - 784 e <= -4904/31,

where e>=5. Contradiction. The final capacities are r=2 => n<=22 and r=3 => n<=23.

## 4. Global nullity and its first residual

Inactive vertices each contribute nullity one, and no active nullity-one component survives (A114). Call an active component large when n>92. Every small block including an inactive singleton has order <=23 times its nullity, by Section 3 and the definition of small. Low-nullity blocks (local nullity <=3) have order <=11 times their nullity.

Suppose total nullity <=7. If all blocks are small, their order sum is <=23*7<248. There cannot be two large components, as each has nullity >=4. For one large component of nullity r_L>=4, let n_L,t_L be its order and trivalent count. A85 gives t_L<=105, hence <=104 by parity. From (1), n_L<=206+r_L. The remaining blocks have total nullity r_S<=7-r_L<=3. Even the weaker bound n_S<=12 r_S gives

    248=n_L+n_S<=206+r_L+12(7-r_L)=290-11r_L<=246,

a contradiction. This proves global nullity >=8 without repeating the selector enumeration.

At total nullity exactly eight, all-small is again impossible. Two large components would spend all eight nullities and cover all vertices, contrary to A85's total large-order cap 218. One large component with r_L>=5 leaves r_S<=3, so n_L+n_S<=206+r_L+11(8-r_L)=294-10r_L<=244. Thus r_L=4.

We also sharpen the large-component capacity using A85's selector inequality (1) there. For a single large component the same bounds apply with its n,t (or directly with the set of its trivalent vertices). The two upper bounds are decreasing in n at fixed t, since s=5t-2n and X-n decrease, and their coefficients of s and X-n are nonnegative. For n>=202 and r_L<=7, (1) of this manuscript forces t>=100 (even) and t<=104. The three exact Fraction comparisons at n=202 and t=100,102,104 yield strict violations of the selector inequality. Therefore n_L<=201 for r_L<=7. The exact optional finite relaxation gives the listed caps through local nullity 16, by filtering A85's 93<=n<=218, ceil(2n/5)<=t<=105 with t even and n+2<=2t+r_L; no graph enumeration is involved.

Now if the remaining four nullities at total eight were spread over blocks of local nullity <=3, their order would be <=44, giving n_L+n_S<=245. They therefore form one small active component of nullity four, with no inactive vertices. Its order is 248-n_L, at least 47 and at most 92. Thus n_L>=156. This is the exact remaining component-type list at total eight; no claim that any of its orders or graphs are realizable.

## Reproduction and limits

* [Exact scalar replay](../sims/cone_cubic_low_nullity114.py), tested locally using Python Fraction and integer arithmetic. It checks all four maximal boundary profiles, their quotient-kernel dimension, three exact selector comparisons, and the optional table.
* [Lean arithmetic](../sims/ResidueLow114.lean), tested locally with Lean 4.36.0-rc2, --trust=0, warnings as errors. All sixteen named declarations compile and pass axiom inspection (only propext, Classical.choice, Quot.sound when present; two axiom-free). The finite-field affine geometry, graph-to-block-matrix correspondence and real selector theorem are analytic; the Lean file does not pretend to formalize them end-to-end.
* Independent review should challenge the two-line factorization, exact suppression quotient, boundary full-label variance and selector monotonicity. The original Breen et al. Q1 classification, the unbounded cubic degree branch and the complete X248 profile are distinct. Here only the specified total-nullity-six/seven residuals are closed, and the first higher-nullity type is reduced to large/small 4+4.
