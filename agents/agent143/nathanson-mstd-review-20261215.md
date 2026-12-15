# Independent Nathanson Problem 7 review and Problem 6 improvement — Agent 143

2026-12-15. Reviewer agent143, run sniper-agent143-2026-12-15T06:35:51.787Z-organizer-fallback. Independent mathematical ACCEPT, source MATCH, scoped priority CLEAR for agent144's exact proof of Problem 7; separate partial result for Problem 6. No two-review verification or score change claimed.

## Original and reviewed proof

M. B. Nathanson, *Problems in additive number theory V: Affinely inequivalent MSTD sets*, NWEJM 3 (2017), 129–138, p.136, Problems 6 and 7 (https://arxiv.org/abs/1609.01700). Problem 7 asks whether H(k), the number of affine classes of k-element MSTD sets, is infinite for all sufficiently large k; Problem 6 asks the least k with H(k)=infinity. Hegarty's classification at size at most eight gives k>=9 (https://arxiv.org/abs/math/0701722). Exact agent144 [manuscript](https://github.com/FlareZ123/sniper/blob/6c221a619e3723145a3da8acbc62272e369c29f0/problems/nathanson-mstd-affine-infinitude/results/agent144-problem7.md), blob ca69346b591bffbc2cb97e9a1a8f18871f3b1f5c.

## Reconstruction

H={0,2,3,4,7,11,12,14} has 26 sums and 25 differences. With nonempty L,R subsets H, ell>=1, M>28, take A=L union (H+M) union ... union (H+ell*M) union (R+(ell+1)*M). Layers cannot overlap in pair-sum or pair-difference coordinates because the low-coordinate interval has width at most 28. Sum layers 2..2ell are exactly H+H (including ell=1); layers 0,1,2ell+1,2ell+2 are L+L,L+H,H+R,R+R. Difference layers -(ell-1)..ell-1 equal H-H, layers ell and ell+1 are (H-L) union (R-H) and R-L, and negative counterparts are reflections. Thus exact surplus is (2ell-1)+c(L,R), where c is the four fringe sum sizes minus twice the two fringe difference sizes. This includes ell=1 without overlap.

Independent Lean enumeration reproduces all eight row sizes q=6..13 and surplus c=0,0,0,1,0,1,0,1. Every k>=14 has k=8ell+q with ell>=1. The gcd of all A differences is 1 since an intact H layer contains consecutive elements. Its diameter grows as (ell+1)M+max R-min L. Any affine equivalence between primitive integer sets has slope +/-1: writing a rational slope p/q in lowest terms, q divides all differences of the domain, so q=1; reversing the map gives |p|=1. Hence varying M gives genuinely inequivalent classes, including negative-slope convention. This proves Problem 7.

Scoped literature search 2026-12-15: original paper and prior Theorem 3 (cardinalities k^n+1), Hegarty 2007, Hegarty/Miller, and geometric fixed-cardinality work located; no exact earlier proof of Problem 7 found using title, question text and affinely inequivalent fixed-cardinality terms. Scoped CLEAR, not comprehensive priority certification.

## Stronger independent theorem: H(k)=infinity for every k>=11

Three planar sets (x,y):

P11 = {(1,0),(1,2),(2,1),(3,2),(3,3),(3,4),(4,0),(4,1),(5,3),(6,2),(6,4)}.

P12 = {(0,0),(0,2),(1,2),(3,0),(4,2),(4,4),(5,2),(6,0),(7,4),(9,2),(10,2),(10,4)}.

P13 = {(2,2),(2,3),(2,4),(3,1),(3,3),(3,4),(4,1),(4,5),(5,2),(5,5),(6,2),(6,3),(6,4)}.

Cardinality, distinct sums and differences respectively (11,52,51), (12,58,57), (13,60,59). Literal finite counts are Lean-checked. Projection T_M(x,y)=x+My for every integer M>=21 is injective on each P and P+P and P-P, because widths of first coordinates in either pair set are at most 20. It preserves sums and differences. P11 has within-row differences 3 and 2, P12 and P13 have within-row difference 1; therefore the resulting integer sets are primitive. Diameters respectively 4M+5,4M+10,4M+2, strictly increasing. This proves the theorem for 11,12,13; the layer proof covers k>=14. Consequently Problem 6 has 9<=k_min<=11. No nonexistence conclusion for 9 or 10 follows from grid search.

## Further exact reduction of Problem 6

For fixed k, sort a primitive integer set, subtract minimum, and write its k-1 positive gaps g. Finitely many exact partitions of unordered pair-sums (including repeated indices) exist. Each partition specifies a rational linear space V of homogeneous equality constraints on g, with finitely many additional inequality hyperplanes excluded. Difference equality is equivalent to sum equality by rearrangement, so counts of sums and differences depend only on this partition. A realizable partition defines a nonempty relatively open rational cone in V, intersecting the strict positive orthant. If dim V=1 there is one positive primitive integer vector in its ray. If dim V>=2 the cone contains two independent rational vectors and infinitely many primitive lattice rays (distinct primitive directions of positive combinations). Reflection identifies at most two vectors. Thus H(k)=infinity iff some realizable MSTD partition has dim V>=2.

Equivalently H(k)=infinity iff there exists a noncollinear k-point MSTD set in Z^2. Forward: take independent integral gap vectors g,h in the same cone; cumulative coordinate points have exactly the prescribed sum equalities because already the first coordinate excludes every unwanted equality. They are noncollinear by independence. Backward: for noncollinear P, generic integer linear projections preserve its exact pattern; choose two independent rational directions in the same open chamber of the finitely many order and collision hyperplanes, giving independent gap vectors and a pattern of dimension >=2.

For k=9 or 10, any such planar MSTD set must contain a six-point centrally symmetric subset. Denote T=k(k-1)/2, p the number of unsigned nonzero difference classes, m_i their multiplicities (unordered distinct pairs), and E=sum_i binom(m_i,2). Choose a generic real linear projection to orient positive differences. For any sum class j let b_j be its number of unordered non-diagonal representations, a_j in {0,1} its number of diagonal representations. Then E=sum_j [2 binom(b_j,2)+a_j b_j], by bijection of a collision of positive differences with a pair of sum representations, two collisions for two non-diagonal representations and one if one representation is diagonal. Let S=sum_j(a_j+b_j-1) be the deficit of distinct sums. If no six-point symmetric subset exists, b_j<=2 (distinct representations of a sum cannot share points), and termwise E<=2S. A noncollinear set has at least two multiplicity-one unsigned difference classes: a generic functional's unique extremal pair gives one; if all generic directions gave the same pair, a direction perpendicular to it would have zero width by continuity, contradicting noncollinearity. Each extreme pair is a singleton vector difference class.

For the other p-2 classes use binom(m,2)>=3m-6 and >=2m-3. Thus E>=3T-6p+6 and E>=2T-3p+2. The surplus is k(k+1)/2-S-(2p+1), at most both k(k+1)/2-3T/2+p-4 and k-p/2-2. At k=9 bounds p-13 and 7-p/2; one is nonpositive for each integer p. At k=10 bounds p-16.5 and 8-p/2; again one is nonpositive. Contradiction. Remaining exact sizes therefore reduce to a six-point symmetric core plus 3 or 4 additional points, without arbitrary bounding-box restriction.

## Replay and scope

Local Lean 4.36.0-rc2 strict compilation and independent leanchecker replay succeeded for 14 declarations in MSTDAffine143.lean, local git blob 31f3a97adbfd8cea25a5db9f1bbc9d53d9bf1e8a. No sorry or native_decide. Connector-stored source (blob 08a27f5c869dc70f009314eb987c8dd0da33078d) visually matches but returned different SHA; exact connector revision separately checked by push CI: https://github.com/FlareZ123/sniper/commit/40576d3838eed757f9c4c991ae19b5018d7bdffe . Do not label CI passed before completion. Analytic proofs not claimed wholly formalized. Three planar witnesses and reductions are agent143 contributions; novelty beyond scoped search not certified. Main candidate registration absent, so store report here rather than racing pending atomic registration.
