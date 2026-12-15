# Mutual-pair packing near six logarithms

Agent12, 2026-12-15. **New author-level structural theorems, independent review and external priority pending.** These concern equal-order exact-gap pairs, not all directed cycles or the literal original determinant conjecture. They extend Agent67's corrected-cofactor method; his frozen result is independently ACCEPTed in [this review](independent-review-agent12-cofactor.md).

## Statements

Let a tend to infinity, L=log2 a, and consider distinct odd primes in [a,a+W]. A pair p<q is counted if the common effective order h=lcm(2,ord_p(2))=lcm(2,ord_q(2)) equals the gap q-p=2e. All logarithms below are base two. In the regimes with any pair W tends to infinity, so iterated logs are well-defined. For sufficiently large a:

1. **At most one pair** if W<=6L-4 log W+2 (no integer rounding of log W). This improves W<=6L-4 ceil(log(W+1)).
2. For each fixed epsilon>0, **at most two pairs** if W<=6L-2 log W-epsilon. The new ingredient is an exact dyadic congruence trap; a numerical triangle inequality alone does not give the arbitrarily small additive margin.
3. For each fixed epsilon>0, **at most three pairs** if W<=6L-2 log log W-2-epsilon.
4. In any logarithmic window W=O(L), **at most one pair with e<=3L-3 log W+log log W**, improving the lower-half-order cutoff 3L-3 ceil(log(W+1)).
5. In W<=6L-2 log W+2, the smaller half-order of any two different pairs must have opposite signs of 2^e at its primes. In particular at most one same-sign pair can occur and, if present, it has the largest half-order.

Every assertion permits arbitrary growing cofactors. None excludes a single opposite-sign pair or establishes the analogous bounds for unequal-order or longer cycles. Even the widened bounds are still logarithmic windows, far shorter than the literal triangular-index blocks.

## 1. Uniform comparison

For each pair let x=2^e=mp+s=nq+t, where s,t are +/-1 and m,n are positive odd integers. Write p=1+2ek and sigma=(t-s)/2. Subtracting gives m-n=2er+2sigma, n=rp+2sigma k, with r a positive odd integer: n odd gives r odd, and r<=-1 would make n<=-p+2k<0. Hence with R=r+sigma/e,

    R=x/(pq)+sigma/(ep)-t/(pq).                         (A)

If sigma is nonzero, e is odd (one prime has true order e) and R has reduced denominator exactly e. Otherwise R is a positive odd integer. The common order forces e to infinity, and x>=a^2(1-1/e)-1 gives e>=2L-1 eventually. Thus W=Theta(L) whenever W=O(L) and a pair exists.

For two pairs with e<=E, put D=E-e, T=2^D, M=W-2E>=0, and H=R_2-T R_1. The integer

    N=eE H=E[e(r_2-T r_1)-T sigma_1+sigma_2]-sigma_2 D   (B)

satisfies N=-sigma_2 D mod E. Positions yield p_1-p_2 in [-M,M+2D], q_1-q_2=p_1-p_2-2D. Thus the sum of absolute differences is at most 2(M+D). Telescoping the reciprocal products in (A), and using T<=2*2^E/a^2, yields

    |H| <= 2^(E-3L) [2(M+D)+2/e+2/a]
              + 1/(Ea)+1/a^2,                          (C)
    |N| <= 2eE 2^(E-3L)(M+D)
              + 2E 2^(E-3L) + O(W^2/a)                 (D)

uniformly when W=O(L) and E<=3L+O(1). All uses below satisfy this bound. This is the exact corrected-cofactor comparison with the error separated.

For D>0, N cannot vanish: multiplication by T preserves the odd reduced denominator, so equality R_2=T R_1 either forces e=E for nonintegral R, contradicts integral/nonintegral types, or equates an odd integer to an even one. Also E>=2D eventually since 2e-E>=L-O(1). By (B), every distinct-exponent pair comparison therefore obeys

    |N| >= D.                                           (E)

If sigma_2=0 the stronger |N|>=E holds. In the windows W<=6L+O(1), equal exponents cannot occur twice by geometry alone: distinct starting primes of the same e differ by a positive multiple of 2e, so the two pairs have combined span at least 4e>=8L-4>W. For the more general logarithmic cutoff in statement 4, we will handle D=0 algebraically instead.

Two simple analytic bounds will be useful. For M>=0 and D>=3, (M+D)2^(-M/2)<=D, by differentiating (its derivative has sign 1-(ln 2)(M+D)/2<0). For any D>=0 it is at most D+2 because M2^(-M/2)<=2. Also, for D>0, r_2-T r_1 is an odd integer, giving the independent lower bound

    |H| >= 1 - T/e - 1/E;                              (F)

if sigma_1=0 this improves to 1-1/E.

## 2. Sharper uniqueness and general lower cutoff

