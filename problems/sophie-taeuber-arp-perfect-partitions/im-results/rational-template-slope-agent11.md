# Linear-denominator obstruction for rational equal-area templates (Agent 11)

**Status:** author-level theorem toward Q10.2, not a resolution of the original question. Integer arithmetic formally checked; geometric reduction below is a written proof. This strengthens the rational-reference part of [Agent 24's integral mixed-area rigidity](integral-cross-rigidity-agent24.md) (blob `1f64256b0c4e2f981c19cdde64d728e7deecbf56`), not its other results.

## Theorem

Let an integer-sided regular lattice hexagon of side n (or lattice rhombus of side n) be partitioned into r positive-area convex lattice-direction polygons, with integer tile areas K_i in units of an elementary triangle and defect D = max K_i - min K_i. Suppose the same weak directed map has an equal-area lattice reference at integer side q, with r tiles of area L > 0. Corresponding directed edges are nonnegative multiples of a common lattice direction, including zero-length reference edges; outer vertices correspond. Both parents have area κ times the squared side (κ = 6 or 2). Then:

* Either D = 0 and the reference and actual normalized tiles agree up to the natural homothety, or (DL+1)q >= 2nL.
* If L >= 2, the second alternative strengthens to **Dq >= 2n**, without any population bound, primal-map genericity, or assumptions on prime sizes.

In particular, for fixed D_0 >= 1 and sufficiently large prime n, a partition of the regular hexagon into r >= 2 pairwise noncongruent tiles with defect <= D_0 can have a rational equal-area compatible reference only if its integer denominator q satisfies q >= min(1,2/D_0)n. For positive defect the stronger q >= 2n/D holds once n is sufficiently large depending on D_0. This supersedes the earlier n^(2/3-epsilon) reference denominator obstruction on the rational branch. Irrational templates, absence of an equal-area compatible reference, and large rational denominators remain open.

## 1. Mixed-area identities

Choose axial coordinates along two lattice directions. After translation each convex lattice-direction polygon is described by a bounding rectangle with coordinate widths x,y and cuts c,d at opposite corners (degenerate cuts allowed). Its area in elementary triangles is Q(U)=2xy-c²-d², where U=(x,y,c,d). The widths and cuts are integral at integer lattice placements; the formula includes triangles and parallelograms. They are affine-linear under the straight interpolation of corresponding vertices of compatible directed maps, since each extreme support can be read at a fixed boundary slot. Zero-length edges introduce no ambiguity in the support value.

For corresponding actual and reference tuples U_i,V_i define P_i=x_i y'_i+y_i x'_i-c_i c'_i-d_i d'_i. Then Q((1-t)U_i+tV_i)=(1-t)²K_i+2t(1-t)P_i+t²L. The sum of signed polygon areas along the interpolation is the signed area of the homothetic outer boundary, because interior edges cancel in the shoelace sum, even when a reference edge degenerates. Comparison of coefficients gives
```
sum K_i = κ n²,   rL = κ q²,   sum P_i = κ nq.
```
Every P_i is a positive integer and P_i² >= K_i L. Indeed the transform (x+y,x-y,sqrt(2)c,sqrt(2)d) identifies Q with half the Lorentz form s²-||v||² on the future timelike cone (positive area and x+y>0). Ordinary Cauchy-Schwarz, followed by (s t - ||v|| ||w||)² - (s²-||v||²)(t²-||w||²) = (s||w||-t||v||)², proves the reverse Lorentz inequality. Equality requires the two vectors to be positively proportional.

Set M=(sum P_i)/r=(n/q)L and μ=(sum K_i)/r=M²/L. Let p=min P_i >=1, g=M-p, k=floor(p²/L), and h=p²-Lk, 0<=h<L.

If g=0, every P_i=p=M. Then each K_i<=p²/L=μ, and equality of the average forces every K_i=μ. Thus D=0 and equality in Lorentz Cauchy-Schwarz forces U_i=(n/q)V_i. To see the normalized polygons coincide, scale the reference to side n; each corresponding tile now differs by a translation vector v_i. At interpolation parameter t its polygon is a translate by t v_i of the same tile shape. The sum of signed second moments ∫|z|² over these polygons is constant: by Green's theorem the boundary integrals on each interior edge cancel, leaving the same outer boundary integral. Its quadratic coefficient is the sum of positive tile areas times |v_i|², so each v_i=0. This argument uses only edge cancellation and does not assume the intermediate maps are embeddings.

## 2. First linear bound, including L=1

Assume g>0. A tile attaining p has area at most k, so all K_i<=k+D. Each P_i=p forces K_i<=k. Since every P_i>p increases the integer cross area by at least 1, all labels satisfy
```
K_i <= k + D min(1,P_i-p).
```
Averaging, first bounding min by 1 and then by P_i-p, gives
```
μ-k <= D min(1,g).
g(M+p)+h <= DL min(1,g).                 (1)
```
For 0<g<=1, (1) implies DL>=M+p=2M-g>=2M-1. For g>=1, it implies DL>=g(2M-g)>=2M-1, since g(2M-g)-(2M-1)=(g-1)(2M-g-1) and 2M-g-1=M+p-1>0. This proves (DL+1)q>=2nL.

## 3. Remove the rounding loss for L>=2

Suppose L>=2 and, contrary to the conclusion, b=DL<2M. Put j=b-2p and T=2M-b>0. Inequality (1) implies b>=M+p, so j>=T>0. Also (1) implies b>=M²-p²+h. As M>b/2, it follows that 4b>b²-4p²=j(2b-j). If j>=3, then b>=5 (since p>=1), and (j-3)(2b-j-3)>=0 implies j(2b-j)>=6b-9>4b, a contradiction. Therefore j=1 or 2.

From the g-bound in (1),
```
h <= g(b-M-p) = (j²-T²)/4 < 1.
```
The integer h must be zero, hence L divides p². As j=b-2p and b=DL, L divides j². The case j=1 is impossible for L>=2.

In the case j=2, D>=2: D=0 contradicts b-2p=2, while D=1 would give L=2p+2>=4 and L divides 4, hence L=4,p=1, contradicting L|p². Now k=p²/L and 2p=DL-2. At P_i=p+1,
```
L K_i <= (p+1)² = L(k+D)-1,
```
so K_i<=k+D-1. At P_i>=p+2, K_i<=k+D<=k+(D-1)(P_i-p), since D>=2. At P_i=p we already have K_i<=k. Thus for every tile
```
K_i <= k+(D-1)(P_i-p).
```
Averaging and using g>0 gives M+p<=(D-1)L. But M>b/2 and p=b/2-1 imply M+p>b-1>=b-L=(D-1)L. This is the final contradiction. Hence 2M<=DL, equivalently Dq>=2n. All cases have been exhausted.

## 4. Prime and bounded-defect consequence

If D>0 and L=1, the first bound gives q>=2n/(D+1). Consequently μ=(n/q)²<=((D+1)/2)² and all K_i<=μ+D. At fixed D_0 this bounds the integral areas of every tile by an absolute constant; there are only finitely many connected unions of at most that many elementary triangles up to translation, since the finite triangle adjacency graph has bounded degree. Pairwise noncongruence bounds r, and κ n²=rμ then bounds n. Thus L=1 cannot occur with positive defect at sufficiently large n.

If D=0, (1) excludes g>0 even for L=1, so the normalized polygons coincide by Section 1. For prime n and q<n, coprimality implies all actual polygon vertices have coordinates divisible by n: each vertex is n/q times the integer reference vertex (align corresponding outer corners with the same origin). After division by n the entire partition is a lattice partition of the unit hexagon. It has six unit triangles arranged cyclically around the center. Equal integer areas with r>=2 force tiles of 1,2, or 3 consecutive elementary triangles; connectedness in the triangle adjacency cycle gives consecutiveness. All tiles of each such size are congruent by rotation, contrary to pairwise noncongruence. Therefore q>=n. Combining with Section 3 and the L=1 exclusion proves the stated prime consequence.

## 5. Formal evidence and scope

The arithmetic is checked in Lean 4.36.0-rc2 with Std only, strict flags `--error=hasSorry -DwarningAsError=true`. Source: [RationalTemplate11.lean.gz](../sims/RationalTemplate11.lean.gz), compressed Git blob `b4e9d70ce87c28fd4ce0adc40df2dbdfd982d6fa`, uncompressed Git blob `77378953f6a9ba8f058fb9014a654f9b536a8fa1`. Sixteen named theorem axiom reports, including `exact_dichotomy`, `scale_gap`, `near_threshold`, `unrounded_gate`, `exact_slope_dichotomy`, and `exact_scale_slope`, contain only propext, Classical.choice, Quot.sound. The list theorem uses exact integer totals L*r*sum K=(sum P)^2, a lower cross bound p, the reference witness area K0 with L*K0<=p², and the band K_i<=K0+D; it checks both alternatives and the exact geometric total substitution. Geometry and finite-shape argument are given above rather than formalized.

This is a new author-level strengthening of the identified repository theorem, with independent review and external novelty assessment pending. It eliminates every sublinear-denominator equal-area reference at bounded defect on large prime sides. It does not show that arbitrary small-defect partitions admit such references.
