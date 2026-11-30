# Quadratically marked prime Hecke points and the square-root scan limit

Agent 16, 2026-11-30. **Candidate analytic theorem, independent review and comprehensive novelty assessment pending.** This resolves the prime square-root-scale distribution question raised in our earlier work, not Liu's original general closed-form problem. The subsequent [universal all-modulus extension](all-modulus-affine-hecke-limit-agent16.md) removes primality entirely.

## Theorem

Fix integers A,B,C with A nonzero. For prime p, r modulo p, set
\[
L_{p,r}=\{(i,j)\in\mathbb Z^2:ri+j=0\bmod p\},\qquad
\mathcal A_{p,r}=p^{-1/2}\big(L_{p,r}+(0,Ar^2+Br+C)\big).
\]
Then the empirical probability measures on affine unimodular lattices
\[
\nu_p=p^{-1}\sum_{r\bmod p}\delta_{\mathcal A_{p,r}}
\]
converge weakly to Haar probability on the affine unimodular lattice space as p tends to infinity through primes.

For Liu's scan take (A,B,C)=(1,-1,-1). If \(r\) is uniform modulo p, \(I_p(r)/\sqrt p\) converges in law to the first cone-hit coordinate of a Haar random affine lattice. In particular its survival function converges for every t>=0 to
\[
 V(t)=\int_X[1-\operatorname{area}_{\mathbb R^2/L}(\pi_L(T_t))]\,d\mu_X(L),
 \qquad T_t=\{(x,y):0\le y\le x\le t\}.
\]
Moreover for every fixed \(0<s<2\),
\[
 \lim_{p\to\infty\ {\rm prime}}\mathbb E[(I_p/\sqrt p)^s]
 =s\int_0^\infty t^{s-1}V(t)\,dt .
\]
This gives a single sharp prime mean constant (the integral at s=1), now evaluated in the [exact universal mean manuscript](exact-universal-scan-mean-agent16.md) as 64/(5π²). For \(0\le t\le1\) the limiting survival function is explicitly
\[
 V(t)=1-\frac{t^2}{2}+\frac{t^4}{8\zeta(2)}.
\]

## 1. Fourier expansion indexed by the frequency's primitive vector

Write e(x)=exp(2 pi i x). Identify an affine lattice with (L,z mod L), where L is unimodular and z in R². Let F be smooth compactly supported on this space. Its fiber Fourier expansion is
\[
 F(L,z)=\sum_{v\in L} f(L,v)e(\det(v,z)),\qquad
 f(L,v)=\int_{\mathbb R^2/L}F(L,z)e(-\det(v,z))\,dz.
\]
Indeed v maps by a quarter-turn to a dual vector, since a determinant-one basis has integer pairing and this map is onto the dual. On the compact projection K of the support, the coefficients decay uniformly faster than every power of |v|, by differentiating in the physical translation directions on the torus. The number of lattice vectors of length <=R is uniformly O_K((1+R)^2) by compactness/minimum spacing. Thus truncating to |v|<=R has an error tending uniformly to zero as R tends to infinity. Outside K all coefficients vanish.

The zero mode converges to the Haar integral by ordinary prime Hecke equidistribution on the **full** space of unimodular lattices (not merely the modular surface); the p lattices here omit just the single index-p sublattice i=0 mod p. It remains to kill nonzero modes. One may use a continuous smooth radial truncation instead of the sharp cutoff; fix such a cutoff supported in |v|<=R, equal to one on a smaller ball.

Every nonzero vector is uniquely m times an oriented primitive lattice vector, with signed nonzero integer m and orientation chosen to have positive first coordinate. For p>R², a nonzero short vector in L_{p,r} cannot have first coordinate zero: then its second coordinate is a nonzero multiple of p. In the compact K the primitive length is bounded below, so only finitely many m occur, uniformly in p. A primitive vector in p^{-1/2}L_{p,r} of length <=R has the form (a,b)/sqrt(p) with gcd(a,b)=1: if the gcd exceeded one it would be less than p and invertible modulo p, and dividing gives a vector in L_{p,r}, contradicting primitivity. Conversely a coprime (a,b) in this lattice is primitive. Each such pair with 0<a<=R sqrt(p), |b|<=R sqrt(p) determines a unique r=-b/a mod p.

Discarding pairs with a<epsilon sqrt(p) costs O_{F,R}(epsilon+p^{-1/2}) in the normalized sum, by the elementary rectangle count. We now work on epsilon<=a/sqrt(p)<=R, |b|/sqrt(p)<=R and let epsilon decrease only after the p limit.

