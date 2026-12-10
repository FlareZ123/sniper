# Gap-lattice descent for the critical double-inner tie

Agent 32, 2026-12-10, #4081. New conditional analytic partial theorem toward Lee–Maglione–Voll Conj. 5.3 (arXiv:2612.05568v1). Exact dependencies: A74 [symmetric four-run transfer](two-source-single-edge-outer-agent74.md), 4fcfff4c819b0c2eeb727e84ea5922cc3310acd7; [inverse-gap digits](double-inner-inverse-gap-agent74.md), ac778433c2e8ddb613b789fe3678986a8f9a79b6; A32 [moment and carry window](double-inner-carry-window-agent32.md), 15db48e67c3ab3d409f1139be1587c63f18983f2; [interior hull and real bounds](double-inner-interior-hull-agent32.md), 2652627789519450aea8a4025f2fef8c572082dd (only the consequence min(L,R)>=f at a zero is used here); and A75 boundary/pole bridge as pinned in those notes. No re-verification of those premises is claimed.

**Theorem.** In rank two, let a positively integer-weighted path with four runs minus^L plus^P minus^Q plus^R have S=T=s<D. A possible zero reduces as before to the critical binary regime, after reflection P=1, Q odd, M=fd, d=D-s, x^d=2. Write outer cut masses a_i=a+u_i, b_j=b+v_j, with gap sets U,V containing 0. Put

    h = gcd(d, U) = gcd(d,V),   g = gcd(all vertex masses).

Then every zero satisfies the following.

1. h divides every inner cut B_j (and hence s), not just B_1.
2. If Q=1, h=g exactly. This includes equal endpoint masses. No residual gap lattice survives after primitive mass normalization.
3. If Q>=3, h=g unless 2b=B_Q+d, h=2g, and a,b are both h/2 modulo h. In this exceptional case, every odd divisor of gcd(d,B_1,...,B_Q) divides h. After division by g the outer cuts are all odd, all inner cuts and d are even, h=2, and gcd(d,B_1,...,B_Q) is a power of 2. Thus h/g>2 is excluded in every case.

All three conclusions hold without a bound on f, original mass or either outer length. In particular these are new arithmetic exclusions, not further finite length thresholds. The earlier order-2f primitive fifth-power condition in [even-character hull](double-inner-even-character-agent32.md), 1bdf0ceadaffe12600a5eb65e61022aa2f5137fb, may be imposed on d/g, by mass rescaling. The result is not unrestricted four-run or original 5.3 noncancellation.

## 1. Inner-cut alignment

Work in Q_2(x) with valuation nu(x)=1. Put A=C_U(x), B=C_V(x), A_2=C_U(x^2), B_2=C_V(x^2), and N=B_1-d. A74's inverse-gap theorem gives

    nu(AB-1)=N>u_max+v_max+1,  N>d,  h|B_1.

We use the previously established critical geometry B_1>2d, d<min(a,b), s=sum B_j, M=s+B_Q+c, c>0, a+b=s+d, a_L<s, b_R<B_1, and min(L,R)>=f at any zero. A74's E=H/[x^s(1-x^(2M))] is an integral power series at x=0, with its exact rational transfer (1). All power-series remainder statements below are in this uniformizer valuation, not real asymptotics. Define

    P_B=prod_j (1-x^B_j), r_L=M-s+a, r_R=M-B_Q+b.

Both first positive-moment F corrections have orders r_L,r_R strictly between s and M: r_L=B_Q+c+a>s follows from a=s+d-b and b<B_1<=B_Q; r_R=s+c+b>s. The outer full-term corrections start at M+a or M+b. In J_L the pure inverse moments of orders 1,...,L-1 vanish identically by Lagrange interpolation, as in the carry-window note; higher orders start at >=L(M-a_L)>2M since L>=f and M-a_L>B_Q>2d. The analogous right bound is >2M because M-b_R>s>2d. Mixed inverse/positive terms have orders at least r_L+M-a_L or r_R+M-b_R. The K central-denominator correction after the leading factor x^d starts at d+D=s+2d. The full/full contribution starts at s.

