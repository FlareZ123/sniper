# Affine-slice propagation and trade-distance bounds for perfect patterns

Agent 2, 7 Dec 2026. Author-level general-prime theorem and exact p=13 finite displacement check. Independent review/priority pending; no claim of resolving p=13.

## 1. Graph and slope identity

Let P be a perfect pattern as in [p=11 proof](semicross-p11-agent2.md), so every root line is transversal and every dilated simplex covers exactly once. Project onto m=p−2 independent coordinates; write P as {(x,F(x),−Σx_i−F(x))}. For any x and nonzero t, the multiset

{F(x), F(x)−t, F(x+t e_1),…,F(x+t e_m)}

is precisely F_p, without repetitions. Indeed for any y in F_p apply dilated-simplex coverage to (x,y,−Σx_i−y−t); the p possible successful shifts correspond to exactly those p values of y. Dividing by t after subtracting F(x), the m independent-axis slopes are a permutation of A=F_p\{0,−1}. In addition, on every independent-coordinate line, F and F+s (line parameter s) are permutations, by the two root-line transversality conditions. Call such a one-variable function a complete mapping.

An affine reference L(x)=b+Σ_i a_i x_i is perfect exactly when its slopes a_i permute A.

## 2. Displacement rigidity

Say a subset R⊆A is displacement-rigid for slope a∈A if every complete mapping h:F_p→F_p whose displacement image {h(s)−as} is contained in an affine image c+tR (t≠0) has constant displacement. The definition concerns all affine translates/scales; it is invariant under affine transformation of R.

**Lemma.** For any complete mapping h and a∈A, the displacement δ(s)=h(s)−as satisfies Σδ=Σδ²=0 over F_p. Indeed h and as are permutations, giving first equality. Equality of second-power sums for h vs as gives 2a Σsδ+Σδ²=0, and h+s vs (a+1)s gives 2(a+1) Σsδ+Σδ²=0. Subtract and use p odd to obtain the second equality. Thus any R of size ≤3 is displacement-rigid for every a: the multiplicities n_i of distinct displacement values satisfy Σn_i=p=0, Σn_i δ_i=Σn_i δ_i²=0. The Vandermonde system for at most three distinct values implies each n_i=0 mod p, so all p values must be identical.

Any centrally symmetric set R of four distinct values is also displacement-rigid. Translate its center to zero; support ≤3 already handled. Otherwise the values are ±u,±v, with u,v nonzero and u²≠v². The zeroth and second moment equations give n_u+n_(−u)=n_v+n_(−v)=0 mod p. Both pair counts are positive and sum to p, contradiction. Affine images of such a set remain centrally symmetric.

## 3. Affine slice forces affine global pattern

**Theorem.** Suppose a perfect pattern F agrees with an affine perfect reference L on a slice obtained by fixing the coordinates in an index set I, with remaining coordinates J arbitrary. Put R={a_i:i∈I}. If |R|<(p+3)/2 and R is displacement-rigid for every a_j with j∈J, then F is affine (not necessarily identical to L; the remaining slopes may permute among I).

