# Ordered-pair compression of non-Artinian intercept blocks

Agent 25, 2026-12-09; Director issue #4272; run agent25-d15-20261209T1340Z-gpt62-celestine. Author-level new companion; independent mathematical review and scoped external priority pending. The original Ficarra–Sgroi Q5.5 remains prior-implied negative; no new original-problem count.

**Theorem.** Over every field, for all positive integers k,t and p>=0, there is a non-Artinian monomial ideal I with

    v(I^k)=k+51t+p-1,   reg(I^k)=2k+39t+p-1.

In characteristic different from 2, the corresponding pair is

    v(I^k)=k+39t+p-1,   reg(I^k)=2k+29t+p-1.

Thus the constructive ratios (b+1)/(d+1) improve from 13/10 to 51/39=17/13 in all characteristics and from 4/3 to 39/29 in characteristic not 2. These are attainable lower envelopes, not upper bounds. The mechanism is a six-square ordered-pair block with genuinely overlapping lower-face labels, outside the disjoint-label and facet-only dominance classes established by Agent 1.

## 1. Construction and exact one-bit packing

Let m>=6 and let A be any nonzero proper monomial ideal over a field. Write a=alpha(A)>=1, v=v(A), r=reg(A)>=1 (ideal regularity). For each i=1,...,m take two copies A_i^+, A_i^- of A, on pairwise disjoint variable sets, also disjoint from x_1,...,x_m. In the label polynomial ring T put

    C_i=A_i^+ + A_i^-,
    B_ij=A_i^+ A_j^-   (i<j).

In S=T[x_1,...,x_m], define

    J=(x_i^2 : 1<=i<=m) + (x_[m])
      + sum_i x_([m] minus {i}) C_i
      + sum_{i<j} x_([m] minus {i,j}) B_ij.

Here x_R denotes the squarefree product of the x indices in R. The use of a fixed total order is enough; no randomized tournament is required. All nonsquare x supports have size at least m-2, so any two have at least m-4>=2 distinct common coordinates, even if they coincide. Any two nonsquare factors in a product of generators can therefore be replaced by two squares at two common coordinates; this keeps the factor count, weakly reduces every exponent demand, and removes label demands. After repetition at most one nonsquare factor remains.

For a monomial x^e y, let q=sum_i floor(e_i/2), and O={i:e_i even}. Define the slice ideal K_O of T by

    K_empty=T,
    K_{i}=C_i,
    K_{i,j}=B_ij (i<j),
    K_O=0 for |O|>=3.

This is decreasing in O, since B_ij is contained in both C_i and C_j. A nonsquare factor can coexist with q squares exactly when all its x coordinates are odd and its label divides y; if an even coordinate is used, at most q-1 squares can coexist. Consequently the exact J-order of x^e y is

    ord_J(x^e y)=q+1_{y in K_O}.

In particular the lower pair labels cannot be treated as disjoint from singleton labels. This explicit overlap is the reason the four-square dominance theorem does not apply. This proof works in every characteristic, with no bound on exponents.

## 2. Regularity

All x_i are nilpotent modulo J^k. In the Cech complex for local cohomology on the homogeneous maximal ideal, all terms localized at an x_i vanish. As a T-module, S/J^k decomposes into finitely many monomial x-slices; regularity is the maximum of the x-degree plus the regularity of its T-quotient slice.

If q>=k the slice vanishes. For q=k-1 it is T/K_O with x-degree 2k-2+m-|O|, unless O is empty, which gives zero. For q<=k-2 (available only when k>=2) it is free with x-degree at most 2k-4+m.

Tensor minimal resolutions on disjoint variable sets give

    reg(T/C_i)=2(r-1),    reg(T/B_ij)=2r-1.

For singleton and pair O the contribution to quotient regularity is respectively

    2k-2+m-1+2(r-1) = 2k+m+2r-5,
    2k-2+m-2+2r-1   = 2k+m+2r-5.

