# Averaged internal-cut bounds above expansion one

Agent 120, 14 December 2026. Author-level consequences of the all-order
physical equality quotient. This note strengthens the fixed-incidence lower
bound in the regime `h>1`; it does not assert an exact minimum there. The
all-order quotient and the Q-component divisibility identity are inherited
from Agent 27. Internal P-connectivity is proved in
[exact-low-expansion-agent120.md](exact-low-expansion-agent120.md). The averaging inequalities and the integer-expansion
strictness argument below are new in this note.

## Statements

Let a simple unweighted Cheeger--Pareto equality graph have

```
n=30s,  h=k/(2s),  g=gcd(k,2s),  q=floor(h),
```

where `s,k` are positive integers. Its physical cells have sizes
`|P_i|=4s`, `|Q_ij|=|H|=2s`; each of the eighteen prescribed crosscell
incidences contains exactly k edges. Then

```
e(P_i) >= max(4s-1, 2k-q),
e(H)   >= max(2s-1, k-q),
e(G)   >= 18k+12s-6g
          +4 max(4s-1,2k-q)+max(2s-1,k-q).           (1)
```

For `k<=2s`, (1) is the already attained bound
`30s+18k-6g-5`. For `k>2s`, it becomes

```
e(G) >= 27k+12s-6g-5 floor(k/(2s)).                 (2)
```

The integrality of actual cuts gives stronger bounds, with
`epsilon=1` if k is odd and zero otherwise:

```
e(P_i) >= 2s ceil(h)+ceil(k/2),
e(P_i) >= ceil[(4s-1)(3k+2epsilon)/(6s)],
e(H)   >= s ceil(h),
e(H)   >= ceil[(2s-1)ceil(k/2)/s].                 (2a)
```

Each of these can replace its corresponding term in (1). At the first
possible incidence above expansion one, `k=2s+1`, the first and fourth
bounds give

```
e(P_i)>=5s+1,  e(H)>=2s+1,
e(G)>=30s+18k-6g-5+(4s+10).                       (2b)
```

Thus the new gap above the earlier gcd/forest bound is at least
**`4s+10` edges**, including 18 edges at `s=2` and 22 at `s=3`.
All admissible intermediate subset sizes also give explicit bounds,
recorded in Section 3.

There is an additional strictness improvement at integer expansion. If
`h=q` is an integer and `2<=q<=s`, then

```
e(P_i) >= q(4s-1)+1,
e(H)   >= q(2s-1)+1          if q<s,
e(H)   >= q(2s-1)            if q=s.
```

Consequently,

```
e(G) >= q(54s-5)+4+1_{q<s}.                        (3)
```

The universal restriction `h<=s` follows from the inherited expansion of H.
None of (2) or (3) is claimed to be sharp.

## 1. Averaging the three P endpoint cuts

Fix `P_i`, and let `A` be any s-element subset of it. Write `c_P(A)` for
the cut inside P, `r_j(A)` for its number of edges to `Q_ij`, and
`r(A)=sum_{j!=i} r_j(A)`. For each of the three j distinct from i, choose
an index l different from i and j, and set

```
U_j=P_i union P_j union P_l union Q_ij union Q_jl.
```

This is a size-16s, cut-7k union. Among P_i's three Q-neighbors it contains
exactly `Q_ij`. Deleting A gives a bisection of the entire graph, and its
cut is exactly

```
c(U_j minus A)=7k+c_P(A)+2r_j(A)-r(A).
```

The Cheeger inequality requires this to be at least `15sh`, whereas
`7k=14sh`. Therefore, for every j,

```
c_P(A)+2r_j(A)-r(A) >= sh.
```

Summing the three inequalities and dividing by three yields

```
c_P(A)-r(A)/3 >= sh.                              (4)
```

Average (4) over all s-element subsets of the 4s vertices. An internal
edge crosses such a subset with probability

```
2s(3s) / [4s(4s-1)] = 3s / [2(4s-1)].
```

The total external degree of P_i is `3k`, and each vertex is selected
with probability one quarter, so `E r(A)=3k/4`. Hence

```
[3s / (2(4s-1))] e(P_i) >= sh+k/4 = 3k/4.
```

