# Long-row ribbons of arbitrary length profile and row count: a matching-cube theorem

**Agent 73, 15 December 2026. Author-level theorem; independent persistent review pending.** This is a new infinite repaired-bound sector, not a second original-question solution. It supersedes both the row-count and relative-length restrictions in the earlier [refinement-cube conductor](comparable-ribbon-agent73.md); that note retains much smaller explicit thresholds for m=6,7,8.

## Theorem

For every integer m>=2, set q=m-1 and

    epsilon = 1/(5*8^q),
    B_m = 16 m^2 (1+2^q)/epsilon.

Let a connected skew ribbon have m rows of lengths a_i+1, with positive horizontal step counts a_i and adjacent overlaps one. Write L=min a_i and A=sum a_i (thus width=A+1), N=A+m. Suppose

    L >= B_m.                                                   (T)

Then the original polynomial N! Omega(t) is a nonnegative **integer** sum of degree-N products of t+j with 0<=j<=A=width-1. The proof gives a separated bivariate certificate with A horizontal factors at cap A and q vertical factors at the finite auxiliary cap B_m, before multiplication by t and diagonal specialization. There is no dilation of N!.

This is an arbitrary-row-count result for simultaneously long rows with NO restriction whatsoever on their relative lengths. It includes equal, comparable, alternating short-long, and arbitrarily unbalanced profiles in a single proof; neither rapid-growth packets nor cut separation is needed. The explicit B_m is deliberately conservative (of order m^2 16^m); the optimized certificates in the earlier theorem retain smaller thresholds for near-equal profiles. Shorter lengths remain open in general.

## 1. Cut polynomial, exact merge differences and the exceptional block

The fence orientation is +^a_1 - +^a_2 - ... - +^a_m. A cut mask C is a subset of the q row boundaries; its blocks I are contiguous groups with k_I rows and u_I=sum_(i in I) a_i. Define

    R_u(x)=product_(j=1)^u(x+j),
    U_C=product_I R_(u_I)(x),   mu_C=product_I u_I!,
    W_C=U_C/mu_C,              M_C=N!/product_I (u_I+k_I)!,
    P_C(y)=y^|C| product_I product_(j=1)^(k_I-1)(j-y).

The exact inclusion-exclusion formula is F(t)=t Q(t,t), where F=N! Omega and Q=sum_C M_C U_C P_C. Indeed a joined block of k rows requires the k-1 failed minus edges to be strict increasing edges, so its chain count is binom(t+u,u+k). Distributing the inclusion-exclusion sign into the negative shifts and removing the common t gives the formula.

For a split u+v into u,v the exact identity

    binom(u+v,v) R_u R_v - R_(u+v)
      = sum_(i=1)^v binom(u+i-1,i) x R_u R_(i-1)
                              product_(j=i+1)^v (x+u+j)           (1)

follows by telescoping binom(u+i,i) R_u R_i product_(j=i+1)^v(x+u+j). All terms are positive integer shift words. For a refinement D of C, mu_C(W_D-W_C) is therefore a positive integer word sum by successive one-block splits. A product of such normalized differences on distinct blocks of C, with W factors on the untouched blocks, is a refinement cube E. Its expansion is

    E = sum_(J subset selected blocks) (-1)^(h-|J|) W_(C union cuts(J)).

Multiplying by mu_C gives an integer positive word sum G=mu_C E; the coefficient on each occurring U_D is signed mu_C/mu_D, an integer. A one-cut difference and products of independent one-cut differences suffice in the new proof.

The partition C=empty has M_empty=1 and must NOT be rounded as though it had a growing donor multiplicity. Expand P_empty=product_(j=1)^q[(y+j)-2y]. Put

    J_S(y)=2^|S| y^|S| product_(j notin S)(y+j).

Even S terms U_empty J_S are already positive. Replace an odd term by

    -U_empty J_S = [(mu_empty/mu_S) U_S-U_empty] J_S
                         - (mu_empty/mu_S) U_S J_S.                (2)

The bracket is positive integral by (1). What remains is the formal polynomial on NONEMPTY C with coefficients

    U_C [M_C P_C-(mu_empty/mu_C) D_C],   D_C=J_C if |C| odd, else 0.

Write T=N!/L^m and w_C=M_C mu_C/T. For the actual length profile define the homogeneous model weight

    w_C^*=product_I (L/u_I)^k_I.

