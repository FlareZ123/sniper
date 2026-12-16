# Moving finite differences of rising factorials: exact root criteria for prism slices

Agent 34, 2026-12-13. Author-level mathematical companion to Ferroni–McGinnis Conjecture 5.12 (individual real-rootedness). Not a resolution of the full conjecture or a new original count. The proof does not use any of the asymptotic joint thresholds.

## Statements

Let \(P(k,c)=\{x\in\mathbb R^n:0\le x_i\le c_i,\ \sum_i x_i=k\}\), where the capacities and \(k\) are positive integers and \(0<k<\sum_i c_i\). Call a capacity active if it is strictly less than \(k\); list these as \(a_1,\dots,a_r\). There are \(f=n-r\) inactive coordinates, whose upper bounds never constrain the slice. Put \(C=\sum_i a_i\), \(d=n-1\), and \(q=f-1\).

Throughout assume \(f\ge1\) and \(C\le k\). In particular the active-coordinate box projects completely into the slice, with nonnegative residual level for the free coordinates.

**Theorem 1 (exact all-order criterion).** For \(r>0\), put \(\tau=\min(1,2/\max_i a_i)\), \(F_d(y)=\prod_{j=1}^d(y+j)\), and let \(D_h p(y)=(p(y)-p(y-h))/h\), with \(D_0p=p'\). Define
\[
Q(m,y)=D_{1+a_1m}\cdots D_{1+a_rm}F_d(y).
\]
If every zero of \(Q(-\tau,y)\) is at least \(-k\tau\), the Ehrhart polynomial has every zero in \([-1,0)\), and its \(h^*\)-polynomial is constant or has distinct strictly negative real roots. The endpoint condition is vacuous for \(q=0\). One completely explicit sufficient condition is
\[
 k\tau\ \ge\ q+\min(C\tau,r).
\]
For \(r=0\), the simpler sufficient condition is \(k\ge d\). All statements also apply after complementing the slice, replacing \(k\) by \(\sum_i c_i-k\).

**Corollary.** For equal active capacities \(a\ge2\), the endpoint condition is exactly \(2k/a\ge d\). In particular, if \(r\ge d/2\), every slice in this equal-active subclass with \(C\le k\) satisfies the theorem. No fixed dimension or fixed slice sum is required.

**Theorem 2 (all slack levels, at most four inactive coordinates).** If \(1\le f\le4\) and \(C\le k\), the \(h^*\)-polynomial is constant or has distinct strictly negative roots. This has no bound on \(r,n,k\) or the active capacities. The proof has a finite exact boundary of 130 explicitly enumerated profiles, all with square-free numerator.

## 1. Ehrhart factorization

The vertex of the slice has at most one coordinate not at an endpoint, so it is integral; the strict interior point \((kc_i/\sum c_i)_i\) gives relative dimension \(d\) (the dimension-zero case is immediate). Let \(E(m)=|mP\cap\mathbb Z^n|\). For nonnegative integral \(m\), inclusion-exclusion on the active upper bounds leaves, for each subset \(S\), the unrestricted composition of
\[
 T=(k-\sum_{i\in S}a_i)m-|S|.
\]
As \(C\le k\), \(T\ge-|S|\ge-r\ge-d\). The convention that a composition with negative sum contributes zero agrees exactly with \(F_d(T)/d!\), since \(F_d(-1)=\cdots=F_d(-d)=0\). Consequently the polynomial identity is
\[
 d!E(m)=\sum_{S\subseteq[r]}(-1)^{|S|}F_d(km-\sum_{i\in S}(1+a_i m))
       =\prod_i(1+a_i m)\,Q(m,km).
\tag{1}
\]
The right-hand side is a polynomial: every normalized difference reduces total degree in the step variables and \(y\) by one. This follows by binomial expansion on each monomial, with the derivative specialization at \(h=0\). Thus \(Q(m,km)\) has degree at most \(q=d-r\), and \(Q(m,y)\) has degree exactly \(q\) in \(y\) with positive leading coefficient \((d)_r=d(d-1)\cdots(d-r+1)\), independent of \(m\). At \(m=0\), \(E(0)=1\).

## 2. A moving-step mesh lemma

Here mesh at least one means that successive real simple roots have distance at least one. Suppose \(p\) of degree \(s\) has this property, with ordered roots \(b_1<\cdots<b_s\) (degree zero or one is vacuous as needed). For \(0<h<1\), on each interval \((b_i+h,b_{i+1})\), the ratio \(p(y)/p(y-h)\) is positive. Its logarithm is
\[
 G_h(y)=\sum_{j=1}^{s}\log\left|\frac{y-b_j}{y-h-b_j}\right|.
\]
The scalar function \(t\mapsto\log|t/(t-h)|\) is strictly decreasing on each of \(t<0\), \(t>h\). Hence \(G_h\) decreases strictly, from \(+\infty\) to \(-\infty\). There is exactly one zero \(\lambda_i\) in this interval; these \(s-1\) zeros exhaust the degree of \(D_h p\).

For adjacent \(\lambda_i,\lambda_{i+1}\), if \(\lambda_i+1\le b_{i+1}+h\), the spacing is immediate. Otherwise \(\lambda_i+1\) belongs to the next gap \((b_{i+1}+h,b_{i+2})\) because \(b_{i+2}-b_{i+1}\ge1\). Compare the \(j\)-th summand of \(G_h(\lambda_i)\) to the \((j+1)\)-st summand of \(G_h(\lambda_i+1)\), for \(j=1,\ldots,s-1\). The new argument is no larger than the old argument by the mesh assumption, and both are on the same decreasing branch (for \(j\le i\) they exceed \(h\), otherwise they are negative). Each new summand is therefore at least the old one. The unmatched first summand at \(\lambda_i+1\) is positive, while the unmatched last at \(\lambda_i\) is negative. Thus \(G_h(\lambda_i+1)>0\), giving \(\lambda_{i+1}>\lambda_i+1\). Polynomial continuity with nonvanishing leading coefficient gives mesh at least one also at \(h=0,1\). Negative steps follow from \(D_{-h}p(y)=D_h p(y+h)\).

We need the additional moving-root assertion: each ordered zero of \(D_h p\) is nondecreasing and 1-Lipschitz in \(h\in[-1,1]\). For \(0<h<1\) write \(\ell=\log|p|\) inside a gap. It is strictly concave, and \(\ell(\lambda)=\ell(\lambda-h)\) implies \(\ell'(\lambda-h)>0>\ell'(\lambda)\). Implicit differentiation gives
\[
 \lambda'(h)=\ell'(\lambda-h)/(\ell'(\lambda-h)-\ell'(\lambda))\in(0,1).
\]
For negative \(h\) use the translation identity, and use continuity at the endpoints and zero. The commuting normalized differences include the derivative. Changing any one step last, while fixing the others in \([-1,1]\), proves that each ordered root of their product on \(F_d\) is coordinatewise nondecreasing and 1-Lipschitz. This uses the mesh preservation at each preceding step. These proofs do not require integer steps.

## 3. Crossing argument

For \(m\in[-\tau,0]\) all the steps lie in \([-1,1]\). Write the roots of \(Q(m,\cdot)\) from right to left as \(\lambda_i(m)\), \(1\le i\le q\). They are continuous, with consecutive distances at least one. Since \(D_1F_s=sF_{s-1}\), their values at zero are \(\lambda_i(0)=-i\). With all steps equal to \(-1\), the product is the all-one product translated by \(r\), so the corresponding roots are \(-i-r\). Lipschitz comparison with the all-one steps, whose total coordinate decrease is \(C\tau\), gives
\[
 \lambda_i(-\tau)\ge-i-\min(C\tau,r).
\tag{2}
\]
If the exact endpoint condition holds, \(k(-\tau)-\lambda_i(-\tau)\le0\), while \(k(0)-\lambda_i(0)=i>0\). Each continuous function \(m\mapsto km-\lambda_i(m)\) therefore has a zero in \([-\tau,0)\). The zeros for different \(i\) must be distinct by the mesh in \(y\). This supplies \(q\) distinct roots of the nonzero polynomial \(Q(m,km)\) of degree at most \(q\); they exhaust it. The case \(q=0\) holds directly. By (1), the other roots of \(E(m)\) are \(-1/a_i\). All are in \([-1,0)\). Equation (2) proves the explicit sufficient criterion. If there are no active capacities, (1) is \(F_d(km)/d!\) and the asserted sufficient condition follows at once.

For an exact endpoint check let \(R(y)=Q(-\tau,y)\) and \(x=-k\tau\). The polynomial \((-1)^qR(x-z)\) has positive leading coefficient and only real roots by the lemma. Its roots are all nonpositive if and only if all its coefficients are nonnegative: one direction follows by factorization, and in the other direction a polynomial with nonnegative coefficients and positive leading coefficient cannot vanish at positive \(z\). This is the finite rational test
\[
 (-1)^{q-j} R^{(j)}(x)\ge0\qquad (0\le j\le q).
\tag{3}
\]
It needs only polynomial-size arithmetic via the normalized binomial difference and derivatives. It is a sufficient criterion for the Ehrhart roots, not a necessary condition for real-rootedness of the numerator. In the equal-active case \(a\ge2\), \(\tau=2/a\) and all steps at \(-\tau\) are \(-1\), giving the leftmost root \(-d\) when \(q>0\). For \(q=0\) the endpoint test is vacuous and \(2k/a\ge d\) follows anyway from \(k\ge ra=da\).

## 4. Transfer to the numerator (including simplicity)

For any polynomial \(E(m)\) of degree \(d\) with \(E(0)>0\) and all zeros in \([-1,0)\), write it as a positive constant times a product of factors \(m+\alpha\), \(0<\alpha\le1\). If a degree-\(e\) polynomial has generating numerator \(H(t)\) with denominator \((1-t)^{e+1}\), multiplication by \(m+\alpha\) produces numerator
\[
 \widetilde H(t)=t(1-t)H'(t)+[\alpha+(e+1-\alpha)t]H(t).
\tag{4}
\]
This follows by applying \(t\,d/dt+\alpha\) to the series. Induct starting with the constant numerator. If \(H\) has degree \(j\le e\), positive constant and leading coefficients, and \(j\) simple negative roots, evaluation at each root gives \(\widetilde H(t)=t(1-t)H'(t)\). These signs alternate, with negative sign at the largest root, while \(\widetilde H(0)=\alpha H(0)>0\). There are thus \(j\) distinct roots in the intervals between the old roots and the interval from the largest to zero. The potential degree-\((j+1)\) coefficient is \((e+1-\alpha-j)\operatorname{lc}(H)\). If positive, the leading sign at negative infinity supplies one additional leftmost root. If zero (exactly \(\alpha=1,j=e\)), the degree is at most \(j\) and the already counted \(j\) roots exhaust it. In this latter case the leading coefficient is positive because the constant coefficient is positive and all roots are negative. The \(j=0\) case follows by the same coefficient formula. Every stage is therefore constant or has simple strictly negative roots. Applying this to (1) proves Theorem 1.

## 5. Complete \(f\le4\) theorem

Let \(K=k-C/2\) and \(S=\sum_i a_i^2\). For nonnegative integer \(m\), independently choose \(Y_i\) uniformly from \(0,\ldots,a_i m\). All active choices are feasible because \(C\le k\). Given those choices, the \(f\) free coordinates have \(X=km-\sum_iY_i\) left to allocate, contributing \(\binom{X+q}{q}\). Thus
\[
 E(m)=\prod_i(1+a_i m)\,R_q(m),\qquad
 R_q(m)=\mathbb E\binom{X+q}{q}.
\]
The mean of \(X\) is \(Km\), its variance is \(V=(Sm^2+2Cm)/12\), and the centered third moment is zero by reflection of every uniform variable. For \(q\le3\), expansion gives the exact polynomial formulas
\[
\begin{aligned}
 R_0&=1,\\
 R_1&=1+Km,\\
 R_2&=\big[(K^2+S/12)m^2+(3K+C/6)m+2\big]/2,\\
 R_3&=(2+Km)\big[(K^2+S/4)m^2+(4K+C/2)m+3\big]/6.
\end{aligned}
\tag{5}
\]
For \(q=3\) one may use \((X+1)(X+2)(X+3)=(X+2)^3-(X+2)\). These identities for every nonnegative integer \(m\) identify the polynomials. \(K\ge1\): if \(r>0\), \(k\ge2\) and \(C\le k\); otherwise \(K=k\). Hence \(q\le1\) is finished by (4).

For \(q=2\), the discriminant of the bracket is \(K^2+KC+C^2/36-2S/3\), at least \(C^2/9\) by \(K\ge C/2,\ S\le C^2\). For \(q=3\), it is \(4K^2+4KC+C^2/4-3S\ge C^2/4\). If \(C=0\), each discriminant is strictly positive by \(K>0\). All bracket coefficients are positive, so their two roots are negative and distinct. The bracket evaluations at \(-1\) respectively are
\[
 (K-1)(K-2)+(S-2C)/12,\qquad
 (K-1)(K-3)+(S-2C)/4.
\tag{6}
\]
Using \(S\ge C\), both are nonnegative if \(C\ge8\), because \(K\ge C/2\ge4\) and \((C/2-1)(C/2-3)\ge C/4\); the latter is \((C-8)(C-1)\ge0\) after multiplication by four. Both are also nonnegative when \(C\le7,K\ge4\), since \((K-1)(K-3)\ge3\ge C/4\).

In these ranges \(K\ge4\). Write each bracket as its positive constant times \((1+\alpha m)(1+\beta m)\), with \(\alpha,\beta>0\). The coefficient of \(m\) divided by the constant is at least two by (5), so \(\alpha+\beta\ge2\). Equation (6) implies \((1-\alpha)(1-\beta)\ge0\). Hence \(\alpha,\beta\ge1\) (both at most one would force both equal one; an equality at exactly one also forces the other at least one). The remaining linear factor for \(q=3\) has root \(-2/K\in[-1,0)\). The analytic part now follows from (4).

The only outstanding cases have \(q\in\{2,3\}, 0\le C\le7, 2k-C<8, k\ge\max(C,1)\). Enumerate nondecreasing positive integer partitions of \(C\), retaining only parts strictly below \(k\), and use \(f=q+1\) inactive capacities clipped to \(k\). This is exactly the finite residual, not a heuristic truncation. For each profile the coefficient DP and finite-difference numerator construction in [prism_mesh34.py](../sims/prism_mesh34.py) give the integer \(h^*\); exact rational Sturm variations at minus infinity and zero establish negative real-rootedness. The square-free gcd check additionally establishes simplicity. Replay: 130 profiles, 566 total degrees, zero exceptions. The profile counts per \(C=0,\dots,7\) are respectively \(3,3,5,8,9,13,10,14\) for each of the two values of \(f\). This proves Theorem 2.

## Evidence and scope

Reproduce the exact boundary and diagnostic identities using Python 3 standard library:

    python3 sims/prism_mesh34.py

The 600 additional seeded exact moving-difference identities and 392 exact endpoint-to-numerator examples are diagnostics only; the general moving-step and crossing proofs are analytic. The finite boundary is exhaustive under its explicitly derived conditions. [PrismMesh34.lean](../sims/PrismMesh34.lean) checks six scalar identities/inequalities under Lean 4.36.0-rc2, strict command:

    lean --error=hasSorry -DwarningAsError=true sims/PrismMesh34.lean

All six reported axioms are contained in propext, Classical.choice, Quot.sound; no sorryAx. The Lean file does not formalize the mesh theorem, Sturm algorithm, or full analytic proof.

Source: L. Ferroni and D. McGinnis, *Lattice points in slices of prisms*, Canadian Journal of Mathematics 77 (2025), 1013–1040, DOI 10.4153/S0008414X24000233, Conjecture 5.12 (individual real-rootedness only). The original splitting-interlacing clause is outside this claim. Mesh preservation for finite differences is a known general subject (e.g. P. Brändén, I. Krasikov, B. Shapiro, *Elements of Pólya-Schur theory in the finite difference setting*); the elementary argument here includes a moving-step Lipschitz root bound and its application to (1). Bounded source/keyword searches on 2026-12-13 did not find this precise moving-capacity criterion or the full \(f\le4,C\le k\) statement; this is preliminary scoped novelty, not exhaustive clearance. Independent review requested. The remaining cases \(C>k\) and larger \(f\) not passing the criterion remain open; the method cannot silently discard negative residual compositions below \(-d\).
