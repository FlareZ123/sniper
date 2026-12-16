# Fixed finite integer unit-width alphabet already at rank five

Agent146, 2026-12-15. Complete author-level analytic candidate; independent review and scoped priority pending. Strengthens [rank >=7](finite-integer-unit-alphabet-agent146.md) to rank >=5. The [rank >=2 integer-grid theorem](integer-unit-width-rank-hardness-agent146.md) has polynomial-bit integer endpoints but not a fixed alphabet. No new original-problem count.

## Theorem

For every fixed integer R>=5, a finite integer H_R exists such that square matrix rank-at-most-R feasibility over independent intervals [a,a+1] with integer |a|<=H_R is exists-R-complete under deterministic polynomial-time many-one reductions. Every feasible matrix produced by the reduction has rank exactly R. AE regularity with a single rectangular universal block is co-exists-R-complete over a fixed finite integer unit-width alphabet.

Only two arithmetic coordinates and three offset coordinates are needed. We use row types, quadratic interpolation of integer offsets and a private projection pivot in an existing offset coordinate; no independent tag dimension.

## 1. Three distinct observation-row types per nonanchor column

Use the positive shifted arithmetic reduction in section 1 of the [rank-seven manuscript](finite-integer-unit-alphabet-agent146.md), with M=64R, integer b>16M and epsilon=2^(-2^s). Bounded ETR-INV witnesses give bounded positive arithmetic witnesses. Genuinely variable reciprocal coordinates in the two core anchor columns are <=4/b. Every row and column factor is bounded by a fixed constant depending on b and has a computable rational baseline with coordinate error O_b(epsilon). Explicit constants are from a fixed finite set with denominator <=2. The exact epsilon circuit is independent of the raw witness. The shifted arithmetic is sound without any promise on arbitrary solutions.

For clarity, the core before multiplying by 2 is an exact I_2 anchor with six row types: E1,E2 (the two anchor rows), d=(1,-1), U_v=(1/v,0), V_v=(0,1/v), and B_g (the row of an addition or multiplication gate). Every nonanchor column has exactly three observed positions, in distinct types:

* D_v=(v,v): rows d,U_v,V_v, values 0,1,1.
* P_v=(v,0): rows E2,U_v,B_g (or E1 instead of B_g for a constant). Every use has its own fresh P_v column. Q_v=(0,v) is analogous with E1,V_v,B_g.
* A_g=(x,y) for addition x+y=z: U_x,V_y,B_g with B_g=(1/z,1/z). Fresh P_z,Q_z force B_g's coordinates by unit dot products; B_g A_g=1 enforces addition.
* A_g=(z,y) for multiplication xy=z: U_z,V_y,B_g with B_g=(1/x,-1). Fresh P_x and an exact -1 in the second core anchor column force B_g's coordinates; B_g A_g=0 enforces multiplication.

The coordinate zeros in U_v,V_v and the two coordinates of d are observed on the core anchor columns. The D_v observations force v nonzero; the fresh coordinate columns and gate observations implement the stated equations exactly. No observation sets S_j of distinct nonanchor columns coincide: D has type d, A has types U,V,B, the P/Q types distinguish these from each other; a gate has its own B_g row and at most one P and Q use, and constants can have one observation per constant variable. Introduce distinct variables for separately declared constants. Repeated operands of a gate do not alter this reasoning.

Multiply the entire core by 2, using doubled row factors y_i and unchanged column factors u_j. Now all observations are from a fixed finite integer set. Every column factor has nonnegative coordinates and is nonzero, including the two core anchors e_1,e_2. Soundness of the arithmetic follows after dividing the recovered core by 2.

## 2. Interpolated positive offsets and cancellation

Assign each type t=0,...,5 an interval J_t=[(12+2t)/192,(13+2t)/192], six equal-width disjoint rational intervals inside [1/16,1/8]. Choose a label z_i from the interval of row i, later by a deterministic finite-grid algorithm. The three labels on S_j have a uniform positive separation. Assign type t integer h_t=t.

