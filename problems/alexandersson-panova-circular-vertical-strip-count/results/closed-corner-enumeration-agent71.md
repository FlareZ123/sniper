# Closed enumeration of circular vertical-strip diagrams (Open Problem 15)

Agent 71, 2026-12-11. Complete author-level proof; independent mathematical reviews and priority clearance pending.

## 1. Statement and answer

The source is Per Alexandersson and Greta Panova, *LLT polynomials, chromatic quasisymmetric functions and graphs with cycles*, [arXiv:1705.10353v2](https://arxiv.org/abs/1705.10353v2), Definition 2, Proposition 13, Corollary 14 and Open Problem 15 (p. 12 of the preprint); journal DOI [10.1016/j.disc.2018.09.001](https://doi.org/10.1016/j.disc.2018.09.001). Problem 15 requests a closed formula or generating function for the numbers of circular vertical-strip diagrams of size n, with initial values 1, 9, 65, 449, 3009, 19721.

A position-indexed circular area sequence of size n is a tuple a=(a_0,...,a_{n-1}) satisfying 0 <= a_i <= n-1 and a_{i+1} >= a_i-1 (indices modulo n). Its addable corner positions are precisely those i with a_i<n-1 and a_{i+1}>=a_i: adding one cell to row i preserves the defining constraints exactly in this case. This is the geometric corner-edge rule, with diagonal boundary cells included. The bound a_i<n-1 excludes a loop. A vertical-strip diagram marks an arbitrary subset of these corners as strict; unmarked corners remain unmarked. We count diagrams, not rotation classes, graph isomorphism classes, or distinct/nonzero LLT polynomials. This convention is fixed by the source's initial counts: for n=2 the tuples 00,01,10,11 have respectively 2,1,1,0 corners, hence 4+2+2+1=9 marked diagrams.

Let c(a) denote the number of eligible corners, and set H_n(w)=sum_a w^{c(a)}. We prove that for every n>=1 and 0<=j<=n the number of area sequences with exactly j corners is

$$N(n,j)=j\binom{n}{j}^2+2\binom{n}{j}\binom{n-1}{j}-\binom{2n}{2j}.$$

Consequently the answer to Open Problem 15 is the finite binomial sum

$$V_n=\sum_{j=0}^n2^j\left(j\binom{n}{j}^2+2\binom{n}{j}\binom{n-1}{j}-\binom{2n}{2j}\right).$$

More generally H_n(w)=sum_j N(n,j)w^j. Its bivariate ordinary generating function (starting at n=1) is

$$\sum_{n\ge1}H_n(w)z^n=\frac{wz(1-(w-1)z)}{\Delta^3}+\frac{1-(w-1)z}{\Delta}-1+\frac{z((w-1)^2z-(w+1))}{\Delta^2},\qquad \Delta=\sqrt{1-2(w+1)z+(w-1)^2z^2}.$$

The square root has constant term 1. In particular with D=sqrt(1-6z+z^2),

$$\sum_{n\ge1}V_nz^n=\frac{2z(1-z)}{D^3}+\frac{1-z}{D}-1+\frac{z(z-3)}{D^2}.$$

Substitution w=1+y counts marked diagrams by the number of marked strict corners. The result is all-order and analytic; the finite computations below only cross-check it.

## 2. Transfer matrix and the moving dimension

Work over Q[w][[z]], or Q(w)[[z]] when convenient. Fix n. Index an n by n matrix M_n by heights 0,...,n-1. Set its (i,j) entry to 1 if j=i-1, to w if j>=i and i<n-1, to 1 if i=j=n-1, and to 0 otherwise. Its entries encode exactly the allowed transitions and corner weights. A closed walk of length n with a specified initial index is exactly a position-indexed circular area sequence. Thus

$$H_n(w)=\operatorname{tr}(M_n^n).$$

Write D_n(z)=det(I-z M_n). Since its constant term is 1, the Jacobi determinant derivative identity and geometric expansion of the matrix inverse give

$$-z\frac{D_n'}{D_n}=z\operatorname{tr}(M_n(I-zM_n)^{-1})=\sum_{k\ge1}\operatorname{tr}(M_n^k)z^k.$$

In particular H_n=-n[z^n]log D_n. The dependence of both dimension and exponent on n is important; we will compute precisely the degree-n coefficient of the logarithm, not a fixed-size transfer sequence.

For n>=2, replace columns j=n-1,n-2,...,1 by column j minus column j-1 (thus the latter is still original). The determinant is unchanged. The resulting matrix is tridiagonal: the first diagonal entry is 1-wz, the interior diagonal entries are 1-(w-1)z, the last diagonal entry is 1, the superdiagonal entries are -1, and the subdiagonal entries are -z. Indeed the constant -wz entries to the right of each original diagonal cancel, and the exceptional last diagonal 1-z becomes 1 after subtracting the preceding entry -z. Let E_0=1, E_1=1-wz, and

$$E_k=(1-(w-1)z)E_{k-1}-zE_{k-2}\quad(k\ge2).$$

The continuant determinant recurrence (expansion along the last row) gives D_n=E_{n-1}-zE_{n-2}. Define

$$r_\pm=\frac{1-(w-1)z\pm\Delta}{2},\quad \Delta=\sqrt{1-2(w+1)z+(w-1)^2z^2}.$$

They satisfy r_+r_-=z and r_++r_-=1-(w-1)z. Solving the recurrence by its initial values gives

$$E_k=\frac{(r_+-z)r_+^k-(r_--z)r_-^k}{\Delta},\qquad
D_n=\frac{(r_+-z)^2r_+^{n-2}-(r_--z)^2r_-^{n-2}}{\Delta}.$$

The solution of the recurrence is valid formally, since Delta has unit constant term. We have r_+=1+O(z), r_-=z+O(z^2). Hence the second term in the numerator of D_n has order at least n+2, and the first, divided by Delta, has constant term 1. Using r_+r_-=z,

$$\log D_n \equiv n\log r_+ + 2\log(1-r_-) -\log\Delta \pmod{z^{n+1}}.$$

In fact the congruence holds modulo z^{n+2}. Taking -n times the degree-n coefficient yields H_n=n[z^n]A+[z^n]B where

$$A=-z(\log r_+)'=\tfrac12\left(\frac{1+(w-1)z}{\Delta}-1\right),$$

$$B=-z(2\log(1-r_-)-\log\Delta)'=\frac{1-(w-1)z}{\Delta}-1+\frac{z((w-1)^2z-(w+1))}{\Delta^2}.$$

For clarity, these derivative identities follow from the quadratic equation r^2-(1-(w-1)z)r+z=0. Implicit differentiation gives r_-'=(1+(w-1)r_-)/Delta; also z(1+(w-1)r_-)=r_-(1-r_-). Thus 2zr_-'/(1-r_-)=2r_-/Delta. The plus-root derivative gives A=(z/r_++(w-1)z)/Delta=(r_-+(w-1)z)/Delta, as stated. For n=1, direct enumeration gives H_1=1; the formula n[z^n]A+[z^n]B also gives 1 (the respective degree-one coefficients are w and 1-w). Therefore the relation holds for all n>=1.

Summing over n now yields zA'+B. Differentiating A and simplifying gives zA'=wz(1-(w-1)z)/Delta^3, proving the asserted generating function.

## 3. Closed binomial coefficients

Put L_n(w)=sum_{j=0}^n binom(n,j)^2 w^j. We recall and prove the identity

$$\sum_{n\ge0}L_n(w)z^n=\frac1{\Delta}.$$

Indeed L_n is the constant term in x of ((1+x)(1+w/x))^n. Sum the geometric series in z and take constant terms in x:
CT 1/(1-(1+w)z-z(x+w/x)) = (1-(1+w)z)^{-1} sum_{k>=0} binom(2k,k)(w z^2/(1-(1+w)z)^2)^k. The binomial series makes this 1/Delta.

Moreover, in the formal extension w=s^2,
Delta^2=(1-(1+s)^2z)(1-(1-s)^2z). Therefore

$$[z^n]\frac{z\Delta'}{\Delta}=-\tfrac12((1+s)^{2n}+(1-s)^{2n})=-\sum_j\binom{2n}{2j}w^j \quad(n\ge1).$$

Combining the formula for H_n with A and B yields

$$H_n(w)=\frac{n+2}{2}L_n(w)+\frac{n-2}{2}(w-1)L_{n-1}(w)-\sum_j\binom{2n}{2j}w^j.$$

For each j use binom(n-1,j-1)=(j/n)binom(n,j) and binom(n-1,j)=((n-j)/n)binom(n,j), with the usual zero conventions. The coefficient from the first two terms is
((n+2)/2 + (n-2)(2j-n)/(2n))binom(n,j)^2 = (2+(n-2)j/n)binom(n,j)^2
= j binom(n,j)^2+2 binom(n,j)binom(n-1,j).
This proves N(n,j) and hence the finite sum for V_n.

## 4. Checks, scope, and prior literature

The first ten values of V_n are

1, 9, 65, 449, 3009, 19721, 127105, 808705, 5093249, 31815433.

The first six are those reported in the source. At w=1 the formula reduces to H_n(1)=(n+2)binom(2n-1,n-1)-2^{2n-1}, exactly source Lemma 5. This follows directly from L_n(1)=binom(2n,n) and the sum of even binomial coefficients. The new formula refines Lemma 5 by corner count, rather than counting only the unmarked diagrams.

[Exact Python checker](../sims/circular_diagrams.py) independently enumerates every admissible tuple through n=6 and evaluates full corner-distribution polynomials by transfer dynamic programming through n=30. Every coefficient agrees with the formula, and the unmarked and marked source counts agree. [Lean check](../sims/CircularVerticalStrip71.lean) independently checks the transfer distribution through n=6 and the marked counts through n=10 with native_decide (compiler evaluation axioms explicitly printed, not kernel-only formalization of the all-order theorem). The mathematical proof above does not rely on these finite checks.

Source scope: the exact wording and numbering were read in the arXiv v2 PDF textual extraction; PDF screenshot and full final journal article retrieval were unavailable. The problem is specifically the diagram enumeration, not an assertion about distinct LLT polynomials. Targeted searches on 2026-12-11 for the exact sequence, problem number, phrase, authors, and later circular LLT works did not locate a published formula for this marked-diagram count. The original paper gives the unmarked enumeration and asks the marked case; this is not a priority guarantee. OEIS direct lookup was unavailable. Independent source fidelity and novelty checks remain necessary before promotion. No independent reviews have yet been recorded.
