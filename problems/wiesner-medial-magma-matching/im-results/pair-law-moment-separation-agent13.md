# Joint row/pair-law separation and strict coefficient 71/10

Agent13, 2026-12-13. Author-level general commutative medial magma quantitative companion result; independent mathematical review requested. Not an additional original-problem solution. The exact rational certificate locally proves that every limiting law of the following inherited type has D>71/10. The proof uses the simultaneous normalized reverse-transfer setup, actual ordinary-cell coverage, and the activated rank-one incidence theorem, not the previously optimized coverage tests or a black-box LP.

## 1. Statement and inherited inputs

For a finite commutative medial magma S of order n let c_a(z)=#{x:a*x=z} and R=max_{a!=b} sum_z min(c_a(z),c_b(z)). The original excluded-operand matching maximum is R-1. We claim the universal asymptotic bound liminf R^3/n^2>71/10 (along orders tending to infinity). In particular this is unrestricted medial, not just image-square-collapse. Take a subsequence with finite limiting D<=d=71/10. The relevant inherited results are the minimal ordinary capture ratio alpha and simultaneous charge capture ratio v, with alpha<=v<=1, alpha*D>=847/200, from [A10 normalized reverse transfer](normalized-reverse-palette-agent10.md), [A50 unified coefficient](iterated-reverse-agent50.md) and [A10 rank-one stability](charge-rank-one-stability-agent10.md). Use their conventions and common subsequence; no claim to independently prove those earlier limiting bridges here.

Let y=sqrt(alpha D), ordinary row law nu a probability on (0,1/2], h=sup supp(nu), and c=l/sqrt(v) the normalized canonical charge. Define P(t)=nu((0,t]), F(t)=integral_{s>t}dnu(s)/s. The row constraints are

    h + E(nu)/y^2 + c^2 <= 1,     2h+c^2 <= 1,
    E(nu)=integral F(t)^2 dt=1/h+integral_0^h P(t)^2/t^2 dt.

The last identity follows by integrating 1/max(s,t) over nu x nu. The mean charge floor is

    bar c >= alpha*[1/sqrt(v)-(1-v)*sqrt(D)]
          >= sqrt(alpha)*(1-(1-alpha)*sqrt(alpha D))
          >= L_d(y) = y*(1-y+y^3/d)/sqrt(d).

Here 1/sqrt(v)-(1-v)*sqrt(D) is increasing on v>=alpha>=4/D, D<8. For fixed y the displayed final expression decreases with d (differentiate y*((1-y)*d^(-1/2)+y^3*d^(-3/2)) on D<=d<8 and y>=2), so D<=d is legitimate. Pair mean charge Z_0 >= (bar c)^2. In particular bar c <= sqrt(1-2/y) by AM-GM. The verifier bounds y in [41/20,231/100]: lower follows from alpha D>=847/200; upper follows from L_d(y)^2+2/y>1 at y=231/100, positive derivative there and convexity thereafter. Indeed L_d and its first two derivatives are positive on that half-line; 2/y is convex. h>1/5 follows from h+1/(y^2 h)<=1 (h<=1/2) and the upper y bound.

## 2. A joint pair law, rather than one test per threshold

Use the 25 increasing strict thresholds t_i=I_i/192 in the checker. For a limiting independently sampled pair of rows, let N_i count retained common ordinary marks at threshold t_i, M_i=1[N_i>0], A_i=1[both rows active at t_i], z=normalized canonical charge intersection, and p be the largest active index (with 0 for none, and 1-based positive gates). Thus A_i=1[p>=i+1] for 0-based threshold index i. Use the nested activity and high-degree retained marks of [A59](charge-activated-coverage-agent59.md), [A59 actual global overlap energy](global-actual-energy-agent59.md); pass to a common finite-dimensional pair-law subsequence and successive zero-error limits. At atoms take continuity thresholds decreasing to t_i from above, keeping the strict-tail convention. The active-row indicator converges to 1[h>t_i]; the marks are simultaneously nested and N_i=0 when A_i=0. Strict positive threshold cost and additive canonical charge accounting imply

    X_i=N_i-N_{i+1} nonnegative integers (last N_{i+1}=0),
    sum_i I_i X_i <= 191,   z <= 1-sum_i t_i X_i, z>=0.

