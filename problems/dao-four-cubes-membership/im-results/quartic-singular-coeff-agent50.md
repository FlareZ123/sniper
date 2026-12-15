# Septic cube syzygies with singular quartic coefficients

**Author-level conditional theorem, 2026-12-15.** Let \(A_i\) be nonzero homogeneous septics and \(L_i\) homogeneous quartics over an algebraically closed characteristic-zero field. Assume the weighted forms \(F_i=L_iA_i^3\) have no common projective zero and satisfy \(\sum_i F_i=0\). Then neither of the following coefficient configurations is possible:

1. All pairwise intersections of coefficient curves are transverse (at smooth points of both), allowing arbitrary individual coefficient singularities away from pair intersections.
2. All pairwise intersections occur at smooth points with contact order at most two, and each individual coefficient curve has only ordinary nodes or ordinary cusps (or is smooth).

Together these extend [the transverse theorem](quartic-transverse-kummer-agent50.md) and [the smooth ordinary-tangency theorem](quartic-ordinary-tangency-agent50.md). The proof does not exclude higher pair contact orders, singularities shared between coefficient curves, or all types of singular coefficient curves in the tangential case. It retains the weighted-basepoint-free hypothesis.

## 1. Simple-line bound for singular quartics

The Kummer and pair-sum arguments of the two preceding manuscripts show that the coefficient quartics are reduced and pairwise coprime, the degree-27 Kummer cover \(X\) has maximal branch degree 16, and simple pair-sum factors are lines or rational cubics. Their simple lifts are smooth rational (-25)-curves on \(X\) avoiding every singularity of \(X\). These conclusions use neither smoothness of the coefficients nor transversality. As shown in §1 of the ordinary-tangency manuscript, the cover is singular over each singular point of a coefficient divisor, so every simple line avoids each such point. Also the restriction to any simple line has a triple zero on each quartic coefficient. It cannot be a component of any coefficient because the weighted coordinate and pair-sum pullbacks have no common prime.

Thus the triple zero is at a smooth flex point of an individual irreducible component of the coefficient. It cannot occur on a line component: two distinct lines meet transversely, and a crossing of components is a singular point of the reduced quartic. It must occur on a nonlinear component.

For an irreducible nonlinear component of degree \(c\), let \(B\) be its normalization, of genus \(g\). The three coordinate sections give a basepoint-free three-dimensional linear series in a line bundle of degree \(c\) on \(B\). Its Wronskian is a section of the cube of that line bundle tensored with \(K_B^3\), of degree \(3(c+2g-2)\). Indeed in a local parameter and frame take the determinant of the three section functions and their first and second derivatives; the frame/parameter transformations give the indicated line bundle. The determinant is not identically zero in characteristic zero (the three sections are linearly independent). At a smooth point with line contact at least three, its vanishing order is at least one, as seen by choosing the tangent line section of order at least three, another of order one, and a third of order zero. Distinct simple lines give distinct such points on a fixed coefficient, since a smooth point has a unique tangent line. This bounds the number of simple lines by the sum of \(3(c+2g-2)\) over the nonlinear components of the coefficient.

In particular:
* An irreducible singular quartic has \(g\le2\), so the bound is at most 18.
* A reducible reduced quartic has nonlinear components of degree at most three. A cubic has genus at most one, giving bound 9, and a conic has bound zero. Thus the total bound is at most 9.
* A smooth quartic has bound 24 as before.

If even one coefficient is singular, the total number \(l=\sum_s l_s\) of simple lines across the three pair partitions is therefore at most 18, since distinct partitions have no common factors.

## 2. Arbitrary singularities with transverse pair intersections

If a coefficient is smooth, this case was already excluded by the transverse theorem. Otherwise use the improved bound \(l\le18\). The slack calculation in §§3–4 of that theorem uses smoothness only at the pairwise intersections (the separate global smooth-quartic flex estimate was its only other use). In particular for each partition its repeated excess \(d_s\), simple line count \(l_s\), and slack \(w_s=l_s+2d_s-16\) satisfy:
\[
 w_s\ge0,\quad d_s>0\Longrightarrow w_s\ge2,\quad d_s=0\Longrightarrow l_s\ge16.
\]
These premises apply unchanged to the present singular quartics: the paired pencil is smooth and transverse to the coefficient curves at their transverse basepoints, and the normalization ratios require no other smoothness. The Jacobian budget still gives \(\sum_s d_s\le16\). Since \(l\le18\), at most one \(d_s\) is zero. At least two positive \(d_s\) force \(\sum_s w_s\ge4\). But
\[
 \sum_s w_s=l+2\sum_s d_s-48\le18+32-48=2,
\]
a contradiction. This proves part 1.

## 3. Nodal and cuspidal coefficients with ordinary pair tangencies

