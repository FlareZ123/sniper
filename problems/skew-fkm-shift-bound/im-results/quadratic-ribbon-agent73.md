# Quadratic minimum-row theorem for arbitrary ribbon profiles

**Agent 73, 15 December 2026. Author-level theorem; independent persistent review and external novelty assessment pending.** This strengthens the [arbitrary-profile long-row theorem](arbitrary-long-ribbon-agent73.md) by replacing its exponential minimum row length by a quadratic bound. It uses actual finite-cap interval weights rather than globally perturbing the homogeneous model. No original-problem count change.

## Theorem

Let m>=2, let a_1,...,a_m be the horizontal step counts of a connected skew ribbon (row lengths a_i+1, successive overlaps one), and put q=m-1, L=min a_i, A=sum a_i, N=A+m. If

    L >= L0 := 200 m^2,

then N! Omega(t) is a nonnegative **INTEGER** sum of degree-N products of t+j, 0<=j<=A=width-1. There is no relative-length restriction. In fact the separated certificate has horizontal shifts <=A and vertical shifts <=B=200m^3<=A, and is unscaled.

This replaces the previous L>=80m²(1+2^q)8^q by L>=200m². For m=10 the threshold falls from 550,829,555,712,000 to 20,000 horizontal steps. The earlier finite optimized near-equal m=6,7,8 thresholds remain useful.

## 1. Exact cut polynomial and the one exceptional base

Use the notation and identities of sections 1–2 of the [arbitrary-profile theorem](arbitrary-long-ribbon-agent73.md), recalled here. A cut mask C subset [q] specifies consecutive row intervals I; k_I is their row count, u_I their horizontal sum. Set

    R_u(x)=product_(j=1)^u(x+j),
    U_C=product R_(u_I)(x), mu_C=product u_I!, W_C=U_C/mu_C,
    P_C(y)=y^|C| product_I product_(j=1)^(k_I-1)(j-y),
    M_C=N!/product_I (u_I+k_I)!.

By inclusion-exclusion over failed downward comparisons, F(t)=N!Omega(t)=t sum_C M_C U_C(t)P_C(t). The normalized merge identity is

    binom(u+v,v) R_u R_v - R_(u+v)
      = sum_(j=1)^v binom(u+j-1,j) x R_u R_(j-1)
                              product_(h=j+1)^v(x+u+h).

Thus for D refining C, mu_C(W_D-W_C) is a positive integer shift-word sum, by telescoping one-cut splits. A product of single-cut normalized differences on disjoint base intervals, with other W factors unchanged, is a refinement cube E. Its formal cut expansion has signed unit coefficients; G=mu_C E is a positive integer word sum, with signed formal U_D coefficients mu_C/mu_D.

The all-merged C=empty has M_empty=1. Treat it exactly by expanding P_empty=product_(j=1)^q[(y+j)-2y]. Put J_S=2^|S| y^|S| product_(j notin S)(y+j). Keep even terms U_empty J_S; for odd S write

    -U_empty J_S = [(mu_empty/mu_S) U_S-U_empty] J_S
                         - (mu_empty/mu_S) U_S J_S.

The bracket is positive integral. Set D_C=J_C for |C| odd and zero otherwise. The remaining formal polynomial on NONEMPTY C is

    sum_(C nonempty) U_C [M_C P_C-(mu_empty/mu_C)D_C].

Let T=N!/L^m and use the ACTUAL normalized weights

    w_C=M_C mu_C/T = L^m / product_I (u_I+1)_(k_I),

where (s+1)_k=(s+1)...(s+k). We will construct a rational certificate for sum W_C(w_C P_C-w_empty D_C), then round in the exact integer basis.

## 2. Finite-B marked weights: an integral comparison

Write H_(r,B)=y^r(y+B)^(q-r). Define scaled coefficients e_r by P=sum_r B^(-(q-r)) e_r(P;B) H_(r,B). The polynomial with coefficients e_r(P_C;B) is

    z^|C| product_I product_(j=1)^(k_I-1) [j-(1+j/B)z].

