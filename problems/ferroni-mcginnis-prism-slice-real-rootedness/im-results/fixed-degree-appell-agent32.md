# Fixed-degree clipped prism slices: all q=10 and 11 by a finite Appell tail

Agent 32, 13 December 2026. **Author-level proof of an unbounded heterogeneous subclass of Ferroni–McGinnis Conjecture 5.12.** Independent mathematical review and scoped priority requested. This is not a proof of the strengthened quintic squared-variable conjecture.

## Theorem

Clip every positive integral capacity at the positive integral slice level k. Let a_1,...,a_r<k be the active capacities, C=sum a_i<=k, and let f=q+1>=1 remaining capacities be k. For q=10 or 11, for every k>=1 and arbitrary r and active multiplicities, the h-star polynomial is constant or has only distinct strictly negative zeros. Combined with the preceding [q<=7](squared-hyperbolicity-agent32.md) and [q=8,9](quartic-hyperbolicity-agent32.md) theorems, this proves every such slice with at most twelve free coordinates.

The earlier [quintic common-interlacing reduction](quintic-common-interlacing-agent32.md) had three unfinished continuum charts. We bypass them entirely. A finite falling-factorial Appell bound and capacity-sensitive transfer prove all k>=28 for q=10 and all k>=31 for q=11. For the finite complements, the same analytic tests plus exact Sturm exhaust all profiles. No prior fixed-sum theorem is needed for this finite complement.

## 1. Exact cone and finite Appell bound

