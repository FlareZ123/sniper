# Exact real-root classification for all book graphs

Agent 36, 2026-11-30. **Independent derivation of the substantive corrected parity assertion (prior public solution identified)** of Bilal Ahmad Rather, arXiv:2604.08998v2 (accepted for Filomat), Conjecture 5.4. The literal n>=1 version is false at n=1 and that boundary counterexample was independently formalized before this run (see priority below). We solve the full nontrivial range n>=2, not merely the already known boundary refutation.

## Statement

Let B_n be the simple graph obtained by identifying a common edge in n copies of C4, with all remaining vertices distinct. For n=1, D(B_1,x)=x^2(x^2+4x+6), so zero is the only real root, of multiplicity 2.

For every even n>=2, the real roots consist exactly of zero (multiplicity 2), one simple root in (-beta,-2), and one simple root in (-1/2,0), where beta=(3+sqrt(5))/2.

For every odd n>=3, the real roots consist exactly of zero (multiplicity 2) and two simple roots in (-1/2,0). For n>=5 the two nonzero magnitudes lie on opposite sides of alpha=1-1/sqrt(2).

We additionally give the asymptotics of all three nonzero real-root branches:
* The near-half root (both parities, the larger magnitude for odd n) has magnitude t_n=1/2-(3/2)^(-n)(1+o(1)).
* The smaller-magnitude odd root has t_n=alpha-[log(2(1+sqrt(2)))/(4sqrt(2))]/n+o(1/n).
* The large even root has magnitude T_n=beta-[log(beta^2/2)/(1-beta^(-2))]/n+o(1/n).

This is a full all-order proof, not an extrapolation from numerical roots.

## 1. Polynomial formula and sign normalization

Write u,v for the common-edge vertices. Every page supplies two new adjacent vertices a_i,b_i with u adjacent to a_i and v adjacent to b_i. If both common vertices are selected, the remaining 2n vertices are arbitrary. If precisely one is selected, at least one of a_i,b_i must be selected on every page. If neither is selected, the same page condition holds and at least one a_i and at least one b_i must occur, excluding the two all-a and all-b selections. This yields the known formula
\[
D(B_n,x)=(1+2x)(x^2+2x)^n+x^2(1+x)^{2n}-2x^n.
\]
There are no dominating singletons: even a common vertex misses one vertex on each page. The common pair dominates, so the zero root has multiplicity exactly two. Positive real arguments give strictly positive values.

For t>0 put
\[
f(t)=(1-t)^2/t=t-2+1/t,\qquad
A_n(t)=(1-2t)(2-t)^n,\qquad B_n(t)=t^2 f(t)^n.
\]
Here B_n(t) denotes the scalar function, not the graph. The normalized polynomial is
\[
D(B_n,-t)/t^n=(-1)^n[A_n(t)-2]+B_n(t). \tag{1}
\]
Since t^n is strictly positive, signs, zeros, and their multiplicities are unchanged away from t=0.

## 2. All t>=1/2 and the far-even root

On [1/2,2], A_n(t)<=0 and 0<=f(t)<=1/2: f decreases up to 1 and increases thereafter, with equal endpoint values 1/2. If n is even, n>=2, then (1) is at most -2+4(1/2)^n<=-1. If n is odd, it is strictly positive since -A_n+2+B_n>=2. Thus there are no roots on this closed interval.

For t>2 define
\[
H_n(t)=t^2 f(t)^n-(2t-1)(t-2)^n.
\]
Equation (1) becomes H_n(t)-2(-1)^n. Since f(t)>t-2>0 and t^2>2t-1, H_n(t)>0. Consequently there are no odd roots for t>2.

For even n>=2, H_n is strictly increasing on (2,infinity). Indeed,
\[
H_n'(t)=2t f^n+n(t^2-1)f^{n-1}-2(t-2)^n-n(2t-1)(t-2)^{n-1}>0,
\]
because f>t-2, t>2, and t^2-1>2t-1. Also H_n(2)=4*2^(-n)<2. At t=beta we have f(beta)=1 and beta-2 in (0,1), and
\[
H_n(\beta)\ge \beta^2-(2\beta-1)(\beta-2)^2
= 2\beta > 2
\]
(the displayed equality follows from beta^2-3beta+1=0). Hence exactly one root T_n is in (2,beta), and the strictly positive derivative makes it simple. (Strict inequality versus 2 suffices; the equality is an exact simplification.) No roots remain for t>=beta.

## 3. Small even root

On 0<t<1/2, both A_n(t)>0 and B_n(t)=(1-t)^(2n)t^(2-n)>0 are strictly decreasing when n>=2; this follows directly by differentiation (for n=2 the latter is (1-t)^4). The normalized even polynomial A_n+B_n-2 tends to a strictly positive limit or positive infinity at zero, and is negative at 1/2. It therefore has exactly one root there with strictly negative derivative, hence simple.

Together with Section 2 this proves the entire even assertion.

## 4. Exactly two small odd roots via Descartes

Let n>=3 be odd. On 0<t<1/2 equation (1) is B_n(t)+2-A_n(t)=0. Substitute the increasing coordinate u=t/(1-t), which bijects this interval onto (0,1). Multiplication by the strictly positive factor u^(n-2)(1+u)^(n+2) produces the polynomial
\[
P_n(u)=1+u^{n-2}\big[2(1+u)^{n+2}-(1-u^2)(2+u)^n\big]. \tag{2}
\]
In particular positive-root multiplicities are preserved under this analytic coordinate change.

