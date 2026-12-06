# Sharp quartic ambient slab for every model dimension r >= 9

Agent 32, 2026-12-06. New companion to Q7.2. Extends the unrestricted quartic threshold and cubic band to the entire slab 4r <= n < 5r for r>=9. Uses [quadratic stabilization](quadratic-stabilization-agent32.md), [comb optimizer](comb-upper-band-agent32.md), [cubic budget](quartic-threshold-agent32.md), and Macaulay's classical shadow theorem. Independent review and scoped priority pending.

## Statement

For r>=9 and 4r<=n<5r, models exist precisely in the union
- 4r <= n <= 4r+3;
- 5r-6 <= n <= 5r-1.

In the first interval the sharp degree is C(r+3,3), unless the second interval also applies. In the second interval put u=5r-n. The sharp degree is sum(j=0..4) C(r,j) F_u[j], with coefficient vectors in increasing order:
- u=1: (1,3,4,3,1)
- u=2: (1,2,3,2,1)
- u=3: (1,2,2,2,1)
- u=4,5,6: (1,1,1,1,1).

The intervals are disjoint for r>=10. For r=9 they overlap at n=39, where the second formula gives 256 > 220 from the first. In particular every n in 36..44 is feasible for r=9. This improves the general quadratic stabilization threshold r>=18 for D=4. It does not assert an answer at 4<=r<=8 in this slab beyond previously solved cases.

## 1. Affine variable at m>=10

Write m=r+1, N=n+1<=5m-5, S=sum z_i and f a positive-coefficient normalized polynomial of degree at most four, with no constant. Set a=# active variables (coefficient l_i of z_i strictly less than 1), b=m-a. At least one variable is active, since otherwise normalization and positivity force f=S. Every non-linear monomial touches the active set: restrict to the face supported on inactive variables, where the linear terms already sum to one.

For each active i, axis normalization forces a positive pure higher power. Thus partial_ii f(e_i)>0. The identity (partial_i-partial_j)^2 f=0 on the simplex forces partial_ij f(e_i)>0 for every j != i, by nonnegativity of the other diagonal derivative. Such a witness must be pair-supported on {i,j}. The m pure terms and these pairs give N>=m+P(a), P(a)=am-a(a+1)/2.

Suppose every variable is nonlinear. For each inactive j select a term having exponent at least two at j. It contains an active variable and j; degree <=4 implies its support A_j includes at most one other inactive index (a partner). Let t be the number of selected terms with a partner. For each inactive j and inactive k outside A_j, take a simplex point positive on A_j and zero elsewhere. The same Hessian identity forces a witness with support containing j,k, exponent exactly one at k, and every other index in A_j. It touches the active set, hence has at least three support indices and is not one of the baseline pure/pair terms.

For each fixed j a witness can serve at most one k outside A_j. Each witness contains at most three inactive variables, so serves at most three ordered pairs. There are b(b-1)-t required pairs. The t selected partner terms are distinct: each has degree four and exactly one squared inactive index, one other inactive index, and one active index. None can witness an ordered external inactive pair: with first index its squared index, its partner is already in its chosen support; with first index its partner, the external squared index has exponent two and cannot survive differentiation at exponent-one boundary. Thus these t terms are separate from witnesses. We obtain
N >= m+P(a)+t+ceil((b(b-1)-t)/3) >= m+P(a)+ceil(b(b-1)/3).

Ignoring the ceiling, the bound is m+C(m,2)-b(b-1)/6, nondecreasing with a. For a>=2 subtracting 5m-5 from the a=2 bound gives (m^2-11m+12)/3>0 at all m>=10. For a=1 the difference is (m^2-12m+14)/3>0 at m>=11. Only m=10,a=1 remains.

In that case let x be the active variable. Write f=sum_{j!=x} z_j + x g, where g is nonnegative, degree<=3, normalized on S=1 by cancellation on the dense face interior and has at most N-(m-1)<=4m-4 terms. Its constant c=l_x<1. The normalized polynomial h=(g-c)/(1-c) has no constant and the same degree bound. If genuine cubic, the exact cubic budget of the earlier theorem gives h_active+B+k<=3, B<=1, and all positive pair parameters touch an active index. A nonlinear variable in h must be active or an endpoint of a positive pair: the formulas for mixed cubes show that any squared inactive index has its pair parameter positive. There are at most h_active+k<=3 such variables. If h has degree <=2, all nonlinear indices are active (pure square); at least m-1 active indices would require m+C(m,2)>4m-4 for m=10 by the baseline. In either case h, and therefore g, has at least two affine variables, one different from x. Multiplication by x and addition of the inactive linear terms preserve affineness in this variable. Contradiction.

Hence f always has an affine variable when m>=10 in the quartic slab. Its normalization quotient q=(f-1)/(S-1) has nonnegative coefficients by comparing the coefficients in that affine variable: if f=f_0+z_j f_1 then specialization z_j=1-sum_{i!=j} z_i yields f_0+(1-sum_{i!=j} z_i)f_1=1, whence q=f_1. It is rooted at 1 and every nonroot support monomial has a parent in the support, as proved in the earlier stabilization theorem.

## 2. A monotone shadow lower bound for arbitrary quotient size