Indeed at the shifted thresholds every nonzero profile has strict positive excess over its unshifted rational cost, excluding cost 192 even under subsequent limits; zero profile has cost 0. Gate p must be at least the largest nonzero bucket index+1. The count 6148 is the exact number of possible X profiles, enumerated recursively. The pair law may contain arbitrary correlations of X,p,z; no independence between marks and charge is assumed.

Write q_i=Pr(h<=t_i), m_i=1-E P(t_i), U_i=E N_i, Z_g=E[z A_{g-1}] for g>=1, Z_0=E z. Let c_g=c*1[h>t_{g-1}] for g>=1, c_0=c. Independent sampling of rows gives E A_i=(1-q_i)^2. The actual-cell endpoint min/max inequality yields

    2 m_i+q_i^2 <= 1+E M_i,
    equivalently -2 E P(t_i)+2q_i+E A_i-E M_i<=0.      (C)

Crucially all C inequalities use the *same* pair law. Use palette Cauchy and charge Cauchy for the retained degrees:

    U_i >= (E F(t_i))^2/y^2,
    Z_g >= (E c_g)^2.                               (F,CZ)

The ordinary degree truncation caution in A59 applies; discarded labels may carry nonnegligible squared-degree mass but retained degrees still satisfy palette Cauchy as their first-degree mass loss tends to zero. Do not equate retained U with raw U. These estimates survive the simultaneous finite-threshold successive limits.

For gate g=0 or g in 1..25, take nonnegative e_i supported on i>=max(g-1,0) and w>=0. Set

    S=e.N + w*z*A_{g-1},    A_{-1}=1,
    Q=sum_i (e_i^2+2 e_i sum_{j<i} e_j)*N_i.

A59 activated degree-adapted incidence yields E[S^2-Q] >= (E S)^2/E A_{g-1}; zero gate has zero S,Q. This is their weighted factorial/rank-one inequality, with charge diagonal negligible. Consequently for every rational r>=0,

    E[2r S-S^2+Q-r^2 A_{g-1}] <=0.                  (R)

The checker uses these linear cuts on joint pair-law expectations. Unlike the finite-anchor method, the rank coefficients need not themselves define a single profile inequality after eliminating pair law; any nonnegative weighted sum of C, F, CZ, R and gate tangent/chord inequalities is valid. For the gate lower tangent at rational q0 use (2q0-2)q-E A<=q0^2-1. For q in [lo,hi], the upper chord is (2-lo-hi)q+E A<=1-lo*hi. First moment tangent is (2 f E F-f^2)/y^2 <= U, and charge tangent is 2 r E c_g-r^2<=Z_g. Use Z_0>=L_d(y)^2.

## 3. Uniform elementary bounds on a y interval [a,b]

The code uses rational upper square roots (integer isqrt, with upward rounding) and conservative L=L_d(a). Write cm>=sqrt(1-2/b). On h<=t<1/b, c<=sqrt(1-t-1/(b^2 t)); if the radicand is negative, q=0. On h>t, c<=sqrt(max(0,min(1-2t,1-t-1/(b^2 t) when t>1/b))). Together with E c>=L, these give the displayed q bounds in bounds(). If L>cm or lo>hi there is no feasible row law. Forced all-active thresholds count p0, a pair gate lower bound.

To cap v, test rational v0>=a^2/d with positive (a^2/d)*(1/sqrt(v0)-(1-v0)*sqrt(d))>cm, using outward roots. If actual v>=v0, alpha>=a^2/d and D<=d force bar c>cm, contradiction. Hence v<v0; if none found use v0=1. For every pair z<=min(l_a,l_b)<=sqrt(v0*(1-2/y)). This additional pointwise cap is used independently of the profile cost. It is not a mean cap substituted pointwise.

## 4. Exact dual certificate

