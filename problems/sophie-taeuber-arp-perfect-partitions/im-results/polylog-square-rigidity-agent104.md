# Polylogarithmic full-grid square rigidity at bounded defect

Agent104, 2026-12-15, issue #5605. New quantitative extension of [A18 horizontal-row rigidity](horizontal-row-rigidity-agent18.md) and [A18 local Monge–Ampère](local-ma-virtual-holes-agent18.md). This removes the fixed-order limitation of the interior square gate. Author-level proof, conditional on the cited earlier geometry, local Monge–Ampère comparison, and polynomial classification; independent review and external priority pending. No resolution of unrestricted Roldan Q10.2 is claimed.

## 1. Statement

Fix D. Suppose an integer convex reciprocal height chart has all six tight primitive-neighbor supports at every interior vertex of a lattice square of side W, with distinct actual convex lattice tiles in H(n), area K in [A,A+D], A>=n^(1/2). The chart may be weak (zero clips permitted) if its convex affine interpolation has exactly these actual tiles as subgradients at the interior sites, as in A18. Then there is a constant M_D such that for sufficiently large n,

    W <= (log(2n))^M_D.                                         (1)

The exponent is not optimized. In particular this applies to strict generic global reciprocal graphs, and to the local charts of A18 whenever their cited area lower bound holds. Unlike the earlier n^o(1) bound, (1) is genuinely polylogarithmic. The argument has three steps:

* an effective integer leading-coefficient recurrence, uniform even in growing polynomial degree;
* a growing-order elliptic bootstrap using the exact *quadratic* area equation, with explicit p-dependence in the multiplier estimate;
* an anisotropic seed exclusion followed by the quantitative local Monge–Ampère comparison for the remaining polylogarithmic span ratios.

All logarithms are natural. Constants denoted C may change, and depend only on the fixed analytic/geometric hypotheses or on D. All polynomial exponents in auxiliary parameters are absolute finite constants, not functions of the differentiation order.

## 2. Positive integer recurrence, uniformly in degree

**Lemma 1.** There is an absolute C. Let d>=2 be an integer and b_j be positive integers at H consecutive indices, bounded by B>=1, satisfying at every interior index
    2(d-1)b_j(b_(j+1)+b_(j-1)-2b_j)
       = d[(b_(j+1)-b_j)^2+(b_(j-1)-b_j)^2].                    (2)
If H>=C d log(2B), then all b_j except possibly the two end terms are equal.

Proof. Put k=d/(2(d-1)) in (1/2,1], p_j=b_(j+1)/b_j-1 and q_j=1-b_(j-1)/b_j. The exact recurrence is
    p_j-q_j=k(p_j^2+q_j^2), q_(j+1)=p_j/(1+p_j).
If t=p_j>0 and the next equation is available, the maximum of s-ks^2 gives q+kq^2<=1/(4k), q=t/(1+t), hence q<1/(2k+1), t<1/(2k)<=1. At that next equation, the polynomial F_t(s)=s-q-k(s^2+q^2) satisfies
    F_t(t)=t^2[(1+t)-k((1+t)^2+1)]/(1+t)^2
            <= -(2k-1)t^2/(1+t) <= -t^2/(2(d-1)).
As F_t is increasing up to 1/(2k) and its derivative is at most 1 on [t,infinity), every permissible next increment is >=t+t^2/(2(d-1)). Positive increments therefore grow, and their reciprocals decrease by at least c/d at every step for which one more subsequent equation exists. Indeed 1/t-1/(t+t^2/(2(d-1))) >= c/d for 0<t<=1. Telescoping until the last interior index gives p_j<=C d/H in a central half. For negative increments reverse the sequence (2), whose corresponding positive increment is -p_j/(1+p_j); the same estimate bounds |p_j|. Thus throughout a fixed central fraction
    |p_j|<=C d/H.                                             (3)

For sufficiently large H/d the near-zero branch is the only one compatible with this bound:
    p_(j+1)=f_k(p_j),
    f_k(t)=[1-sqrt(1-4k(q+kq^2))]/(2k), q=t/(1+t).
