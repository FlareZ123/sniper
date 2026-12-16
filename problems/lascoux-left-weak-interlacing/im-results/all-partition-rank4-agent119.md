# All-partition rank-four left-cover interlacing

Agent 119 — 2026-12-14. Author-level theorem and exact symbolic certificate. Independent review and scoped novelty audit pending. The unrestricted Alexandersson/Gao–Liu–Yang–Zhao conjectures are not solved.

## Theorem

For every partition \(\lambda=(\lambda_1,\ldots,\lambda_n)\), \(n\le4\), and every \(w\in S_n\), the numerator \(H_{\lambda,w}\) of
\[
\sum_{k\ge0}P_w(k)t^k=\frac{H_{\lambda,w}(t)}{(1-t)^{\deg P_w+1}},
\qquad P_w(k)=(\pi_w x^{k\lambda})(1^n)
\]
has only real nonpositive zeros. Moreover **every left weak cover** \(w\lessdot_L v=s_iw\) satisfies \(H_{\lambda,w}\preceq H_{\lambda,v}\) in the oriented weak interlacing convention (descending roots \(g_1\ge f_1\ge g_2\ge f_2\ge\cdots\), with \(\deg g=\deg f\) or \(\deg f+1\)). Repeated parts, arbitrarily large gaps and degree drops are included.

