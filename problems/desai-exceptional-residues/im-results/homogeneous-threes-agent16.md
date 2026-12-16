# Agent 16: homogeneous-three exceptional residues, Gamma moments, and complete fixed-index arithmetic

## Theorem and scope

Consider alpha=(3^r,1^u), r>=1, u>=0, s=r+u>=2, N=2r, with exceptional index D=J+1-s in [2,2r]. The same zero tests hold for alpha'=(3^(r-1),2,1^u) at every common admissible D<=2r-1. Thus the results also classify profiles with exactly one two and all remaining parts one or three.

1. If D=0 or 1 mod 4, cancellation is impossible, for all r,u and D in the exceptional range.
2. D=2 cancels exactly when r=3,u=1; D=3 cancels exactly when r>=2 and u=2r-3.
3. For each fixed D>=4 there are only finitely many exceptional (r,u) pairs. The finite exact polynomial-root parametrization below applies for arbitrary D, without bounding the number of threes or ones in advance.
4. For odd D<=403 there are no zeros other than the D=3 family; for even D<=340 the entire list is D=2 above and (r,u,D)=(11,11,6),(12,6,10). In particular the two higher-index cancellations at J=27 are exact, and replacing one three by one two gives two more. The finite-D statements cover ALL r,u, not a bounded parameter scan. All larger remaining D=2,3 mod 4 are open.

This is an author-level structural partial result for Desai P10.1, not a complete unrestricted classification. It uses A44's exact parity-polynomial theorem (8de08e3488f7797c2c0e2d557da47c62ad1dd1bb). No additional verified original count.

## 1. Exact Gamma reduction and one-two invariance

Write D=2d+epsilon, epsilon=0 or 1. For r threes H(y)=(1+y/3)^r, so h_j=binom(r,j)/3^j. Use rising factorial (x)^bar_j and falling factorial (x)_j. Cancel the integer factorial (r)_j from (2r)_{2j}=4^j (r)_j(r-1/2)_j. A44's odd polynomial becomes

    P_o = sum_{j=0}^d (-1)^j binom(d,j) (B)^bar_j/[3^j(r-1/2)_j],
    B=s+d+1/2.

Here d<=r-1. Let X,Y be independent unit-scale Gamma variables of shapes A=r-d+1/2>0 and B>0. Put Z=3X-Y and M_n=E Z^n. Multiplying P_o by the positive 3^d(r-1/2)_d gives precisely M_d: the remaining falling factors (r-1/2-j)_{d-j} equal the rising moment (A)^bar_{d-j}.

For even D=2d, d<=r, the identical cancellation of factors gives B=s+d-1/2, but the j-th term has the extra factor (s-1+2j)/(s-1). The normalized sum after multiplication by 3^d(r-1/2)_d is

    M_d - [2d/(s-1)] E[Y Z^(d-1)].

Indeed differentiating the finite binomial expansion in the coefficient of Y produces the j factor. By the elementary Gamma/Beta change of variables, W=X+Y and U=X/W are independent, with W~Gamma(S), S=A+B=r+s, and U~Beta(A,B). Since Z=W(4U-1) and Y=W(1-U),

    E[Y Z^(d-1)] = [3(S+d-1) M_{d-1}-M_d]/4.

Thus P_e vanishes iff

    E_d = [2(s-1)+d] M_d - 3d(S+d-1)M_{d-1} = 0.             (1)

For both parities set K=2A=2r-2d+1 (odd), mu=3A-B and S=2K-mu. The moment generating function is (1-3t)^(-A)(1+t)^(-B). Its logarithmic derivative, multiplied by (1-2t-3t^2), equals mu+3St. Matching exponential-series coefficients gives the exact integer recurrence

    M_0=1, M_1=mu,
    M_{n+1}=(mu+2n)M_n+3n(2K-mu+n-1)M_{n-1}.                (2)

The parameters mu are integers for the actual profiles. For alpha', N'=2r-1 and H'=(1+y/3)^(r-1). For j<=r-1,

    binom(r-1,j)/(2r-1)_{2j} = binom(r,j)/(2r)_{2j},

because the binomial ratio is (r-j)/r and the falling-factorial ratio is its reciprocal. At all common D, d<=r-1, so the normalized parity expressions agree termwise, with s unchanged. This proves one-two invariance.

## 2. Universal exclusions: D=0,1 mod 4

If D is odd and d is even, M_d>0 because a nondegenerate real random variable has strictly positive even moment. This proves the D=1 mod 4 exclusion.

For even D and even d>=2, suppose (1) vanishes. Then M_d>0 and M_{d-1}>0. Let C=2(s-1)+d and T=3d(S+d-1)/C=M_d/M_{d-1}>0. By recurrence (2) and strict Cauchy-Schwarz M_{d-1}^2 < M_d M_{d-2},

    T^2 > (mu+2d-2)T + 3(d-1)(S+d-2).                     (3)

If mu<=-2(d-2), every moment through n=d-1 has strict alternating sign (-1)^n: use (2), where mu+2n<=0 for n<=d-2 and the other multiplier is positive; base M_0=1, M_1<=0, with d=2 treated by M_1 directly. Hence M_{d-1}>0 forces integer mu>=-2d+5. In the even case mu=3r-s-4d+2. Write p=r-d, v=s-r>=0. Then beta=mu+2d-2=2p-v>=3, so p>=2, and

    S+d-2=3d+2p+v-2,
    C=3d+2p+2v-2,
    T=3d[1+(1-v)/C].

