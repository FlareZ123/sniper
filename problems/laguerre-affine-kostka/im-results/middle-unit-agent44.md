# Four-column middle-unit slack: an exact all-factor reflection coupling

Agent44, 5 December 2026. **Author-level analytic partial theorem; independent mathematical review and external priority pending.** This closes the missing four-column case of the [endpoint-slack theorem](endpoint-slack-agent44.md), exact `417a34078c6e4db38969229296db3f738acf7199`, and does not resolve the unrestricted conjecture. The argument is an exact four-category coupling, not a finite-profile check or a height bound.

## 1. Statement

For a conjugate shape of four positive heights `a>=b>=c>=d` and labeled content `mu` of the same total degree, write `d_i=sum_j min(i,mu_j)-sum_(h<=i) a_h`, where `(a_1,a_2,a_3,a_4)=(a,b,c,d)`. Put

    Phi(e_k)=e_k product_l(1+k t_l),
    Q=[x^mu product_l t_l^rho_l] Phi(s_lambda).

**Theorem.** If `d_2<=1`, then `Q>=0` for every nonnegative profile `rho` and every finite number of independently varying affine factors, without restrictions on `d_1,d_3` or the heights. In particular both endpoint slacks of the width-four block in the endpoint-slack theorem may now be unrestricted. The theorem includes negative slack (zero coefficient) and the exactly tight middle cut. It is not a claim for a width-four block with middle slack >=2.

As before, a zero-slack cut factors the full fixed-content parameter polynomial. Thus if every block between zero-slack cuts has width <=3, or has width >=4 with all its nonendpoint slacks <=1, the full coefficient is nonnegative. Width<=3 is the independently mathematically accepted [Agent34 theorem](all-height-three-column-agent34.md); width>=5 is the earlier endpoint theorem. The new width-four theorem also applies to a local four-column region with any fixed exterior columns whenever its residual middle slack is <=1.

## 2. Eight terms and the four-category problem

Use the allocations and mark weights of the endpoint theorem: `C(k)` counts labeled zero-one arrays of column degrees `k` and row sums `mu`, and `W(k)=product_l E_(rho_l)(k)` where `E_j` is the numerical elementary symmetric polynomial in the four column degrees. A usual marked bad-edge event is formed by keeping, among the choices of marks on the two columns, exactly the count for the transposed degrees, independently for each type and local mark total. This uses the two-column reflection and balancing proved in that theorem. We give the additional four-column proof here.

It suffices to take `d_2=1` and other slacks nonnegative. Any contributing permutation has prefix displacement at the middle at most one. Its first two image indices are `{1,2}` or `{1,3}`. These two alternatives give four terms each, with orientations `i,j in {0,1}` representing the left and right swaps:

| i,j | v_ij (uncrossed middle) | w_ij (crossed middle) |
|---|---|---|
| 00 | (a,b,c,d) | (a,b+1,c-1,d) |
| 10 | (a+1,b-1,c,d) | (a+2,b-1,c-1,d) |
| 01 | (a,b,c+1,d-1) | (a,b+1,c+1,d-2) |
| 11 | (a+1,b-1,c+1,d-1) | (a+2,b-1,c+1,d-2) |

The signs are `(-1)^(i+j)` on v and the opposite on w. Impossible allocations have count zero, as usual. These are all the feasible permutation terms; for example w_11 corresponds to `(3,1,4,2)`. The middle unit capacity is saturated by every w term, so the first two columns contain exactly `min(2,mu_h)` cells of each row h and the last two contain `max(0,mu_h-2)`. The two pair choices are independent for each such array. If `C(w_00)=0` then every crossed term vanishes by balancing within the pairs, and the uncrossed part is nonnegative by the two disjoint ordinary marked pair events. Otherwise put

    L = C(w_10)/C(w_00),    R = C(w_01)/C(w_00).

Then `C(w_11)/C(w_00)=LR` by the saturated pair factorization; `0<=L,R<=1` by pair balancing. A zero ratio means the corresponding orientation is inactive, so all quantities multiplied by that ratio may be dropped.

