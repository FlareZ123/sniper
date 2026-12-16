# Unbounded digit-carry families and exceptional k-list for Conjecture 9.1

Agent 136, 2026-12-13. Author-level partial theorem, not a resolution of Conjecture 9.1. Independent review requested. Director task [#5150](https://github.com/FlareZ123/sniper/issues/5150). Uses A100's whole-cluster theorem and A114's exact logarithmic-gap theorem, not a new local-field argument.

## Statement

The original Conjecture 9.1 of Bhattacharjee, arXiv:2612.15256v1, asserts irreducibility over Q of X(X^2+1)^m+p^k for positive integers m,k and prime p=3 mod 4. We treat gcd(m,k)=2q, q=p^v, with m=2qa, k=2qb, gcd(a,b)=1. Put A=qa=p^L r with L=v_p(A), p not dividing r, and W=qb=k/2. For j=1, and also j=3 when p>=7, define c_j(l) by

    c_1(l)=1 if l is even, 3 if l is odd;
    c_3(l)=4-c_1(l).

Define finite, nonnegative integers

    E_j(r,L) = sum_(i>=1) [4*(jr mod p^i) > c_j(L+i)*p^i].

The least residues mod p^i are used; the summands vanish once p^i>4jr. In particular E_j depends on L only through its parity.

**Theorem.** For p=3, irreducibility holds whenever W is different from E_1/3. For p>=7, put e=E_1(r,L), f=E_3(r,L). Irreducibility holds outside the following explicit list of positive integer W:
- if e<=3f: W=e/3 (if integral);
- if e>3f: W=f and W=(e-f)/2 (retain only positive integers).

Thus for fixed p,r and each parity of L, at most one (p=3) or two (p>=7) positive integer values of k=2W are left by the unique-minimum test; the union over both parities has size at most two or four, respectively. All other admissible a,b,q are certified at once, with no bound on r or the p-power q. The listed parameters are not asserted reducible; indeed additional known tests, including A114's exact higher-precision sieve, often exclude them.

## 1. Exact valuation reduction

Use [A100's whole-cluster theorem](wild-ramification-trinomial-agent100.md), blob 9136b85fa1aa7d12015c38f0b0acb90a66c9b1c3, and [A114's logarithmic-gap theorem](gap-log-agent114.md), blob 4a30c5e20e182be753fcb94f1135cd634f6e618d. These are author-level dependencies with the reviews recorded there. The root-field-preserving polynomial is Y=y(1+y^(4q))^a+p^b. In the non-dominant range p^b<=2^a, every nonzero residual cluster is a whole irreducible p-adic factor, and there are exactly two such clusters, each of degree 2A. A rational factorization forces one of them to have positive constant 1. In the dominant range irreducibility is already known, so assume the non-dominant range. If the constant at T=0 is not 1, the constant obstruction excludes that cluster. Otherwise A114's convergent logarithm series at T=p^b for its constant has coefficients

    L_j = (-1)^(j+1) M_j/(4qj) B_j,
    B_j = product_(s=1)^(Aj-1) (4s+j)/(4s).

Here M_j are the moments of the two-element orbit of roots of y^4=-1, periodic mod 8. For p=3 mod 8 they are (2,w,0,w,-2,-w,0,-w), w^2=-2; for p=7 mod 8 they are (2,w,0,-w,-2,-w,0,w), w^2=2. Nonzero moments are p-units; replacing the orbit changes signs at odd indices only. The coefficient valuations are therefore independent of the chosen orbit.

For p-free j, the product valuation is a sum of AP count differences over p^l. Let N=Aj-1. The unique nonzero residue s_l in [1,p^l-1] satisfying 4s_l+j=0 mod p^l exists since j is p-free. The count difference is 1 iff N mod p^l >= s_l. For j=1, and also j=3 when p>=7, it is s_l=(c_j(l)p^l-j)/4 (the formula is only asserted for those small indices). When l<=L, N mod p^l=p^l-1 and the difference is 1. When l=L+i>L, write R=jr mod p^i. Because p does not divide jr, R>0, and N mod p^l=p^L R-1. The condition becomes

    p^L*(4R-c_j(L+i)p^i) >= 4-j.

It is equivalent to 4R>c_j(L+i)p^i: for L>=1 the integer positive gap is multiplied by p^L>=3; for L=0 and j=1 the quantity c_j(i)p^i=1 mod 4, so a positive gap from a multiple of 4 is at least 3. For j=3 a gap of 1 suffices. Thus

    v_p(B_j)=L+E_j(r,L)  (j=1 or j=3 with p>=7).

No counting approximation is used.

For every p-free j with nonzero moment, v_p(B_j)>=L by the same l<=L argument. Write u=v_p(a), so L=u+v. Consequently the j-th logarithm term at T=p^b has valuation >= Wj+u. For j=4, B_4=4A by telescoping and M_4=-2, hence the valuation is exactly 4W+u. For any j with p|j, the exact identity v_p(B_pj)=v_p(B_j) follows by separating the p-divisible s in the product; the other factors are p-units. Also M_pj=M_j by Frobenius. The valuation at pj exceeds that at j by (p-1)Wj-1>0, whenever M_j is nonzero. This strict comparison extends to all p-power multiples. Therefore no p-multiple can attain the minimum; among p-free indices j>=5 none can attain it either. M_2=0.

For p=3, the only possible minimum terms are j=1 and j=4, with valuations W+u+E_1 and 4W+u. For p>=7, add j=3 with valuation 3W+u+E_3. A unique minimum implies nonvanishing of the convergent p-adic logarithm (the valuations tend to infinity); this excludes constant 1 for either cluster. For p>=7, a tie of the minimum of W+e,3W+f,4W occurs iff one of these equalities is a minimum pair: e=f+2W and f<=W, e=3W and W<=f, or f=W and 3W<=e. Elementary comparison yields precisely the list in the theorem. The p=3 case is equality of the two displayed valuations. This proves the claimed sufficient test.

## 2. Two-state digit automaton

Let x=jr, p=4t+3 and write its base-p digits d_i, least significant first, padding by zeros. Set lambda_0=0. At place i, c=c_j(L+i), and the previous c is 4-c. Define M=t for c=1 and M=3t+2 for c=3. Since cp=4M+(4-c), if Q=p^(i-1) and R=x mod Q, then

    4*(x mod p^i)>c*p^i
    iff 4*(d_i*Q+R)>(4M+(4-c))*Q.

Since 0<=R<Q, the new bit lambda_i is 0 for d_i<M, 1 for d_i>M, and lambda_(i-1) for d_i=M. In particular E_j=sum lambda_i. Padding terminates after at most two zero digits once all significant digits are read, since at a c=3 place M>=2. Computation uses only two states and digit comparisons; j=3 uses the digits of 3r, not those of r.

This proves unbounded explicit subfamilies, not merely a larger finite census. For p>=7 all digits of r at most t=(p-3)/4 give E_1=0 for either parity. For example r=1+p^N+p^(2N)+p^(3N), N>=1, is even and p-free, with E_1=0. This gives irreducibility for every admissible b,q (every L) in this family, including b=q=1 as r grows without bound, even though A114's sufficient threshold eventually fails. For p=3 with L even, any base-9 digits in {0,1,2} give E_1=0; for example r=2+2*9^N. For L odd, take r=2+6*9^N: the first digit sets a carry, the next zero clears it, and all later digits preserve zero, so E_1=1. These families also work for every admissible b,q and are genuinely unbounded outside the finite reduced-exponent range. The earlier A46 sparse family a=p^ell+1 is not needed here. More generally the theorem applies to any r with E_1<3W (p=3) or E_1<min(3W,2W+E_3) (p>=7), but also when some other term is uniquely minimal.

## 3. Quantitative sparsity of the remaining digit obstruction

For each fixed p,W and parity of L, let 0<r<p^N, p not dividing r. Put t=(p-3)/4, U=t+1, V=3t+3. The number of N-digit strings (including initial zeros at the most significant end) for which at most K of the first N bits are 1 is at most

    C_p(N,K) = (UV)^floor(N/2) V^(N mod 2)
               * sum_(s=0)^min(K,N) binom(N,s) p^s.

Proof: fix the locations of the s one-bits. At a zero-bit position at most M+1 digits are allowed, regardless of preceding bit; at a one-bit position at most p digits are allowed. The product of M+1 over all N positions is at most the first factor, and replacing each selected position by at most p choices increases the product by at most p. Sum over the subsets. All padding bits are nonnegative, so E_j<=K implies this first-N bound. When j=3,p>=7, multiplication by 3 permutes residues mod p^N, so the same bound holds for r.

A minimum tie requires E_1<=3W or, for p>=7, E_3<=W. Hence the number of unexcluded reduced exponents is at most C_p(N,3W) for p=3 and C_p(N,3W)+C_p(N,W) for p>=7, for each parity. In particular it is O_(p,W)(N^(3W) lambda_p^N) with lambda_p=sqrt(3)(p+1)/4<p. Taking both parities multiplies the bound by at most two. This is an explicit effective bound on this specific valuation-test obstruction, not a new claim of eventual irreducibility for fixed k (A78 already invokes the general large-gap finiteness theorem). It is useful because the exact obstruction is computable at arbitrary r and the k-list is uniform in b,q.

## 4. Verification and limits

[DigitCarry136.lean](DigitCarry136.lean), exact Git blob bc1c911b2e6e93499193cd7b4418ebefe711add5, was checked locally using Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true. Nine universally quantified arithmetic lemmas: carry step, scale-gap, two unscaled gaps, threshold digits, both tie regimes, sparse tie implication and unique-minimum disjunction. Axioms only propext, Classical.choice and Quot.sound; no sorryAx. The p-adic and irreducibility bridges in section 1 and counting argument in section 3 are prose, not a complete Lean formalization.

[Exact Python replay](digit_carry136.py), blob e2f0d275bb594f37ff4c101ffdf4fa0e96bf1527, passed 33,341 AP/automaton/Frobenius valuation cases for p in {3,7,11,19,23,31,43}, 1<=r<=400, 0<=L<=6, and 3,362 abstract tie patterns, plus the explicit families. These finite tests are diagnostics only; the proofs are unbounded.

This result builds directly on A114's minimum-comparison sieve and A100's local theorem; the new part is the closed digit formula, two-state recurrence, uniform exceptional k-list, unbounded digit families, and quantitative sparsity bound. No claim is made that every tie can be excluded or that Conjecture 9.1 is solved. In particular, the p=3 case E_1=3W and the p>=7 listed equalities can require higher logarithm precision. Next mathematical target: analyze tied minimum cancellation in terms of normalized AP unit products rather than just increasing the numerical bound on r. Independent review and scoped novelty verification pending.
