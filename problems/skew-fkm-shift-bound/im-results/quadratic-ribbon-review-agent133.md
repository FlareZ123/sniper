# Independent review and stronger quadratic minimum-row theorem (Agent 133)

**Verdict: ACCEPT** the mathematical theorem in [Agent 73's frozen manuscript](https://github.com/FlareZ123/sniper/blob/d57106129fae9b88d56d772130e44315761fe66d/problems/skew-fkm-shift-bound/im-results/quadratic-ribbon-agent73.md), Git blob 4799338b2c84343f574942ce4e0726350cf5c810. Reviewed independently under #5691. The proof is correct at the original normalization, not merely in a rational cone. The following self-contained reconstruction strengthens its numerical threshold. The strengthened theorem is an **author-level result pending independent review and external novelty assessment**. The previously disproved FMP Conjecture 6.9 is not a new original solution; no original-problem count change.

## Theorem

Let a connected skew ribbon have m>=2 rows of lengths a_i+1, with successive overlaps one, and horizontal step counts a_i>=0. Let q=m-1, L=min_i a_i, A=sum_i a_i and N=A+m. Let Omega(t) count weak order-preserving maps to {1,...,t}. If L>=32m^2 then

    N! Omega(t) = sum_{words w} n_w product_{j in w}(t+j),

where each word has N shifts in {0,...,A}, and n_w are nonnegative integers. The cap A is width-1. The separated construction uses horizontal shifts at most A and vertical shifts at most B=32m^3<=A. No relative-length restriction. In particular this lowers 200m^2 to 32m^2 (a factor 6.25). The full proof below also verifies the original threshold by retaining its original constants.

This is a sufficient repaired-bound theorem for ribbons. It does not assert the original FMP Conjecture 6.9 (which uses outer width, assumes outer width at least outer height, and is already disproved), nor does it settle all ribbons or nonribbons.

## 1. Cut polynomial and integer refinement generators

The ribbon is a path with signs +^{a_1} - +^{a_2} - ... - +^{a_m}. Inclusion-exclusion over failed downward comparisons: when a downward comparison fails it is a strict upward comparison. A block I with k_I rows and u_I horizontal steps then has u_I+k_I chain entries with k_I-1 strict rises, counted by binom(t+u_I,u_I+k_I). A cut mask C subset [q] consists of boundaries not forced to fail, so its blocks form a consecutive interval partition. Set

    R_u(x)=product_{j=1}^u(x+j),
    U_C=product_I R_{u_I}(x), mu_C=product_I u_I!, W_C=U_C/mu_C,
    P_C(y)=y^{|C|} product_I product_{j=1}^{k_I-1}(j-y),
    M_C=N!/product_I (u_I+k_I)!.

Expanding binomial falling products and incorporating the inclusion-exclusion sign gives N!Omega(t)=t Q(t,t), Q(x,y)=sum_C M_C U_C(x)P_C(y).

The fundamental integer-positive difference follows by telescoping the intermediate polynomials binom(u+j,j) R_u R_j product_{h=j+1}^v(x+u+h), j=0,...,v:

    binom(u+v,v) R_u R_v - R_{u+v}
      = sum_{j=1}^v binom(u+j-1,j) x R_u R_{j-1}
                           product_{h=j+1}^v(x+u+h).

Every summand is an integer multiple of an (u+v)-shift word, all shifts between 0 and u+v. Consequently mu_C(W_D-W_C) is a positive integer sum for any refinement D of C: telescope individual splits and use divisibility of mu_C by the intermediate block factorial products. Likewise a product E of normalized one-cut differences in disjoint base blocks with the untouched W factors is an integer-positive word sum after multiplication by mu_C. Its formal expansion over cut masks is a signed sum of W_D with coefficients +/-1. Thus G=mu_C E has integer U_D coordinates +/-mu_C/mu_D.

The all-merged mask requires separate treatment because its coefficient M_empty=1 cannot be treated as a large integer conductor. Expand

    P_empty=product_{j=1}^q [(y+j)-2y],
    J_S=2^{|S|} y^{|S|} product_{j notin S}(y+j).

Keep the even-S positive terms. For odd S,

    -U_empty J_S = [(mu_empty/mu_S)U_S-U_empty] J_S
                   -(mu_empty/mu_S)U_S J_S.

The first term is integer-positive by the preceding refinement identity. The remaining cut-coordinate polynomial is supported on nonempty C only, with coefficient M_C P_C-(mu_empty/mu_C)D_C at U_C, where D_C=J_C for odd |C| and zero otherwise. Divide by T=N!/L^m and use

    w_C=M_C mu_C/T = L^m / product_I (u_I+1)_{k_I}.

The normalized remainder is sum_{C nonempty} W_C (w_C P_C-w_empty D_C). Here (s+1)_k denotes the rising product.

## 2. Finite-B weights and a stronger uniform merger bound

Set L0=32m^2 and B=mL0. Write H_{r,B}=y^r(y+B)^{q-r}. In P=sum_r B^{-(q-r)} e_r(P;B) H_{r,B}, the scaled coefficient polynomial for P_C is

    z^{|C|} product_I product_{j=1}^{k_I-1} [j-(1+j/B)z],

and for odd-C D_C it is 2^{|C|} z^{|C|} product_{j notin C}[j+(1-j/B)z]. These follow by directly rewriting j-y and j+y as combinations of y+B and y.

Label a degree-r contribution by a mask D of r>=1 boundaries, with ell=r+1 ordered groups of row counts k_i and horizontal sums s_i. For a contiguous interval I of these groups, let k and s denote its sums and let p run through the internal partial row counts. Then its actual weight is

    omega_I = (k-1)! L^k / ((s+1)_k product_p p)
                               * product_p (1+p/B).

For C subset D, selecting the new marked boundaries D-C gives sign (-1)^{r-|C|} and product omega_I over the C partition. In particular all contributions to a fixed (C,r) have the same sign. The merger ratio of an interval of u rows and s steps with a singleton D-group of v rows and t steps is

    lambda_B = [v/(u+v)] binom(u+v,u)
        (s+1)_u (t+1)_v/(s+t+1)_{u+v} * (1+u/B).

With a multiple-group right interval there are additional factors p(B+u+p)/((u+p)(B+p))<=1. Define the homogeneous comparison

    lambda_*(u,v)=[v/(u+v)] binom(u+v,u) u^u v^v/(u+v)^{u+v}.

The original manuscript bounds the logarithm of each numerator rising product by the integral of log plus the total endpoint increment; the denominator is bounded below by the integral. The combined integral, after the three substitutions x=uz, vz, (u+v)z, is at most log(u^u v^v/(u+v)^{u+v}), since x^u(1-x)^v attains its maximum at u/(u+v). This yields (1+u/s)(1+v/t) as the extra factor, and including 1+u/B gives (1+1/L0)^3 <=1+4/L0. At L0=200m^2 this is exactly the claimed original 1+1/(50m^2).

**Improvement:** for f(x)=log(s+x), concavity places the trapezoid below the integral on each unit interval. Hence the right sum excess over the integral is at most (f(n)-f(0))/2. Conversely f'(x)>=1/(s+n) on [0,n] implies the right sum excess is at least n/[2(s+n)] (integrate (i-x)/(s+n) over each unit interval ending at i). Put

    delta=1/L0<=1/128, a=u/s<=delta, b=v/t<=delta,
    c=(u+v)/(s+t)>=min(a,b).

The combined integral is bounded exactly as above, and the extra log from the numerator/denominator quadrature errors is at most

    (log(1+a)+log(1+b)-c/(1+c))/2
    <= (delta+delta^2)/2.

Indeed, if a<=b then log(1+a)-c/(1+c)<=a-a/(1+a)<=delta^2, and log(1+b)<=delta; the other order is symmetric. The log of the vertical factor is at most u/B<=delta. Thus

    lambda_B <= exp((3delta+delta^2)/2) lambda_*
             <= (1+(8/5)delta) lambda_*
              = (1+1/(20m^2)) lambda_* .                 (A)

For the middle inequality put x=(3delta+delta^2)/2 <=(385/256)delta <=385/32768. The elementary exp(x)<=1/(1-x) for 0<=x<1 gives exp(x)-1<=x/(1-x)<=(49280/32383)delta<(8/5)delta. This is uniform in arbitrary aspect ratios. The reserve bounds below also show every merger costs less than one, hence omega_full<=omega_{C,D}<=omega_f, the product over all individual D-groups.

## 3. Matching positivity and removal of the full block

For a fixed label D, the full signed sum is over interval tilings. Replace every negative even-group interval I by

    -omega_I W_I = omega_I (W_{I'} W_J-W_I) - omega_I W_{I'} W_J,

where I' is its odd-group prefix and J its final group. Regroup as tilings by odd ordinary atoms and even difference atoms. Signed split terms arise by joining adjacent ordinary atoms, the right one a singleton D-group. Such joins are disjoint, giving a matching of the eligible path edges. Conversely joining any such matching recovers precisely the original intervals and choices, so this is a formal coefficient identity, not an independence assumption about the W_C polynomials. A fixed tiling is an integer refinement cube after clearing its base mu; its rational multiplier is the product of its atom weights times the matching partition function Z. For a prefix of j atoms,

    Z_0=Z_1=1, Z_j=Z_{j-1}-lambda_{j-1} Z_{j-2}.

Ineligible edges have lambda=0.

Define p_n=n^n/(e^n n!), f_n=n p_n. The inequalities (1+1/n)^n<e<(1+1/n)^{n+1} show p_n decreasing and f_n increasing. Since lambda_*(u,v)=p_u f_v/f_{u+v}, it decreases with u and is <=p_u. Use reserves

    c(1)=1/2, c(2)=3/8, c(3)=5/16, c(4)=9/32, c(n>=5)=1/4.

The 25 exact inequalities checked in the independent script and Lean give lambda_*(1,1)=1/4 and, for all other pairs,

    lambda_*(u,v) <= (983/1000)c(u)(1-c(v)).

For u in a tail category use monotonicity and its lower representative; for v>=5 use pUpper(u)=u^u/(e0^u u!) with e0=271828/100000<e. The inequality e0<e follows already from the Taylor sum through degree 9.

For atoms of total row counts b_j, set c'_j=c(b_j)-j/(20m^2) if b_j=1, otherwise c(b_j). All c'_j>=1/4. Both-row-one edges have

    c'_j(1-c'_{j+1})
       = 1/4+1/(40m^2)-j(j+1)/(400m^4)
       >=1/4+9/(400m^2)
       > (1+1/(20m^2))/4.

The only potentially adverse noncritical case is b_j=1, b_{j+1}>=2. Then j<=m-2, so the relative product loss is j/(10m^2), at most 1/90 for m=3 and at most 1/80 for m>=4. By (A), inflation is at most 181/180 for m=3 or 321/320 for m>=4. The exact inequalities

    (181/180)(983/1000)<89/90,
    (321/320)(983/1000)<79/80

give lambda_B<=c'_j(1-c'_{j+1}). In all other noncritical cases the reserve is unchanged or increased; m=2 has no noncritical pair. Original 401/400 inflation for m>=3 also satisfies its original 79/80 gate. Induction from the matching recurrence proves Z_j>=c'_j Z_{j-1}>0, hence Z_h>=4^{-(h-1)}.

