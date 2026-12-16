# Quadratic transportation loss and a degree-uniform one-eighth early window

Agent 58, 2026-12-05. Author-level mathematical result, not an unrestricted solution. Independent mathematical review and scoped external priority remain pending. No new original-problem count.

## Theorem

Let n=Bd, where B and d are positive integers and B>=100. At each step draw a d-set e according to an arbitrary real probability law nu with exact item inclusion probabilities 1/B, then collect a uniform uncollected member of e if one exists. Let K denote completion time, and K_0 the completion time for the law uniform on B disjoint d-sets. With w_e=B nu(e), define the ordered-pair defect

    D=sum_{e,f} w_e w_f |e intersect f|(d-|e intersect f|),
    Delta=D/d^2.

For every integer 0<=ell<=B/8,

    Pr(K<=n+ell)/Pr(K_0<=n+ell) >= exp(Delta/500).

In particular the comparison is strict outside pure balanced block laws. The previous all-degree early window was ell<=B/100, from [exponential-clock-rounding-agent58.md](exponential-clock-rounding-agent58.md), pinned author blob 2405022355a1c9b85812b13f57fadc7966906797. The new window is 12.5 times as large for B>=100, with arbitrary real regular d-set laws and no fixed-degree assumption. The proof uses a quadratic (rather than linear) loss in ell/B, exact moment bounds, and a 28-degree rational constant check with an analytic tail for all remaining degrees. No finite-horizon extrapolation is involved.

## 1. Rank identity and likelihood slack

Use independent uniform ranks U_i in [0,1], and delete in decreasing order. Let a=d+1, Y_e=a min_{i in e} U_i, W=sum_e w_e Y_e. All Y_e have the same moments

    m_p=E[Y_e^p]=p! a^p/(a)_p,

where (a)_p=a(a+1)...(a+p-1). In particular E Y_e=1 and E W=B. Write k_e(i) for the number of uncollected items in e immediately before deleting i, and

    L=sum_i [log(sum_{e containing i} w_e/k_e(i))
               +sum_{e containing i} w_e log k_e(i)].

At each i the incident weights sum to one. The geometric factors telescope over the deletion order to (d!)^(-B). Conditional on this order, the n+1 rank spacings are uniform Dirichlet, and W/a is the linear form of the spacings with the idle rates as coefficients. Its ell-th conditional moment is ell! n!/(n+ell)! times the complete homogeneous polynomial of degree ell in the idle rates. Equivalently, that polynomial sums all placements of ell idle draws along the n successful deletions (including terminal idle draws). Consequently

    Pr(K<=n+ell)=(n+ell)! E[e^L W^ell]/
                     (ell! B^(n+ell) (d!)^B a^ell).

For a balanced block partition P=(P_j), put Y_j=a min_{i in P_j} U_i, V=sum_{j=1}^B Y_j. The Y_j are independent, and for this pure law L=0. Thus the ratio of interest is

    R_ell=E[e^L W^ell]/E[V^ell].

Define

    J_{i,e,f}=(w_e w_f/2)((k_e(i)-k_f(i))/(k_e(i)+k_f(i)))^2,
    J=sum_{i,e,f : i in e intersect f} J_{i,e,f}.

Here and below the e,f sums are ordered. By concavity of log applied to the pair-average of two independent incident capacity reciprocals, L>=J>=0. Indeed the pair log Jensen gap is -(1/2)log(1-delta^2)>=delta^2/2 with delta=(k_e-k_f)/(k_e+k_f). Each J_{i,e,f} depends only on the relative order of ranks in S=e union f, with |S|<=2d.

Retaining the full Jensen integral rather than its constant term gives

    E J >= A_d Delta,    A_d=d^2/(2a^2) sum_{j>=0} s^(2j)/(2j+3),
    s=(d-2)/a,                                               (1)

for d>=2. To see this, condition on U_i=u, let t=|e intersect f| and r=d-t>0. The number C of other common items below u is Bin(t-1,u); the independent exclusive counts X,Z are Bin(r,u). Conditional on X+Z=m, the mean square of X-Z is m(2r-m)/(2r-1). The binomial factorial identity then gives

    E[delta^2 | u]=2r u(1-u) E[(3+2C+Bin(2r-2,u))^(-2)].