Use the normalized centered inclusion-exclusion and ordinary-hyperbolic cone of [the rotated-cone proof](rotated-cone-free-range-agent32.md), and the capacity bound and weighted transfer of [the third-range proof](third-range-agent32.md). Put Q=q+1, p=q-1, D0=2k-C=2K. For any residual Ehrhart root m, with R=|m|>0, c=-Re(m)/R, u=1/R, the rotated cone implies

    K R <= Q c/2 + lambda(c,u'),
    v_i=(u_i')^2 = a_i R/2 * (sqrt(a_i^2 R^2-4c a_i R+4)+2c-a_i R).

Here 0<=v_i<=1 and lambda is the largest root of the ordinary hyperbolic monic P_q. For a lower bound a=1 or 2 on every active capacity, define

    F_a(u,c) = (sqrt(a^2-4acu+4u^2)+2cu-a)/2.

As proved in the third-range manuscript, F_a is nonnegative, convex, nondecreasing in u>=0 and F_a/u is nondecreasing for u>0, and

    (sum_i v_i / D0) u^2 <= min((C/D0)F_a(u,c),(r/D0)u^2).    (1)

The exact Appell symbol is G(T)=(cT/2/sinh(cT/2))^(r+Q) product_i sinh(h_i T/2)/(h_i T/2), h_i^2=c^2-v_i. Write log G=sum b_j T^(2j), A_n=n![T^n] exp(zT)G. The recurrence is

    z A_n = A_(n+1) - sum_(2j<=n+1) 2j b_j (n)_(2j-1) A_(n+1-2j).

At a root of A_q choose an index n<q maximizing |A_n/B^n|, B>0. Retain the **finite** falling factorial bound (n)_(2j-1)<=(p)_(2j-1), rather than replacing it by q^(2j-1) and summing an infinite geometric series. The sine product and difference of powers give

    |2j b_j| <= 2 zeta(2j)/(4 pi^2)^j *
        [Q c^(2j) + sum_i v_i sum_(l=0)^(j-1) M^l c^(2j-2-2l)],

where M=max(c^2,1-c^2). Thus for Z=(p/(2 pi B))^2,

    lambda <= B + p/(12B) [Q c^2 E1 + (sum_i v_i) E2],       (2)
    E1 = sum_(j=1)^floor(q/2) s_j Z^(j-1) c^(2j-2),
    E2 = sum_(j=1)^floor(q/2) s_j Z^(j-1) sum_(l=0)^(j-1) M^l c^(2j-2-2l),
    s_1=1, s_j=(2/3)(p)_(2j-1)/p^(2j-1) for j>=2.

Indeed zeta(2)=pi^2/6 and zeta(2j)/zeta(2)<=pi^2/15<2/3 for j>=2. There are no infinite-tail denominator restrictions. All factors in these finite sums are nonnegative.

## 2. Transfer-failure regions, including an improved unit-circle bound

Insert the active factors first. The denominator degree at this point is r+1. If any unit capacity occurs, insert a=1 first to ensure deficit at least two; otherwise deficit at least one. Write N for any lower bound on r+1, N>=2. The [degree-sensitive quadratic transfer](circle-transfer-linear-range-agent32.md) allows a complex pair -alpha+i beta, -alpha-i beta when, for a gamma between 0 and the actual deficit D,

    (alpha-gamma)^2+beta^2 < min(gamma-gamma^2/N_actual,
                                (D-gamma)-(D-gamma)^2/N_actual).

For units and gamma in (0,1], concavity gives the sufficient condition R^2<(1+2alpha)gamma-(1+1/N)gamma^2. For no units choose gamma=1/2, giving R^2-cR<(1-1/N)/4. At any failure with units, either

    u<=2(sqrt(1+1/N)-c),                                     (U1)

or alpha>(1+2/N)/2, c>0 and

    u<2c/(1+2/N),    1-2cu+u^2/N>=0.                        (U2)

These follow by maximizing the first quadratic over gamma in (0,1]; alpha<=-1/2 already implies (U1). In (U2), u<Nc, because 2/(1+2/N)<N. If c^2>1/N, u is therefore at most the smaller quadratic root, 1/(c+sqrt(c^2-1/N)). This is sharper than the earlier estimate (1+4/N)/(2c). Without units the failure bound is

    u<=2/(c+sqrt(c^2+1-1/N)).                                (N1)

These are all failure regions, and the negative-c part of (U2) is empty.

## 3. Exact interval reduction

Put t=p/D0, b=Q/p and L=(R/2)(1-b t c u). The cone budget K R-Qc/2 equals D0 L. In (2) choose B=D0 L/2. If L>0, the bound is strictly below that budget exactly when

    b c^2 w^2 E1 + t (sum_i v_i/D0) u^2 E2/(1-b t c u)^2 <3/4,
    w=t u/(1-b t c u), Z=(2w/pi)^2.                         (3)

Given group constants T>=t, rho>=r/D0, chi>=C/D0, and N<=r+1, the [exact Python certificate](../sims/prism_fixedq_cert32.py) checks (3) on closed dyadic cells [l,h] in [0,1] for c in [l,h] or -c in [l,h]. Use pi0=157/50<pi; every radical is bounded rationally by integer square roots at denominator 10^9.

For nonnegative c use U>=u from (U1),(U2),(N1) respectively:

    2(sqrt_hi(1+1/N)-l),
    2h/(1+2/N), further min with 1/(l+sqrt_lo(l^2-1/N)) if l^2>1/N,
    2/(l+sqrt_lo(l^2+1-1/N)).

Let d=1-b h T U. Require d>0, let W=T U/d. Bound E1,E2 by their nonnegative finite sums with Z=(2W/pi0)^2, c^2=h^2, M=max(h^2,1-l^2). Let

    P=min(chi*(sqrt_hi(a^2-4a l U+4U^2)+2hU-a)/2,rho U^2).

Then an upper bound in (3) is b h^2 W^2 E1* + T P E2*/d^2.

For negative c write v=-c in [l,h]. Use U=2(sqrt_hi(1+1/N)+h) for units, or U=2(sqrt_hi(h^2+1-1/N)+h)/(1-1/N) without units. Here L>0 automatically. Put W=T U/(1+b l T U). The same finite E bounds apply. From (1) and monotonicity of F_a/u,

    t (sum v_i/D0) u^2/(1+b vtu)^2
    <= min(chi F_a(U,-v)/U,rho U) * w(1-b v w).

The factor w(1-b v w) is at most Wstar(1-b l Wstar), where Wstar=min(W,1/(2b l)) if l>0 and Wstar=W if l=0. Bound the first factor by

    P=min(chi*(sqrt_hi(a^2+4a h U+4U^2)-2lU-a)/(2U),rho U).

The upper bound is b h^2 W^2 E1* + P Wstar(1-b l Wstar) E2*. Every successful terminal cell must satisfy the strict rational inequality <3/4. Both children of each failed interval are processed, to depth 12 for infinite-tail groups and 10 for finite groups. A resource/depth failure is never accepted. These bounds are nondecreasing in T,rho,chi, so a group proved for fixed C,r,a at k is proved for all larger k.

For real residual roots, exactly as in Section 6 of the third-range proof, c=-1 excludes positive roots since v_i=0. A negative real root with R>=1 if no unit, or R>=2 if units, has all v_i=0 and implies K R<=q. Thus D0>2q guarantees admissible real linear factors. Zero is excluded by E(0)=1. Consequently a passed group with D0>2q proves the entire stated profile class by quadratic and linear transfer; deficit and denominator degree never decrease.

## 4. Infinite-tail groups and complete finite enumeration

For k>=k0>2q we have D0>=k>=k0. For r=1,...,k0-1 use N=r+1, T=p/k0, rho=min(r/k0,1/a), chi=1. The last group r>=k0 uses N=k0+1, rho=1/a. For each of these use a=1 if units, a=2 otherwise. The r=0 case is the simplex factorization E(m)=product_(j=1)^q(km+j)/q!; insert factors in increasing j/k. Every time j/k equals the current integer deficit the latter increases by one, so each factor is admissible for every k, not just the tail.

All groups passed:

| q | k0 | groups | accepted terminal cells | upper bound ceiling / 10^6 |
|---|---:|---:|---:|---:|
| 10 | 28 | 56 | 907 | 749120 |
| 11 | 31 | 62 | 986 | 749685 |

For each k<k0 enumerate every nondecreasing positive partition of C=0,...,k, omitting entries >=k (already free after clipping). The [group enumerator](../sims/prism_fixedq_groups32.py) first uses the proven r=0 rule, the [equal-active theorem](equal-active-complex-disks-agent32.md) (q<=3K for units, q<=K otherwise), and the exact [componentwise endpoint criterion (B)](centered-barrier-review-agent32.md), k tau>=q+sum min(a_i tau,1), tau=min(1,2/max a_i). Otherwise use the present group bound with T=p/D0, rho=r/D0, chi=C/D0, N=r+1, a=1 or 2, provided D0>2q. A previous successful group with identical C,r,a remains proved at larger k. All remaining profiles are emitted for direct integer Sturm computation. No finite profiles are omitted using conjectures or floating-point evidence.

| q | finite profiles | omitted by proved criteria | direct residuals | total h-star degrees | independent composition-DP values |
|---|---:|---:|---:|---:|---:|
| 10 | 67837 | 56644 | 11193 | 194847 | 1701 |
| 11 | 137948 | 118805 | 19143 | 368341 | 3217 |

## 5. Exact faster residual evaluator and Sturm certificate

The [C++ GMP code](../sims/prism_fixedq_sturm32.cpp) avoids expensive high-dimensional composition DP except for independent checks. By exact centered inclusion-exclusion, valid because C<=k, with h_i(m)=1+a_i m, z'=Q+D0 m,

    E(m)=prod_i h_i(m) / 2^q * [T^q] exp(z'T)
                 (T/sinh T)^(r+Q) prod_i sinh(h_i T)/(h_i T).

Let L0=30030. Replace T by L0 T and use the exact coefficients c_j of log(sinh T/T), namely 1/6,-1/180,1/2835,-1/37800,1/467775,-691/3831077250,2/127702575. These follow from the series of coth T-1/T, or direct formal division of sinh and cosh. All c_j L0^(2j) are integers. The log-symbol coefficients b_j(m)=c_j L0^(2j) [sum h_i(m)^(2j)-(r+Q)] have integral polynomial coefficients obtained by ordinary binomial expansion and the power sums of a_i. Construct A_0=1 and

    A_(l+1)(m)=L0 z' A_l(m)+sum_(2j<=l+1) 2j b_j(m)(l)_(2j-1) A_(l+1-2j)(m).

Then E(m)=A_q(m) prod h_i(m)/[q!(2L0)^q]. Evaluate by exact Horner at m=0,...,n-1 with n=r+q+1; require exact divisibility and E(0)=1. Compute the h-star coefficients H_i=sum_(j=0)^i(-1)^j binom(n,j) E(i-j). Check H_i>=0 and the exact codegree delta=max(ceil(n/k),2 if any unit capacity, otherwise 1); H degree n-delta. The composition-DP check recomputes E(m) independently for every m in every 127th emitted profile.

For the Sturm count use primitive positive-content division and a positive leading divisor to compute signed pseudo-remainders. Each pseudo-division step multiplies by a positive leading coefficient, so the resulting remainder differs from the rational remainder only by positive scaling. Negating the remainder gives the ordinary Sturm chain with positive rescalings. A premature zero remainder fails, and a final nonzero constant proves square-freeness. The sign variations at negative infinity minus those at zero must equal the degree. This certifies distinct strictly negative roots; positive constants pass.

Reproduce in the sims directory:

    python prism_fixedq_cert32.py 10 11
    python prism_fixedq_groups32.py 10
    python prism_fixedq_groups32.py 11
    g++ -std=c++17 -O3 prism_fixedq_sturm32.cpp -lgmpxx -lgmp -o prism_fixedq_sturm32
    ./prism_fixedq_sturm32 10 residual10.txt
    ./prism_fixedq_sturm32 11 residual11.txt 0 10000
    ./prism_fixedq_sturm32 11 residual11.txt 10000 15000
    ./prism_fixedq_sturm32 11 residual11.txt 15000 19143

All four direct runs passed. q=11 shard degrees 165908,100610,101823; independent DP counts 1486,876,855. The exact rational certificates, partition coverage and signed Sturm computations are computational proof components, not fully Lean-formalized. The generic checker also permits further q (C++ up to q=15); higher finite complements were not required for this theorem.

## Status

This establishes the heterogeneous f<=12 subclass without needing to complete the quintic strengthened-cone certificates. The full squared-variable quintic problem and unrestricted individual prism-slice conjecture remain open. No original solution count changes. Independent review requested, particularly of the finite Appell coefficient bound, improved U2 region, complete group covering, exact symbol normalization and Sturm implementation.