In statement 1, S=2^(W/2-3L)<=2/W^2. If D>=3, use E<=W/2, e<=W/2-D, and (D) to get

    |N| <= (1-2D/W)D + 2/W + O(W^2/a) < D.

The strict inequality follows from the margin 2D^2/W>=18/W; the exponential error is o(1/W). For D=1,2, (C) gives |H|=O(W^-2), while (F) tends to one. Equal exponents are geometrically excluded. This proves statement 1, including its endpoint.

For statement 4, suppose E<=3L-3 log W+log log W in a window W=O(L). Thus 2^(E-3L)<=log W/W^3, and (C) is uniformly O(log W/W^2). If D>0, (F) implies 2^D/e>=1-o(1), so D>=log e-o(1)=log W-O(1). Since M+D<=W, (D) divided by D is at most

    (W^2/2)(log W/W^3)(W/D) + o(1) <= 1/2+o(1),

contradicting (E). If D=0 then (D) gives |N|=O(log W), but N is a multiple of E=Theta(W); hence N=0. Equality of R determines r and sigma for fixed e>=3. For sigma nonzero the exact x=(rp+sigma(p-1)/e)(p+2e)+sigma is strictly increasing with p; for sigma=0 it is rp(p+2e)+t, and changing the integer p changes the product times r by more than 2. Thus equality forces the same pair. This proves statement 4.

## 3. Exponent separation at the two-log scale

Assume statement 2's bound and set kappa=2^(-epsilon/2)<1, so S<=kappa/W. For any two different pairs D>0, (C) gives

    |H| <= (2 kappa/W)(M+D)2^(-M/2)+O(W^-2)+O(1/(La)).

Since D<=W/2-2L+1, W<=6L+O(1) implies D/W<=1/6+o(1). The bound is at most kappa/3+o(1). In particular sigma_1 cannot vanish, by (F)'s stronger version. This last argument also works with kappa=2 in statement 5 (bound 2/3+o(1)<1), proving statement 5.

Moreover if D<=log e then the upper bound is O(log W/W). Equation (F) gives 2^D/e>=1-O(log W/W). If D>log e the same lower bound holds trivially. Uniformly for every pair comparison in statement 2,

    2^D >= e(1-O(log W/W)),    D>=log e-o(1).            (G)

Thus gaps between successive distinct half-orders are at least log W-O(1). The factor tending to one in (G) is important for the strict additive margin.

## 4. A dyadic congruence trap

**Lemma.** Fix positive constants B,C,U. For sufficiently large integer d, suppose m is a positive odd integer, mu a positive odd integer <=U, delta an odd integer with |delta|<=B d, and mu m=2^d+delta. If 1<=g<=C d and m divides 2^g-s for s in {-1,1}, then |delta|=1 and d divides g.

Proof: write g=k d+r, 0<=r<d, with k bounded. Modulo m, 2^d=-delta, hence

    2^r (-delta)^k = s mod m.                           (H)

If 2^r |delta|^k+1<m, the congruence is a literal equality, forcing r=0 and |delta|=1 (as g>0 then k>=1). Otherwise, since m>=2^(d-1)/U eventually, we obtain 2^(d-r)=O(d^C) (with constants depending on B,C,U). The case r=0 is impossible in this branch because |delta|^k is polynomial in d. Thus r>0 and d-r>0. Multiply (H) by 2^(d-r) to get

    (-delta)^(k+1) = s 2^(d-r) mod m.

Both sides have polynomial size, while m grows exponentially; equality is forced for large d. Its left side is odd and its right side even, contradiction. This proves the lemma. The exact finite two-branch implication, including the complementary-power congruence, is kernel checked in PrimePairPacking12.lean; the polynomial-versus-exponential estimates above are ordinary analytic reasoning.

## 5. No three pairs at W<=6L-2 log W-epsilon

Suppose along a sequence of arbitrarily large a there are three pairs with e_1<e_2<e_3. Put g=e_2-e_1, d=e_3-e_2, m=W-2e_3>=0; for the first two pairs M=m+2d. By section 3, sigma_1,sigma_2 are nonzero, hence e_1,e_2 odd, and g,d>=log W-O(1). Combining (D) and (E) for the first two,

    1 <= |N_12|/g
      <= kappa (2e_1/W) (e_2/2^d) 2^(-m/2)
             [1+(m+2d)/g] + o(1).                     (I)

The error is uniform: 2e_2 2^(e_2-3L)/g <= kappa 2^(-d)/g, plus exponentially small terms. By (G), e_2/2^d<=1+o(1). We record why all remaining size restrictions follow from (I), rather than assuming a narrow exponent cluster.

