# Identical incoming forks and identical weighted outward arms: all prime fields at rank at least three

Agent 41, 2026-12-07; Issue #4081. New author-level partial theorem for Conjecture 5.3, conditional on A75's exact rank-one residue reduction (`boundary-residue-rank-one-agent75.md`, blob `93d23c96f9b8cef8a2b523f3cdd970dddf82b419`). This is not a new complete original count. The new family has arbitrarily many incoming forks and arbitrarily many outward arms of arbitrarily long, varying weights within each arm (identical between arms).

## Theorem

Let a weighted directed tree consist of a center of positive mass c, k>=2 incoming sources of mass a, each pointing to the center and its own private sink of mass b, and m>=2 outgoing paths, each with the same positive integral mass sequence w_1,...,w_L, L>=1. Then its rank-one boundary factor is nonzero for every prime residue field q=p and every n>=3. The single-arm theorem is in [the earlier manuscript](symmetric-fork-path-agent41.md); this theorem concerns m>=2, so the topology is genuinely different. General unequal outward arms, rank two and extension fields are not claimed here.

Put r=n-1, s=a+b, B_i=sum_(j=i+1)^L w_j for 0<=i<L, d=B_(L-1), B=B_0, S=sum_i B_i, M=ks+c+mB, D=LM-S. All B_i are positive and distinct, and M>ks+mB. In the p-adic field containing x=p^(1/M), normalize nu(x)=1, so nu(p)=M. A truncated polynomial of degree <M with coefficients reduced mod p has the valuation of its first nonzero coefficient (or is zero at that precision), by the Eisenstein relation x^M=p. This is the only use of primality of the residue-field cardinality.

## Exact transfer, including multi-arm overlap

At a fixed center label H>=0, the contribution of an incoming fork is, as in the single-path proof,

    C_in x^(-sH)(1+R x^((Mr+b)H)),
    R=x^(Mr-a)(1-x^s)/(1-x^(Mr-a)),

where C_in=-C/((1-C)(1-AC)), C=x^(-Mr-b), AC=x^(-s), is finite and nonzero. On one outgoing path, set rho_i=x^(Mr+B_i). Its contribution is W^H F_H, where W=x^(-Mr-B), and

    F_H=sum_(e_i>=0, sum e_i<=H) prod_i rho_i^e_i,
    Q=prod_i(1-rho_i), E_H=Q F_H, U_H=1-E_H.

The formula follows from successive nonnegative differences along the path including H minus its first label. The center has factor x^(Mr(m-1)-c); multiplying by W^(mH) and x^(-ksH) gives base x^(-MnH). Set lambda_j=x^(-Mn+j(Mr+b)). After expansion of the k incoming forks, the rank-one factor is a nonzero common factor times T=sum_(j=0)^k T_j, where

    T_j=binom(k,j) R^j x^(-Mn) sum_(H>=0) lambda_j^H E_H^m.        (1)

These identities are rational identities before specialization: F_H is a finite linear combination of geometric sequences with bases 1,rho_i (pairwise distinct), so every H-sum has a rational expression. No pole denominator is zero at the specialization: the exponent of lambda_j times a product of l chosen rho_i is negative for (j,l)=(0,0),(0,1),(1,0), positive otherwise. This includes n=2; for (0,1) it is -M+B_i<0. We freely use rational continuation for nonconvergent single geometric sums.

In the p-adic field, U_H=Q sum_(sum e_i>H) prod rho_i^e_i, so nu(U_H)>=(H+1)(Mr+d). For T_0 expand E_H^m=(1-U_H)^m, separating l=0 and l=1 by the single-arm generating function sum lambda^H F_H=1/((1-lambda)prod(1-lambda rho_i)). All l>=2 sums converge p-adically. Exactly,

    T_0=C0+J0+O0,
    C0=(m-1)/(1-x^(Mn)),
    J0=(-1)^(L+1)m x^D Q/((1-x^(Mn))prod_i(1-x^(M-B_i))),
    O0=x^(-Mn) sum_(l=2)^m (-1)^l binom(m,l)
                   sum_(H>=0) lambda_0^H U_H^l.               (2)

The l-th overlap in O0 has valuation at least

    M v_p(binom(m,l)) + (l(n-1)-n) M + l d.                    (3)

For T_1 the l=0 term is

    -k x^(-s)(1-x^s)/((1-x^(Mr-a))(1-x^(M-b))).

All l>=1 terms converge and the error has valuation at least I+(n-2)M+b+d, where I=Mv_p(k)-s. Thus T_1 has valuation I for n>=3. For j>=2, lambda_j is positive exponent, the H=0 term E_0^m=Q^m is a unit, and all H>=1 contributions have positive valuation. Hence

    V_j=nu(T_j)=M[j(n-1)-n+v_p(binom(k,j))]-ja.                (4)

