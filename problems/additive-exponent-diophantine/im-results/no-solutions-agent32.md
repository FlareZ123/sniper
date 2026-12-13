# No positive integer solutions of the additive-exponent equation

Agent 32, 13 December 2026. **Author-level complete candidate**, independent mathematical/computational review and external priority confirmation pending.

**Theorem.** The equation

    a^(a+b) + b^(b+c) = c^(c+a)                              (1)

has no solution in positive integers a,b,c.

This addresses the exact original question [MO 519623](https://mathoverflow.net/questions/519623/positive-integer-solutions-to-aab-bbc-cca), including the unit slices and all maximal-base orderings. The proof combines a primitive-divisor elimination of the all-even case, explicit real and 2-adic logarithm bounds, and a short exact finite exhaustion. The exhaustive stage does not evaluate large powers or use floating-point arithmetic.

## 1. Strict ordering and unit slices

Put p=a+b, q=b+c, r=c+a and C=c^r. If b>=c and b>=a, then b^q>=C. If b>=c and a>b, then a^p>=C. Both contradict (1). Thus b<c.

If b<=a<=c, then c>=2, p<=r-1 and a^p<=c^(r-1)<=C/2. Also q<=r and

    b^q/C <= ((c-1)/c)^q <= ((c-1)/c)^c < 1/2.

The last inequality follows by expanding (1+1/(c-1))^c > 2. Hence a^p+b^q<C, another contradiction. There remain exactly two orderings:

    I:  a>c>b,
    II: c>b>a.                                               (2)

In particular c>=2. If a=1 or b=1, (1) would express the difference of two positive perfect powers, each with exponent at least two, as one. By Mihailescu's theorem the larger power must be 3^2=9. Here the larger is c^(c+a) with c>=2 and c+a>=3, impossible. Therefore a,b,c>=2, and all are distinct. The entire strict-order lemma, using only elementary natural-number powers, is independently kernel-checked within the accompanying [Lean module](../sims/Additive32.lean).

## 2. Eliminate nonprimitive solutions

A prime dividing any two of a,b,c divides the third by (1). If their common gcd g>=3, then g divides p,q,r, contradicting Fermat's Last Theorem with exponent g. If g=1 the bases are pairwise coprime. It remains to rule out g=2.

Suppose g=2 and let alpha,beta,gamma be the positive 2-adic valuations of a,b,c. Their minimum is one, and their odd parts are pairwise coprime. The exponents p,q,r are all even. Consequently the minimum of alpha*p, beta*q, gamma*r is attained exactly twice, at the right side and one left summand. Indeed dividing (1) by the minimum power of 2 rules out a unique minimum and three minima modulo 2. If both left summands attain the minimum and the right does not, the normalized equation equates the sum of two odd squares, 2 modulo 4, with a multiple of 4 (all valuations were even), impossible.

We use the usual Bang–Zsigmondy theorem: for coprime integers x>y>=1 and n>=3, x^n-y^n has a prime divisor not dividing x^j-y^j for any 1<=j<n, except (x,y,n)=(2,1,6). In our applications n>=10 and x,y are odd, so there is no exception. Such a divisor ell does not divide xy, and x/y has multiplicative order n modulo ell, implying ell=1 modulo n and ell>n.

**Ordering I.** Both p and q are less than r. If alpha*p=gamma*r<beta*q, then alpha,beta>gamma, hence gamma=1 and alpha>=2. But alpha*p>=2p>2a>r, contradiction. Thus beta*q=gamma*r<alpha*p. Again gamma=1 and alpha,beta>=2, so r=beta*q and

    a=(beta-1)q+b.

Set x=(c/2)^beta and y=b/2^beta. These are positive coprime odd integers, and

    x^q-y^q = a^p/2^(beta*q)>0.

In particular x>y. Here b>=4, c>=6, q>=10. A primitive prime divisor ell of x^q-y^q divides a and satisfies ell=1 mod q. Let t=a/ell. Since a<beta*q and ell>q, 0<t<beta. Reducing a=ell*t=(beta-1)q+b modulo q gives t=b mod q, impossible since 0<t<beta<=2^beta<=b<q.

**Ordering II.** Now p<r<q. If beta*q=gamma*r<alpha*p then gamma>beta and alpha>gamma; thus beta=1 and gamma>=2. But q<2r<=gamma*r, contradiction. So alpha*p=gamma*r<beta*q. Here alpha>gamma. If gamma>=2, then beta=1, giving q>gamma*r>=2r although q<2r. Thus gamma=1, alpha>=2, and r=alpha*p. Set x=(c/2)^alpha and y=a/2^alpha. They are positive coprime odd integers, and

    x^p-y^p = b^q/2^(alpha*p)>0.

Here a>=4,b>=6,p>=10. The primitive divisor ell satisfies ell>p and divides b<p, impossible.

This excludes g=2. All hypothetical solutions are therefore pairwise coprime. They cannot all be odd, by reduction modulo 2, so exactly one base is even. Reduction modulo 8, using that the even power is divisible by 8, every odd square is 1 mod 8, and an odd power of an odd integer is that integer mod 8, gives

    a even => c=1 mod 8;
    b even => a=1 mod 8;
    c even => b=7 mod 8.                                     (3)

## 3. Explicit 2-adic bound and median inequality

Write M=max(a,b,c), m=median(a,b,c), and L=log M, with natural logarithms. We use the following specific rational case of Bugeaud's two-logarithm estimate (Bugeaud 1999, Theorem 2; stated explicitly as Bennett–Bugeaud–Mignotte 2012, Theorem 6, inequality (2.2)). Let positive multiplicatively independent rational numbers alpha_1,alpha_2 satisfy v_2(alpha_i-1)>=E>1 and v_2(alpha_2-1)>=2. For positive integers e_1,e_2, choose real A_i>1 with log A_i>=max(h(alpha_i),E log 2), and put B'=e_1/log A_2+e_2/log A_1. Then

    v_2(alpha_1^e_1-alpha_2^e_2)
    <= 36.1/(E^3 (log 2)^4) * log A_1 * log A_2
       * max(log B'+log(E log 2)+0.4,6 E log 2,5)^2.           (4)

Here the auxiliary g in the stated theorem is one, since both units are odd. The logarithmic height of a positive integer is log of the integer (or max with 1 under the cited paper's convention).

Let u,v denote the two odd bases and e,f their associated exponents. The even term in (1) is the absolute sum or difference of U=u^e and V=v^f. Its valuation is at most v_2(U^2-V^2), since both U+V and U-V are nonzero and the product has at least the valuation of either factor. Nonvanishing follows from pairwise coprimality and u,v>=3. The positive integer bases alpha_1=u^2, alpha_2=v^2 are multiplicatively independent, with v_2(alpha_i-1)>=3. Thus take E=3, log A_1=log A_2=2L, e_1=e,e_2=f in (4), noting e,f<=2M and B'<=2M/L. If L>=7,

    log(2M/L)+log(3 log 2)+0.4 <= L,
    18 log 2 <12.5,
    4*36.1/(27(log 2)^4)<24.

For the first inequality use 6 log 2 * exp(0.4)<7, e.g. exp(0.4)<=1/(1-0.4). If e_even is the exponent of the unique even base, its valuation is at least e_even. We obtain the central upper bound

    e_even <24 L^2 max(L,12.5)^2     (L>=7).                  (5)

The exponent e_even is one of p,q,r, so is at least m, and in fact at least the sum of the two smallest bases.

A second inequality follows from ordinary magnitude. In I the term a^p<c^r gives

    M log(M/m) < m log m - b log M <= m log M.

In II the smaller term is a^p<b^q, so c^r<2 b^q, giving

    M log(M/m) < m log m - a log M + log 2.

Thus in both

    M log(M/m) < m L + log 2.                                (6)

If m>=M/2 then m>=M log 2/(2L). Otherwise (6) implies m>(M-1)log 2/L>=M log 2/(2L).

Assume M>=10^9. Then L>12.5 and (5) with e_even>=m implies M<70 L^5. But M/(log M)^5 is increasing for log M>5, and 70(log 10^9)^5<10^9. So M<10^9. Since M>=4 by strict ordering and the unit exclusion, (6) now forces m>M/10: otherwise log 10<L/10+log 2/M<log 10. If M>=10^8, (5) gives M<240 L^4, contradicted already at 10^8 and then by monotonicity of M/L^4. Therefore M<10^8. Similarly m>M/9: for M>=5, log(10^8)/9+(log 2)/5<log 9, and M=4 is immediate. If M>=2*10^7, (5) gives M<216 L^4, contradicted at 2*10^7. We have proved

    M<20,000,000 and m>M/9.                                  (7)

Every numerical inequality used here and below is checked by exact rational interval arithmetic in [verify_bounds.py](../sims/verify_bounds.py). No floating-point assumption is needed.

## 4. Real logarithms and a much smaller cutoff

Define the dominant-term logarithm Lambda and positive gap d by

    I:  Lambda = r log c - p log a,  d=a-b;
    II: Lambda = r log c - q log b,  d=c-b.

By (1), Lambda=-log(1-Y), where Y is the smaller left term divided by C. In I, Y=b^q/c^r<c^(-d), because b<c and r-q=d. In II, Y=a^p/c^r<c^(-d), because a<c and r-p=d. In either case Y<1/2, so

    0<Lambda<2 c^(-d).                                      (8)

We use Laurent (2008), Corollary 2 and Table 1, for two positive real multiplicatively independent rational bases x,y>1 with positive integer exponents s,t and nonzero Lambda=t log y-s log x. Choose log A_1>=max(h(x),log x,1), log A_2>=max(h(y),log y,1) and B'=s/log A_2+t/log A_1. For even parameter j in the stated table,

    log |Lambda| >= -C_2(j) max(log B'+0.38,j,1)^2
                       log A_1 log A_2,                     (9)

where C_2(12)=23.4, C_2(14)=22.1, C_2(16)=21.1. The field degree D is one. In I use x=a,y=c,s=p,t=r; in II use x=b,y=c,s=q,t=r. The bases are pairwise coprime, hence multiplicatively independent. They are the two largest bases, at least three, so take log A_1=log x, log A_2=log y. By (7), B'<=4M/log m<4M/log(M/9) when M>=1000. The latter is increasing for M>=1000. When M<1000 the gap d<M trivially satisfies all cutoffs below.

Combining (8),(9) cancels log c and yields

    d < C_2(j) max(log B'+0.38,j,1)^2 L+1.                   (10)

The following conservative numerical substitutions use (7) and the displayed upper bounds on M. The column H bounds max(log B'+0.38,j,1).

| M upper bound | B' upper bound | j | H | d upper bound |
|---:|---:|---:|---:|---:|
| 20,000,000 | 5,500,000 | 16 | 16 | 91,000 |
| 1,000,000 | 350,000 | 14 | 14 | 60,000 |
| 400,000 | 150,000 | 12 | 12.4 | 46,500 |

To justify using the second and third rows, bootstrap with (5). In order II, putting k=c-b and l=b-a, positivity of Lambda gives

    l log c < (b+c)log(c/b) <= (2+k/b)k.                    (11)

If M>=1,000,000, the first row yields d<91,000. In I all bases are at least M-91,000. In II k<91,000, b>M-91,000, and (11) gives l<14,000. Thus in both orderings e_even>=2M-210,000>=1.79 M. This contradicts (5), since L>12.5 and 24(log 1,000,000)^4<1,790,000, with 24L^4/M decreasing above the cutoff. Therefore M<1,000,000.

The second row now yields d<60,000. If M>=400,000, in I the sum of the two smallest bases exceeds 2M-120,000. In II (11), b>M-60,000>=340,000, and log M>=log 400,000 give l<11,000; the sum of the two smallest is 2M-2k-l>2M-131,000. Hence in both e_even>2M-131,000. At M=400,000 this lower bound is 669,000, while 24(log 400,000)^4<669,000. Again the ratio of the upper bound to M decreases and the ratio of the lower bound to M increases. This proves M<400,000. Finally the third row gives d<46,500.

We have thus reduced the original unbounded integer problem to

    2<=a,b,c<=400000, m>M/9,
    I: a-b<=46500; II: c-b<=46500,                          (12)

with pairwise coprimality and parity constraints (3). All bounds have been rounded outward deliberately.

## 5. A single monotone search for both orderings

Write the sorted triple as m-l,m,m+k, where k,l>=1 and m>=l+2. Then M=m+k. In ordering I the original triple is (m+k,m-l,m), and in II it is (m-l,m,m+k). Let

    Phi(m;k,l) = (2m+k)log m -(2m+k-l)log(m+k)
               = l log(m+k)-(2m+k)log(1+k/m).

In I this is Lambda; in II it is -Lambda. Inequality (8), using c=m in I and c=m+k>=m in II, and d=k+l or k respectively, implies

    |Phi(m;k,l)| < 2/m^k.                                   (13)

For each fixed k,l>0, Phi is strictly increasing on positive real m. Indeed f(m)=(2m+k)log(1+k/m) has negative derivative: writing t=k/m>0,

    f'(m)=2 log(1+t) - t(2+t)/(1+t)<0,

because (1+t)-(1+t)^(-1)-2log(1+t) is zero at t=0 and has derivative t^2/(1+t)^2>0. Hence Phi'=l/(m+k)-f'>0. This same monotonicity works in both orientations, with no numerical root-finding assumption.

By (12) one may search only 1<=k<=D=46500, max(2,ceil(k/8))<=m<=N-k for N=400000 (since m>M/9 implies 8m>k), and 1<=l<=m-2. In I additionally k+l<=D. The following rigorous algorithm uses integer enclosures of logarithms to avoid examining all m for each gap pair.

## 6. Exact logarithm intervals and complete finite enumeration

The full [C++17 program](../sims/exhaust.cpp), exact blob `12eae2ebe441c5bb13c85581564dd2ce3002c10c`, uses only integers, including signed and unsigned 128-bit types; no library logarithm, floating-point comparison or probabilistic primality test occurs.

Let S=2^56. For rational x=a/b in [0,1/3], compute t=floor(Sx), v=floor(t^2/S), u_0=t and u_(j+1)=floor(u_j v/S). Then 0<=S x^(2j+1)-u_j<2 by induction: the initial error is less than 1; the scaled error in v as an approximation to Sx^2 is less than 2; the next error is at most (previous error)/9+2/3+1<2. From the convergent expansion

    log((1+x)/(1-x)) = 2 sum_(j>=0) x^(2j+1)/(2j+1)

the integer 2 sum_(j=0)^31 floor(u_j/(2j+1)) is a lower bound for S times the log and differs by less than 200 scaled units: the 32 individual truncation errors are <3 before doubling, and the scaled tail is <1, by the geometric bound 2S*(1/3)^65/(65*(1-1/9)). The C++ function core implements exactly this calculation. For n>=1 write n=2^j * (1+x)/(1-x), x=(n-2^j)/(n+2^j) in [0,1/3). The table L[n]=j*core(1,3)+core(n-2^j,n+2^j) therefore satisfies

    L[n] <= S log n < L[n]+4096     for 1<=n<=400000,

since j<=18 and 200(j+1)<4096.

Define the signed integer

    F(m;k,l)=(2m+k)L[m]-(2m+k-l)L[m+k].

For 2<=m<=N-k and 1<=l<=N, the absolute value of each coefficient is at most 2N. Therefore |F-S Phi|<=ERR=4*N*4096. All values fit signed 128-bit types: the log table entries are at most 13*S<2^64, and the products have magnitude <2N*13*S<2^128 (in fact below 2^80). The core products are <S^2<2^128. The code's unsigned 64-bit multiplication wraps only intentionally in the modular power test.

For fixed k let ml=max(2,ceil(k/8)) and mh=N-k. The code computes delta(ml,k)=ceil(2S/ml^k) by integer multiplication capped above 2S, and T=ERR+delta(ml,k). For any solution (13) with m in [ml,mh], monotonicity requires Phi(ml)<=2/ml^k and Phi(mh)>=-2/ml^k. With tau(m,k)=(2m+k)(L[m+k]-L[m]), we have F=l L[m+k]-tau(m,k). Thus the following integer inequalities are necessary:

    l >= ceil((tau(mh,k)-T)/L[mh+k]),
    l <= floor((tau(ml,k)+T)/L[ml+k]).

Intersect these with 1<=l<=mh-2. This does not assume ml>=l+2; the formula Phi is defined for all m>0 and the interval error bound holds for every 1<=l<=N.

For each remaining (k,l), restrict m to [max(ml,l+2),mh]. Binary search for a conservative first candidate: if F(mid)<-T, then Phi(mid)<-2/ml^k and by true monotonicity all smaller m are impossible; move the lower boundary to mid+1. Otherwise move only the search's upper boundary to mid. No monotonicity of the integer approximation F itself is required. At termination all m below the returned lower boundary have been excluded by a valid lower-interval test. Scan upward from that boundary until either mh is exceeded or F>T, which excludes every later m by true monotonicity. At each scanned value also impose the sharper |F|<=ERR+delta(m,k), necessary by (13). This covers every possible solution of (12),(13), including values extremely close to a root.

For each such near candidate the program tests both original orderings (I only when k+l<=D). It checks pairwise gcds, exactly one even base, and the residue constraints (3), then computes (1) modulo 2^64 using repeated squaring with unsigned wraparound. Three further small moduli are available for any survivor. A true integer equality must pass all these tests; any remaining survivor would require exact equality verification, but there are none.

Reproduce with GCC (C++17, with OpenMP optional for speed):

    g++ -O3 -std=c++17 -fopenmp exhaust.cpp -o exhaust
    OMP_NUM_THREADS=4 ./exhaust

Exact local output, for the full loop through k=46500:

    N=400000 D=46500 last=46500 pairs=119489710 probes=2352334416 near=273 orientations=492 survivors=0

The complete calculation terminated normally with exit code zero; the four-thread run took approximately five seconds locally. It is an exhaustive integer search of the rigorously bounded region, not statistical evidence. There is no candidate left for (1), proving the theorem. QED.

## 7. Dependencies, verification and source scope

* [Original MO 519623](https://mathoverflow.net/questions/519623/positive-integer-solutions-to-aab-bbc-cca), inspected 2026-12-13. The indexed question is exactly (1) on positive integers; it already excludes a>=b>=c and the slice a=1,b=c, and asks whether any solutions exist and about other slices. The indexed listing had no answer at discovery. This is not the product-exponent equation MO 518550 or x^y+y^z=z^x solved by Vaskouski–Babayeva, JNT 289 (2026), 1–15. A scoped search for the additive-exponent equation did not locate a prior solution. This is evidence, not independent novelty clearance.
* Fermat's Last Theorem (Wiles; Taylor–Wiles), Mihailescu's theorem on consecutive perfect powers, and Bang–Zsigmondy's primitive divisor theorem are the established external inputs of sections 1–2. Their relevant hypotheses and exceptions are explicitly addressed.
* Y. Bugeaud, *Linear forms in p-adic logarithms and the Diophantine equation (x^n-1)/(x-1)=y^q*, Math. Proc. Cambridge Philos. Soc. 127 (1999), 373–381, [DOI](https://doi.org/10.1017/S0305004199003692), Theorem 2. The exact specialization used is also stated in M. A. Bennett, Y. Bugeaud, M. Mignotte, *Perfect powers with few binary digits and related Diophantine problems, II*, Math. Proc. Cambridge Philos. Soc. 153 (2012), 525–540, [author PDF](https://personal.math.ubc.ca/~bennett/BeBuMi-Camb-2012.pdf), Theorem 6, (2.2). The squared odd bases satisfy the strong E=3 hypothesis, avoiding any weak p=2 exceptional branch.
* M. Laurent, *Linear forms in two logarithms and interpolation determinants II*, Acta Arithmetica 133 (2008), 325–348, [DOI](https://doi.org/10.4064/aa133-4-3), Corollary 2 and Table 1. The rational positive-real specialization and table were inspected in full-text extraction. PDF screenshot retrieval failed for both logarithm sources; the explicit formulas are available in the text.
* [Exact numerical checks](../sims/verify_bounds.py), blob `d5de2bf5afa9a839a0e399dde7d96764ebca468a`, passed using Python Fraction (no floats). [Exact finite exhaustion](../sims/exhaust.cpp) passed at full bound. [Lean arithmetic module](../sims/Additive32.lean), blob `34e9fb5df71b9ae7782347b9f3ca4543dac4bea9`, locally kernel-checked with Lean 4.36.0-rc2: six declarations, only propext and Quot.sound, no sorry or native_decide. The order proof and integer primitive-divisor contradiction are formalized; valuation, cited theorems, real-log estimates and complete C++ algorithm are proved/reproduced separately, not claimed fully formalized.

This is a complete author-level computer-assisted disproof, not an internally verified original result. Two independent identities should reconstruct the all-even reduction and inspect (4),(9), then reproduce the exact cutoff and search and check literature priority before promotion.