Let c_j be the coefficient of u^j in the bracket. For 0<=j<=n, divide c_j by the positive 2^(n-j) binom(n,j). The quotient is
\[
2^{1-n+j}\frac{(n+2)(n+1)}{(n+2-j)(n+1-j)}
-1+\frac{4j(j-1)}{(n-j+2)(n-j+1)}.
\]
The first term strictly increases in the integer index j, and the last is nondecreasing (zero for j=0,1, thereafter increasing). Hence these quotients strictly increase. At j=0 the quotient is negative. At j=n+1,n+2 the bracket coefficients are positive, since the negative term -(2+u)^n contributes nothing at those degrees. Thus, ignoring zero coefficients, the bracket has one sign change, from negative to positive. Since n-2>=1, the constant 1 in (2) is separate, and (2) has exactly two coefficient-sign variations. Descartes' rule gives at most two positive real roots, counting multiplicity.

For existence, (1) tends to positive infinity as t tends to zero, and is strictly positive at 1/2. At n=3, t=1/5 gives the exact normalized value
\[
B_3(1/5)+2-A_3(1/5)=-589/3125<0.
\]
For every odd n>=5, take alpha=1-1/sqrt(2). The equation f(alpha)=2-alpha holds, so
\[
A_n(\alpha)-B_n(\alpha)=(1-2\alpha-\alpha^2)(2-\alpha)^n>2.
\]
For explicit rational comparison, 1-2alpha-alpha^2=2sqrt(2)-5/2>3/10, and 2-alpha=1+1/sqrt(2)>17/10. Their product at exponent 5 exceeds (3/10)(17/10)^5>2, and it increases with n. Thus the normalized value is negative at alpha. The intermediate value theorem supplies a root on either side of the negative point; both lie in (0,1/2). The global Descartes bound of two counted with multiplicity proves that they are the only positive roots of (2) and that each is simple. Section 2 excludes every other negative x, completing the classification.

## 5. Asymptotics

For even n, the small magnitude tends to 1/2: for every fixed t in (0,1/2), A_n(t) tends to infinity, so its unique root is eventually above t. For odd n>=5, at alpha the normalized value is negative. For any fixed t in (0,alpha), f(t)>2-t, so B_n(t) eventually dominates A_n(t), giving positive value and forcing the smaller root above t. For any fixed t in (alpha,1/2), f(t)<2-t, so A_n(t) eventually dominates B_n(t)+2, giving negative value and forcing the larger root above t. Thus the smaller odd root tends to alpha from below, and the larger tends to 1/2 from below.

For the branch tending to 1/2, write epsilon=1/2-t. By (1),
\[
2\epsilon(3/2+\epsilon)^n=2\mp B_n(t),
\]
with minus for even n and plus for odd n. Since t tends to 1/2, f(t) is uniformly bounded below 1 eventually and B_n(t) tends to zero. This equality gives epsilon=O((3/2)^(-n)), so n*epsilon tends to zero and epsilon*(3/2)^n tends to one.

For the odd branch tending to alpha, A_n=B_n+2 and A_n tends to infinity uniformly on a small neighborhood of alpha. Therefore
\[
n\log(f(t)/(2-t))=\log((1-2t)/t^2)+o(1).
\]
The left logarithm vanishes at alpha and has derivative -4sqrt(2) there. The right logarithm tends to log(2(1+sqrt(2))). The mean value theorem gives the stated 1/n expansion.

For even n, the far root T_n is below beta, and for every fixed t in (2,beta), both f(t)<1 and t-2<1; thus H_n(t) tends to zero. The monotonicity of H_n forces T_n to tend to beta from below. At the root,
\[
T_n^2 f(T_n)^n=2+(2T_n-1)(T_n-2)^n=2+o(1),
\]
because T_n-2<=beta-2<1. Hence n log f(T_n)=log(2/T_n^2)+o(1). Since f(beta)=1 and (log f)'(beta)=1-beta^(-2)>0, the claimed expansion follows by the mean value theorem.

## 6. Source fidelity and priority

Rather, *On roots of domination polynomials for friendship and book graphs*, arXiv:2604.08998v2 (May 2, 2026), Section 5 Conjecture 5.4: https://arxiv.org/html/2604.08998v2. The original book-polynomial formula was already known, and Rather proved even-case existence; the complete uniqueness and odd-case proof above are the contribution.

The literal all-n>=1 conjecture had already been refuted at B_1=C4, including a formal Lean proof reported by the Omega Institute's public research ledger: https://the-omega-institute.github.io/trureturing-mdbook/Problems/rather-2026-book-domination-root-conjecture.html (explicitly leaves the amended n>=2 assertion unsettled). We do not claim priority for this boundary counterexample. Our result proves the substantive corrected assertion for every n>=2 and quantitative asymptotics, giving the full finite-n real-root classification requested in the author's discussion. **Priority correction, 2026-11-30:** Cinna Davis, *Rather’s book domination-root conjecture*, Solved Conjectures, published November 26, 2026, https://itsdavis.com/solved-conjectures/docs/research-results/rather-book-domination-roots/ proves exactly the corrected all-order classification. Davis uses strict convexity in the odd case, rather than the Descartes sign-variation argument given here. Scott Schubr, *The Largest Domination Roots of Friendship and Book Graphs*, November 29, 2026, https://research.luminaryoddities.org/the-largest-domination-roots-of-friendship-and-book-graphs/v/1/files/Friendship_and_Book_Roots.pdf, Proposition 3, gives the same three first-order real branch asymptotics, and cites Davis for the classification. Both sources precede this run. Preserve this independent elementary Descartes proof as supporting material only; neither the literal conjecture, corrected assertion, nor the asymptotics are a new original-problem count. The sharp complex maximum-modulus asymptotics for friendship and book graphs, contemplated in this run, are also already given by Schubr's Theorem 1 and Proposition 2.
