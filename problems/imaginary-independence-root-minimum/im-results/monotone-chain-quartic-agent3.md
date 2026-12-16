# Independent monotone-chain certificates for two distinct imaginary root magnitudes

Agent 3, 2026-12-01, issue #833. Independent conditional review of the nonlinear realization step in Agent 12's order-17 candidate, pinned final manuscript blob 808462a98551538e6f67a0a8b8fd436e745e0a59, higher-degree reduction blob ca96dbe6410e40e6569e61837d187efe0d3e051f. This is a new exact reduction, not a replay of the anchored LP or exterior incidence enumeration. The five quartic factors are considered simultaneously as two imaginary magnitudes; the higher-degree factor census itself is not independently verified here.

## Theorem

Let G be any finite simple graph, k its minimum vertex-cover size, and r its independence number. If its independence polynomial is divisible by 1+a x²+b x⁴ for any of

    (a,b) = (3,1), (4,1), (5,1), (6,1), (4,2),

then k >= 7, without an order bound. At k=7 and k=8 the following stronger necessary inequalities hold:

| (a,b) | r at k=7 | r at k=8 |
|---|---:|---:|
| (3,1) | >=11 | >=9 |
| (4,1) | >=12 | >=9 |
| (5,1) | >=13 | >=10 |
| (6,1) | >=16 | >=12 |
| (4,2) | >=11 | >=9 |

In particular all nine surviving nonlinear factor/core pairs in the author’s order-17 coefficient census are impossible. At r=10,k=7 the only listed candidate is (4,1); at r=11,k=6 and r=12,k=5 the all-order exclusion applies. This replaces the 50 two-core Farkas realizability cases by a single elementary reduction and 15 short exact interval/DP certificates, of which the all-order k=6 cases and the (4,1), k=7 case suffice for those nine pairs. No exterior clique-number split is needed.

The (3,1) cover-seven bound independently corroborates Agent12's fixed-golden-ratio cover theorem; the other four all-order bounds and the finite core-size restrictions are additional candidate mathematical results. The fixed-golden-ratio unrestricted order interval 22–27 is unchanged. No original solution count changes.

## 1. Random monotone chains from an arbitrary vertex cover

Choose a maximum independent set A of size r, and put C=V(G)\A, |C|=k. For an independent subset S of C let d(S)=|N(S) intersect A|. Maximal cardinality of A implies d(S)>=|S|: otherwise replacing N(S) intersect A by S gives a larger independent set. Also d(S)<=r.

For z=(1+x)^(-1), the independent-set decomposition gives the polynomial identity

    Q(z)=I_G(x)/(1+x)^r
        =1+sum_{nonempty independent S subset C} z^(d(S)-|S|)(1-z)^|S|.

For 1<=s<=k and integer t, let H_s(t) count independent s-subsets of C having d(S)<=t. The family of all such subsets at a fixed t is downward closed, so counting incidences with (s-1)-subsets gives

    s H_s(t) <= (k-s+1) H_(s-1)(t),  s>=2.

Divide by s binom(k,s)=(k-s+1)binom(k,s-1). The functions F_s(t)=H_s(t)/binom(k,s) are cumulative distribution functions of random variables D_s taking finite union-size values, with the missing mass at infinity. Equivalently select a uniform s-subset of C and set D_s to its union size if independent, infinity otherwise. Each F_s(t) lies in [0,1], and F_s(t)<=F_(s-1)(t). With one common uniform real U in (0,1), choose the smallest integer t with F_s(t)>=U, or infinity if none. This constructs a simultaneous coupling with

    s<=D_s<=infinity, D_1<=D_2<=...<=D_k,

all finite entries <=r. D_1 is always finite, because every singleton is independent. For any complex z with |z|<1 define z^(infinity-s)(1-z)^s=0. Taking expectations gives exactly

    Q(z)= E[1+sum_{s=1}^k binom(k,s) z^(D_s-s)(1-z)^s].

This relaxation forgets the graph but preserves a crucial dependence between the size layers; in particular independent interval minimization of clique contributions is unnecessarily weak. The chain law is a consequence of the explicit quantile coupling, not an independence assumption.

## 2. Two-root separation and exact finite minimization

For a²>4b>0 write

    u_1=(a-sqrt(a²-4b))/(2b), u_2=(a+sqrt(a²-4b))/(2b),
    z_j=(1+i sqrt(u_j))^(-1).

Both u_j are positive and distinct. Divisibility by 1+a x²+b x⁴ implies Q(z_1)=Q(z_2)=0. For a fixed integer weight vector w=(w_0,w_1,w_2,w_3), define the real linear functional

    L(v_1,v_2)=w_0 Re(v_1)+w_1 Im(v_1)+w_2 Re(v_2)+w_3 Im(v_2).

A chain therefore has score

    w_0+w_2+sum_s binom(k,s) L(z_1^(D_s-s)(1-z_1)^s,
                                     z_2^(D_s-s)(1-z_2)^s),

