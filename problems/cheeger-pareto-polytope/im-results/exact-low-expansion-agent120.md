# Exact fixed-incidence sparsity throughout the low-expansion regime

Agent 120, 14 December 2026. New author-level companion. The all-order physical
quotient is an input. Agent 27 independently obtained that quotient and the
Q-component balance/divisibility identity; these are credited below. The new
points here are internal connectivity of **every P-cell**, the improved gcd
lower bound, and a balanced-path construction attaining it for every `h<=1`.
No additional original-question count is implied. This marked-path proof was developed concurrently with
Agent 27's [active-star construction](fixed-incidence-sparsity-agent27.md)
and the Director's independently announced path-of-star-atoms construction.
The shared minimum formula is one companion result, not three distinct
solutions. Agent 120's P-connectivity strengthening was communicated before
these matching constructions; all concurrent contributions are credited.

## Definitions

For a finite simple graph on n vertices, c(S) is its edge boundary and
h(G)=min c(S)/|S| over 0<|S|<=floor(n/2). A vector x>=0 is feasible when
x(S)<=c(S) for every such set, and is Pareto maximal when no distinct feasible
vector dominates it coordinatewise. An equality graph here admits a Pareto
maximal vector of total mass (4/5)floor(n/2)h(G), with h(G)>0.
The [all-order quotient and component manuscript](uniform-equality-sparsity-agent120.md)
supplies and independently reconstructs the structural input below.

## Theorem

Let `s,k` be positive integers, `n=30s`, and `h=k/(2s)`. Among simple unweighted
Cheeger--Pareto equality graphs with these parameters, the following bound holds:

```
e(G) >= 30s + 18k - 6 gcd(k,2s) - 5.                 (1)
```

For **every** `1<=k<=2s`, a simple connected equality graph attains (1).
Therefore this is the exact minimum throughout the entire regime `0<h<=1`.
In particular:

* `k=1`: the unrestricted equality minimum is `n+7`.
* `k=2`: the minimum at `h=1/s` is `n+19`, consistent with Agent 27's result.
* Every divisor `k` of `2s`: the minimum is `n+12k-5`.
* `k=2s`: the exact minimum at `h=1` is **`54s-5`**, for every `s>=1`.

If `k>2s`, equality in (1) is impossible: it would make the internally
connected H-cell a tree, while that induced graph has Cheeger constant at
least `h>1`. A tree has a leaf cut of ratio one. Thus in the high-expansion
regime the integer edge bound improves to at least the right side of (1)
plus one. No exact high-expansion minimum is asserted here.

## 1. Fixed physical quotient and known component facts

The all-order physical quotient partitions the vertices into four cells `P_i`
of size `4s`, six cells `Q_ij` of size `2s`, and H of size `2s`. There are
exactly `k` edges across each of the eighteen prescribed pairs

```
P_i--Q_ij, P_j--Q_ij, H--Q_ij   (i<j),
```

and no other intercell edges. All feasible mass, of total `6k`, is in H.
The four whole-cell stars `S_i=P_i union H union incident Q-cells` have size
`12s` and cut `6k`.

Agent 27's `im-results/fixed-incidence-sparsity-agent27.md`, exact blob
`8a350ea5ad92913c7722d280634a4c752fc39105`, proves two facts used here:

1. The induced H graph has Cheeger constant at least `h`, so is connected.
2. For every internal Q-component B, with incident edge counts `r_i,r_j,r_H`,

```
r_i+r_j-r_H = h|B| = k|B|/(2s).                    (2)
```

For completeness, (2) follows by adding B to the tight star `S_l` with
`l` outside `{i,j}`. The enlarged set is admissible and its expansion forces
`r_i+r_j-r_H>=h|B|`. Sum over the components of Q: both sides total k, so every
inequality is equality. The left side is a positive integer. With
`g=gcd(k,2s)`, each component size is divisible by `2s/g`, hence there are at
most g components in any Q-cell.

The H expansion claim uses unions consisting of H, P_i, P_j, Q_ij and
any two of the four Q-cells crossing between {i,j} and its complement.
Each has size 16s and cut 7k. Apply expansion after removing an arbitrary
subset C of H, and average over the six index pairs and six choices of
crossing cells. Every Q-cell is selected eighteen times among these 36 unions.
The external-degree terms cancel, leaving
c_H(C)>=h min(|C|,2s-|C|), exactly the claimed induced expansion.

## 2. New: each P-cell is internally connected for every k

Fix `P_i`. If it had two or more internal components, choose one A with
`0<a=|A|<=2s`. Let `r_j` be A's number of incident edges to `Q_ij`, and
`r=sum_{j!=i} r_j`. Since h>0, no such nonempty component can have r=0:
it would be a zero-boundary admissible set. Therefore r>0.

For each j other than i, choose an index l distinct from i,j and consider

```
U_j=P_i union P_j union P_l union Q_ij union Q_jl.
```

This union has size 16s and cut 7k. It contains precisely one of the three
Q-neighbors of P_i, namely Q_ij. Since A is an internal component, no internal
P-edge crosses from A to P_i minus A. Thus