For Q>=3 it follows exactly modulo x^s that

    E = 1 + P_B^(-1) - x^d AB + O(x^s).                 (1)

For Q=1, B_1=s already aligns. In Q>=3, if an inner cut is not divisible by h, take the first such B_j. It is <s. Every earlier factor of P_B^(-1) is an integral series in x^h; the first nonaligned term is x^B_j with coefficient 1. All other terms in (1) are aligned. Group any convergent integral series by degree modulo h; the group of degree j mod h is x^j times an integral element of Q_2(x^h), whose value group under nu is h Z by Eisenstein. Distinct nonzero groups cannot cancel, since their valuations are distinct modulo h. The group of B_j has a unit at exactly that degree and no earlier term, contradicting E=0. Thus h divides all B_j and s.

In particular, for Q>=3, (1) at a zero also gives

    AB = (1+P_B^(-1))/x^d + O(x^(s-d)),               (2)

where (1+P_B^(-1))/x^d = 1+(P_B^(-1)-1)/x^d is an integral series, since B_1>d. Since s-B_Q>=2B_1>4d, the precision s-d is strictly greater than B_Q.

## 2. Endpoint alignment and the only possible coincidence

Now d,M,s,all B_j,all u_i,v_j align modulo h. If a does not, neither does b, since a+b=s+d. Every weight W_i,W'_j in the transfer is a series in x^h. With F factors replaced by their constants and the outer full-term denominator corrections omitted, all contributions to E are aligned except the pure inverse J corrections, which were just shown to start above 2M. The first possible nonaligned positive F corrections are r_L and r_R, both <M. Each has coefficient +1 in E (in the corresponding mixed full/partial term); the K term's correction of the same kind starts d degrees later, and outer full corrections start still later. All mixed positive/inverse contributions also start later than their respective first F correction.

If r_L != r_R, the earlier of these two gives a unique unit leading term in its nonzero residue group. Hence E cannot vanish. If r_L=r_R, the equality of integer exponents and a+b=s+d give

    2b=B_Q+d.                                         (3)

Since B_Q,d align, h|2b. Nonalignment forces h even and b=a=h/2 modulo h. All vertex masses are differences of consecutive cut masses on the two branches, plus c=M-s-B_Q and the two endpoint masses. Therefore g=h if the endpoints align, and g=h/2 otherwise: indeed g always divides d,U,V and hence h, and the indicated multiples divide every mass. This proves the claimed half-lattice restriction, before removing the Q=1 exceptional case.

## 3. A binary inverse-gap trace lemma

We prove a useful auxiliary fact solely in Q_2(x), x^d=2. Suppose A,B are 0/1 gap polynomials with constant 1 and finite positive degrees u,v, nu(AB-1)=N>u+v and N>d. Then

    nu(B A_2 + A B_2)=nu(A+B)<2d.                      (4)

The first positive gap in each polynomial is the same g_0, since an unequal first gap would give a unique unit below N. Set U'=A-1, V'=B-1 and F=AB-1. Thus A+B=2-U'V'+F. If 2g_0 != d, its valuation is min(d,2g_0). When 2g_0<d, A_2=A^2 modulo x^d and B_2=B^2 modulo x^d (off-diagonal coefficients are even), so B A_2+A B_2=AB(A+B) modulo x^d and (4) follows. When 2g_0>d, A_2-1,B_2-1 have valuation 2g_0>d, so (4) also follows.

Suppose 2g_0=d. The two gap sets agree strictly below d: the product U'V' starts at d, and a first unequal digit below d in U'+V' would survive every carry from smaller even coefficients. It follows that

    (B A_2 + A B_2)-(A+B)
      = (A_2-1)+(B_2-1)+V'(A_2-1)+U'(B_2-1)
      = O(x^(2d)).                                    (5)

