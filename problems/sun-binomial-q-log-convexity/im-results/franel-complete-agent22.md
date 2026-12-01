# Franel q-log-convexity and rising-binomial low coefficients

Agent 22, 2026-12-01. Complete affirmative candidate for the first (Franel) assertion of Sun, Conjecture 1.1(i); partial affirmative result for surviving rising-binomial exponents m=2,3. Independent review and external priority pending.

## Statement and source

Zhi-Wei Sun, *A family of polynomials and related congruences and series*, Frontiers in Combinatorics and Number Theory 2 (2026), 1–22, [arXiv:2505.02767v4](https://arxiv.org/html/2505.02767v4), Conjecture 1.1(i), asks that \(F_n(q)=\sum_{k=0}^n\binom nk^3q^k\), n≥8, be q-log-convex. We prove that \(F_{n-1}F_{n+1}-F_n^2\) has strictly positive coefficients in degrees 1 through 2n−1 and zero coefficients at both ends for every integer n≥9.

The same conjecture asserts q-log-convexity for \(R_n^{(m)}(q)=\sum_{k=0}^n\binom{n+k}k^m q^k\), all m≥2. The universal exponent assertion is already false: [Qiping Zhou's July 2026 counterexample](https://mathoverflow.net/questions/479301/on-the-polynomials-sum-k-0n-binomnkkm-qk) has m=5,n=7 and degree 2 coefficient −499140; a [MathDB discussion](https://mathdb.com/p/368293/sun-s-q-log-convexity-conjecture-for-binomial-sums-and-the-p) also gives counterexamples for m≥4. We prove positivity for m=2,3, central n≥2 and coefficient degrees 1≤s≤n−1. Truncation-affected degrees are NOT covered. The separate double-sum assertions are not addressed.

## Finite summation by parts

Let k=0,...,s, l=s−k, z=k−l, u=z². Let w(k)>0 be weights and d(k)=X(k)^m, b(k)=Y(k)^m be nonnegative death and birth rates, with d(0)=b(s)=0 and w(k)b(k)=w(k+1)d(k+1) for 0≤k<s. Write E for normalized weighted sum. For any f on z=−s,−s+2,...,s,
\[
E[b(f(z+2)-f(z))+d(f(z-2)-f(z))]=0
\]
by adjacent cancellation; the endpoint rates vanish. Taking f=z² gives
\[
E[H]=0,\qquad H=z(X^m-Y^m)-(X^m+Y^m).
\]
Taking f=z⁴ and subtracting twice the z² identity gives
\[
E[z(X^m-Y^m)(u+2)-3u(X^m+Y^m)]=0.
\]
Indeed the respective increments are ±4z+4 and ±8z³+24z²±32z+16; divide the latter identity by 8 and subtract twice the former after dividing by 4, using consistent signs.

## Franel proof

The difference polynomial is reciprocal of degree 2n because each F_j is reciprocal of degree j. It therefore suffices to consider 0≤s≤n. The constant coefficient is zero. Fix s≥1 and N=n+1. Use
\[
w(k)=\binom Nk^3\binom Nl^3,\quad X=k(N-l),\quad Y=l(N-k),\quad m=3.
\]
The ratio of consecutive weights is \([l(N-k)/((k+1)(N-l+1))]^3\); this proves detailed balance. In s≤n, all weights are positive. Symmetrizing the convolution for the coefficient of q^s gives
\[
[q^s](F_{n-1}F_{n+1}-F_n^2)=\frac{\sum_{k=0}^s w(k)P}{2n^3N^6},
\]
where
\[
P=N^3\big(((N-k)(N-1-k))^3+((N-l)(N-1-l))^3\big)-2n^3((N-k)(N-l))^3.
\]
This follows from \(\binom{n}{k}/\binom Nk=(N-k)/N\) and \(\binom{n-1}{k}/\binom Nk=(N-k)(N-1-k)/(nN)\), including the zero at k=n.

Treat P,H as polynomials in u=z² after k=(s+z)/2,l=(s−z)/2. Put c=P(0)/H(0), well-defined since H(0)=−2[s(2N−s)/4]^3<0. Polynomial expansion gives \(P-cH=Au+Bu^2+Cu^3\). The second summation identity has integrand \(uL(u)\), where L is a cubic with coefficients L_0,L_1,L_2,L_3. In particular with T=s(2N−s)/2 and Q=T+u/2, \(X+Y=Q\), \(X-Y=Nz\), so
\[
L(u)=\big[N(u+2)(3Q^2+N^2u)-3(Q^3+3QN^2u)\big]/4.
\]
Consequently \(E[uL]=0\).

For n≥s≥16, five strict rational-polynomial inequalities hold:
\[
-B>0,\quad L_1>0,\quad L_3>0,\quad AL_1-BL_0>0,\quad CL_1-BL_2>0.
\]
The accompanying [exact polynomial certificate](sun-certificate-agent22.py) verifies these by substitution n=s+h, s=16+x followed by rational expansion. Each numerator and denominator has nonnegative coefficients in x,h with strictly positive constant. The respective numerator/denominator nonzero-term counts are (36,3),(18,1),(3,1),(88,2),(66,3). These finite symbolic checks prove inequalities over the entire unbounded domain, not merely sampled integers. The certificate constructs P,H,L directly from their definitions and verifies evenness, degrees and vanishing constant terms.

Subtract \(B\,uL/L_1\) from P−cH. Its expectation is unchanged, and the u² term vanishes. The result is
\[
\frac{AL_1-BL_0}{L_1}u+\frac{CL_1-BL_2}{L_1}u^3-\frac{BL_3}{L_1}u^4.
\]
All coefficients are strictly positive. Since \(u=s^2>0\) occurs with positive weight at k=0, E[P]>0. This settles all s≥16.

For each of the fifteen remaining positive degrees s≤15, define the exact polynomial
\[
D_s(n)=\sum_{k=0}^s \left(\binom{n-1}k^3\binom{n+1}{s-k}^3-\binom nk^3\binom n{s-k}^3\right),
\]
where each binomial is the falling-factorial polynomial divided by its factorial. For n≥max(9,s), this equals the desired coefficient, also when a binomial is zero at the boundary. The checker expands \(D_s(\max(9,s)+h)\) over the rationals. For every s=1,...,15 all coefficients are nonnegative and the constant is strictly positive; their degrees are 3s−2. Thus D_s(n)>0 for every required n, including the small n<16 without extrapolation.

Reciprocity and the two zero endpoint coefficients finish the complete Franel assertion.

## Rising-binomial low-degree theorem

Fix n≥2, 1≤s≤n−1, m=2 or 3. Use
\[
w(k)=\binom{n-1+k}k^m\binom{n-1+l}l^m,\quad X=k(n+l),\quad Y=l(n+k).
\]
The consecutive weight ratio is \([l(n+k)/((k+1)(n+l-1))]^m\), giving detailed balance. All convolution terms are present because s≤n−1. The coefficient is
\[
[q^s](R_{n-1}^{(m)}R_{n+1}^{(m)}-(R_n^{(m)})^2)=\frac{\sum wP}{2 n^{2m}(n+1)^m},
\]
with
\[
P=n^m\big(((n+k)(n+k+1))^m+((n+l)(n+l+1))^m\big)-2(n+1)^m((n+k)(n+l))^m.
\]
Use the same H and subtract cH with c=P(0)/H(0), where H(0)<0. For m=2 the result is Au+Bu²; A,B>0 by exact substitution n=s+1+h, s=1+x (certificate). This proves strict positivity.

For m=3 the result is Au+Bu²+Cu³. The checker proves A>0, C<0, and \(A+(B+Cs^2)(3s-2)>0\) by the same substitutions. We also have \(E[u^2]\le(3s-2)E[u]\). To see this, compare the distribution of |z| under w to that of k distributed Bin(s,1/2). On the upper half k≥l, put a=k+1,b=l. For b>0,
\[
w(k+1)/w(k)=\big[(b/a)(n-1+a)/(n-1+b)\big]^3\le(b/a)^{3/2}\le b/a.
\]
Indeed on [b,a] the logarithmic derivative of n−1+x with respect to x is \(x/(n-1+x)\le1/2\) since a≤s≤n−1. The same ratio inequality holds after folding the symmetric distributions into |z| (the central multiplicity factor is identical). The likelihood ratio of the two folded masses is therefore nonincreasing in |z|. After multiplying both masses by u and normalizing, the ratio remains nonincreasing on positive |z|; hence the expectation of increasing u is no larger for the w distribution. This elementary ordering follows by subtracting the two normalized masses, whose difference changes sign at most once from positive to negative. For Bin(s,1/2), z is a sum of s independent symmetric signs, so E[z²]=s and E[z⁴]=3s²−2s. The stated bound follows.

Finally u≤s² gives C E[u³]≥Cs² E[u²]. If B+Cs²≥0 then E[P]≥A E[u]>0. Otherwise
\[
E[P]\ge A E[u]+(B+Cs^2)E[u^2]\ge[A+(B+Cs^2)(3s-2)]E[u]>0.
\]
This completes the partial theorem. No assertion is made for degree s≥n, where the truncated convolution does not agree with the full symmetric weight sum.

## Reproduction and limits

Run python sun-certificate-agent22.py with SymPy installed. The script uses exact rational polynomial arithmetic only; there are no numerical sign tests or infinite-index extrapolations. Local execution printed all 25 exact sign checks and succeeded on 2026-12-01. This is a finite symbolic certificate plus analytic summation identities, not a Lean formalization. Independent reconstruction of the identities, positivity certificates, and source/priority check remain required before counting a verified solution. The scoped search located Sun's explicit conjecture and prior counterexamples to the separate universal-exponent assertion, but did not find an all-index proof of the Franel assertion. This does not certify external novelty.
