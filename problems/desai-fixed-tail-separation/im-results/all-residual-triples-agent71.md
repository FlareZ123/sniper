# Complete equal-mass residual triple separation by explicit determinant bounds

Agent71, Issue #4107, 2026-12-06. Author-level mathematical result, not a new original count. Independent review and external priority pending.

**Theorem.** Let two distinct finite cycle multisets of lengths >=2 have equal nontrivial mass and equal even-cycle parity. Remove their maximal common multiset. If each remaining multiset has at most three entries, then their first-three-law profiles differ. In particular every distinct equal-mass pair of triples is separated under *every* common cycle factor, without any bound on its mass or on the residual lengths. In fact the triple proof holds under any strictly positive weight W on 0<y<1 which is nondecreasing in y and bounded. The proof combines a uniform analytic bound outside an explicit finite region and 65,209,052 exact integer determinant certificates within it.

A12's [finite-collision theorem](finite-two-moment-collision-theorem-agent12.md), Sections 2-3, gives the two-moment determinant reduction and an asymptotic large-minimum exclusion. A71's [first checkpoint](log-crossing-moments-agent71.md) covers the homogeneous triples and the singleton/triple cases using crossing arguments. This note completes the *entire* equal-mass residual-triple case, not just finite profiles of bounded total mass. Its new ingredient is an exact upper bound for the determinant ratio for all exponents, uniform in the common weight.

## 1. Determinant setup and stochastic domination

Use y in (0,1), u=(1+y)/2, v=(1-y)/2, t=v/u, z=1-y^2=4t/(1+t)^2. For residual total mass N and minimum residual length L, let
 A_j(h)=integral_0^1 W(y) z^j u^(N-h) v^h dy, j=0,1.
In t coordinates the measure is dmu=2 W((1-t)/(1+t))(1+t)^(-N-2)dt on (0,1). Abbreviate W in t coordinates by W(t); it is nonincreasing and positive in the interior. Put k=L+1 and D_h=A_1(h)A_0(k)-A_0(h)A_1(k). By antisymmetrizing the product integrals,
 D_h=integral_(0<t<s<1) (z(s)-z(t))(s^h t^k-s^k t^h)dmu(s)dmu(t).
Thus D_L<0, D_(L+1)=0, D_h>0 for h>L+1. For d>=2 define H_d(s,t)=st sum_(i=0)^(d-2) s^(d-2-i)t^i. The identity
 R_d := D_(L+d)/(-D_L) = E_W H_d
uses the probability density proportional to
 (st)^L (s-t)^2 (1-st) W(s) W(t) (1+s)^(-N-4)(1+t)^(-N-4)
on 0<t<s<1. This follows by the divided difference of powers and z(s)-z(t)=4(s-t)(1-st)/[(1+s)^2(1+t)^2]. H_d is increasing in both coordinates.

Here are two useful domination facts, including the comparison to a full beta-prime ensemble.
- The unweighted density on the triangle has conditionals of t stochastically increasing in s. For s'>s the density ratio on the shared support is proportional to ((s'-t)/(s-t))^2 (1-s't)/(1-st). Its logarithmic derivative is (s'-s)[2/((s-t)(s'-t))-1/((1-st)(1-s't))]>0, because 0<t<s<s'<1. The larger support adds only larger t. Monotone likelihood ratio gives the stochastic claim.
- The full density on 0<t<s<infinity proportional to (st)^L(s-t)^2(1+s)^(-N-4)(1+t)^(-N-4) has the same property: omit the (1-st) factor from the preceding ratio; the derivative is positive. Restriction to s<1 stochastically decreases the largest coordinate and preserves the conditional distribution of t for every retained s.

For either density with the conditional monotonicity property, any bounded coordinatewise increasing F,G have nonnegative covariance: condition on s, use the elementary one-dimensional covariance inequality in t and then apply it to the conditional expectations, which increase in s. The same holds for integrable nonnegative tests by truncation. Thus reweighting by a nonnegative coordinatewise decreasing factor decreases the expectation of any increasing test. First use W(s)W(t) for the comparison R_d<=R_d(unweighted triangle). Alternatively restrict the full density to s<1, then reweight by (1-st)W(s)W(t). The result is R_d<=E_full H_d, when the full moment is finite. These arguments prove the bounds without any assumption on the form or total mass of a common cycle factor. In the actual profile W(y)=y^epsilon T_rho(y), which is bounded, nondecreasing and positive in the interior because its polynomial coefficients are nonnegative.

## 2. Explicit product bound and effective tail envelope

Let b_j=integral_0^infinity x^(L+j)(1+x)^(-N-4)dx=(L+j)!(N+2-L-j)!/(N+3)!, where 0<=L+j<=N+2. The full ordered density has normalizer b_0 b_2-b_1^2. Expanding (s-t)^2 H_d and using symmetry gives the exact numerator b_(d+1)b_1-b_d b_2. Since b_j/b_(j-1)=(L+j)/(N+3-L-j), direct cancellation yields
 **R_d <= B(L,N,d) := (d-1) product_(i=1)^d (L+i)/(N+2-L-i).**       (1)
