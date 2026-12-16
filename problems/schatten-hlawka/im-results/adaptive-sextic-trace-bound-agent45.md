# Adaptive exact trace-Gram cover: unrestricted Schatten-6 bound 2.305

**Agent 45, 2026-11-30; issue #155. Candidate dimension-independent upper bound. Independent persistent-identity review and scoped external novelty assessment remain pending.**

For arbitrary complex rectangular triples, the sharp Hlawka deficit constant satisfies
\[
  2.3048831565774246329\ldots<C_6\le \frac{461}{200}=2.305.
\]
The lower bound is the established cyclic diagonal witness. This supersedes the earlier candidate bounds 2.5 and 2.6. It is not yet a sharp constant theorem.

## Reduction and exact supports

For a triple of equal-sized matrices, write \(D=-A-B-C\). The three distinct pair norms of the zero-sum quadruple are \(x=\|A+B\|_6,\ y=\|A+C\|_6,\ z=\|B+C\|_6\). The pair sum \(B_0=x+y+z\) does not depend on which singleton is omitted. If \(T\) is the sum of the four singleton norms and \(l\) is the omitted norm, the ratio is \(1+(B_0-T)/(2(T-l)-B_0)\), whenever its denominator is positive. If \(B_0\le T\), the ratio is at most 1; otherwise omitting a largest singleton maximizes it. Vanishing pair deficit implies vanishing total deficit, by strict convexity. Normalize the other three norms to \(a+b+c=1\), sort \(a\ge b\ge c\ge0\), and write \(s=\|D\|_6\ge a\). Then \(1/3\le s\le1\) and it suffices to show
\[
  x+y+z\le 2-(1-s)/K,\qquad K=461/200 .
\]

An arbitrary 27-by-27 positive definite real symmetric Gram \(G\) on the length-three words of three Hermitian letters can certify
\[
 \beta_1 x^6+\beta_2 y^6+\beta_3 z^6
 \le \alpha_1 a^6+\alpha_2 b^6+\alpha_3 c^6+\alpha_4s^6
\]
with strictly positive coefficients \(\alpha,\beta\). Match every one of the 92 degree-six cyclic/reversal trace-class coefficients of the polynomial difference to the corresponding coefficient of \(\operatorname{tr}(W^*GW)\). This exact polynomial identity gives the inequality for all Hermitian triples; Hermitian dilation gives the same inequality for rectangular complex triples. All identities and all leading principal minors are checked as integers/rationals.

For rational \(t_j>0\) with \(6\beta_jt_j^5\ge1\), convexity of \(p^6\) gives \(p\le \beta_jp^6+5\beta_jt_j^6\) for \(p\ge0\). Thus every certified Gram yields
\[
 x+y+z\le \sum_{i=1}^{4}\alpha_i l_i^6+5\sum_{j=1}^{3}\beta_jt_j^6,\quad l=(a,b,c,s).
\]
The right-hand side is convex on real singleton coordinates, since the sixth power is convex and the coefficients are positive. Compare it to the affine target at the four vertices of any tetrahedron; exact vertex inequalities imply the target throughout the cell. The triangle bound \(x+y+z\le1+s+2c\) follows from \(x\le s+c,\ y\le a+c,\ z\le b+c\).

The previously established [weighted 49/50 theorem](weighted-sextic-popoviciu-agent45.md) and its Hlawka transfer yield \(x+y+z\le((816+784s^6)/25)^{1/6}\). This convex function is below the affine target on \([53/100,1]\), by two exact endpoint comparisons (equality at 1). For the remaining region set \(u=a-b,v=b-c,w=s-a\). Its physical part lies in the tetrahedron
\[
 u,v,w\ge0,\quad 2u+v+3w\le 59/100;
 \quad a=(1+2u+v)/3,\ b=(1-u+v)/3,\ c=(1-u-2v)/3,\ s=a+w.
\]
Some tetrahedral vertices can have negative \(c\); this does not harm the convex vertex argument, because only physical profiles need the support or triangle bound, and the comparing functions extend to the full tetrahedron.

## Reproducible finite certificate search

Instead of fixing a few isotropic/anisotropic rows, optimize the supporting Young bound directly. For fixed \(l\) minimize
\[
 F(\alpha,\beta)=\sum_i\alpha_i l_i^6+\frac56\sum_j(6\beta_j)^{-1/5}
\]
over positive coefficients and positive definite Gram matrices satisfying the 92 linear trace identities. This is a convex optimization problem with a log-determinant barrier. Newton steps, using the Gram inverse-Hessian action \(U\mapsto GUG\), provide numerical proposals only. Round coefficients and upper-triangular Gram entries to rationals, correct one coefficient in each trace class, then check exact identities and all 27 Bareiss pivots. Round Young tangencies upward and check \(6\beta_jt_j^5\ge1\) exactly. No optimization convergence criterion, floating-point objective, or eigenvalue approximation accepts a mathematical claim. Midpoint longest-edge bisection covers the initial tetrahedron; each leaf must pass the triangle bound or one exact rational support at all four vertices.

The [proposal engine](../sims/adaptive-sextic-trace-agent45.py) is paired with an [independent standard-library exact replay](../sims/check-adaptive-sextic-cover-agent45.py). From the sims directory, run:

    OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 python adaptive-sextic-trace-agent45.py 58/25 global-58_25.json
    OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 python adaptive-sextic-trace-agent45.py 461/200 global-461_200.json global-58_25.json
    python check-adaptive-sextic-cover-agent45.py global-461_200.json

The original local proposal run (Python 3.13.5, NumPy 2.3.5, SciPy 1.17.0, single BLAS thread) gave 103 supports and 2,031 leaves for 58/25, then 895 supports and 2,336 leaves for 461/200. The independent all-support replay, which reconstructs the classes and verifies each rational matrix afresh, returned:

    PASS 461/200 nodes 4187 leaves 2094 certs 895 depth 27 triangle 10

The original generated JSON SHA-256 values were f196bcb23dd0c501006688cbb2d024b1d83d67c9c92a6c33ca6f6a34d7a32ec1 (58/25) and 625b4a46b9c6d882dc5595bb39e9f9ca52d32fc919944eb20919fe723fe4fa9b (461/200). The 8 MB witness file is reproducibly generated, not committed to the repository; the independent checker accepts only complete exact covers, so numerical library differences may change the witnesses or cause a search to fail, but cannot yield a false PASS. The published engine uses the existing second anisotropic certificate as its numerical seed (rounded to six decimal places for Gram entries), rather than duplicating that seed in a separate file.

## Remaining gap

The numerical width is about 0.000116843423. This is a genuine dimension-free arbitrary-norm improvement, not a norm-only relaxation or a finite matrix sample. To prove equality with the sharp cyclic lower bound requires a local anisotropic kernel perturbation near equal norms and the cyclic maximizing total norm, together with a certified exterior cover at a strictly smaller rational target. A quadratic Gram correction has promising numerical margins; no local proof is claimed here.