Jensen bounds the inverse-square expectation below by (3+2(d-2)u)^(-2). Substitute u=(1+x)/2 and expand (1+s x)^(-2); integrating the odd terms to zero gives the lower bound r/a^2 sum_{j>=0} s^(2j)/(2j+3). Summation proves (1). When r=0 the summand vanishes. Also 0<=Delta<=B, since with s_ij=sum_{e containing i,j} w_e one has D=sum_{i,j}s_ij(1-s_ij), 0<=s_ij<=1 and sum s_ij=nd. If D=0 all positively weighted distinct neighborhoods are disjoint, and the item load equations force each rate to be one. The d=1 case is pure, so assume d>=2.

## 2. Coupling to a balanced partition and moment tools

Use Theorem A of the pinned exponential-clock rounding proof. It supplies a balanced partition P with E_P=sum_{i,j}|s_ij-1_{P(i)=P(j)}|<=6D. Take its explicit coupling

    b_ej=w_e |e intersect P_j|/d,
    r_ej=d-|e intersect P_j|,
    C_P=sum_ej b_ej r_ej/d=E_P/(2d^2)<=3 Delta.

The coupling has row sums w_e and column sums one. Thus W=sum_ej b_ej Y_e, V=sum_ej b_ej Y_j. If b_ej>0, then r_ej<=d-1; zero-overlap pairs do not enter.

We use two elementary moment facts. For independent nonnegative R,Y with ER>0, an integer s>=0 and g>=0,

    E[(R+Y)^s g(Y)] <= E[(R+Y)^s] E[e^(sY/ER) g(Y)].

Expand the binomial and use E R^(s-i)/E R^s <= (ER)^(-i) by log-convex moments. For the sum V of B independent pure variables,

    B E V^k <= E V^(k+1) <= (B+k) E V^k.                       (2)

The lower bound is nonnegative covariance of V and V^k. For the upper bound, expand V^k multinomially and insert one additional Y_j; the ratio of successive moments of each Y_j is (p+1)a/(a+p)<=p+1. Summing these ratios over j gives at most B+k.

For 0<c<1 and p=1,2 define

    M_p(d,c)=m_p/(1-c a/(a+p))^(p+1).

The expansion of the exponential and (a+p)_q >= (a+p)^q give E[Y_j^p e^(cY_j)]<=M_p(d,c). We use c=1/8 eventually.

## 3. Local rank-order rearrangement: no discarded blocks

Let S be any fixed set of m<=2d items and sigma any prescribed relative order of their ranks. Rearrange the original m ranks to sigma, leaving all other ranks unchanged. The resulting sample has the conditional law given sigma. Denote the rearranged pure sum by V_sigma and the r-th smallest original S rank by U_(r). If item i in S is assigned rank r(i), then

    V-V_sigma <= sum_{i in S}(Y_{P(i)}-a U_(r(i)))_+.

This upper bound just charges a possible decrease of a block minimum to every new rank below its original minimum; increases can be ignored. For integer k>=1, convexity gives

    V_sigma^k >= V^k-k V^(k-1) sum_{i in S}(Y_{P(i)}-a U_(r(i)))_+.

Fix a block j and condition on all its original ranks. For 0<=u<Y_j/a, no within-block rank lies below u. Thus the event U_(r)<u is decreasing in the independent outside ranks, with probability at most Pr(Bin(m,u)>=r). The increasing function V^(k-1) has nonpositive covariance with this indicator conditional on the block. Integration yields

    E[V^(k-1)(Y_j-a U_(r))_+]
       <= E[V^(k-1) integral_0^(Y_j/a) a Pr(Bin(m,u)>=r) du].

The right side depends on r, not j, by block exchangeability. Each r=1,...,m is used exactly once. Summing and using sum_r Pr(Bin(m,u)>=r)=m u gives

    E V_sigma^k >= E V^k - k m/(2a) E[V^(k-1)Y_1^2].

For k<=cB, isolate Y_1 in the moment estimate of Section 2; (k-1)/(B-1)<=c, and (2) gives

    E[V^k | sigma]/E V^k >= 1-(k/B)(d/a) M_2(d,c)
                          >= 1-c(d/a) M_2(d,c).              (3)