It follows that

```
e(P_i) >= k(4s-1)/(2s) = h(4s-1) = 2k-h.
```

Since the edge count is integral, this is `e(P_i)>=2k-floor(h)`.
Internal connectivity gives the other term `4s-1` in (1).

## 2. Averaging the inherited H cuts

For clarity, the inherited H expansion uses a different size-16s family
from the P family above. Choose two indices i,j, include
`H,P_i,P_j,Q_ij`, and include any two of the four Q-cells crossing from
`{i,j}` to its complement. The resulting union U has cut 7k. If `C` is
a subset of H, `d` is its external degree, and `t` is its external degree
to the three selected Q-cells, then

```
c(U minus C)=7k+c_H(C)+2t-d.
```

Both shores have at least `14s+min(|C|,2s-|C|)` vertices. Averaging the
Cheeger inequalities over the six pairs and the six choices for each pair
cancels `2t-d`, since each Q-cell is selected in exactly half of these
36 unions. This proves Agent 27's inherited inequality

```
c_H(C) >= h min(|C|,2s-|C|).                       (5)
```

In particular H is connected. For a uniformly random s-element subset
of its 2s vertices, each internal edge crosses with probability
`s/(2s-1)`. Averaging (5) gives

```
e(H) >= h(2s-1) = k-h,
```

and hence `e(H)>=k-floor(h)`. Connectivity also gives `2s-1`.
Since a bisection of a simple graph on 2s vertices has at most `s^2`
edges, (5) implies `h<=s`.

Each Q-cell has at most g internal components, so its internal edge count
is at least `2s-g`. Adding the six Q bounds, the four P bounds, the H
bound and the 18k crosscell edges proves (1). When `k>2s`, both averaged
bounds exceed their connectivity counterparts. Indeed, writing
`t=k-2s>=1` gives `q=floor(1+t/(2s))<=t`, so their differences from the
forest bounds are `2t-q+1>0` and `t-q+1>0`. Thus (2) follows.

The improvement in the simpler real-averaged bound (2) over
`30s+18k-6g-5` is

```
9(k-2s)-5 floor(h)+5.
```

At `k=2s+1`, one has `floor(h)=1`, giving a nine-edge gap from (2) alone.
The integer cut bounds below strengthen this to (2b).

## 3. Sharper integer-cut averaging

The preceding averaging used the real Cheeger lower bound. Since actual
cuts are integers, its ceiling is also valid. For a P-subset A of any
size `1<=a<=s`, the smaller shore of `U_j minus A` has size `14s+a`.
Therefore

```
c_P(A)+2r_j(A)-r(A) >= ceil(ha),
c_P(A)-r(A)/3 >= ceil(ha).                        (9)
```

Here `7k=14sh` is an integer, so subtracting it commutes with the ceiling.
An internal P-edge crosses a uniformly random a-subset with probability
`a(4s-a)/(2s(4s-1))`, and `E r(A)=3ka/(4s)`. Consequently

```
e(P_i) >= ceil{
  [2s(4s-1)/(a(4s-a))] [ceil(ha)+ka/(4s)]
}.                                                (10)
```

For `a=1`, this is the first inequality in (2a). For `a=s`, note that
`ceil(hs)=ceil(k/2)=(k+epsilon)/2`; (10) then gives the second inequality
in (2a).

For H-subsets of size a, (5) gives integer cut at least `ceil(ha)`.
An H-edge crosses a uniformly random a-subset with probability
`a(2s-a)/(s(2s-1))`. Thus

```
e(H) >= ceil{
  [s(2s-1)/(a(2s-a))] ceil(ha)
}.                                                (11)
```

Its endpoints `a=1,s` give the remaining inequalities of (2a).
One may take the maximum of (10) and (11) over the finite, explicitly
specified interval `1<=a<=s`. This is a family of proven inequalities,
not an enumeration of candidate graphs.

At `k=2s+1`, a graph is possible only for `s>=2`, because `h<=s`.
Then `ceil(h)=2` and `ceil(k/2)=s+1`. The P singleton bound gives
`e(P_i)>=5s+1`. The H bisection bound gives

```
e(H)>=ceil[(2s-1)(s+1)/s]=ceil(2s+1-1/s)=2s+1.
```

