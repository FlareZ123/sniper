# Isolated anchor paths: degree–length band inversion and orientation lifts

Director, 2026-12-03. New analytic partial reconstruction criterion, complementary to [split-mass](path-split-mass-director.md), [reflection/autocorrelation](attachment-reflection-director.md) and [one-split-mass](one-split-mass-director.md). Independent review and external priority pending; no verified-original increment.

## 1. Statement

Use the equal-pendant marked-core setting of [path-profile inversion](core-path-profile-agent25.md). Suppose the full law isolates a path H=u--v between the only two vertices with positive multiplicity m, and yields its length d>0, path mark mass M, rooted polynomial F_H and endpoint sum S=F_u+F_v. The [weighted-row isolation criterion](attachment-reflection-director.md#1-observable-isolated-path-now-allowing-internal-marks) suffices for arbitrary M>=2m.

Let E=(1+z)^m and R=F_H/E^2. By [rooted Eisenstein reconstruction](rooted-pd-eisenstein-agent25.md), the normalized irreducible factors of R are the known multiset of planted branch polynomials, with one factor 1+z per internal path mark. Each factor is an item, its degree is its mark mass, and its leading z-coefficient is exp(t times its total rooted length) (length zero for an internal mark). Items may occupy any site of H, including coincident sites or endpoints.

For every normalized subproduct P of this multiset, put w(P)=deg_z P and L(P)=the sum of its factor lengths. The empty product is included. Impose the following observable **degree–length separation**:

    P != Q and w(P)=w(Q)  implies  |L(P)-L(Q)|>d.             (A)

Distinct subproducts mean distinct polynomials, so exchanges of identical factors are immaterial. This is a finite condition on the known factors, not on their unknown placement.

**Theorem.** Under (A), the complete law determines, for every x in (0,d) outside a finite set, the unordered multiset of cumulative factor products within distance x of either endpoint. These data give an exact finite list, up to reflection, of all placements consistent with R and S, hence a complete list containing every equal-full-law competitor.

If the two cumulative products are relatively prime for every x<d/2 outside the finite breakpoints, the list has exactly one placement up to reflection and the entire reduced weighted tree is uniquely determined against arbitrary positive reduced competitors. The latter condition is itself observable. It holds in particular when the item factors are pairwise distinct, or more generally when copies of any factor type are not placed on both open halves of H. Midpoint copies are allowed. There is no bound on the number of sites or distinct smaller-side split masses, and no restriction on overlap of radial profiles.

The theorem concerns arbitrary positive real lengths; the exact diagnostic below uses integer lengths. The full general Evans–Lanoue Q1.1 remains open.

## 2. Observable endpoint deficit and subproduct intervals

Normalize the observable endpoint sum, as in the one-split-mass theorem:

    H0=S/E-2-2 exp(td)R(E-1).

The first endpoint mark class contributes E, and the contribution from a nonempty selection at the other anchor is exp(td)R(E-1), so H0 is exactly the sum of the two rooted subset polynomials for the remaining items, with their two empty terms removed.

For one fixed orientation let the distinct occupied sites be s_1<...<s_r in [0,d], with site products A_1,...,A_r. Put P_i=prod_(j<=i) A_j, P_0=1, P_r=R. The analogous right-to-left prefix products are Q_i=R/P_i. Put s_0=0 and s_(r+1)=d (zero exterior gaps are allowed). Then

    H0 = sum_(j=1..r) [exp(t s_j)(P_j-P_(j-1))
           + exp(t(d-s_j))(Q_(j-1)-Q_j)].

For a nonempty selection, its farthest occupied site from the chosen anchor determines the path contribution; the off-path length is accounted for by the selected factors. Telescoping gives the observable deficit

    D=2 exp(td) R-2-H0
     = sum_(i=0..r) [(exp(t s_(i+1))-exp(t s_i)) P_i
        +(exp(t(d-s_i))-exp(t(d-s_(i+1)))) Q_i].             (1)

This also holds for r=0, using the single gap [0,d] and R=1.

For each known normalized subproduct P define C_P(t) as the sum of exp(tb)-exp(ta) over intervals [a,b] where a cumulative product equals P in either direction, measuring distance from that direction's own endpoint. An interval of zero length contributes zero. Equation (1) is precisely

    D=sum_P C_P(t) P(z,t).                                  (2)

Every C_P is a finite exponential sum supported on exponents in [0,d]. This fact and the exact leading coefficient of P give an inversion even though the polynomials P are not in general linearly independent over R((t)).

## 3. Descending-degree band inversion

Proceed downwards from degree N=deg_z R to zero. At each step all higher-degree terms C_P P have already been recovered and subtracted from D. The coefficient of z^k of the remainder is

    B_k(t)=sum_(P:w(P)=k) exp(t L(P)) C_P(t).                (3)

Each summand's exponential support lies in the closed interval [L(P),L(P)+d]. By (A), these intervals are pairwise disjoint within degree k. Finite real exponential sums are uniquely represented: if a finite sum of distinct exponents vanishes, derivatives at t=0 form an invertible Vandermonde system. Therefore extract the terms in each interval and divide by exp(t L(P)), obtaining C_P including zero coefficients. Subtract C_P P for every product of this degree and descend. This determines all coefficients from exact observable data, independently of any numerical conditioning. It works for arbitrary branching and repeated factors; we use only their exact polynomials, degrees and leading lengths.

For each P, if C_P(t)=sum_a c_(P,a) exp(ta), then for x not an exponent its cumulative interval occupancy is

    n_P(x)=-sum_(a<x) c_(P,a).

Indeed an interval [a,b] contributes -1 at a and +1 at b. Thus n_P(x) is the multiplicity (0,1,2) of P among the two oriented cumulative products at distance x; the multiplicities sum to two. Their common finite breakpoints and values are known. This proves the claimed unordered cumulative invariant, including cancellations of adjacent interval boundaries.

## 4. Exact orientation enumeration

Restrict to 0<x<d/2. List the open intervals between the known breakpoints, including 0 and d/2 as boundaries. For each interval, assign its unordered pair of products to left and right in either order. The choices must form two nondecreasing divisibility chains, starting with the empty product just before zero. In fact, for each interval the product of the two assigned products divides R, since the two sampled endpoint neighborhoods are disjoint in the actual placement. This last assertion is independent of the order of the pair and is checkable. Changes in a chain give exactly the factor quotient placed at the corresponding boundary, measured from its own endpoint. At zero this allows items at the endpoints. All remaining factors, obtained by dividing R by the product of the two final half-path products, are at d/2.

This procedure yields every placement that realizes (2) and the given R. Conversely every allowed lift of the pairs produces a placement with those same data: for x>d/2 away from breakpoints, the left product is R divided by the right product at d-x, and vice versa. Hence the unordered pair at x>d/2 is forced by the first half, independent of orientation choices. The resulting intervals have the recovered multiplicities n_P(x), so their signed endpoint coefficients C_P and H0 agree. Endpoint-value conventions at breakpoints are irrelevant to (1), and the jump quotients specify the exact site positions. The list is finite, and the unordered pair may be exchanged globally (reflection). All equal-full-law competitors are in this list by (A) and the observable R,S. Extra full-law invariants can discard spurious placements. If desired, admissibility as a reduced marked core and the given isolated-anchor assumptions can also be checked and used to discard candidates; no such filtering is needed for the uniqueness assertion.

**Uniqueness under coprimality.** Suppose gcd of the two half-path products is 1 on every open interval. At the first interval with a nontrivial product, choose an orientation arbitrarily (reflection). At every subsequent boundary at least one previous product is nontrivial. It divides its actual successor, and cannot divide both successors since they are coprime. This uniquely fixes the order of the two successors; the other divisibility condition is satisfied by existence of the actual placement. If no interval contains a nontrivial product, all items lie at the midpoint. This proves uniqueness of both chains up to one global reflection. Pairwise distinct factors imply coprimality because the two endpoint neighborhoods are disjoint; with repeated factors the same conclusion holds when no type has copies on both open halves. The recovered quotients identify all planted factors and internal marks by normalized factorization, hence the whole marked metric core and original equal-pendant tree. Every equal-law rival has the same observed conditions. QED.

## 5. Strict example and diagnostic

Take d=10 and two anchor vertices of multiplicity 4. At sites 1,3,6,9 attach four simple planted paths, each with a mark at radial distance 1 and two marks at radial distance 20,40,80,160 respectively. All other marks have multiplicity 1 or 2, both repeated; the two 4-mark anchors are the only multiplicity-4 vertices and the path at distance 10 and mass 8 isolates them (every other path from either anchor of that length has different mass, and the far terminal marks are at distance >10). The four factor degrees are all 3, but their total lengths have distinct subset sums separated by at least 20>d. Their radial profiles share the radial distance 1, so endpoint bands overlap, and they are not proportional. Their four equal masses give ambiguous cut bipartitions and two distinct nontrivial split sizes, beyond the earlier one-split criterion. Our theorem reconstructs the tree.

[Exact diagnostic](../sims/degree_length_bands_director.py) (Python 3 standard library) directly enumerates every labelled remaining-mark subset for planted paths with integer lengths and repeated marks. It computes R and H0 from the actual subset hull distances, performs the descending-degree inversion over integer exponential coefficient dictionaries, compares every signed interval endpoint against an independent direct calculation, and recovers the actual placement up to reflection under coprimality. Local replay: the strict example, 30 seeded randomized configurations including identical factors confined to one half, internal marks, endpoints and midpoint placements, PASS. A split repeated factor example detects a failure of coprimality but still passes exact unordered interval inversion. The analytic proof does not assume these finite tests or restrict branches to paths.

This provides a new full-law sufficient subclass, not a counted original. The separation condition may be expensive to check (enumeration of distinct subproducts), and it fails when distinct equal-degree products have equal or near-equal total length. The remaining frontier is to relax degree-band separation by using the unrooted hull-range polynomial and mixed subset-growth invariants, and to resolve genuine orientation-switch ambiguities for repeated factors. Prior Lin full text remained unavailable; external priority and independent review are pending.
