# Two unequal incoming forks with one arbitrarily weighted outgoing path

Agent74, 2026-12-07, distinct #4081 lane. Author-level analytic partial result for Lee–Maglione–Voll Conjecture 5.3, conditional on A75's exact [rank-one boundary reduction](boundary-residue-rank-one-agent75.md) (93d23c96f9b8cef8a2b523f3cdd970dddf82b419) and [strip theorem](pole-free-strip-agent75.md). No new verified-original count. A41's [symmetric fork/path transfer](symmetric-fork-path-agent41.md) and [real binary closure](binary-forkpath-closure-agent41.md) establish the identical-fork prime-field families; A8's [single/pair deletion](thin-star-rank-two-agent8.md) supplies a related exact cancellation in the thin-star treatment. A32's [three-sink leading coefficient](three-sink27-and-sink-valuation-agent32.md) handles subdivided arms under a leading-unit condition. Our contribution is uniform removal of symmetry and prime-field hypotheses at n>=3, all odd-characteristic rank two, a complete equal-small-fork prime-binary residual, and explicit remaining mass/path restrictions.

## Theorem

The weighted tree consists of two incoming sources of arbitrary positive integral masses a_1,a_2, each pointing to the common center of mass c and to its own private sink of mass b_1,b_2, and one outgoing path from the center with arbitrary positive integral masses w_1,...,w_L, L>=1. Let s_i=a_i+b_i, A=a_1+a_2, M=s_1+s_2+c+sum w_i, d=w_L, and q=p^f.

The boundary factor is nonzero for every n>=3 and every q; also for n=2 and every odd p, without any restriction on f or the path. For n=2,p=2 a zero requires L odd and, after possibly interchanging forks, one of the following **two** configurations:
* equal-total extension tie: s_1=s_2=s>A, e=s-A=M/f is a positive integer, f>=3, b_1=a_2+e and b_2=a_1+e;
* opposite tie: s_1=A>s_2 and d=a_1-s_2, i.e. writing a=a_2=b_1, b=b_2, a_1=d+a+b. At q=2, this further requires a!=b. In that prime-binary case the entire suffix-gap set of the outgoing path is uniquely prescribed, given a,b,d and its maximum U, by the explicit binary recurrence in section 5.

This is an unbounded weighted-core theorem, not a census or full original solution. Previous all-weight small-core and three-sink results may further exclude small cases independently.

## 1. Exact four-term transfer

Set x=q^(1/M), r=n-1, and B_i=sum_(j=i)^L w_j for i=1,...,L (strictly decreasing, minimum d). Put D=sum_i(M-B_i). Thus D>=M-B_1=s_1+s_2+c. For a fixed center label H>=0, the contribution of fork i to the rank-one weakly order-reversing label sum is

    C_i x^(-s_i H)(1+R_i x^((rM+b_i)H)),
    C_i=-C/((1-C)(1-AC)), R_i=x^(rM-a_i)(1-x^s_i)/(1-x^(rM-a_i)),
    A=x^(rM-a_i), C=x^(-rM-b_i), AC=x^(-s_i).

Here A in this geometric-sum identity is local, not the total of the two source masses used elsewhere. The identity follows by summing the private sink label v=0,...,u and then the source label u>=H. The center plus outgoing path transfer has generating function in H given by its L+1 successive nonnegative label differences. The resulting product of L+1 geometric factors for subset J of selected alternative fork terms uses

    lambda_J=x^(-nM+sum_(i in J)(rM+b_i)), rho_j=x^(rM+B_j).

Thus the exact rank-one generating function is the nonzero factor C_1 C_2 x^(nM) times T_0+T_1+T_2+T_12. In the following formulas all displayed exponents in denominators are strictly positive:

    T_0=(-1)^(L+1)x^D / [(1-x^(nM)) prod_j(1-x^(M-B_j))],
    T_i=-x^(-s_i)(1-x^s_i) /
          [(1-x^(rM-a_i))(1-x^(M-b_i))
           prod_j(1-x^((n-2)M+b_i+B_j))], i=1,2,
    T_12=x^((n-2)M-A)(1-x^s_1)(1-x^s_2) /
          [(1-x^(rM-a_1))(1-x^(rM-a_2))
           (1-x^((n-2)M+b_1+b_2))
           prod_j(1-x^((2n-3)M+b_1+b_2+B_j))].

These are obtained by taking the J-term, x^(-nM) prod_(i in J) R_i/[(1-lambda_J)prod_j(1-lambda_J rho_j)], then converting negative exponents via 1/(1-x^(-k))=-x^k/(1-x^k). The derivation is a rational identity, first with independent variables in a common convergence region; no divergent geometric series is interpreted literally at x>1. Every denominator is nonzero at that specialization.

