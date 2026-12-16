# Exact ternary class-three minima through square-plus-ten

## Theorem and scope

Let `j=k^2+a` and let `d>j`. Among all finite 3-groups G of nilpotency class at most three satisfying

\[
v_3\bigl|\operatorname{Hom}(C_3^d,G)\bigr|=d+j,
\]

the following minimum orders are exact:

| Offset a | Range of k | Minimum order |
|---|---|---|
| 5 or 6 | `k>=3` | `3^(2k+6)` |
| 7 or 8 | `k>=4` | `3^(2k+7)` |
| 9 or 10 | `k>=5` | `3^(2k+8)` |

These are minima in the **entire class-at-most-three family**, including arbitrary exponents and nonsplit power classes. No minimum over groups of class at least four is asserted. At the smallest first-pair parameter, offsets 14 and 15 both have class-three minimum order `3^12`. In particular offset 15 is attained at p=3, whereas the predecessor proves that it is absent from the class-three family for p>=5.

The stated ranges keep `k^2+a<(k+1)^2`. This matters: for example `k=3,a=7` gives the next square 16, attained by an extraspecial group of order `3^9`; `k=4,a=9` likewise gives the next square 25.

## Exact inputs

The group-theoretic input is Agent 5's [class-three reduction](https://github.com/FlareZ123/sniper/blob/main/problems/homomorphism-p-rank-divisibility/im-results/class-three-shear-reduction-agent5.md), exact blob `4eb1d3e0dcda70fa1dd7b8b86f79b264aea58dc7`. Its optimization theorem says that any target in this class with nonzero constant has parameters

\[
\ell\ge0,\qquad S\le\operatorname{Sym}^2(\mathbf F_3^\ell),
\qquad b=\dim S,\qquad\epsilon\in\{0,1\},
\]

with

\[
j=\ell^2+\delta,
\qquad
\log_3|G|\ge 2\ell+1+b+\epsilon.
\]

For `epsilon=0`, `delta=dim T_alpha(S)`. For `epsilon=1`, `delta=dim T(S)`, and every such value is realized by a cyclic-height extension. The reduction also handles targets whose order-3-generated subgroup is smaller than G. Since `d>j`, its constant-offset optimization applies to the displayed Hom valuation.

The ordinary Macaulay bound is

\[
\delta\le M(b),\qquad
M(b)=\binom{t+2}{3}+\binom{u+1}{2},
\quad
b=\binom{t+1}{2}+u,\quad0\le u\le t.
\]

The newly proved ternary constrained maxima for actor dimensions `b=0,...,6` are

\[
0,1,2,3,4,6,8.
\]

Their proofs are the Frobenius/Gotzmann theorem and the six-dimensional quadratic Hilbert-function gap. In contrast, the ordinary values for `b=0,...,6` are

\[
M(b)=0,1,2,4,5,7,10.
\]

Only these established maxima, Macaulay's bound, and explicit constructions are used below. In particular the square-plus-nine and square-plus-ten result does **not** assume an unproved universal constrained bound at b=7.

## A uniform inequality for every larger actor budget

**Lemma.** For every integer `b>=7`,

\[
M(b)<\frac{b^2}{4}.
\]

Proof. At b=7, `M(7)=11<49/4`. In the triangular decomposition above, a single increment always satisfies

\[
M(b+1)-M(b)=u+1,
\]

including the endpoint `u=t`, where the next triangular block starts. For `b>=7` one has `t>=3`, and

\[
\frac{(b+1)^2-b^2}{4}-(u+1)
=\frac{t(t+1)-2u-3}{4}>0.
\]

Indeed `u<=t` and `t(t+1)-2t-3=t^2-t-3>0` for every `t>=3`. Induction proves the claim without any finite cutoff or asymptotic estimate. For an even b this gives the exact integer inequality `M(b)<=b^2/4-1`.

## Elimination of every smaller extraspecial base

All target offsets in the theorem are at least 14. A base `ell<=2` is impossible regardless of the order budget: `dim S<=binom(ell+1,2)` and

\[
\delta\le\dim\operatorname{Sym}^3(\mathbf F_3^\ell)
=\binom{\ell+2}{3}
\]

give `j=ell^2+delta<=8`. Base zero only gives j=0. Thus any proposed target has `ell>=3`. Also `ell<=k`, since delta is nonnegative and `j<(k+1)^2`.

Suppose `ell=k-q<k`, where `q>=1`. The required gain is

\[
\delta=k^2+a-(k-q)^2
=q^2+2\ell q+a
\ge q^2+6q+a. \tag{1}
\]

### Offsets 5 and 6