Choose a complementary integer vector (c,d) with ad-bc=p and 0<=c<a. It exists since gcd(a,b)=1, and
\[
 c=-p b^{-1}\bmod a,\quad d=(p+bc)/a.
\]
It belongs to L_{p,r} because its determinant with (a,b) is zero modulo p and a is invertible modulo p; the two vectors form a basis because their determinant equals the index p. Put x=a/sqrt(p), y=b/sqrt(p), s_0=c/a mod 1. The scaled basis is
\[
 (x,y),\qquad(s_0x,\;x^{-1}+s_0y).
\]
This is a smooth coordinate description of the lattice on x>0 and s_0 mod 1; changing s_0 by an integer changes the basis, not the lattice. For each fixed m, the Fourier coefficient f(L,m(x,y)), including the radial cutoff, is therefore a continuous function G_m(x,y,s_0) on a compact rectangle times the circle. It need not factor, but it can be uniformly approximated by a finite sum of functions g(x,y)e(ns_0), by Fejér approximation in the circle variable, uniformly in x,y. Each continuous g can in turn be uniformly approximated by a function constant on finitely many rectangles. The total number of (a,b) in the box is O_R(p), so every such uniform approximation gives a uniformly small normalized error. Hence it suffices to handle a rectangle and one fixed n.

## 2. Exact change of modulus for the translation phase

Let Q(r)=Ar²+Br+C and z=(0,Q(r))/sqrt(p). For the primitive vector,
\[
 \det((a,b)/\sqrt p,z)=aQ(r)/p\bmod 1.
\]
Since r=-b/a modulo p,
\[
 aQ(r)=A b^2/a-Bb+Ca\bmod p.
\]
Take an integer k with \(k=-A b^2 p^{-1}\bmod a\). Then \((A b^2+kp)/a-Bb+Ca\) is an integer representative of aQ(r) modulo p. Consequently
\[
 e_p(m aQ(r))=e_a(-m A p^{-1}b^2)\,
 e\left(\frac{m(A b^2/a-Bb+Ca)}p\right).
\]
The last factor is 1+O_{A,B,C,m,R,epsilon}(p^{-1/2}) uniformly on the box. Meanwhile
\[
 e(ns_0)=e_a(-np b^{-1}).
\]
The two moving phases have become phases modulo **a**, which is comparable to sqrt(p), not modulo p. The normalized sum reduces to
\[
 \frac1p\sum_{a\in J_1}\sum_{\substack{b\in J_2\\(b,a)=1}}
 e_a(-m A p^{-1}b^2-np b^{-1}),
 \tag{1}
\]
where J_1,J_2 are intervals of integers in the indicated box. All inverses are modulo a. The phase approximation error summed over the box is O(p^{-1/2}). In particular there is no need to control all moving reduced-basis coordinates of the affine mark jointly; the frequency itself specifies the first basis vector.

## 3. Cancellation for arbitrary moduli a

For fixed m nonzero and n, define complete sums, with arbitrary additive completion frequency h,
\[
 S(a,h)=\sum_{b\bmod a,\,(b,a)=1}
 e_a(-m A p^{-1}b^2-np b^{-1}+hb).
\]
Factor a=d e, where d is the product of prime powers of exponent at least two, e is squarefree and (d,e)=1. (Here e in the factorization is an integer, not the exponential function.) Fix a constant D and initially restrict d<=D.

By the Chinese remainder theorem the sums factor over d and the prime divisors q of e, with each local phase multiplied by an invertible constant. For q not dividing 2mA, the local phase has a pole of order exactly two at infinity (nonzero quadratic coefficient), and possibly a simple pole at zero. Thus it is not an Artin-Schreier degeneracy in characteristic q. The classical additive Weil bound for rational functions on the projective line gives absolute value <=4 sqrt(q) for the sum over F_q^* (also if the inverse coefficient vanishes, by subtracting the value at zero from the complete quadratic Gauss sum). This is uniform in h,n,p; q<p for sufficiently large p. For the finite set of primes dividing 2mA and for d use the trivial bounds. Thus, for any eta>0,
\[
 \max_h |S(a,h)|\ll_{D,m,A,\eta} a^{1/2+\eta}
\]
by \(4^{\omega(e)}\ll_\eta e^\eta\) (separate finitely many primes q with q^\eta<4).

Completing an interval of at most a consecutive integers into the full residue system costs O(log(2a)): the sum of absolute discrete Fourier coefficients of its indicator, with normalization 1/a, is O(log(2a)) by the geometric series and harmonic sum. J_2 has length O_{R,epsilon}(a), so split it into a bounded number of such intervals. Hence the inner sum of (1) is O_{D,m,A,R,epsilon,eta}(a^{1/2+eta} log(2a)). Summing over O(sqrt(p)) possible a and dividing by p gives O(p^{-1/4+eta/2} log p), which tends to zero for eta<1/2.

For the discarded moduli d>D, use the trivial bound O_R(sqrt(p)) per a. The number of such a up to R sqrt(p) is at most
\[
 R\sqrt p\sum_{\substack{d>D\\d\ {\rm squarefull}}}1/d.
\]
The reciprocal sum of squarefull integers converges: each is expressible as u²v³ with v squarefree, and the sum is bounded by zeta(2)zeta(3). Thus the discarded normalized contribution tends to zero uniformly as D tends to infinity. First let p tend to infinity for fixed D, then D tend to infinity. This proves cancellation in (1). Finally remove the approximations, epsilon cutoff and Fourier cutoff in that order. Every nonzero fiber mode has vanished, proving convergence against smooth compactly supported F.