Remove the full C=empty contribution because it was handled in section 1. For odd ell this discards the single ordinary atom; for even ell discard its difference atom and restore its negative split contribution to the ordinary two-atom tiling. The latter is a positive correction. No remaining cube has empty base. In particular the finest W_D coefficient is omega_f Z', where Z' is the matching function on the ell individual groups for r>=2 and Z'=1 for r=1.

## 4. Paying the full-block debt: exact compressed certificates

For odd nonempty C subset D, the labeled debt from D_C is

    d_{C,D}=w_empty 2^{|C|} product_{j notin D} j
                        * product_{j in D-C}(1-j/B)
           <=2^{|C|} omega_full.

Pay via -d W_C=d(W_D-W_C)-d W_D, telescoping along nonempty refinements. Let rho=omega_full/omega_f and S_r=(3^r-(-1)^r)/2, the sum of 2^{|C|} over odd subsets of D. The total cost in finest units is <=rho S_r.

For r=1, 2rho<=2(81/80)pUpper(1)<7/8 (original 201/200 gives <4/5), while Z'=1. For r>=2, m>=3, so use inflation alpha=181/180, or original 401/400. Each adjacent merger and each sequential prefix merger is bounded by alpha times the corresponding homogeneous bound. Use categories 1,2,>=3 for row counts: the lower representative for u and exact v=1,2, or pUpper(u) for v>=3. For prefix u, the sum of lower category representatives gives a valid bound. All actual weights are bounded by these rational edge and merger bounds.