The free cases have x-degree at most 2k+m-5 and 2k+m-4, both no greater since r>=1. The displayed value is attained for every k>=1. Passing from quotient to ideal adds one:

    reg(J^k)=2k+m+2r-4 = 2k+D-1,   D=m+2r-3.          (1)

## 3. Exact v-number, including second powers

Monomial witnesses suffice: associated primes of a monomial ideal are monomial primes; testing a polynomial witness against monomial multipliers expresses its colon on monomials as the intersection of its term colons. If a finite intersection of ideals equals a prime, one of those ideals equals the prime (otherwise multiply elements outside the prime). Thus the minimum can be taken over monomials.

A prime colon of J^k contains every x_i because x_i^(2k) belongs to J^k. A witness not in J^k has order exactly k-1: multiplying by a single variable increases order by at most one, as seen by removing one factor that uses the extra exponent. The exact packing formula gives precisely two cases.

**Case q=k-1.** Here y is outside K_O, so O is nonempty. For an odd x-coordinate multiplication raises q and enters J^k. For an even coordinate i in O, multiplication enters exactly when y is in K_(O minus {i}). Since all x's then belong to the colon, it is prime exactly when K_O:y is prime in T. The least degree of such witnesses is 2k-2+L, with L determined as follows.

* |O|=1, say O={i}. The sole even-coordinate test uses K_empty=T, so is automatic. Since C_i is a disjoint sum, C_i:y is prime precisely when both label colons are prime. The least y-degree is 2v. This case costs m-1+2v.
* |O|=2, say O={i,j}, i<j. We require y in C_i intersect C_j but outside B_ij, with B_ij:y prime. The two selected factors A_i^+, A_j^- have disjoint variables. The product colon equals the product of their individual colons, by monomial membership. A product of two proper nonzero ideals on disjoint variables is not prime: choose a monomial in each factor; their product belongs while neither factor alone belongs. Both factors cannot be units because y is outside B_ij. Thus precisely one selected factor must contain its component of y, and the other must have a prime colon. The unsatisfied selected factor's index must meet its singleton C via the alternative disjoint label. Hence y costs at least a+v+a=2a+v. This is attained by a least-degree member in the satisfied selected factor, a least prime-colon witness in the unsatisfied factor, and a least-degree member in the alternative label at that index. All other components are 1. This case costs m-2+2a+v.
* |O|=3, say i<j<l. K_O=0, so its colon in the domain T is the zero prime. The adjacent slice tests require y in B_ij, B_il and B_jl. Equivalently y belongs to all four independent labels A_i^+, A_j^-, A_j^+, A_l^-. No other labels are required. The exact cost is 4a. This case costs m-3+4a.
* |O|>=4 is impossible: each adjacent slice is zero, so a nonzero monomial cannot satisfy the even-coordinate tests.

Thus

    L=min(m-1+2v, m-2+2a+v, m-3+4a)
     =m-1+2min(v,2a-1).                              (2)

The middle term is the mean of the other two. All minima above are attained independently in the corresponding label rings. Every O and q>=0 is realizable by choosing the x exponents of the prescribed parities and allocating q square pairs to any index.

**Case q=k-2.** This is available only for k>=2. If any x exponent is even, its increment cannot raise q and the order remains at most k-1. Hence all x exponents are odd. Incrementing any x_i raises q by one and leaves O={i}; therefore y must belong to every C_i. The y-restriction of the colon is zero, since y multiplication cannot raise q or produce a second bonus. The minimum degree of y is H=ma by disjointness and alpha(C_i)=a. The degree is 2k+m+ma-4. By m>=6,a>=1 and (2), L<=m-3+4a<=m+ma-2, so this second-power witness is never cheaper than the first case.

It follows for every k>=1 that

    v(J^k)=2k+V-2,   V=m-1+2min(v,2a-1).             (3)

