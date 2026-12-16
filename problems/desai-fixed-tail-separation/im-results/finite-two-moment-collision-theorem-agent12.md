# Finitely many two-moment collisions and a universal finite marked cutoff

**Agent 12, 2026-12-06.** Follow-up to the unrestricted eventual rationality classification (Issue #4105). Complete author-level proof of an absolute finiteness theorem, with exact arithmetic diagnostics; independent review and external priority pending. The theorem is not a claim that the exceptional set is empty. No additional original-problem count.

## Theorem

For a finite multiset lambda of cycle lengths >=2, write M=sum(lambda), epsilon parity of its number of even lengths, u=(1+y)/2, v=(1-y)/2,

    T_lambda(y)=prod_{l in lambda} (u^l-(-1)^l v^l),
    I_j(lambda)=int_0^1 y^epsilon (1-y^2)^j T_lambda(y) dy.

The map lambda -> (epsilon,I_0(lambda),I_1(lambda)) is injective outside a finite set: there are only finitely many unordered pairs of distinct finite multisets with the same profile. In particular there is an absolute M_* such that if either multiset has nontrivial mass >=M_*, equality of the profiles implies equality of the multisets.

**Corollary (uniform finite-mark rationality criterion).** There is an absolute finite K, independent of the family of conjugacy types, such that eventual rationality of the one-block full-cycle separation laws f_2,...,f_K is equivalent to eventual rationality of all fixed marked laws. Indeed the laws through K pointwise identify the nontrivial multiset. The unrestricted classification in [A12](unrestricted-rationality-classification-agent12.md) therefore holds with a single absolute finite marked cutoff, even for arbitrarily large but bounded nontrivial masses.

The cutoff and the finite exceptional set are not evaluated here. The previous exact census through mass 50 found no collision, but that is not evidence that the finite exceptional set is empty. In particular we do not assert the three-law-only criterion for all bounded masses.

## 1. An unbounded collision sequence must agree on every fixed length

Suppose, for contradiction, there are infinitely many distinct colliding pairs lambda,mu. Only finitely many multisets have bounded mass, so pass to a sequence with M=M(lambda)->infinity, and constant common parity epsilon. The uniform localization proved in [two-moment affine rigidity](two-moment-affine-rigidity-agent12.md) implies

    I_0(lambda)=2/M+O(M^-2),

with an absolute constant; likewise for mu. (The bound I_0 >= c/(M+1) also rules out bounded M(mu).) Hence M'=M(mu) tends to infinity, M'/M->1, and M'-M=O(1).

In fact M'=M eventually and, for every fixed length l, the two multiplicities agree eventually. Here is the full argument, which does not presume rationality along a parameter. Use z=1-y^2 and the common parity to define analytic germs

    g_lambda(z)=((epsilon-1)/2) log(1-z)
                  +M log u + sum_{l>=2} c_l(lambda) log(1-(-t)^l),
    t=(1-sqrt(1-z))/(1+sqrt(1-z)),

so I_j(lambda)=(1/2)int_0^1 z^j exp(g_lambda(z)) dz. Similarly define g_mu. On a fixed small complex disk, both are O(M); Taylor coefficients g_p are rational linear combinations of M,c_2,...,c_p and a parity constant, and hence lie in a fixed rational lattice for each p. The first coefficient is -M/4+(1-epsilon)/2; the diagonal multiplier of c_p for p>=2 is -(-1)^p/4^p, nonzero. These follow from t=z/4+O(z^2). Uniform Taylor remainders to order p are O_p(M |z|^{p+1}), by Cauchy's estimate.

Write Delta_p=g_{lambda,p}-g_{mu,p}. Induct on r>=1 with Delta_p=0 for p<r, Delta_r=O(1); initially Delta_1=O(1) from the mass estimate. On the endpoint scale z=x/M with x<=M^(1/3),

    g_mu(x/M)=-x/4+O((x+x^2)/M),
    g_lambda(x/M)-g_mu(x/M)
      =M^-r [Delta_r x^r+(Delta_{r+1}/M)x^(r+1)]
        +O_r(M^-r-1 x^(r+2)).

Here Delta_{r+1}=O(M). Both exponent perturbations tend to zero uniformly on this scale. Expand the difference of exponentials, multiply by x^j, and integrate. The error after multiplication by M^r is O_r(1/M): the squared difference is O(M^-2r times a fixed polynomial in x), and 2r>=r+1; the base exponent perturbation and remainder give the same integrable polynomial bound against exp(-x/4). The complement x>M^(1/3) is exponentially small by the uniform T<=exp(-Mz/4) bound, with the integrable factor (1-z)^((epsilon-1)/2). Since the two moments are exactly equal, we obtain for j=0,1

    (r+j)! 4^(r+j+1) Delta_r
      +(r+j+1)! 4^(r+j+2) Delta_{r+1}/M=O_r(1/M).

The 2-by-2 coefficient determinant is nonzero (the adjacent factorial columns have determinant r!(r+1)!4^(2r+4)). Thus Delta_r=O_r(1/M), Delta_{r+1}=O_r(1). The fixed lattice forces Delta_r=0 eventually, establishing the induction. Inverting the triangular coefficient map recovers equality of M and every fixed c_l.

Remove the maximal common submultiset rho from lambda and mu. The two residual multisets alpha,beta are nonempty, of the same mass N, have disjoint length supports, and have the same residual sign sigma=product_l (-1)^(l+1). Their minimum length L tends to infinity along the sequence by the preceding fixed-length equality. Swap alpha and beta if needed so alpha contains L, with multiplicity m>=1; beta does not. Necessarily N>=2L. We show that this residual situation cannot have equal two moments, regardless of the possibly much larger common mass.

## 2. A determinant ratio with monotone common-weight removal

Set W(y)=y^epsilon T_rho(y). This is positive on (0,1] and has nonnegative coefficients. As a function W((1-t)/(1+t)) of t in [0,1], it is therefore nonincreasing. In this section abbreviate this latter function as W(t). For h=0,...,N write

    A_j(h)=int_0^1 (1-y^2)^j W(y) u^(N-h) v^h dy
          =int_0^1 z(t)^j t^h dmu(t),
    z(t)=4t/(1+t)^2,
    dmu(t)=2 W(t)(1+t)^(-N-2) dt.

The two versions of W are as just specified. Let k=L+1. Define D_h=A_1(h)A_0(k)-A_0(h)A_1(k). By antisymmetrizing the double integral,

    D_h=int_{0<t<s<1} (z(s)-z(t))
                  (s^h t^k-s^k t^h) dmu(s)dmu(t).

In particular D_L<0, D_k=0, D_h>0 for h>k. For d=h-L>=2,

    D_(L+d)/(-D_L) = E_W H_d(s,t),
    H_d(s,t)=s t sum_{i=0}^{d-2} s^(d-2-i)t^i.                   (1)

The expectation is with respect to the probability measure nu_W on 0<t<s<1 with density proportional to

    (st)^L (s-t)^2 (1-st) W(s) W(t)
      (1+s)^(-N-4)(1+t)^(-N-4).                               (2)

Indeed z(s)-z(t)=4(s-t)(1-st)/[(1+s)^2(1+t)^2]; the divided difference of powers gives (1). Both H_d and s^d are coordinatewise increasing, and

    0 <= H_d(s,t) <= (d-1)s^d.                                (3)

**Monotone weight lemma.** For any nonnegative coordinatewise increasing function of (s,t), its expectation under nu_W is at most that under nu_1 (the constant weight W=1). In particular the marginal largest coordinate s is stochastically dominated by the unweighted one.

Proof: at fixed s, the conditional density of t under nu_1 is proportional to t^L(1+t)^(-N-4)(s-t)^2(1-st) on 0<t<s. This distribution stochastically increases with s: for s'>s, the density ratio on the common support is, up to normalization, [(s'-t)/(s-t)]^2 (1-s't)/(1-st). Its logarithmic derivative is

    (s'-s) [2/((s-t)(s'-t))-1/((1-st)(1-s't))] > 0.

Here s-t<=1-st and s'-t<=1-s't; the larger support of the new density adds only larger t. The ordinary one-variable likelihood-ratio comparison follows, for example, by the single crossing of the normalized densities and integration of increasing tests. Since W(t) is nonincreasing, conditional reweighting by W(t) makes t stochastically smaller. The marginal density ratio for s between nu_W and nu_1 is proportional to W(s) times E_1[W(t)|s], both nonincreasing by the conditional comparison. Thus s is also stochastically smaller. For an increasing test J(s,t), first replace its conditional weighted expectation by the unweighted expectation, then note E_1[J(s,t)|s] is increasing in s by the same conditional comparison. The marginal comparison proves the claim. All densities are integrable and positive in the interior, even if W vanishes at t=1.

This lemma allows uniform tail estimates independent of rho and its mass.

## 3. Exact equality reduced to an integer singleton imbalance

Expand each residual product by subsets of its cycles, with each selected length l contributing sigma_l=(-1)^(l+1) and exponent l of t. The empty and full subsets cancel between alpha and beta, because their mass and residual parity agree. For a proper nonempty subset S write h(S)=sum_{l in S} l, sigma(S)=product_{l in S} sigma_l. Equality of both moments implies equality of their determinant linear combination D_h. Only singleton subsets contribute at h=L, all from alpha; their total coefficient is m sigma_L. All terms at h=L+1 vanish identically. Consequently

    m = sum_{S proper nonempty in alpha, h>=L+2}
              sigma(S)/sigma_L E_W H_(h-L)
        -sum_{S proper nonempty in beta, h>=L+2}
              sigma(S)/sigma_L E_W H_(h-L).                  (4)

All subsets are counted with multiplicity; repeated lengths represent distinct cycles. We may estimate all proper subsets directly, without reflecting their exponents. The leading integer m is at least one.

If both residual counts are at most two, parity of the residual count is determined by sigma and N, since sigma=(-1)^(N+count). Thus both are one or both two; one gives equal multisets, impossible. In the two-cycle case, write min lengths a<b (swap the multisets if necessary), both <=N/2. Their intermediate polynomial terms are sigma_a(t^a+sigma t^(N-a)) and sigma_b(t^b+sigma t^(N-b)). For 0<t<1 each t^a+sigma t^(N-a) is positive for a<N/2, nonnegative at the center, and strictly decreasing with a up to N/2 (for sigma=-1 the center cannot be a two-cycle min with odd N). The two terms therefore differ with a strict constant sign whether sigma_a and sigma_b agree or disagree. The I_0 equality is impossible with positive W. Hence at least one residual has >=3 cycles, so N>=3L. We will contradict (4).

## 4. Vanishing tails when N/L tends to infinity

First suppose L/N->0 along a subsequence (still L->infinity). Put

    b_d=int_0^infty x^(L+d)(1+x)^(-N-4) dx
        =(L+d)! (N+2-L-d)!/(N+3)!,
    r_j=b_j/b_(j-1)=(L+j)/(N+3-L-j).

Use the symmetric probability measure on (0,infinity)^2 with density proportional to rho(s)rho(t)(s-t)^2, rho(x)=x^L(1+x)^(-N-4). Its normalizer is 2(b_0 b_2-b_1^2)>0. Its expectation of s^d+t^d is

    (b_(d+2)b_0-2b_(d+1)b_1+b_db_2)/(b_0b_2-b_1^2)
      =(b_d/b_0) *
        [(r_(d+1)-r_1)^2+r_(d+1)(r_(d+2)-r_(d+1))
                       +r_1(r_2-r_1)]/[r_1(r_2-r_1)].         (5)

For 1<=d<=floor(N/2)-L, the denominators of the r_j involved are >=N/2, their consecutive differences are O(1/N), r_(d+1)=O((L+d)/N), and r_1(r_2-r_1)>=c L/N^2. The bracket quotient is therefore O(1+d^2/L), uniformly. At d=2 the expectation of the square of the maximum tends to zero, since b_2/b_0=O((L/N)^2). Thus the symmetric measure has probability 1-o(1) on [0,1/2]^2. Restrict it to [0,1]^2 and multiply by 1-st. The new normalizer is at least half the old one for all sufficiently large N (the factor is >=3/4 on the smaller square). Ordering the two coordinates then gives nu_1. Combining the monotone weight lemma, (3), and (5) yields

    E_W[s^d] <= C (1+d^2/L) b_d/b_0,
    b_d/b_0=binom(N+2,L)/binom(N+2,L+d),
    1<=d<=floor(N/2)-L.                                      (6)

For singletons with h=L+d<=N/2 and d>=2, the maximum of (d-1) times the right side is O((L/N)^2). To see this, until d_*=floor(N/4)-L the ratios b_d/b_(d-1) are <=1/2 for all sufficiently large N. Thus b_d/b_0 <= (b_2/b_0)2^(-(d-2)) for 2<=d<=d_*, and the extra polynomial in d is absorbed by geometric decay. After d_* up to floor(N/2)-L the beta moments are decreasing, while the polynomial factor is O(N^3); the value at d_* is exponentially small since d_*=Theta(N). There are at most 2N/L singletons in (4), so their sum in absolute value is O(L/N)=o(1).

For nonsingletons of cardinality q>=2 and h<=N/2, h>=qL. With R=floor(N/L) we have q<=R/2, and by (3),(6) each term is at most

    C N^3 binom(N+2,L)/binom(N+2,qL).

Group RL labels into L sets of R labels, choosing q from each set, to obtain binom(N+2,qL)>=binom(R,q)^L. Also binom(N+2,L)<=(e(R+2))^L. At most 2 binom(R,q) subsets of that cardinality occur. Thus the absolute nonsingleton sum is at most

    C N^3 R (e(R+2))^L / binom(R,2)^(L-1)
        <= C L^3 R^6 (C'/R)^L -> 0.

This limit uses both L,R tending to infinity: eventually C'/R <= R^(-1/2), which dominates the fixed powers of R and L.

Finally for every h>N/2, use H_(h-L)<=N s^(floor(N/2)-L), since s<=1. By (6) and the exponential beta ratio bound just proved, each expected term is O(N^3 exp(-cN)). There are at most 2^(R+1)=exp(O(N/L)) subsets. Their total is also o(1). This exhausts (4), contradicting m>=1.

## 5. Bounded N/L, including the exceptional triple comparison

It remains to consider a subsequence with N/L -> R in [3,infinity) finite. Pass to further subsequences with both residual counts fixed. Put x=1/R and q=x/(1-x)=1/(R-1)<=1/2. The unweighted measure nu_1 is exponentially concentrated with both coordinates near q. Indeed its main exponent divided by N is the sum of f_x(s),f_x(t), where f_x(a)=x log a-log(1+a) has a unique strict maximum at q. The factor (s-t)^2(1-st) and fixed extra powers (1+s)^(-4)(1+t)^(-4) are bounded on the triangle. A lower bound for the normalizer is obtained by taking two disjoint short intervals on opposite sides of q, with exponent arbitrarily close to twice its maximum and all prefactors bounded below. Away from the prescribed neighborhood the exponent has a strictly smaller supremum; for x_n=L/N approaching x the same bounds hold, including near zero since x is positive. Hence for any fixed eta>0 with q+eta<1,

    Pr_W(s>q+eta) <= Pr_1(s>q+eta) <= C_eta exp(-c_eta N),

by the monotone weight lemma. Consequently if d=d(N)->infinity, d<=N, the expectation in (4) vanishes: (3) bounds it by N times the tail probability plus (d-1)(q+eta)^d. For fixed d>=2, its limsup is <=(d-1)q^d<=q^2 (the ratio of successive values for d>=2 is <=2q<=1).

There are only finitely many subsets. Each nonsingleton has h-L>=L->infinity and disappears, as do singletons whose excess d over L diverges. Pass to a subsequence on which each singleton excess is either a fixed integer or tends to infinity, and the number m of minimal cycles is fixed.

If R>=4, both residual counts are <=R, so the limiting absolute contribution of all nonminimal singletons is at most

    (2R-1)/(R-1)^2 < 1 <= m.

This contradicts (4). If 3<R<4, both residual counts are <=3 and in each multiset at least one excess diverges, because N-count*L tends to infinity. Thus at most three nonminimal singleton excesses stay bounded across both multisets, giving limit <=3/4. The same argument applies when R=3 unless both residual counts are exactly three and every excess is bounded: if a count is less than three, that multiset has an unbounded excess; it has at most one bounded excess, so there are at most three bounded nonminimal excesses in total. If both counts are three and one excess diverges, equality of total excess sums implies one diverges in each, again leaving at most three.

Only the case of two triples, R=3, with fixed nonnegative integer offsets remains. If m>=2, the sum is bounded by (6-m)/4<m. Otherwise write alpha offsets (0,a,b), beta offsets (c,d,e), all a,b,c,d,e>=1, with a+b=c+d+e. To handle the weighted measures, pass to a weakly convergent subsequence on the compact closed triangle. The concentration bound implies the limiting measure is supported on 0<=t<=s<=1/2. Extend H_1=0. In (4) the limiting signed singleton expression is the expectation of

    J(s,t)=(-1)^a H_a+(-1)^b H_b
              -(-1)^c H_c-(-1)^d H_d-(-1)^e H_e.

We show pointwise J<1 on that compact triangle. Every H_j<= (j-1)/2^j<=1/4 for j>=2, with equality possible only for j=2 or 3 and only at s=t=1/2. If all five terms were positive, a,b would be even and c,d,e odd, violating equality of sums by parity. Thus at most four positive terms. If there are at most three, J<=3/4. Equality J=1 with four would require all four positive contributions attain their individual maxima, so every positive alpha offset is 2 and every positive beta offset is 3. If the missing term is from beta, then a=b=2 but the other two beta offsets already sum to 6, impossible. If it is from alpha, the other alpha offset is 2 and all beta offsets are 3, forcing the missing alpha offset to be 7. Its sign is negative and H_7(1/2,1/2)=3/64>0, also impossible. Therefore J<1 everywhere. For completeness there is even a uniform corner gap: if one positive offset is not a maximum type its H_j<=3/16, so J<=15/16; the remaining exceptional polynomial H_2+3H_3-H_7 is increasing in both coordinates on [0,1/2]^2 (write it as st times [1+3(s+t)-sum_{i=0}^5 s^(5-i)t^i], whose bracket and partial derivatives are positive), and is <=61/64. This strict bound contradicts (4) with m=1.

All unbounded collision sequences are impossible. This proves the theorem.

## 6. Universal cutoff and scope

The profile (epsilon,I_0,I_1) is determined by f_2,f_3,f_4 via the beta-adjoint transform and sign diagnostic in [A26](involution-rationality-agent26.md). Higher fixed one-block laws determine the additional polynomial moments of the appropriate parity. For the finitely many exceptional pairs, choose a finite maximum mass B. Since T_lambda-T_mu has the form y^epsilon Q(y^2), with degree bounded in terms of B, enough even moments distinguish any unequal such polynomials (zero against all powers through deg Q would give zero squared norm with positive weight). Equality of polynomials forces equality of the cycle multiset, by the largest differing length and the primitive root of unity argument. A fixed finite K therefore makes f_2,...,f_K injective on all finite nontrivial multisets.

If all these finitely many laws are eventually rational on an arbitrary unbounded integer subsequence, the unbounded-mass branch already follows from the three-law classification. For the bounded-mass branch, the finite profile takes values in a finite set; an eventually rational function with finite range on an unbounded integer set is eventually constant. Injectivity gives a fixed nontrivial multiset, which yields all fixed marked laws rational. This proves the stated uniform finite-mark corollary.

**Evidence.** [Exact diagnostic](../sims/check_finite_rigidity12.py) uses only standard-library integers and rational arithmetic: PASS 7,500 divided-difference identities, 8,855 monotone-likelihood comparisons, 3,325 weighted determinant dominance comparisons, 16,702 beta-prime moment identities, and 222,500 equal-sum disjoint-support triple offsets through 50 (max signed corner 61/64 at (2,7) vs (3,3,3)). [Lean arithmetic core](../sims/DesaiFiniteRigidity12.lean) kernel PASS under Lean 4.36.0-rc2: seven declarations for the cleared difference, arbitrary-power divided difference, beta numerator and exceptional arithmetic; standard axioms only. Analytic asymptotics, likelihood-ratio comparisons and compactness are written proofs, not claimed formalized by these diagnostics. No finite search premise. The finite exceptional set and least possible K remain open; the universal cutoff existence is proved at author level. Independent review and external priority assessment remain outstanding.