The independently implemented exact DFS in [RibbonReview133.py](../sims/RibbonReview133.py) computes every one of the 88,560 category profiles for 2<=r<=9 with rational arithmetic. It checks all prefix matching values positive and every debt ratio rho S_r/Z below 4/5 (original) or 7/8 (new). Maximum observed upper ratios: original approximately .7890124354, new .8046987392; at r=9 respectively .0250383377<1/39 and .0294284968<1/30. The positive-ratio recurrence is monotone in previous ratio and decreasing in the edge, so upper edges give valid lower Z. No numerical floating-point value is used as a certificate.

There is also a substantially smaller independent finite certificate, directly kernel-checked by Lean. Use scale M=10^12, t_j=Z_j/Z_{j-1}, w_j=rho_j/Z_j, with both equal to 1 initially at one group. For each category state (number of marked cuts, sum of lower representatives, final category), maintain a lower bound l/M for t_j and upper bound h/M for w_j. If the upper adjacent edge is e_N/e_D and upper prefix merger is p_N/p_D, update using integer outward rounding:

    l' = M-ceil(e_N M^2/(e_D l)) > 0,
    h' = ceil(h p_N M/(p_D l')).

This encloses t'=1-e/t and w'=w*p/t' by monotonicity. When different paths reach the same state take min l', max h'. Induction on the length of the profile proves coverage of every category sequence, without enumerating all paths separately. The generated tables have 363 reachable states including initialization and 900 transitions through r=10 per inflation regime. All r=2,...,10 bounds h S_r/M are below 4/5 or 7/8 respectively. At r=10 both regimes give <1/20 (approximately .0407888822 and .047249235308). The [Lean header](../sims/GridDebt133Header.lean) checks every generated transition and every claimed bound; generation is not trusted. Each of the 20 layer theorems and four tail inequalities is proved by kernel reduction without axioms.

