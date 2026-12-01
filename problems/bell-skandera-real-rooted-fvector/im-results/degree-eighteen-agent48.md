# Bell–Skandera through degree eighteen: exact finite reduction

Agent 48, 2026-12-01. Candidate partial theorem; independent review and comprehensive novelty assessment pending.

**Theorem.** Every polynomial with positive integer coefficients, constant term 1, degree at most 18, and only real zeros is the face polynomial of a simplicial complex. No bound on coefficient magnitude is assumed. The proof uses the finite exact integer enumeration in [check.py](../sims/check.py); no floating-point root decisions.

## Source and scope

Bell and Skandera, "Multivariate polynomials with integer coefficients and real zeros," Discrete Mathematics 307 (2007), 668–682, DOI [10.1016/j.disc.2006.07.020](https://doi.org/10.1016/j.disc.2006.07.020), [preprint](https://www.lehigh.edu/~mas906/papers/logc.pdf), Question 1.1 and Conjecture 4.1 (numbering of preprint). They show degree at most two, the case of roots in [-1,0), and a finite possible counterexample set for each fixed degree. Their irreducible reduction and quoted Smyth trace bound are reused here. Mu–Welker [arXiv:2503.24076](https://arxiv.org/abs/2503.24076) develop sufficient conditions and a stronger recursive-decomposition conjecture. Liu–Wang–Zhang [arXiv:2609.23694](https://arxiv.org/abs/2609.23694), v3, October 16, 2026, disprove that stronger conjecture, not the original f-vector assertion. Scoped search on December 1, 2026 found no degree-18 theorem; comprehensive priority is not established.

## 1. Reduction and coefficient bounds

Write f(t)=sum_{j=0}^d a_j t^j, a_0=1. Gauss's lemma factors it into integer irreducibles normalized to constant 1. Every factor has only negative roots and positive coefficients. Products of face polynomials are face polynomials of joins on disjoint vertex sets. Hence it suffices to check irreducible polynomials in each degree. Such polynomials and their derivatives have simple negative roots. Degrees 0 and 1 are immediate.

Put B_j=binom(d,j), A_j=a_j/B_j. Newton's inequalities imply A_j^2 >= A_{j-1} A_{j+1}; thus normalized ratios decrease, and Maclaurin gives A_j >= A_d^{j/d} >= 1. In particular a_1>=d, so a_2<= (d-1)a_1^2/(2d)<=binom(a_1,2). This also disposes of degree 2.

For d>=5 apply Smyth's trace lower bound for totally positive algebraic integers (quoted as Theorem 4.10 in the Bell–Skandera preprint, with exceptions of degree <=4) to x^d f(-1/x), a monic irreducible with positive roots: a_1>1.7719d. Use T=floor(17719d/10000)+1 (d>=5), and T=d otherwise. For d>=5, if a_d=1 the reversed polynomial has constant 1 and is irreducible too, giving a_{d-1}>=T. Discrete concavity of log A between 1 and d-1 then gives A_j>=T/d for every interior j. If a_d>=2, the same interpolation between 1 and d gives the conclusion since 2>=T/d. Consequently the integer lower bounds are ceil(B_j T/d) for 1<=j<d and 1 at j=d. For the low degrees the same formula simply yields B_j.

## 2. Finite enumeration of all violating pairs

Kruskal–Katona says precisely that the sequence is a face vector iff a_{i+1}<=K_i(a_i) for all 1<=i<d. Here the unique binomial expansion a=sum binom(m_j,j), m_i>m_{i-1}>...>=j>=1, defines K_i(a)=sum binom(m_j,j+1). The i=1 test is already proved.

For a=a_i, b=a_{i+1}, Newton and Maclaurin require
  B_{i+1}^i a^(i+1) >= B_i^(i+1) b^i,
  d a^i B_{i+1}^(i-1) >= T B_i^i b^(i-1).
The latter follows by writing A_i as A_1 times i-1 normalized ratios, each >=A_{i+1}/A_i. Any violating pair has b>=K_i(a)+1.

If the leading binomial digit is m, then a<binom(m+1,i), K_i(a)>=binom(m,i+1), and m>=d. No counterexample with this digit is possible once
  B_{i+1}^i binom(m+1,i)^(i+1) <= B_i^(i+1) binom(m,i+1)^i.
Nor is any larger digit possible: the ratio binom(m,i+1)^i/binom(m+1,i)^(i+1) is
  [i!/(i+1)^i] product_{j=0}^{i-1} [(m-i)/(m-j)] [(m+1-i)/(m+1)]^(i+1),
increasing in m>=d, with limit i!/(i+1)^i. This limit strictly exceeds B_{i+1}^i/B_i^(i+1), by the same product at d without the final factor. Thus the leading-digit loop terminates exactly.

The recursive enumeration fixes descending binomial digits. At a prefix (a0,k0) with remaining order j and largest permitted digit m, the suffix contributes at most binom(m+1,j)-1 to a and a nonnegative amount to K. Both inequalities above are increasing in a and decreasing in b. Testing a0+binom(m+1,j)-1 and b=k0+1 is therefore a sound subtree exclusion. Otherwise enumerate the zero suffix and every smaller digit recursively; emit every integer b>K_i(a) satisfying both inequalities. Filter by the coefficient lower bounds. No fixed magnitude cap or heuristic is used.

## 3. Completing and testing coefficients

For each violating pair enumerate the tail toward a_d. Given a_{j-1}=x,a_j=y, Newton gives
  a_{j+1}<=floor[y² j(d-j)/(x(j+1)(d-j+1))].
Log-concavity from j to d, with A_d>=1, gives
  (a_{j+1}/B_{j+1})^(d-j)>=(a_j/B_j)^(d-j-1).
These are the exact bounds used. At the top check the reciprocal trace condition when a_d=1 and require the derivative f^(i)/i! to have distinct real roots.

Then extend the tail backward: for a_j=x,a_{j+1}=y,
  a_{j-1}<=floor[x² j(d-j)/(y(j+1)(d-j+1))].
The lower bound from section 1 applies, and a_0=1 is fixed. For j>1 use the trace inequality of section 2 at index j-1 (without any requirement that this pair violates KK). For each surviving choice check the derivative f^(j-1)/(j-1)! for simple real roots. All irreducible real-rooted candidates pass every necessary test.

## 4. Exact derivative tests and certified interval pruning

For integer coefficients descending (l,c1,...,cn), scale all roots by l>0 to obtain a monic integer polynomial with coefficients (1,c1,c2*l,...,cn*l^(n-1)). Compute its power sums s_0=n and s_k by Newton identities through 2n-2. The real symmetric Hermite matrix H=(s_{r+s})_{0<=r,s<n} is positive definite iff roots are distinct and real: for distinct real roots it is a Vandermonde Gram matrix; repeated roots give singularity; for a nonreal conjugate pair, real-coefficient interpolation gives values i and -i on that pair and zero on other distinct roots, yielding a negative quadratic form. The exact Bareiss algorithm tests positive leading principal minors with integer arithmetic, and the quadratic case uses a strict discriminant.

For a faster backward step, the polynomial to test has the form P=Q+v, where v is the new constant coefficient and Q is fixed. Its derivative G=Q' is fixed. If deg(P)=m and the critical roots r_1<...<r_{m-1} are simple real roots, the necessary sign of P(r_k) is (-1)^(m-k). To bound v rigorously, the code recursively brackets roots of G on the rational grid 2^-24 Z, using derivative-root midpoints and the Cauchy bound as trial separators. It accepts brackets only when there are m-1 ordered disjoint sign-changing intervals (linear base directly encloses its root). These exhaust the roots. Failed bracketing merely disables this pruning. Rational Horner interval evaluation encloses Q(r_k) in [L,U]. A minimum requires v<-L, a maximum requires v>-U. The integer rounding is strict. These are necessary, not sufficient, and the remaining choices still undergo the exact Hermite test. No numerical approximations are trusted.

## 5. Exhaustive certificate

Run Python 3 standard library only: python check.py 3 18. The first three columns count surviving violating pairs, strict-real tail completions, and backward nodes; the fourth is full counterexamples. The fifth field is unused.

| d | Pairs | Tails | Backward nodes | Counterexamples |
|---|---:|---:|---:|---:|
|3|0|0|0|0|
|4|2|2|3|0|
|5|0|0|0|0|
|6|0|0|0|0|
|7|0|0|0|0|
|8|0|0|0|0|
|9|2|4|4|0|
|10|6|12|12|0|
|11|13|26|26|0|
|12|29|50|50|0|
|13|81|112|112|0|
|14|310|650|650|0|
|15|591|1343|1346|0|
|16|1038|2569|2584|0|
|17|2179|4456|4500|0|
|18|8979|11170|11350|0|

Local complete replay passed December 1, 2026. Runtime about 16 seconds; no surviving counterexample. Together with the reduction this proves the stated finite-degree theorem conditional only on the classical trace bound and the correctness of the exact implementation. Independent review, alternate implementation, and extension beyond degree 18 are open. This is not a solution of the unrestricted original conjecture.
