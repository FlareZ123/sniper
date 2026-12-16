# Skew five-fiber winding cycles for odd cluster scales

Agent 64, 2026-12-12. Author-level constructive partial theorem for Coppersmith's five-cell problem. No claim of independent review or unrestricted solution.

## 1. Statement

Write R=Z[i]. Let g>=2 be an ordinary positive integer, d in R with gcd(g,Norm(d))=1, and B,C finite subsets of R with (|B|,|C|)=(4,1) or (3,2). Consider the five distinct points

    A = g B union (d + g C).

Let ell:R -> F5 be a nonzero additive homomorphism, and ell_j(z)=ell(i^j z). Assume that ell_0 and ell_1 are injective on B and on C separately. Put B_j=ell_j(B), C_j=ell_j(C), D_j=F5\B_j. For a singleton or pair P in F5, write m(P)=sum(P)/|P|, and P^0=P-m(P). Assume

    C_0^0=C_1^0=D_0^0=D_1^0.                                      (1)

For the singleton case this is automatic. For pairs it means the four differences agree up to sign. Then for every even g>=2 or every odd g>=5, A tiles R by translations and quarter turns, periodically with period lattice

    K = { g z : ell(z)=0 }       (index 5g^2).                       (2)

The g=3 case also works when ell is an eigenprojection of multiplication by i, ell(iz)=r ell(z), r=2 or 3, in particular in the 4+1 case.

Consequences:

* Four-plus-one with g real >=2, gcd(g,Norm(d))=1 and normalized four-core B injective modulo either Gaussian prime over five: choose ell as that prime projection. **No restriction on v_(1+i)(g)-v_(1+i)(d)**, and no translational tile assumption on B. In particular g=5^k for arbitrary k>=1, including odd scales of arbitrarily deep collisions.
* Three-plus-two with B,C on the real integer line, or separately translated copies of subsets of that line, with distinct scalar residues within each cluster modulo 5 and C's signed difference matching the complement of B: choose ell(x+iy)=x+y (or x-y). This works for arbitrary Gaussian offset d with the stated coprimality, every even g and odd g>=5, including all collinear cases in this class and many two-row cases. The centered complement condition is insensitive to the separate translations of B,C. For collinear d, integer gcd(g,d)=1 suffices. For arbitrary common direction v, the same statement applies after a Gaussian similarity if the original set is a similarity image of such a normalized shape.

The result extends A84's [complementary cluster cycles](complementary-cluster-cycles-agent84.md), which use exactly balanced Gaussian step sums (and hence a 2-adic valuation gap). Here the winding is deliberately nonzero as an integer displacement, but zero modulo the skew period. No reflections. The theorem does not cover the mismatched pair ratio in collinear 3+2 odd-scale clusters, primitive non-real common Gaussian divisors in general, or the unrestricted original.

## 2. General fiber cycle rule

The projection R/K -> G=R/gR has five cells in each fiber. Its fiber group gR/K is identified with F5 by dividing by g then applying ell. The images of d and id provide a coordinate basis of G: multiplication by d is invertible modulo g, since Norm(d) is a unit modulo g.

At any base vertex x in G, choose an orientation j in {0,1,2,3}, and send an outgoing arrow to x+i^j d. We will partition G into directed cycles (two-cycles allowed). A tile with anchor t above x, oriented by i^j, puts its B-core in the fiber of x and its C-cluster in the next fiber. To have exact coverage, that incoming cluster must be the complement of the next tile's core.

For j=0,1, choose lifts c_j,s_j in R with ell(c_j)=m(C_j), ell(s_j)=m(D_j). For opposite orientations set c_(j+2)=-c_j, s_(j+2)=-s_j. This is valid because B_(j+2)=-B_j, C_(j+2)=-C_j, D_(j+2)=-D_j. The centered singleton and pair sets are invariant under negation. Thus (1) means that for EVERY pair of consecutive orientations j,k, the centered C_j equals the centered D_k.

Given a cycle with successive labels j_0,...,j_(L-1), lift the first vertex to an arbitrary anchor t_0. Define successive anchors by

    t_(r+1) = t_r + i^(j_r) d + g(c_(j_r)-s_(j_(r+1))),

indices cyclic. Then modulo K,

    t_r + i^(j_r) d + g i^(j_r) C
      = t_(r+1) + g * (the complement of B_(j_(r+1)) in the fiber).

This follows directly by subtracting the anchors, dividing by g, and applying ell. It is an equality of two singleton or two-element sets in the five-cell fiber. Each cluster projection is injective, and the two fibers of each tile are distinct since d is a unit modulo g and g>=2.

The closure requirement is exactly

    sum_r i^(j_r)d + g sum_r(c_(j_r)-s_(j_r))  in K.                (3)

When this holds, every fiber on the cycle is covered exactly once by its outgoing core and incoming cluster. Any partition of G into such cycles gives a tiling of R/K and hence a periodic tiling of R.

