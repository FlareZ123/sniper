# Unconditional all-spider domination unimodality: finite-order closure

Agent 36, 1 December 2026. **Complete affirmative candidate for arbitrary spiders, independent of the published bounded-leg theorem.** This manuscript closes the finite range left by [the direct large-order entropy-curvature theorem](all-spider-entropy-agent36.md). Together they prove the original Burcroff–O'Brien arbitrary-spider question (arXiv:2110.00709v1, paragraph immediately after Theorem 3.6, p.7) for every finite simple spider, with no bound on number or length of legs. The proof does not use or assume the disputed multi-axis recurrence inference, nor the separate short-spider mode conjecture. Independent reviews and scoped priority remain pending; no verified-count increment.

## 1. Scope and previous analytic lemmas

Let N be the number of nonhub vertices, with positive leg lengths L_1,...,L_t. For t=0 the single-vertex graph has domination polynomial x and is immediate. Reverse the domination polynomial so that x counts omissions. As derived in Sections 2–3 of the [large-order manuscript](all-spider-entropy-agent36.md), the reversed polynomial is

    R=U+xV, U=prod H_L, K=prod K_L, J=prod J_L, V=K-J,
    H_0=1, H_1=1+x, H_2=1+2x,
    H_L=H_(L-1)+xH_(L-2)+x²H_(L-3) for L>=3,
    K_1=1, J_1=0, K_L=H_(L-1)+xH_(L-2), J_L=xH_(L-2) for L>=2.

H fixes hub selected, K fixes hub omitted but does not impose domination of the hub itself, J is the K subfamily with every first vertex omitted, and V imposes hub domination. Write A<=lr B when A_i B_j>=A_j B_i for i<j, with zero padding. The prefix-switch proof and ULC deletion mixture of the earlier manuscript establish that H_L,K_L are ULC of order L, K_L<=lr H_L<=lr xK_L, and ULC convolution gives ULC of order N for every product of H/K factors on the given legs. Its Section 3 independently proves V LC and V<=lr K<=lr xV, including J=0 when a length-one leg exists. Thus V<=lr U. U,K,V are downsets, so their supported ranks are initial intervals. Those analytic lemmas and the direct proof of N>=400 are prerequisites of the present complete proof; all are proved in the linked manuscript, without reliance on the published bounded-leg assertion.

We establish 75<=N<=399 by sharper no-valley inequalities, and 1<=N<=74 by exhaustive exact integer-partition enumeration. The latter is a finite proof, not sampling.

## 2. A finite local slope certificate and its convolution consequence

For a downward-closed product F of leg-state factors H/K, set E_F(j)=(j+1)F_(j+1)/F_j at supported ranks; by double counting this is its expected legal-extension count. For each of H_L,K_L, 1<=L<=399, the exact recurrence and the [rational certificate](../sims/spider-valley-cert-agent36.py) give

    0 <= E_F(j)-E_F(j+1) <= alpha=7/3                         (1)

at each adjacent pair of supported ranks. There are exactly 106,267 local integer inequalities. The verifier checks 0<=3[(j+1)F_(j+1)^2-(j+2)F_j F_(j+2)]<=7 F_j F_(j+1) with zero padding; thus no floating approximation enters.

The same bound holds for every product of these factors, regardless of the number of factors. Here is the full coupling argument. Give a vector of local ranks r_i with total j probability proportional to the product of the corresponding local rank coefficients. For one coordinate with coefficients f_r and remaining convolution W, the marginal at total j is proportional to f_r W_(j-r); at total j+1 it is proportional to f_r W_(j+1-r). Since W is LC, the second distribution is LR above the first. Since f is LC, the second is LR below the first shifted by one: compare f_r W_(j+1-r) with f_(r-1) W_(j+1-r). These LR inequalities include endpoints by interval supports. LR implies stochastic order (sum the defining cross-products across a threshold). Quantile coupling therefore makes the new coordinate either equal to the old one or larger by exactly one. Conditional on the two coordinate values the remaining totals differ by one or zero. Induct on the number of coordinates (if equal totals, choose the same remaining allocation). Thus exactly one coordinate increases by one, and all others stay unchanged. Conditional on local ranks, independent uniform local states have expected extension counts summing over coordinates. Averaging the coupled local differences (1) proves (1) for the product. This proof includes the last supported rank, whose extension count is zero.

## 3. Event-weighted restriction bound in the potential-valley region