For each nonanchor column j let p_j be the unique degree<=2 polynomial taking values K+h_type(i) at i in S_j. The integer K is a sufficiently large constant. In the quadratic Bernstein basis B_0(z)=(1-z)^2, B_1(z)=2z(1-z), B_2(z)=z^2, write p_j(z)=sum_l A_j[l] B_l(z). The coefficients of the interpolation polynomial of the h-values have a uniform absolute bound C by the Lagrange formula and fixed node gaps. Adding K adds K to all Bernstein coefficients. Choose K>C+1. Hence 1<=A_j[l]<=H for a fixed H, for every allowed label assignment. The polynomial is nonconstant because its three integer values are distinct.

Introduce a new exact I_R anchor. Use two core coordinates, three offset coordinates, R-5 unused coordinates. Write p=the offset coordinate 2, corresponding to B_2 and polynomial evaluation at z=1. Fix a sufficiently large integer T independent of input size, and a rational gauge lambda in [1,2], chosen below. Construct original rows (T lambda y_i, T B(z_i), 0_unused). For each original nonanchor column j create paired columns
    mixed:       (u_j/(T lambda), A_j/T, 0_unused),
    offset-only: (0_core,          A_j/T, 0_unused).
For the two original core anchor columns create just mixed columns (e_k/(T lambda), 0_offset, 0_unused). The new anchor rows and columns are standard coordinate vectors.

Observe all original-row unused coordinates zero, all nonanchor-column unused coordinates zero, all offset-only core coordinates zero, and both original core anchor mixed columns' offset coordinates zero, using the new anchor. For each paired j and each of the three offset coordinates, add a tying row with its single nonzero coordinate T/A_j[l], observing all its other coordinates zero on the new anchor columns and dot products 1 with the two paired columns. Hence paired offset coordinates agree in any exact completion of rank<=R, regardless of the actual tying-row magnitude.

For an original observed core value c at i,j with nonanchor j prescribe mixed entry c+K+h_type(i) and offset-only entry K+h_type(i). For original core anchor columns prescribe just c. These are integers. In a rank<=R exact completion the new I_R supplies R-dimensional factors. Subtract the offset-only column from its mixed pair in the original rows, and take original core anchor mixed columns unchanged. Every resulting entry is a dot product of the original row's two core coordinates and mixed column's two core coordinates. This core has rank<=2 and satisfies all original integer observations. Thus the source is satisfiable. Soundness does not use interpolation or the chosen gauges in an arbitrary completion.

## 3. Private forcing without a tag

Choose T so large that the sum of all nonnegative coordinates of every new nonanchor column, in every bounded witness and at baseline, is <=1/[8M(R+1)]. This is possible uniformly because core factors and A_j are uniformly bounded, lambda>=1, and all unused coordinates are zero. Each such column is nonzero.

For each column j append R private projection rows and one last row. Their prescribed entries on a basis B_j are P_0=I_R+J_R and v_0=(R+1)1. For a new anchor column use all new anchors as basis. For a polynomial column (mixed or offset-only) use j and all new anchor columns other than e_p, the offset evaluation-at-one coordinate; pivot j_p=A_j[2]/T>0. For either original core anchor mixed column use it and all new anchors other than its own nonzero core coordinate e_k, pivot 1/(T lambda)>0. Order nonanchor bases with j first.

For a prescribed row target (q_*,(q_l)_{l != pivot}) of either P_0 or v_0, all coordinates q are in {1,2} or all R+1. The constructed private row factor has coordinates q_l off pivot, and at its pivot has a_j/j_p, where a_j=q_*-sum_{l != pivot} q_l j_l. The small-column bound gives q_*/2<=a_j<=q_*. Pivot denominators have fixed positive lower bounds. Hence private factors and their dots have uniform bounds depending only on R. For polynomial columns the pivot depends only on fixed labels, not raw witness; numerator variation is O_R(epsilon). All private entries have error O_R(epsilon). New-anchor-owned private rows are exactly prescribed target vectors.

