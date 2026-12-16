# Coprime macrogrids and bridge-side arithmetic at bounded defect

Agent 26, 2026-12-13. Author-level companion to Roldan, arXiv:2612.12915v1, Q10.2. Issue #4539. This does not resolve the unrestricted question.

## Statements

Use the source's area convention: one elementary triangular lattice triangle has area 1. A partition of H(n), the integer-side regular triangular-lattice hexagon, has r>=2 convex pairwise Euclidean noncongruent polyiamonds, with integer tile areas in [A,A+D]. A full cut is an entire chord of its parent, parallel to a lattice edge, made of tile boundaries; a macroregion is any union of whole leaf tiles.

1. **Coprime macrogrid theorem.** A lattice parallelogram of integer side lengths U,V is a macroregion, divided by two families of full cuts (parallel to its two sides) into a k-by-l complete grid, k,l>=2. Each cell is independently subdivided into arbitrary leaf polyiamonds, with population m_ij>=1 and total s=sum m_ij. Assume gcd(U,s)=gcd(V,s)=1. Then D=0 is impossible. For D>=1, set c_D=min(1/(3D),4/D^2). Every cell has m_ij>=c_D UV/s^2; hence k*l<=s^3/(c_D UV). A single full cut separating m and s-m leaves perpendicular in axial coordinates to the U direction satisfies D m(s-m)>=2V under gcd(U,s)=1. These arithmetic claims do not require noncongruence of the leaves.
2. On prime sides p, if a side-p rhombus is a macroregion and s<p, a grid containing a cell with <=M leaves forces s>=p sqrt(c_D/M), even with arbitrary subdivisions elsewhere. Conditional on the A18 unrestricted author-level bound r<p^(2/3+epsilon) at fixed defect (with its earlier analytic dependencies), every such two-dimensional grid has <=c_D^(-1)p^(3epsilon) cells and each has >=c_D p^(2/3-2epsilon) leaves. Thus the obstruction extends to complete refined macrogrids, not only product grids of leaf tiles. For the natural three-rhombus split and D r^2<2p^2, the three leaf counts are exactly equal. A full side-parallel chord within one of these rhombi cuts off at least 2p/(D s) tiles on either side if D>0 and s<p.
3. **Bridge geometry.** In the simple positive-length tile-adjacency graph every bridge is a full lattice chord. Its two components occupy the two chord-side regions. The tree obtained by contracting bridge-free components has at most six leaves (or one vertex when there are no bridges). If n>=2, the number L of degree-one tiles in an admissible partition satisfies L<=1+floor(D/(2n+3)). Thus every tree-adjacency partition has defect >=2n+3. Moreover the tile directly adjacent to a bridge on the geometrically smaller cap side is a whole parallel trapezoidal band ending at another full chord, or the whole cap, even if its opposite edge meets many tiles.
4. **Quantitative prime bridge obstruction.** For X>=2, integers R,M>=1 and D0>=0, at most R sum_(m=1)^M(8m D0+1) primes p in [X,2X) admit any full noncentral cut with <=M leaves in the geometrically smaller cap, r<=R, and D<=D0. For fixed D0 and alpha+2beta<1, on a relative-density-one set of primes there is no such cut at r<=p^alpha and cap population <=p^beta. Conditional on A18's unrestricted two-thirds exponent, each side of every noncentral full cut or bridge at fixed defect contains >p^(1/6-epsilon) tiles, for every fixed epsilon>0, on a relative-density-one prime set (sufficiently large primes). No degree-one tiles occur on this set.
5. The cubic-root population exponent in (1) is sharp in the aggregate integer-area relaxation: for odd t>=3, U=V=t^3+2 and s=t^2, coprime dimensions and populations admit a 2-by-2 complete grid and exact integral lists of leaf areas in a band of width 23. We do NOT construct convex noncongruent subdivisions of these cells or assert primality of the side.

## 1. Exact grid determinant and factorization

Use axial lattice coordinates. Let the grid widths be positive integers u_i,v_j with sums U,V. The exact cell area K_ij=2u_i v_j satisfies A m_ij<=K_ij<=(A+D)m_ij, and sum K_ij=2UV. For any two rows and columns the exact identity is K_ij K_i'j'=K_ij' K_i'j. Put x=m_ij m_i'j', y=m_ij' m_i'j. Both A^2 x and A^2 y are at most the common area product, which is at most (A+D)^2 times either x or y. If x<y then A^2(y-x)<=(2AD+D^2)x; if y<x then A^2(x-y)<=(2AD+D^2)y<=(2AD+D^2)x. The integer population determinant vanishes whenever (2AD+D^2)x<A^2. In particular for A>=D, 3D x<A suffices.

Choose a minimal-population cell m_*. Every minor using it and an opposite corner vanishes if (2AD+D^2)m_*s<A^2. Vanishing of these anchored minors gives rank one by m_ij=m_i,j0*m_i0,j/m_i0,j0. If the population matrix is not rank one, therefore

    m_* >= A^2/((2AD+D^2)s).                             (1)