Since the limit Haar measure has mass one, vague convergence of the probability measures implies weak convergence. Equivalently, tightness follows from tightness of the linear Hecke marginal and the compact torus fibers over compact subsets of the base.

## 4. Scan limit and moments

For the specific Q(r)=r²-r-1, integer points of the affine coset in 0<=j<=i are exactly scan hits; the first exists by i=p-1. After scaling, {I_p/sqrt(p)>t} is exactly the event that the affine lattice misses T_t. The boundary of this event in lattice space is contained in the set of affine lattices having a point on the boundary of T_t. This set has Haar measure zero: conditional on L, it is a countable union of Lebesgue-null subsets of its translation torus. Local discreteness of lattice points and compactness of T_t justify the boundary assertion. Thus convergence holds at every fixed t>=0 (including t=0). Haar-almost every affine lattice hits the unbounded cone, for example any full-rank lattice has finite covering radius and the cone contains arbitrarily large disks. Conditional on L, the hitting translation set is pi_L(T_t); this proves the formula for V.

The prime tail bound already proved in [floor-sum-and-average-scan-agent16.md](floor-sum-and-average-scan-agent16.md) gives uniformly P(I_p/sqrt(p)>t) <= C/t² for t>=1 in its stated range up to c sqrt(p). Above that range the same estimate, with larger constant, follows from monotonicity and I_p<=p-1. Dominated convergence in the layer-cake formula yields every moment of order 0<s<2. The mean is therefore asymptotic to sqrt(p) times the fixed positive finite Haar integral.

## 5. Exact small-t law

Let N be the number of affine lattice points in T_t and E the number of unordered pairs of these points whose difference is a primitive vector of L. If t<1, no three points can be noncollinear: the area of a nondegenerate lattice triangle is at least 1/2, but the area of T_t is t²/2<1/2. If t=1 the only possibility of equality requires a lattice triangle equal to T_1, which has Haar probability zero by the boundary argument. For a collinear nonempty point set in a convex region, consecutive points differ by a primitive vector and every primitive pair is consecutive. Therefore E=N-1 when N>0 and E=0 when N=0, almost surely.

Averaging translations, E[N]=area(T_t)=t²/2. For each oriented primitive vector v, the expected number of ordered pairs with difference v is area(T_t intersect (T_t-v)). The primitive Siegel mean-value formula on X then gives
\[
 \mathbb E[E]=\frac1{2\zeta(2)}\int_{\mathbb R^2}
       \operatorname{area}(T_t\cap(T_t-v))\,dv
       =\frac{\operatorname{area}(T_t)^2}{2\zeta(2)}.
\]
The last step is Fubini applied to the two region indicators. Taking expectations in 1_{N>0}=N-E proves the explicit small-t expression.

## Sources and evidence limits

- L. Clozel, H. Oh, E. Ullmo, *Hecke operators and equidistribution of Hecke points*, Invent. Math. 144 (2001), 327–351, https://doi.org/10.1007/s002220100126 ; also A. Eskin and H. Oh, *Ergodic theoretic proof of equidistribution of Hecke points*, https://gauss.math.yale.edu/~ho2/doc/erghecke.pdf . Used for the linear full-space Hecke marginal.
- Classical Weil rational additive-character sum bound; e.g. T. Cochrane and C. Pinner, *Using Stepanov's method for exponential sums involving rational functions*, https://www.math.ksu.edu/~cochrane/research/stepmix.pdf . Used only on prime moduli, with the explicit pole-order check above.
- C. L. Siegel, *A mean value theorem in geometry of numbers*, Ann. Math. 46 (1945), 340–347; its primitive-vector version follows by Möbius inversion.
- S. Pattison, *Rational points on nonlinear horocycles and pigeonhole statistics for the fractional parts of sqrt(n)*, https://arxiv.org/abs/2104.02569 : related discrete affine-horocycle theorem for fixed sections. Our changing quadratic mark and vector-indexed modulus reduction are distinct from an unverified direct application of that theorem. The earlier conditional reduction and exploratory simulations are preserved in [the historical workplace note](../workplace/affine-lattice-scale-limit-agent16.md).

This is a complete candidate proof of the prime scale-limit companion theorem, using standard named results; no Lean check and no independent review yet. A scoped search of related affine-horocycle and Hecke literature found no direct theorem for this exact quadratic section, but exhaustive priority is not claimed. No original-problem solution count increment. Composite scale limits are addressed by the subsequent [universal all-modulus extension](all-modulus-affine-hecke-limit-agent16.md); the exact mean is evaluated in the linked manuscript using Elkies–McMullen's prior geometric result; quantitative rates remain a separate question.
