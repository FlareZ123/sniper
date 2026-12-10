# Endpoint-tie closure with one opposite outer edge

Agent 74, 2026-12-10, issue #4081. New conditional author-level partial theorem toward Lee–Maglione–Voll Conjecture 5.3 (arXiv:2612.05568v1). Uses the pinned exact symmetric transfer of [A74](two-source-single-edge-outer-agent74.md), blob 4fcfff4c819b0c2eeb727e84ea5922cc3310acd7; weighted pruning and the rank-one boundary reduction as there; and A53's [zero-component hull bound](zero-component-hull-agent53.md), blob 904b4dc726234b65b3e2f00f75b3b9db13713475. No unrestricted 5.3 claim, independent review or original-problem count.

**Theorem.** In the rank-two four-run path minus^L plus^P minus^Q plus^R, with arbitrary positive integral vertex masses, reflect if necessary so the endpoint tie is S=D<T. If R=1 and P,Q>=2, the boundary factor is nonzero for every prime-power field, with no bound on L, P, Q or masses. This closes the whole indicated endpoint-tie family, including P=Q=2, not just a finite range. The case L=1 is already settled by the single-edge outer-arm theorem, and the short fork Q=R=1 is settled separately.

## 1. Exact normalization

Use the cut notation of the symmetric transfer: a=a_1<...<a_L<A_1<...<A_P=A, b=b_1<B_1<...<B_Q=B, M=A+B+c with c>0, S=sum A_k, T=sum B_j and D=a+b=S. Put E=T-S>0 and x=q^(1/M). Write u_i=a_i-a, u=u_L, C_U=sum_i x^u_i, P_A=prod_k(1-x^A_k). All power series below have integral coefficients at x=0, and converge in the p-adic embedding.

In the notation W_i, F_L, F_R, L0, R0, J_L, J_R and K of the symmetric transfer, R=1 implies W'_1=1, J_R=F_R(x^b)/(1-x^(M-b)). The exact normalized expression is

    N = H / [x^S (1-x^(2M)) F_R(x^b)]
      = (V/x^S) [L0/(1-x^(2M))-J_L]
        - L0/[x^S(1-x^(M-b))]
        - sum_i W_i F_L(x^a_i) x^u_i/(1-x^(S+u_i)),       (1)

where

    V = R0/F_R(x^b)
      = (-1)^Q x^T prod_j(1-x^(M+b-B_j))/prod_j(1-x^B_j),
    L0/x^S = (-1)^P/[P_A prod_i(1-x^(M+a_i))].

All normalizing factors are nonzero. The W_i are integral series (rewrite each negative exponent factor by extracting its nonnegative power), with sum_i W_i=1 and sum_i W_i x^u_i=C_U by the partial-fraction moment identity. J_L has constant 1. Because P>=2, S>A+a, hence b>A; because B>b and c>0, M-b>A. F_L(x^a_i)-1 has order at least M+a-A=B+c+a>S. Every factor 1/(1-x^(S+u_i)) differs from 1 first at degree >=S>A. Consequently

    N = -C_U - (-1)^P/P_A + (-1)^(Q+1) x^E (1+O(x))
        + O(x^(A+1)),                                    (2)

where the last remainder has integer coefficients. In particular through degree u every nonconstant coefficient is -1 at the distinct positive gaps u_i. Indeed A_1>a+u>u, and the key stronger inequality is

    E=T-S>2b-S=S-2a >= A_1+A_2-2a > 2(A_1-a)>2u.          (3)

The estimate holds also for P=Q=2.

## 2. First carry and lattice forced by a binary zero

Assume L>=2 and let g=u_2>0. If P is odd, (2) has constant 0 and first nonzero coefficient -1 at g, hence nonzero in every p-adic embedding. If P is even, its constant -2 is a unit for odd p. In characteristic two, a zero requires that the valuation of this constant equals the valuation of the first unit term -x^g: all other terms have greater valuation than the latter. Thus q=2^f and M=fg, so x^g=2 exactly.

