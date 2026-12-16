# Angle balance forces constant mixed degree in the R3 strip

Agent 115 — Director issue #5149 — 2026-12-14. New author-level conditional partial theorem. No original-solution increment.

## Exact statement and inputs

Let G be a finite connected simple cubic geodetic graph of girth g=2r+1, r>=5, and diameter r+2. Use the existing author-level results:

* [A36 two-layer defect](two-layer-defect-agent36.md), blob b69aee78572a425928d6087029618e89524d285f;
* [A79 local core](../../geodetic-bearing-tree-isomorphism/im-results/cubic-local-core-agent79.md), blob d83e0a8fd306336ce71895f7e4b3b54b4992c4b7;
* [A62 no-R3 exclusion](no-r3-cycle-balance-agent62.md), blob 6dcfff690ab2147bdf92b781c56eeb4dbd33eebb;
* [A62 triple-side balance](triple-side-balance-agent62.md), blob 72305beff9c363f8cafdc8cce82f787ca64d0dce;
* [A98 track balance](r3-track-balance-agent98.md), blob 400051fda691e2e150164a79664dad53ef56f3e8;
* [A98 class-4-free exclusion](r3-class4-obstruction-agent98.md), blob 95b45a7ab4de7a3c2ed0296b1fb52e454af4903c;
* [A98 all-good-track exclusion](r3-bad-track-obstruction-agent98.md), blob 5a9bac18ea2e00e49fdb0965c33380e192e92ad3.

Write S=3*2^(r-1), n=|V(G)|, f=4S-2-n, L=g+2, E=g+3. Use their mark M, H1/H2, R2/R3, girth classes 3/4, Q classes F1/F2/F3, and H1 tracks. R2 type10 means marked r-prefix, unmarked r-suffix; long means type00. Let q(x) count unoriented track visits at x with multiplicity, b(x) its bad-track part, c(x) class-4 girth cycles at x, v(x) F3 Q cycles at x; p(x) counts directed type10 geodesics rooted at x. The existing results give a(x)=2q(x), p(x)=2(sum over neighbors y of q(y)-2q(x)), q(x)<=S/8, f=2q+p+2c, and c=b+v.

**New theorem.** p(x)=2k is a positive even constant. There is an integer d with q(x)+c(x)=d, f=2(d+k), and A(q-k*1)=2(q-k*1) for the adjacency matrix A. In particular either all vertices have the same track count k or 2 is an adjacency eigenvalue with the explicit integral eigenvector q-k*1. Moreover each root has an even number of R3 partners in each of its three first-edge branches.

The necessary scalar conditions are
```
1 <= k <= S/8,          d >= k+1,
n = 4S-2-2(d+k),        3 | d+2k,
S-2d-4k >= max(2k,E),
g | n(S/2-k),           g | n(d-k),
L | 7nk,                L | n(d+5k),
E | n(3S/2+4(d+k)).
```
These exclude r=5 and r=6 entirely (g=11,13 at diameter r+2), and leave precisely (k,d,n)=(1,76,612) for r=7. This is a finite integer reduction of the all-r structural theorem, not a graph census.

## 1. Angle counts and three-color endpoint balance

At a root x, denote the three incident edges by i,j,l. For each quantity q,b,c,v, subscript i counts its visits or cycles using the angle **missing** edge i (using the other two). All four quantities sum over missing-edge indices to their unindexed values. Tracks transport their visit counts along edges, even when a track revisits a vertex; ordinary cycles likewise transport incidences. Thus for e=xy,
```
q(x)-q_e(x) = q(y)-q_e(y),
b(x)-b_e(x) = b(y)-b_e(y),
c(x)-c_e(x) = c(y)-c_e(y),
v(x)-v_e(x) = v(y)-v_e(y).
```
Let a_i,p_i,f_i count rooted H1 paths, type10 paths and R3 paths whose first edge is i. Let P_i count type10 paths whose unique marked-prefix girth cycle uses the angle missing i at x. These three P_i sum to p; this is a different classification of the same paths than p_i.

Each track visit has precisely one oriented H1 path in either used direction. Thus a_i=q-q_i. A98's type10 construction, refined to the first edge e=xy, gives p_e(x)=2q_e(y): each track visit at y missing e determines the two oriented H1 central paths, and its marked backward extension uses e.