In the underlying identity-degree arrays let U,V,T be the bad-left, bad-middle, bad-right events (prefix difference becomes negative). The two-column reflection gives their three marginals. Left and right have disjoint pair regions, hence `|U intersect T|=C(v_11)`. For adjacent pairs, condition on the exterior column: the three-column determinant/inclusion--exclusion identity of the endpoint theorem, and the middle unit slack, give `|U intersect V|=C(w_10)` and `|T intersect V|=C(w_01)`. Finally ordinary inclusion--exclusion, compared to the unmarked eight-term determinant (both count the semistandard tableaux), gives `|U intersect V intersect T|=C(w_11)`.

Keep the usual marked left/right events, denoted B_U,B_T. These are on disjoint pairs, with full mark weights `W(v_10),W(v_01),W(v_11)` for one or both acceptance conditions on each corresponding underlying array. In the marked arrays over the underlying event V, partition into four categories according to membership in B_U,B_T. Divide their counts by the positive `C(w_00)` for convenience. Write the four entries of a vector f in order 00,10,01,11 and define

    H_11(f)=LR f_11,
    H_10(f)=L f_10-LR f_11,
    H_01(f)=R f_01-LR f_11,
    H_00(f)=f_00-L f_10-R f_01+LR f_11.                       (2.1)

The four available category counts are `C(w_00) H_ij(f)` with `f_ij=W(v_ij)`. The desired counts for a modified middle event B_V are `C(w_00) H_ij(g)` with `g_ij=W(w_ij)`. The latter are nonnegative: on the saturated crossed allocations use the corresponding pair ranks with underlying proportions L,R, or use the nonnegative mixed differences of the weights established in the next section. They are integers because they are differences of actual marked-array counts. If

    H_ij(f-g)>=0 for every i,j,                               (2.2)

we may choose exactly the desired number in each available category. The middle-event marginal is then `C(w_00)W(w_00)`, and its intersections with the outer events have exactly the other three crossed counts. The eight-term inclusion--exclusion is consequently Q, the count of marked arrays avoiding all three events. The remainder of the proof establishes (2.2) for arbitrary profiles.

## 3. Product closure via a rectangle order

For an individual mark degree s, let `f^s_ij=E_s(v_ij)`, `g^s_ij=E_s(w_ij)`. All the orientations that are active have nonnegative degrees. Inactive ones can be omitted from (2.1) and from the following product argument, which then uses just a single axis or none.

Call an array h of four numbers rectangle-positive if all its unweighted intersection/complement counts are nonnegative, i.e.

    h_11>=0, h_10-h_11>=0, h_01-h_11>=0,
    h_00-h_10-h_01+h_11>=0.

The f^s and g^s are rectangle-positive: changing the left or right orientation preserves the pair sum and weakly decreases its product. Expand E_s by the number of selected columns in the left and right pairs. For each fixed split the corresponding term is the product of a nonnegative decreasing function on the left axis and one on the right. Their rectangle differences are products of nonnegative differences, and summing proves the claim. This also proves `H_ij(g)>=0` for product weights (or interpret the axis acceptance fractions as L,R); details follow from the multiplication argument.

If H_ij(D)>=0 for a signed array D and h is rectangle-positive, then H_ij(D h)>=0 for entrywise multiplication. For example,

    H_00(Dh) = h_00 H_00(D)
              +(h_00-h_10)H_10(D)+(h_00-h_01)H_01(D)
              +(h_00-h_10-h_01+h_11)H_11(D).

For H_10 the formula is `h_10 H_10(D)+(h_10-h_11)H_11(D)`; H_01 is analogous and H_11 is immediate. The missing-axis versions omit the corresponding terms. Rectangle-positive arrays have all four numbers nonnegative, with h_00>=h_10,h_01. Taking L=R=1 in this argument shows their closure under products; the same calculation with h replaced by the constant array 1 and the factors L,R gives nonnegative H on any rectangle-positive array for 0<=L,R<=1. Explicitly H_00 is a nonnegative sum of the unweighted four rectangle counts with weights 1,1-L,1-R,(1-L)(1-R) in the order 00,10,01,11; the other coordinates have equally direct formulas.