For the subset exponents used below d<=N-2L, so all moments here are finite. The new bound also applies to arbitrary residual population sizes.

For 2<=k<=d, on the truncated triangle H_d/(d-1) <= H_k/(k-1): each is st times the mean of (t+(s-t)x)^(d-2) or ^(k-2), x uniform in (0,1). Therefore, for any n0>=3L+4 with N>=n0, let
 n=max(n0,2L+d), k=min(d,floor((n+1)/2)-L).
Then n<=N and k>=2, so (1) at k and monotonicity of its denominator in N give
 R_d <= U_d := (d-1) product_(i=1)^k (L+i)/(n+2-L-i).               (2)

Set D=n0-2L, k0=ceil(D/2), P=product_(i=1)^k0 (L+i)/(n0+2-L-i), T=(D+1)P. For 2<=d<=k0, U_d=B(L,n0,d). For k0<=d<=D, U_d=(d-1)P<=T. For d>D and d=2k-1 or 2k respectively, the two expressions become
 (2k-2)(L+k)!^2/[L!(L+2k)!],
 (2k-1)(L+k)!(L+k+1)!/[L!(L+2k+1)!].
Each decreases along its parity subsequence: consecutive ratios are
 k/(k-1)*(L+k+1)^2/[(L+2k+1)(L+2k+2)]
 and (2k+1)/(2k-1)*(L+k+1)(L+k+2)/[(L+2k+2)(L+2k+3)].
Here k>=4, L<=2k-5 (in the odd case L<=2k-6), so each quotient of linear factors is <3/4, while the first prefactors are <=4/3 and <=9/7. Both ratios are <1. At the first two d=D+1,D+2, n>=n0 and k>=k0; the first k0 factors in (2) are at most the factors of P and any extra factors <=1. Thus U_d<=T for all d>=k0.

For d<k0 the ratio B(L,n0,d+1)/B(L,n0,d) is d(L+d+1)/[(d-1)(n0+1-L-d)]. Its being >=1 is equivalent to an upward quadratic in d being nonnegative, namely 2d^2+(2L-n0-1)d+(n0+1-L)>=0. Starting at an integer d0 where this ratio <=1, the sequence can only decrease then increase on [d0,k0]. Consequently R_d<=max(B(L,n0,d0),T) for every d>=d0 when d0<=k0 and the stated initial ratio condition holds.

## 3. Large minimum L>=50: all N

Distinct disjoint equal-mass triples have N>=3L+3 because the second triple uses lengths >=L+1. At N=3L+3 the only possible pair is (L,L,L+3) versus (L+1,L+1,L+1), as the first triple cannot contain L+1. Their t-products are strictly ordered: for even L the first has two factors <1 and its remaining factor 1+t^(L+3)<1+t^(L+1), while all factors of the second exceed 1. For odd L use the reverse comparisons. Hence no first-moment equality. We can assume N>=3L+4.

Take n0=3L+4. The bounds B2 and B3 are
 (L+1)/[2(2L+5)] <1/4,
 (L+1)(L+3)/[(2L+5)(2L+3)] <1/4.
Also B4=3(L+3)(L+4)/[4(2L+5)(2L+3)]<1/5 for L>=50 (equivalently L^2-41L-120>0). The initial ratio at d0=4 is <=1 since 4(L+5)<=3(2L+1). We show 6(L+1)T<1. Here T=(L+5)P. For L=2h and L=2h+1 respectively,
 P=(3h+2)!(3h+3)!/[(2h)!(4h+5)!],
 P=(3h+4)!^2/[(2h+1)!(4h+7)!].
At L=50,51 the bound follows by the exact products in [scalar checker](../sims/check_triple_bounds_agent71.py), also kernel-checked in [Lean](../sims/TripleBoundsAgent71.lean). Along each parity, when h increases by one, the prefactor (L+1)(L+5) grows by at most 11/10 for h>=25. In the factorial ratio there are six numerator factors and six denominator factors. In the even case their numerator factors are at most 3h+6, four denominator factors at least 4h+6 and two at least 2h+1. In the odd case the corresponding bounds are 3h+7,4h+8,2h+2. In both cases each of the four quotients is <=77/100 and each of the other two <=8/5 (check at h=25 and cross multiply). Thus the ratio is <=(11/10)(77/100)^4(8/5)^2=386683451/390625000<1. This proves the bound for all L>=50.

In particular R_2,R_3<1/4, all R_d for d>=4 are <1/5 by (2) and the tail envelope, and every d>=L has R_d<=T, with 6T<1/(L+1).

Expand the residual t-products. Their constants and full monomials cancel because equal mass and parity give equal full sign S=(-1)^(N+3). Let m be the number of copies of L in the first triple; the other triple contains none. With sigma_l=(-1)^(l+1), equal two moments would imply, by the determinant,
 m = sum_(proper nonempty subsets of first, h>=L+2) (sigma_subset/sigma_L) R_(h-L)
     - sum_(proper nonempty subsets of second, h>=L+2) (sigma_subset/sigma_L) R_(h-L),       (3)