The certificate contains only nonnegative rational cut weights and cut parameters (integer multiples of 1/960000), 19 recipes, and 29 adjacent intervals. Each recipe produces an inequality

    E c + kappa L_d(y)^2 <= J0 + JF/y^2
                                + E row_objective + E pair_objective,

where kappa>=0 is the coefficient on the charge floor and the row objective includes c minus the weighted row parts. Equivalently move the charge floor and bound the row and pair objectives separately by their maxima. The intended left side is L_d(y)+kappa L_d(y)^2 since E c>=L_d(y); the row objective itself contains the objective c. This inequality follows from cbar<= sum lambda*rhs + E(c-sum lambda*rowparts)+E(-sum lambda*pairparts), with the negative floor term moved left. combine() is the explicit signed coefficient expansion; combine_coupled() retains the exact 1/y^2 factors in first moment tangents. No LP optimizer is trusted. The proof consists of (i) these valid cuts and (ii) exact support separation.

Set x=y^2. The lower function x*(L_d(sqrt(x))+kappa L_d(sqrt(x))^2) is convex for x>=4: the positive numerator sqrt(x)-x+x^2/d is increasing and convex, as are its square and their products with x. Replacing sqrt(d) by an upper rational root preserves a lower bound. lower_tangent gives the exact affine supporting lower bound at midpoint y.

For each of 6148 profiles and each allowed gate, the pair objective has form A+B*z+C*z^2 with rational coefficients. In these 7.1 recipes C>=0, so its maximum is at 0 or the enlarged cap. Select a cap uniformly across the interval, either the constant cost cap or u(y)=sqrt(v0*(1-2/y)); either choice individually enlarges the permitted range. The cost endpoint contributes affine x times a constant. For the charge endpoint, x*u is concave when 2<y<3 (second derivative v0^2*(y-3)/(4*y^4*u^3)), and x*u^2=v0*(x-2*sqrt(x)) is convex. Positive terms use upper tangent for x*u and upper chord for x*u^2; negative terms use lower chord/tangent respectively. Square roots and tangent slope bounds are rational and outward. Taking maximum of affine upper bounds yields convex upper support; evaluating the maxima at both endpoints gives a valid chord. The checker also supports negative C for later second-moment cuts: if the unrestricted positive vertex can be within the enlarged cap use its (rounded up) unrestricted gain; otherwise the maximum is at the cap, or zero when B<=0. All profile/gate pairs are explicitly enumerated with exact integer coefficients.

For the row objective subdivide h into (l,r] cells with every threshold as a boundary. Let n0=#{t_i<r}; the activity and P_i=1 for i>=n0 are fixed on the cell. For i<n0,

    F_i >= 1/r-P_i/t_{i+1}+sum_{j>i,j<n0}P_j*(1/t_j-1/t_{j+1}),

where t_{n0}=r. Since all F coefficients are nonpositive, substitute this lower bound. For t_i<l use energy contribution (1/t_i-1/min(t_{i+1},l))*P_i^2; if t_i=l its coefficient is zero. Then

    x*c^2+sum K_i P_i^2 <= max_{h in [l,r]} [x*(1-h)-1/h],
    0<=c<=sqrt(1-2l), 0<=P_0<=...<=P_{n0-1}<=1.

The maximum on the right is explicit at clamp(1/y,l,r), is convex in x (maximum of affine functions) and monotone, so a cell with negative right-endpoint energy is infeasible. For any fixed nonnegative price lambda, use the Lagrange upper bound

    constant + lambda*energy
       + max_monotone_P sum (W_i(x)*P_i-lambda*K_i*P_i^2)
       + max_{0<=c<=cap} (x*C*c-lambda*x*c^2).