For k=0 the ratio is one. This argument avoids replacing all touched blocks by deleted-rank blocks.

The same rearrangement directly on W proves

    E[W | sigma] >= B - m m_2/(2a) >= B-2d/(d+2) >= B-2.    (4)

Indeed the decrease is bounded by sum_e w_e sum_{i in S intersect e}(Y_e-a U_(r(i)))_+. Condition on e and use the same binomial bound without a tilt; the integral's expectation depends only on r(i), not e, because each e has size d. The sum of incident weights at each i is one. Then sum over r as above. The new bound B-2 improves the earlier local-mean estimate B-12.

Conditional on sigma, W and V^k are positively associated: generate the sorted S ranks as order statistics of independent uniforms, put them in their prescribed positions, and generate the outside ranks independently. Both W and V^k are coordinatewise nondecreasing functions of these independent generating variables. The elementary association inequality for independent variables follows by iterating the one-dimensional covariance identity. Therefore, for k<=cB when the right side of (3) is nonnegative, apply (3),(4) to each nonnegative order-local summand J_{i,e,f} to obtain

    E[J W V^k]/E[V^(k+1)]
       >= A_d Delta (B-2)/(B+k) [1-c(d/a)M_2(d,c)].          (5)

We used (1),(2).

## 4. Quadratic transportation loss via rank swaps

Fix e,j with positive b_ej and r=r_ej>=1. Let tau swap the r ranks in P_j outside e bijectively with the r ranks in e outside P_j. This is a measure-preserving involution and exchanges Y_j with Y_e. Let D_+=(Y_j-Y_e)_+. Invariance gives the exact cancellation

    E[V^k (Y_j-Y_e)] = E[(V^k-(V after tau)^k)D_+].

For k=0 this is zero. For k>=1, set s=k-1. By convexity the right side is at most

    k E[V^s D_+ (V-(V after tau))_+].

The decrease in the j-th block is at most D_+. In any other block b, charge its possible decrease to every newly inserted rank U_i coming from P_j outside e, by (Y_b-aU_i)_+. Hence it suffices to bound the self term E[V^s D_+^2] and the sum of r cross terms E[V^s D_+(Y_b-aU_i)_+]. These bounds need not assume the outside swapped items belong to different blocks.

For a cross term, hold all ranks except U_i fixed. V^s D_+ is increasing in U_i, whereas (Y_b-a U_i)_+ is decreasing, with Y_b independent of U_i. Opposite-monotonic covariance and direct integration give

    E[V^s D_+(Y_b-a U_i)_+] <= (1/(2a)) E[V^s D_+ Y_b^2].

First bound D_+<=Y_j. Alternatively use D_+<=sum_{x in e outside P_j}(Y_j-a U_x)_+. For each such x, V^s Y_b^2 increases in U_x, while the positive part decreases and Y_j is fixed. The same integration gives

    E[V^s D_+ Y_b^2] <= r/(2a) E[V^s Y_j^2 Y_b^2].

Isolate the two independent blocks j,b in the moment estimate of Section 2 with R=V-Y_j-Y_b. If k=ell-1 and ell<=cB, then s/(B-2)=(ell-2)/(B-2)<=c. The cross sum is bounded by E V^s times

    min( r/(2a) M_1 M_2, (r/(2a))^2 M_2^2).                 (6)

For the self term, conditional on P_j, D_+=(Y_j-a M_r)_+ with M_r the minimum of r independent outside uniform ranks. V^s increases and D_+^2 decreases in the outside ranks. Opposite covariance followed by the one-block moment estimate bounds the self term by

    E V^s E[e^(cY_j) (Y_j-a M_r)_+^2].

The latter expectation has an explicit estimate. Write X=min_{i in P_j} U_i, U=M_r. On U<X put v=(X-U)/(1-U). Their independent minimum densities are d(1-X)^(d-1) and r(1-U)^(r-1). After weighting by a^2(X-U)^2 and changing variables to (U,v), the density is proportional to

    (1-U)^(d+r+1) v^2(1-v)^(d-1).