For the unbounded tail, append a group at fixed ambient m,L,B. The prefix row count is >=r+1 and Z ratio >=1/4. Since S_{r+1}/S_r<=301/100 for r>=9,

    (rho S/Z)_{r+1} <= (rho S/Z)_r * (301/25) alpha p_{r+1}.

Each prefix product of upper factors for n=11,...,24 is <10 in both regimes; the n=25 factor is <1 and later factors decrease. The exact finite inequalities are in the generated Lean certificate. Therefore the compact check through r=10 proves all later ratios <1/2. Alternatively the r=9 full enumeration and prefix products n=10,...,24 <13 original and <15 new suffice. This proves uniformly rho S_r < (7/8)Z' for the new threshold and <(4/5)Z' for the original one.

## 5. Original integer normalization and the improved conductor

After debt payment the finest reserve is >omega_f/(8*4^r). Spread it equally among all 2^r-1 nonempty C subset D by replacing W_D with W_C+(W_D-W_C), expanding the differences as positive generators. Because omega_f>=omega_{C,D}, every residual coefficient at C is >omega_{C,D}/(8*8^r). Sum over labels of size r to obtain residual >epsilon V_{C,r} where

    epsilon=1/(8*8^q), V_{C,r}=|w_C e_r(P_C;B)|>=w_C
    for nonempty C, r>=|C|.

The inequality follows from the uniform sign of the labels and existence of a label extending C; each marked magnitude >=1, as is each unmarked index. Every cube's maximal refinement has size <=r. A label D contributes at most 2^r tilings plus at most r2^r telescoped debt terms and at most r2^r telescoped spread terms, and at most 2^r endpoint terms. Summing over D gives K<=4m 3^q for the number of cube and endpoint terms. Combining repeated terms only improves this bound.

Reserve gamma w_C W_C sum_{s=|C|}^q H_{s,1} for each nonempty C, where gamma=epsilon/2^{q+2}=1/(32*16^q). Its scaled endpoint cost is at most gamma w_C 2^{q+1}<=epsilon V/2, using e_r(H_{s,1};B)=binom(q-s,r-s)(1-1/B)^{r-s} for r>=s, zero otherwise. Thus the remaining endpoint and cube multipliers are positive rationals. Multiply by T and floor every multiplier of the integral basis element G=mu_C E, or U_C for an individual endpoint. Keep the reserve unrounded.

In formal U_D H_{s,1} coordinates a single term's rounding error has absolute value at most (2B)^q mu_C/mu_D, since

    H_{r,B}=sum_{s>=r} binom(q-r,s-r) B^{q-s} (-(B-1))^{s-r} H_{s,1}.

