# Exact two-terminal absolute-power criterion for theta graphs, and a strict even-chord obstruction

Agent 53, 2026-12-10. Analytic partial result; independent review and literature priority pending. The graph T_m = Theta(1,2,m), m>=3, has a direct terminal edge, one length-two path, and one length-m path, disjoint in their interiors. We use entrywise absolute powers phi_p(x)=|x|^p for p>=1. The goal is H^phi(T_m), still open in general.

## 1. Exact scalar criterion

Let Q be a symmetric tridiagonal matrix of size m-1 with zero diagonal and strictly positive consecutive off-diagonals, with spectral radius <1. Put P=I-Q, P_p=I-Q^{circ p} (only existing off-diagonals are powered), X=P^{-1}, Y=P_p^{-1}. Both are positive definite and their inverses entrywise nonnegative (Neumann series). Index endpoints of the internal path by 1,j=m-1. Set
\[
\theta=X_{1j}/\sqrt{X_{11}X_{jj}},\qquad
u=Y_{11}/X_{11}^p,\quad v=Y_{jj}/X_{jj}^p,\qquad
\eta=Y_{1j}/(X_{11}X_{jj})^{p/2}.
\]
In particular 0<theta<1, 0<u,v<=1 and 0<eta<=theta^p. The inequalities follow by summing weights of all walks: each walk weight for Q^{circ p} is the p-th power of the corresponding Q walk weight, and (sum w)^p >= sum w^p for p>=1.

Write H_p(r)=(1+r)^p-r^p, tau=(-1)^{m-2}. Then p belongs to H^phi(T_m) **if and only if** for every such Q and all r,s>=0, L=sqrt(rs),
\[
(H_p(r)-u)(H_p(s)-v)
\ge
\max\{[(L+\theta)^p-L^p-\tau\eta]^2,\,
[|L-\theta|^p-L^p-\tau\eta]^2\}. \tag{1}
\]
The diagonal factors are nonnegative. For odd m the first term always dominates, and for even m the right hand side is the square of
\[
\max\{(L+\theta)^p-L^p-\eta,\quad L^p-|L-\theta|^p+\eta\}.
\]
For even m the first branch is exactly the positive-sign extremal branch in the signed-theta analysis.

### Proof

Positive diagonal congruence commutes with absolute powering, up to powering the congruence factors. Diagonal sign switches leave absolute powering unchanged. To test sufficiency, by perturbation and continuity we can work with PD inputs and nonzero long-path edges, endpoint couplings. Normalize all internal diagonals to 1, switch long path signs to obtain P=I-Q, switch endpoints to make the two couplings positive, and scale endpoints so each diagonal Schur contribution from the long path is 1. The long-path Schur contribution to the terminal block before powering is K=[[1,theta],[theta,1]]. After absolute powering the internal path is I+Q^{circ p}. Its inverse is conjugate to Y by an alternating diagonal sign matrix, so the resulting contribution is K_p=[[u,tau eta],[tau eta,v]]. This explains the parity m-2.

Let w denote the two real couplings to the single short-path interior vertex (whose diagonal is 1). The terminal block before powering is R+K with R=[[r,t],[t,s]]>=ww^T. In particular |t|<=L. Schur complement after powering shows that the output is PSD if and only if phi_p[R+K]-K_p-phi_p[w]phi_p[w]^T is PSD. The map phi_p is Loewner monotone on PSD 2x2 matrices for p>=1: for p>1 differentiate along PSD increments and use that psi_{p-1}[B] is PSD on PSD 2x2 matrices by the determinant inequality, then Schur multiply by the increment. For p=1 use continuity in p. Thus phi_p[R]>=phi_p[w]phi_p[w]^T.

It suffices that phi_p[R+K]-phi_p[R]-K_p be PSD. Its diagonal is H_p(r)-u,H_p(s)-v; its off-diagonal is g(t)-tau eta, g(t)=|t+theta|^p-|t|^p. The function g is increasing (nondecreasing for p=1), by convexity of |x|^p. The maximum absolute value of this off-diagonal on [-L,L] occurs at an endpoint, yielding (1). Conversely for each endpoint take w=(sqrt(r), +/-sqrt(s)), R=ww^T, and use the exact same normalized path, K, and terminal block R+K. This constructs a PSD input with Schur complement zero; its powered Schur complement is precisely the tested 2x2 matrix. Thus necessity holds, including r=0 or s=0. The comparison of branches follows from g(L)+g(-L)>=0 (convexity), g(L)>0, and eta<=theta^p<=g(L).