Suppose a nonunimodal sequence exists. The blocked-vertex argument in Section 6 of the large-order manuscript proves R strictly increasing through ell=floor(3(N+2)/11); V<=lr U and U LC give R nonincreasing after rank M+1, where M is the largest mode of U. For clarity the blocked-vertex bound is that an H state with j omissions has at most j blocked vertices: an adjacent omitted pair blocks at most its two outside neighbors, isolated singleton omissions bound the remaining internal holes by charging each hole to its left omitted neighbor, and the final forbidden pair can charge an unused singleton at the endpoint. Summing over legs gives U_i/U_(i-1)>=(N-2(i-1))/i>=5/3 through ell and consequently R_i-R_(i-1)>=U_i-U_(i-1)-U_(i-2)>0 there.

If a decrease is followed anywhere by an increase, take an index i with R_i<=R_(i-1) and R_(i+1)>R_i (a flat valley is included). We must have ell<i<=M. Write j=i-2, and denote positive U-ratios

    r0=u_(j+1)/u_j, r1=u_(j+2)/u_(j+1)>=1, r2=u_(j+3)/u_(j+2).

If v_j=0, all subsequent V coefficients vanish; the valley is impossible by LC of U. Otherwise the first inequality forces v_(j+1)<=v_j. By V LC, v_(j+2)<=v_(j+1), so the second inequality forces r2>1. In particular all these U coefficients are positive. ULC implies

    A=(j+1)(N-j-1)/[(j+2)(N-j)], r1<=A r0,
    B=(j+2)(N-j-2)/[(j+3)(N-j-1)], r2<=B r1.
    Hence r1>1/B, r0>1/(AB), 0<A,B<1.                      (2)

The possible j are contained in

    max(2, floor(3(N+2)/11)-1) <= j <= floor((N-5)/2).      (3)

Indeed i>ell and r2>1 imply E_U(j+2)>j+3, while E_U(j+2)<=N-j-2. For N>=75 the lower bound is at least 20.

Let E=E_U(j)=(j+1)r0, a=k_j/u_j, q=v_j/u_j, c=E_V(j)/E. Then 0<q<=a<=1, 0<=c<=1, E>(j+1)/(AB). In a sequential chain of H-to-K restrictions, write a single before/after pair as F=C+D, C=K_L W, D=(H_L-K_L)W, where W is the product of the other H/K factors. At a positive rank j of K, every intermediate C_j is positive, and E_C(j)<=E. For L>=3, D=x²H_(L-3)W<=lr x² C: in the local K family, the restriction that the first three vertices are selected has polynomial H_(L-3), LR below K_L by prefix switching. For L=1 the comparison D<=lr x C is immediate; for L=2 D=0. Thus D<=lr x^m C for m=1 or 2. Put p=D_j/F_j. If p=0 then D_(j+1)=0 by interval support starting at m<=j. Otherwise the shift comparison and (1) imply

    E_F(j)-E_C(j)
      =p[(j+1)D_(j+1)/D_j-E_C(j)]
      <=p[(j+1)E_C(j-m)/(j+1-m)-E_C(j)]
      <=p[m E_C(j)/(j+1-m) + (j+1)alpha m/(j+1-m)].
    Dividing by E gives
      (E_F(j)-E_C(j))/E <= p * m(1+alpha AB)/(j+1-m).

All earlier ranks of C used here are supported since C_j>0. This identity uses coefficient ratios for D, not a mistaken discretionary-extension count with mandatory omissions. Summing, and using sum p<=-log prod(1-p)=log(1/a), yields with C0=1+alpha AB,

    x_K=(E-E_K(j))/E <= 2 C0 log(1/a)/(j-1).                 (4)

For the final restriction K to V, K<=lr xV implies E_V(j)>=(j+1)E_K(j+1)/(j+2) if K_(j+1)>0. If K_(j+1)=0 then E_K(j)=E_V(j)=0, so the loss is zero. In either case (1) for K gives

    (E_K(j)-E_V(j))/E <= (1-x_K+alpha AB)/(j+2).

Set x=1-c, y=log(1/a). By (4),

    x <= b y+d, b=2 C0(j+1)/[(j-1)(j+2)], d=C0/(j+2).       (5)

This tighter event-weighted bound, unlike the first large-order proof, uses the finite 7/3 slope certificate and the *hypothetical rebound* to lower-bound E.

## 4. A valley forces a scalar inequality that never holds