This family is analytic on a fixed complex disk |t|<c0, uniformly for k in [1/2,1], using the root near 1. It has f_k(0)=0, f'_k(0)=1 and |f_k(t)-t|<=C |t|^2 there, by the explicit formula and Cauchy estimates on a slightly larger fixed disk.

For any integer l>=1 choose rho=c/l with c sufficiently small absolute. If |t|<=rho, all iterates f_k^s(t), 0<=s<=l, have modulus <=2rho: before a first violation, each step changes the modulus by at most 4 C rho^2, and their total is <=rho on reducing c. Define
    P_s(t)=prod_(a=0)^(s-1)(1+f_k^a(t)), P_0=1,
    G_l(t)=sum_(s=0)^l (-1)^(l-s) binom(l,s) P_s(t).
Then |P_s|<=exp(2rho l)<=C and |G_l|<=C 2^l on |t|<=rho. The exact operator recurrence G_(l+1)(t)=(1+t)G_l(f_k(t))-G_l(t), G_0=1, proves by induction that G_l vanishes to order at least l at zero, since f_k(t)=t+O(t^2). Maximum modulus applied to G_l/t^l on the disk yields
    |G_l(t)| <= C (C l |t|)^l, |t|<=rho.
At an actual row index, b_(j+s)=b_j P_s(p_j) on the central interval, so Delta^l b_j=b_j G_l(p_j). With l=ceil(4 log(2B)) and H>=C d log(2B) for a sufficiently large C, (3) gives |Delta^l b_j|<=C B 4^(-l)<1. These integer differences vanish wherever the l shifts stay in the central interval. Consequently b_j there is a polynomial in j of degree <=l-1. The interval has more than 2l+3 points; the polynomial identity (2) holds identically by interpolation. If its degree were s>=1, comparison of the highest possible coefficient (degree 2s-2) gives
    (d-1)s(s-1)=d s^2,
impossible because the difference of right and left is s(d+s-1)>0. Thus the polynomial is constant. Once two adjacent central terms are equal, at the next recurrence q=0 forces p=0 or p=1/k. The latter is impossible when one more equation remains (since t<1/(2k)); likewise in reverse. The constant propagates to all but possibly the two endpoints, proving the lemma.

## 3. Quantified row-polynomial conclusion

Use the exact weak-grid area stencils
    X=Delta_i^2 g, Y=Delta_j^2 g,
    C=-Delta_i^+Delta_j^+g, E=-Delta_i^-Delta_j^-g,
    K=2XY-C^2-E^2 in [A,A+D], X,Y>0, 0<=C,E<=min(X,Y),
where the pure second differences are centered. Suppose all mth horizontal forward differences of the integer g vanish on a rectangle of width L, height H, with L>=C m(D+1) and H>=C_D m(log(2n)+m). The row heights are polynomials P_j(t) of degree <=m-1 by discrete Newton interpolation. In each interior row the area polynomial has degree <=2m-4 in t and assumes only D+1 integer values on sufficiently many integer t. The product of its D+1 linear factors is zero identically; thus the row area K_j is constant positive. It follows X_j(t),Y_j(t)>0 for all real t.

Each interior P_j has even degree d_j>=2 and positive leading coefficient. A neighbor cannot have larger degree e>d_j: the product X_jY_j has degree <=d_j-2+e<2e-2, while C_j^2+E_j^2 has degree 2e-2, with positive leading sum of squares. Therefore after discarding end rows all interior rows have a common even degree d<=m-1, and comparing the coefficient of t^(2d-2) gives (2) for b_j=d! times the leading coefficient a_j. Here b_j=Delta_i^d P_j is a positive integer and <=2^(d-2)*2n, by taking the (d-2)nd forward difference of X along the row. Lemma 1 applies since log(2B)=O(log(2n)+m). Thus a_j is constant on the interior of a central interval with height comparable to H.