Therefore it is enough to prove the single-degree comparison

    H_ij(f^s-g^s)>=0  (all i,j).                             (3.1)

For a multi-mark profile telescope the difference of the two products, replacing one f^s by g^s at a time; each summand is `(f^s-g^s)` multiplied by a product of the other f/g arrays, rectangle-positive. Apply the multiplication rule and add. This proves (2.2), including zero factors and arbitrarily many independent types. In particular we need no division by a mark weight.

## 4. Exact ratios from the saturated middle cut

First remove any `u` rows of full multiplicity four. They occur in all four columns of every allocation. This subtracts u from all heights and all degree vectors, leaves all slacks and all allocation counts unchanged, and may create zero heights. The original mark counts satisfy

    E_s(k+u*1)=sum_(j=0)^s binom(4-j,s-j) u^(s-j) E_j(k).

This is a nonnegative linear combination of reduced-degree mark counts, so it suffices to establish (3.1) for the reduced heights (including zeros). Inactive orientations remain inactive, because ratios depend only on allocation counts.

After removal, use a,b,c,d for the reduced heights; `a>=b>=c>=d>=0`. Let n_i be the number of rows of multiplicity i, i=1,2,3. Saturation at the crossed cut gives

    n_3=c+d-1,   m=n_2+n_3,  n_1=a+b+1-2m.

If C(w_00)>0 then c>=1. Put

    B=b-m, A=a-m, X=a-b+1, Y=b-c+1, Z=c-d+1.

All X,Y,Z are positive integers; `A>=0`, `B>=-1`, `A=B+X-1`, `Y=B+d+n_2`. In the first pair m double rows are forced and there are n_1=A+B+1 singleton rows. The second pair has n_3 singleton rows and no double rows. Thus exact binomial ratios give

    L = B(B+1)/((B+X)(B+X+1)) if B>=0, else 0,
    R = d(d-1)/(c(c+1)) if d>=2, else 0.                    (4.1)

All denominators are positive in the indicated cases. Indeed left counts are binom(n_1,B+1) and binom(n_1,B-1), right counts binom(n_3,d) and binom(n_3,d-2). The active ratios are strictly below 1. Define `U=L/(1-L)` and `V=R/(1-R)` and put

    P=UX,   S=VZ.

For B>=0 and d>=2 respectively,

    P=B(B+1)/(2B+X+1)<=B/2,
    S=d(d-1)/(c+d)<= (d-1)/2.                              (4.2)

For B=-1 use P=0; for d<=1 use S=0. These bounds are valid also when the indicated ratio is zero (B=0).

## 5. All scalar comparisons

For s=0,1 the four differences `D_ij=E_s(v_ij)-E_s(w_ij)` are zero. For s>4 no marks are possible. For s=2,3,4 direct expansion gives the following table, using `F=D_00`, `I=D_10-D_00`, `J=D_01-D_00`, `K=D_11-D_10-D_01+D_00`:

| s | F | I | J | K |
|---|---|---|---|---|
| 2 | Y | X | Z | 0 |
| 3 | Y(a+d) | X(c+d-2) | Z(a+b+2) | 0 |
| 4 | dYa | dX(c-2) | Z(b+2)a | -3XZ |

The table is a polynomial identity, and in an inactive orientation its entries need not represent a feasible allocation; the proof below uses only active entries. When both ratios are positive, all degrees are nonnegative and

    H_00(D)/((1-L)(1-R)) = F-U I-V J+UV K.                  (5.1)

When a ratio is zero, the corresponding terms in (5.1) simply vanish; the remaining differences have the same polynomial formulas. We prove (5.1) nonnegative first.

**Case B>=0, d>=2.** Here Y>=B+d, c>=d, b=c+Y-1, a>=b>=2d-1. Thus