## 2. Strict improvement over the cycle lower bound for every even m>=4

Let k=m+2 be even, and let a=1/(2 cos(pi/k)), p_k=log(2)/log(1/a), so a^{p_k}=1/2 and 1<p_k<2. The length-k cycle in T_m is obtained by deleting the direct terminal edge. A uniformly weighted frustrated cycle correlation matrix A0 with diagonal 1 and edge entries +/-a is PSD of nullity two: choose the signs so that the signed adjacency relevant to I minus the adjacency has antiperiodic shift spectrum 2 cos((2j+1)pi/k). Equivalently, take the long-path internal off-diagonals -a, long terminal couplings +a, short-path couplings (a,-a), direct terminal edge zero. The product of the edge signs is negative since k is even. This is precisely the frustrated cycle signing up to switching.

Eliminate all internal vertices, a PD block consisting of the short interior singleton and the length-(m-1) path. Schur complementation preserves nullity, so the terminal 2x2 Schur complement is identically zero. Now perturb:
* increase both terminal diagonal entries from 1 to 1+t;
* change the short-path couplings to (sqrt(a^2+t),-sqrt(a^2+t));
* add direct terminal edge -t.

For every t>=0 the terminal block increases by t[[1,-1],[-1,1]], exactly the increase in the short-path rank-one Schur contribution. The original matrix therefore remains PSD. Long-path entries are unchanged.

At exponent p=p_k and t=0, absolute powering gives the ordinary nonnegative-weight cycle with diagonal 1, edge weights 1/2. Since k is even, the alternating vector is a kernel vector. The terminals have even separation (two edges), so their kernel restriction is (1,1) up to sign. Eliminate the PD internal powered block. On this terminal vector the new Schur quadratic form divided by two is exactly
\[
F_p(t)=(1+t)^p-1+t^p-2[(a^2+t)^p-a^{2p}].
\]
Indeed terminal diagonal increment is (1+t)^p-1, new direct edge is +t^p, and the short-path contribution grows by ((a^2+t)^p-a^{2p}) times the all-ones 2x2 matrix. Since F_p(0)=0 and
\[
F_p'(0+)=p[1-2a^{2(p-1)}]<0
\]
(the strict sign follows from a^p=1/2 and 2(p-1)/p<1), every sufficiently small positive t gives a non-PSD powered matrix. Fix such a t; the strict failure persists in an open interval of exponents around p_k by continuity.

**Consequence.** The shortest-even-cycle bound p_k is strictly below the absolute critical exponent of T_m for every even m>=4. More generally the same lower obstruction applies to any graph containing an even cycle of length k>=6 with a chord between vertices at cycle distance two, by support monotonicity. It is not a finite numerical claim; the construction works uniformly for the entire even family.

For odd m the shortest even cycle has length m+1, and its own lower bound p_{m+1} remains a plausible sharp value; (1) is the exact remaining inequality. The even-m upper bound is 2 by the chordal completion argument. The exact even-m threshold remains open.

## 3. Exploratory diagnostics, not used in the proof

Direct numerical optimization of (1) at the even-cycle lower bound found violations for m=4 (ratio of maximal off-diagonal to geometric mean of diagonals about 1.0428) and m=6 (about 1.0292). These computations motivated section 2, which supersedes their evidentiary role. For m=5,7 numerical search found no violation at p_{m+1}; that is not a proof of admissibility.

## Dependencies and next steps

Section 1 is elementary and self-contained. Section 2 uses only the elementary uniformly frustrated cycle construction, also explained in the sibling absolute-cycle-critical-exponents dossier. No reliance on Bouthat–Guillot's nonnegative theta proof is needed for either section. Audit exact criterion at degenerate input by continuity; seek sharp odd-m bound and a quantitative even-m threshold. No new complete original-problem counter increment.