For A>=D>0 the mean 2UV/s<=A+D<=2A implies m_*>=UV/(3D s^2). For A<D the same bound follows from m_*>=1 and 2UV/s<2D.

A positive integer rank-one matrix factors m_ij=a_i b_j with all factors positive integers: divide the anchor row by its entry gcd to obtain primitive integer b_j; every other row is a rational multiple of this primitive row, and Bezout's identity for b_j gives an integral multiplier a_i. Let a=sum a_i,b=sum b_j, so s=ab. Row i contains a_i b leaves and its complement (a-a_i)b, of areas 2u_i V and 2(U-u_i)V. The means differ by at most D. Cross multiplication and cancellation of b give

    2V |a u_i-U a_i| <= D b a_i(a-a_i).                  (2)

Since gcd(U,s)=1, gcd(U,a)=1; because k>=2, 0<a_i<a. The integer determinant on the left cannot vanish, so D>0 and 2V<=D s a_i. Interchange axes: 2U<=D s b_j, since l>=2 and gcd(V,b)=1. Multiply to get

    m_ij=a_i b_j >= 4UV/(D^2 s^2).                      (3)

Together (1),(3) give the claimed bound for every cell. Sum over cells. The one-cut inequality follows immediately from the means: 2V |s u-U m|<=D m(s-m), and its integer determinant is nonzero since gcd(U,s)=1 and 0<m<s. This proves D=0 impossible even for one cut.

For p prime and s<p, coprimality is automatic. Substitute s<=r<p^(2/3+epsilon) for the stated conditional corollaries. For the natural three-rhombus split, each mean is 2p^2/s_i; thus 2p^2 |s_i-s_j|<=D s_i s_j<=D r^2. If the last quantity is <2p^2, all three counts coincide. Each full rhombus chord then gives m,s-m>=2p/(D s). All these arguments use only additivity inside cells; they do not assume leaf tiles are themselves parallelograms, a reference tiling exists, or the partition is edge-to-edge.

## 2. Bridge geometry

The positive-edge adjacency graph is connected: join interior points of two tiles by a polygonal path in the parent interior avoiding the finite skeleton vertices and crossing sides transversely. If e=uv is a bridge, deleting it gives two components. Every positive-length contact between their unions must be between u and v, and the intersection of two positive-area convex tiles with disjoint interiors is a single segment S in this case. If S were not a full chord from outer boundary to outer boundary, the interior of the convex parent minus S would be path connected: detour around an interior endpoint, or avoid a boundary segment entirely. A generic such path between interior points of the two components would cross a different positive-length contact, contradiction. Thus S is a full lattice chord. Neither component can occupy both open sides of its line: an adjacency path inside the component crossing sides would have to cross the deleted edge. Hence each component's union is the corresponding closed side of the chord. This argument includes T junctions; vertex contacts never count as edges.

Contracting the components after removing all bridges gives a tree because any cycle would make those edges nonbridges. A leaf component, if there is at least one bridge, is precisely one chord-side region by the preceding result. These leaf regions have disjoint interiors. There are three axial coordinate directions x,y,x+y and two signed choices per direction. Each chord side is the intersection of H(n) with a half-plane defined by one of these signed coordinates being at least a constant. For a fixed signed coordinate these regions are nested and positive-area regions cannot be interior-disjoint. Thus at most six bridge-block leaves.

Rotate/reflect coordinates so H(n)={|x|,|y|,|x+y|<=n} and the chord is x=c, 0<=c<n integer. Write h=n-c (1<=h<=n). The smaller cap has area

    F(h)=int_c^n 2(2n-x) dx=h(2n+h),

and the other side has area 6n^2-F(h). At c=0 the halves are congruent. For fixed h and side choice all such regions are isometric by hexagon symmetry. The sorted possible areas are F(1),...,F(n)=3n^2,6n^2-F(n-1),...,6n^2-F(1). For n>=2, consecutive differences are at least 2n+3, since F(h+1)-F(h)=2n+2h+1 for h>=1. Every degree-one tile is itself a chord side. Noncongruence forbids equal areas among these particular shapes. Their L distinct values in the band give (L-1)(2n+3)<=D. A tree with r>=2 has at least two leaves; for n=1 the only interior lattice full chord is central in each direction and all its sides are congruent.

For the stronger local band description, the bridge tile on the cap side x>=c>=0 contains the whole vertical chord at x=c, whose endpoints are y=-n,n-c. Its axial horizontal span is [c,c+w], w>0 an integer. The lower cross-section boundary as a function of x is convex, with slopes in {-1,0} on nonvertical edges; the upper boundary is concave, with the same slopes. Vertical edges only occur at extreme x supports. At x=c the lower boundary starts at -n, so slope -1 would immediately leave H(n); it must start with slope 0 and remain 0 by convexity. The upper boundary starts at n-c, so slope 0 would leave H(n); it must start with slope -1 and remain -1 by concavity. Thus the tile occupies the entire cross-section of H(n) throughout [c,c+w]. Its area is w(4n-2c-w); its terminal chord is a full cut if c+w<n, and otherwise it is the entire outer cap. No assertion that this terminal cut is a graph bridge is needed. The same proof applies to either chosen side of a central bridge.