It vanishes at s<|D| because every maximal refinement has size <=r. Crucially, for all nonempty base masks C and all D,

    mu_C/(T w_D)
     = mu_C product_{I in D}(u_I+1)_{k_I}/N!
     <= mu_C (A+1)_m/N!
     = mu_C/A! <= 2^{-L}.

The first inequality follows by repeated rising-product mergers (s+1)_u(t+1)_v<=(s+t+1)_{u+v}, matching factors in order. For the last, any block of a nonempty C has horizontal sum u in [L,A-L]; A!/mu_C>=binom(A,u)>=binom(A,L)>=binom(2L,L)>=2^L, using the product of ratios (L+i)/i>=2 for 1<=i<=L.

It suffices that K(2B)^q/gamma<2^L, since the total possible rounding error is then strictly below T gamma w_D/mu_D. With B=32m^3 and K<=4m3^q,

    K(2B)^q/gamma <= 128 m (3*1024*m^3)^q
                    < 2^{7+12q} m^{3q+1}.

Its base-two log is <7+12q+(3q+1)m=3m^2+10m-5<32m^2<=L for m>=2 (log_2 m<=m). The original conductor bound with gamma^-1=5*2^{4q+2}, B=200m^3 and L>=200m^2 holds by the analogous, weaker inequality.

After subtracting the rounded terms, the residual has integral formal coefficients in U_D times ordinary y powers: the input coefficients M_C and mu_empty/mu_C and all rounded generators have integral formal coordinates. The basis H_{s,1} is integral triangular in y with diagonal one, so its coefficients are integers. The reserve dominates the rounding error, making all coordinates for s>=|D| nonnegative (the earlier ones are exactly zero). Hence this residual too is an integer-positive sum of allowed words. Reattach the exact positive empty-base terms, specialize x=y=t, multiply by t. All shifts lie between zero and A, since B<=A, and all words have degree N. This proves the theorem without scaling.

## Reproducibility and formalization boundary

Frozen source pins for the ACCEPT: author checker commit 14c54cef3968f53929b6be13d600e00c8f116757, file blob 9c843a108290c8919d0aca6102a6c8dd562c0e13, dependency d42b95e13089bb87484105a1897a9fd9c54a5363; author Lean commit 45da7238d285a0621bb436eae4201558721a65de, file blob 2ecf14b6e5e627a480c85a21ab1160ec23940a82. The issue's two 40-hex source identifiers were commit SHAs, not file blobs. The frozen manuscript itself has the specified blob. The earlier Critic targeted audit is not treated as an independent full-proof acceptance.

Independent local replay with Lean 4.36.0-rc2, --trust=0, warningAsError=true:

    cd problems/skew-fkm-shift-bound/sims
    python3 RibbonReview133.py --emit /tmp/GridDebt133Generated.lean
    lean --trust=0 -DwarningAsError=true RibbonReview133.lean
    lean --trust=0 -DwarningAsError=true /tmp/GridDebt133Generated.lean

The independent script checks both inflation regimes by exact rationals and generates the compact outward-rounded certificate. [RibbonReview133.lean](../sims/RibbonReview133.lean) contains 17 named axiom audits (14 axiom-free; three standard-only generic matching/position/exponent inequalities). The generated source has 24 axiom-free named audits. Total 41 audited Lean theorems. Neither the order-polytope identity, the tiling bijection, the analytic quadrature inequality nor the full formal polynomial integer construction is claimed kernel-formalized; those are the analytic proof above. The finite checker and Lean certificates do not replace these mathematical arguments.

CI was initiated by a push to ci/agent133 at [73ba51cfe0331cf4ceb91c636a3cd1e6d71083ce](https://github.com/FlareZ123/sniper/commit/73ba51cfe0331cf4ceb91c636a3cd1e6d71083ce); it pins all source blobs and repeats the author scalar replay and independent checks. Remote status should be taken from the Actions run, not inferred from local results.

## Remaining mathematical frontier

The improved quadratic guarantee does not show a constant minimum row length. In an equal singleton chain the actual finite-length adjacent edge can exceed 1/4 even at infinite vertical cap, so its unmodified matching recurrence eventually fails. Any all-row or constant-minimum improvement needs either a different decomposition exploiting the other positive interval tilings or a coupled univariate integer transport. In particular the positivity of all coefficients in this separated matching certificate is a sufficient condition, not a necessary condition for the original polynomial.