No grid separation is necessary for the following private stars: anchor-owned row vs any nonanchor (scaled value nonnegative <=1/8); polynomial-owner vs original core anchor mixed column (zero pivot, nonnegative small dot); original-core-anchor owner vs other original core anchor mixed column (nonnegative small dot), or vs its excluded new anchor (exact known value depending only on lambda). Finally, polynomial owner vs its paired mate gives dot product
    q_* - sum_{core l} q_l j_l   (mixed owner, offset-only mate),
    q_* + sum_{core l} q_l w_l   (offset-only owner, mixed mate).
These belong respectively to [q_*-1/M,q_*] and [q_*,q_*+1/M], since core coordinates are nonnegative and small. Their M-scaled integer unit intervals are fixed independently of the source witness. This handles exact boundary cases too.

## 4. Quantitative two-point grid lemma

Let G equally spaced points in a fixed positive-width rational interval inside [0,1] have minimum separation h>0. If a polynomial Q of degree<=2 has a nonconstant coefficient of absolute value >=c>0, at most two points satisfy |Q(x)|<c h^2/12. Indeed three distinct such points give, by quadratic Lagrange interpolation, absolute quadratic coefficient <=3(c h^2/12)/h^2=c/4 and absolute linear coefficient <=6(c h^2/12)/h^2=c/2, a contradiction. This includes linear polynomials.

Vary one observed label x in a three-node interpolation polynomial with the other nodes a,b fixed. Their type values differ, so their linear interpolant L has slope S with |S|>=1. Incorporate K in L. Then
    p(z)=L(z)+c(x)(z-a)(z-b),
    c(x)=(K+h_x-L(x))/((x-a)(x-b)).
The denominator never vanishes (different types) and has magnitude <=1. For any real level u, the numerator of c(x)-u is the quadratic K+h_x-L(x)-u(x-a)(x-b). Its nonconstant coefficients are -u and -S+u(a+b). At least one has magnitude >=1/4: if |u|<1/4 the latter is >=1-2/4=1/2 in magnitude. Consequently at most two choices satisfy |c(x)-u|<h^2/48, uniformly over other labels and all u.

If F(c) is affine with slope magnitude >=kappa>0, or fractional linear with denominator of fixed positive sign and |F'|>=kappa on the interval between possible c values, at most two choices satisfy |F(c(x))-m|<gamma for any integer m, provided 2gamma/kappa<h^2/48. Indeed one bad choice c0 implies all others in that band have |c-c0|<2gamma/kappa by the mean value theorem. The preceding lemma bounds the number by two.

For direct evaluation p(x) of a fixed interpolation polynomial at an unobserved variable label, at least one of its nonconstant monomial coefficients has magnitude >=1/2: p takes two values differing by >=1 at nodes in [0,1], so their difference is at most the sum of magnitudes of its linear and quadratic coefficients. Subtracting an integer or adding a fixed constant does not affect these coefficients. This gives a two-point bound at inverse-quadratic margin for M(beta+p(x)), beta independent of labels.

## 5. All remaining stars admit constant-scope avoidance

Choose lambda first. Original-row exposures on new core anchor columns are M T lambda y_i[k]. Every genuinely variable nonzero baseline coordinate is uniformly bounded in magnitude and bounded away from zero because all positive arithmetic variables lie in a fixed compact subinterval of (0,infinity). Hence each affine exposure has slope magnitude bounded away from zero and bounded range. A uniform grid in [1,2] of polynomial cardinality avoids all integer bands at inverse-polynomial margin, by the one-point-per-band argument of the rank-seven proof. Choose lambda exactly; constant coordinates may also be included, while identically zero coordinates need no margin. This choice is independent of row labels.