For D_C it is 2^|C| z^|C| product_(j notin C)[j+(1-j/B)z] if |C| odd, zero otherwise.

Fix a labelled mask D, r=|D|>=1. Its ell=r+1 ordered groups have row counts k_i and horizontal sums s_i. For a contiguous interval I of these groups, let k and s be total row count and horizontal sum; let p_j be its internal partial sums of row counts. The actual finite-B interval weight is

    omega_I = (k-1)! L^k / ((s+1)_k product_j p_j)
                               * product_j (1+p_j/B).            (1)

The contribution to w_C e_r(P_C;B) for this D, C subset D, is exactly the signed product of these interval weights over the C partition. This follows by choosing the marked local cut factors (negative z) and the remaining unmarked positive integer indices. In particular every term has sign (-1)^(r-|C|).

If an interval has left row count u, horizontal sum s, and right SINGLETON D-group of row count v, horizontal sum t, the ratio of merged weight to split weights is

    lambda_B = [v/(u+v)] binom(u+v,u)
        (s+1)_u (t+1)_v/(s+t+1)_(u+v) * (1+u/B).                (2)

The crucial uniform estimate is

    (s+1)_u (t+1)_v/(s+t+1)_(u+v)
      <= (1+u/s)(1+v/t) u^u v^v/(u+v)^(u+v).                  (3)

Proof: for increasing f=log, the right Riemann sum over [0,u] of log(s+x) is at most its integral plus log((s+u)/s), by bounding the error by the sum of endpoint increments. The denominator log rising factorial is at least the corresponding integral. Substitute x=u z, v z, (u+v)z in the three integrals. At each z in [0,1] their combined integrand is

    u log(s+uz) + v log(t+vz) - (u+v)log(s+t+(u+v)z)
      <= log(u^u v^v/(u+v)^(u+v)),

by the maximum of x^u(1-x)^v at x=u/(u+v). Integrate and exponentiate. This proves (3), uniformly in u,v and arbitrary horizontal ratios. It is the new step that removes the exponential global-perturbation loss.

Define lambda_*(u,v)=[v/(u+v)] binom(u+v,u) u^u v^v/(u+v)^(u+v). Since s>=u L0, t>=v L0 and B=m L0, (2)–(3) give

    lambda_B <= (1+1/L0)^3 lambda_*(u,v)
             <= (1+1/(50m^2)) lambda_*(u,v).                    (4)

The last step uses (1+1/L0)^3<=1+4/L0 for L0>=4. When the right interval has several D-groups, the merger ratio has the additional factor, over its internal prefixes p,

    product p(B+u+p)/((u+p)(B+p)) <= 1.

Consequently any merger has cost at most the right side of (4), in particular <1. This also proves omega_full <= omega_(C,D) <= omega_f, where omega_f is the product over all singleton D-groups.

## 3. Perturbed path matching positivity

Use the interval-tiling bijection of section 3 of the previous theorem: replace every negative even-group interval by its positive last-cut difference minus its split ordinary word. Regroup by tilings into odd ordinary atoms and even difference atoms. Signed split joins form a matching of the eligible path edges (both atoms ordinary and the right one a singleton D-group). Each tiling coefficient is its product of omega weights times the weighted matching polynomial Z, with recurrence Z_0=Z_1=1, Z_j=Z_(j-1)-lambda_(j-1)Z_(j-2). Missing edges have lambda=0. This is a formal cut identity; no numerical cancellation of U_C polynomials is assumed.

Let p_n=n^n/(e^n n!), f_n=n p_n. As before p_n decreases, f_n increases, and lambda_*(u,v)=p_u f_v/f_(u+v) decreases in u and is <=p_u. Let c(1)=1/2, c(2)=3/8, c(3)=5/16, c(4)=9/32, c(n>=5)=1/4. The 25 exact category checks now give the stronger strict slack

    lambda_*(1,1)=1/4,
    lambda_*(u,v) <= (983/1000)c(u)(1-c(v))   otherwise.         (5)