The integral is 2r a/[(d+2)(d+r+2)]. In the normalized weighted distribution U and v are independent Beta(1,d+r+2) and Beta(3,d), respectively. Since Y_j=a[U+(1-U)v]<=a(U+v), their beta moment expansions give the bound

    T_r=2r a/[(d+2)(d+r+2)] /
        [(1-c a/(d+r+3))(1-c a/(d+3))^3].                 (7)

This uses only (alpha+beta)_p >= (alpha+beta)^p in each beta moment, not a limiting approximation.

Define

    K(d,c)=max_{1<=r<d} { d T_r/r +
                 min(d/(2a) M_1 M_2, rd/(4a^2) M_2^2) }.

Combining (6),(7) with the swap cancellation proves, by the coupling's marginals,

    E[V^k(V-W)] <= k K(d,c) C_P E V^(k-1).

Since C_P<=3 Delta and E V^(k+1)>=B^2 E V^(k-1), this gives

    E[W V^k]/E[V^(k+1)] >= 1 - 3 k K(d,c) Delta/B^2.      (8)

For k=0 the left side equals one. The factor k/B^2, rather than a constant/B, comes from the signed transport cancellation; a one-sided logarithmic comparison would lose it.

## 5. Dual moment comparison and exact constants

For ell>=1 put k=ell-1. Holder's inequality with conjugate exponents ell and ell/(ell-1) (the ell=1 case is equality in the initial inequality) implies

    R_ell^(1/ell) >= E[e^(L/ell) W V^k]/E V^ell
                  >= E[W V^k]/E V^ell + (1/ell) E[J W V^k]/E V^ell.

Using (5),(8), if ell<=cB then

    R_ell^(1/ell) >= 1+(Delta/ell) G_d(B,c),

    G_d(B,c)=A_d (1-2/B)/(1+c) [1-c(d/a)M_2(d,c)]
                 -3c^2 K(d,c).                            (9)

We take B>=100 and c=1/8. The bracket preceding the subtraction is positive (uniformly, M_2<=2/(1-c)^3). It suffices to prove G_d(100,1/8)>1/300 for every d>=2.

For d=2,...,29 replace the infinite positive sum in A_d by its first 40 terms. All remaining quantities in (9) are rational, including the finite maximum defining K. The accompanying [exact rational checker](../sims/rank-swap-early-window-agent58.py) checks all 28 inequalities. For every d>=30, A_d is nondecreasing since both d/(d+1) and s=(d-2)/(d+1) are nondecreasing. To bound K uniformly, put x=r/d. The first term d T_r/r is at most 2/[(1+x)(1-c)^4], because d a/(d+2)<=d and d+r+2>=d+r. The cross term is at most

    min(1/(1-c)^5, x/(1-c)^6).

The sum is convex on [0,1-c] and decreasing on [1-c,1], so

    K(d,c)<=K_*:=max(2/(1-c)^4,
                        2/((2-c)(1-c)^4)+1/(1-c)^5).

Together with M_2<=2/(1-c)^3 and the first 40 terms of A_30, this proves every d>=30 using one additional rational inequality, verified by the same checker. The checker uses fractions only and asserts each inequality strictly; numerical margins are not used in the proof. Thus (9) proves

    R_ell >= (1+Delta/(300 ell))^ell       (1<=ell<=B/8).

When ell>B/100, Delta<=B implies Delta/(300 ell)<1/3, and log(1+x)>=x/(1+x) gives log R_ell>=Delta/400. For ell<=B/100, including ell=0, apply Theorem B of the pinned exponential-clock rounding proof, which already gives log R_ell>=Delta/500. This completes the stated uniform quantitative extension. Even without that earlier early-window theorem, (9) and the elementary ell=0 Jensen bound establish strict comparison throughout the new window.

## Scope and next directions

This is an author-level proof of an early-horizon result, not a proof of the entire finite-order discrete stochastic conjecture. The weighted degree-two and some finite-order higher-degree cases, and fixed-degree eventual all-horizon results, are unchanged. The rank-swap estimate, local-order rearrangement and dual moment comparison are new proof mechanisms relative to the pinned predecessor. The explicit ratio c=1/8 is only a sufficient constant; sharpening the tilted local slack or signed transport may extend it further. Independent mathematical review and scoped literature priority are still required.