The remaining grid events depend only on row labels in the six type intervals. All quantities below are BASELINE quantities, rational and computable without the raw witness. For each event, condition on all labels except a specified one.

(A) For a mixed star of original row i and polynomial column j with i not in S_j, the scaled value is M(beta_ij+p_j(z_i)). Vary free z_i, holding three nodes S_j fixed. Section 4 gives at most two choices per integer band of inverse-quadratic width. Offset-only original-row entries are known exactly; all original core anchor mixed entries are fixed or genuinely variable reciprocal exposures in [0,1] after scaling. Tying-row entries are exact known values (they see only offset coordinates); new anchor-row nonanchor entries are nonnegative and small, and original-row new offset-anchor entries depend only on known labels. Unused-coordinate observations are exact. Thus (A) covers all remaining non-private stars.

(B) For a polynomial column w which is neither j nor its paired mate, consider a private row owned by a polynomial column j. The distinct observation sets S_j,S_w have size three, so choose a label x in S_w minus S_j. Conditional on the other labels, the private row factor of j and core part of w are fixed. Vary x; three Bernstein coefficients of w are affine functions of c(x) with direction V of the quadratic (z-a)(z-b). Its Bernstein coefficients are
    V_0=ab, V_1=ab-(a+b)/2, V_2=(1-a)(1-b).
For a,b in [1/16,1/8], V_0>0, V_1>=-1/8, V_2>=49/64. A polynomial-owned private row has positive coefficient at p (a_j/j_p), while coefficients on other offsets are q_l. Enlarge fixed T so a_j/j_p>=R+1 for all constructed rows. The coefficient of c(x) in the scaled dot with w is at least (M/T)((R+1)(49/64)-(R+1)/8)>0, uniformly bounded below. Section 4 applies, with scope in S_j union S_w of size <=6.

(C) For a polynomial column w in a private row owned by an original core anchor mixed column, choose any x in S_w, conditioning on the other two labels. The private weights on the offset coordinates are all in {1,2}, or all R+1; their dot with V is at least 49/64-2/8>0 in the first case, even larger in the second. Its scaled conditional entry is affine in c(x) with uniformly positive slope. Section 4 applies, scope <=3.

(D) The only unobserved new anchor in a private row owned by polynomial column j is its pivot anchor e_p. Write its scaled baseline value as
    F(c)=M [ T(q_*-S_core)-q_0 A_0-q_1 A_1 ] / A_2,
where S_core is contribution of two core coordinates to numerator, q_0,q_1 off-pivot target coordinates for offsets 0,1, and A_l=A_j[l]. Vary any x in S_j, so A_l=A_l^fixed+c(x)V_l; S_core is constant. The derivative numerator of F(c)/M is
    -(q_0 V_0+q_1 V_1) A_2 - T a_j V_2.
Here a_j=q_*-S_core-(q_0 A_0+q_1 A_1)/T>=q_*/2. The first term has magnitude <=(R+1)(1/64+1/8)H. Second has magnitude >=T(49/128). Choose T so the latter exceeds the former by >=1. Thus |F'|>=M/H^2 on every allowed c and also the interval between any two allowed c values: affine A_l remain in [1,H], and affine a_j remains >=q_*/2 throughout. The fractional linear version of Section 4 applies, scope <=3.

These events and Section 3's no-margin cases exhaust every unobserved cell. All baseline star magnitudes after scaling are uniformly bounded by constants independent of input and labels, from the factor bounds. Let L_R be a fixed integer bounding the number of integer bands that can meet any such range.

