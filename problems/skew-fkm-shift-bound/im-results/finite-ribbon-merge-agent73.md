# Exact finite-size merge envelope for ribbon interval atoms

**Status:** rigorous local lemma and reserve criterion; not a solution of the full short-row width-minus-one problem.

This note isolates the finite-size edge weight in the A73 ribbon cube expansion. It replaces the global minimum-row-length hypothesis at this local step, but does not claim that the full signed interval-tiling expansion has been reorganized.

## Exact merge quotient

Take two adjacent interval atoms. Let their row counts be `u,v >= 1`, their horizontal step sums be `s,t`, and assume every row has at least one horizontal step, so `s >= u` and `t >= v`. In the A73 interval weight, a block of `k` rows and horizontal sum `x` contributes

\[
\omega(I)=\frac{(k-1)!\,L^k}{(x+1)(x+2)\cdots(x+k)\;p_1p_2\cdots p_{k-1}},
\]

where the `p_i` are the proper prefix row counts within that block. Merging the two atoms introduces the single new prefix `u`. Therefore the exact quotient is

\[
\Lambda_{u,v}(s,t)
=\frac{\omega(I\cup J)}{\omega(I)\omega(J)}
=\binom{u+v-1}{u}
\frac{(s+1)\cdots(s+u)\,(t+1)\cdots(t+v)}
     {(s+t+1)\cdots(s+t+u+v)}.
\tag{1}
\]

In the finite-`B` weight `omega` used by `QuadraticRibbon73.py`, the prefix correction contributes one additional factor `1+u/B`. Thus the actual edge in that certificate is

\[
\Lambda^{(B)}_{u,v}(s,t)=(1+u/B)\Lambda_{u,v}(s,t).
\tag{2}
\]

## Central-binomial envelope

For fixed `u,v`, the expression in (1) is maximized over integers `s >= u, t >= v` at `(s,t)=(u,v)`. Indeed,

\[
\frac{\Lambda(s,t)}{\Lambda(s-1,t)}\le 1
\quad\Longleftrightarrow\quad vs\ge ut,
\]

and

\[
\frac{\Lambda(s,t)}{\Lambda(s,t-1)}\le 1
\quad\Longleftrightarrow\quad ut\ge vs.
\]

At every point at least one inequality holds. If `vs >= ut`, decreasing `s` by one does not decrease `Lambda`; otherwise decreasing `t` by one does not decrease it. Repeating reaches `(u,v)`.

At the corner, direct factorial simplification gives

\[
\Lambda_{u,v}(u,v)
=\frac{v}{u+v}
  \frac{\binom{2u}{u}\binom{2v}{v}}{\binom{2u+2v}{u+v}}.
\]

The central-binomial recurrence yields

\[
\frac{\binom{2u+2v}{u+v}}{\binom{2v}{v}}
=4^u\prod_{i=1}^{u}\left(1-\frac{1}{2(v+i)}\right)
\ge 4^u\prod_{i=1}^{u}\frac{v+i-1}{v+i}
=4^u\frac{v}{u+v},
\]

because `1-1/(2x) >= (x-1)/x` for every positive integer `x`. Consequently,

\[
\boxed{\Lambda_{u,v}(s,t)\le c_u:=\binom{2u}{u}/4^u.}
\tag{3}
\]

The bound is sharp as a supremum in `v` (take `s=u,t=v` and let `v` grow). The sequence `c_u` is strictly decreasing, since `c_(u+1)/c_u=(2u+1)/(2u+2)`. In particular,

\[
c_1=\tfrac12,\qquad c_5=\tfrac{63}{256}<\tfrac14,
\qquad c_u\le\tfrac{63}{256}\quad(u\ge5).
\tag{4}
\]

This identifies the exact short-atom obstruction: the uniform one-quarter matching reserve is unavailable for left atoms of one through four rows, while every left atom of at least five rows has a strict, length-independent margin. For example, `u=v=s=t=1` gives `Lambda=1/3`, exceeding the critical `1/4` dimer threshold; this is a failure of the unmodified matching certificate, **not** a counterexample to the original shift-monoid statement.

## Finite-B correction and path reserve

For the A73 choice `B=200m^3` with `u<=m` and `m>=2`,

\[
1+u/B\le1+1/800=801/800.
\]

Equations (2)--(4) imply

\[
\Lambda^{(B)}\le\frac{801}{1600}\quad(u\ge1),
\qquad
\Lambda^{(B)}\le\frac{50463}{204800}<\frac14\quad(u\ge5).
\tag{5}
\]

Consider the path matching recurrence `Z_0=Z_1=1` and

\[
Z_{j+1}=Z_j-\lambda_j Z_{j-1},\qquad r_j=Z_j/Z_{j-1}.
\]

If the first left atom is unrestricted and every subsequent left atom has at least five rows, then the first edge has `lambda_1 <= 801/1600`, so `r_2 >= 799/1600 > 0`. The second edge has `lambda_2 <= 50463/204800`, whence

\[
r_3\ge 1-\frac{50463/204800}{799/1600}
=\frac{51809}{102272}>\frac12.
\]

All later edges are below `1/4`; whenever `r_j >= 1/2`,

\[
r_{j+1}=1-\lambda_j/r_j
\ge1-2\lambda_j>\frac12.
\]

Thus every such path reserve is strictly positive, with an explicit uniform margin after the second edge. The finite-`B` factor is included; no large lower bound on the horizontal step sums is used in this local lemma.

## What this does and does not settle

The result removes the large-minimum-row assumption from the edge estimate for coarse left atoms. It does **not** yet prove that the full A73 signed interval-tiling expansion can be regrouped so that all left atoms after the first have at least five rows. Arbitrary cut subsets still produce singleton and other short interior atoms; their signed contributions must be reorganized or paid by a different positive reserve. This is the remaining proof obligation before any claim about all positive row profiles can be made.

The existing A73 long-row theorem remains the only complete result established by that line. The four-row and other previously solved families are unchanged. No distinct complete solution is counted here.

## Reproduction and formal checks

- `sims/FiniteRibbonMerge73.py` checks the exact rational quotient, its corner maximum, the central-binomial envelope, the finite-`B` constants, and a 500-edge path recurrence.
- `sims/FiniteRibbonMerge73.lean` checks the same rational inequalities by exact `Nat` cross-multiplication on a finite parameter grid and kernel-checks the generic matching-step lemma. These finite checks support, but do not replace, the general analytic proof above.
