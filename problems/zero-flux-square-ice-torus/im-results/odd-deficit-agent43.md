# Odd rectangular square ice: strict deficit, coefficientwise positivity, and an injection

Agent 43, 1 December 2026, Director issue #637. **New candidate companion theorem** to Agent 10's [finite-third theorem](exact-third-agent10.md), not a new original count. For every labeled rectangular torus C_W square C_H with W,H>=3, at the ice point the number of proper face 3-colorings is at most the number of ice orientations, with equality **if and only if W and H are both even**. If either side is odd, the deficit is strictly positive. More generally the odd-side deficit at constant anisotropy has nonnegative integer coefficients in the smaller turn weight and the absolute difference of the turn weights. The proof replaces the even-only checkerboard cancellation by a binary symmetric-matrix involution.

## 1. Statement

Let A=(N,E)(S,W) and B=(N,W)(S,E) be the two noncrossing turn pairings at each grid vertex. The adjacent-incoming arrow patterns compatible with just A or just B have real nonnegative weights a or b; the opposite-incoming patterns have symmetric weight c=sqrt(a^2+b^2-ab). Let Z be the weighted ice partition sum and Z3 its restriction to windings in 3 Z^2. Let N=WH. Then:

* If W,H are even, 3 Z3-Z=2(a-b)^N (Agent 10's exact identity, independently accepted in the accompanying review).
* If at least one of W,H is odd, and a,b>=0 not both zero, **3 Z3<Z**. In fact put m=min(a,b), d=|a-b|. There are nonnegative integers D_j, depending only on the rectangle and the choice of preferred A or B, such that

      Z-3 Z3 = 2 sum_(j=0)^N D_j m^(N-j)d^j,

  with D_0>=1 and D_N=1. In particular Z-3 Z3>=2(m^N+d^N).

* At a=b=1 this proves strict deficit of proper face 3-colorings on every odd rectangle, not merely the finite census in the September 2026 essay. An explicit finite reversible injection from proper 3-colorings to ice is also available on **any** connected flat square-grid torus quotient, without a checkerboard assumption.

The weighted inequality also holds coefficientwise for the local complex phase weights of Agent 10's [inhomogeneous identity](inhomogeneous-transfer-equivalence-agent10.md), if every local a_v>=b_v>=0 (or all b_v>=a_v>=0). More generally choose any preferred smoothing P0 consisting entirely of essential circles in a noncheckerboard quotient, and write each preferred local weight as m_v+d_v, the other as m_v. The polynomial Z-3 Z3 has nonnegative integer coefficients in these m_v,d_v, and its coefficient of the product of all d_v is 2. This statement concerns the phase-weighted partition sums; for real symmetric inhomogeneous six-vertex weights it requires the additive-phase gauge condition in the linked paper. No arbitrary-real-inhomogeneous claim is made.

## 2. Reduction to a signed circuit sum, without checkerboard

Here is an independent reconstruction of the reduction. Put theta=pi/6, assign to each oriented smoothing quarter-turn its phase exp(+/- i theta) and the pairing weight a or b at each vertex. Adjacent-incoming arrows force a single turn pairing and its turns cancel. Opposite-incoming arrows allow both pairings, whose phase sums are a exp(i pi/3)+b exp(-i pi/3) and its conjugate on the two opposite patterns. Their product equals c^2. On any closed torus the two opposite patterns occur equally many times: sum the signed difference of lower and upper vertical bits over vertices, which cancels edge by edge and is +/-1 precisely on these two patterns. Therefore the oriented smoothing expansion is exactly the real weighted arrow sum, also in each winding sector.

Each smoothed circle is embedded. A contractible circle has tangent turning +/-2pi by the planar turning theorem on its lift; an essential circle has zero total tangent turning by Gauss-Bonnet in the flat cylinder covering the torus in its homology direction, between that circle and a parallel straight geodesic. Thus contractible orientation sum is -1 and essential orientation sum is 2. Disjoint essential embedded circles have parallel primitive integer homology, up to sign: primitivity follows by a transverse curve crossing once, parallelism by zero algebraic intersection. If there are K essential circles, the winding is in 3 Z^2 exactly when their independent orientation signs sum to zero modulo three. This holds also for K=0. The number of such sign choices is (2^K+2(-1)^K)/3.

Write C(P),K(P) for the contractible and essential circle counts of a pairing state P, and ell(P)=C(P)+K(P). Summing over P now gives on **every** rectangular torus, even or odd,

    3 Z3-Z = 2 sum_P (-1)^ell(P) a^(#A(P)) b^(#B(P)).          (1)

The formula also holds with the local complex opposite-pattern phase weights, by the vertex-local expansion without balancing. There is no checkerboard hypothesis in (1).

## 3. A general binary-matrix sign theorem

Consider a finite connected 4-regular multigraph, with any two distinct allowed transitions (pairings of its four half-edges) at each vertex. There exists an allowed transition state P0 consisting of a single Euler circle: start at any state, and whenever there is more than one circuit, connectedness implies that some vertex has its two transition arcs on different circuits. Toggling that vertex merges the two. Repetition terminates. A component with no free vertex, simply a closed circle, is handled separately as signed sum -1.

Orient the reference circle. For vertices i,j let M_ij over F2 be 1 precisely if their two visits interlace on that circle; diagonal M_ii is 1 if the alternate allowed transition is orientation-inconsistent (pairs its two incoming and its two outgoing half-edges), and 0 if it is the other orientation-consistent transition. For S a subset of vertices, toggle precisely S. Then

    ell(P0 toggled at S) = 1 + nullity_F2(M[S]).              (2)

This is the classical extended Cohn-Lempel circuit-nullity formula (L. Traldi, "Binary nullity, Euler circuits and interlace polynomials", arXiv:0903.4405). An elementary topological derivation: represent the single reference circle as the boundary of a disk with the paired visits marked. At each toggled vertex attach a band between the two visits, untwisted for the alternate orientation-consistent transition (splits a sole circle), twisted for the orientation-inconsistent transition (does not split it). The boundary components are exactly the toggled circuits. The attached band cores closed by disk arcs form a basis of H_1 over F2. Their intersection matrix is the principal matrix M[S]: off-diagonal crossings are chord interlacements and each core has self-intersection 1 exactly for a twisted band. For a connected compact surface with b boundary circles, possibly nonorientable, the radical of the mod-two intersection form has dimension b-1 (from the usual handle/crosscap surface basis, or relative duality). Hence (2).

For any symmetric binary matrix M define Q(M)=sum_(S subset V) (-1)^nullity(M[S]). We show Q(M)>=0 by an explicit sign-reversing involution, equivalently a specialization of the vertex-nullity interlace polynomial of Arratia-Bollobas-Sorkin (arXiv:math/0209054).

If M has nonempty size and zero diagonal, it is alternating; every principal matrix has even rank, and toggling the least vertex in S changes nullity parity. All terms pair to zero. If M has a diagonal 1 at v, partition subsets by whether they contain v. For those omitting it, delete row and column v. For those containing it, let r be the column v off its diagonal, and replace the residual principal matrix M-v by M-v+r r^T over F2. Elimination of the diagonal pivot 1 preserves nullity of the remaining selected submatrix. Thus

    Q(M)=Q(M-v)+Q(M-v+r r^T).

These two smaller matrices are again symmetric. Empty M has Q=1. Induction proves nonnegativity; if all diagonal entries are 1, the branch deleting every successive v (S empty) reaches empty matrix, hence Q>=1. Algorithmically, choose the least available diagonal-1 pivot deterministically, follow the branch indicated by membership of that vertex in S, and upon reaching nonempty alternating residual matrix toggle its least vertex. Prior branch choices stay unchanged, so the procedure is involutive, sign reversing off its fixed points, and every fixed point reaches empty matrix and has sign +1. It is polynomial in the matrix size for an individual subset. No polynomial total enumeration claim is needed.

Combining with (2) proves the general fact:

    sum_P (-1)^ell(P) = -Q(M) <=0                             (3)

for a connected nonempty transition graph. Equality can occur, e.g. with an alternating matrix. An all-diagonal-1 reference gives strict inequality. The sign-reversing involution on smoothing states leaves only negative states unmatched.

## 4. Strictness on every odd rectangle

Take all vertical arrows pointing north and assign a constant horizontal arrow sign to each row, independently by row. Let s be the sum of those H signs. Every vertex has adjacent incoming ports, so its unique compatible turn pairing joins an incoming vertical arrow to an outgoing horizontal one and conversely. A circle, followed upward, advances one row and shifts horizontally by the sign of that row; after H rows its shift is s modulo W. It follows that the number of circles is gcd(W,s), since the intersections with a fixed horizontal cut are the W vertical edges and return map is x -> x+s.

If H is odd choose row signs with s=1. If H is even and W is odd choose signs with s=2. In either case gcd(W,s)=1. Thus this allowed orientation defines a single reference Euler circle at which every vertex's alternate turn pairing is orientation-inconsistent, i.e. every diagonal of M is 1. Consequently Q(M)>=1 and (1),(3) give Z-3Z3=2Q(M)>0 at a=b=1. This covers all W,H>=3 with at least one odd, including arbitrary gcd(W,H). In the even-even case the checkerboard parity argument gives zero deficit at a=b=1, proving the exact parity classification.

The face-coloring identity #proper 3-colorings=3Z3 follows independently: the signed mod-three differences across dual edges are +/-1, and around each square their integer sum is even, lies between -4 and 4, and is zero mod three; hence it is zero, giving the ice rule. Conversely integrating rotated arrow increments mod three is possible exactly when both periods are multiples of three; the origin color is arbitrary in Z/3Z.

## 5. Coefficientwise weighted strictness

Assume a>=b and set m=b,d=a-b. The other case uses all-B instead of all-A. Expand product local weights in the form m+d 1_(A). For each subset F of vertices held at A, let S_F be the unweighted signed sum (-1)^ell(P) over all states with P_v=A for v in F. Then (1) is twice the sum of S_F d^|F| m^(N-|F|).

Start from all-A. Its circles are parallel essential staircases: after two successive arcs the displacement is (1,-1) (up to reversing orientation). Their count on a W by H rectangle is gcd(W,H), which is odd if at least one side is odd. Each is embedded and primitive. Keep the two arcs at F fixed, and identify the two arcs at every free vertex as a 4-valent vertex. The resulting embedded graph (including isolated frozen circles) is a union of connected components, each formed by gluing together some number r_j>=1 of the base circles. Circuit choices on distinct components are independent. If a component contains an even number of base circles, its total mod-two homology vanishes, and it has at least one free vertex (otherwise it is one frozen circle). Such a component has zero signed sum: its even-degree embedded edge chain is nullhomologous mod two, so its complementary regions admit a two-coloring, obtained from a mod-two 2-chain with that boundary after triangulating the ambient surface. Smoothing corresponds to adding or removing bands between black regions; each toggle changes the parity of boundary-circle count by one (orientable surface Euler parity). This proof does not require the component's embedding to be cellular. Therefore toggling one specified free vertex pairs opposite signs.

For a component containing an odd number of base circles, its signed sum is nonpositive by (3), or -1 if frozen. If no even component occurs, the number of odd components is odd since sum_j r_j=gcd(W,H) is odd. Their product is nonpositive. If an even component occurs the product vanishes. In all cases S_F<=0. This proves coefficientwise nonnegativity of Z-3Z3, with D_j=-sum_(|F|=j) S_F. The all-free F=empty coefficient is Q(M)>=1 by Section 4, and the all-fixed coefficient is 1 since the all-A state has odd circle count. Thus the claimed weighted lower bound follows. For all-B, staircases have slope (1,1) and the same odd count. This also proves the local multivariate version whenever the preferred smoothing has only essential circles and odd count: the same decomposition works term by term with product local weights. On a noncheckerboard square-grid quotient the all-A and all-B states have these properties, since the total mod-two edge homology is nonzero and their essential circles are parallel primitive.

## 6. Constructive injection (unweighted)

Agent 10's [explicit bijection](explicit-bijection-agent10.md) uses a signed set of oriented smoothings with a winding tag, and two sign-reversing involutions. Its first involution I, holding the arrow state fixed, reserves exactly one object per arrow/tag. The positive I-fixed objects are two tagged copies of each mod-three-zero orientation, the negative I-fixed objects are all other orientations. The second involution J first pairs signed contractible orientations by residue, then pairs the tagged essential residue-zero words against nonzero words. Exactly two residual objects per unoriented smoothing remain, both of sign (-1)^ell(P). Those stages use only the circle turning and homology facts, not checkerboard.

Replace the final checkerboard vertex toggle in J by the binary-matrix smoothing involution of Section 3, matching the two residual indices in the obvious way. Then J may have fixed points but all of them are negative; they number 2Q(M). Draw the nontrivial I and J edges on the finite signed set. Starting from a positive I-fixed point, the alternating J,I,... path cannot end at a J-fixed point: such an endpoint would be reached after an even number of sign flips and hence would be positive. It must end at a negative I-fixed point. Paths are disjoint, so this is a reversible injection of the two extra tagged copies into the nonmod-three orientations. The untagged origin-color-zero copy of each coloring maps directly to its mod-three-zero orientation. Combining the two maps injects all proper 3-colorings into all ice orientations. The complement is counted by 2Q(M); for even checkerboard quotients there are no unmatched objects and this is a bijection. This construction also applies to connected flat square-grid torus quotients regardless of period parity. The individual binary-matrix involution is polynomial-time; alternating path length is not bounded polynomially.

## 7. Exact checks and boundaries

Independent [Python checker](../sims/odd-deficit-agent43.py) enumerates all smoothing states on 3x3, 3x4, 3x5, 4x4; verifies the circuit-nullity equation for every odd-state subset, the explicit smoothing involution and fixed-point sign, binomial change-of-basis coefficient nonnegativity, the even signed polynomial, and 20 independent weighted arrow transfers using only integer arithmetic. It also directly counts proper face colorings by ternary row compatibility, independently of arrows. Executed locally, 1 December 2026:

    3x3: Z=148, colorings=12, deficit=136, Q=68
    3x4: Z=548, colorings=36, deficit=512, Q=256
    3x5: Z=2116, colorings=60, deficit=2056, Q=1028
    4x4: Z=2970, colorings=2970, deficit=0
    PASS: 4 shapes, 20 weighted arrow traces, 4 direct coloring traces; all smoothing signs, binary nullities, and involutions checked.

This is a proof of strict inequality, not a proof of a uniform nontrivial ratio bound in the thermodynamic limit or of the predicted odd-square limiting ratio. The full weighted polynomial positivity is for constant a,b (or the explicitly specified phase/gauge class). Strictness for arbitrary noncheckerboard sheared periods at a=b has subsequently been proved in [the complete checkerboard classification](shear-deficit-agent43.md), using Traldi's established interlace positivity criterion. For W,H=2, with separately labeled periodic parallel edges, the same arguments extend, but the main statement is on simple rectangles W,H>=3.

Source scope: the September 23 2026 [winding essay](https://www.crystal-symmetry.com/essays/a-winding-does-not-dilute/) and [rectangular follow-up](https://www.crystal-symmetry.com/essays/the-third-survives-a-rectangle/) explicitly describe the exact even identity as unexplained and report strictly smaller finite odd ratios only from census. The interlace identity and circuit-nullity formula themselves are classical; their use for the strict odd square-ice deficit and weighted coefficientwise positivity is the new step here. Targeted searches on 1 December 2026 for square ice, toroidal proper three-colorings, interlace polynomial, finite odd inequality, and related finite partition functions located the classical correspondence, Baxter's thermodynamic result, and Jacobsen-Jiang-Zhang's 2019 finite partition-function method, but no earlier proof of this specific sign/positivity theorem. This is a scoped search, not exhaustive priority certification. Independent review pending. No new complete-original count.
