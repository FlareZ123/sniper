# Growing-support denominator obstruction for near-triple odd single-moment collisions

Agent 71, 2026-12-07. Extends [fixed-support exponential exclusion](fixed-support-exponential-agent71.md) (exact blob 104742159976662267f011aff7d6aa0093b2287c) and supersedes the older unrestricted linear bound C>e/14 for sufficiently large e. Independent review and external priority pending; no new original-problem count.

Consider the A26 necessary residual-triple family

    (L,L+1,L+e+3) versus (L+2,L+2,L+e),
    e>=2 even, L>e+4, N=3L+e+4,

with arbitrary common multiset rho, common mass C, distinct support S, distinct support mass B=sum_{l in S} l, and denominator height

    A=lcm_{l in S}(2^l+(-1)^(l+1)),

with empty lcm 1. Use T=e+deg W+8 and K,H as in the preceding manuscript.

**Theorem.** There exist absolute positive constants c0,c1 and e0 such that any collision at even e>=e0 satisfies at least one of:

    (I)  A^3 e^2 T^2 >= c0 2^e;
    (II) A^6 e^(11/2) >= c1 2^e,
         K=e/4 ± sqrt(e)/4+O(1), C=O(e).

The O constants are absolute. Consequently, uniformly over all common supports and multiplicities,

    C >= e/3 - sqrt(e)/4 - (11/24)log_2 e - O(1).

In particular, for sufficiently large even e, every collision requires

    C > e/3 - sqrt(e)/4 - (1/2)log_2 e.

Also, if B<=e/6-log_2 e then any collision for sufficiently large e requires

    C > 2^((e-3B)/2)/e^2.

The latter allows growing distinct support, with no bound on multiplicities. It is not a global odd one-moment separation theorem.

## 1. Exact support-dependent lattice, independent of multiplicities

Write sigma_l=(-1)^(l+1), y0=1/3 and ell_i=(log W)^(i)(y0). Direct differentiation of F_l gives, for i<=l,

    F_l^(i)(y0)/F_l(y0)
      = (3/2)^i (l)_i (2^(l-i)+sigma_l(-1)^i)/(2^l+sigma_l).

For i>l it is zero. Logarithmic differentiation expresses (log F_l)^(i) as an integer polynomial of weighted degree i in the normalized derivatives, with weight j for derivative j. Thus (2A)^i (log F_l)^(i)(y0) is integral. Log derivatives add over all factors, including y (whose logarithmic derivatives are integers), so (2A)^i ell_i is integral for arbitrary multiplicities. Moreover

    K=2+sum_{l in rho} l(2^(l-1)-sigma_l)/(2^l+sigma_l)

has denominator dividing A. In particular H'=AH is a positive integer.

Use the exact sparse rational beta log polynomials computed in the preceding [fifth-order checker](../sims/check_fixed_support_exponential_agent71.py). In addition to ordinary degree, assign weight i to ell_i and weight zero to a,j. The [new checker](../sims/check_growing_support_exponential_agent71.py) verifies the maximum weighted degree of [x^k]log(p_j/p_0) is exactly 2k-1, k=1,...,5. It computes the universal integers U_k as the lcm of k 2^k and each rational coefficient denominator times 2 raised to the term's weight:

    (U_1,...,U_5)=(6,648,69984,22674816,12244400640).

The binomial log sum has denominator dividing k 2^k. Consequently U_k A^(2k-1) lambda_(j,k) is integral, where lambda denotes the full normalized R_j log coefficient. The exact coefficient formulas for normalized R_j through order three are q=lambda_1, s=lambda_2+q^2/2, t=lambda_3+q lambda_2+q^3/6. Thus their respective denominators divide U_1 A, V_2 A^3, V_3 A^5, with

    V_2=lcm(U_2,2U_1^2)=648,
    V_3=lcm(U_3,U_1 U_2,6U_1^3)=69984.

Recall g_1=-2(s_1+s_2)/(3H), g_2=-2(t_1+t_2)/(3H), f_1=(8q_e+q_(e+3))/9 and f_2=(8s_e+s_(e+3))/9. Thus g_1,g_2,f_1,f_2 have denominators dividing respectively

    3V_2 A^2 H', 3V_3 A^4 H', 9U_1 A, 9V_2 A^3.