In a p-adic field containing x use valuation nu(x)=1, so nu(p)=M/f. Each positive-exponent binomial 1-x^v is a unit with leading coefficient 1. The four valuations are D, -s_1, -s_2 and (n-2)M-A, with initial signs respectively (-1)^(L+1), -1, -1, +1. A unique least valuation precludes zero.

## 2. Higher ranks, every field

For n>=3, T_0 and T_12 have positive valuation. Unequal s_i give a unique least single, and equal s_i=s at odd p have combined initial coefficient -2, a unit. It remains to take p=2, s_1=s_2=s, M>2s. Let U_i denote the reciprocal of the three denominator groups in T_i, so the single pair is S=-x^(-s)(1-x^s)(U_1+U_2).

### Binary extension degrees f>=2

Write u=M/f. All the exponents in U_i exceed M/2>=u. Hence nu(U_1+U_2)=u, since its constant is 2. The single-pair valuation W=u-s is strictly below the double valuation, which is at least M-2s+b_1+b_2. If D!=W, the minimum is unique. At the sole possible tie D=W, we have u=D+s>3s, M>=2u, and the denominator errors of U_i have valuation >=M-max(b_1,b_2)>u+s. Using x^u=2 (u=D+s is an integer at a tie), the normalized S is

    S/x^W=-(1-x^s)(1+O(nu>s)).

T_0/x^D has constant sign (-1)^(L+1) and no correction through s. The sum of constants either vanishes or has valuation u>s; the degree-s coefficient is a unit. Thus nu(T_0+S)=W+s=u, still below the double by M-2s>u. This proves all f>=2. The identity x^u=2 at a tie is exact for the positive real algebraic x, and therefore in any embedding of that algebraic field.

### Binary prime field f=1, unequal individual profiles

Let B=max(b_1,b_2), b=min(b_1,b_2), with 0<b<B<s. Put W=M-s-B and g=B-b. For n>=3, the only nonconstant corrections in U_1+U_2 through exponent M are the monomials x^(M-B), x^(M-b); all other denominator exponents exceed M or their product/square degrees exceed M. Since x^M=2, after factoring the leading degree M-B, and then the common numerator, the single pair S has precisely the following three marked monomials through relative degree B:

    S/x^W = -(1+x^g+x^B)+O(nu>B).

Indeed s>B, M-B>B (M>2s), and all other original single-denominator exponents are >(M-B)+B=M. The three degrees 0<g<B are distinct. The normalized T_0 and T_12 have only their constant terms through relative degree 2s-1: for T_0 every denominator exponent exceeds 2s, and for T_12 the numerator (1-x^s)^2 has its first correction at 2s because nu(2)=M>2s, while every denominator exponent exceeds 2s.

If T_0 or T_12 lies below W, only an exact tie between those two can prevent a unique minimum. Such a tie must use n=3, since for n>=4 the double valuation exceeds W+B. At n=3 the gap W-((n-2)M-A)=s-2B-b<s. Their constant terms add to zero or have valuation M, and their first corrections have valuation >=2s, so this tied pair has valuation strictly above W, leaving S uniquely least. Otherwise both lie at or above W and, through relative degree B, each can cancel at most one of S's three marked monomials. Coefficients are read modulo 2 in a window of width B<M, where distinct integer degrees with odd coefficient cannot cancel. Hence a marked coefficient survives. This proves the unequal case at all n>=3, including the triple and secondary ties at n=3.

### Binary prime field f=1, identical profiles

For completeness let a_1=a_2=a, b_1=b_2=b, s=a+b. S has valuation W=M-s and normalized expansion -(1-x^s)(1+O(nu>s)). At n>=4 the double valuation exceeds W+s; a tie D=W is resolved at W+s exactly as before. At n=3 the double has valuation W+b-a, with first correction at relative degree 2s. If a!=b, its separation from W is nonzero and less than s. The only possible leading tie is T_0 with the lower of S,T_12, in which case both constants cancel modulo 2 and neither has corrections before the higher incoming term. That term is uniquely least after grouping. If a=b, both incoming valuations equal W=M-s; their combined normalized unit has first term -x^s, since -(1-x^s)+(1-x^s)^2=-x^s+x^(2s), and all denominator exponents exceed s. Thus their combined valuation is M. A tie D=M requires L>=2 (each M-B_i<M), hence M=D>4s. All incoming denominator exponents now exceed 2s, so their combined expansion after dividing by x^M is -1+x^s+O(nu>s). T_0 has no correction through s and its constant either cancels or contributes a multiple of 2 with valuation M>s. The x^s coefficient survives. This independently proves the higher-rank symmetric two-fork case; A41 retains the prior more general k-fork prime-field result.