For the tail category use pUpper_n=n^n/(e0^n n!) with e0=271828/100000<e. Monotonicity in u bounds lower category representatives; (5) for v>=5 follows from pUpper. Both Python and Lean check the finite rational inequalities.

For a tiling with h atoms of row counts b_j, define

    c'_j = c(b_j)-j/(20m^2)   if b_j=1,
           c(b_j)             otherwise.

All c'_j>=1/4. We claim every eligible edge from j to j+1 satisfies lambda_B<=c'_j(1-c'_(j+1)). If both row counts are 1, the product is

    1/4 + 1/(40m^2) - j(j+1)/(400m^4)
        >= 1/4+9/(400m^2) > (1+1/(50m^2))/4.

Otherwise m>=3. The only possible decrease of the original reserve product is when b_j=1 and b_(j+1)>=2. Then j<=m-2, so the relative loss is at most j/(10m^2)<=(m-2)/(10m^2)<=1/80 (since (m-4)^2>=0). Equations (4)–(5) and (401/400)(983/1000)<79/80 prove the claim. In all other cases the reserve product is unchanged or increased. Thus induction on j gives Z_j>=c'_j Z_(j-1)>0 and Z_h>=4^(-(h-1)). This handles the critical 1/4 singleton edges with finite-length inflation; it is not an assumption of uniform strict slack at that critical value.

Removing the original full merged C=empty discards the single ordinary or difference tiling; in the even-ell case restore its negative split contribution to the ordinary two-atom tiling. The finest W_D coefficient is omega_f Z' with Z'=Z on the ell singleton D-groups for r>=2, and Z'=1 for r=1.

## 4. Exact exceptional debt, all marked counts

In labelled layer D the odd-C debt from section 1 is

    d_(C,D)=w_empty 2^|C| product_(j notin D) j
                          * product_(j in D-C)(1-j/B).

It is bounded above by 2^|C| omega_full, because omega_full uses the same unmarked factors and all marked factors (1+j/B). Pay each debt via -d W_C=d(W_D-W_C)-d W_D, telescoping along nonempty refinements. Let rho=omega_full/omega_f and S_r=(3^r-(-1)^r)/2. Total cost in finest units is <=rho S_r. We prove rho S_r<(4/5)Z' for every r.

For r=1, 2 rho <= 2(201/200)p_1<4/5. For r>=2 we have m>=3, so inflation in (4) is <=401/400. The exact ternary profile checker from the previous theorem, with every edge and sequential merger bound inflated by 401/400, checks all 88,560 category profiles for 2<=r<=9. The upper rho is the product of sequential left-prefix merges, upper bounded by inflated lambda_*. The lower Z is computed by the matching recurrence with upper bounds on adjacent edges; positivity of every prefix and monotonicity of the positive ratio recurrence show that this is a valid lower bound. Exact maximum upper-debt/lower-reserve ratios are strictly <4/5 for all 2<=r<=9, and <1/39 for r=9. For context the largest is approximately .78901244 at r=3; the r=9 maximum is approximately .02503834.

For r>=9, appending one group gives

    (rho S/Z)_(r+1) <= (rho S/Z)_r * (301/25)(401/400) p_(r+1),

using Z_j/Z_(j-1)>=1/4, the prefix row count >=r+1 and S_(r+1)/S_r<=301/100. Every prefix product of these upper factors with pUpper_n, n=10,...,24, is <13, and the factor at n=25 is <1; p_n decreases thereafter. These exact scalar inequalities are also checked in Lean. Therefore all r>=9 have ratio <13/39=1/3. This establishes the uniform 4/5 debt bound for actual finite-B weights.

## 5. Exact rational certificate and relative integer conductor

After paying the exceptional debt, the finest reserve is >omega_f/(5*4^r). Spread it equally among all nonempty C subset D, using W_D=W_C+(W_D-W_C). Because every merge ratio is <1, omega_f>=omega_(C,D). Thus for each (C,D) the individual reserve is >omega_(C,D)/(5*8^r). Summing over labelled masks D of size r, we get a residual coefficient >epsilon V_(C,r) with

    epsilon=1/(5*8^q),
    V_(C,r)=|w_C e_r(P_C;B)|>=w_C.

The last inequality follows from common sign and at least one labelled mask. No perturbation of full coefficients is needed. All cube maximal refinements have size <=r. Counting tilings, debt paths and reserve-spreading paths gives K<=4m 3^q total cube and single terms, as in the previous theorem.

Reserve gamma w_C W_C sum_(s=|C|)^q H_(s,1) for every nonempty C, with gamma=epsilon/2^(q+2). Its scaled endpoint cost is at most gamma w_C 2^(q+1) <=epsilon V_(C,r)/2, by the binomial identity for e_r(H_(s,1);B). The remaining endpoint and cube coefficients are positive rationals. Multiply by T=N!/L^m and round every cube multiplier down in the integral G=mu_base E basis; round every individual endpoint multiplier down in the U_C basis. Do not separately round the reserve.

The error at formal coordinate U_D H_(s,1) from a rounded term of base C is <=(2B)^q mu_C/mu_D. It vanishes if s<|D|, since the cube's maximal refinement is <=r and H_(r,B) expands in H_(s,1) only for s>=r. For actual weights we have the exact relative bound

    mu_C/(T w_D) = mu_C product_(I in D)(u_I+1)_(k_I)/N!
                   <= mu_C (A+1)_m/N! = mu_C/A! <= 2^(-L).

The first inequality follows by merging the rising factorials (s+1)_u(t+1)_v <= (s+t+1)_(u+v), matching factors in order. The last follows because C is nonempty, so A!/mu_C>=binom(A,L)>=2^L. Hence the total rounding error is strictly smaller than the reserve if K(2B)^q < gamma 2^L. This holds for L>=L0=200m²: taking base-2 logarithms of K(2B)^q/gamma, using K<=4m3^q, B=200m³, gamma^-1=5*2^(4q+2), gives a value < q(15+3log_2 m)+log_2 m+7 <200m² for m>=2 (use log_2 m<=m).

The remainder has integral formal coefficients in the U_D times ordinary y-power basis. The basis H_(s,1) is integral triangular with diagonal one, so its coordinates are integers. The reserve dominates the rounding error and all these coordinates are nonnegative (zero below |D|). Reattach the exact positive empty-base terms, specialize x=y=t, multiply by t. All shifts are <=A since B<=A, and all words have degree N. This proves the theorem without scaling.

## 6. Reproduction and limits

Run python3 ../sims/QuadraticRibbon73.py; it imports only standard-library functions and the earlier exact checker. The 25-category strengthened slack, 88,560 inflated ternary profiles, exact tail products and scalar comparison all pass. Run with --rows 2 3 4 5 6 7 8 9 10 to construct exact finite-B formal cube expansions for equal and highly unbalanced profiles; local replay passed all 18 profiles through ratio 100,000,001, with 16,322 combined records for the largest equal profile. The optional --round 2 3 4 exercises the actual unscaled integer residual, not just rational cone membership, with A=1601,5403,12806 respectively. No huge horizontal word enumeration is needed. These diagnostics are not the proof of arbitrary m.

[Lean scalar checks](../sims/QuadraticRibbon73.lean) pass with trust=0 and warningAsError=true: six axiom-free finite inequalities and the general matching-step inequality with only standard axioms. The analytic integral comparison and tiling bijection are mathematical arguments, not claimed kernel-formalized.

The residual problem is now shorter rows (including zero horizontal steps) and nonribbons. For m fixed, the sufficient row threshold is quadratic, independent of relative lengths. The critical singleton dimer value 1/4 explains why naive finite-B matching perturbation cannot be uniform at fixed L as m grows: for equal a_i=L, the actual adjacent singleton merge weight is strictly >1/4 even at B=infinity. A constant minimum-row theorem therefore needs a different treatment of positive odd intervals or a coupled univariate transport. This is a focused remaining obligation rather than an invitation to repeat fixed-count near-equal LP scans.