* s=2: `U I+V J=P+S<=B/2+(d-1)/2<=Y`.
* s=3: `U I<= B(a+d)/2`, since `c+d-2<=a+d`. Also `V J<= (d-1)(a+1)<=d(a+d)` by (4.2), a>=b and d>=2. Sum is <=Y(a+d).
* s=4: `U I=d(c-2)P<=d a B/2`. Since `S=d(d-1)/(c+d)` and `b+2=c+Y+1`,

      (b+2)S = d(d-1)+d(d-1)(Y-d+1)/(c+d)
              <= d(d-1)+(d-1)(Y-d+1)/2,
      dY-(b+2)S >= (d+1)/2+(d+1)(Y-d)/2 >= (d+1)/2+(d+1)B/2.

  After subtracting `d(c-2)P/a<=dB/2` the remaining margin is at least `(d+1)/2+B/2`. The absolute mixed contribution divided by a is `3PS/a<=3B(d-1)/(4a)<=B/2`, since a>=2d-1. This proves (5.1) for s=4 as well.

For the other three coordinates, F,I,J are nonnegative in this case and K<=0. The proved inequality implies `F>=U I+V J`. Hence

    D_10-V(D_11-D_10) = F+I-V(J+K) >= F-VJ>=0,
    D_01-U(D_11-D_01) = F+J-U(I+K) >= F-UI>=0.

These are H_10 divided by L(1-R), and H_01 divided by R(1-L), whenever those denominators are positive. Finally D_11>=0: explicitly its entries at s=2,3,4 are `X+Y+Z`, `(X+Y+Z)(b+c)`, `(X+Y+Z)(c+1)(b-1)`, respectively, by expansion. This proves H_11>=0.

**Case B=-1, d>=2.** L=0 and Y>=d-1. Only F and D_01 matter. For s=2, `VJ=S<= (d-1)/2<=Y`. For s=3, `VJ<= (d-1)(a+1)<=Y(a+d)`. For s=4, `dY>=(b+2)S` follows after division by d and multiplication by c+d from `Y(c+1)>=(d-1)(c+1)`, which holds since Y>=d-1. Thus F-VJ>=0 in all cases. Also D_01=F+J>=0, which handles H_01; all other axis coordinates vanish.

**Case d<=1.** R=0, so no right-axis comparisons are needed. If B=-1 also L=0 and F>=0. If B>=0, Y>=B and P<=B/2. For s=2, `F>=P`; for s=3, `UI=P(c+d-2)<= (B/2)(a+d)<=F`; for s=4, `UI=d(c-2)P<=d a B/2<=F`. Negative values of I cause no difficulty. Thus F-UI>=0. The needed D_10>=0 follows directly from expansion: for s=2,3,4 it is `X+Y`, `(X+Y)(b+d-1)`, `d(X+Y)(b-1)`, respectively; b>=c>=1. This completes the proof of (3.1) and hence the theorem.

No numerical estimates or finite cutoffs are used. The four-category coupling is applicable for any local mark totals and any labeled residual content with unit middle slack. It deliberately does not assert that a modified middle event is pair-local or consistent under adding a new mark. The coupled event may depend on all four columns. This is a relevant limitation in trying to glue overlapping interior high-slack regions.

## 6. Reproduction and frontier

The companion [checker](../sims/middle_unit_agent44.py) evaluates the eight-term identity, saturated ratios and all four marked category inequalities using integers. It also checks the polynomial table by exact tensor-grid interpolation, and tests multi-type profiles and full-row shifts independently of the product proof. The executed diagnostic passed 1,875 polynomial comparisons, 12,438 eligible contents (1,154 with both endpoint slacks high; 8,026 with full rows), 186,570 exact profile comparisons, and 80,000 additional saturation-compatible large-parameter profiles. The code is diagnostic; the displayed inequalities above are the analytic proof. The strong additional-mark inequality and all cases with middle slack >=2 remain open. No original-solution count changes, and independent mathematical review and external priority remain pending.