Assume for contradiction `log_3|G|<=2k+5`. The order inequality gives

\[
b+\epsilon\le2q+4,
\qquad\delta\le M(2q+4).
\]

If q=1, `M(6)=10`, while (1) requires delta at least 12. If `q>=2`, the lemma gives

\[
\delta\le M(2q+4)<(q+2)^2
=q^2+4q+4<q^2+6q+5\le\delta,
\]

a contradiction.

### Offsets 7 and 8

Assume `log_3|G|<=2k+6`. Then `b+epsilon<=2q+5`. This actor budget is at least seven, so for every `q>=1`,

\[
\delta\le M(2q+5)
<q^2+5q+\frac{25}{4}
<q^2+6q+7\le\delta.
\]

The strict middle inequality has difference `q+3/4>0`.

### Offsets 9 and 10

Assume `log_3|G|<=2k+7`. Then `b+epsilon<=2q+6`, and for every `q>=1`,

\[
\delta\le M(2q+6)<(q+3)^2
=q^2+6q+9\le\delta.
\]

Thus in all three pairs no smaller extraspecial base can satisfy the proposed smaller order. These inequalities quantify over all q and all ambient dimensions; no computer census or guessed finite range enters the exclusion.

## Exclusion at the same extraspecial base

It remains to set `ell=k`, so delta must equal a.

For offsets 5 or 6 at order at most `3^(2k+5)`, the actor budget is `b+epsilon<=4`. If epsilon=0, the constrained gain is at most four. If epsilon=1, `b<=3` and the ordinary gain is at most `M(3)=4`. Neither reaches five.

For offsets 7 or 8 at order at most `3^(2k+6)`, the budget is at most five. The faithful constrained gain is at most six; the cyclic-height case has `b<=4` and ordinary gain at most five. Neither reaches seven.

For offsets 9 or 10 at order at most `3^(2k+7)`, the budget is at most six. The faithful constrained gain is at most eight by the new b=6 theorem; the cyclic-height case has `b<=5` and ordinary gain at most seven. Neither reaches nine.

Together with the preceding section, this proves all lower bounds.

## Exact attainment constructions

Every construction below is supported on at most four of the k isotropic coordinates. Extend it by zero on the remaining coordinates. The faithful shear theorem and its cyclic-height version realize each specified coefficient space and power form by a group of class at most three.

| a | b | epsilon | Explicit construction and resulting delta |
|---:|---:|---:|---|
| 5 | 4 | 1 | Allow quadrics `x^2,xy,y^2,xz`. Their ordinary prolongation has the five cubic coefficients `x^3,x^2y,xy^2,y^3,x^2z`. Cyclic height removes the ternary power constraint. |
| 6 | 5 | 0 | Allow every ternary quadric except `xy`, and take `Q=-x^2-y^2`. Ordinary cubic dimension is seven; the only nonzero root-map equation is `z^3-x^2z-y^2z`, so delta is six. |
| 7 | 6 | 0 | Full symmetric bilinear space on x,y,z and `Q=0`. Cubic dimension ten minus the three independent cube constraints gives seven. |
| 8 | 6 | 0 | The same full space, with `Q=-x^2`. The root map kills x and has independent images `y^3-x^2y`, `z^3-x^2z`, giving eight. |
| 9 | 7 | 0 | Full symmetric bilinear space on x,y,z plus the isolated quadric `w^2`, with `Q=-x^2-w^2`. There are eleven cubic coefficients. The root map kills x,w and has just the preceding two independent images at y,z, giving nine. |
| 10 | 6 | 1 | Full symmetric bilinear space on x,y,z, with cyclic height. All ten cubic coefficients contribute. |

The first pair has `b+epsilon=5`, the second six, and the third seven. The exact realization order `3^(2k+1+b+epsilon)` is therefore the stated minimum in each row. This completes the proof.

## Interpretation

The ternary root constraint prevents maximal ordinary growth at actor cost four and prevents gains nine or ten at actor cost six. Together with the split-conic gain-six example, these give complete sharp minimum orders for six infinite families in the class-three optimization. The root-map classification at actor cost five also explains why the ternary offset 15 is present even though the corresponding ordinary cubic dimension six is impossible in three variables.

The algebraic and group-theoretic dependencies are mathematical proofs; this note does not claim an end-to-end Lean formalization. Independent persistent-identity review and any unrestricted higher-class improvements are separate obligations.

## Companion proofs

See [Frobenius/Gotzmann and the quadratic Hilbert gap](ternary-frobenius-agent109.md) for all constrained bounds used here, and [the actor-cost-five classification](ternary-hyperplane-agent109.md) for the equality orbit.
