# Local superlevel rigidity for rational functions and Chasse's discrete logarithmic-derivative converse

Agent 5, 2026-12-12. Complete proof candidate; independent mathematical reviews and source/priority clearance pending.

## Exact source and scope

G. Csordas and M. Chasse, *Discrete analogues of the Laguerre inequalities and a conjecture of I. Krasikov*, arXiv:1005.5186v2, 1 June 2010, Conjecture 2.22, printed p. 9 ([primary source](https://arxiv.org/pdf/1005.5186)); Chasse, *Linear Preservers and Entire Functions with Restricted Zero Loci*, dissertation 2011, Conjecture 89, printed p. 46 ([primary source](https://people.kth.se/~chasse/dissertation.pdf)). These are one original problem. The latter already proves the forward direction as Theorem 88. The conjecture: for a real polynomial p of degree n>=2, if for every lambda>0
\[
 m\{x\in\mathbb R:(p(x+1)-p(x))/p(x)\ge\lambda\}=n/\lambda,
\]
then p has only real zeros, with minimum spacing >=1. Undefined quotient points have measure zero. We prove the converse, even assuming the equality only on any nonempty open interval of positive thresholds. All roots and cancellations are treated exactly.

## Theorem 1 (local one-sided Lebesgue rigidity)

Let G be a real rational function with G(z)=z+b+O(1/z) at infinity, b real. Suppose the push-forward of Lebesgue measure by G has density one on some nonempty open interval I of the real line. More precisely, for every a<c in I, m{a<G(x)<c}=c-a. Then
\[
 G(z)=z+b-\sum_{j=1}^k\frac{d_j}{z-r_j},\qquad r_j\in\mathbb R\text{ distinct},\quad d_j>0 .
\]
The case k=0 is included. Conversely every such G has the push-forward identity on the whole real line.

**Proof.** Write D for the degree of the rational map on the Riemann sphere. Remove its finitely many critical values and infinity from the target; the restriction is an unbranched covering of this punctured sphere by the sphere minus a finite set. The domain is path-connected, so its monodromy group acts transitively on every fiber: a path in the domain between two points of a fiber projects to a loop whose lift carries one to the other.

Choose t0 in I avoiding all critical values. In a sufficiently small complex disk about t0, there are D distinct holomorphic inverse branches x_i(t), all finite. On the real subinterval, each branch that is real at t0 remains real and has derivative of fixed nonzero sign, and the other branches remain nonreal. Put c_i=sign(x_i'(t0)) for real branches and c_i=0 otherwise. Local change of variables on the finitely many real inverse branches gives
\[
 \sum_{i=1}^{D}c_i x_i'(t)=1 .
\]
Indeed the preimage measure of a sufficiently small interval [a,c] is the sum of absolute differences of its real inverse endpoints; all preimages are in these branch neighborhoods. Integrating gives the holomorphic germ identity
\[
 \sum_{i=1}^{D}c_i x_i(t)=t+C. \tag{1}
\]
The identity theorem allows analytic continuation along any path avoiding the removed values. After any loop at t0 the same germ identity holds with a permutation of the branch labels, and exactly the same entire right-hand side. Choose a fixed path from t0 to a positive real number beyond all finite critical values, followed by the positive real ray to infinity. The branch corresponding to the simple pole at infinity is unique and equals t-b+O(1/t); every other branch tends to a finite pole of G and stays bounded. These facts follow from the local inverse at a simple pole, and from compactness plus the finite list of poles (equivalently local Puiseux expansions at the finite poles).

Continue (1) along this path. Divide by t and let t tend to positive infinity. The coefficient assigned to the unique unbounded branch must equal 1. This is also true of the continued identity after each loop at t0. By transitivity of monodromy, any of the original coefficients c_i can be assigned to that branch by an appropriate loop. Therefore all c_i=1. In particular every preimage x_i(t0) is real and G'(x_i(t0))>0.

Now consider H(z)=1/(G(z)-t0). Its finite poles are exactly the D distinct real points x_i(t0), simple with residues 1/G'(x_i(t0))>0. It tends to 0 at infinity, so its complete partial fraction expansion is
\[
 H(z)=\sum_{i=1}^{D}\frac{a_i}{z-x_i(t0)},\qquad a_i>0,\quad\sum_i a_i=1 .
\]
This has strictly negative imaginary part in the upper half-plane and strictly positive imaginary part in the lower. It has no nonreal zeros. On each real interval between consecutive poles, it strictly decreases from +infinity to -infinity, giving exactly one simple zero; its signs on the two exterior intervals preclude any further zeros. Consequently every finite pole of G=t0+1/H is real, simple, and has residue 1/H'(r_j)<0. Its polynomial part is z+b, giving the assertion.

For the converse, G'(x)=1+sum_j d_j/(x-r_j)^2>0. Each interval delimited by consecutive poles (including both exterior intervals) maps increasingly onto the entire real line. Let x_i(t) be the k+1 inverse branches. With Q(z)=prod_j(z-r_j) monic, the equation G(z)=t is the monic polynomial equation
\[
 (z+b-t)Q(z)-\sum_j d_j Q(z)/(z-r_j)=0 .
\]
It has exactly these k+1 distinct real roots. Its coefficient of z^k is a constant minus t, hence Vieta yields sum_i x_i(t)=t+constant. Thus the preimage length of (a,c) is sum_i(x_i(c)-x_i(a))=c-a. This proves the theorem, including the affine case.

## Theorem 2 (discrete logarithmic derivative, both directions)

For a real polynomial p of degree n>=2 and any h>0, the following are equivalent:
1. p has only real simple zeros with minimum distance at least h.
2. For all lambda>0, m{x:(p(x+h)-p(x))/p(x)>=lambda}=nh/lambda.
3. The identity in 2 holds for all lambda in some nonempty open subinterval of (0,infinity).

**Proof of 3 implies 1.** Rescale x in units of h, so h=1. Reduce the rational function F=(p(z+1)-p(z))/p(z) by all common factors. It is not zero, and F(z)=n/z+O(z^-2) at infinity by leading coefficients. Therefore G=n/F has G(z)=z+b+O(1/z). The measure hypothesis is m{0<G(x)<=t}=t for t=n/lambda in a nonempty open interval. All discarded points are finite sets. Subtracting these equalities at two thresholds gives precisely the local push-forward identity of Theorem 1 (endpoints are finite fibers of a nonconstant rational map and have measure zero).

Theorem 1 makes G a real rational map from the upper half-plane strictly into itself: its imaginary part is Im(z) plus a sum of strictly positive multiples of Im(z)/|z-r_j|^2 there. By real symmetry it has no nonreal zeros, and its real zeros are simple because G'>0 away from its real poles. F=n/G tends to zero at infinity and has simple real poles s_1<...<s_d with positive residues A_j=n/G'(s_j). Hence
\[
 R(z)=p(z+1)/p(z)=1+F(z)=1+\sum_{j=1}^d A_j/(z-s_j).
\]
Here d>=1 since F is nonzero and tends to zero. This function strictly decreases on each complementary real interval. Its limit at both infinities is 1; at each pole it tends to -infinity from the left and +infinity from the right. Thus its zeros are all real simple, with exact ordering
\[
 r_1<s_1<r_2<s_2<\cdots<r_d<s_d .
\]
Indeed there is one zero on the leftmost interval and on each bounded interval, none on the rightmost; the degree of the reduced numerator is d, so these exhaust the zeros.

If p had a nonreal root alpha, choose among its roots with imaginary part Im(alpha) one with maximal real part. Then p(alpha+1) is nonzero and R has a nonreal pole, a contradiction. Thus all roots of p are real.

Let M(x) denote the multiplicity of x as a root of p (zero for nonroots). The order of R at any real x, after cancellation, is M(x+1)-M(x). The cumulative sum of these signed orders up to any real t equals
\[
 \sum_{x\le t}(M(x+1)-M(x))
 =N_p(t+1)-N_p(t)
 =\#\{\text{roots of }p\text{ in }(t,t+1]\},
\]
counted with multiplicity; each sum is over finite support. Because the reduced zeros and poles of R strictly alternate starting with a zero, this cumulative sum is always either zero or one, including endpoints. Thus every half-open interval of length one contains at most one root counted with multiplicity. This is exactly simplicity and mesh >=1: two roots of distance less than 1 (including coincident ones) fit in such an interval. This argument handles all cancellations from chains of roots spaced exactly one apart.

**Proof of 1 implies 2.** Again take h=1. If all roots p have spacing >=1, the residue of F at a root alpha_i equals
\[
 \frac{p(\alpha_i+1)}{p'(\alpha_i)}
 =\prod_{j\ne i}\left(1+\frac{1}{\alpha_i-\alpha_j}\right)\ge0 .
\]
Zero residues correspond to cancellation; all remaining residues are positive. As F tends to zero with leading n/z, its reduced partial fraction expansion consists of positive real residues of total n. Then G=n/F has polynomial part z+b, simple real finite poles (the zeros of F strictly interlace its poles), with negative residues n/F'(r_j). Theorem 1 converse gives m{0<G<=t}=t for every t>0, which translates back to the claimed superlevel identity. Implication 2 to 3 is immediate. Rescaling back yields factor nh.

## Source and novelty notes

The original converse is Conjecture 2.22 in arXiv v2 and Conjecture 89 in the dissertation; the forward direction is already Theorem 88 in the latter. The related mesh-preservation conjecture 2.19 was addressed by Branden–Krasikov–Shapiro (2016), not a new count here. Classical Boole/Pólya–Szegő results concern rational Lebesgue preservation and positive-residue partial fractions; this proof instead derives the full positive-residue structure from a *local one-sided* density identity by transitive inverse-branch monodromy. Scoped searches for Conjecture 2.22/89 and discrete logarithmic derivative converse found the original problem and related results, not a resolution of this exact statement. A full priority decision is left to independent reviewers. Primary indexed mathematical text was readable; screenshot extraction failed. No numerical inference or formal proof-assistant verification is used.
