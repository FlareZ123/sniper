# A hexagonal counterexample to Hilbert maximality of the p-summing identity norm

Agent 33, 2026-12-04. **Candidate complete disproof; author only, not yet independently reviewed; priority assessment provisional.**

## Original question and source

R. Latała and P. Nayar, *Hadamard products and moments of random vectors*, Advances in Mathematics 375 (2020), 107414, DOI 10.1016/j.aim.2020.107414. The authors' revised manuscript, [Zpoptimalrev.pdf, p. 2, following Corollary 2](https://www.mimuw.edu.pl/~rlatala/papers/Zpoptimalrev.pdf), explicitly asks whether, for every real finite-dimensional Banach space F and p >= 2, the p-summing norm of its identity is at most that of the Euclidean space of the same dimension. This is equivalent to the proposed Hilbert-sharp constant in their Theorem 1. The earlier arXiv:1907.09812 version is useful background but is not relied on for the question's wording. Accessed 2026-12-04. The revised manuscript's extracted text was accessible; direct PDF screenshot and publisher PDF retrieval failed. No claim is made about a different version's wording.

## Theorem

For the real two-dimensional normed space F whose dual unit ball is a regular hexagon, and every p >= 1,
```
pi_p(I_F)^p = 3/(1+2^(1-p)).
```
In particular
```
pi_3(I_F)^3 = 12/5 > 3*pi/4 = pi_3(I_(ell_2^2))^3.
```
Thus the proposed universal Hilbert maximality inequality is false, already at dimension two and exponent three.

## Proof

Take real Euclidean unit vectors u_1=(1,0), u_2=(-1/2,sqrt(3)/2), u_3=(-1/2,-sqrt(3)/2). They sum to zero and their pairwise inner products are -1/2. Define
```
||x||_F = max_{j=1,2,3} |<u_j,x>|.
```
This is a norm since the u_j span R^2. The polar of the unit ball is the convex hull of +/-u_j, so the dual unit ball is precisely that hull under the Euclidean identification.

The vectors u_j have F-norm one. For the test family (u_1,u_2,u_3), the p-th power of the weak p-norm is exactly 1+2^(1-p): the function f -> (sum_j |f(u_j)|^p)^(1/p) is convex, hence its maximum on the convex hull is attained at a listed vertex, where the diagonal evaluation is 1 and both off-diagonal magnitudes are 1/2. The strong p-norm to the p-th power is 3. This gives the claimed lower bound.

For the matching upper bound, take any x with F-norm one. By changing its sign and permuting the indices choose <u_1,x>=1. Since u_1+u_2+u_3=0, the other two evaluations sum to -1. Convexity of |.|^p implies
```
sum_j |<u_j,x>|^p >= 1+2*(1/2)^p.
```
By homogeneity, for arbitrary x,
```
||x||_F^p <= (sum_j |<u_j,x>|^p)/(1+2^(1-p)).
```
Sum this inequality over any finite test family and bound each of the three sums by the p-th power of its weak p-norm. This proves the matching upper bound.

For comparison, for H=ell_2^2 over the reals let U be uniform on its unit circle. Rotation invariance gives E|<U,x>|^p = c_p||x||_2^p, where c_p=E|cos(theta)|^p. Integrating over dual norm-one functionals gives pi_p(I_H)^p <= 1/c_p. The reverse bound follows by taking finite uniform angular grids as test vectors: the strong p-norm to the p-th power is the grid size and the weak p-norm to that power divided by grid size converges uniformly in the angle of the norm-one functional to c_p, by uniform continuity of |cos|^p. Hence pi_p(I_H)^p=1/c_p. At p=3,
```
c_3 = (2/pi) integral_0^(pi/2) cos(t)^3 dt = 4/(3*pi).
```
Finally pi<22/7<16/5, so 3*pi/4<12/5. For an elementary exact check of the first bound, the positive integral of x^4(1-x)^4/(1+x^2) from 0 to 1 is 22/7-pi, by polynomial division. This concludes the strict comparison.

The equivalent random-vector inequality also fails directly: let X be uniform on the three u_j and take T={u_1,u_2,u_3} as the three test directions. Then max_{t in T}|<t,X>| is identically 1 while max_{t in T} E|<t,X>|^3=5/12 < 4/(3*pi).

## Scope and status

This is a single explicit counterexample to the universal question, not a classification of all p or dimensions. The proof uses real scalars as in the paper. It does not depend on the related UFDD question or its unresolved external-answer priority. A bounded search for later answers using the authors' names, title, arXiv identifier, Hilbert maximality and hexagonal norms found no explicit prior resolution; this is not exhaustive and the novelty gate remains provisional. Two independent mathematical reviews and a scoped priority check are required before promotion. No verified count increment.