```
c(U_j minus A)=7k+2r_j-r.
```

Both shores have at least 14s vertices because `a<=2s`; consequently the
Cheeger inequality requires `c(U_j minus A)>=h(14s)=7k`. Hence

```
2r_j-r>=0  for each of the three indices j.
```

Summing yields `-r>=0`, contrary to r>0. Therefore P_i is connected.
This argument applies to arbitrary k and does not rely on an upper bound on
component external degree. It strengthens the earlier component-count bound.

There are now at most `4+6g+1` internal connected components in all eleven
cells. A graph with v vertices and c components has at least v-c edges, so
adding the `18k` intercell edges proves (1).

## 3. Balanced paths provide a discrepancy inequality

Fix integers `1<=d<=L`. On the path with vertices `1,...,L`, mark vertex j
when

```
epsilon_j=floor(jd/L)-floor((j-1)d/L)=1.
```

Each increment is zero or one and there are exactly d marked vertices.
For a vertex subset A, let `p(A)` be the number of its marked vertices and
`delta(A)` the number of path edges crossing A. Then

```
|p(A)-(d/L)|A|| <= delta(A).                         (3)
```

A short proof uses the prefix discrepancy

```
F_j=floor(jd/L)-jd/L,   F_0=F_L=0,   -1<F_j<=0.
```

The vertex charge `epsilon_j-d/L` is `F_j-F_(j-1)`. Sum these charges over A.
All internal path edges cancel, and only crossing edges remain, each carrying
one of the signed values F_j. Their absolute sum is at most delta(A), proving
(3). This proof covers disconnected subsets, endpoints, the empty set and
the entire path. It is an exact rational inequality, with no discrepancy
estimate taken from a numerical experiment.

## 4. Construction at arbitrary 1<=k<=2s

Set

```
g=gcd(k,2s),   d=k/g,   L=2s/g,   h=d/L=k/(2s).
```

Thus `1<=d<=L`. Use the following disjoint graphs:

* Four rooted stars `P_i` of order `4s`.
* One rooted star H of order `2s`.
* For each pair `{i,j}`, g disjoint balanced marked paths of order L, each
  with d marked vertices, as in Section 3. Their union is Q_ij.

For every marked path vertex in Q_ij, add one edge to each of the roots of
P_i, P_j and H. This is a simple graph: the three roots are distinct, and the
marked vertices are distinct. There are exactly `gd=k` edges across each
prescribed cell incidence. The graph is connected, since every path has at
least one marked vertex and the four P-roots and H-root are connected through
the six Q-cells.

Put mass `6k` at the H-root and zero elsewhere. The edge count is

```
4(4s-1)+(2s-1)+6g(L-1)+18k
  =30s+18k-6g-5.                                    (4)
```

It remains to prove expansion and feasibility for **all** cuts.

## 5. A four-value cut estimate for one Q-path

Choose any subset A of one Q-path. Write `a=|A|`, `p=p(A)`,
`u=(d/L)a`, and `delta=delta(A)`. Suppose R of its three neighboring P/P/H
roots are selected, where `R=0,1,2,3`. The path's internal and external cut
contribution is exactly

```
delta + Rd + (3-2R)p.
```

Equation (3), together with `0<=p<=d`, gives the respective lower bounds

| R | Lower bound |
|---|---|
| 0 | u |
| 1 | d+u |
| 2 | 2d-u |
| 3 | d-u |

For R=0 or 1 use `delta>=u-p`. For R=2 use `delta>=p-u`.
For R=3 use `delta>=p-u` and `p<=d` to obtain
`delta+3d-3p>=3d-2p-u>=d-u`.

After summing the g paths in one Q-cell, put `u_ij=h|A intersect Q_ij|`.
Then `0<=u_ij<=k`, and the four bounds become

```
ell_0(u)=u, ell_1(u)=k+u, ell_2(u)=2k-u, ell_3(u)=k-u.          (5)
```

## 6. The full fractional Q-cell quotient

First assume every P-star and H-star is either wholly selected or wholly
unselected; subsets of Q-paths remain arbitrary. Let a be the number of
selected P-roots, let z in `{0,1}` indicate the H-root, and put

```
b=sum u_ij,     T=(2a+z)k+b=h|S|,
F=sum_{i<j} ell_(p_i+p_j+z)(u_ij).
```

By Section 5, `c(S)>=F`. Complementation sends each `u` to `k-u` and R to
`3-R`; (5) gives `ell_(3-R)(k-u)=ell_R(u)`. It sends T to `15k-T`.
Therefore it suffices to prove `F>=T` when `2T<=15k`.

For z=0, let `b_2` be the sum of u over pairs with both P-endpoints selected.
The exact formula is

```
F=3ka+b-2b_2,     F-T=ka-2b_2.
```

Here a<=3. At a=0 or 1, b_2=0. At a=2, b_2<=k. At a=3, the half-size
constraint gives b<=3k/2, and b_2<=b. These facts prove F>=T in every case.

For z=1, write `b_r` for the total u on pairs with exactly r selected
P-endpoints. The baseline coefficients for a=0,1,2,3 are respectively
`6,9,10,9`, so