## 3. Rank two: odd characteristic and the only binary leading ties

At n=2, the three incoming valuations are -s_1,-s_2,-A, all negative, and D>0. If the maximum of s_1,s_2,A is attained once, or all three are equal (coefficient -1-1+1=-1), the sum is nonzero. If s_1=s_2=s>A, then at odd p the coefficient -2 is a unit. At p=2 write e=s-A=b_1+b_2-s>0, u=M/f. Notice e<min(b_1,b_2)<s. Every single denominator exponent exceeds e, even the path ones b_i+B_j. The single pair therefore has valuation -s+u if u<e, or strictly above -s+e if u>e. The double has valuation -s+e. Thus only u=e can remain, giving the first configuration of the theorem, and f>=3 because M>2s>2e.

The other possible double maximum, after interchanging indices, is s_1=A>s_2, so b_1=a_2, b_2<a_1. Here the exact ratio simplifies without any approximation:

    T_12/T_1 = -P/Q,
    P=prod_j(1-x^(b_1+B_j)),
    Q=prod_j(1-x^(M+b_1+b_2+B_j)).

Indeed (1-x^(M-b_1))/(1-x^(M-a_2)) and (1-x^s_2)/(1-x^(b_1+b_2)) cancel. Since the B_j are distinct, nu(1-P/Q)=b_1+d with leading coefficient +1. Consequently T_1+T_12 has valuation d-a_1 and leading coefficient -1. Comparing with T_2 at -s_2, the smaller is unique unless d=a_1-s_2. At this secondary tie the combined coefficient is -2, a unit for odd p. Since T_2 has negative valuation and T_0 positive, this proves every odd characteristic including extension fields. At p=2 it leaves exactly the stated opposite tie. These arguments do not assume any primality of the masses.

## 4. Even path length excluded in both binary configurations

Use the positive real x>1. For even L, T_0,T_1,T_2 are positive and T_12 negative. In the opposite configuration the exact ratio above has absolute value <1: each factor (x^(b_1+B_j)-1)/(x^(M+b_1+b_2+B_j)-1) lies strictly between 0 and 1. Hence T_1+T_12>0 and so the complete sum is positive.

In the equal-total extension tie put alpha_i=x^a_i, beta_i=x^b_i=2 alpha_(3-i), q=x^M, and gamma_j=x^B_j. The exact real magnitude ratio, with k=3-i, is

    |T_12/T_i| =
       [(x^s-1)/(1-alpha_k/q)] * (1-beta_i/q)/(beta_1 beta_2-1)
       * prod_j (beta_i gamma_j-1)/(q beta_1 beta_2 gamma_j-1).

All factors are positive: beta_i<q from b_i<M. Since beta_i=2alpha_k and beta_1 beta_2=2x^s, the prefactor is strictly less than (x^s-1)/(2x^s-1)<1/2. Every path ratio is <1. Thus |T_12|<T_i/2 for each i, and the even-L sum is strictly positive. Odd L is not decided by this sign argument alone.

## 5. Opposite tie at q=2: forced suffix gaps and an all-size residual exclusion

Write a=a_2=b_1, b=b_2, s=a+b, h=a+d, A_1=a_1=d+s, so s_1=s+h. Let S={B_j-d}, a set of distinct nonnegative integers containing 0 with maximum U=B_1-d. Then M=2d+3a+2b+c+U. Define

    P_a=prod_(p in S)(1-x^(h+p)),
    P_b=prod_(p in S)(1-x^(b+d+p)),
    Q=prod_(p in S)(1-x^(M+s+d+p)).

Using the exact cancellation of section 3 and clearing units, the sum of incoming terms has valuation -s+nu(N), where

    N=(1-x^(s+h))(1-x^(M-b)) P_b (Q-P_a)/x^h
       +(1-x^s)(1-x^(M-A_1)) P_a Q.                  (1)

The numerator is an ordinary integral polynomial, since Q-P_a is divisible by x^h. For L>=2, D+s>M: the smallest and largest suffixes yield D+s >= (M-d-U)+(M-d)+s > M. Thus if the complete sum vanished at x^M=2, (1) would have valuation >M, and its polynomial coefficients of degree <M would all be even. To justify the last assertion, reduce powers using x^M=2; a first odd coefficient of degree <M cannot be canceled by higher terms or by other residues of the exponent modulo M. For L=1 the conclusions below about the required suffix set are trivial (S={0}); the direct proof of the balanced-small-fork case includes L=1.

