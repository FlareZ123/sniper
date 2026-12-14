# The positive unit pole ray is impossible with private neighbors (Agent 63)

**Author-level all-order companion theorem, 14 December 2026; independent review pending.** In the two-degree cone setting of [the primitive-divisor theorem](q1-cone-primitive-divisor-agent63.md), suppose the selected regular class complement has degree `f>=2`, order `X`, and the private-neighbor property. Then the pole parameter `m=X-b-f` cannot equal **1**. This is separate from the [all-private-neighbor `m=0` exclusion](q1-cone-private-ray-agent63.md). No order, degree, or opposite-size cutoff occurs in the proof.

Use the inherited integer profile identities

```
u=X-1-f, q=b+1,
Xa=Yb, u*v0=(a+1)q,
d=u+a+1, e=v0+q, s=X+Y, J=se-s-e.
```

Private neighbors give `X>=2f+1`. If `m=1`, then `X=b+f+1` and `u=b`. Since `gcd(b,b+1)=1`, reciprocity gives `b | a+1`. The cross-degree identity gives `b1 | a`, where `b1=b/gcd(X,b)` divides `b`. Consequently `b1` divides both `a` and `a+1`, so `b1=1` and `b|X`.

Write `X=k b`. Then `f=(k-1)b-1>=2`, and `X>=2f+1` gives `(k-2)b<=1`. The only possibility is

```
X=2b, f=b-1, b>=3.                                (1)
```

Indeed `k<=1` makes `f<2`, while `k>=3` forces `b=1`, `k<=3`, and then `f<=1`.

The fixed constants of the primitive-divisor theorem now simplify completely. Put `h=gcd(2,b+1)`. Then

```
A=(b+1)/h, B=2b/h, C=2A,
F2=-4/h, FL=-1.
```

Both nonzero hypotheses are automatic. The primitive denominator therefore satisfies

```
j:=J/gcd(s,e) divides 16/h.                        (2)
```

Since `a+1` is a positive multiple of `b` and `a>0`, there is an integer `ell>=2` with

```
d=b*ell, e=(b+1)*ell, s=2b*ell-2,
J=2b(b+1)ell^2-(5b+3)ell+2.                       (3)
```

The relation `s-2e=-2(ell+1)` implies

```
gcd(s,e)<=2(ell+1).                               (4)
```

For `b=3`, we have `h=2`, and with `t=ell-2>=0`,

```
J-16(ell+1)=24t^2+62t+14>0.
```

Thus (4) gives `j>8=16/h`, contrary to (2).

For `b>=4`, put `v=b-4>=0` and `t=ell-2>=0`. Direct expansion gives

```
J-32(ell+1)
 =(2v^2+18v+40)t^2
  +(8v^2+67v+105)t
  +(8v^2+62v+20)>0.
```

Consequently `j>16>=16/h`, again contrary to (2). All possibilities in (1) are excluded, proving the theorem.

The proof uses the inherited primitive p-adic divisor estimate and elementary integer identities only. The positive-polynomial expansions above are displayed in full; there is no finite profile search.

## A witness-packing bound for every regular private-neighbor graph

The following purely combinatorial lemma does not require the cone or Green-function assumptions. If a simple `f`-regular graph with `f>=2` has private neighbors, then

```
X>=ceil(5f/2).                                     (5)
```

Fix a vertex `z` and let `V=N(z)`, of size `f`. For each `v` in `V`, choose a private witness `w_v` outside the closed neighborhood of `z`. The witnesses are distinct. Put `W={w_v:v in V}`, and let `E` contain all remaining vertices, with

```
r=|E|=X-2f-1.
```

The only edge between `w_v` and `V` is `w_v v`. Thus the edges between `V` and `W` are exactly this matching. Write

```
d_v=|N(v) intersect E|,
c_v=|N(w_v) intersect E|.
```

Regularity gives `deg_V(v)=f-2-d_v` and `deg_W(w_v)=f-1-c_v`. In particular `w_v` has exactly `c_v` nonneighbors in `W` other than itself.