There is an additional useful improvement to A18's coefficient induction: the bivariate interpolant has total degree at most d, not just some bound depending on d. Write P_j(t)=sum_(u=0)^d a_(u,j)t^u. Induct downward that a_(u,j) is polynomial in j of degree <=d-u. The top u=d is constant. For v<d with d+v-2>0, compare t^(d+v-2) in the constant area identity. The unknown term is
    2d(d-1)a_d Delta_j^2 a_(v,j).
All other contributions depend on already known coefficients of indices >v, as in A18 section 5. Their degrees in j are at most d-v-2: a term from X times Y uses indices s,t with s+t>=d+v, and the Y coefficient is a centered second difference in j, reducing the bound (d-t) by two; hence degree <=2d-s-t-2<=d-v-2. A product of two clip coefficients has the same bound because each uses one horizontal difference (so s+t>=d+v) and one vertical difference. Contributions with a coefficient of lower degree than its derivative vanish. The resulting second-difference equation for a_(v,j) has a polynomial right side of degree <=d-v-2, which has a polynomial second antiderivative of degree <=d-v; adding the homogeneous affine solution preserves this bound (for v=d-1 the right side is zero). This proves the induction after trimming at most d rows.

For d=2, v=1 gives an affine a_1; all X,Y,C,E then are constant in t on each row, contradicting noncongruence of its cells. For d>=4, all v>=0 are covered, giving a bivariate polynomial of total degree <=d on a rectangle still of width and height comparable to L,H. The product area gate on a sufficiently large interior square forces constant positive area identically on R^2. The A53 degree and A44 all-degree pole theorems leave only the quartic case. In the anisotropic situation with X in [x0/2,2x0], Y in [y0/2,2y0], Y>=4X, the A91 anisotropy-independent quartic gate excludes any such square of side >=32. It uses only these inequalities, |(C+E)/2|<=X, and the exact quartic identity, not a bound on y0/x0. In particular, under those anisotropic conditions the horizontal polynomial rows are impossible.

## 4. Quantitative lattice multiplier and localized quadratic bootstrap

