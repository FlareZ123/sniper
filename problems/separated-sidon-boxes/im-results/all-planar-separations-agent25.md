# All planar separations, higher-order boxes, and convex-body bounds

Continuation of [packing-density asymptotics](packing-density-asymptotic-agent25.md) for Nathanson arXiv:2608.07416v4 Problem 5. Candidate partial results, not a complete finite solution. All statements below impose separation on distinct unordered h-multisets of marks, with repetitions allowed.

## 1. Sharp planar integer theorem for all separations

For every real Delta>0 let S(Delta) be the minimum index of a full-rank sublattice of Z^2 whose nonzero vectors have Euclidean length >=Delta. Then, uniformly as min(m_1,m_2)/max(1,Delta) -> infinity,

max |A| = (1+o(1)) sqrt(m_1 m_2 / S(Delta)),

where A is a separated Sidon set in [1,m_1] x [1,m_2]. This includes all fixed Delta>0, all bounded but varying separations, and all divergent separations in the stated regime. It strengthens the preceding large-Delta result.

**Packing input.** Mazel, Stuhl and Suhov, [arXiv:1909.11648v3](https://arxiv.org/abs/1909.11648v3), Lemma 3.5, printed p.21, establish that the maximum density of a square-lattice Euclidean D-admissible configuration equals the density of a maximum-density admissible sublattice. Their notation S(D) denotes twice the minimal area of a non-obtuse integral triangle with all sides >=D, defined in equation (2.1). This equals the minimum admissible sublattice index by their section 2.1 and Lemma 3.5. Their result covers attainable distances; for any real Delta replace it by the smallest positive distance between integer points >=Delta (all constraints are unchanged). This also covers 0<Delta<=1 with S=1. The packing theorem is prior work; the reduction to separated Sidon maxima is the contribution here.

**Upper.** For fixed Delta and d=2 let c=1/S(Delta), C=ceil(Delta). If D is the difference set including zero from the preceding manuscript, its elements in prod[-s_i,s_i] can be repeated with integer coordinate periods 2 floor(s_i)+C. Cross-period separation is at least C>=Delta, so the maximal density theorem bounds their count by c prod(2s_i+C). Window integration gives

k^2 <= W [k/U + c prod(1+C/u_i)],

where U=prod u_i, W=prod(L_i+u_i), L_i=m_i-1. Take u_i=L_i^(3/4). For fixed Delta and min L_i->infinity this is k<=(1+o(1))sqrt(c L_1 L_2).

**Lower.** Choose an admissible integer sublattice of index S(Delta). The lattice-to-interval coding and dense-interval lemma in the preceding proof apply with minimum length Delta in place of one, giving k>=(1-o(1))sqrt(L_1 L_2/S(Delta)). They require only a fixed lattice and min L_i->infinity.

**Uniformity.** If Delta stays bounded, only finitely many lattice distance thresholds arise, so the preceding fixed-Delta convergence is uniform over them. If Delta->infinity, the continuous planar packing bound implies S(Delta)/Delta^2>=sqrt(3)/2. Conversely fix a rational unit-separated lattice of determinant arbitrarily close to sqrt(3)/2, and scale it by the smallest integer multiple of its common denominator which is >=Delta. This produces an integer sublattice of index (sqrt(3)/2+o(1))Delta^2, after taking the rational approximation arbitrarily close. Hence S(Delta)/Delta^2->sqrt(3)/2. The preceding manuscript gives the uniform-in-aspect-ratio divergent-separation asymptotic with exactly this coefficient. Every contrary sequence would have either a bounded subsequence or a subsequence tending to infinity, both impossible.

**Effective evaluation.** For any positive squared separation threshold T, enumerate Hermite-normal-form bases (a,0),(b,c), with a,c positive integers, 0<=b<a and ac<=ceil(sqrt(T))^2. Retain those with a^2>=T and, for every positive integer n with c^2 n^2<T, (cn)^2+dist(bn,a Z)^2>=T. The minimum ac is S(sqrt(T)). This is exhaustive: vectors with second coefficient n have y=cn, and their least possible |x| is dist(bn,a Z); n=0 is handled by a. The grid gives the stated finite index cutoff. For example S=1,2,4,5,8,9,10,12,15 at successive attainable T=1,2,4,5,8,9,10,13,17 respectively. The included exact Python checker computes these and other thresholds.

The argument generalizes to any fixed lattice ambient geometry for which an optimal packing is a sublattice: use coordinates in the ambient lattice, allowing constants for coordinate-period spacing. No assumption of optimal sublattice in arbitrary dimensions is made.

## 2. All h: general packing bounds and matching order

Fix d and h>=2. Normalize real separation to one, with unrestricted and lattice packing center densities lambda and lambda_lat. Let V=prod L_i with min L_i->infinity. Write M_h for the extremal size.

Lower: M_h >= (1-o(1))(lambda_lat V)^(1/h).

For each fixed rational admissible lattice of determinant D0, the same dense interval coding gives an image E of size (1-o(1))Q with Q~V/D0. The dense-interval argument applies to B_h instead of ordinary Sidon: take q prime, a primitive element theta of F_{q^h}, and exponents b_t satisfying theta+t=theta^(b_t), t in F_q. Equality of two h-sums of exponents modulo q^h-1 implies equality at theta of the two monic degree-h polynomials prod(X+t_i). Their difference has degree <h, while theta has degree h, so they are identical. Thus these q exponents, represented by integers in [0,q^h-2], form a B_h set. With q=(1-o(1))Q^(1/h) and q^h-1<=Q-R, the earlier random shift retains (1-o(1))q marks. Lattice-to-interval lifting preserves B_h, and distinct sums have norm >=1. Take the supremum over admissible rational lattice densities as before.

Upper, h=2g even:

M_h <= ( ((g!)^2 g^d lambda + o(1)) V )^(1/h).

To see this, assume k>=h (otherwise trivial). Consider all g-element subsets X of A (no repeated marks) and their sums x_X. The B_h condition implies the B_j condition for j<=h by adding copies of any fixed mark, so these sums are distinct. For disjoint X,Y the differences x_X-x_Y are nonzero and form a unit-separated set: a close pair implies equality of h-multisets X union Y' and X' union Y; cancel signed multiplicities, and disjointness forces X=X',Y=Y'. Counting these differences in [-gL_i,gL_i] first gives k=O(V^(1/h)), because the number of disjoint ordered pairs is binom(k,g)binom(k-g,g), asymptotic to k^h/(g!)^2 as k grows.

Define f as the sum of translated window indicators at the g-subset sums, with windows [0,u_i] and U=prod u_i. Its integral is binom(k,g)U and its support volume W=prod(gL_i+u_i). Pairs with intersecting X,Y number O_h(k^(2g-1)) and each contributes at most U to integral f^2. The remaining pairs have separated distinct differences, hence their window overlaps contribute at most lambda prod(u_i^2+u_i). Therefore

binom(k,g)^2 <= W [ O_h(k^(2g-1))/U + lambda prod(1+1/u_i)].

Choose u_i=L_i^(1-eps), 0<eps<1/h. Then W~g^d V and W k^(h-1)/U=O(V^(eps+(h-1)/h))=o(V). The stated bound follows. For fixed integer separation on Z^d replace lambda by the maximum density of Delta-separated integer packings, using the period-padding proof above; lower uses the best sublattice density. In dimension 2 both densities are 1/S(Delta).

Upper, h=2g+1 odd: set r=g+1,s=g. Use differences of sums of disjoint r- and s-element subsets. Each is determined by its signed multiplicities; all are distinct and pairwise unit-separated by the same h-multiset argument. There are binom(k,r)binom(k-r,s) such differences, contained in prod[-s L_i,r L_i]. Periodic repetition bounds their number by lambda prod(h L_i+1). Hence M_h <= ((r!s! h^d lambda + o(1))V)^(1/h). Fixed integer separation works with the analogous integer packing density.

These bounds identify the growth exponent 1/h for every order and dimension; for h>2 leading constants are not generally matching.

## 3. Convex bodies: stronger upper bound and a disk construction

Let K be a compact convex body with interior in R^d, t->infinity, and V=t^d vol(K). For even h=2g, the upper bound from section 2 remains valid for tK. Replace the support volume W by vol(gtK+[0,u]^d), with u=t^(1-eps). This is (g^d+o(1))V: after scaling by t the added cube shrinks, and a convex body has continuous volume under such enlargements. The rough k=O(V^(1/h)) follows by bounding K in a fixed box. The same proof works for fixed integer separation with discrete packing density. For odd h=2g+1, the stronger shape-dependent upper bound is

M_h <= ( (r!s! lambda vol(rK-sK)+o(1)) t^d )^(1/h).

Indeed divide t(rK-sK) into axis cubes of side l=t^(1/2); the number intersecting the body is at most (1+o(1))t^d vol(rK-sK)/l^d, by the same enlargement argument. Each contains at most lambda(l+1)^d separated vectors. For h=2 the upper constant sqrt(lambda) relative to sqrt(V) is valid for every convex K, not merely boxes.

For a planar disk of radius R with real unit separation, choose a unit triangular lattice Lambda (determinant sqrt(3)/2) and an odd prime p>(2+o(1))R with p/R->2. The disk lattice points inject into Lambda/pLambda because nonzero period vectors have length >=p>2R. The quotient is F_p^2, with the Sidon parabola {(x,x^2):x in F_p}; equality of pair sums determines the sum and product of two parameters in odd characteristic, hence the unordered pair. A random translate of this parabola retains in the image of the disk an average of (# lattice points)/p marks. Since # points=(2pi/sqrt(3)+o(1))R^2, there is a lift of size (pi/sqrt(3)+o(1))R. Lattice sums are separated by one. Thus for disks

(pi/sqrt(3)+o(1))R <= M_2 <= (sqrt(2pi/sqrt(3))+o(1))R.

The lower constant is about 95.2% of the upper. It improves the simple inscribed-box lower bound and gives a route toward more general convex shapes. The same method gives equality of leading constants for convex fundamental cells of optimal packing lattices (d=2): the cell tK is nearly injective into the quotient by pLambda for p/t->1, after a negligible dilation of the period. No sharp disk constant is claimed.

## Status

The planar integer-box h=2 asymptotic is now sharp for every separation in the wide-box regime. Exact finite maxima, general convex-body sharp constants and h>2 sharp constants remain open. Prior packing theorems and classical finite-field B_h constructions are dependencies; their original results are not counted as new. Independent review and broader priority assessment pending.