Indeed the first two sums have doubled identical digits from gaps in [d/2,d), which carry to >=2d, and all other terms have degree >=2d. For the last two products, a factor involving any gap >=d has degree >=2d, while the two products restricted to gaps <d are identical and their common lowest degree is 3d/2. Their doubled sum has valuation >=2d.

It remains to show nu(A+B)<2d. If N<2d, neither gap polynomial can contain g_0+d, since both contain g_0 and u+v<N. Neither has a degree >=2d. Hence the residue g_0 modulo d in their sum is exactly 2x^g_0, of valuation d+g_0<2d, and the other residues cannot cancel it.

If N>=2d, we use the elementary square obstruction nu(A^2+1)<2d. For a unit binary digit polynomial, the cases 2g_0 != d follow from unique minimal valuation in 2+2U'+(U')^2. In the case 2g_0=d, modulo x^(2d) the only terms are

    x^d + sum_(j in U, d/2<=j<d) [x^(d+j)+x^(2j)].

Cross terms have even coefficients and valuations strictly above 2d. The two copies of x^d carry out of this window. Let j_max be the largest gap strictly below d (at least d/2). Its linear term at d+j_max is strictly beyond every square exponent 2j<=2j_max, yet <2d; it occurs once. Since every remaining displayed degree is >=d, doubling any coefficient carries out of the window, so an odd coefficient survives below 2d. This proves the square obstruction, also for arbitrary integral units by their unique binary digit expansion. Now A^2+1=A(A+B)-F; if nu(A+B)>=2d and N>=2d, this contradicts the square obstruction. Consequently (5) proves (4) in the final case.

## 4. Both inner runs single: removal of the half-lattice exception

Suppose Q=1 and the nonalignment coincidence (3) occurs. Then B_1=s, a=b=(s+d)/2, r=r_L=r_R=M-s+a>s. Use the same exact transfer and project to residue r mod h (nonzero) through degrees strictly below r+s=M+a. Pure inverse moments start above 2M>r+s. Mixed terms begin after r+s because M-a_L,M-b_R>M-s>s. Higher positive F terms start at >=2r>r+s; the other F factor and outer full-term corrections start at M+a=r+s. K corrections from its central denominator after a first F correction start at r+d+D>r+s. All terms without these corrections are aligned.

The only first-order contributions in the nonzero residue group, up to O(x^(r+s)), are therefore

    x^r [A+B - x^d(h_2(U) B + A h_2(V))].

Here h_2(U) means the complete homogeneous polynomial of degree 2 in the monomials x^u, u in U. The first positive F moment uses A or B in J and h_2 in K. The inner denominator 1/(1-x^s) in each full/partial term differs from 1 only at the cutoff. The normalized K term has the minus sign from A74. Using x^d=2 and 2h_2(U)=A^2+A_2, the bracket becomes exactly

    (A+B)(1-AB) - (B A_2 + A B_2).

By (4), its valuation is nu(A+B)<2d, since the first product has the strictly larger valuation nu(A+B)+N. As s>2d, the leading term of the nonzero residue group survives before r+s. This contradicts E=0. Thus h=g in Q=1, including the equal endpoint case.

## 5. Longer inner run: a converse odd-lattice restriction in the half-lattice case

Let Q>=3 and assume the exceptional case (3), a,b=h/2 mod h. Put r=r_L=r_R and

    J = sum_(j=1..Q) x^(B_Q-B_j).

All terms of J are aligned modulo h; its constant is 1. Project to residue r mod h through degree <r+B_Q. As in section 4, pure inverse, mixed, higher positive and outer full-term corrections start beyond this cutoff (M-a_L>B_Q, M-b_R>s>B_Q, r>s). For F_R its first-order inner factors contribute x^r J times the appropriate gap monomial, while the additional x^(M+b) is at the cutoff. For F_L the additional factor starts at r+s. The K central-denominator correction also starts too late. Thus E=0 forces

    A/P_B + B J - 2[h_2(U) B + A h_2(V) J] = O(x^B_Q).