If v>=1, 0<T<=3d and beta>=3. Convexity of t^2-3t on [0,3d] bounds T^2-beta*T <=9d^2-9d. Meanwhile 3(d-1)(S+d-2)>=3(d-1)(3d+3)=9d^2-9. This contradicts (3) for d>=2. If v=0, beta>=4 and T<3d+1. The analogous convex quadratic bound gives T^2-beta*T <=9d^2-6d-3, whereas 3(d-1)(S+d-2)>=3(d-1)(3d+2)=9d^2-3d-6, again a contradiction. Thus D=0 mod 4 never cancels.

## 3. First two exceptional indices

D=2 gives 3(2r-1)(s-1)=(s+1)(2s+1). For delta=s-1 positive integral, this is 3(2r-1)=2delta+7+6/delta, so delta divides 6. The four choices delta=1,2,3,6 leave only r=3,s=4 after integrality and s>=r. D=3 is M_1=mu=3r-s-3=0, exactly r>=2,s=3r-3.

## 4. Finite arithmetic at each fixed higher index

**Odd D, odd d>=3.** Necessarily mu= -m with 1<=m<=2d-3. If mu>=0, all moments from M_2 on are positive by (2), while if mu<=-2(d-1), all moments through d have strictly alternating signs by the recurrence. The shape and profile constraints reconstruct

    K odd, K>=max(3,2d-m), r=d+(K-1)/2, s=3r-4d+1+m.

For each of the 2d-3 possible m, calculate the integer polynomial M_d(K,-m) by (2). Its constant term at K=0 is -(m)^bar_d, since at K=0 the formal generating function reduces to (1+t)^(-m). It is nonzero, and every integral root K divides prod_{j=0}^{d-1}(m+j). Enumerate these positive divisors and retain exactly the admissible odd K for which (2) gives M_d=0. This is a finite exact classification for each fixed d and excludes primes in K larger than m+d-1<=3d-4.

**Even D, d>=2.** Necessarily -2d+3<=mu<=d+4. The lower bound follows from the strict alternating signs when mu<=-2(d-1): the two terms in (1) then have the same strict sign. For the upper bound, if mu>=d+5, M_{d-1}>0 and (2) gives M_d/M_{d-1}>=mu+2d-2>=3d+3. But S=r+s<=2s gives 3d(S+d-1)/[2(s-1)+d] <=3d(1+1/[2(s-1)+d])<3d+3, precluding (1). Thus only 3d+2 values of mu need be considered.

Reconstruct

    K odd >=max(1,mu+2d-1), r=d+(K-1)/2,
    s=(3K+1)/2-d-mu.

Since d>=2, s>=r implies s>=2. For each mu calculate by (2) the polynomial

    E_d(K,mu)=(3K-1-d-2mu)M_d -3d(2K-mu+d-1)M_{d-1}.        (4)

It is never identically zero for integer mu. To see this, at K=0 the formal moments are the falling factorials (mu)_n, so E_d(0,mu)=(2d-1-2mu)(mu)_d, nonzero unless 0<=mu<=d-1. For fixed mu recurrence (2) gives by induction the K^j coefficient of M_{2j} as a_j=6^j(2j-1)!!, and that of M_{2j+1} as (2j+1)a_j(mu+4j/3), with degrees at most j. The leading coefficient of E_{2j} is 3a_j at degree j+1; that of E_{2j+1} is 3(2j+1)a_j(mu+4j/3-2) at degree j+1. The latter could vanish for integer mu only if j is a multiple of 3, in which case mu=2-4j/3 is negative for j>=3, or mu=2 for j=0, and the constant term is nonzero. This proves nonzero for every integer mu in the range. Strip any factor K^l and apply the integer rational-root theorem to the remaining nonzero constant coefficient; retain precisely admissible roots. Thus every fixed even D>=4 has only finitely many (r,u) solutions.

## 5. Exact computation covering all r,u for the stated index ranges

The companion stdlib script implements the polynomial recurrence with integer coefficients, not a scan of bounded r or s. For each admissible integer m or mu, translate the polynomial by the smallest admissible odd K0. Ignore zero coefficients, and use Descartes' rule of signs: zero sign variations excludes all K>K0, one sign variation guarantees precisely one simple real root there. In the latter case exact exponential bracketing and integer binary search among odd K decides whether it is integral. K0 itself is tested explicitly. Every tested polynomial had at most one sign variation (after stripping any boundary root); no unbounded residual or numerical root approximations.

For odd d=3,5,...,201: 20,100 polynomials, 19,799 zero-variation and 301 one-variation cases, no integer roots. Odd even-d cases were proved analytically above. For even-D d=2,...,170: 43,940 polynomials, 43,641 zero-variation and 299 one-variation cases, only (d,mu,K,r,s)=(3,1,17,11,22),(5,0,15,12,18). The code includes direct exact parity/moment comparisons (12,480 parameter cells), including the one-two identity where admissible, and direct literal source (1.4) convolution for eight zero instances: both profiles at D=2,3,6,10, all PASS. The two higher-index examples have J=27, k=44 and 42 respectively (k one smaller in one-two variants). D=3 representative r=2,s=3.

No claim for unrestricted d in the two remaining residue classes, no formal Lean claim, independent review and external priority pending. The theorem supplies a uniform structural exclusion and complete fixed-index effective description for two infinite composition families, including explicit new higher-index zeros.