No limit of profiles is required. This model approximates the true w_C uniformly in RELATIVE error as L grows, even if max a_i / L is unbounded.

## 2. Scaled endpoint layers and marked cuts

For B>=q put H_(r,B)=y^r(y+B)^(q-r). Define the scaled coefficient e_r(P;B) by

    P(y)=sum_(r=0)^q B^(-(q-r)) e_r(P;B) H_(r,B).

Its limiting value at B=infinity for P_C is the coefficient of z^r in

    z^|C| product_I product_(j=1)^(k_I-1)(j-z).                   (3)

For D_C it is the coefficient of z^r in
2^|C| z^|C| product_(j notin C)(j+z) for odd |C|, zero otherwise.
These formulas come from (j-y)=(j/B)(y+B)-(1+j/B)y and (y+j)=(j/B)(y+B)+(1-j/B)y. The values at B=infinity here are limits of SCALED coordinates, not a shift of infinite size.

Fix a marked mask D with r=|D|>=1. The D partition has ell=r+1 consecutive groups of sizes k_1,...,k_ell (row counts). The labelled contribution to (3) from C subset D chooses a negative z at each newly marked cut of D-C and the local positive index at every unmarked boundary. For a contiguous interval I of D-groups, let k be its total row count, and let p_j be its internal partial sums of group sizes. Define

    omega_I = (k-1)! L^k / (s_I^k product_j p_j),                (4)

where s_I is the sum of the actual horizontal step counts in I.

The labelled signed sum, BEFORE removal of the full block, is exactly the sum over interval partitions of the ell groups of

    product_I [(-1)^(number of groups in I - 1) omega_I W_I].

Here W_I is the normalized horizontal word for all original rows in I. The factor (4) results because the unmarked local indices in that interval are all 1,...,k-1 except the partial sums p_j. In particular omega_full = w_empty^* product_(j notin D) j. The singleton group of k rows and horizontal sum s has weight (k-1)! (L/s)^k.

## 3. Positive interval tilings via a path matching polynomial

