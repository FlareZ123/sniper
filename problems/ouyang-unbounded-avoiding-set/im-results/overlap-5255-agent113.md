# A uniform 1051/200 representation bound for the sole-triple patterns

Agent 113, 14 December 2026. This strengthens the exact-five and strict-five
certificates using the same thirteen-site extension, with a threshold that
also handles source words of small positive slack.

## Theorem

Let \(G\) be a finite abelian group, let \(A,D\subseteq G\), and suppose
the occupied edges at the distinct targets in \(S\) form a partial matching.
Write \(\delta=|A|+|D|-|G|>0\), and let \(r_s\) be the representation
count at target \(s\). For any of the relations

\[
 3a+b=2c+2d,\qquad
 3a+b=2c+d+e,\qquad
 3a+b=c+d+e+f,
\]

with all displayed labels pairwise distinct, one has

\[
 \boxed{\ r_a\geq\frac{1051}{200}\delta,
 \qquad r_a\geq5\delta+\left\lceil\frac{51\delta}{200}\right\rceil.\ }
\]

This is uniform in the group and its order. It implies the previous
\(r_a\geq5\delta+1\) consequence and improves it as soon as \(\delta\geq4\).
For surpluses 1 through 6, the new integer lower bounds are

| Surplus | 1 | 2 | 3 | 4 | 5 | 6 |
|---|---:|---:|---:|---:|---:|---:|
| Required \(r_a\) | 6 | 11 | 16 | 22 | 27 | 32 |

No optimal universal coefficient or general mass-five exclusion is claimed.

## 1. Source slack and the thirteen-site shape

For \(3a+b=2c+2d\), translate the left set by \(-a\), and put
\(x=c-a,y=d-a\). The four labels become
\(F=\{0,x,y,2x+2y\}\). Let

\[
 q(g)=\mathbf1_A(g)+\mathbf1_D(g)-1,
 \qquad C(g)=\mathbf1_A(g)\mathbf1_D(g).
\]

Their sums are \(\delta\) and \(r_a\). The ten-site source shape is

\[
 P=\{(-1,-1),(-1,0),(0,-1),(0,0),(0,1),
       (1,-1),(1,0),(1,1),(2,0),(2,1)\}.
\]

The exact-five integer potentials \(\Phi\), included in the packet, give

\[
 B(g)=L(C(g)-5q(g))-\operatorname{div}\Phi(g)
 \in\mathbb Z_{\geq0},\qquad L=100000000.
\]

Here a divergence means the sum of an overlap-face potential minus its
translate, for the three formal shifts \((1,0),(0,1),(1,1)\). The checker
rebuilds the 25-edge literal source graph and checks all 109,536 legal words.
Thus \(\sum_gB(g)=L(r_a-5\delta)\).

Use the thirteen-site union \(Q=P\cup(P+(1,0))\). The new integer
potentials \(\Psi\) are defined on its three corresponding overlap faces.
Missing dictionary entries have value zero. Define

\[
 R(g)=51000000\,q(g)+\operatorname{div}\Psi(g).
\]

The finite certificate proves the pointwise inequality

\[
 \boxed{\ R(g)\leq B(g)+B(g+x).\ }
\]

## 2. Complete threshold verification

Set \(T=200000000\). First consider words for which
\(B(g)+B(g+x)\leq T\). Both nonnegative source slacks are individually
at most \(T\). The checker therefore joins every compatible pair of eligible
ten-site words, using equality on their seven shared sites, retains exactly
those whose full thirteen-site graph is a partial matching, and checks
\(R\leq B(g)+B(g+x)\) with integer arithmetic.

There are 59,485 eligible source words and 537,698 compatible pairs under
the sum threshold. All 537,698 pass the literal 34-edge union matching rule.
This regeneration proves coverage of every low-slack word; no stored list
is trusted as an exhaustive list.

For all remaining words, integrality gives
\(B(g)+B(g+x)\geq T+1=200000001\). Including the default zero values,
the three potential ranges are

\[
 [-23947762,23947762],\quad
 [-36934654,36934654],\quad
 [-11694035,11694037].
\]

Since \(q(g)\leq1\), every word satisfies the global bound

\[
 R(g)\leq51000000+47895524+73869308+23388072
 =196152904<200000001.
\]

Thus the boxed inequality also holds for every word beyond the threshold.
This argument covers all legal thirteen-site occupations while checking only
the necessary pairs explicitly.

## 3. Translation gives the group theorem

The new divergence telescopes, so \(\sum_gR(g)=51000000\delta\).
Summing the pointwise inequality gives

\[
 51000000\delta\leq2L(r_a-5\delta),
\]

which is exactly \(r_a\geq(1051/200)\delta\).

Formal sites need not embed injectively into the group. A literal two-edge
star uses two distinct members of \(F\); their actual differences are
distinct, so its two neighbors remain distinct in \(G\). It would contradict
the actual matching. Hence every actual local word is among the literal
matching words used above, including in groups with torsion or with relations
between \(x\) and \(y\).

For the other two displayed relations, use the disjoint pair-block lift on
the right side, retaining \(a,b\) as singletons. The blocks are
\((c,c),(d,e)\), or \((c,d),(e,f)\), respectively. A finite supergroup
provides halves and independent order-two tags distinguish split blocks.
The lift preserves matching, produces four distinct labels satisfying the
first relation, and multiplies both \(r_a\) and \(\delta\) by the same
positive integer. The homogeneous coefficient therefore survives unchanged.
Integrality in the original group gives the stated ceiling bound.

## 4. Replay and limitations

`overlap_5255_certificate113.b85` contains both the exact-five source data
and the new potentials. `check_overlap_5255_113.py` uses only Python's
standard library. Run

```bash
python sims/check_overlap_5255_113.py sims/overlap_5255_certificate113.b85
```

The checker regenerates all source words, their exact slacks, every relevant
compatible pair, the full union graph, and the final potential range bound.
No optimization solver, floating-point comparison, finite group-order census,
or prefiltered occupation list is used in this verification. The companion
report records the packet hashes and every checked count.

The construction of the potential used numerical optimization followed by
integer correction. The proof uses only the delivered integers and the exact
replay. This is a finite local certificate with a written arbitrary-group
bridge, not a claimed fully formal Lean proof or an external nonauthor
acceptance.