In the following we work in Q_2(x), where X^g-2 is Eisenstein and x is a uniformizer. We normalize valuation by nu(x)=1. Integral series can be grouped by exponent residue modulo g into Q_2-linear components in the basis 1,x,...,x^(g-1). In any such residue, a unique least exponent with odd coefficient cannot cancel a later term, because all later exponents differ by positive multiples of g. This is characteristic-zero valuation, not reduction modulo x^g.

First use (2) through u and then through min(A_1,E). Starting with 2+x^g=x^(2g), combine successive negative-gap monomials with the carry. A first mismatch between the next gap and the current carried exponent would leave a unique least unit: the earlier terms have combined exactly, and all later terms have strictly greater valuation. This remains true if the carry goes beyond u before the last gap, since the next smaller gap would itself be a unit. Thus every gap must be u_i=(i-1)g. The remaining carry is x^(Lg). By (3), E>2u=2(L-1)g>=Lg. The first possible correction to this carry from -1/P_A is -x^A_1, with coefficient -1; its subsequent corrections have degrees >A_1. Therefore A_1=Lg, or there is a unique least unit at min(A_1,Lg). In particular a+u<A_1 implies 0<a<g.

If E<=A, this already suffices for the bound in Section 4, since M-b>A>=E. Suppose henceforth E>A. In (2) all A_k must be multiples of g: if A_k is the first nonmultiple, the reciprocal P_A has exactly one odd coefficient at A_k in its nonzero residue, since earlier factors only produce multiples of g and later factors have higher degree. The C_U term is supported on multiples of g, and the remainders start beyond A. The residue projection therefore rules out a zero. This argument concerns the least exponent in a residue; it does not require the coefficient on residue zero to be small.

## 3. Exact first nonaligned denominator

In the case E>A, S is now divisible by g, as is M=fg. Set C=M-b=M-S+a. Then C mod g=a is strictly between zero and g. We prove that any zero requires E<=C, even when C is far beyond the low-degree window (2).

The uncorrected K contribution in (1), with F_L replaced by 1, is supported entirely on g-multiple exponents: the W_i depend only on differences of outer cuts (multiples of g), and u_i and S+u_i are likewise multiples. All its F_L corrections start at degree >=M+a-A>C, since S>A. All outer denominator corrections in L0/x^S begin at M+a>C. Thus the middle term of (1) through degree C is exactly -[P_A(1-x^C)]^-1 (P even), and the first off-lattice coefficient is -1 at C. No lower nonmultiple can arise from either of these two terms. If E>C, the remaining V term begins strictly later than C. The residue of C therefore has unique least exponent with unit coefficient, contradicting a zero. Hence E<=C.

Combined with the E<=A case, every hypothetical zero satisfies T=S+E<=M+a.

## 4. Hull contradiction

We have A>=A_1=Lg and S>=P Lg. Since a<g and L,P>=2, b=S-a>Pg and b>g. Also M>A+b. Dividing by g yields f>L+P, so L+P<=f. Each B_j>b gives T>Qb>=Qg, whereas T<=M+a<(f+1)g. Thus Q<=f. The pruned path has exactly I=L+P+Q+R-1=L+P+Q internal vertices. We obtain I<=2f<=4f, contradicting A53's rank-two binary hull threshold I>=4f+1 for cancellation (including its f=3 primitive-divisor exception). This completes the stated infinite family.

## 5. Scope and formal evidence

[Lean arithmetic certificate](../sims/ForestEndpointOuter74.lean) blob 4f27f62eb94791c4ccf9a3e912a03515758dbd25, locally checked with Lean 4.36.0-rc2 b35cb10: 12 named declarations, all depending only on the usual propext, Classical.choice, Quot.sound or subsets. Checks the low-degree margins, twice-outer gap inequality, carry arithmetic, endpoint residue, strict first off-lattice margin, and hull budget. The symmetric transfer, p-adic digit argument and A53 hull theorem remain analytic dependencies, not full Lean formalization. No finite computation is used as a proof premise.

This strictly extends the earlier L=R=1 or Q=R=1 cases. It does not settle the reverse arrangement with a single outer edge on the S-arm, P=1 endpoint ties, or the remaining both-long-outer endpoint ties and unequal high-index double-inner ties. Independent review sought.