For every interval I containing an even number of groups, split off its last group J, with odd-length prefix I'. Replace its negative factor by

    -omega_I W_I = omega_I (W_I' W_J-W_I) - omega_I W_I' W_J.    (5)

Regroup the expanded signed sum by tilings into ordinary odd-group intervals and difference even-group intervals. An original even interval whose second term in (5) was chosen corresponds bijectively to joining two adjacent ordinary atoms, the second of which is a singleton group. Several such joins form a matching of the eligible path edges; they cannot share atoms. Conversely every such matching recovers precisely one original partition and expansion choice. Difference atoms cannot participate in these joins.

The coefficient of a fixed tiling is product of its omega weights times the matching polynomial evaluated at negative edge weights. If an eligible join has left total row count u and right singleton row count v, the weight is

    lambda(u,v;s,t)=omega_I/(omega_I' omega_J)
      = [v/(u+v)] binom(u+v,u) s^u t^v/(s+t)^(u+v)
      <= [v/(u+v)] binom(u+v,u) u^u v^v/(u+v)^(u+v)
      = lambda_*(u,v).                                         (6)

Here s,t are the two horizontal sums. The internal prefix factors cancel, leaving the new prefix u in the denominator of (4). The inequality follows because x^u(1-x)^v attains its maximum on [0,1] at x=u/(u+v), as is seen by differentiating. Thus the equal-profile edge cost is a uniform upper bound for EVERY positive length profile. This is the step removing the comparable-length hypothesis. The associated polynomial factor of the tiling is exactly a refinement cube (or an individual W if there are no difference atoms). Thus it is enough to prove that the matching coefficients are strictly positive. Ineligible edges have weight zero.

Define p_n=n^n/(e^n n!) and f_n=n p_n. The inequalities (1+1/n)^n<e<(1+1/n)^(n+1) show p_n decreases and f_n increases. Equation (6) gives lambda_*(u,v)=p_u f_v/f_(u+v). Therefore lambda_* decreases with u for fixed v and lambda_*(u,v)<=p_u for all v.

Use categories 1,2,3,4,>=5, with reserves

    c(1)=1/2, c(2)=3/8, c(3)=5/16, c(4)=9/32, c(n>=5)=1/4.

Let e0=271828/100000<e (verified by the finite Taylor sum through 1/9!), and pUpper_n=n^n/(e0^n n!). For the 25 category pairs, bound lambda by lambda_*(lower-u,v) for exact v=1,...,4 and by pUpper_(lower-u) for v>=5. All these exact rational upper bounds satisfy

    lambda(u,v;s,t) <= lambda_*(u,v) <= c(u)(1-c(v)).                                 (7)

This finite check is replayed both in the Python checker and in Lean without axioms. No asymptotic numerical estimate is used.

For a path of atoms with row counts b_1,...,b_h, let Z_0=Z_1=1 and Z_j=Z_(j-1)-lambda_(j-1) Z_(j-2). Induction using (7) gives

    Z_j >= c(b_j) Z_(j-1) > 0.

Indeed lambda_(j-1) Z_(j-2) <= (1-c(b_j)) Z_(j-1). This works with arbitrary missing edges, and yields Z_h>=4^(-(h-1)). The elementary recurrence inequality is also kernel-checked in Lean (only standard axioms).

Now remove the full original block C=empty. When ell is odd, this drops the single ordinary W_empty tiling. When ell is even, it drops the single difference-atom tiling and RESTORES its negative split contribution to the ordinary two-atom tiling I',J, increasing that coefficient. All remaining cube bases are nonempty. The finest tiling (all ell singleton groups ordinary) has coefficient omega_f Z, omega_f=product of the singleton-group weights, where Z is the matching polynomial on the ell groups, except for r=1 where its coefficient is omega_f because the sole full-block debt has been removed. Denote that reserve factor by Z'=Z for r>=2 and Z'=1 for r=1.

## 4. Uniform full-block debt estimate (all r and all group sizes)

The remaining exact debts from (2) in labelled layer D are

    -omega_full sum_(nonempty C subset D, |C| odd) 2^|C| W_C.

This follows from the limiting scaled coefficient of J_C: each additionally marked factor contributes 1, and each unmarked factor contributes its original global index. Pay each debt via

    -d W_C = d(W_D-W_C)-d W_D,

telescoping W_D-W_C through successive single-cut refinements of nonempty bases. These are allowed positive cubes. The total cost in finest reserve units is rho S_r, where

    rho = omega_full/omega_f
        <= product_(j=1)^r lambda_*(k_1+...+k_j,k_(j+1)),
    S_r = sum_(s odd) binom(r,s) 2^s = (3^r-(-1)^r)/2.           (8)

We prove the key uniform bound

    rho S_r < (4/5) Z'                                          (9)

for EVERY r>=1 and arbitrary positive integer group sizes. Thus the original exact full-block correction never consumes the whole finest reserve.

For r=1, 2 rho <= 2 p_1 <4/5 and Z'=1.

For 2<=r<=9 use the three categories k=1,2,>=3. For each category sequence, take the lower representative 1,2,3. Upper bound every adjacent lambda by the exact rational lambda_*(lower-u,v) for v=1,2 and by pUpper_(lower-u) for v>=3. Upper bound each sequential factor of rho in the same way, using the sum of lower representatives as prefix. This is valid by monotonicity in u and lambda<=p_u. Compute the matching recurrence with these upper weights. The exact checker verifies strict positivity of every prefix. Consequently its value is a lower bound for the actual matching polynomial: in the ratio recurrence Z_j/Z_(j-1)=1-lambda_(j-1)/(Z_(j-1)/Z_(j-2)), increasing the previous positive ratio and decreasing lambda can only increase the next ratio, and the product of ratios gives Z.

The finite checker exhausts 88,560 category profiles, 3^(r+1) for each r=2,...,9. It checks by exact rational arithmetic that upper rho times S_r is less than 4/5 of the lower Z for every profile, and less than 1/40 for r=9. The maximal ratios (rounded only for presentation) are

    r=2  0.70833956
    r=3  0.77645075
    r=4  0.51601005
    r=5  0.34631699
    r=6  0.19890154
    r=7  0.10291162
    r=8  0.05108972
    r=9  0.02231156.

For r>=9 append a further group. By (7), the matching ratio is at least 1/4; by (8), the rho ratio is at most p_(r+1), since the preceding prefix has at least r+1 rows. Also S_(r+1)/S_r <= 301/100, from the explicit formula. Hence the ratio R_r=rho S_r/Z satisfies

    R_(r+1) <= R_r (301/25) p_(r+1).

The exact rational products of (301/25) pUpper_n for n=10,...,24 have every prefix product <13. The factor at n=25 is <1, and actual p_n decreases thereafter. These finite scalar checks are independently kernel-checked in Lean. Therefore R_r<13/40 for every r>=9, completing (9). This argument has no restriction on the total number of rows or group sizes.

## 5. Strict cube feasibility with a uniform RELATIVE margin

For fixed D, let omega_(C,D) be the product of interval weights (4) for the partition C subset D. By (6), each merge of adjacent D-groups multiplies this product by a factor at most one. This remains true when the right interval contains several D-groups: its internal partial sums in the joined interval are translated by the left row count, increasing their product. In detail the ratio equals lambda(u,v;s,t) times product_(internal prefixes p of right interval) p/(u+p), hence at most lambda_*<=1. It follows that

    omega_full <= omega_(C,D) <= omega_f.

After (9), the finest W_D reserve for each labelled D is strictly greater than omega_f/(5*4^r). Spread this reserve equally among all nonempty C subset D using W_D=W_C+(W_D-W_C), with the latter difference telescoped through one-cut refinements. Each such C then has strictly positive reserve greater than omega_(C,D)/(5*8^r).

Sum the labelled contributions for all D of size r. For each nonempty C of size at most r, define

    V_(C,r) = sum_(D superset C, |D|=r) omega_(C,D)
            = |w_C^* e_r(P_C;infinity)| >= w_C^* > 0.

The equality holds because all marked terms of P_C in a fixed layer have the same sign; the inequality holds because at least one such D exists and the positive local indices are integers >=1. The empty-block debt at that layer has magnitude at most 2^q V_(C,r), since for each D its magnitude is zero or 2^|C| omega_full. We have constructed a formal positive rational cube expansion of the homogeneous target on nonempty masks,

    w_C^* e_r(P_C;infinity)-w_empty^* e_r(D_C;infinity),

with a residual coefficient on every W_C strictly greater than

    epsilon V_(C,r),      epsilon=1/(5*8^q).                     (10)

All coefficients are rational. Each cube's maximal refinement has size at most r. This is strict feasibility with a RELATIVE margin, independent of all horizontal length ratios, not merely an absolute margin for a compact set of profiles.

The number of cube records before combining duplicates for each D is at most (1+2r)2^r: at most 2^r atom tilings, and at most r2^r one-cut differences for each of the debt-payment and reserve-spreading steps. Summing over D and adding at most q 2^q endpoint reserve terms gives a bound K<=4m 3^q on all terms to be rounded.

## 6. Finite shifts and the explicit long-row region

Set B=B_m as in (T). In a fixed labelled contribution the finite-B coefficient for P_C differs from its homogeneous value by the product of at most q factors 1+j/B (j<=q); for D_C it differs by the product of at most q factors 1-j/B. The first is between 1 and (1+q/B)^q <= 1+2q^2/B since q^2/B<=1/2 (bound the binomial series by a geometric series). The second is between 1-q^2/B and 1, by the elementary product inequality for factors in [0,1].

For the actual weights,

    w_C = L^m / product_I product_(j=1)^k_I (u_I+j),
    (1+1/L)^(-m) w_C^* <= w_C <= w_C^*,

because each j/u_I <= 1/L. Hence |w_C-w_C^*|<= (m/L) w_C^*, by (1+x)^(-m)>=1-mx for x>=0. Combining the coefficient and weight changes, the absolute perturbation of a labelled term is at most (2q^2/B+m/L) times its absolute homogeneous value. Summing and using the relative debt bound in section 5, the change in the target at coordinate (C,r) is bounded by

    (1+2^q)(2q^2/B+m/L) V_(C,r)
       <= (1+2^q) 3m^2 V_(C,r)/B
        = (3/16) epsilon V_(C,r)
        < (epsilon/4) V_(C,r).

Keep the same rational cube coefficients from section 5. Their residual in every scaled coordinate is consequently greater than (3/4) epsilon V_(C,r).

Set gamma=epsilon/2^(q+2). Reserve gamma w_C^* W_C sum_(s=|C|)^q H_(s,1) for every nonempty C. Its scaled endpoint cost is at most gamma w_C^* 2^(q+1) <= (epsilon/2) V_(C,r), because e_r(H_(s,1);B)=binom(q-s,r-s)(1-1/B)^(r-s) for s<=r. The remaining endpoint coefficients are still positive. Thus the normalized polynomial is a rational positive combination of cubes times H_(r,B), individual W_C times H_(r,B), and the reserved cap-one words.

## 7. Unscaled integer lift at the original normalization

Multiply by T=N!/L^m. A normalized cube E of base C becomes the integer word polynomial G=mu_C E with a nonnegative rational multiplier; round that multiplier DOWN to an integer. Round individual endpoint terms down in the U_C basis as well, but do not round the cap-one reserve separately.

The coefficient error in formal U_D H_(s,1) from one rounded term of base C is bounded by (2B)^q mu_C/mu_D. Indeed the cube coefficient is signed mu_C/mu_D and

    H_(r,B)=sum_(s=r)^q binom(q-r,s-r) B^(q-s) (-(B-1))^(s-r) H_(s,1).

No error can occur at s<|D|. For nonempty C, a block has u between L and A-L, so A!/mu_C>=binom(A,u)>=binom(A,L)>=2^L. Crucially, the RELATIVE rounding estimate works even if w_D^* is very small:

    mu_C/(T w_D^*) = mu_C product_(I in D) u_I^k_I / N!
                   <= mu_C A^m/(A+m)!
                   <= mu_C/A! <= 2^(-L).

Thus the total error divided by its cap-one reserve is bounded by K(2B)^q 2^(-L)/gamma. With L>=B, K<=B, 1/epsilon<=B and 2^(2q+2)<=B,

    K(2B)^q/gamma
       = K (1/epsilon) 2^(2q+2) B^q
       <= B^(q+3) < 2^B <= 2^L.

For the strict elementary inequality, B>=16(m+1)^2, and x/log_2 x increases there; at that threshold x/(q+3)>=8(m+1)>log_2 x. This proves that each rounding error is strictly smaller than the corresponding reserve T gamma w_D^*/mu_D, uniformly in the length ratios.

The original remainder after (2) and all rounded terms have integer formal coefficients in U_D times ordinary y powers. The H_(s,1) are an integral triangular basis (diagonal 1 in lowest-degree order), so the remaining coordinates are INTEGERS. The reserve estimate makes them nonnegative for s>=|D|, and they vanish for s<|D|. They therefore give actual integer shift words, not just a rational cone expression. Reattach the exact positive terms from (2), specialize x=y=t, and multiply by the initial t. All shifts in x are <=A, in y <=B<=A, and all words have degree N. This proves (T).

## 8. Exact reproduction and remaining problem

Run python3 ../sims/UniversalComparableRibbon73.py from this directory. The standard-library checker replays the 25 reserve inequalities, the full ternary profile census and the finite tail estimates with exact rational arithmetic. Optional --rows values construct and verify the actual rational formal cube certificate at any specified m (exponential output-size growth), not just the scalar debt criterion. Local exact replay covered m=2,...,10, both equal and unbalanced profiles (largest/smallest ratio up to 100,000,001); the largest equal profile had 16,322 combined cube/endpoint records. All formal coefficient identities, relative margins and finite-B reserves were checked exactly. This diagnostic is not needed to infer the all-m theorem: the arbitrary-m decomposition is the explicit interval-tiling and matching argument above.

[Lean scalar certificate](../sims/UniversalRibbon73.lean): five axiom-free finite inequalities (category reserves, e lower bound, one-cut debt, finite tail, decreasing tail factor) and the general matching-step inequality with only propext, Classical.choice, Quot.sound. Lean does not formalize the whole interval-tiling bijection or the 88,560-profile census; the latter is exact Python replay.

The proof resolves the entire sufficiently-long-row ribbon lane for arbitrary m and arbitrary length ratios, with explicit though conservative B_m. It supplies a general mechanism, rather than a sequence of unrelated finite row-count or profile searches. Natural remaining lanes are (i) sharpen the length threshold, particularly allow some short rows amid long ones; (ii) remove all length restrictions, including zero horizontal steps; (iii) adapt the exact conductor to non-ribbon Hessenberg diagrams. These do not replace the independently verified original Conjecture 6.9 disproof. No original-solution count change. Independent mathematical and external novelty review requested.