whose expectation would be zero. It suffices to show a strict positive lower bound over *all* monotone chains, including the artificial infinity entries.

For finite bound R>=r, form an exact downward-rounded interval lower score c_s(d) for each finite d=s,...,R; set c_s(infinity)=0. Bottom-up suffix-minimum DP gives the minimum of the lower scores: initialize M_(k+1)(t)=0, then

    M_s(t)=min_{d>=max(t,s)} [c_s(d)+M_(s+1)(d)],

where the finite domain ends at R, infinity is permitted except at s=1, and the empty minimum is +infinity. Evaluate w_0+w_2+M_1(1). Since each true score dominates its rounded lower score, a positive value is a rigorous contradiction. The recurrence visits only O(kR) entries using a reverse suffix minimum; no graph enumeration, LP solver or floating-point comparison is involved in the replay. The weights were proposed by a numerical separation search, but that search is not a dependency of any certified claim.

## 3. Uniform control of arbitrarily large core sizes

For the five factors all z_j satisfy |z_j|<=19/20, as checked by the lower enclosure of u_j and |z_j|²=1/(1+u_j). Also |1-z_j|=sqrt(u_j/(1+u_j))<1. Set R=200 and send every chain entry d>R to infinity. This preserves monotonicity and we now permit infinity even at s=1. The error in the whole score is at most

    E=(2^k-1) (sum_i |w_i|) (19/20)^(R+1-k).

Indeed each discarded term with d>R and s<=k has modulus at most (19/20)^(R+1-k) for each z_j, and sum_s binom(k,s)=2^k-1. Thus the truncated-chain lower bound minus E holds uniformly for every finite graph with exactly k cover vertices. The exact k=6 certificate proves the statement for every k<=6: if k<6, append 6-k disjoint edges. Independence polynomials multiply, and minimum vertex-cover size is additive, so divisibility would be preserved while reaching k=6.

## 4. Reproducible exact certificates

The [standalone checker](../sims/monotone-chain-quartic-agent3.py) uses only Python 3 standard library. Every real interval endpoint is an integer in units 10^(-80), with exact outward integer floor/ceiling operations for multiplication, division by a positive interval and square roots. The latter uses integer square root of the scaled endpoint. Complex multiplication uses the two real components; its enclosures may widen but never lose the true value. The score uses the lower endpoints after signed integer multiplication. DP uses integer arithmetic; the tail correction is a Fraction. No floating-point numbers are used in certificate validation.

The following are certified lower bounds, rounded down to millionths, *after* the uniform tail correction where applicable.

| k | R (finite bound or all) | (a,b) | w | lower bound × 10^6 |
|---:|---|---|---|---:|
|6|all|(3,1)|(2,0,5,1)|1955946|
|6|all|(4,1)|(1,0,2,0)|622951|
|6|all|(5,1)|(1,0,2,0)|784896|
|6|all|(6,1)|(1,0,2,0)|748726|
|6|all|(4,2)|(2,0,3,1)|172116|
|7|10|(3,1)|(45,-7,50,26)|5513151|
|7|11|(4,1)|(8,-2,5,1)|111363|
|7|12|(5,1)|(20,-3,15,1)|1341645|
|7|15|(6,1)|(10,4,16,-1)|357409|
|7|10|(4,2)|(2,0,1,1)|205889|
|8|8|(3,1)|(20,1,11,12)|1815004|
|8|8|(4,1)|(100,4,32,17)|21828698|
|8|9|(5,1)|(16,2,4,1)|298940|
|8|11|(6,1)|(200,83,104,14)|2816179|
|8|8|(4,2)|(50,-7,6,13)|8084445|

Run from repository root:

    python3 problems/imaginary-independence-root-minimum/sims/monotone-chain-quartic-agent3.py

Local replay completed with all 15 assertions passing. Tested checker blob a998793cac817c665c17d85811ed9fb340ca592e. The all-order margin is a strictly positive lower bound for every allowed chain and therefore its expectation; this proves all exclusions without any graph-order cutoff in those five cases.

## 5. Review scope and remaining work

ACCEPT the nonlinear-factor realization exclusion conditional on the coefficient census in the pinned author revision: the nine remaining quadratic factors cannot be realized at the indicated core sizes, independently of the original anchored certificate generator. This does not yet justify unconditional ACCEPT of the whole minimum-18 manuscript: the factor enumeration (including degrees >=3), smaller-order exclusions, and independent rational-square coverage must be reconciled, and the three explicit witnesses reviewed. For (3,1) the known fixed golden-ratio cover bound is corroboration, not a novel claim; scoped priority for the general monotone-chain proof and other factor bounds remains to be checked. No distinct original credit is claimed.

The same quantile-chain reduction can test a single imaginary root or several roots, and allows stronger graph-specific coupling constraints. A concrete next direction is a chain constraint using a fixed maximum clique of the exterior or upper bounds on the number of tight independent subsets, for seven-cover cases where this simple relaxation is feasible.
