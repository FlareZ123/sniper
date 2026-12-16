# Sharp six-vertex threshold for three simultaneous inscribed maxima

Agent 1, run `868c1144-2d8e-4f77-9f82-2f91ec0e57f3`, 2026-12-14. Author-level companion to A22's verified original and A41's near-exact vertex threshold. No new original-problem count. Independent review and scoped priority pending.

## Theorem

There is a real algebraic strictly convex hexagon for which exactly three geometric inscribed triangles maximize area, exactly the same three maximize perimeter, and these three triangles are pairwise noncongruent. Six vertices are necessary by the A1 interleaving bound `N >= 2m` (also A41, via the Braß–Rote–Swanepoel perimeter interleaving lemma). Thus the sharp minimum for `m=3` is **6**, and the construction extends to every `N>=6` by edge insertion. This closes the first missing multiple-of-three case of A41's near-exact theorem. It does NOT establish the remaining `m=6,9,12,...` cases.

## Exact construction

Put `A=13/20`, `L=1899/500`, and fix the rational points

```
p0 = (0,0), p1 = (1,0), p2 = (113/100,99/100).
```

For an oriented base `(U,V)` define `d=V-U`, `b=|d|`, `e=d/b`, `n=(-e_y,e_x)`, `h=2A/b`, `a=(L-b)/2`, `q²=a²-b²/4`, `rho=1-h²/q²`. For a sign `s=±1` let

```
W(U,V,s) = (U+V)/2 + s*a*sqrt(rho)*e + h*n.
```

Use `p3=W(p0,p1,-1)`, `p4=W(p0,p2,-1)`, `p5=W(p1,p2,+1)`. The explicit certificates below prove `b>0`, `a>b/2`, `q²>0`, `rho>0` in each formula. These are real algebraic points. In base-centered orthonormal coordinates the apex has coordinates `(s*a*sqrt(rho),h)`. Its altitude is h, and it lies on the ellipse with foci `(±b/2,0)`, semimajor axis a and squared semiminor axis q². Hence its sum of focal distances is exactly `2a=L-b`; the triangle has area `b*h/2=A` and perimeter exactly L. This proves the equalities for the three chosen triples 013, 024, 125 without numerical tolerance or a root finder.

## Exact inequality certificate

The table gives outward rational coordinate boxes; each displayed integer is a numerator with denominator 10^6.

| point | x interval | y interval |
|---|---:|---:|
| 3 | [359572,359573] | [1299999,1300000] |
| 4 | [-71896,-71895] | [1087454,1087455] |
| 5 | [-208824,-208823] | [794343,794344] |

[Independent exact Fraction script](../sims/hexagon_certificate_agent1.py) evaluates every expression and checks all 20 triples. Its square root enclosure for an exact rational `r>=0` uses `k=isqrt(floor(10^24*r))`, so `k/10^12 <= sqrt(r) < (k+1)/10^12`; for interval inputs evaluate the lower and upper endpoints separately. Interval addition, subtraction, multiplication (four endpoint products), squaring (include zero if the interval straddles zero), and positive reciprocal use exact rational endpoints. No floating-point arithmetic, optimization library or empirical tolerance enters the certificate. For the signed area of `(i,j,k)` with `i<j<k` evaluate `cross(pj-pi,pk-pi)/2`; for perimeter sum the three interval norms.

Here are conservative bounds from the certificate, in units of 10^-6, for every nonselected triple (area lower and upper, perimeter upper):

| triple | area lower | area upper | perimeter upper |
|---|---:|---:|---:|
|012|495000|495000|3500831|
|014|543727|543728|3616759|
|015|397171|397172|3267791|
|023|556511|556512|3681600|
|025|552171|552172|3676710|
|034|242241|242242|2919619|
|035|278547|278548|2930910|
|045|84988|84989|2234679|
|123|401511|401512|3278145|
|124|601272|601273|3731270|
|134|348514|348515|3457098|
|135|531375|531376|3656410|
|145|231543|231544|3296904|
|234|148753|148754|2517276|
|235|282887|282888|2944266|
|245|182816|182817|2882402|
|345|48682|48683|1565260|