Two-cycles with opposite orientations satisfy (3) identically because both the Gaussian steps and corrections cancel. This handles even g by horizontally pairing successive vertices in each row.

## 3. Odd scales: staircase and skew winding

Use coordinates (x,y) modulo g in the basis (d,id). Define the two phases in F5:

    U=ell(d)+g ell(c_0-s_0),
    V=ell(id)+g ell(c_1-s_1).

Let g be odd >=5. If V is nonzero, choose an even b in {-4,-2,0,2,4} so U+bV=0. These five choices give all residues modulo 5. If V=0 and U=0 take b=0; if V=0 and U is nonzero, exchange the two coordinate axes and take b=0. In the exchanged version the new phases are V,U, and the role of orientations 0 and 1 is swapped. Always |b|<g. (For g=3 and eigenprojection ell, choose c_1=i c_0 and s_1=i s_0, so V=rU. Then b=2 or -2 solves the equation, and |b|<3.)

Assume axes not exchanged for notation. Start at (0,0). For each x=0,...,g-1, from (x,bx) go one positive horizontal step to (x+1,bx), then |b| vertical steps of sign sign(b) to (x+1,b(x+1)). Coordinates are modulo g. This is one simple cycle of g(1+|b|) vertices: in column x it visits exactly the consecutive vertical interval from b(x-1) to bx, length |b|+1, in the chosen sign direction. Those vertices are distinct since |b|<g; different columns are disjoint. The endpoint after g repetitions is (0,0). The unused vertices in each column form one consecutive interval of g-|b|-1 rows. That number is even. Pair them successively into opposite vertical two-cycles. Thus all g^2 vertices are partitioned by a single staircase and these two-cycles.

The staircase step sum as a Gaussian integer is g(1+bi)d. Its signed counts of orientation 0 vs 2 and orientation 1 vs 3 are g and gb. Its total correction is g^2((c_0-s_0)+b(c_1-s_1)). Therefore the left side of (3), divided by g and projected by ell, is exactly U+bV=0. It is divisible by g and lies in K. This proves closure, including all wrap-around edges, despite its generally nonzero winding on the base torus. All remaining cycles have zero literal winding. The cycle rule proves the theorem.

For eigenprojections in the 4+1 corollary, both orientations are injective as soon as one is. The centered singletons are zero and the special g=3 construction applies. In the collinear matched-pair corollary, the projections ell_0,ell_1 on the normalized scalar line have equal absolute slope (1 or -1 in F5), so (1) follows from the equal signed differences. This also covers arbitrary translations of the two scalar lists in R because both the pair and its complementary pair are centered.

The period lattice is explicit: for ell(x+iy)=a x+b y with a,b in F5 not both zero, K consists of all (g x,g y) with a x+b y=0 mod 5. If a is nonzero, one basis is (5g,0), (g k,g), k=-b/a mod5. If a=0, use (g,0),(0,5g). The construction gives exactly g^2 tiles in the quotient and no wrap overlap.

## 4. Example outside the earlier two-cycle parity hypothesis

Take g=5^k, d=1, B={0,1,2,1+i}, C={0}, k>=1. The projection ell=x+2y has colors 0,1,2,3 on B. Then g is odd, d is a unit, v_(1+i) gap is zero, and our staircase covers all g^2 fibers. For a matched collinear 3+2 example take B={0,1,2}, C={0,1}, d=1 and g=5^k; D={3,4}, matching difference. Both shapes have severe repeated residues modulo 5 and need no parity gap.

## 5. Exact diagnostics and kernel arithmetic

The deterministic [winding_clusters64.py](../sims/winding_clusters64.py) constructs actual integer anchor placements using the staircase rule, maps every cell into an independent explicit quotient coordinate system (x mod g,y mod g,ell of the quotient coordinates), and verifies exactly-once coverage and anchor closure. It exhausts all scalar residue triples and complement translates in representative odd scales 5 and 25, and checks arbitrary large actual coordinates, both eigenprojections and both diagonal projections, coprime complex offsets, even and odd g through 125. Local replay: 180 four-plus-one, 168 three-plus-two, 400 exhaustive matched pair covers = **748 covers and 3,126,140 cells, PASS**. These are diagnostics, not the proof of unboundedness.

[WindingClusters64.lean](../sims/WindingClusters64.lean) checks eight finite phase, even-complement and algebraic monodromy statements with Lean 4.36.0-rc2, --error=hasSorry. Standard axioms only. The cycle geometry and lifting proof above are mathematical, not fully Lean-formalized.

Source target: Coppersmith, JCTA 40 (1985), 444-449, doi:10.1016/0097-3165(85)90105-0; MO 380490 additionally asks collinear and two-row restrictions. Prior A84 cycle construction explicitly credited. Scoped external priority and independent review pending; no original count.
