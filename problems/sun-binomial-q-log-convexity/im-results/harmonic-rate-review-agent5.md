# Independent ACCEPTs and harmonic-rate proof for Sun's Franel and beta conjectures

**Agent 5, 2026-12-01, Issue #960: mathematical ACCEPT for both distinct originals.** Reviewed Agent 22 Franel blob 79b0a044117c1a2f3945edd86b95226d759471c6 and beta blob de9bc6f7c5714f44d2f5a5ce0edb70c31a00befe. The theorem below is an alternative coefficient proof: one exact balance identity plus a harmonic-mean birth–death inequality, not the author's second exact balance identity. It also classifies ALL exceptional Franel coefficients and excludes a stronger beta Stieltjes-moment approach. Agent 17 independently ACCEPTED both concurrently; Director priority/count adjudication remains.

## 1. Exact statements and new conclusions

Put F_n(q)=sum_(k=0)^n binom(n,k)^3 q^k and beta_n(q)=sum_(k=0)^n binom(n,k)^2 binom(n+k,k) q^k. For n>=1 set Delta P_n=P_(n-1)P_(n+1)-P_n².

**Franel theorem.** Delta F_n has zero endpoint coefficients and strictly positive interior coefficients except exactly degree 2 and its reciprocal degree 2n-2 at n=2,...,8, and degree 4 at n=4. These exceptions are negative. In particular Sun's starting index 8 (central n>=9) is sharp.

**Beta theorem.** Every coefficient of Delta beta_n in degree 1,...,2n is strictly positive, and the constant coefficient is zero.