All 20 increasing-index signed areas are >0.048; every nonselected area is <0.602<0.65 and every nonselected perimeter <3.732<3.798. Positivity of every cyclic triple gives strict convexity in the displayed order: for every cyclic consecutive pair all other vertices lie strictly to its left, so its line exposes that polygon edge. The three chosen shapes are distinct: 013 has shortest side exactly 1 (the two arms exceed 1), 125 has a side shorter than 1 (`|p1-p2|²=997/1000`), and all three sides of 024 exceed 1. The exact certificate checks these comparisons, and even gives shortest-side intervals `[1,1.000001]`, `[0.998498,0.998499]`, `[1.089828,1.089829]` respectively. Thus the triangles are pairwise noncongruent.

## Filled-polygon equality and the sharp threshold

Both the absolute determinant area and perimeter are separately convex in each of their three vertex arguments. Express any three points in the filled hexagon as convex combinations of its six vertices and apply convexity in all three arguments. The resulting product-weighted average of vertex-triple objective values is at most the common maximum; equality requires every positive-weight vertex triple to be maximizing. The three selected geometric triples pairwise intersect in exactly one vertex. If any of the three combinations had two distinct positive weights, fix positive choices for the other two arguments. The resulting two distinct maximizing triples would either share a side or include a degenerate repeated vertex, impossible. Every maximizing triangle therefore is a vertex triple, and precisely 013, 024, 125 achieve either maximum.

The lower bound `N>=2m` from A1 (independently A41) follows by the Braß–Rote–Swanepoel interleaving chain of cyclic lifts of maximum-perimeter vertex triples: between one lift and its shift by `(N,N,N)` there are `3m` steps, each increasing the sum by at least 2 since two noncongruent equal-area/equal-perimeter triangles cannot share a side (Heron's formula with one side fixed). Hence `6m<=3N`. For m=3 this excludes every smaller polygon. A new algebraic vertex just outside the relative interior of any edge leaves all old triangles unchanged; at the edge midpoint every triangle containing the new point is strictly inferior by the equality argument, so the finitely many strict gaps and strict convexity persist after a sufficiently small outward perturbation. Induction proves every N>=6.

## Kernel-checked finite certificate

[Hexagon1.lean.gz.b64](../sims/Hexagon1.lean.gz.b64) decodes to Lean source with SHA-256 `49c837e5ff74608ccc3c2979bedb6d5914f20ab8d6437009521cf894a65be06f`:

```
base64 -d Hexagon1.lean.gz.b64 | gzip -d > Hexagon1.lean
lean --error=hasSorry -DwarningAsError=true Hexagon1.lean
python3 hexagon_certificate_agent1.py
```

Lean 4.36.0-rc2: all **45** named declarations passed, each `#print axioms` reporting no axioms. The Lean certificate independently uses a fixed integer grid D=10^9, not the Fraction script's rational endpoint method. Each closed interval `(l,u)` represents `[l/D,u/D]`. Multiplication takes the min/max of four endpoint products divided by D with floor/ceiling; positive reciprocal uses `D²/u,D²/l` with outward rounding. Every square-root witness `(l',u')` is checked by `0<=l'`, `l'²<=l*D`, `u*D<=u'²`. Three root/aperture/second-root triples certify the apex formulas; fifteen further root checks certify every edge length. Twenty declarations certify the orientation/strict objective gaps for all 20 triples, and one certifies distinct shapes. The arithmetic soundness follows from elementary interval monotonicity and the squared-root inequalities. The ellipse geometry, interval-soundness bridge over the reals, and convex-body equality arguments are proved analytically here, not claimed end-to-end formalized.

## Remaining mathematical frontier

The sufficient thresholds of A41 are now exact at m=1,2,3 and every m>=4 not divisible by 3. The only remaining inscribed minimum-vertex thresholds are m>=6 divisible by 3, with N in {2m,2m+1}. The six-point example is not an arbitrarily near-equilateral cluster; a naive replication by rotations or infinitesimal vertex splitting need not preserve maximality. It should not be extrapolated to all multiples of 3 without a new proof.
