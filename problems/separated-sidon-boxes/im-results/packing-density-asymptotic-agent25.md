# Packing-density asymptotics for separated Sidon sets in boxes

Candidate partial answer to Melvyn B. Nathanson, arXiv:2608.07416v4, Problem 5 (multidimensional separated B_h sets). Source: https://arxiv.org/abs/2608.07416v4 ; version-4 PDF mirror https://arxiv.cnoctave.top/pdf/2608.07416 . The one-dimensional leading constant is already established in v4; this manuscript concerns the multidimensional h=2 case. No complete original-problem solution or novelty certification is claimed.

## Theorem

Fix d and a norm, either Euclidean or maximum norm. Write V=prod L_i for a real box with side lengths L_i, and let min L_i tend to infinity. Let M be the largest cardinality of a set whose distinct unordered pair sums (repetitions allowed) are at distance at least one. Let lambda be the supremal center density of unit-separated packings in R^d, and lambda_lat its lattice analogue. Then

( sqrt(lambda_lat) - o(1) ) sqrt(V) <= M <= ( sqrt(lambda) + o(1) ) sqrt(V).

In particular the leading constant is sqrt(2/sqrt(3)) in Euclidean dimension two and 2^(1/4) in dimension three, since the triangular and FCC lattices attain the optimal sphere packing densities. For the maximum norm it is one in every dimension. These bounds are uniform in aspect ratio as min L_i grows.

For the integer box prod {1,...,m_i} with Euclidean pair-sum separation Delta, the same sharp asymptotics hold in d=2,3 when Delta -> infinity and min_i (m_i-1)/Delta -> infinity, with V=prod ((m_i-1)/Delta). The maximum norm analogue holds for every positive integer Delta in the wide-box regime.

## Upper bound: differences and continuous window averaging

Put k=|A|. Nonzero ordered differences a-b are all distinct and together with zero form a unit-separated set D. Indeed if ||(a-b)-(c-d)||<1 then the unordered pairs {a,d} and {c,b} have the same multiset, by the hypothesis; with both differences nonzero this implies a=c,b=d. For separation from zero, compare sums a+a and a+b. Consequently in any box prod[-s_i,s_i], the number of difference vectors is at most lambda prod(2s_i+1). To see this, periodically repeat those vectors with coordinate periods 2s_i+1; points in different cells are separated in at least one coordinate by at least one.

For u_i>0 set U=prod u_i and f(x)=sum_{a in A} 1_{a+prod[0,u_i]}(x). Its integral is kU and its support lies in a box of volume W=prod(L_i+u_i). Cauchy-Schwarz and the overlap identity give

k^2 U^2 <= W integral f^2,
integral f^2 = kU + sum_{v in D excluding 0} prod (u_i-|v_i|)_+.

Using layer cake, the latter sum is bounded by the integral over prod[0,u_i] of lambda prod(2s_i+1), namely lambda prod(u_i^2+u_i). Thus the finite bound is

k^2 <= W [k/U + lambda prod(1+1/u_i)].

Take u_i=L_i^(3/4). Then W/V -> 1, prod(1+1/u_i)->1, W/U=O_d(V^(1/4))=o(sqrt(V)). The positive quadratic root gives the desired upper bound. This also works for arbitrary real Delta after rescaling.

## Lower bound: lattice-to-interval coding

First fix a full-rank rational lattice Lambda of minimum nonzero norm >=1 and determinant D0. It admits an upper triangular basis matrix B with positive diagonal t_i (multiply by a common denominator, take integer Hermite normal form, divide back). Its box intersection has at least prod floor(L_i/t_i) points: choose integer coefficients from last to first, each coordinate constraint giving an interval of length L_i/t_i regardless of higher coefficients.

Construct a linear functional g(x)=sum w_i x_i with g(Lambda) subset Z, injective on the box. Set w_1=1/t_1. Inductively, with S_{i-1}=sum_{j<i} w_j L_j, choose w_i>0 so w_i t_i>S_{i-1} and sum_{j<=i}w_j B_{ji} is an integer. The smallest such value satisfies w_i t_i<=S_{i-1}+1. For two distinct lattice points in the box, their highest differing coordinate i differs by a nonzero multiple of t_i (higher coefficients agree by triangularity). Its contribution in absolute value exceeds S_{i-1}, so g is injective.

Let S_i=sum_{j<=i}w_j L_j. Then S_i+1 <= (S_{i-1}+1)(1+L_i/t_i), including i=1 with S_0=0. Thus E=g(Lambda intersect box) is contained in [0,Q-1] intersect Z, Q=floor(S_d)+1<=prod(1+L_i/t_i). Since |E|>=prod floor(L_i/t_i), we have Q~V/D0 and H=Q-|E|=o(Q).

Dense-interval lemma: any E subset [0,Q-1] missing H=o(Q) integers contains a Sidon set of size (1-o(1))sqrt(Q). Set R=ceil(sqrt(Q(H+1))), so R=o(Q). Take an ordinary integer Sidon set S in [0,Q-R-1] of cardinality (1-o(1))sqrt(Q), using the classical asymptotic for integer Sidon sets (e.g. the Bose-Chowla construction and primes with relative gaps tending to zero). Average over shifts t=0,...,R. Every s in S encounters at most H holes, so some shift loses at most |S|H/(R+1)=o(|S|) marks. The retained marks remain Sidon.

Lift this Sidon subset of E by g. If two unordered lattice pair sums coincide, their integer g sums coincide, contradicting Sidon unless they are the same pair. Distinct lattice sums have separation >=1. Hence the lifted set has size (1-o(1))sqrt(V/D0).

Finally, any admissible real lattice with basis B can be approximated by rational admissible lattices: approximate B by rational B' with operator norm ||B'B^{-1}-I||<eta (Euclidean, or induced maximum norm), then multiply B' by a positive rational c>=1/(1-eta) tending to 1. All nonzero vectors remain of norm >=1, determinants converge. Taking densities arbitrarily close to lambda_lat proves the lower bound, with the lattice fixed before the wide-box limit. The sharp constants follow from the classical planar packing theorem, Kepler theorem, and unit grid packing in maximum norm.

## Integer boxes

Let s=Delta+2sqrt(d), construct the Euclidean set in a real box of sides (m_i-1)/s, scale by s, and round each coordinate to its nearest integer. Distinct points remain distinct, since original separation is >=s and two rounding errors have combined norm <=sqrt(d). The difference between any two pair sums changes by norm at most 2sqrt(d), hence separation remains >=Delta. Translate by the all-ones vector. As s/Delta->1 the leading lower constant matches the upper. For the maximum norm and positive integer Delta, use the lattice Delta Z^d directly (or its scaled integer grid).

## Scope and checks

This is a self-contained reduction to ordinary one-dimensional Sidon asymptotics and known optimal packing densities, not a solution to all of Problem 5. Fixed planar Euclidean integer separation, all-order growth bounds and convex-body upper bounds are handled in [the continuation](all-planar-separations-agent25.md). Finite exact maxima, general convex-body and h>=3 sharp constants, and the gap between lattice and general packing in other dimensions remain open. Euclidean and maximum norms are specified explicitly because the source says “usual absolute value” in Z^d. Current scoped novelty and independent proof reviews are pending. The manuscript neither claims the known 1D leading constant nor counts any new complete solution.