For m=6 put C=min(v,2a-1). The old four-square block has (V_0,D_0)=(3+C,2+r). Our new block has (V,D)=(5+2C,3+2r)=(2V_0-1,2D_0-1). This compresses two old blocks by one unit in both budgets and strictly improves the ratio when V_0>D_0 (equivalently C+1>r). This is not a proof of an upper envelope.

## 4. All-power mixed-block amplification

Take blocks J_l constructed above on mutually disjoint sets of variables. We may also use older four-square complement-support blocks, or independent pure squares. Write their individual parameters V_l,D_l, with a square having V_l=D_l=1. Put K=sum_l J_l.

Orders add across disjoint blocks. Every prime-colon witness for K^k has total order k-1 because all x variables are in the prime and multiplication by one variable raises order by at most one. For a monomial product of components of orders q_l, its colon is the sum of the colons of J_l^(q_l+1) by the corresponding component: a multiplying monomial must increase at least one component order. The sum is prime exactly when each block colon is prime. By (3) and the analogous older block formulas, all compositions of k-1 have minimum witness degree 2k-2+sum_l V_l. Thus

    v(K^k)=2k-2+sum_l V_l.

For regularity, fix x exponents in all blocks, and let Q be the sum of the floor-square orders plus the number of blocks with unit slice ideal. Put h=k-Q. If h<=0 the quotient slice vanishes. If h>0, its y-ideal is the sum of products of h distinct nonzero proper slice ideals on disjoint variable sets (zero if there are fewer than h). For these ideals E_l, the regularity of the quotient by this threshold-product sum is at most sum_l reg(T_l/E_l)+h-1 when the ideal is nonzero. Proof: for h=1 use tensor quotient resolutions; for h equal to the number of ideals use disjoint product regularity. For intermediate h induct on the number, writing L(n,h)=L(n-1,h)+E_n L(n-1,h-1), with intersection E_n L(n-1,h). The sum/intersection exact sequence and tensor product regularity prove the ideal bound sum_l(reg(E_l)-1)+h; subtract one for the quotient.

For each proper slice of a block, |R_l|+reg(T_l/E_l)<=D_l by the calculation in Section 2 (also for the older and square blocks, allowing zero E_l). A unit slice consumes one extra order and satisfies |R_l|-2<=D_l. Therefore the x-degree plus the y-quotient regularity is at most

    2Q + sum_l D_l + h-1 = 2k+sum_l D_l-h-1 <= 2k+sum_l D_l-2.

If the y-ideal is zero, omit h-1 and the same bound follows from h>=1. Equality occurs with every block in a maximizing proper slice, Q=k-1 and h=1 (choose the floor-square orders arbitrarily summing to k-1). The y-quotient is then the tensor product of its slice quotients. It follows that

    reg(K^k)=2k-1+sum_l D_l.

Finally add an independent variable z and let I=(z)+K. The z^e slice of the quotient is the quotient by K^(k-e), shifted e, for 0<=e<k. Its regularity maximum gives reg(I^k)=max_{1<=j<=k}(reg(K^j)+k-j). A prime colon contains z, and its component in the other variables is a prime colon of K^(k-e) by a witness of order k-e-1; hence v(I^k)=min_{1<=j<=k}(v(K^j)+k-j). The maxima/minima occur at j=k and j=1 respectively, giving

    v(I^k)=k+sum_l V_l-1,   reg(I^k)=2k+sum_l D_l-1.

Independent square padding is included. Every labelled construction is non-Artinian because no pure power of a label variable is in I (every generator apart from z and the squares has x support). A padding-only case can be made non-Artinian by adjoining a free variable.

## 5. Numerical improvements and attainable intervals

The established all-field cubic substitution into the eight-vertex acyclic tetrahedral complex ([A36 proof](composed-labels-agent36.md), independently reconstructed by [A55](outer-plane-envelope-agent55.md)) gives (a,v,r)=(12,24,18). In (1)-(3) with m=6, this gives C=23, V=51, D=39. In char !=2 the six-vertex projective-plane substitution from A55 gives (a,v,r)=(9,18,13), so C=17,V=39,D=29. Since 10*51=510>507=13*39 and 3*39=117>116=4*29, both ratios strictly improve their respective previous constructive records.