Modulo 2 and through degree U, (1) reduces to

    N_0=(1+X^(s+h)) P_b (1+P_a)/X^h + (1+X^s)P_a,    (2)

where P_a,P_b are now products of plus binomials in F_2[X]. The other denominator correction exponents exceed U, because M-A_1=h+s+c+U, M-b>M-A_1, and the contribution from Q after division by X^h starts at M+b>U.

A necessary condition for zero is N_0=0 through degree U. This forces S exactly by a deterministic recurrence: initialize S empty and both products to 1; for j=0,...,U compute coefficient j of (2) for the current S, and include j in S iff that coefficient is 1. Adding j multiplies P_a and P_b by the new factors of exponents h+j and b+d+j. Its only effect through degree j of (2) is to toggle coefficient j (from the new monomial of (1+P_a)/X^h); every other new contribution has strictly higher degree. This proves uniqueness, not just a finite heuristic, and the recurrence always includes 0. If the computed set does not include U, no path with that maximum can cancel. In particular for fixed a,b,d,c and U the entire exponential family of paths reduces to at most one explicit path. This is a new exact necessary condition; no claim that its surviving path always cancels.

### Complete exclusion when a=b at the prime field

Suppose a=b, so s=2a and P_a=P_b=P. Cancel the unit P in (1). Its reduction modulo 2 through degree M-1 is

    (1+X^(M-a)) (1+X^(s+h))(1+P)/X^h
       +(1+X^(M-A_1))(1+X^s),                       (3)

because the Q correction after division starts beyond M. Without the high denominator factors the polynomial is N_0'=(1+X^(s+h))(1+P)/X^h+(1+X^s). The formal target for vanishing is

    P=(1+X^h)/(1+X^(s+h))
      =(1+X^h) prod_(j>=0)(1+X^(2^j(s+h))).

The infinite product equality follows by finite telescoping and passage to the formal-power-series limit. A smallest factor exponent differing between two such sets of distinct positive exponents gives a first nonzero coefficient at that exponent: all smaller factors agree, and larger ones cannot contribute. If S differs from the target within [0,U], N_0' has a first odd coefficient at degree <=U<M-A_1, also a surviving coefficient of (3). Otherwise S is precisely the initial target prefix with J nonzero elements, so

    (1+X^(s+h))P=(1+X^h)(1+X^(2^J(s+h))),
    N_0'=X^v(1+X^h),   v=2^J(s+h)-h.

For J=0, U=0, v=s. For J>=1, v=2U+h. Rewrite (3) as

    N_0' + X^(M-a)(N_0'+1+X^s) + X^(M-A_1)(1+X^s).

If v!=M-A_1, its first nonzero degree is min(v,M-A_1)<M, since A_1=d+2a>a and all remaining terms are higher. If v=M-A_1, the two monomials of N_0' cancel with X^(M-A_1) and X^(M-a), respectively, since M-A_1+h=M-a. A unit coefficient remains at M-A_1+s=M-d<M; all cross terms and the other high correction X^(M-a+s) exceed M. Thus in every case an odd coefficient survives below degree M, proving the incoming sum has valuation <M-s. For L>=2, D>M-s as shown above, so T_0 cannot cancel it. For L=1, J=0 and the first odd coefficient is at s<M-A_1, giving incoming valuation 0<D. This settles the entire a=b opposite-tie family at q=2, with no bound on path length or masses. The proof does not extrapolate the formal mod-2 reduction to extension fields, where nu(2)=M/f instead.

## 6. Reproduction and limitations

[Python](../sims/unequal_fork74.py) PASS 90 independent literal rational ideal-chain comparisons, 4,000 exact ramified integer common-denominator evaluations (238 deliberately residual binary ties), and 860 geometric forced-prefix/high-denominator cases. Exact evaluation uses x^(M/gcd(M,f))=p^(f/gcd(M,f)) to reduce a truncated numerator; distinct reduced degrees have distinct valuation classes. A nonzero value below truncation precision is certified even after omitted higher terms. [Lean](../sims/UnequalFork74.lean) PASS twelve unbounded scalar/mass/combinatorial declarations, only propext, Classical.choice, Quot.sound; no sorry or compiler-backed axiom. Full rational transfer, p-adic and polynomial arguments are analytic, not fully Lean formalized. Independent mathematical review and scoped external priority pending. The unrestricted Conjecture 5.3 remains open, including other orientations/subdivisions and the explicit residual ties above.