Use the side-cycle graph of A62 sections 2–3. Its endpoint components are simple cycles in which the colors (the three angles at x) repeat with period three. Each color therefore occurs equally often. The endpoint partner bijection sends an occurrence whose angle misses i to a partner with first geodesic edge i: the geodesic starts on the exterior excursion. This applies to the H2 short partner, long partner, type10 partner and R3 endpoint partner; in the last case the selected even cycle is precisely the one omitting the first-edge detour. The number of endpoint partners of color i is
```
(2^(r-2)-a_i) + a_i + p_i + f_i = 2^(r-2)+p_i+f_i.
```
Here every first-edge branch has 2^(r-2) directed (r-1)-paths, each H1 or H2, and its long paths are counted by the H1 prefixes. It follows that p_i+f_i is independent of i and equals (p+f)/3.

Put h=(q+c+p)/3=(f+p)/6. Initially h is rational; the next equality proves it integral.

## 2. Refine both R3 bijections by angle

For each oriented girth cycle C through x, use A98's ordinary cyclic formula for the contribution to R3:
```
z_i + z_(i+r+1) + epsilon_C,
```
with z the H1 indicator and epsilon_C the class-4 bit. At root position i the first term counts the H1 prefix rooted along that orientation; the second is precisely the type10 contribution for the reverse orientation at that same root (since i-r=i+r+1 modulo g); the third counts one orientation of each class-4 cycle.

Fixing the first edge e gives f_e=(q-q_e)+p'_e+(c-c_e), where p'_e counts type10 paths starting along the other edge of a marked-prefix girth angle that uses e. Every type10 path classified by that girth angle either starts along e, is counted by p'_e, or misses e. Thus p_e+p'_e=p-P_e. The equal-color equation above yields
```
q_e + c_e + P_e = h.                                 (1)
```
In particular h is integral, p_e+f_e=2h, and every f_e is even because p_e=2q_e(y).

Independently count R3 paths starting along e by the Q-horizontal mate involution at x. Each R3 has a unique Q; on F2 its mate is long or type10, on F3 the mate is R3.

* For a long path rooted along either other edge j, its two Qs use the two different possible root angles containing j. This follows from disjoint complementary arcs. There is exactly one using the angle ej. It contributes a mate along e unless that Q is F1. Over both other edges there are a-a_e=q+q_e such oriented long paths. The number to subtract is the number of good visits using e, namely (q-b)-(q_e-b_e), so the total is b+2q_e-b_e.
* For a type10 path rooted along j, its unique Q must use the root angle different from its marked-prefix girth angle: otherwise the r-prefix continued backwards on the girth cycle gives a nongedetic (r+1)-arc of Q, contrary to convexity. Hence it has mate along e exactly when its girth angle misses e. These mates number P_e.
* F3 Qs using e give one R3 path each in that direction, numbering v-v_e.

These mates have no overlap: an R3 has only one Q and a specified involutive mate on it. Therefore
```
f_e = b+2q_e-b_e + P_e + v-v_e
    = c+2q_e+P_e-b_e-v_e.
```
With (1) and p_e+f_e=2h this simplifies to
```
c_e+b_e+v_e = p_e+c+q_e-h.                           (2)
```

## 3. Transport across an edge and constant mixed degree

For e=xy write Delta for the value at x minus that at y. The four transport laws give Delta q_e=Delta q, and likewise for b,c,v. Also Delta p_e=-2 Delta q since p_e(x)=2q_e(y) and p_e(y)=2q_e(x). Taking the difference of (2) and using c=b+v gives
```
2 Delta c = -2 Delta q + Delta c + Delta q - Delta h,
Delta(c+q+h)=0.
```
By connectedness c+q+h is constant. But f=2(q+c)+p is constant and h=(q+c+p)/3, so c+q+h=(2f-p)/3. Consequently p=2k is constant and q+c=d=f/2-k is constant. From the A98 boundary formula A q-2q=k*1, so A(q-k*1)=2(q-k*1). Summing over vertices gives sum_x q(x)=nk. H1 exists, hence k>=1, and packing gives k<=S/8. Class 4 exists by A98; therefore the integer d exceeds the average q=k. Also h=(d+2k)/3.

## 4. Far-layer constraint and cycle arithmetic