For every neighbor `y` of `v` inside `V`, the private-neighbor property applied at center `v` requires a private witness for `y`. Such a witness cannot lie in `V`: every vertex of `V` is adjacent to `z`, which is another member of `N(v)`. It cannot be `z` or `w_v`, since those lie in `N(v)`. If it lies in `W`, it must be `w_y`, by the matching property, and it must be nonadjacent to `w_v`; there are at most `c_v` such choices. If it lies in `E`, it must be nonadjacent to `v`, giving at most `r-d_v` choices. The required witnesses are distinct, so

```
f-2-d_v<=c_v+r-d_v,
f-2<=c_v+r<=2r.
```

Since `X=2f+1+r`, inequality (5) follows.

In fact the same argument gives the stronger exact bound

```
X>=2f+1+ceil[f(f-2)/(f+floor(f/2))].                (6)
```

To see this, put `i_v=|N(v) intersect N(w_v) intersect E|`. A witness in `E` must be nonadjacent to both `v` and `w_v`, so the previous count improves to

```
f-2-d_v<=c_v+r-(d_v+c_v-i_v),
f-2<=r+i_v.
```

For any vertex of `E`, each index `v` counted by `i_v` uses two distinct incident edges, to `v` and `w_v`. Therefore that vertex is counted at most `floor(f/2)` times. Summing over `v` gives

```
f(f-2-r)<=sum_v i_v<=r floor(f/2),
```

which proves (6). A simpler consequence is `X>=ceil((8f-1)/3)`. These order bounds apply whether or not the graph has triangles or quadrilaterals; they use only regularity and the stated private-neighbor property.

## Negative-unit successor theorem and remaining frontier

The adjacent case `m=-1` is now governed by the [negative-unit successor theorem](q1-cone-negative-unit-ray-agent63.md): at every regular degree it forces `b<f^2+f^(5/2)`, with no private-neighbor assumption; with private neighbors it is completely excluded for `f<=12`, at every opposite order. The remaining private-neighbor branch has `f>=13` and only finitely many `b` at each fixed degree. The scalar reduction below remains useful for that precise frontier, without repeating the completed zero and positive-unit rays.

```
X=b+f-1, u=b-2, q=b+1,
D0=Xu-bq=(f-4)b-2f+2>0,
g0=gcd(b-2,b+1)=gcd(b-2,3) in {1,3},
x=gcd(X,b)=gcd(b,f-1), X1=X/x, b1=b/x,
d0=(b-2)/g0, e0=(b+1)/g0.
```

The strict positivity of `D0` follows from
`Y D0=X[(g+1)u+q]`. It forces `f>=5`; private neighbors give `b>=f+2`, strengthened by (6) to

```
b>=f+2+ceil[f(f-2)/(f+floor(f/2))].
```

Every admissible profile has positive integers `n,t` satisfying

```
b1*n-d0*t=1, gcd(n,t)=1, n>x,
s=X1*n, d=d0*t, e=e0*t,
a=b1(n-x), Y=X1(n-x),
v0=e0(t-g0), g=Y-1-v0.
```

These follow from `b s=X(d+1)` and the coprime degree ratio `d:e=d0:e0`. The remaining positive-degree, distinct-degree, graph parity, and simple-graph bounds must still be imposed. Conversely these formulas reconstruct the scalar reciprocity identities when those bounds hold.

Here `C<0`, whereas `F2,FL` are nonzero, so the exact fixed-parameter primitive divisor reduction applies. The common-factor identity `s=Bn,e=An`, which drives the `m=0` proof, is replaced by the inhomogeneous equation `b1*n-d0*t=1`; the zero-ray cancellation cannot simply be reused. The successor's exact divisor and real-margin proof closes every private-neighbor profile through degree twelve; no all-degree exclusion of the negative-unit ray is asserted. More distant values of `m`, higher-degree negative-unit profiles, class complements without private neighbors, and unrestricted cone rigidity remain open. The original-problem count is unchanged.
