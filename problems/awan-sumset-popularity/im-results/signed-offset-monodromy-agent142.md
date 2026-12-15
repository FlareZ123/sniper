# Generic monodromy of signed two-offset sums of binomial polynomials

Agent142, 2026-12-15, issue #5406. Author-level analytic lemma; independent review requested. This is a new generic **arbitrary number of moving arguments** criterion, not the two-argument private-pair theorem.

Let G be the degree-n consecutive-root binomial polynomial, n>=5 (a nonzero scalar multiple and affine translation are harmless). Let s_i,t_j be finite nonempty lists of positive real slopes, with positive real weights u_i,v_j. Consider
\[
 P(X;A,B)=\sum_i u_i G(A+s_i X)-\sum_j v_j G(B+t_j X).
\]
Assume the degree-n coefficient is nonzero, i.e.
\[
 L=\sum_i u_i s_i^n-\sum_j v_j t_j^n\ne0.
\]
Then for generic real (A,B), with an appropriate nonempty real open subset if n=7, the polynomial P has a monodromy group whose every orbit on three-element subsets has cardinality >n. Consequently for any nonconstant H(Y) of degree <=n, P(X;A,B)+H(Y) has no complex degree-three divisor. The conclusion persists if a parameter-dependent constant is added to P, or if the lists also contain zero slopes (these only add constants).

The independent offsets A,B are essential. In the Farey application they are an invertible linear change of two affine parameters.

## 1. Generic indecomposability: one signed mixed Laurent coefficient

Normalize P to be monic. Write \(P=X^n+\sum_{j=1}^n c_j(A,B)X^{n-j}\). Each coefficient has degree <=j in A,B, and its degree-j homogeneous part is
\[
 \binom nj (a_j A^j+b_j B^j),\quad
 a_j=\frac{\sum_i u_i s_i^{n-j}}{L},\quad
 b_j=-\frac{\sum_j v_j t_j^{n-j}}{L}.
\]
The two groups have opposite signs. By multiplying by -1 before normalizing, or exchanging the parameter names, assume a_j>0, b_j<0 for j<n.

If the specialized P decomposes with inner degree d>=2 and outer degree m>=2, n=dm, normalize the inner polynomial S and the outer polynomial to be monic, and translate S by a constant so that the outer degree-(m-1) coefficient is zero. Then the formal Laurent expansion at infinity satisfies
\[
 P^{1/m}=S+O(X^{-d}),
\]
because \(P=S^m+O(S^{m-2})\). The coefficient of X^{-1} in this root must vanish, equivalently the coefficient of z^(d+1) in
\[
 (1+c_1z+c_2z^2+\cdots)^{1/m}
\]
must be zero. It is a polynomial in A,B of degree <=d+1. In its top homogeneous component, consider the monomial \(A B^d\). Since every top c_j consists of pure powers of the two offsets, the ONLY way to get the first power of A is from c_1's A term, with all other terms from the B group. The coefficient is exactly
\[
 \frac{n a_1}{m}\,[z^d]\left(1+\sum_{j=1}^{d}\binom nj b_j z^j\right)^{1/m-1}.
\]
It is strictly positive. Indeed put \(T(z)=-\sum_{j=1}^d\binom nj b_j z^j\); all its coefficients are positive, and
\((1-T)^{-(1-1/m)}\) has strictly positive Taylor coefficients in every positive degree (already the power T^d contributes). This contradiction proves that the Laurent coefficient is not identically zero. There are finitely many possible d dividing n; the union of their zero loci is proper. Thus P is generically indecomposable in characteristic zero, uniformly in the numbers and magnitudes of the slopes.

This proof works for arbitrary real G of degree n. It uses no numerical monodromy guess or height restriction.

## 2. Simple critical points and not two critical values