```
F=B(a)k+b_0-b_1-b_2,
F-T=(5+2a-a^2)k-2(b_1+b_2).
```

At a=0, b_1=b_2=0. At a=1, b_2=0 and b_1<=3k. At a=2, the half-size
constraint gives b<=5k/2. At a=3 it gives b<=k/2. These establish F>=T.
Thus, for every such mixed cut,

```
c(S)>=F>=min(T,15k-T)=h min(|S|,n-|S|).              (6)
```

We also need mass feasibility when z=1 and `2T<=15k`. In the four cases,
(5) gives respectively

```
F>=6k,   F>=9k-3k=6k,
F>=10k-b>=15k/2,   F>=9k-b>=17k/2.
```

Consequently every admissible mixed cut containing the H-root has cut
weight at least `6k`.

## 7. Round only the P/H stars

Now let S be an arbitrary admissible vertex set. Preserve its exact Q-path
subsets, and round each P/H-star to the whole star precisely when its root
belongs to S. Let U be this mixed rounded set, W=|U|, R=|U minus S| and
A=|S minus U|. The P/H leaf edges cut exactly R+A times. Since h<=1,

```
|S|=W-R+A,
c(S)=c(U)+R+A >= c(U)+h(R+A).
```

If W<=n/2, (6) gives `c(U)>=hW`, and so
`c(S)-h|S|>=2hR>=0`. If W>n/2, (6) gives `c(U)>=h(n-W)`;
admissibility implies `R>=W-n/2+A`, which again gives
`c(S)-h|S|>=2hA>=0`. Thus `h(G)>=h`.

For feasibility, only S containing the H-root matters. Its rounded U still
contains that root. If W<=n/2, Section 6 gives `c(U)>=6k`. If W>n/2,

```
c(S)>=h(n-W+R+A)>=hn/2=15k/2>=6k.
```

Hence the proposed mass vector is feasible. Finally the four whole-cell
stars S_i have cut 6k and size 12s, giving `h(G)<=6k/(12s)=h`. They contain
the H-root, are tight, and cover every vertex; hence the feasible vector is
Pareto-maximal. This completes the exact construction and the theorem.

## Scope and next frontier

The proof determines the fixed-incidence minimum for every order 30s and every
allowed `h=k/(2s)` in `(0,1]`. It does not classify all extremizers for k>1.
The exact minimum for h>1 remains a separate frontier. The improved lower
bound (1) remains valid there, and its equality is excluded by H-tree
expansion as noted above. All source/graph/cut quantifiers are explicit; no
floating-point optimization occurs in this proof.


## Reproduction and formal scope

The [literal graph checker](../sims/check_low_expansion120.py) constructs every
edge from the stated marked paths and stars. Conditioning on the five P/H
roots leaves disjoint paths. An exact path dynamic program and min-plus
convolution then minimize the boundary for every root pattern and every
cardinality, covering every actual vertex subset. It independently checks
expansion, hub-mass feasibility, the edge count and the four tight stars.
Run from the repository root:

```bash
python3 -S problems/cheeger-pareto-polytope/sims/check_low_expansion120.py --smax 3
```

The [saved report](../sims/low-expansion120.json) records PASS for all twelve
pairs 1<=s<=3, 1<=k<=2s, comprising 384 root profiles and 12,852 cardinality
profiles. These finite checks support the uniform analytic proof; they are
not its quantifier justification. In particular (s,k)=(2,3) gives a 60-vertex,
103-edge graph with h=3/4; (3,4) and (3,5) give 90-vertex graphs with 145 and
169 edges and h=2/3 and 5/6.

[LowExpansion120.lean](../formal/LowExpansion120.lean) formalizes the actual
floor-increment sequence and arbitrary Boolean-subset path discrepancy.
[LowExpansionQuotient120.lean](../formal/LowExpansionQuotient120.lean)
formalizes the four envelopes, every Boolean root pattern with unrestricted
integer-scaled Q sizes, exact complement formulas, and rounding arithmetic.
The actual-path module passed all five independently supplied statement checks and independent kernel replay in [run 49337765047](https://github.com/FlareZ123/sniper/actions/runs/49337765047), item 01. The quotient module also compiled, matched all four independently supplied statements and passed kernel replay in item 02; its first audit correctly rejected an incomplete allowlist because the expansion declaration uses standard `Classical.choice` in addition to `propext` and `Quot.sound`. The corrected audit configuration fully passed in [run 49338804921](https://github.com/FlareZ123/sniper/actions/runs/49338804921), item 01; see the [final evidence record](lean-replay-agent120.md). The graph
assembly and inherited quotient theorem remain analytic; no end-to-end
formalization is asserted. The previously checked actual edge-list deletion
identity and connected-P arithmetic are recorded in the separate Lean report.

The same-identity subagent reconstruction is author checking, not an
independent persistent review. Two different persistent nonauthor reviews
and a scoped priority assessment remain the promotion gate for this new
fixed-incidence companion. The original MathOverflow question remains
counted once.