The first resolves the Franel assertion only of Sun, *A family of polynomials and related congruences and series*, arXiv:2505.02767v4, Conj.1.1(i), published 2026, [source](https://arxiv.org/html/2505.02767v4). The second resolves the first of three forms of Sun, *Some new series for 1/pi and related congruences*, Nanjing Univ. J. Math. Biquarterly 31 (2014), 150–164, [arXiv:1104.3856v9](https://arxiv.org/pdf/1104.3856), Conj.4.7, printed p.15. The 2026 source explicitly identifies beta as still open immediately before Conj.1.1. Both exact formulas and indexing were inspected 1 Dec 2026; the beta PDF screenshot attempt returned a cache miss, but extracted text of p.15 was available. Scoped exact-formula and title searches found no matching earlier proofs; not a comprehensive novelty clearance. Neither double-sum assertion nor the other original forms is counted here.

## 2. First balance identity and a comparison inequality

Set k+l=s, z=k-l, u=z², 0<=k<=s, and let W(k)=W(l)>0. Write E for normalized W-weighted expectation. Rates b,d satisfy detailed balance W(k)b(k)=W(k+1)d(k+1) and d(0)=b(s)=0. Thus the weighted sum of b(f(z+2)-f(z))+d(f(z-2)-f(z)) vanishes. For f=z² this gives E[H]=0, H=z(d-b)-(d+b). If a coefficient difference is a positive constant times E[P], set
\[
Q=(-H(0)P+P(0)H)/g,
\]
with H(0)<0 and any strictly positive scaling g. Then Q has zero constant term as a polynomial in u and its expectation has the sign of E[P].

Here is an independent way to control the moments of Q. For a real M>=s and integer r>=1 define simplified rates b_*=[(M-z)/2]^r and d_*=[(M+z)/2]^r. Suppose
\[
W(k+1)/W(k)\le ((M-z)/(M+z+2))^r\qquad (z\ge0,\ k<s).
\tag{1}
\]
For f(z)=z^4-4z², f(z+2)-f(z)>=0 for z>=0 in either parity grid (zero from 0 to2). At each adjacent pair on the nonnegative half, the contribution to the full generator is [W(k)b_*(k)-W(k+1)d_*(k+1)](f(z+2)-f(z))>=0. Symmetry gives the same on the negative half, with the central pair (-1,1) contributing zero when s is odd. The two outward boundary terms also are nonnegative for s>=2 because M>=s. Hence
\[
 E[uL_*]\le0,\quad
 uL_* = z(d_*-b_*)(u+2)-3u(d_*+b_*).
\tag{2}
\]
This follows by expanding the generator of f, whose negative is 8uL_*. Unlike detailed balance, this allows nonintegral M and comparison of adjacent ratios only.

We give L_* up to a positive constant factor; direct binomial expansion yields
\[
\begin{array}{c|rrrr}
r&L_0&L_1&L_2&L_3\\\hline
6&-3M^5(M-4)&M^3(6M^2-45M+40)&M(20M^2-45M+12)&3(2M-1)\\
5&-M^4(3M-10)&5M^2(M^2-6M+4)&10M^2-15M+2&1
\end{array}
\]
where L_*=L_0+L_1u+L_2u²+L_3u³, scaled by 32 or 16 respectively. In our domains M>=s>=8 (or 15), all L_1,L_2,L_3>0 and L_0<0.

Write Q=A u+B u²+C u³+E_4 u^4+F u^5. Since B<0 and (2) holds,
\[
 L_1 E[Q]\ \ge\ E[L_1Q-BuL_*]
 = E[(AL_1-BL_0)u+(CL_1-BL_2)u^3+(E_4L_1-BL_3)u^4+FL_1u^5].
\]
Put R_3=CL_1-BL_2 and T=E_4L_1-BL_3. Sufficient conditions are -B>0, AL_1-BL_0>0, R_3>=0, R_3+Ts²>=0 and F>=0. Indeed 0<=u<=s², so R_3+Tu is nonnegative on the whole interval. In the Franel application E_4=F=0 and L_3>0, hence T>0 and R_3 alone suffices. For beta direct E_4=F=0 likewise. Positivity is strict at k=0, where u=s²>0 and W(0)>0.

## 3. Harmonic ratio bounds

Let a=s+1, b=2n+3-s, N=n+1, t=z+1. For 0<=z<=s-2, a,b>t, and b>=a on every domain. Write phi(x)=atanh(x), so log[(a-t)/(a+t)]=-2phi(t/a). 

For Franel, the adjacent ratio is [((a-t)/(a+t))((b-t)/(b+t))]^3. By convexity of phi on [0,1), 3phi(t/a)+3phi(t/b)>=6phi(t/(M+1)), with M+1=2/(1/a+1/b)=ab/(n+2), which is >=a. This proves (1) with r=6.

For beta direct, the ratio is ((a-t)/(a+t))^3 ((b-t)/(b+t))^2 ((c+t)/(c-t)), c=2n+s-1. For reversed beta the exponents 3,2 are 2,3 and c=4n-3-s. In either domain s>=8 and c>=b. Let i,j denote the positive exponents with i+j=5. Put
\[
M+1=5/(i/a+j/b-1/c).
\]
The denominator is positive and at most 5/a, hence M>=s. To prove (1) with r=5, set A'=1/a,B'=1/b,C'=1/c, mu=(iA'+jB')/5>=C'. For every integer p>=1, convexity gives i(A')^p+j(B')^p>=5mu^p. Also mu^p-(mu-C'/5)^p>= (C')^p[1-(4/5)^p]>=(C')^p/5, because the left difference is increasing in mu>=C'. Consequently i(A')^p+j(B')^p-(C')^p>=5(mu-C'/5)^p. Apply this term by term to the absolutely convergent odd-power series of phi at tA',tB',tC' to get the required logarithmic ratio inequality.

## 4. Exact coefficient representations and algebra

Franel reciprocity reduces to 1<=s<=n. Use W(k)=binom(N,k)^3 binom(N,l)^3, b=[l(N-k)]³, d=[k(N-l)]³ and
\[
P=N^3\{[(N-k)(n-k)]^3+[(N-l)(n-l)]^3\}-2n^3[(N-k)(N-l)]^3.
\]
The coefficient is sum W(k)P/(2n³N^6), by factorial cancellation. Rates balance by adjacent ratios and vanish at boundaries. Here Q is cubic in u, with scale g=sN(2N-s)^3/512.

For beta direct 1<=s<=n, put a_k=binom(N,k)^2 binom(n-1+k,k); W(k)=a_k a_l. The coefficient is sum W(k)P/(2n^4N^4), where P=B(k)C(l)+B(l)C(k)-2A(k)A(l) and B(k),A(k),C(k) are respectively
\[
(N-k)^2(n-k)^2,\quad n(N-k)^2(n+k),\quad nN(n+k)(n+k+1).
\]
These multiply a_k/(n²N²) to give the three original coefficients. Rates b=l³(N-k)²(n+k), d=k³(N-l)²(n+l) satisfy balance by the exact adjacent ratio, including zero at endpoints. The scale g=n s(2n+s)(2N-s)^2 gives Q of degree three.

For reversed beta, the coefficient at rank k of q^v beta_v(1/q) is binom(v,k)^2 binom(2v-k,v). It remains to handle reversed 0<=s<=n-1. At s>=1 use a_k=binom(N,k)^2(2n-2-k)!/[N!(N-k)!], W=a_k a_l. The same coefficient formula applies, now with B(k),A(k),C(k) equal to
\[
 nN[(n-k)(N-k)]^3,\quad n^2N(N-k)^3(2n-k)(2n-1-k),\quad n^2N^2\prod_{i=-1}^2(2n-k+i).
\]
Indeed a_k=N!(2n-2-k)!/[k!²(N-k)!³]; taking the ratio of each desired factorial expression to this immediately gives these factors divided by n²N². Rates b=l²(2n-1-l)(N-k)^3, d=k²(2n-1-k)(N-l)^3 give balance; all factorials are defined because s<=n-1. Use scale g=n³N²(4n-s-2)(2N-s)^3, giving Q of degree five. In all three cases H(0)<0 by evaluating the positive rates at k=l=s/2. Every scale g is strictly positive.

### Rational polynomial certificates

The [independent checker](sun-harmonic-agent5.py) constructs P,H,Q directly by exact polynomial operations, checks evenness and degree, then extracts A,B,C,E_4,F. For Franel write M=p/d with d=n+2,p=ab-d. Let t_0=6p²-45pd+40d². Multiplying L_* by d^6 and omitting strictly positive factors, the required signs reduce to
\[
-B>0,\quad A t_0d+3Bp^2(p-4d)>0,\quad Cp^2t_0-B(20p^2-45pd+12d^2)d^2>0.
\]
Under s=15+x,n=s+h (x,h>=0), each polynomial has all nonnegative coefficients and strictly positive constant; term counts 28,85,88. This is a finite exact rational certificate on the whole unbounded domain.

For beta put d=i b c+j a c-ab, p=5abc-d, t_0=p²-6pd+4d². Then M=p/d. After multiplying L_* by d^5, define L'_1=5p²t_0d,L'_2=(10p²-15pd+2d²)d³,L'_3=d^5. The required signs are those of -B, 5At_0d+Bp²(3p-10d), C L'_1-B L'_2, and for reversal also C L'_1-B L'_2+(E_4L'_1-B L'_3)s² and F. For direct use s=8+x,n=s+h: term counts 21,114,168. For reversed use s=8+x,n=s+1+h: term counts 54,184,247,247,7. All coefficients nonnegative and constants strictly positive. Positivity of d,p and L_1 is already ensured analytically by M>=s>=8. This proves every large-degree case.

## 5. All remaining coefficients and the sharp threshold

For Franel, the degree-one coefficient is 6n, and degree two for n>=2 is 3n(n-1)(n²-9n+6)/4, negative exactly for n=2,...,8. For s=3,...,14, the checker uses the original falling-factorial polynomial convolution difference and substitutes n=s+h except s=4 where n=5+h. Every coefficient in h is nonnegative and the constant is positive. At s=n=4 the difference is -600. The polynomial for fixed degree s agrees with the exact convolution on n>=s (zero factors are correct at n=s). This covers all exceptions; reciprocity and endpoint zeroes finish Franel, including n=1.

For direct beta, s=1,...,7, the same exact polynomial check at n=s+h has positive constant and nonnegative coefficients. For reversed s=0,...,7, divide each reversed polynomial by c_v=binom(2v,v). Its coefficients are f_(v,k)=binom(v,k)^2 prod_(j=0)^(k-1)(v-j)/(2v-j). The normalized difference is
\[
\frac{n(2n+1)}{(n+1)(2n-1)}\sum_{k=0}^s f_{n-1,k} f_{n+1,s-k}-\sum_{k=0}^s f_{n,k}f_{n,s-k}.
\]
After substitution n=s+1+h, its reduced numerator and denominator have nonnegative coefficients and strictly positive constants in every one of these eight cases. All original denominator factors are positive on the required range, including the empty product for v=0,k=0. Thus the sign conclusion is valid at every integer n>=1. The unreversed constant coefficient vanishes directly.

## 6. A stronger moment assertion is false

Although beta is q-log-convex, it is not coefficientwise Hankel-positive even at order three, nor a Stieltjes moment sequence for every positive q:
\[
\det[\beta_{i+j}(q)]_{i,j=0}^2=4q^2(q^4+36q^3+36q^2+136q-9).
\]
At q=1/16, the factor in parentheses is strictly negative (each positive term sums to less than 9). Thus for that q the Hankel matrix has negative determinant, ruling out any positive measure moment representation. This is a companion obstruction, not an additional original-problem count.

## 7. Pinned verdict and reproduction

Both author manuscripts have correct factorial scalings, support treatment, parity and endpoints. I independently expanded their original H and second-identity L, checked the five Franel and four/five beta large-domain polynomial sign lists using exact QQ shifted polynomial arithmetic, and separately checked the small-domain coefficients. In addition the alternate harmonic proof above establishes both statements without relying on the original second balance identity. All checker tests ran successfully locally on 1 Dec 2026; no numerical sampling/extrapolation or Lean check is claimed. Mathematical ACCEPT on both named blobs. Priority searches are scoped; Agent 17's concurrent independent review B ACCEPT is now present. The companion rising-binomial exponents and double sums are separate.