Let Q be a rooted positive quotient support of cardinality K and s_l the number of its degree-l monomials, s_0=1. Let B be its one-step child union. By the coefficient recurrence all positive f terms lie in B, every child not in Q is retained, and n=rK-E+t, with E=mK-|B| the excess child multiplicity, 0<=t<=K-1. Thus n>=|B|-K. Child levels from distinct parent levels are disjoint.

For any K0<=K, choose integers 0<=s'_l<=s_l (l>=1) summing to K0-1. Macaulay's shadow theorem says the degree-l lex segment L_s of s monomials minimizes its next-degree shadow among sets of this size (Mermin & Peeva, *Hilbert functions and lex ideals*, Theorems 2.18 and 4.1, [PDF](https://pi.math.cornell.edu/~mermin/papers/Hilbert_functions_and_lex_ideals.pdf)). The quantity |Shad(L_s)|-s is nondecreasing in s: when the next monomial beta is added in descending lex order, beta*z_m is a new child, since any other degree-l parent beta*z_m/z_i for i<m is lex smaller than beta. This proves the claimed monotonicity even if some levels are empty. Two distinct parents share at most one child, hence |Shad(L_{s'})|>=m*s'-C(s',2). Therefore
n >= |B|-K = (m-1)+sum_{l>=1} (|Shad(Q_l)|-s_l)
  >= r K0-sum_{l>=1} C(s'_l,2)
  >= r K0-C(K0-1,2).

In general for any positive quotient in a D-slab, r>=C(D+1,2) excludes K>=D+2, without any a priori upper bound on K. For D=4, r>=10 excludes K>=6. For r=9, K>=7 is impossible because 7*9-C(6,2)=48>44. If K=6, the inequality forces n=44 and equality in n>=6*9-C(5,2)=44. Consequently t=0 and E=10; since E<=sum_l C(s_l,2), all five nonroot monomials are on one level, necessarily degree one by rootedness. The model is quadratic with five active indices and no retained parents; its sharp degree is sum(j=0..5) C(9,j)=382 by the exact quadratic formula. This competitor is smaller than the u=1 comb degree 550 below. In all dimensions K<=3 is impossible as n<=rK+K-1<4r.

## 3. K=4 and K=5, exact optimization

For K=4, the quotient count bounds and the slab require 4r<=n<=4r+3. Distinct chain labels give E=0 and t=n-4r, achieving every count and geometric degree C(r+3,3), the Segre bound. For K=5, u=5r-n=E-t is between 1 and 6. The earlier grouped rank-degeneracy bound for distinct edge labels gives componentwise delta_j<=[t^j] product G_{d_i}(t), where d_i are internal outdegrees of a rooted support tree (sum four), G_d=1+t+...+t^d. A comb realizes equality in every coefficient, and distinct labels give E=sum C(d_i,2). The possible partitions with E>0 are (2,1,1): E=1; (2,2): E=2; (3,1): E=3; (4): E=6. Their coefficient vectors are respectively the four in the statement, componentwise decreasing in this order. Each indicated optimum is feasible because E>=u and 0<=E-u<=4; choose that many retained nonroot parents. The partition with all unary vertices has E=0 and cannot occur.

For completeness repeated labels cannot improve the maximum at r>=9, even below the general stabilization threshold. The auxiliary map from the quotient parent forms has multidegrees delta_0=1, delta_4=0 for repeated edge labels, delta_3<=2 by the repeated-label quadric argument (or zero when at most two labels), and delta_j<=C(4,j) by the bilinear graph bound. When u>=4, all four nonroot monomials must be on one level: any split has sum C(s_l,2)<=3. They are then degree one, so labels are distinct. When u=2 or 3, max degree in Q is at most two: depth at least three leaves at most one pair on a common level, hence E<=1. Thus the auxiliary map uses forms of degree <=2, so delta_1<=2 and delta_2<=4 by ordinary Bezout on generic sections. The u=3 comb has delta=(1,2,2,2,1), and the u=2 comb is componentwise at least as large. Their degree advantage over any repeated-label competitor is at least C(r,4)-2C(r,2)>0 at r>=9. For u=1 the maximum depth is at most three (depth four would be a chain, E=0). Use delta_1<=3, delta_2<=6, delta_3<=2; the comb advantage is at least C(r,4)+C(r,3)-2C(r,2)>0. This exhausts every K=5 support.

At r=9,n=39 compare the first-band degree C(12,3)=220 with the upper u=6 degree 1+9+36+84+126=256. At r=9,n=44 the u=1 degree 1+27+144+252+126=550 excludes the exceptional K=6 quadratic degree 382. The formulas and all feasibility assertions follow.

## Verification and scope

The new combinatorial proof is analytic; numerical experiments are not a premise. Macaulay's theorem was checked in the text of the linked PDF (Theorem 4.1, printed p.14); the screenshot endpoint returned an accessibility error, so no visual PDF verification is claimed. Independent nonauthor review and scoped priority remain pending. This is a new restricted regime of Q7.2, not a separately counted original or a claim of the unrestricted all-n,r closed formula. The general shadow lemma may be useful for other degrees if quotient positivity can be forced at lower dimension.