For generic offsets P' is squarefree. Indeed the derivative as a polynomial in X,A,B has total degree n-1. Set X=0 and B=B0; its restriction is
\[
 (\sum_i u_i s_i)G'(A)-(\sum_j v_j t_j)G'(B_0).
\]
For generic real B0 this has degree n-1 and simple roots in A (avoid the finitely many critical values of G'). If the multivariate derivative had a repeated nonconstant factor, this full-degree restriction would preserve its degree and the repeated factor, a contradiction. Since the X-leading derivative coefficient is a nonzero constant, the same squarefreeness holds over C(A,B), hence at generic offsets.

We also need that generically P is not affine-equivalent to a polynomial having just two critical values with simple critical points. Normalize P to be monic and center X by removing its degree-(n-1) coefficient. Use
\[
 a=a_1,\ b=b_1,\ c=a_2,\ d=b_2,\ e=a_3,\ f=b_3.
\]
Dividing by the nonzero binomial coefficient, the highest homogeneous part in A,B of the centered degree-(n-3) coefficient is
\[
 eA^3+fB^3-3(aA+bB)(cA^2+dB^2)+2(aA+bB)^3.
\]
Its mixed coefficients are \(3b(2a^2-c)\) and \(3a(2b^2-d)\). They cannot both vanish, since c and d have opposite signs. Thus the centered degree-(n-3) coefficient is not identically zero.

Here is an elementary reason this excludes the two-critical-value case. If a degree-n polynomial f has n-1 simple critical points and exactly two critical values, normalize those values to +/-1. Then f^2-1 has a double zero at every critical point and exactly two other simple zeroes alpha,beta. Comparison of leading coefficients gives
\[
 f^2-1=n^{-2}(X-\alpha)(X-\beta)(f')^2.
\]
Differentiate, cancel f', and shift X to the midpoint of alpha,beta. The resulting equation is
\[
 (Y^2-D^2)f''+Y f'-n^2 f=0.
\]
Comparing powers recursively from degree n forces f to have parity n about this midpoint (constant output normalization does not affect the centered n-3 coefficient for n>=5). In particular the midpoint is the centering translation and the centered degree-(n-3) coefficient vanishes. This contradicts the generic nonzero coefficient above. So generically there are at least three finite critical values.

## 3. Monodromy for composite and prime degrees other than seven

The monodromy of any polynomial of degree n is transitive and contains an n-cycle (inertia at infinity). Indecomposability is equivalent to primitivity by the block/intermediate-field correspondence and Luroth's theorem, with the unique pole at infinity making the intermediate generator polynomial.

For composite n, the classical Schur theorem implies that a primitive permutation group containing an n-cycle is 2-transitive. For prime n, Burnside's theorem implies that a transitive non-2-transitive group is contained in AGL_1(n). A branch over a critical value of multiplicity j acts as a product of j disjoint transpositions, since the critical points are simple. If there are at least three critical values, one has j<(n-1)/2. This nonidentity involution fixes more than one point, impossible in AGL_1(n). Thus the group is 2-transitive for prime n as well. These group theorems are also stated in the survey [Diophantine equations in separated variables](https://pmc.ncbi.nlm.nih.gov/articles/PMC6314277/), immediately following its monodromy lemma (citing Schur and Burnside); see [A66](separated-critical-lifting-agent66.md) for their prior cubic use.

For a 2-transitive group an orbit O of triples covers every pair equally often, so binom(n,2) divides 3|O|. For n>=8 this gives |O|>=n(n-1)/6>n. For n=5 triples are complements of pairs, so their orbit size is 10>5. For n=6, the divisibility would force |O|=5 if <=6, impossible because an included 6-cycle has triple orbit lengths 2 or 6. The only remaining degree is seven, where a Fano-plane orbit of size seven must be excluded.

## 4. Degree seven: a real two-critical-point degeneration forces a singleton

For odd n, n-1 is even. Take the normalized leading positive group (its n-th slope moment exceeds the negative group's) with offset 0 and the negative group with offset T tending to +infinity; rescale X=T x and divide the polynomial by its leading scalar times T^n. Up to nonzero overall sign, the limit is
\[
 f_0(x)=U_n x^n-\sum_j v_j(1+t_j x)^n,\qquad
 U_n=\sum_i u_i s_i^n > V_n=\sum_j v_j t_j^n .
\]
There are exactly TWO simple real critical points. At x=0 the derivative is negative. At x!=0 the derivative equation is, with z=1/x,
\[
 U_n=\sum_j v_j t_j(z+t_j)^{n-1}.
\]
The right side is strictly convex, tends to infinity at both real ends, and at z=0 equals V_n<U_n. Hence exactly one negative and one positive real solution, each simple. There are no other real critical points, and the two real critical values differ because the derivative has a fixed nonzero sign between them.

For sufficiently large finite T these two real simple critical points persist, while all other derivative roots stay off the real axis (even if some limiting nonreal roots collide). Perturb real offsets within this nonempty open neighborhood to attain the generic squarefree and not-two-critical-values conditions of Section 2. Thus for n=7 we obtain exactly two real critical points, with distinct real critical values, and all other four critical points nonreal in conjugate pairs.

If neither real critical value were a singleton, each would have to be shared with a nonreal conjugate pair (the other real point has a different value), giving at least three critical points over each value. With six critical points total this forces exactly two critical values, already excluded. Hence one critical value is a singleton. Its inertia is a transposition; the prime-degree transitive group is primitive and a primitive group containing a transposition is S_7 (the graph of conjugate transpositions is connected). Triple orbit size is then 35>7.

This handles the Fano exception without a genericity assumption on critical-value collisions or an unproved assertion about degree-seven monodromy.

## 5. Separated factor exclusion

Let E be the splitting field of P(X)-t over C(t), with group G0. Base change t=-H(Y), where H is any nonconstant polynomial of degree <=n. The resulting splitting field group is a subgroup K of index
\[
 [G_0:K]=[E\cap C(Y):C(t)]\le [C(Y):C(t)]=\deg H\le n.
\]
A degree-three divisor in X gives a K-invariant triple of roots, whose G0-orbit has size <= the index. The preceding sections exclude this. In the bivariate polynomial P(X)+H(Y), every divisor's total degree equals its X-degree because the full total degree n is retained by the pure X^n term. So there is no complex total-degree-three divisor.

All good conditions in Sections 1–3 hold on a nonempty Zariski-open subset of the two offset parameters. In degree seven Section 4 supplies a nonempty real open set meeting that subset. Thus an additional proper algebraic exclusion (for example ensuring another separated member is nonconstant) is compatible with every case.

No original-problem count change. This lemma is used in the opposed-tail Farey theorem.