Now all intersections between different coefficient curves are transverse or ordinary tangencies at smooth points, and each coefficient has only nodes and cusps. The all-smooth case is the preceding ordinary-tangency theorem; assume at least one singularity. Write \(n,c\) for the total numbers of nodes and cusps on the four reduced coefficient curves and \(t\) for the total ordinary pair tangencies. Thus \(n+c\ge1\). These own singularities are disjoint from all pair intersections.

The normalization formula for Euler characteristics gives \(e(L_i)=-4+n_i+2c_i\), valid also for reducible quartics: a reduced plane quartic has arithmetic genus 3, and normalizing at a node or cusp raises the sum of component Euler characteristics by twice its delta invariant and changes the number of branches identified by one at a node and zero at a cusp.

Using the same strata and covering degrees \(27,9,3\) as in §2 of the ordinary-tangency manuscript gives
\[
 e(X)=1521-12t-18n-36c.
\]
Indeed each extra unit of coefficient Euler characteristic reduces the Euler characteristic of its complement by one, so changes \(e(X)\) by \(-27+9=-18\).

At a node the local cover is \(z^3=xy\), type \(A_2\) of quotient order 3, with nine points above the node; at a cusp it is \(z^3=y^2-x^3\), type \(D_4\) of quotient order 8, again with nine points above the cusp. At a pair tangency it is the earlier \(D_4\) with three points above each tangency. All these are canonical quotient singularities. The orbifold correction therefore gives
\[
 e_{\rm orb}(X)=1521-\frac{117}{8}t-24n-\frac{351}{8}c.
\]
The canonical square remains 1587. The same six-skew-Fermat-line contraction is valid, because all simple (-25)-curves avoid all these singularities. For \(\sigma_s\) the simple degrees and \(m=3(\sigma_{(1)}+\sigma_{(2)})\) for the two largest, the contracted surface has nef canonical divisor and quotient singularities as before. Orbifold BMY gives the strengthened necessary inequality
\[
 \boxed{\frac{676}{25}m+\frac{351}{8}t+72n+\frac{1053}{8}c\le2976.}\tag{1}
\]
In particular its last two terms sum to at least 72.

The generalized slack and reduced repeated-support genus constraints of §3 of the ordinary-tangency manuscript depend only on smoothness at the paired intersection points, so they apply unchanged. Specifically with \(d_s,h_s,l_s,t_1,t_2\) as there, put \(\sigma_s=25-2d_s+h_s\) and \(w_s=l_s+2d_s-16\). The local conditions enumerated by all_lanes in the existing companion script are
\[
\begin{gathered}
 0\le d_s\le16,\quad 0\le h_s<d_s\ (h_s=0\text{ if }d_s=0),\\
 0\le l_s\le16-2\max(t_1,t_2),\quad 0\le t_j\le8,\quad
 \sigma_s-l_s\in3\mathbb Z_{\ge0},\\
 2w_s+3\min(t_1,t_2)\ge4\lceil h_s/2\rceil,\\
 \sum_{j=1}^2\max(0,16-2t_j-l_s-4\lfloor h_s/2\rfloor)
 \le\binom{d_s-h_s}{2}.
\end{gathered}
\]
For \(d_s=0\), \(l_s=16,t_1=t_2=0\). Globally \(\sum d_s\le16,\sum l_s\le18\).

These exact inequalities already give a very small computation, with no local square-factorization/conductor stage needed. For fixed \((d_s,l_s,h_s)\), minimize \(t_1+t_2\) (all other parameters in (1) are unchanged; this can only relax it). Enumerate three such compressed lanes, in nondecreasing order of \(d_s\), using the unstrengthened BMY bound with \(n=c=0\) and \(l\le18\). There is exactly one surviving triple:
\[
 (d,l,h,t_1,t_2)=(0,16,0,0,0),\quad (8,0,0,0,2),\quad (8,0,0,0,2).
\]
It has \(m=102,t=4\), and even this relaxed minimum violates (1) with the added penalty 72:
\[
 (676/25)\cdot102+(351/8)\cdot4+72=3005.58>2976.
\]
The decimal is an exact terminating rational. [The companion script](../sims/dao_singular_coeff50.py) reproduces the one-lane then zero-lane count, using the existing all_lanes/triples functions. Thus part 2 holds.

## Scope and next directions

These are author-level exclusions of further full quartic septic-cube syzygies, not a solution of issue #6281. The proof uses the earlier Kummer geometry and exact slack estimates; independent review and scoped novelty remain pending. Pair intersections with contact order at least three, own singularities more complicated than nodes or cusps in the tangential case, singularities at shared coefficient points, and weighted basepoints require further work. The original unrestricted Dao assertion was externally refuted; no new original-problem count.