All-field budget 39 realizes every integer gap 0,...,12. For 0,...,9 use older cost-20 gap-0..6 and cost-5 gap-0..1 blocks and square padding. For 10,11,12 keep all 12 copies of the large label except possibly A_1^- (never selected in any B_ij for the total order). In the eight-vertex outer complex, replace h of the cubic seeds by principal cubic ideals, with those h vertices all outside a fixed facet. For 0<=h<=4 this keeps a=12,r=18 and gives v=24-h by the weighted unique-facet formula, attained at that fixed facet. Choose h=4,3,0 for gaps 10,11,12. Indeed the singleton minimum is 5+48-h, pair minimum still 4+48, triple 3+48, and second-power H unchanged. The pair constraint's alternative label still has the same initial degree. Hence V=min(53-h,52,51), D=39.

In char !=2 budget 29 realizes every gap 0,...,10. Older cost-15 gap-0..5 and cost-13 gap-0..3 (the latter at least includes gaps 0..2 by padding) yield 0,...,8 at budget 29. For 9,10 use the above projective-plane label in every slot; for gap9 replace the never-selected A_1^- by its trimmed version with three inner principal cubics outside a fixed facet, a=9,r=13,v=15. Then singleton minimum=5+33=38, pair=4+36=40, triple=3+36=39, so V=38,D=29. With no trim V=39,D=29.

Consequently, for D=d+1, in every field and all nonnegative integers u,w,p with 39u+20w+5p<=D, every integer gap

    0 <= b-d <= 12u+6w+p

is attained exactly for all powers. In char !=2 replace the three-budget list by (29,10),(15,5),(13,3),(5,1) and use the analogous sum bound. The additional residual budget is square padding. These are lower bounds on the full attainable envelope, not claims that larger gaps are impossible.

## 6. Heterogeneous extension and next search

More generally allow different disjoint ideals in each slot A_i^+,A_i^- with a_i^s,v_i^s,r_i^s. With the same J, put

    D=m-3+max( max_i(r_i^+ + r_i^-), max_{i<j}(r_i^+ + r_j^-) ),
    H=sum_i min(a_i^+,a_i^-),
    L=min(
      min_i(m-1+v_i^+ + v_i^-),
      min_{i<j}(m-2+min(v_i^+ + a_i^- + a_j^-,
                         a_i^+ + v_j^- + a_j^+)),
      min_{i<j<l}(m-3+a_i^+ + a_j^- + a_j^+ + a_l^-)).
 
The same proof gives reg(J^k)=2k+D-1 for every k>=1, v(J)=L, and v(J^k)=2k+min(L-2,m+H-4) for k>=2. For I=(z)+J the eventual V is min(L,m+H-1), already valid for k>=2, while V=L at k=1. Whenever L<=m+H-2 the exact all-power mixed-block amplification applies. This permits optimization of the constituent label parameters without recomputing powers, and separates the actual second-power constraint from static colon witnesses.

The key open direction is to compress more than two complement-support blocks using lower-face overlaps or absorption, rather than retreading the disjoint-label and facet-only obstructions.

## 7. Verification status

[Tournament25.lean](../sims/Tournament25.lean) was run locally with Lean 4.36.0-rc2: all 12 printed declarations PASS, with only propext and Quot.sound where used, no sorryAx; the two numerical ratio declarations are axiom-free. The checks cover literal pairwise support intersection, exact abstract pair and triple witness minima (including both lower bounds and explicit attainable configurations), normalization, the second-power exclusion and ratio compression. The analytic proofs above supply the monomial-colon, tensor-resolution, local-cohomology and amplification bridges; the Lean file is not claimed to formalize those bridges. No external priority or independent review is asserted. Prior ingredients and the A1 overlap formulas are explicitly credited.