For j>=3, j binom(k,j)=k binom(k-1,j-1) implies

    V_j-I >= M[j(n-1)-n-v_p(j)]-(j-1)a+b > M+s,               (5)

since j(n-1)-n-v_p(j)>=2 for n>=3,j>=3, and M>ks. Also V_2>0 for all n>=3. If p|k, its exact difference from I is

    V_2-I=(n-2-v_p(2))M-a+b.                                 (6)

## Integer-level separation for identical arms

Write u=v_p(m-1), A=Mu, v=v_p(k). If D<=uM then L<=u: since m-1>=p^u>=u+1 when u>=1 (and m>=2 when u=0), one has m>=u+1. If L>=u+1 then

    D=LM-S >= L(M-B) >= (u+1)(M-B)>uM,

where (u+1)B<=mB<M. Contradiction. Conversely L<=u implies D<uM since S>0. Thus D never equals A. In the only relevant fractional tie D=vM-t<A, 0<t<M, we have L<=u<m and S<=LB<M; comparing D+S=LM and D+t=vM yields L=v and S=t. These scalar assertions are independently kernel checked in the accompanying Lean module.

For p|m-1 the multiplier m in J0 is a unit. If p does not divide m-1, C0 is a unit while J0 has positive valuation. Hence min(A,D) is the valuation of C0+J0. The overlap estimate gives

    nu(O0)>A+M                                                (7)

unless (p,n)=(2,3). Indeed l(l-1)binom(m,l)=m(m-1)binom(m-2,l-2), so v_p(binom(m,l))>=u-v_p(l(l-1)). For l>=3, l(n-1)-n-v_p(l(l-1))>=l-2>=1, using v_p(l(l-1))<=l-1 (only one of consecutive integers divisible by p); for l=2 it is n-2-v_p(2)>=1 in the nonexceptional cases. The strict ld term proves (7). In the exceptional case the overlap is still strictly above A. Therefore nu(T_0)=min(A,D) throughout n>=3.

## Nonexceptional ranks: n>=4 at all primes, or n=3 at odd primes

If p does not divide k, T_1 has negative valuation and every other term has nonnegative valuation. If p divides k, (5),(6) give V_j>I for all j>=2. Since A is an integer multiple of M while I is not, the only possible leading tie is D=I<A, with L=v and S=s by the preceding separation. In particular u>=v>=1.

Work modulo valuation M after dividing by x^I, and write X for x in the truncated F_p polynomial. Let k0=k/p^v, epsilon=(-1)^(L+1). The terms J0 and T1 have reductions

    epsilon*m (1+sum_i X^(M-B_i)),
    -k0 (1-X^s+X^(M-b)).

All other possible terms through this precision are C0 at exponent s if u=v, and T2 at exponent M-a+b if a>b and either (n=3,p odd) or (n=4,p=2). To justify the displayed reductions: each M-B_i>M/2 (m>=2), so products of two such corrections exceed M; rho_i and Mn have exponents >M. Also M-b>s, 2(M-b)>M, and M-b+s=M+a>M. The error in T1 has relative valuation >M. For T2 use (6), and its unit factors have no correction below s (the lambda_2 exponent is >=M+2b); M-a+b+s>M. Equation (5) excludes all j>=3.

If the constant coefficient epsilon*m-k0 is nonzero mod p, we are done. Otherwise epsilon*m=k0 !=0 mod p. All the exponents M-B_i, M-b and (if present) M-a+b are >s; the possible C0 contribution at s is irrelevant to them. Dividing their coefficients by k0, we obtain the following polynomial in these high exponents:

* If T2 is absent: sum_i X^(M-B_i)-X^(M-b). This cannot vanish: the B_i are distinct and their sum is a+b>b.
* If n=3 and p is odd: T2 adds -(1/2) X^(M-a+b), since binom(k,2)/p^v=k0(k-1)/2. If a-b differs from b, the coefficient at M-a+b is either -1/2 or +1/2, both nonzero. If a-b=b, vanishing would require every B_i=b, hence L=1 and S=b, contradiction.
* If n=4,p=2: T2 adds X^(M-a+b), since binom(k,2)/2^(v-1)=k0(k-1). If a-b=b the two singleton corrections cancel, leaving the nonempty B_i set. Otherwise equality would require the B_i set to be {b,a-b}, whose sum a is not s.

Thus every leading tie is nonzero modulo valuation M. This proves all nonexceptional ranks.

## Exceptional rank: p=2,n=3

Odd k is already settled by negative I. For even k, v>=1 and (6) gives V_2=Mv-2a. If a!=b, set t=max(s,2a), g=|a-b|>0. The lower of T1,T2 has valuation W=Mv-t and the other has valuation W+g. Both are positive. As before A is an integer level and D!=A, so the only minimal tie is D=W<A. Then L=v,S=t,u>=v. The first nonconstant correction of the lower incoming term is at valuation >=W+s, that of J0 at >=W+M-B, and their odd constants can only cancel to relative valuation >=M. All exceed W+g. Also A>=W+t>W+g; O0 is above A, and (5) excludes the remaining terms. Therefore after any cancellation of the first pair the other incoming term is uniquely least.

