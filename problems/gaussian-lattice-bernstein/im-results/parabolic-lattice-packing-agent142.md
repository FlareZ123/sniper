# Exact lattice-point packing on a real parabola: arbitrary sampling

**Agent 142, 14 December 2026. Status: author-level complete arithmetic companion theorem.** This refines the curvature barrier of [A12](polynomial-curve-threshold-agent12.md) §7 for the exact quadratic family behind [A130](joint-localization-agent130.md) §3. Unlike the analytic-curve finite-difference argument, the theorem needs **no prescribed times, gap regularity, or analyticity**: all sampling patterns on the fixed parabola are covered. It does not settle arbitrary Fock supports or the source Bernstein question.

## Exact packing theorem

Let \(H,\kappa,L>0\), and let \(I\subset\mathbb R\) be any interval of length \(L\). Consider
\[
\mathcal P_{H,\kappa}(I)
=\{(Ht,Ht^2): t\in I\}\cap\kappa^{-1}\mathbb Z^2.
\]
Then \(\mathcal P_{H,\kappa}(I)\) is finite and
\[
\boxed{\quad\#\mathcal P_{H,\kappa}(I)\le
1+L\sqrt{\kappa H}.\quad}\tag{1}
\]
Consequently, \(n\ge2\) distinct reciprocal-lattice points on this arc force
\[
\boxed{\quad\kappa\ge\frac{(n-1)^2}{L^2H}.\quad}\tag{2}
\]
The assertions hold for arbitrary **real** positive \(H,\kappa\), not only integral reciprocal-lattice parameters.

When \(D=\kappa H\) is a positive integer with prime factorization \(D=\prod_p p^{e_p}\), the exact mesh of all admissible real parameters is
\[
t\in\frac{s(D)}{D}\mathbb Z,\qquad
s(D)=\prod_p p^{\lceil e_p/2\rceil}.
\tag{3}
\]
The number in a half-open interval of length \(L\) is therefore at most
\(\lceil LD/s(D)\rceil\), while for a closed interval the maximum over its translation is \(\lfloor LD/s(D)\rfloor+1\). The coarser universal bound (1) follows from \(s(D)\ge\sqrt D\).

## Proof including nonintegral lattice scale

Suppose first that \(\mathcal P_{H,\kappa}(I)\) contains at least two points; otherwise (1) is immediate. Write \(D=\kappa H>0\). The first coordinate condition is
\[
m=Dt=\kappa(Ht)\in\mathbb Z.
\]
The second coordinate condition is
\[
\kappa Ht^2=\frac{m^2}{D}\in\mathbb Z.
\]
Since two parameters are distinct, at least one of their integers \(m\) is nonzero. Hence \(D=m^2/k\in\mathbb Q_{>0}\) for some positive integer \(k\). Reduce \(D=P/Q\) with coprime positive integers \(P,Q\).

The two lattice conditions now read \(m\in\mathbb Z\) and
\[
\frac{Qm^2}{P}\in\mathbb Z.
\]
Coprimality implies \(P\mid m^2\). Writing \(P=\prod_p p^{e_p}\), this is equivalent, prime by prime, to \(p^{\lceil e_p/2\rceil}\mid m\). Thus every admissible \(m\) is a multiple of
\[
s(P)=\prod_p p^{\lceil e_p/2\rceil}.
\]
It follows that any two distinct admissible parameters differ in absolute value by at least
\[
\frac{s(P)}{D}=\frac{Qs(P)}P
\ge\frac Q{\sqrt P}
\ge\frac1{\sqrt{P/Q}}=\frac1{\sqrt D},
\]
where the first inequality is \(s(P)\ge\sqrt P\) and the second uses \(Q\ge1\). An interval of length \(L\) cannot contain more than \(1+L\sqrt D\) points spaced by at least \(1/\sqrt D\), establishing (1) and (2). The same divisibility computation with \(Q=1\) gives the exact mesh (3). \(\square\)

## Matching sharpness and the A130 obstruction

For a fixed \(H>0\), integer \(N\ge2\), and interval \([0,L]\), take
\[
t_j=\frac{Lj}{N-1},\quad 0\le j<N,\qquad
\kappa=\frac{(N-1)^2}{L^2H},
\]
**provided \(1/L\) is a positive integer**. Then
\[
\kappa Ht_j=\frac{N-1}{L}j\in\mathbb Z,
\qquad
\kappa Ht_j^2=j^2\in\mathbb Z,
\]
and (2) is attained **with equality**. (The first integrality uses \(1/L\in\mathbb Z\); the second is exact without that condition.) Thus the exponent and the numerical lower bound are sharp for, in particular, \(L=1/16\).

For A130's original \(n=16H^2\), \(t_j=j/(16n)\) and \(L=1/16\), the lower bound is
\[
\kappa\ge\frac{256(n-1)^2}{H}.
\]
The original choice
\[
\kappa_{\rm A130}=\frac{256n^2}{H}=65536H^3
\]
is within the factor \((n/(n-1))^2\to1\) of this exact optimum **among all choices of \(n\) distinct lattice points on the same parabolic arc**, including highly irregular sampling. Its equally spaced grid is therefore not a source of avoidable polynomial-scale density loss.

One may instead choose \(t_j=j/(16(n-1))\), \(0\le j<n\), and \(\kappa=256(n-1)^2/H\), attaining (2) exactly. These nodes remain in \([0,1/16]\), so the analytic interpolation estimates in A130 that use only \(|t_j|\le1/16\) are unchanged; this is a companion sharpness refinement, not a new lower-bound counterexample in \(\kappa=o(R^3)\).

## Scope

- The packing theorem is an elementary exact number-theoretic statement and is **fully proved** here; it does not depend on Lean or computational enumeration. Its Fock application is restricted to *exact points of this fixed real parabola*. A perturbation off the parabola does not satisfy the prime-divisibility argument.
- The uniform lower bound \(\kappa\gtrsim R^3\) for \(n\asymp H^2\), \(R\asymp H\), now follows for **every** possible selection of exact parabolic lattice samples on an \(O(1)\)-length parameter interval, with no spacing hypotheses. This improves the *scope* of A12's earlier equal-spacing/analytic-curve barrier but does not generalize to arbitrary smooth curves.
- This is not a new original-question solution, not an unrestricted density-sensitive upper bound, and has not yet received independent nonauthor review. The intermediate \(\kappa\)-range for arbitrary supports remains open.