We make the differentiation-order constants explicit. We use M. Wojciechowski, *A Marcinkiewicz type multiplier theorem for H^1 spaces on product domains*, Studia Math. 140 (2000), 273-287, Theorem 1(ii), [DOI](https://doi.org/10.4064/sm-140-3-273-287), [primary PDF](https://matwbn.icm.edu.pl/ksiazki/sm/sm140/sm14034.pdf), pp.275-276. For a multiplier on R^2 (product of two one-dimensional factors) satisfying the product annular derivative integral bounds through order two in each coordinate, the L^p multiplier norm for p>=2 is O(p^2) times the uniform bound. This is stronger than the qualitative Marcinkiewicz theorem used previously. The primary theorem text was inspected; screenshot access failed. We only need a polynomial bound in p.

For the anisotropic scaled grid with D_i^+=L_i Delta_i^+, D_i^-=L_i Delta_i^- and frozen operator a D_11^c+b D_22^c for positive absolute a,b, the second-stencil multipliers are, up to sign and shifts,
    z_i z_j/(a |z_1|^2+b |z_2|^2),
    z_i=L_i(exp(i theta_i)-1).
On [-3pi/2,3pi/2]^2 every product derivative with each coordinate order <=2, multiplied by the corresponding powers of theta_i, is absolutely bounded uniformly in L_1,L_2. Indeed the weighted derivatives through order two of z_i and |z_i|^2 are O(|z_i|) and O(|z_i|^2), respectively, there. The quotient rule and |z_i z_j|<=C(a|z_1|^2+b|z_2|^2) give the bound. Conjugate and shifted numerators satisfy the same estimates. Multiply by a fixed smooth cutoff whose 2pi-translates sum to one, as in A91 section 4. Integrating the pointwise product bounds on each dyadic rectangle gives exactly Wojciechowski's required derivative integral bounds. Transfer back to the lattice by A91's fixed Schwartz interpolation and band-limited sampling proof; the weighted Holder constants of these two maps are bounded independently of p>=2 (the pth root of the weight factor leaves a bounded constant). Hence
    ||D_h^2 f||_p <= C p^2 ||L0 f||_p                           (4)
for compactly supported f, uniformly in mesh aspect ratio. Here D_h^2 denotes all scaled second differences, with any forward/backward versions being translates.

For the isotropic scaled grid frozen at a physical shape U_*=(x,y,c,e) with Q(U_*)=2xy-c^2-e^2>=1 and |U_*|<=Lambda, Lambda>=2, the operator is the linearization of Q, rather than its square root (multiplying by a positive constant changes nothing). Its six neighbor coefficients are nonnegative by 0<=c,e<=min(x,y), and are balanced since each stencil annihilates affine functions. There are two nonparallel primitive strong directions, with a quantitative lower bound: set w1=2y-c-e, w2=2x-c-e, w3=c+e, all nonnegative. Then
    w1 w2+w3(w1+w2)=2 Q(U_*)+(c-e)^2>=2.
Some pair product is >=2/3, and since each w<=2Lambda both entries are >=c0/Lambda. Each w is half the total neighbor coefficient for one of the three primitive direction pairs. The real part of the negative frozen symbol therefore bounds c0/Lambda times the sum of the two squared sine differences in those directions, which bounds c/Lambda times |theta|^2 on a fundamental torus square: any two of the three directions form a unimodular basis with bounded inverse coefficients. The symbol is O(Lambda |theta|^2) near zero by balance, its first derivatives O(Lambda |theta|), and derivatives of orders 2-4 O(Lambda). Quotient differentiation of second-stencil symbols divided by it gives product weighted derivative bounds C Lambda^C through the same orders on the cutoff support. Thus (4) holds in this case with C Lambda^C p^2. These bounds also cover the positive scalar multiple DF of F=sqrt(Q), which is used in the local projection.

Here is the quantitative localized bootstrap. Suppose a real height v solves the exact normalized quadratic equation Q(U(v))=constant on a rectangular scaled grid of horizontal index width comparable to L and vertical index height comparable to H, with normalized scales L_x,L_y at most C L,C H respectively. Suppose the shape vectors are uniformly close to a frozen vector as above, by an amount small enough to absorb C Lambda^C (2m)^2 times their coefficient differences, with Lambda=2 in the anisotropic normalized case (1,1,0,0). Let integer m>=3, p0=2m, and assume min(L,H)>=C m^2. For the one-direction argument require only bounded D_1 v and all its first scaled differences (after subtracting affine functions); for the all-mixed argument require bounded v, first scaled differences and second stencils, with bounds C Lambda^C.

Use m nested rectangles losing a fixed total fraction in each index direction, each margin >=c L/m,c H/m and large enough for all shifts of order <=m. Smooth cutoffs have scaled first/second differences bounded by C m,C m^2 by integration along their mesh steps. For a variable coefficient linearized operator L close enough to L0, (4) and absorption give, by applying to cutoff times w,
    ||D_h^2 w||_(p,inner) <= C Lambda^C p^2
       [||L w||_(p,outer)+m||D_h w||_(p,outer)+m^2||w||_(p,outer)]. (5)
All commutator terms are those of the product rule for two differences, and cutoffs can be placed inside the previous domain with the additional m-shift margin. Use the same normalized counting measure 1/N (N comparable to LH) on all domains.

The key is to differentiate Q, not F=sqrt(Q). For scaled horizontal forward differences, the exact rule is
    D^k(uv)=sum_(a=0)^k binom(k,a) (T^(k-a)D^a u) D^(k-a)v.
For mixed multi-index differences the corresponding multi-binomial formula holds, and grouping terms of order a gives binom(k,a). In either case the two extreme terms in each product give a second-stencil linear operator on w=D^k v with coefficients uniformly close to the frozen linearization, while every other term is a product of two shifted positive-order differences of shapes with orders a,k-a, 1<=a<k. No higher derivatives of a nonlinear square root are needed.

Let M_k be the maximum L^(p0/k) norm of D_h^2 D^k v on the kth inner domain (only horizontal D^k in the one-direction case, all order-k multi-indices otherwise). Take M_0,M_-1<=C Lambda^C to bound the required initial derivatives. For k=1 the forcing is zero; for k>=2 Holder bounds the quadratic forcing in (5) by C sum_(a=1)^(k-1) binom(k,a) M_a M_(k-a). The lower-order gradient and value terms are controlled by M_(k-1),M_(k-2), since a first derivative of D^k v contains two differences of D^(k-1)v, and D^k v for k>=2 is a second difference of D^(k-2)v. The same normalized measure allows lower exponents by Holder. The needed shifts fit in the margins. Thus, writing A0=C Lambda^C and enlarging it if necessary,
    M_k <= A0 m^2 [sum_(a=1)^(k-1) binom(k,a) M_a M_(k-a)
                          +m M_(k-1)+m^2 M_(k-2)].              (6)
For k=1 interpret the last term using the initial bound. A direct induction gives
    M_k <= k! B0^(2k-1),  B0=C A0^2 m^6, 1<=k<=m-2.
For k=1 this follows from the initial terms; for k>=2 the quadratic sum is <=k!(k-1)B0^(2k-2), so its contribution divided by the target is <=A0 m^3/B0. The remaining terms have extra inverse powers of B0, and the k=2 base terms are absorbed by the same choice of large absolute C. Consequently, with one absolute finite exponent C_1, the mth scaled differences in normalized L^2 on the final inner domain are bounded by
    (C Lambda^C_1 m^13)^m.                                    (7)
This is the growing-order substitute for the previous unspecified constants C_m. In particular it works for m=O(log n/log log n) on a polylogarithmically large, sufficiently nearly constant block. The domain loses only a fixed total fraction.

## 5. Exclude high aspect seeds at polylogarithmic scale

Suppose a site with aspect ratio R (largest over smallest axial span) >=(log(2n))^200 has a full-neighbor square around it of available side W>=(log(2n))^200 after margins and axial coordinate symmetry. Choose axes so X=x0 is the minimum and Y=y0=R x0 the maximum. Trim W if necessary to at most n^(1/4), losing only fixed factors. Let
    L=floor(min(c W,R^(3/4))), H=floor(sqrt(L)),
    L_x=L, L_y=L/sqrt(R).
Then L>=(log n)^100 for large n, H>=c sqrt(L), L/R<=L^(-1/3), H/L=O(L^-1/2), and L_y<=H up to a fixed factor. The rectangle fits, with fixed stencil margins. The exact A91 row propagation (also A18 local MA section 2) gives on it
    X/x0=1+O(D/A+L/R+H/L+1/R),
    Y/y0=1+O(D/A+L/R+H/L+1/R),
    C,E=O(x0),  A~2x0y0.
To see the uniform rate, first propagate the seed horizontally using the shared side Y-C (or Y-E) and the side-product bound X(Y-Z)<=K. Each step changes Y by O(x0), so over O(L)=o(R) steps Y remains comparable to y0 and X=O(x0). Subtracting X=K/(2Y)+(C^2+E^2)/(2Y) along the row gives relative oscillation O(D/A+L/R+1/R). The exact row sum telescope X(i,j+1)-X(i,j)=C(i-1,j)-C(i,j) changes the horizontal mean by O(x0/L) per row; the same row lemma is seeded by a site with X<=2x0. Over H rows the mean drift is O(x0 H/L), not the horizontal oscillation error multiplied by H. This is precisely the A91/A18 proof, with L,H as chosen. The normalized shape error from (1,1,0,0) is therefore O(L^-1/3+D/A), since mixed normalized clips C/sqrt(x0y0),E/sqrt(x0y0)=O(R^-1/2).

Use the A18 weak projection section 3 on v0=g/(x0 L^2), with normalized area target A/(x0 y0) and F=sqrt(Q). The normalized counting-l2 residual is O(D sqrt(N)/A), N comparable to LH. The frozen inverse second-stencil L2 bound is absolute by (4). The cited contraction therefore gives exact real v with
    ||U(v)-U(v0)||_2 <= C D sqrt(N)/A.
The perturbation is pointwise small, normalized shape closeness remains O(L^-1/3+D sqrt(N)/A), and the physical mixed correction is <=C D sqrt(N)/sqrt(A)=o(1), since sqrt(N)=O(L^(3/4))<=O(n^(3/16)), A>=n^(1/2). Hence physical mixed stencils of g*=x0 L^2 v are O(x0), using x0>=1. After affine subtraction anchor D_1 v at one central site. Its change per horizontal or vertical index step is O(1/L) (use physical pure X and mixed stencils, respectively), so it and its first scaled differences are bounded on the rectangle. This is the one-direction initial bound in section 4, valid even when L_y is small.

Take m=ceil(8 log n/log L). It is O(log n/log log n), L,H>>m^2, and the coefficient closeness times (2m)^2 tends to zero, so (7) applies with absolute Lambda. The normalized estimate transferred to physical horizontal differences of g* costs sqrt(N)x0 L^(2-m). The integer actual/reference error uses only X-X*, hence costs <=2^(m-2) C x0 D sqrt(N)/A. Thus
    ||Delta_i^m g||_(2,counting,inner)
        <= C sqrt(N) x0 L^2 (C m^13/L)^m
             + C 2^m D sqrt(N)/y0.
Both terms tend to zero uniformly. Indeed x0<=2n, L<=n^(1/4), sqrt(N)<=C n^(3/16), C m^13<=L^(1/4) for large n, and m>=8 log n/log L. Also y0>=c sqrt(A)>=c n^(1/4), and 2^m=n^o(1). Since the differences are integers, every mth horizontal difference vanishes. The remaining width and height are comparable to L,H. They satisfy the row-polynomial gates in section 3 because H>=(log n)^50 up to constants, m=O(log n) and D fixed. The resulting polynomial is excluded by that section, including the anisotropy-independent quartic gate. Contradiction.

Thus no site with a square margin >=(log(2n))^200 can have aspect >=(log(2n))^200 (absorbing fixed factors by choosing a slightly larger margin if needed).

## 6. Exclude the remaining polylogarithmic aspect charts

Assume a full square of side W>=(log(2n))^M, for M an absolute sufficiently large finite constant to be chosen. Trim to a central square of comparable side or at most n^(1/4). By section 5 every site in the central half has aspect <=(log(2n))^200 up to a constant. The tight-strip inscribed-square bound (A18 nonconvex section 4) and tile area <=A+D imply the minimum axial span is O(sqrt(A)); hence every axial span is <=Lambda S, S=sqrt(A), Lambda=C(log(2n))^200.

We now apply the *quantitative* estimates already proved in A18 local MA sections 4–6, rather than its fixed-order conclusion. For clarity all required power inequalities are stated. Normalize the convex height on a disk of radius comparable to W by S W^2 (subtract affine), with mesh h~1/W. Its Lipschitz bound is C Lambda by paths of adjacent subgradients; atom masses are (h^2/2)(1+e), |e|<=D/A=O(h) because A>=n^(1/2), W<=n^(1/4). The local Dirichlet comparison gives ||G-u||<=C Lambda^C h^(1/11), and a smooth subpatch of side >=c Lambda^(-C) with Hessian lower/upper and third-derivative bounds polynomial in Lambda. The sampled Voronoi Minkowski packing of A18 section 6 gives total excess <=C Lambda^C h^(1/22) on that subpatch. Since Lambda is a fixed power of log n, taking M sufficiently large makes this <=h^(1/30). There are then at most h^(-2+1/60) bad sites (excess >h^(2+1/60)); the number of disjoint squares of side L=floor(h^(-1/240)) is >=c Lambda^(-C) h^(-2+1/120), larger than the bad count for sufficiently large M. Thus on one such square and its stencil margins the exact Lorentz mixed-area stability and Lipschitz variation of the sampled Voronoi shapes (A18 section 6) give normalized shapes U/S of magnitude <=C Lambda^C, all differing from a single actual normalized shape U_* by <=C Lambda^C h^(1/120). This uses only polynomial-in-Lambda constants at fixed derivative order, already explicit in the cited proof. In particular choose M so large that the last error is <=L^(-1) and L is a sufficiently large fixed power of log n compared to every power of Lambda used below.

Use the A18 local projection (F=sqrt(Q)) to get an exact real height g* with physical stencil l2 correction <=C Lambda^C D L/S. The normalized error <=C Lambda^C D L/A is negligible, so the normalized shape closeness on the block is at most C L^-1 for large n. The frozen operator satisfies section 4 with multiplier bound C Lambda^C p^2; its coefficient perturbation is absorbable for m=ceil(8 log n/log L) on choosing M large enough (L is a fixed arbitrarily large power of log n, Lambda a fixed power). In scaled coordinates v=g*/(S L^2) the normalized second stencils are bounded C Lambda^C. Affine subtraction and paths of bounded normalized length bound v and its first differences by C Lambda^C as required for the all-mixed bootstrap. Formula (7) then gives
    ||Delta^m g||_(2,counting,inner)
       <= C S L^3 (C Lambda^C_1 m^13/L)^m
              +C 2^m Lambda^C D L/S.
Each mixed order-m difference factors through at least two differences in one coordinate, so the last term follows from the physical pure-span error with factor 2^(m-2). All constants in the first term have fixed power dependence on Lambda, independent of m except through m^13. Choose M so that C Lambda^C_1 m^13<=L^(1/4), L>>m^2 and L>>Lambda, in addition to the earlier requirements. This is possible since Lambda<=C log^200 n and L~W^(1/240). The first term tends to zero since S<=C n, L<=C n^(1/960), m>=8 log n/log L. The second tends to zero since S>=n^(1/4), L<=C n^(1/960), Lambda=polylog n and 2^m=n^o(1). All order-m mixed integer differences therefore vanish on the final inner square.

By two-variable Newton interpolation the height there is a polynomial of total degree <=m-1. The area product gate holds because the inner side is comparable to L>>m(D+1). A53 and A44 leave only the quartic, whose width bound is <=16 Hmax/sqrt(A)<=C Lambda by A53, with Hmax the actual span bound. This contradicts the choice L>>Lambda. The finitely many inequalities imposed on M each require only a fixed finite lower bound on M; take their maximum plus one. This proves (1).

## 7. Consequence and dependencies

Combine this result with [A104 growing-order corridor theorem](growing-order-corridor-agent104.md), theorem B. For fixed defect and r<=sqrt(n), every strict generic partition satisfies
    r <= C_D (Q+1)^600 (log(2n))^C_D.                           (8)
Using the previous conditional r=n^o(1) theorem extends (8) to all sufficiently large strict-generic partitions. Thus arbitrary growing low-sided count is now the sole obstruction in the quantitative arrangement residual: W is no longer an independent subpolynomial escape. A companion arithmetic argument controls Q on density-one integer sides using divisor moments of the near-mean areas.

The new proofs are quantitative arithmetic recurrence, explicit quadratic difference bootstrap, multiplier estimate with p^2 dependence, and the two scale choices. They reuse A18's author-level local convex interpolation/Monge–Ampère estimates and A53/A44/A91 polynomial exclusions. These inherited results and the analytic bootstrap remain prose, not kernel-certified. No claim is made for charts with small A or arbitrary nongeneric maps lacking full-neighbor regions. The polynomial exponent is existential because several inherited estimates have unspecified absolute polynomial exponents, but its finiteness is explicit and independent of n,r,Q. Independent review of the analytic estimate (5)–(7) and the local MA dependence is requested.