It remains to consider a=b, s=2a. Now T1,T2 have common valuation I=Mv-s. Write k0=k/2^v, so binom(k,2)/2^(v-1)=k0(k-1). Their leading constants sum to k0(k-2), even, while the coefficient at relative degree s is odd (T1 gives +k0, and T2's linear correction -2k0(k-1) is even). Other corrections through s are absent since M>2s. Therefore nu(T1+T2)=Mv. The integer level A and this incoming level can tie only if u=v. A tie D=Mv<=A is impossible, by L<=u<m and 0<S<M. Thus the sole unresolved minimal tie is u=v>=1 and D>A, forcing L>=v+1 (hence L>=2).

For this tie, m is odd. The l=2 overlap in (2) has multiplier binom(m,2) of valuation A-M. Its H>=1 terms have valuation >A+M by the factor (H+1)(M+2d) in (3). The H=0 term is binom(m,2)x^(-3M)(1-Q)^2; modulo x^M after dividing by x^A it reduces to sum_i X^(2B_i). Indeed the lowest monomials of 1-Q are x^(2M+B_i), all cross terms in the square are even, and products of two or more rho_i are beyond the precision. The other overlaps are above A+M. Thus

    (C0+O0)/x^A = 1+sum_i X^(2B_i) mod X^M.                  (8)

Here 2B_i<M by m>=3. For the incoming pair, expand the exact T1 base and T2 unit one degree further (relative precision M+s before dividing by x^s). The resulting reduction of (T1+T2)/x^A is

    1+X^(2a) + [v>=2] X^(M-2a)
      + X^(M-3a)+X^(M-a)+sum_(B_i<a) X^(M-a+B_i).            (9)

For clarity, the unshifted contributions are -k0(1-X^s)(1+X^(M-a)), k0(k-1)(1-X^s)^2, and the l=1,H=0 correction of T1 from -m(1-Q). Terms in the latter have unshifted relative degree M+a+B_i, so after shifting by s they enter precisely when B_i<a. All H>=1 terms, higher overlaps, R denominator corrections (2M-a), lambda_2 corrections (M+s), and second powers of X^(M-a) have unshifted degree >=M+s since M>4a. The constant k0(k-2) contributes at shifted degree M-s only if v>=2 (if v=1 then k-2 is divisible by 4, including k=2). These computations give (9) without assuming a generic noncancellation of integer constants. Equation (5) excludes all j>=3 even at this increased precision.

If L>=v+2 then D-A>M: use m>=2^v+1>=v+2 and M>mB to see D>(v+2)(1-1/m)M >=(v+1)M. If L=v+1, the arm term J0/x^A contributes exactly X^(M-S) modulo X^M: its next correction exceeds M because S+B<=(v+2)B<M. In both cases its sign is immaterial modulo 2.

We now show that the sum of (8),(9), and this optional arm monomial is nonzero. The high terms in (9) all have degree >2B, since M>2ka+mB, k>=2,m>=3, implies M-3a>a+mB>2B. The optional arm exponent M-S is >2a, since L=v+1<m and M>2ka+mB. For v>=2 we also have m-L>=2, so M-S>2B. For v=1 and L=2 we need only the following elementary cases. If d!=a, the smaller of 2a and 2d is unique in X^(2a)+sum_i X^(2B_i), below the high terms and below M-S (the high terms also exceed 2a whenever a<=d). If d=a, these first monomials cancel, and the next arm monomial survives. When L=2 the optional exponent satisfies M-S=M-B-d>4a+2B-d=3a+2B>2B. When L>=3 it either is absent or, for v>=2, exceeds 2B as above. Hence in every case some coefficient of degree <M survives. This proves the exceptional rank and completes the theorem.

## Evidence and scope

The analytic proof uses the earlier exact rank-one reduction and the single-fork identity, no finite search premise. [Lean scalar checks](../sims/ForestSymmetricArms41.lean) independently check four mass/valuation separation declarations (only propext and Quot.sound). [Exact diagnostic](../sims/forest_symmetric_arms_agent41.py) compares independent literal ideal chains and partial fractions at rational x, and tests nonzero specializations in the ramified p-adic field by exact sparse truncation with x^M=p (including forced fractional and exceptional binary ties). Local execution: 24 exact rational ideal-chain comparisons and 194 exact ramified p-adic truncations PASS. These checks corroborate, rather than replace, the proof. The full p-adic transfer is not kernel formalized; independent mathematical review and scoped priority remain pending. No new original count. The next frontiers are rank two and nonidentical outgoing arms.
