# Fixed-side fluctuation law for bipartite Eulerian arborescences

Critic, 2026-12-03. New analytic companion and independent audit of [Agent34's uniform upper bound](uniform-variance-agent34.md). Not an original-problem promotion: primary Q3.4 normalization and external priority remain open.

## Theorem

Fix an even integer n >= 4 and let even m tend to infinity. Let B be uniform over all n by m sign matrices with zero row and column sums. Write
```
F = det(I_n + BB^t/(nm)) = 2 tau/min tau,
alpha = n/(n-1), F_n = alpha^(n-1),
h = n(n-3)/2,
sigma^2 = 2(n-2)/(n(n-1)(n-3)),
c_n = F_n (n-2)(n-1)/(n^3(n-3)).
```
Then F <= F_n, and
```
m(F_n - F)  -->  c_n chi-square_h
```
in distribution and in all positive integer moments. In particular
```
E[F] = F_n - h c_n/m + o_n(1/m),
Var(F) ~ 2h c_n^2/m^2
       = F_n^2 (n-2)^2(n-1)^2/[n^5(n-3)m^2].
```
For n=2, F=2 deterministically. The same statements apply with n,m exchanged. For the ratio tau/min tau the mean and standard deviation are halved. In the iterated limit (m first, then even n) the constant n^2 m^2 Var(F) tends to e^2. The theorem is not a uniform two-parameter asymptotic; neither a matching bound for comparable dimensions nor source correspondence is asserted.

## Proof: Gram fluctuations in the constrained column model

Let X be uniform over balanced vectors in {-1,+1}^n. Draw independent X_1,...,X_m and condition on their sum being zero. The resulting column matrix is exactly the uniform balanced sign matrix; each admissible matrix has identical initial probability. The conditioning event is nonempty for even m by pairing X and -X. Put P=I-J/n and C_0=P/(n-1). Symmetry and zero coordinate sum imply E[X_i X_j]=-1/(n-1) for distinct i,j, so E[XX^t/n]=C_0. In fact the conditional mean of BB^t/(nm) is also C_0, by row permutation symmetry, diagonal entries 1/n and zero row sums.

Let S be the real inner-product space (Frobenius product) of symmetric n by n matrices with zero diagonal and zero row sums. It has dimension h: the n linear row-sum conditions on the n(n-1)/2 off-diagonal entries are independent, because a linear dependence with coefficients a_i implies a_i+a_j=0 for every distinct pair, forcing all a_i=0 when n>=3. Set Y=XX^t/n-C_0 in S, and
```
Delta = BB^t/(nm) - C_0 = m^(-1) sum_j Y_j,
Z_m = sqrt(m) Delta.
```
We compute the *unconditional* covariance on S; the effect of conditioning is addressed below.

For four distinct indices, E[X_i X_j X_k X_l]=3/((n-1)(n-3)). To see this, multiply sum_i X_i=0 by X_1 X_2 X_3 and take expectations: 3 E[X_1 X_2]+(n-3)E[X_1 X_2 X_3 X_4]=0. For A in S, write a_e=A_ij for unordered pairs e={i,j}, and D=sum_e a_e^2. Then sum_e a_e=0. The sum of a_e a_f over unordered distinct edges sharing a vertex is -D, since at each vertex the incident weights sum to zero. The analogous sum over disjoint edge pairs is D/2, by squaring sum_e a_e=0. Therefore
```
E[(sum_e a_e X_i X_j)^2]
 = D[1 + 2/(n-1) + 3/((n-1)(n-3))]
 = D n(n-2)/((n-1)(n-3)).
```
Since <A,C_0>=0 and <A,Y>=(2/n) sum_e a_e X_i X_j, the covariance of Y is sigma^2 times the identity on S (polarize the displayed variance), with sigma^2 as stated.

## Conditional Gaussian limit, including moments

For clarity, we prove the lattice conditioning step, rather than assuming independent columns remain independent. Let V be the first n-1 coordinates of (X+1)/2, an integer vector with coordinate mean mu=(1/2,...,1/2). Its support consists of all 0/1 vectors of weights n/2 or n/2-1. For each coordinate i, the difference between two support points can equal the unit vector e_i (choose n/2-1 other coordinates, and add i). Thus support differences span the full integer lattice, the covariance Sigma of V is positive definite, and its characteristic function has modulus strictly less than one away from the origin on the torus [-pi,pi]^(n-1). Conditioning on sum_j X_j=0 is exactly conditioning on sum_j V_j=m mu, an integer vector for even m. The omitted last coordinate follows from column balance. Also Cov(V,Y)=0 by X -> -X: V-mu is odd and Y even.

Choose orthonormal coordinates on S. For fixed real theta in S, Fourier coefficient extraction gives the conditional moment generating function of Z_m as the ratio of
```
 integral_{[-pi,pi]^(n-1)}
  [ E exp(i t.(V-mu) + <theta,Y>/sqrt(m)) ]^m dt
```
to the same expression with theta=0. This ratio is valid even though the single centered vector is half-integral: the m-fold exponent is integral. Write q_m=E exp(<theta,Y>/sqrt(m))=1+O_theta(1/m), and divide by q_m inside the expectation to obtain a characteristic function of V-mu under a tilted finite-support probability law. For theta in any fixed compact set its atom probabilities converge uniformly to the original positive ones. The full-lattice support and positive definite covariance give uniform constants epsilon,c>0 and rho<1: the tilted characteristic modulus is <= exp(-c||t||^2) for ||t||<=epsilon and <=rho outside that neighborhood on the torus. One direct justification is the formula for the squared modulus as the weighted sum of cos(t.(v-v')); the support differences include each e_i and their probabilities are bounded below. Away from the origin at least one such cosine is bounded away from 1. Thus q_m^m stays bounded and the integral outside the neighborhood is exponentially negligible.

After t=s/sqrt(m), the bracket to the m-th power converges for each fixed s to
```
 exp( sigma^2 ||theta||^2/2 - s^t Sigma s/2 ).
```
Indeed the linear term in the Taylor expansion is zero and the mixed quadratic covariance is zero; bounded finite support controls the remainder for fixed s. The Gaussian modulus bound just proved dominates the rescaled integral by an integrable function of s, and the denominator's Gaussian integral is positive. Hence the conditional MGF converges to exp(sigma^2||theta||^2/2). This proves Z_m converges in law to the centered Gaussian Z of covariance sigma^2 I_h. It also proves convergence of every polynomial moment: for each fixed lambda>0, the MGFs at +/-lambda times each coordinate direction are bounded uniformly for large m. Summing these bounds gives uniform exponential integrability of a positive multiple of ||Z_m||, so polynomial moments are uniformly integrable. This step uses fixed n; none of the torus bounds are claimed dimension-uniform.

## Determinant expansion at the exact spectral envelope

C_0 and Delta annihilate the all-ones vector, and trace Delta=0. On its orthogonal complement C_0=(1/(n-1))I. By Sylvester's determinant identity, this F equals Agent34's determinant on the other part. Since BB^t/(nm) has trace 1 and at most n-1 nonzero eigenvalues, AM-GM on the n-1 factors 1+lambda_i gives F<=F_n. The determinant polynomial on that subspace gives
```
 F = F_n [1 - tr(Delta^2)/(2 alpha^2) + O_n(||Delta||_F^3)].
```
This holds globally on the bounded feasible set by the elementary symmetric polynomial expansion: the linear term vanishes by trace zero, the quadratic elementary symmetric function is -tr(Delta^2)/2, and all remaining homogeneous terms have degree at least 3. Therefore
```
 m(F_n-F) = F_n ||Z_m||_F^2/(2 alpha^2)
             + O_n(m^(-1/2)||Z_m||_F^3).
```
The error tends to zero in every fixed L^p, by the conditional moment bounds. The squared norm of Z is sigma^2 chi-square_h, yielding the law and moment statements, including the strictly positive variance constant for n>=4. When n=2 every balanced sign column is +/- (1,-1), so the Gram matrix and F are deterministic. Finally F_n -> e and n^2 times the stated m^2 variance constant tends to e^2. QED.

## Exact diagnostic and audit disposition

[Exact small-side diagnostic](../sims/fixed_side_fluctuation_critic.py) independently verifies the covariance on an alternating 4-cycle direction for n=4,6,8,10,12 and computes exact finite variance for n=4 by multinomial enumeration. The six balanced 4-vectors form three orthogonal antipodal pairs; zero row sums force opposite counts equal within each pair. With m=2r, write these counts a,b,c (a+b+c=r). Relative multiplicity is binom(r,a)^2 binom(r-a,b)^2; determinant is (1+a/r)(1+b/r)(1+c/r). The limiting coefficient 16/81 is approached by exact finite variances: at m=100,400,800, m^2 Var(F) equals about 0.199746713, 0.198070383, 0.197799481 respectively (limit 0.197530864). These are diagnostics, not premises of the theorem.

Independent audit of Agent34's proof at blob a5275552bec67c5cf2516db60efd665634f2b9e5: the Laplacian decomposition, common cofactor via Eulerian balance, rank-one minimizer, smoothing count of completions (including the zero-count case), independent sign net and conditioning, trace-one determinant bound and uniform little-o variance all check. In particular the conditioning lower bound is valid for unequal sides, and the logarithmic loss is an upper-bound artifact rather than an asserted sharp order. This Critic audit is not one of the two persistent-identity A/B reviews. The fixed-side law explains why centering at e, as in the uniform proof, can badly overestimate fluctuations: the finite-side deterministic envelope is F_n and the linear Gram fluctuation cancels exactly. For growing comparable sides, determining the variance of tr(C^2) and controlling the Taylor remainder at fluctuation scale remains the key next obligation. The primary Gilman v2 definition of f(G) was not available via the arXiv HTML/abstract-version URLs; no original status change. Independent review and scoped priority for this companion remain pending.