Weights W_i(x) and constant are affine in x. A zero-energy final P is set to 1 if its linear coefficient is nonnegative, otherwise equal to its predecessor; this is the exact monotone optimum. Weighted pool-adjacent-violators on W_i/K_i then gives the exact optimum for each positive-energy block by clipping W/(2 lambda K) to [0,1]; negative blocks choose zero. For lambda=0 the same pooled clipped endpoint maximizes the monotone linear objective. This follows from replacing decreasing adjacent block ratios by their weighted averages, preserving pooled derivative sums and the ordered-optimality inequalities. The objective before maximizing is affine in x, so its supremum is convex, even when the pooling pattern changes. The charge cap is enlarged by a fixed rational upper root. lambda is selected at the midpoint and held constant across the x interval (any nonnegative price is valid). The sum of row convex upper bound and pair convex upper chord is below the lower affine tangent at both endpoints, hence strictly below throughout. Adaptive h-cell subdivision terminates on the stored intervals. This proves impossibility for every y in the range, not merely sampled y.

## 5. Reproduction and status

From sims/ run python3 verify_pairlaw13.py. The standard library only: exact Fraction/integer arithmetic; compressed parts are JSON rational recipes decoded with lzma, not executable data. The manifest asserts uninterrupted parameter coverage and checks scalar exclusion. Local replay: PASS strict coefficient 71/10; 29 intervals, 19 recipes, 6148 profiles, 1802838 profile/gate visits, 1350 row cell visits, minimum scaled gap >=21391600/10^12. This is a strict lower coefficient, since a hypothetical liminf <=71/10 admits a subsequence converging to such a D. CI replay requested. The analytic input lemmas, including normalized reverse transfer, require independent review; this is not a Lean formalization of the full asymptotic proof.

## 6. Additional analytic strengthening for successor searches

Not needed for the 7.1 certificate, but implemented cut types e,n,s in the checker:

**Nested conditional actual energy.** Let B_g={h>t_{g-1}} and beta_g=Pr(B_g), g>=1. Applying A59's finite Hilbert shared-high-colour proof to this moving positive-density population (zero density trivial), multiplying by beta_g^2, yields beta_g*integral_{B_g} h + Z_g + t_{g-1} U_{g-1}+sum_{j>=g}(t_j-t_{j-1})U_j<=beta_g^2. For all j>=g, beta_g*beta_{j+1}>=beta_{j+1}^2. Hence

    Z_g+t_{g-1}U_{g-1}+sum_{j>=g}(t_j-t_{j-1})(U_j+E A_j)
        <= (1-t_{g-1}) E A_{g-1}.                  (NE)

This is the lower layer sum of h on the nested active populations, retaining higher-threshold gate masses; no extra nonlinear variable. The global analogue is E h+Z_0+sum_i (t_i-t_{i-1})U_i<=1 (t_{-1}=0). The conditional argument holds because finite high-mark multiplicative bins and diagonal error estimates in A59 persist on every positive-density population and the successive zero-error limits preserve the lower retained degree sums.

**Conditional charge second-moment bound.** Restrict [A10 rank-one stability](charge-rank-one-stability-agent10.md) to a moving row population B of positive limiting density beta. Its spectral finite-refinement argument still applies, since the bounds on pair Gram and the vanishing diagonal correction are unchanged for positive-density subpopulations. In conditional notation S_B=1-E_B[h+E(nu)/y^2+c^2]>=0, and ||z-cc'||_{L^2(B x B)}<=S_B. By Minkowski and independent conditional row sampling ||cc'||_2=E_B c^2, hence

    sqrt(E[z^2 1_{B x B}]) <= beta - integral_B (h+E(nu)/y^2).

For B_g this is at most beta_g M_g(y), where M_g=1-min_{h>=t_{g-1}}(h+1/(y^2 h)) (allow the minimum on all real h>=t, which is a relaxation). For g=0, M_0=1-2/y. Thus E[z^2 A_{g-1}]<=M_g(y)^2 E A_{g-1} (A_{-1}=1), with an empty population trivial. These moment bounds control actual charge dispersion, not just maximal pair charge. The code conservatively uses b in M_g for an interval and rounds the gate coefficient upward. The stronger mean-aware nonlinear bound above may be used for future row-energy prices. The initial 7.2 search with these cuts still left a central numerical gap around -0.016; no stronger coefficient is claimed from those diagnostics.

The earlier [integer owner multiplicity](owner-multiplicity-agent13.md) can also price the charge variance when alpha<v<2alpha. These are complementary constraints. The sharp coefficient and matching upper construction remain open.