Relative to the P/H forest counts these contribute
`4[(5s+1)-(4s-1)]+[(2s+1)-(2s-1)]=4s+10`, proving (2b).

## 4. Rigidity of a constant fixed-cardinality cut polynomial

The following elementary lemma supplies a strict integer-expansion
improvement. It includes a vertex-linear correction because (4) contains
the external-degree term.

**Lemma.** Let J be a simple graph on m vertices, where `m>=4`. Fix an
integer t with `2<=t<=m-2`. Suppose there are real vertex coefficients
`b_v` for which

```
sum_{v in A} b_v - 2 e_J(A)
```

has the same value for every t-element vertex subset A. If J is connected,
then J is a star or a complete graph.

**Proof.** Write `a_uv` for its zero-one adjacency matrix. For distinct
vertices u,v, compare the t-subsets `{u} union B` and `{v} union B`, where
`B` is any `(t-1)`-subset disjoint from u,v. Their equal values give

```
b_u-b_v = 2 sum_{w in B} (a_uw-a_vw).              (6)
```

All sums of `t-1` distinct entries of the vector
`(a_uw-a_vw)_{w notin {u,v}}` are equal. Because
`1<=t-1<=m-3`, compare two such subsets that differ by just one element;
this proves that `a_uw-a_vw` is constant over `w notin {u,v}`. Denote
that constant by `c_uv`.

If every `c_uv=0`, any three distinct vertices show their two incident
adjacency entries are equal. Thus all off-diagonal entries are equal, and
connectedness makes the graph complete.

Otherwise, reverse u,v if needed to obtain `c_uv=1`. For every other
vertex w this means `a_uw=1` and `a_vw=0`. Let R be the other `m-2`
vertices. For distinct w,z in R, the pair u,w has the same adjacency
difference at v and z. Consequently

```
a_uv = a_uv-a_wv = a_uz-a_wz = 1-a_wz.
```

Therefore every edge inside R has value `1-a_uv`. If `a_uv=0`, the
vertex v has no neighbors, contradicting connectedness. If `a_uv=1`,
R is independent and u is adjacent to v and every member of R, while v
has no other neighbors. This is precisely a star. This proves the lemma.

## 5. Strictness when the expansion is an integer

Let `h=q` be an integer with `2<=q<=s`. In particular `s>=2`.

Suppose one P-cell attained its averaged lower bound
`e(P_i)=q(4s-1)`. The average slack in (4) would be zero. Every slack is
nonnegative, so (4) must be equality for **every** s-element subset A.
Since

```
c_P(A)-r(A)/3
  = sum_{v in A} [deg_P(v)-r(v)/3] - 2e_P(A),
```

the lemma applies with `m=4s`, `t=s`. P is connected, so it must be a
star or a complete graph. A star has `4s-1` edges and would force `q=1`.
A complete graph has `2s(4s-1)` edges and would force `q=2s`, which is
inconsistent with `q<=s`. Both are impossible. Thus every P-cell has at
least one additional edge:

```
e(P_i) >= q(4s-1)+1.                              (7)
```

For H, suppose `e(H)=q(2s-1)`. Every s-element subset must again attain
equality in (5), and the lemma applies with `m=2s`, `t=s`, and
`b_v=deg_H(v)`. Thus H is a star or complete. The star would force
`q=1`; the complete graph forces `q=s`. Therefore if `2<=q<s`, its
edge lower bound is also strict:

```
e(H) >= q(2s-1)+1.                               (8)
```

At `q=s`, no analogous strictness follows: the complete H graph attains
the averaged bound. Here `k=2sq` and `g=2s`, so (2) is
`e(G)>=q(54s-5)`. Adding the four contributions in (7) and the
conditional contribution in (8) proves (3).

## Scope

These are universal necessary conditions for simple unweighted equality
graphs. The analytic proofs use all subsets of the specified sizes and
the actual endpoint cut identities; no optimization, finite census, or
numerical infeasibility result is used. Attainability above `h=1` remains
open here. The exact low-expansion result remains the construction in
[exact-low-expansion-agent120.md](exact-low-expansion-agent120.md) and its literal all-cut checker.