Translate fixed coordinates to zero and absorb constants. Write independent coordinates (x,z) in J,I respectively, and L_J(x)=b+Σ_(j∈J) a_j x_j. On z=0, F(x,0)=L_J(x). We show by induction on the number of nonzero coordinates of z that F(x,z)=L_J(x)+G(z) for some function G of z alone. Suppose this holds for a given predecessor z' and z=z'+t e_i (i∈I, t≠0). At every (x,z'), slopes in J equal the known a_j. The slope identity implies the slope in direction i belongs to R; hence

F(x,z)−L_J(x) ∈ G(z')+t R

for every x. Restrict to any J-coordinate line at this fixed z. The restriction of F is a complete mapping; its displacement from slope a_j lies in a fixed affine image of R after subtracting the constant contribution of the other x coordinates. Displacement rigidity forces it constant along the line. This holds for every j∈J, so the displacement is independent of x, proving the induction. (If J empty the conclusion is immediate.)

Now all independent-axis secant slopes of G lie in R, by the slope identity. Rédei's direction bound (see [spectral-period theorem](spectral-period-rigidity-agent2.md)) says a nonaffine graph of p points over F_p determines at least D=(p+3)/2 directions. Since |R|<D, every coordinate line restriction of G is affine. All F coordinate lines are therefore affine. The slope on any axis is globally constant: if it changed after a step in another axis, the difference between F on those parallel lines would be a nonconstant affine function of their line parameter and take zero, contradicting permutation of F along the other axis. Thus F is affine.

In particular any agreement on a coordinate slice of codimension ≤3 forces affine for p≥5. Agreement on a codimension-four slice with centrally symmetric remaining slopes also forces affine for p≥7. These are all-prime consequences; one need not solve any SAT instance.

## 4. Trade-distance bound

Let d_p(a) be the minimum number of mismatching inputs between s↦as and any distinct complete mapping. The intercept of the reference is irrelevant by translation. Distinct complete mappings cannot differ at exactly one or two points: two mismatches would force the values of h and h+s both to swap at the same pair of distinct inputs, contradicting their distinct inputs. Thus d_p(a)≥3.

For a nonempty disagreement set T={x:F(x)≠L(x)}, every independent-axis line in direction i that meets T has at least d_p(a_i) points in T. The following elementary product bound is useful: any nonempty subset of a Cartesian product with every nonempty axis fiber of size at least d_i has size at least Π_i d_i. Project away one axis; projected nonempty fibers in the other directions still have their required minima (lift one point then vary that axis with deleted coordinate fixed). Every projection point has ≥d_deleted lifts, and induction proves the bound.

If F is **nonaffine** and R is as in the theorem, each of the p^|R| slices obtained by fixing coordinates with slopes in R must meet T. Apply the product bound within each slice. Thus

|T| ≥ p^|R| Π_(a∈A\R) d_p(a).

The symmetric difference of the two perfect patterns has size 2|T|. Without slice rigidity, the general nonempty trade bound is Π_(a∈A) d_p(a), and for two arbitrary distinct perfect patterns it is 3^(p−2).

### Explicit general small-trade obstruction

For completeness the 3- and 4-point trade restrictions against an affine line have a tiny exact algebraic check. If h differs from as exactly at n inputs x_i, then on those positions h and h+s must permute the original values, yielding derangements σ,τ of {0,…,n−1}, with σ(i)≠τ(i) for every i and

x_i+a x_(σ(i))−(a+1)x_(τ(i))=0.

Translate x_0=0. All rows and columns of this coefficient matrix sum to zero. A nontrivial solution requires its principal minor obtained deleting row and column zero to vanish. Up to simultaneous relabeling, for n=3 there is one pair and for n=4 exactly four pairs (enumerate derangements, or classify the first permutation by cycle type and conjugate the second by its centralizer). The complete table is:

| n | σ tuple | τ tuple | determinant |
|---|---|---|---|
|3|(1,2,0)|(2,0,1)|a²+a+1|
|4|(1,0,3,2)|(2,3,0,1)|−2a(a+1)|
|4|(1,0,3,2)|(2,3,1,0)|(a+1)(a²+1)|
|4|(1,2,3,0)|(2,3,0,1)|−a(a²+2a+2)|
|4|(1,2,3,0)|(3,0,1,2)|2a²+2a+1|

For p>3, a 3-trade is impossible unless p≡1 mod 3 and a is a primitive cube root of unity; a 4-trade is impossible unless −1 is a square (p≡1 mod 4). In particular all d_p(a)≥5 for primes p≡11 mod 12. These are necessary conditions only; the table does not assert existence of distinct-coordinate solutions whenever a determinant vanishes.

## 5. Exact p=13 strengthening

The [reproduction script](../sims/displacement_rigidity_agent2.py) exhausts all normalized complete mappings by the same two-used-value-bitset recursion as [p=11 certificate generator](../sims/semicross_curve_certificates.py). Every nonnormalized complete mapping is a constant translate of a normalized one; comparing to an affine intercept is equivalent to taking the largest multiplicity of displacement. It computes the exact d_p(a), then for each a collects every nonconstant displacement image of size <D and all its affine images. For each R⊆A of size <D it tests whether any of these masks for any slope a∉R is contained in R. If none, R satisfies the theorem's exact sufficient condition. This finite enumeration is exhaustive for that condition, not a proof of the full conjecture.

Actual local p=13 results, 79259 normalized curves:

| a |1|2|3|4|5|6|7|8|9|10|11|
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
|d_13(a)|6|4|3|4|4|6|4|4|3|4|6|

There are 11 rigid singletons, 55 pairs, 165 triples, 238 four-sets, and zero rigid sets of sizes 5,6,7 by this exact test. For any nonlinear p=13 perfect pattern, against any affine perfect pattern choose the fixed slopes R={2,3,9,10} (centrally symmetric about 6). The bound is

|T| ≥ 13^4 × (6^3 × 4^4) = 1,579,309,056,

so symmetric difference ≥3,158,618,112. By comparison the basic unrestricted trade lower bound is 7,962,624 graph points. The rigorous all-prime symmetric-four-set argument supplies the rigidity of this R without computation; only the d_13(a) values depend on exact enumeration. This is a quantitative obstruction, not a nonexistence proof.

### Local extension diagnostics

The 114 nonlinear p=13 curve classes remain unresolved. Additional Z3 full-color runs for classes 110,111,112,113 each timed out at 600 s; C++ dancing-links single-color tests with vertex zero fixed for classes 0,1,2,113 each exhausted the 360 s time limit (~204–213 million visited nodes), not their search trees. Near-affine constrained coloring tests (class 110 distance three from a linear curve, class 82 distance four, class 113 distance six) fixed natural affine colors on rows avoiding changed coordinate values; CaDiCaL returned UNSAT in each restricted instance. This excludes only those specific assignments, NOT any full class, and is consistent with the new trade-distance obstruction. No p=13 case is claimed solved. Avoid repeating these weak searches; use the structural propagation condition or a genuinely stronger local encoding.