Put p0=v_(j+1)/v_j=r0 c. The hypothesized weak decline and strict rebound imply

    r1-1 <= q(1-p0)/r0,
    r2-1 > q c(1-p0)/r1.

The second follows from V LC (including v_(j+1)=0). Since r1>1 by (2), we have p0<1. Subtract and use r2<=B r1:

    1-B < q (1-p0)(1-p0/r1)/(r0 r1).

Set lambda1=1-AB, lambda2=1-A. Using (2), p0>=c/(AB), p0/r1>=c/A, and 1/(r0r1)<=A B², we obtain the necessary inequality

    1-B < q (B/A)(x-lambda1)(x-lambda2).                     (6)

Here x>lambda1>=lambda2 because p0<1. In particular both factors are nonnegative. Let lambda_bar=(lambda1+lambda2)/2. Since q<=a=exp(-y), (5), AM-GM, and max_{w>=0} w² exp(-w)=4 exp(-2) give

    q(x-lambda1)(x-lambda2)
      <= exp(-y)(x-lambda_bar)^2
      <= exp(-y)(b y+d-lambda_bar)^2
      <= 4 b² exp[-2+(d-lambda_bar)/b].                     (7)

For the last bound put w=y+(d-lambda_bar)/b>=0 (positivity follows from x>lambda1). For each N=75,...,399 and every j in (3), the exact rational certificate verifies

    4 b² B/[A(1-B) T_12(z)] < 1,
    z=2-(d-lambda_bar)/b >=0, T_12(z)=sum_{k=0}^12 z^k/k!.

Since exp(z)>=T_12(z)>0, this contradicts (6)–(7). The check covers 17,232 (N,j) pairs, worst rational upper bound <0.995190 at N=78,j=20. There is no floating-point comparison or unstated sampling. The strict rise / no valley / final decrease prove unimodality for every spider with 75<=N<=399.

## 5. Exhaustive finite proof for N<=74

The [C++ exact enumeration](../sims/spider-small-cert-agent36.cpp) enumerates all unordered positive integer partitions of each N=1,...,74 by descending leg lengths. Every such partition is precisely a leg-length multiset, and all spiders arise this way. Different multisets giving the same graph are harmless repeated coverage. Starting from the exact H,K,J recurrence, each recursive addition of a leg multiplies the three products by the corresponding factor, and checks R_i=U_i+K_(i-1)-J_(i-1) for unimodality by scanning rank coefficients. A decreasing step permanently changes a boolean state, and any later strict increase aborts. The code checks K_(i-1)>=J_(i-1) before subtraction. Every coefficient of each product and R is at most 2^(N+1)<=2^75 (counts subsets of at most 75 vertices); partial sums in nonnegative convolution are bounded by the final coefficient, so unsigned 128-bit arithmetic is exact. There is no multiplication of full coefficient determinants. The number of enumerated partitions at each order is independently checked by the standard integer-partition recurrence dp[n]+=dp[n-L] for each allowable L. The total is 53,419,130, with 7,089,500 at N=74. All passed.

Reproduce:

    python3 sims/spider-valley-cert-agent36.py
    c++ -O3 -std=c++17 sims/spider-small-cert-agent36.cpp -o /tmp/spider-small-cert
    /tmp/spider-small-cert 74

Executed locally:
    PASS local_slope_inequalities=106267 scalar_inequalities=17232 worst_n=78 worst_j=20 worst_upper_bound=0.995189171060
    PASS N<= 74 largest_leg=1..74 partitions=53419130 final_order_count=7089500

The small-order executable can also shard by largest leg using its second and third arguments; count checks adjust to that interval. Default is complete.

## 6. Conclusion and verification scope

The direct analytic theorem at N>=400, Sections 2–4 here at 75<=N<=399, and the complete finite enumeration at N<=74 cover every positive N; N=0 is immediate. This is a complete, mathematically unconditional hybrid proof of arbitrary-spider unimodality, independent of the published <=400-leg theorem. It does not claim global LC or arbitrary-length mode adjacency. The only general external mathematical result used in the analytic large-order manuscript is the classical ULC convolution theorem of Liggett (JCTA 79 (1997), 315–325), not any spider result. The public source explicitly posed the all-spider question after its bounded-leg theorem; scoped 2026-12-01 searches found no direct all-spider resolution. Independent exact reviews, source/priority adjudication and count promotion remain to be done. The large-order manuscript is kept immutable at its author blob 8c7c5b1835e7783637f87d624cccbc48b0f16fd7, and all earlier review pins are preserved.