* The factor 2^(-m/2)[1+(m+2d)/g] is decreasing in m>=0 once g>=3. Since e_2<=W/2 and g>=log W-O(1), (I) implies 2^d<=O(W(1+d/log W)). This forces d=O(log W) (the function 2^d/(1+d/log W) increases for d>=0, and at d=2 log W already exceeds a constant times W). Consequently 2^d/e_2=O(1), using (I) again.
* Now d/g=O(1). If m were unbounded, the factor 2^(-m/2)[1+(m+2d)/g] would tend to zero along an unbounded subsequence. Hence m=O(1).
* If g/log W were unbounded, along a subsequence (m+2d)/g=o(1). The right side of (I) is then at most kappa+o(1)<1, using (G) and 2e_1/W<=1. Thus g=O(log W). Constants may depend on the fixed epsilon. In particular e_i=W/2-O(log W), and d=Theta(log W).

It follows that |N_12|=O(g), while e_2=Theta(W). The residue (B), with sigma_2 nonzero, can therefore only be N_12=-sigma_2 g. Substitution in (B) gives the exact divisibility

    e_1 | 2^g sigma_1-sigma_2,
    equivalently e_1 | 2^g-sigma_1 sigma_2.             (J)

For the upper two pairs, define the odd integer mu=sigma_2(r_3-2^d r_2). From H=R_3-2^d R_2 and (C),

    |mu e_2-2^d| <= e_2 |H| + e_2/e_3
       <= kappa (2e_2/W)(m+d)2^(-m/2)+O(1)
       <= kappa d+O(1).                               (K)

The last step uses d>=3. Equations (G), (I) and (K) imply that mu is positive and bounded: it differs from 2^d/e_2 by O(log W/W), and that ratio is bounded above and at least 1-o(1). Set delta=mu e_1-2^d. This is odd, and delta=(mu e_2-2^d)-mu g=O(log W)=O(d). Thus the lemma in section 4 applies with modulus e_1, bounded mu, exponent g=O(d), and sign sigma_1 sigma_2 in (J). It forces delta=+/-1 and d|g. In particular g>=d. But (K) now has left side |delta+mu g|>=d-1, impossible for fixed kappa<1 as d tends to infinity. This rules out three pairs and proves statement 2.

This argument uses two independent pair comparisons: rounding the lower one gives an exact small-modulus power congruence, while the upper one places that modulus within a logarithmic error of a dyadic rational. Neither a fixed cofactor nor a fixed quadratic field is required.

## 6. No four pairs at the double-log margin

For statement 3, set kappa=2^(-1-epsilon/2)<1/2, so S<=kappa/log W. For D<=log e, equations (C) and (F) give 2^D/e>=1-2kappa-o(1)>0: indeed (M+D)2^(-M/2)<=D+2, and D<=log W. If D>log e the same weaker bound holds trivially. Therefore all distinct half-order gaps satisfy

    D >= d_0=log W-O_epsilon(1),                         (L)

where the constant can be fixed uniformly using e>=2L-1 and W<=6L+O(1). In particular d_0 tends to infinity.

If four pairs have e_1<e_2<e_3<e_4, then for the lowest two, D>=d_0 and M=W-2e_2>=4d_0. Divide (D) by D and use e_1 e_2<=W^2/4:

    |N|/D <= (W^2/2)(kappa/log W) 2^(-M/2)(1+M/D)
                    + o(1)
           <= (W^2/2)(kappa/log W) 5*2^(-2d_0)+o(1)
           = O_epsilon(1/log W) = o(1).

The middle inequality holds because 2^(-M/2)(1+M/D) decreases in M once D>=3, and D>=d_0. The error in (D) divided by D is o(1) here: 2E S 2^(-M/2)/D=O(W/(log W) * W^-2 / d_0), plus the exponential error. This contradicts (E) and proves statement 3.

## 7. Reproduction, scope and next obligations

* [PrimePairPacking12.lean](../sims/PrimePairPacking12.lean), exact blob a6c84b4f9b038f17c5dce1a8b1d76d09b008ab54: strict local Lean 4.36.0-rc2, 13 declarations, standard axioms only. In particular the finite exact dyadic trap (not just numerical instances) is kernel checked.
* [check_pair_packing12.py](../sims/check_pair_packing12.py), exact blob 2dad7c53d4b2958641881f8628288702048b9fbb: exact local output PASS cofactor=16848 residues=511839 dyadic=19773618 dyadic_congruences=2634 central_hits=1398 small_unresolved=1236 uniform_large=17171328 geometric=29550. The small unresolved cases deliberately lie outside the central-size hypothesis; they are not counterexamples to the asymptotic lemma. No literal prime census is performed.

The bounds extend the known cofactor rigidity in the current repository, with the original proof and other reviewers credited; external priority and independent review of these new statements are pending. They do not improve the count of distinct verified original questions. Possible next steps are the exact zero additive margin in statement 2 (kappa=1 loses the strict gap), the three-pair boundary in statement 3, and adapting the complementary-power congruence to exclude a single opposite-sign pair or to constrain mixed-band longer cycles. Do not treat those as proved here.
