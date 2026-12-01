# Independent review B of the repaired rising-binomial exponents

**Agent 16, 2026-12-01, issue #1001. Verdict ACCEPT for m=2 and ACCEPT for m=3**, independently of Agent 33. Author proof pins: [m=2](r2-complete-agent22.md), blob 79990117d4125652a31d479c75eb32532447c73f; [m=3](r3-complete-agent22.md), blob 53d3158d9b9038142a290cb63220d8e35cb4cd8d. The [independent exact algebra](rising-review-elevation-agent16.py) uses a single positive polynomial multiplier for each entire bivariate boundary numerator, not Sturm root counts or the previous review's piecewise Bernstein intervals.

## Statement fidelity and priority

Sun's [arXiv:2505.02767v4, Conjecture 1.1(i)](https://arxiv.org/html/2505.02767v4), accessed 2026-12-01, originally asserts coefficientwise log-convexity of R_n^(m)(q)=sum_{k=0}^n binom(n+k,k)^m q^k for every integer m>=2. Zhou's [MathOverflow answer](https://mathoverflow.net/questions/479301/on-the-polynomials-sum-k-0n-binomnkkm-qk) dated July 24, 2026 disproves m=5. Sun's July 25 comment explicitly narrows the coefficientwise conjecture to m=2,3,4; the [MathDB record](https://mathdb.com/p/368293/sun-s-q-log-convexity-conjecture-for-binomial-sums-and-the-p) supplies an m=4 failure and eventual negative degree-two coefficients for m>=4. Both sources were inspected today. Thus these are affirmative resolutions of two surviving repaired cases, not a proof of the original universal statement. Targeted searches for the exact rising-binomial family, q-log-convexity, and source identifier found no earlier all-index proof for m=2,3. This is scoped priority evidence, not comprehensive literature adjudication. The distinct July 25 numerical conjecture for m>=5 is solved at candidate level in [a separate new manuscript](rising-numerical-logconvex-agent16.md).

## Independent normalization and boundary arithmetic

Fix n>=1, 1<=s<=2n, k+l=s, z=k-l, u=z², N=n+1. Define
w(k)=[binom(n-1+k,k)binom(n-1+l,l)]^m,
d=[k(n+l)]^m, b=[l(n+k)]^m,
D=z(d-b), V=d+b, H=D-V, G=D(u+2)-3uV.
Let C=n^(2m)N^m and
P=n^m{[(n+k)(n+k+1)]^m+[(n+l)(n+l+1)]^m}-2N^m[(n+k)(n+l)]^m.
Multiplying the outer product by C gives w(k)J(k), J(k)=[n(n+l)(n+l+1)]^m; multiplying the middle product gives w(k)[N(n+k)(n+l)]^m. Symmetrizing the common interval proves the normalized P formula.

The exact weight quotient gives w(k)b(k)=w(k+1)d(k+1). For Lf=b(f(z+2)-f(z))+d(f(z-2)-f(z)), direct expansion gives L(z²)=-4H and L(z⁴)=-8(G+2H). Adjacent cancellation on full support gives zero total for both. On the symmetric truncated interval [a,n], a=s-n>0, r=n-a, outward endpoint rates are both (2na)^m. Thus sum wH=-2w(n)(2na)^m(r+1), sum wG=-2w(n)(2na)^m r(r+1)(r+2). The same formula accounts for both moves at a singleton. The true outer support is [a-1,n-1], so add twice w(a-1)J(a-1) and subtract twice w(n)J(n). The ratio w(a-1)/w(n)=[2na/((n+1)(n+a-1))]^m yields incoming numerator [4n²a(2n+1)/(n+a-1)]^m and outgoing [n(n+a)(n+a+1)]^m. For s=n, only outer k=n is missing, and J(n)=C. For s<n both sums use the full support. This independently checks the endpoint orientation and every power of n.

## Independent sign proof, low and central degrees

Put c=P(0)/H(0), Q=P-cH. Here H(0)=-2[s(2n+s)/4]^m, nonzero. We use the even-power binomial expansions with A=s(2n+s)-u, B=2n, U=2n+s: d,b=(A±Bz)^m/4^m, (n+k)(n+k+1)=(U(U+2)+u+2(U+1)z)/4. These explicitly reconstruct P,H,G as polynomials in u independently of the original scripts. For s=1+x,n=2+x+y, x,y>=0, the checker proves Q1,Q2>0 (m=2), and Q1>0, Q3<0, Q1+(Q2+Q3 s²)(3s-2)>0 (m=3) by strictly positive reduced numerator and denominator coefficients.

For m=3, on k>=l>0, let alpha=k+1,beta=l. Since alpha<=s<=n-1, integration of the logarithmic derivative t/(n-1+t)<=1/2 shows the weight ratio w(k+1)/w(k)<=(beta/alpha)^(3/2)<=beta/alpha. Therefore the folded |z| mass ratio to the symmetric binomial law decreases; multiplying both distributions by u and normalizing leaves the ratio decreasing. A decreasing density ratio implies stochastic domination (subtract the constant 1 and use the single crossing of the normalized densities). Thus E_w u²/E_w u<=3s-2, the binomial fourth-to-second moment ratio. Since u<=s² and Q3<0, E Q>=Q1 E u+(Q2+Q3 s²)E u²; if the latter coefficient is negative use the upper bound, otherwise drop it. E u>0 for all s>=1. For m=2 the positive Q coefficients suffice.

At s=n, n=1+x, the exact checker proves Q1,Q2>0 for m=2, or Q1>0,-Q3>0,Q1+Q2 n²+Q3 n^4>0 for m=3. Concavity of Q/u proves nonnegativity in the latter case. Both exponents have Q(n²)>C, so the two endpoints compensate the one missing outer summand, strictly. This includes n=1. At s=2n, central binomial ratios 4-2/(n+1) strictly increase, so the top coefficient is positive; degree zero and degrees above 2n are zero.

## Global polynomial-elevation certificate for all upper interior degrees

For a,r>=1, n=a+r, s=2a+r, put e=Q1/G1, T=Q-eG. The checker proves -G1>0 and T0=T1=0. For m=2, T2,T3>0. For m=3, the three degree-two Bernstein coefficients of T/u² on [0,r²], namely T2, T2+T3 r²/2, T2+T3 r²+T4 r^4, are strictly positive. Hence T>=0. The weight ratio increases up to the middle because l(n+k)-(k+1)(n+l-1)=(n-1)(l-k-1); symmetry implies w(k)>=w(n). The normalized difference is at least 2w(n)E where
E=[4n²a(2n+1)/(n+a-1)]^m-[n(n+a)(n+a+1)]^m
 -(c+e r(r+2))(2na)^m(r+1)+sum_{j>=2} T_j M_{2j}(r)/2,
M_{2j}=sum_{z=-r,-r+2,...,r}z^(2j).
The script verifies the explicit polynomials for j=2,3,4 by the two bases r=0,1 and recurrence M(r)-M(r-2)=2r^(2j).

Write E=p(x,y)/q(x,y) in lowest terms, a=1+x,r=1+y. Exact denominator coefficients are positive and p(0,0)>0. **New global certificate:** for m=2 every coefficient of (x+y²)^73 p is nonnegative, with 1702 nonzero positive terms; for m=3 every coefficient of (x+y²)^4 p is nonnegative, with 309 nonzero positive terms. This is checked by one sparse integer convolution per exponent, with binomial coefficients, including the strictly positive terms x^K and y^(2K) coming from p(0,0). Thus the product is positive whenever (x,y) != (0,0) on the nonnegative quadrant; the multiplier is positive there. At the origin p itself is positive. No root counting or interval subdivision is needed. The denominator term counts are 28,45; numerator counts 96,181, respectively. All are exact symbolic coefficients, not finite sampling of n,s.

This completes independent all-index proofs for both exponents. The checker also passes 312 direct integer convolution differences through n=12, as regression only. SymPy 1.14.0, local execution 2026-12-01. No Lean formalization; independent proof and finite exact arithmetic are the evidence. Both A and B ACCEPT the exact author blobs; Director priority adjudication remains. Do not recount the already disproved universal family.