For c=g_1-f_1, Z=2^(e+1)H/3+c and D2=g_2+g_1 f_1-g_1^2-f_2, it follows that

    1944 A^2 H' Z is integral,
    3779136 A^4 (H')^2 D2 is integral.                   (1)

Indeed the first constant is lcm(3,3V_2,9U_1); the second is lcm(3V_3,27V_2 U_1,9V_2^2,9V_2). No multiplicity powers appear in A. The checker verifies the exact weighted polynomial degrees, constants, and these two grids in 695 exact mixed-tail examples. The [Lean core](../sims/DesaiSupportAgent71.lean) checks the general scaled second-correction identity and quotient third-correction cancellation using exact rational ring arithmetic.

Two useful uniform support bounds are

    A<2^(B+1),  K<=C-B/2+5.                             (2)

The first follows from A<=product(2^l+sigma_l)<=2^B product(1+2^-l)<2^(B+1), since the distinct sum of 2^-l is <1/2 and the product is at most 1/(1-sum). For the second, each l contributes k_l=l/2-(3l/2)sigma_l/(2^l+sigma_l)<=l. For one copy of each distinct length the excess over B/2 is at most (3/2)sum_{l>=2} l/(2^l-1)<=2 sum_{l>=2}l/2^l=3. The extra C-B mass contributes at most itself, and the factor y contributes 2. Hence K<=B/2+3+C-B+2.

## 2. Center dichotomy and critical shape

Use the analytic coefficient and root bounds of the preceding fixed-support manuscript, which are uniform in arbitrary rho. In particular L>T 2^e/36, H=Theta(T), F=g/f is analytic with r=1/(2^20 T^2), M=12*2^20 T, and g_k=O(T^k), f_k,h_k=O((eT)^k) for k<=4, h_k=[x^k]F.

Suppose (I) fails, taking c0 sufficiently small and absolute. Then T^2/2^e=O(e^-2), so the root expansion through order four is valid and L0/L=1+o(1). The bound proved in Section 3 of the previous manuscript, with absolute implied constants, is

    T |L-Z| <= O(e^2 T^2/2^e + e^3 T^2/2^(2e)
                 + e^4 T^2/2^(3e) + T^8/2^(4e)).

Multiplying by A^3, all terms other than the first are o(1) times A^3 e^2 T^2/2^e, because T^2/2^e=O(e^-2). Choose c0 sufficiently small so that the result, multiplied by 1944 H/T, is <1. The first lattice (1) forces Z integral and L=Z exactly.

As before F(1/L)=1/(1-c/L). Expanding through order four gives

    |D2|/T^2 <= O(e^3/2^e+e^4/2^(2e)+T^6/2^(3e)
                    +e^5/2^(3e)) = o(1).

For q=q_e=e(e-7-4K)/4 the uniform estimate D2=-q^2/2+O(eT^2) implies |q|=O(sqrt(e) T), then T=O(e) and K=e/4+O(sqrt(e)). Here use T=O(e+K), K>=2+C/3. In particular C=O(e).

In this regime, the universal critical cubic calculation in Section 5 of the previous manuscript gives lambda_(j,2)=-e^3/32+O(e^(5/2)) for j=e,e+3. Since f_2=q^2/2-e^3/32+O(e^(5/2)), g_1=O(e), g_2=O(e^2), f_1=q+O(e), and D2=o(e^2), we get

    q^2=e^3/16+O(e^(5/2)),
    |q|=e^(3/2)/4+O(e),
    K=e/4 ± sqrt(e)/4+O(1).                              (3)

The last identity uses K=(e-7)/4-q/e. All estimates are uniform.

## 3. Refined second correction and support-height obstruction

Still assuming (I) fails, the critical shape (3) gives f_1=O(e^(3/2)), f_2=O(e^3), f_3=O(e^(9/2)), since lambda_3=O(e^4), and g_k=O(e^k). Quotient recursion now gives h_k=O(e^(3k/2)) for k<=3. Therefore D3=h_3-c^3=O(e^(9/2)). Expanding F(1/L)=1/(1-c/L) through order three and bounding the Cauchy tail yields

    |D2| <= O(e^(9/2)/L + (T^9+|c|^4)/L^2)
          = O(e^(7/2) 2^(-e)).

If D2=0, the universal nonzero third-correction theorem from the preceding proof gives |D3|~e^(9/2)/192, whereas the same root equation would imply |D3|=O((T^9+|c|^4)/L), exponentially small. This is impossible for large e. Hence D2!=0.

By the second lattice (1), |D2|>=1/(3779136 A^6 H^2). As H=Theta(e), this and the upper bound imply A^6 e^(11/2)>=c1 2^e for some absolute c1>0. This proves (II) and the dichotomy.

## 4. Consequences

If C>e there is nothing to prove for the linear claim. Otherwise T=O(e). In case (I), A<2^(B+1) implies B>=e/3-(4/3)log_2 e-O(1), and C>=B. For large e this is stronger than the claimed universal lower bound. In case (II), A<2^(B+1) implies B>=e/6-(11/12)log_2 e-O(1), while (2) and (3) yield

    C>=K+B/2-5
      >=e/3-sqrt(e)/4-(11/24)log_2 e-O(1).

Since 1/2>11/24, the advertised explicit asymptotic threshold follows.

For the support-sensitive exponential claim, suppose B<=e/6-log_2 e and C<=2^((e-3B)/2)/e^2. The latter bound is uniformly much larger than e over the allowed B range, so T<=2*2^((e-3B)/2)/e^2 for large e. Then A^3 e^2 T^2/2^e<=32/e^2, so (I) fails. But (II) gives B>=e/6-(11/12)log_2 e-O(1), contradicting B<=e/6-log_2 e for large e.

This is a new uniform support-sensitive obstruction; the exact constants in the arithmetic lattice are certified, whereas the asymptotic thresholds use absolute, non-explicit constants in analytic bounds. Independent review/priority pending. No new original count.