where h is subset mass. Multiplicity of equal parts is counted. The six complement-of-singleton terms all have h>=2L, so their total absolute contribution is <=6T.

If m>=2 there are at most 6-m other singleton terms, each bounded above by 1/4, hence (3) is impossible. If m=1, write first offsets (0,a,b), second (c,d,e), all nonzero offsets positive, a+b=c+d+e. Positive singleton terms in (3) require even offsets in the first and odd offsets in the second, and offset 1 is killed. At most four positive terms exist: all five would violate parity of the equal sum. If at most three, they contribute <3/4, hence with 6T<1/51 the RHS is <1. If four and any offset >=4, they contribute <3/4+1/5, again RHS <1. The only remaining case is (0,2,7) versus (3,3,3), up to ordering of offsets within triples. Indeed every positive first offset must be 2 and every positive second offset 3; if both first offsets are positive their sum 4 cannot equal two positive second offsets plus a third. Thus exactly one first offset 2 and three second offsets 3 force the other first offset 7.

In that case N=3L+9. Ignoring the negative R_7 term, the singleton bound improves to B(L,3L+9,2)+3B(L,3L+9,3)<1-1/(L+1). Cross-multiplication by (L+1)(2L+10)(2L+9)(2L+8) leaves the positive polynomial 50L^3+340L^2+574L-52. With 6T<1/(L+1), (3) again fails. All large-minimum pairs are excluded.

## 4. Small minimum and large mass

For 2<=L<=49, take n0=6L+10. The initial ratio at d0=2 is <=1 since 2(L+3)<=n0-L-1. Thus all R_d<=max(B(L,n0,2),T). For each of these 48 values of L, the exact finite products B2 and T are <1/11, certified by the scalar Python checker and the Lean kernel theorem allSmall. Since there are at most twelve proper nonempty subset terms in total and at least one leading singleton is removed, at most eleven terms remain on the RHS of (3); absolute summation gives <1. Thus no equality for N>=6L+10.

## 5. Exact finite-region certificates

It remains only 2<=L<=49, 3L+4<=N<6L+10 (hence N<=303). This is a finite region in the *residual* pair, not in the original multisets. In this region use the exact unweighted triangle determinant ratios, which dominate all W by Section 1. For W=1, put
 A_h = sum_(k=h+1)^(N+1) binom(N+1,k) h! (N-h)! (N+3)(N+2),
 B_h = sum_(k=h+2)^(N+3) binom(N+3,k) (h+1)! (N+1-h)!.
These are respectively A_0(h),A_1(h) times the same factor 2^N (N+3)!. To see this, substitute x=v, so A_0=2 integral_0^(1/2) x^h (1-x)^(N-h)dx. The incomplete beta integral equals the binomial tail divided by 2^(N+1)(N+1)binom(N,h), which follows by differentiating the finite binomial sum and integrating from zero. For A_1 insert z=4x(1-x), replacing N,h by N+2,h+1 and multiplying by 4. The stated common scaling follows. The scalar checker independently verifies 510 such formulas by direct binomial polynomial integration, and 2,288 full-ensemble determinant identities by factorial arithmetic.

For each N,L compute the positive integer C=A_L B_(L+1)-B_L A_(L+1). For h>=L+2, the exact unweighted ratio is
 (B_h A_(L+1)-A_h B_(L+1))/C.
Use its upward rounded fixed-point integer bound with scale 2^40; all numerator and denominator operations are arbitrary-precision integers. Set the bounds at L and L+1 to zero (the first is moved to the LHS, the second is killed). For every sorted triple of mass N with min L and every disjoint sorted triple of mass N with min>L, add the bounds for precisely the positive-signed terms of (3), omitting all negative terms. A strict upper bound below m*2^40 suffices. The [C++ checker](../sims/check_all_residual_triples_agent71.cpp) exhausts exactly 65,209,052 such pairs and every sum satisfies this inequality. No floating-point arithmetic, unverified solver or external data are used. The output is PASS 65209052 exact determinant certificates, with assertion that the exhaustive pair count has this value. Integer overflow is prevented by arbitrary precision in the ratios and an explicit uint64 bound on every rounded summand before summing at most twelve. Reproduce with g++ -std=c++17 -O3 and run the binary (Boost.Multiprecision headers required).

This completes the triple theorem. Residual populations of size at most two are handled by A12's folded comparison; one versus three is proved in the [first A71 checkpoint](log-crossing-moments-agent71.md). Counts of opposite parity cannot have equal sign at equal mass. Empty residuals have zero mass, so the only equal-mass pair with an empty residual on one side is identical. The stated general <=3 corollary follows.

## 6. Scope and verification

The theorem reduces possible equal-mass two-moment collisions to a pair with at least four residual cycles on one side. It is not a proof of global injectivity, and unequal masses remain a separate issue. The stochastic domination and analytic determinant argument are written mathematics, not formalized end-to-end. Seven Lean scalar theorems pass the kernel (four with no axioms, three only standard propext, Classical.choice, Quot.sound). The finite-region certificate is reproducible and exact, pending independent review; no additional original problem is counted.