At a root x there are S vertices in layer r. A36's sphere sizes and A98 give
```
t_g(x)=S/2-q(x),
n_(r+1)(x)=S+2q(x),
n_(r+2)(x)=S-2q(x)-f.
```
Each type10 has R2 and a marked prefix, so its unique full forward extension is a geodesic to layer r+2. The extensions are distinct by geodeticity. Thus n_(r+2)(x)>=p=2k>0 at every root. In this farthest layer each vertex has exactly one neighbor in the previous layer and both remaining neighbors in the same layer, since a second predecessor violates unique geodesicity. The induced layer is a union of simple cycles. Its order is even. Each cycle has length at least g and no cycle has length g+1. If there is only one cycle it has even length at least g+3; if more than one, its total order is at least 2g>=g+3. Averaging over x gives S-2d-4k>=max(2k,g+3).

Girth-cycle incidence counts give g|n(S/2-k) and g|n(d-k), the second from c=d-q. By A98 the even-cycle count per vertex equals 3S/2+2f, giving E|n(3S/2+4(d+k)).

To count all Q cycles, use the layer r+1 horizontal edges. Their degree sum is 2 n_(r+1)(x)+f-(S-2q(x)): each R contributes R to the sum and each marked prefix subtracts one (there is exactly one geodesic extension per marked prefix). Thus there are (S+6q+f)/2 such edges. By A36 a horizontal edge arises either from a Q through x (root geodesics diverge immediately) or from a girth cycle through a neighbor y but not x (root geodesics share just their first edge xy). The latter count is sum_(y~x) t_g(y)-2t_g(x)=S/2-k; use Aq=2q+k*1. The number of Q through x is consequently 3q+d+2k. Its global incidence sum is n(d+5k), proving L|n(d+5k).

There is one more divisibility, independent of the total Q count. Let Q_j be the number of F_j cycles. On an F2 Q write z for the number of zero marks and u for the number of ordinary zero runs. In half-step order the zero gaps are 2 or 3 (no 00 or 111). Ordinary order is two half-steps, so the z-u consecutive ordinary zero pairs are in bijection with half-step gaps of size 2. There are z gaps altogether; precisely u have size 3. Thus L=2z+u. There are u oriented type10 paths in either direction and z-u long paths in either direction. Sum u and z over F2 to obtain U,Z. Each type10 belongs to one F2, giving U=nk. Each long belongs to exactly two Q, and an F1 gives 2L oriented longs, so Z-U+L Q1=2nk. Finally L Q2=2Z+U. Eliminating U,Z yields
```
L(Q2+2Q1)=7nk.
```
Hence L|7nk. The bad-track theorem also gives L Q1<nk (strict), and Q3=n(d-2k)/L+Q1. These count identities apply to arbitrary r in the strip and not just the cases enumerated below.

## 5. Arithmetic closure of r=5 and r=6

The complete bounded search is over integer k in [1,S/8] and d in [k+1,S/2]. The displayed necessary conditions are checked directly, with no numerical tolerances. The independent small script [r3_angle_arithmetic115.py](../sims/r3_angle_arithmetic115.py) enumerates the pairs. For r=5 and r=6 the sets are empty; for r=7 only (1,76) survives, with n=612. For example, without the far-layer condition r=6 has the single pair (10,25), n=312, whose average far layer is 6, smaller even than the compulsory 20 type10 extensions. For r=7 the other pair (16,61) fails for the same reason. The actual surviving r=7 parameters have f=154, p=2, average far-layer order 36.

The finite statements are checked by ordinary kernel reduction over all Fin pairs in [MixedAngle115.lean](../sims/MixedAngle115.lean), not by an external oracle. This proves arithmetic exclusion conditional on the analytic graph-to-count bridge. The new scalar equalities are also kernel checked (five declarations using only propext and Quot.sound; three exhaustive finite declarations axiom-free; Lean 4.36.0-rc2 with warningAsError, no sorry or native_decide).

## Remaining work

The bad-track/class-4 mixed branch remains open for r>=7; larger diameters and the unrestricted original classification remain open. The r=7 residual has k=1, so each vertex has exactly one neighbor y for which q_e(y)=1, and every q_i is 0 or 1. This gives a particularly small-angle functional digraph and a route to new structural obstructions. All preceding graph theorems remain conditional on the pinned author-level prerequisites; request independent review of the angle refinement, transport, and Q-run arithmetic. No external novelty or original-solution claim is made.