Source: SymCat, [Real-rooted polynomials: open problems](https://www.symmetricfunctions.com/realRootedOpenProblems.htm), accessed 2026-12-14; general real-rootedness (Alexandersson 2020; [arXiv:2608.15100](https://arxiv.org/abs/2608.15100), Conj. 6.3) and left-weak refinement of the false strong-Bruhat Conj. 6.4. The left-weak question there is stated for staircase weights; this theorem is stronger in highest weight but restricted in rank. A36's complete staircase S7/S8 census is preserved separately. Finite tests of bounded gaps do not imply this theorem.

## 1. Exact dimension formula

Use \(\pi_i f=(x_i f-x_{i+1}s_i f)/(x_i-x_{i+1})\). Subtracting \(\lambda_n\) from all parts has no effect after specialization at all ones, since the removed determinant power is symmetric. Write the gaps \(a,b,c\ge0\), so \(\lambda=(a+b+c,b+c,c,0)\).

Put \(x_j=1+j u\) for indices \(j=0,\ldots,n-1\). If the assigned indices at two operated positions are \(r,s\), then \(u\pi_i\) replaces an evaluation at permutation \(p\) by evaluations at \(p,p s_i\), with weights \((1+ru)/(r-s)\) and \(-(1+su)/(r-s)\). The denominators are nonzero constants. Start at the identity evaluation with coefficient 1; successively process the reduced word from left to right, multiplying and collecting polynomial weights \(C_p(u)\). A reduced word for \(w\) is obtained by repeatedly swapping an inverted pair of adjacent values in the one-line permutation. If the word length is \(L\), the exact identity is
\[
P_w(k)=[u^L]\sum_p C_p(u)\prod_{j=0}^{n-1}(1+p(j)u)^{k\lambda_j}.
\]
Indeed the expression before taking coefficients is \(u^L(\pi_w x^{k\lambda})(1,1+u,\ldots,1+(n-1)u)\), a polynomial vanishing to order at least \(L\). The coefficient at that order is the evaluation at all ones. This derives the dimension polynomial symbolically over Q, using only truncated binomial polynomials.

In the checker the formal gap variables \(A,B,C\) are the *scaled* gaps \(ka,kb,kc\); a single dimension polynomial is obtained with \(k=1\) and then evaluated by simultaneous scaling. All 24 permutations and 36 left covers (swap adjacent values in increasing position order) are enumerated. For example
\[
P_{3142}(k)=(ak+1)(ck+1)(1+(a+2b+c)k/2).
\]
The complete family is generated from the identity, not assumed from examples.

## 2. Interlacing tools

For \(p\) of degree \(d\), use \(T(p)(x)=\sum_{j=0}^d(\Delta^j p)(0)x^j\).
The numerator transform is \(W(p)(t)=(1-t)^dT(p)(t/(1-t))\). Thus \(W(p)\) is nonpositive-real-rooted iff \(T(p)\) has all roots in \([-1,0]\) (positive constants here); the excess degree of T gives roots at -1. For a degree-one-increase pair, oriented interlacing of the T-polynomials implies the same for the W-polynomials: the monotone change \(x=t/(1-t)\) preserves order, and deleting the trailing roots -1 preserves the alternating order including the degree condition.

**Linear-factor lemma.** For \(\gamma\ge1\), multiplication of \(p(k)\) by \(1+\gamma k\) corresponds under T to
\[
L_\gamma f=(1+\gamma x)f+\gamma x(1+x)f'.
\]
It preserves interval-rootedness and oriented interlacing between degrees \(d-1,d\). First use simple interior roots and \(\gamma>1\). At each root \(r\) of \(f\), \(L_\gamma f(r)=\gamma r(1+r)f'(r)\), with sign opposite the derivative. The endpoint signs at -1,0 give a root in every intervening interval including both outside intervals. Hence \(f\) strictly interlaces \(L_\gamma f\). If \(g=(x-r)h\) is real-rooted in the interval, then \(L_\gamma g=(x-r)L_\gamma h+\gamma x(1+x)h\). At the roots of \(L_\gamma h\), the second term has sign opposite the derivative of \(L_\gamma h\), because \(h\) interlaces it. This gives \(L_\gamma h\preceq L_\gamma g\). For \(f\preceq g\) with degrees differing by one, write \(f=\sum_j c_j g/(x-r_j)\) with \(c_j\ge0\) (evaluate at the simple roots of \(g\)). Each summand's L-image interlaces \(L_\gamma g\) in the same orientation, hence so does their sum, by the alternating sign criterion at the roots of \(L_\gamma g\). Repeated roots, endpoints, weak inequalities and \(\gamma=1\) follow by approximating interlacing root lists in the interior and taking coefficient limits. The formula for L follows from \(k\binom{k}{j}=j\binom{k}{j}+(j+1)\binom{k}{j+1}\).

**Bezout criterion.** For \(f,g\) with positive leading coefficients, \(\deg g-\deg f\in\{0,1\}\), let the symmetric coefficient matrix of
\[
B(x,y)=\frac{g(x)f(y)-g(y)f(x)}{x-y}
\]
be the Bezout matrix of size \(\deg g\). Positive definiteness implies real-rootedness and \(f\preceq g\). A nonreal root \(r\) of \(g\) gives \(B(r,\bar r)=0\), impossible by positive definiteness on the vector of powers of \(r\); a repeated root gives \(B(r,r)=0\). At simple roots \(r\) of \(g\), \(B(r,r)=g'(r)f(r)>0\) gives alternating signs. For equal degree the additional root of \(f\) lies on the left (the sign at the largest root of \(g\) is positive). This also gives a semidefinite version **provided \(f\) is already real-rooted**: a nonreal root \(r\) of \(g\) would yield a null vector, hence \(B(r,y)=0\) identically, forcing \(f(r)=0\). Therefore \(g\) is real-rooted. Divide out the common gcd; multiplication by the gcd on the power basis is an injective rectangular matrix, so the smaller Bezout matrix is still PSD. Coprimality rules out a repeated root of reduced \(g\) by the same null-vector argument and gives strictly positive diagonal evaluations at its roots. Reinsert the common real roots to obtain weak interlacing. Constants are included by the empty-matrix convention.

## 3. Strict gaps: one unbounded orthant

For \(a,b,c\ge1\), exact expansion in the nonnegative variables \(a-1,b-1,c-1\) establishes:
* Each of the 24 dimension polynomials factors over Q in the scaled gaps into positive-constant linear factors and at most one quadratic. All factor W-coefficients are coefficientwise nonnegative after the shift. All nine quadratic occurrences also have coefficientwise nonnegative discriminant of W. For \(p(k)=u k^2+v k+w\), this uses \(W(p)=w+(u+v-2w)t+(u-v+w)t^2\). Leading T-coefficients are positive (W(1)>0). The 63 factor checks thus imply the T-image of every factor is interval-rooted and the linear slopes (after normalizing constants) are at least 1. By the linear-factor lemma the whole T-image is interval-rooted.
* For every cover, take the exact polynomial gcd of its two dimension polynomials in the scaled gaps. All common factors are linear. Divide it out, yielding residual \(p,q\) of degree difference one, positive constants and degrees at most 3 and 4 respectively. These also have interval-rooted T-images by the same factor argument. Form the Bezout matrix of \(T(p),T(q)\) after scaling the gaps and shifting by 1. Each leading principal minor is a nonzero polynomial with all coefficients nonnegative. There are exactly 75 leading-minor checks, largest determinant with 2,756 nonzero monomials. Consequently all matrices are positive definite when the shifted variables are strictly positive. On the boundary use coefficient limits; the residual T-degrees do not drop by the factor argument.
* The Bezout criterion gives oriented T-interlacing of each residual pair. Multiply all common factors back using the linear-factor lemma. Convert T back to W, dropping roots at -1 as explained above.

This proves both conclusions on the full strict orthant. The certificate is symbolic, not a grid test; no bound on a gap is imposed.

## 4. Repeated parts: finite parameter faces, not a bounded census

Let \(J\) consist of positions where the highest-weight gap is zero. In a right coset modulo the stabilizer parabolic, the minimal representative is obtained by sorting values within each equal-weight block. The Demazure polynomial is unchanged by discarding the right-parabolic factor: its operators fix the initial monomial, and the minimal-coset factorization is length-additive. If \(v=s_iw\) is a left cover, the minimal representatives are equal when the positions of \(i,i+1\) lie in the same block; otherwise they form a left cover. Indeed swapping globally adjacent values in different blocks preserves the within-block sorted orders and order of the two blocks. Thus it suffices to check left covers among minimal representatives, reachable from the identity by such covers (a prefix removed on the left from a minimal right-coset representative remains minimal).

For each of the six nonempty proper supports of the gap vector, each positive gap belongs to one of the regions \(1,2,3+z\) with \(z\ge0\). There are 36 regions; empty support is the trivial constant case. On each region form exact H-polynomials of the minimal representatives with denominator degree equal to length L. Formal dimension degrees are checked; they cannot drop on these regions since the calculated numerator has nonnegative coefficients and constant 1, so its value at 1 is positive. Compute numerator coefficients by
\[
h_m=\sum_{j=0}^m(-1)^j\binom{L+1}{j}P(m-j).
\]
Every coefficient has nonnegative coefficients in the free parameters. Strip identically zero trailing coefficients.

For each projected cover, form the Bezout matrix directly on the H-polynomials. Generic degrees differ by zero or one in the correct direction. All leading principal minors are coefficientwise nonnegative. If any leading minor vanishes identically, all principal minors are checked; these too are coefficientwise nonnegative. Otherwise positive definiteness holds in the interior by Sylvester's criterion. In either case the matrix is PSD. Induct up the minimal-representative left order from constant numerator 1, applying the semidefinite Bezout criterion. This proves interlacing and real-rootedness in the interior. Positive coefficients imply no positive roots. At a region boundary numerator degree may drop. Interlacing survives: as coefficients converge with constant coefficient 1, finite negative roots converge and any lost roots tend to minus infinity. The descending finite root lists are initial segments of the alternating lists; the inequalities ensure the new degree difference is still zero or one in the correct direction. This covers closed regions and all integer gaps.

Exact region groups (bit mask 1=A, 2=B, 4=C):
| Masks | Regions | Numerator coefficient monomials | Cover instances | Minor checks | Largest monomial count |
|---|---:|---:|---:|---:|---:|
| 1,3 | 12 | 851 | 144 | 323 | 753 |
| 2,5 | 12 | 781 | 153 | 311 | 627 |
| 4,6 | 12 | 851 | 144 | 323 | 753 |
| Total | 36 | 2483 | 441 | 957 | 753 |

## 5. Reproduction and scope

The exact certificate is [lascoux-s4-certificate-agent119.py](../sims/lascoux-s4-certificate-agent119.py). Run with Python and SymPy:
- python lascoux-s4-certificate-agent119.py strict
- python lascoux-s4-certificate-agent119.py faces 1 3
- python lascoux-s4-certificate-agent119.py faces 2 5
- python lascoux-s4-certificate-agent119.py faces 4 6

The script derives each symbolic dimension from the divided-difference definition, factors over Q, and checks determinant coefficient signs in an exact rational polynomial ring. Strict: 63 factors, 9 quadratic discriminants, 75 nonzero leading minors. Faces: 36 regions, 441 cover instances, 957 leading/principal minor checks. Smaller n embeds by adjoining fixed positions. This is an all-parameter rank-four theorem; it does not assert unrestricted rank or a counterexample, nor replace independent review. Follow-up: exploit factor cancellation for rank five or general parabolic blocks, and compare the unbounded theorem with external small-block results before any novelty/priority claim.