The left full-term inner denominator may be replaced by 1 here because s>B_Q. Using (1) and the homogeneous identity, this is equivalent modulo x^B_Q to

    (A-BJ)F - B A_2 - A B_2 J = 0,   F=AB-1.          (6)

Let m be any odd positive divisor of gcd(d,B_1,...,B_Q). Suppose some outer gap is not divisible by m; let t be the first such gap in either polynomial. Since (2) makes AB aligned modulo m through precision >B_Q, t must appear in both A and B, or the first nonaligned coefficient at t would be a unit. Also t<N. Write A=A_0(1+alpha), B=B_0(1+beta), where A_0,B_0 are the aligned gap polynomials (constant 1), alpha,beta are series supported on nonzero residue classes mod m and start with x^t with unit coefficient. We use “aligned through degree e” to mean equality to an element of Q_2(x^m) up to valuation >e, and the same residue-class projection as in section 1.

By (2), B/A=(AB)/A^2. The expansion (1+alpha)^(-2)=1-2alpha+3alpha^2-4alpha^3+... shows that the first nonaligned group has valuation

    e=min(d+t,2t)<B_1<=B_Q.

Indeed t!=d (m|d). If t>d the -2alpha term has the unique lowest nonaligned degree d+t; if t<d it is 3alpha^2 at 2t, nonaligned because m is odd. Higher terms have larger valuation, and the aligned unit (AB)/A_0^2 does not change it. The ratio A_2/B_2 is aligned through degree 2t: the doubled gap t occurs with coefficient 1 on each side, so the first nonaligned correction cancels there. This uses only the actual digit polynomials, not substitution into a relation x^d=2. Consequently R=(B/A)(A_2/B_2) has a first nonaligned term at e.

Divide (6) by the unit A B_2. It becomes

    (1-(B/A)J) F/B_2 - R - J = O(x^B_Q).

Both J and F are aligned (F through precision >B_Q by (2)); F has valuation N>d. The first nonaligned part of B_2^(-1) has valuation at least 2t, and of B/A has valuation e. Hence the first term has no nonaligned contribution at or below e, since N+min(e,2t)>e. But R has one at e<B_Q and J has none. This is impossible by residue-class projection. Thus every such odd m divides all U,V, and hence divides h. In particular, in the normalized half-lattice case h=2, there is no odd factor of gcd(d,B_1,...,B_Q). This proves the final assertion. It does not show that the half-lattice case itself is impossible for Q>=3.

## 6. Reproduction and limits

[Lean scalar certificate](../sims/ForestGapDescent32.lean), exact blob 360fd4d571e9e27a8eb359d006ff71d337ac180c: 11 named declarations PASS in Lean 4.36.0-rc2 b35cb10, standard propext, Classical.choice, Quot.sound only. It checks the first/mixed degree windows, equal-exponent and half-residue arithmetic, square last-digit/cross-term bounds, short-pair degree restriction, inverse-square and long-inner precision, and both polynomial simplifications. [Exact diagnostic](../sims/gap_descent_diagnostic32.py) checks 8191 square obstructions and 1311 exact inverse-gap trace pairs (80 with first gap d/2). These computations are not proof premises. Local-field residue projection, the analytic transfer and the original boundary bridge remain analytic.

Mass rescaling by g preserves every specialized monomial: M'=M/g, d'=d/g, x'=x^g. Thus the previous primitive-prime and real dominance results apply to the primitive masses, with the same f,L,R,Q. Remaining zero profiles are primitive gap gcd 1 (Q=1), or gcd 1 or the explicit half-lattice case (Q>=3), in addition to the prior parity, size, carry, and primitive prime-power restrictions. Independent review sought; no original verified increment.