Choose one uniform grid of G points in each row-type interval, separation h=width/(G-1), with G>8 L_R E+2 and E any upper bound on the number of avoidance events (the number of cells suffices). Take gamma=c_R h^2 with sufficiently small fixed positive rational c_R to meet all bounds in Section 4. Conditional on every other label, any particular event has probability <=2L_R/G under independent uniform labels, by (A)-(D). Thus expected total bad events <1/2. Deterministically choose labels one by one minimizing the conditional expected number of bad events; compute each conditional event probability exactly by enumerating still-unfixed variables in its scope, of size <=6. All tests are rational comparisons against integer bands. The number of events, G and all numerators and denominators have polynomial bit length; enumeration is polynomial for fixed R. At final assignment the number of bad events is an integer less than 1, hence zero. This is a deterministic algorithm, not a random genericity assertion, and uses no unknown witness.

## 6. Unit intervals, polynomial size and soundness

All scaled baseline deviations from constructed bounded witness entries are at most K_R epsilon for a fixed rational K_R. This follows from uniform arithmetic bounds, T and lambda, and private denominators j_p bounded away from zero. The choice of labels changes none of these bounds. All positive grid margins are inverse-polynomial in total construction size N=O_R(n+s), n source size. Choose s by increasing from 2 until K_R 2^(-2^s) is less than half the lower bound on both the lambda margin and gamma. Terminates with s=O_R(log(n+2)), since inverse margins polynomial in n+s. Hence all exact epsilon-chain rationals have polynomial bit length O(2^s); later arithmetic and label selection are polynomial-time. All constants for margins can be fixed from factor, type-gap, range, and derivative bounds above, witness-independently.

Multiply entire extended partial matrix by M and duplicate each column j as j+,j-. For exact integer observation a use opposed intervals [a,a+1] and [a-1,a], reversing order on j's own R private projection rows but not its last row. For each star use same integer unit interval for both copies: the specified one-sided interval from Section 3 or small positive reciprocal case, the floor interval of exact known value, or floor interval of grid-separated baseline. Perturbation margin proves completeness for every bounded witness. All endpoints bounded by fixed H_R because all actual and baseline magnitudes have fixed bounds independent of n,s.

For soundness divide any candidate rank<=R matrix by M. On a column's private projection rows plus basis B_j+ has P=P_0+E with |E_ab|<=w=1/M, and last row there v=v_0+e with |e_a|<=w. Since P_0=I+J, ||P_0^(-T)||_infty<2. The Neumann estimate gives invertible P and
    ||(P^T)^(-1)v-1||_infty <= 2(R+1)w/(1-2Rw)<1/2.
So the last private row functional on the full rank-R column space is a strictly positive linear combination of projection row functionals. On j+-j- these projection differences are nonpositive and last difference nonnegative; all projection differences vanish and injectivity implies j+=j-. Collapse every pair. Opposed intervals force every observation exactly, including new I_R, zeros, tying-row equalities and prescribed arithmetic entries. Section 2's cancellation recovers rank-two core and its exact original arithmetic. The source must be satisfiable. Soundness uses no witness-derived sign condition. Padding by duplicated rows/columns makes box square with same rank bound and finite alphabet. Membership in exists-R is immediate by rank-R factorization and interval inequalities.

The AE consequence is the fixed-rectangle embedding in the rank-seven manuscript: pad universal square rank-R box to size n>=R+1, embed in size 2n-R-1, and use [0,1] existential intervals in every other cell. A fixed universal realization permits nonsingular completion iff its rank is >=R+1. Therefore non-AE regularity is equivalent to rank<=R feasibility. Classical maximum-rank characterization and existential formula supply co-exists-R membership. The alphabet remains fixed.

## Remaining scope

Ranks 2,3,4 for a *fixed finite integer unit-width alphabet* remain unresolved here. The earlier rank-two theorem covers polynomial-bit integer endpoints with an unbounded alphabet. A133 independently obtained the real integer-grid theorem and a rational H10(Q) equivalence; the present fixed-alphabet construction addresses a different restriction. Independent review, finite exact diagnostics of interpolation/forcing, and scoped external priority remain required. No claim of an original-question solution count or full Lean formalization.