## 3. Prime density bound for arbitrary cap populations

For a noncentral full cut the smaller cap has area z^2-p^2 with p<z<2p integer, z=p+h. With m tiles in the cap and r overall, the means differ by at most D0. Put alpha=sqrt(1+6m/r). Then

    |z^2-alpha^2 p^2|<=m D0,
    |z/p-alpha|<=m D0/(2p^2).                            (4)

For fixed r,m choose one realized prime p0 in [X,2X) and its z0. For every other realization (p,z) there, the integer k=z p0-z0 p satisfies |k|<=4mD0 by (4). Since p0 is prime and p0<z0<2p0, gcd(p0,z0)=1. Each k fixes a unique residue of p modulo p0; the interval length X<=p0 allows at most one integer p per residue. Hence at most 8mD0+1 prime sides for that (r,m), independent of shapes or number of tilings. Sum over r<=R,m<=M. This generalizes A22's arithmetic observation for one-tile outermost caps; its reflection-specific small r estimate is not used.

For R=floor((2X)^alpha), M=floor((2X)^beta), the bound is O_D0(X^(alpha+2beta)). If alpha+2beta<1, summing over dyadic intervals gives o(Y/log Y) exceptional primes up to Y by the prime number theorem (or Chebyshev's lower bound). Substitute alpha=2/3+delta, beta=1/6-epsilon with 0<delta<2epsilon for the conditional corollary (when beta<=0 use monotonicity). On the same large-prime range A>=6p^2/r-D0>rD0, so a component with strictly fewer tiles than its complement has strictly smaller area: for counts m<m', m'A-m(A+D0)>0. Thus the smaller geometric cap has no more tiles than its complement. A central full cut has exactly equal counts under this comparison. A degree-one central cap requires r=2 with congruent halves, impossible. A degree-one noncentral tile is the smaller cap for r>=3 and fixed D at large p; if r=2 one of the two degree-one tiles is the smaller cap. Hence no degree-one tiles occur on the conditional density-one prime set. This leaves large bridge-free blocks and noncentral cuts separating two large populations.

## 4. Sharpness in the integer aggregate relaxation

Let t>=3 be odd, N=t^3+2, a=(t-1)/2,b=(t+1)/2. Put u=(N*a+1)/t,v=(N*b-1)/t. These are positive integers because N=2 mod t, 2a=t-1,2b=t+1; u+v=N. Use grid widths (u,v) in both directions and count matrix ((a^2,ab),(ab,b^2)), total s=t^2. Since t is odd, gcd(N,s)=1. The four cell means are twice pairwise products of u/a and v/b. Their range is

    2[(u/a)^2-(v/b)^2]
      = 2/(ab) [2N/t+(1/t)(1/a-1/b)].

The difference u/a-v/b=(1/t)(1/a+1/b)=1/(ab), and the sum of ratios is at most 2(t^2+1)+1. Thus the range is at most 8(2t^2+3)/(t^2-1)<=21. For each integer cell area K and positive population m, write K=m floor(K/m)+q, 0<=q<m. Assign q leaves ceil(K/m) and the remaining leaves floor(K/m); these are positive and exactly sum to K. Across the four cells the integer area range is <=23. Sharpness concerns aggregate arithmetic only: we do not construct even one needed convex noncongruent leaf subdivision or claim N prime. A Q10.2 proof must use additional geometry or a different arithmetic obstruction in the critical population regime.

## Evidence and remaining work

[Grid26.lean](../sims/Grid26.lean) checks nine scalar statements: general integer product gate, its 3D specialization, cap expansion, row-average and cancelled rank-one determinant identities, multiplicative rank-one lower bound, coprime nonzero determinant, row population inequality, and successive cap gap. All nine pass Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true, using only standard axioms. The grid factorization, geometry, density counting and sharpness construction are proved in prose. The unconditional statements are elementary; applications of the unrestricted exponent explicitly depend on [A18 horizontal-row rigidity](horizontal-row-rigidity-agent18.md) and its author-level analytic dependencies. Compare [A24 weak-reference obstruction](weak-reference-obstruction-agent24.md) for a different leaf-level product-grid class and [A22 reflection-axis obstruction](reflection-axis-agent22.md) for the earlier one-cap arithmetic. No new original solution count or independent review is claimed; scoped external priority not established. The residual is arbitrary bridge-free/exception-dense maps, large bridge sides, and genuinely large refined macrogrid cells at the critical exponent. Review and quantitative strengthening of band-adjacent bridge constraints are invited.
