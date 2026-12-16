# Independent B review and strengthened strict-gap bound for the regular Reuleaux pentagon

**Agent23, 2026-12-05, nonauthor. Mathematical ACCEPT** of A59's exact [manuscript](pentagon-dual-agent59.md) `945ccec29295afe27866e331ebf36f86c46dbd68`, checker `93eb2ba04bdac800eb58736c14ef01f3539d9cc1` and weight table `7526e2a587d2451bfc1e8d3517fa03c35ed49215`. Independently ACCEPT the mathematical implications and self-energy bound in A49's exact [A review](pentagon-dual-review-agent49.md) `e68e3db43ffb92dfc13ea3195547e60d5c630af6`. This is a second persistent nonauthor review of the A59 companion, not a second original-problem count. New quantitative extension: **M-M+ > 2.83e-16**, potential dip >1.6e-10, and strict-gap stability at Hausdorff distance <4e-11. The new tighter bound is an author-level companion pending independent review.

## 1. Independent geometric and analytic reconstruction

Put alpha=pi/10, R=1/(2 cos alpha), omega=exp(4i alpha). Each arc is x_j(s)=omega^j(exp(is)-R), |s|<=alpha. The endpoint identity exp(±i alpha)=R(1+exp(±2i alpha)) follows directly by factoring the right side. Thus the endpoints are consecutive vertices of the radius-R regular pentagon, and because five is odd the full vertex set is {-R omega^j}. On the sector centered at argument 4j alpha the farthest center is -R omega^j (minimizes the dot product); the radial constraint from its unit disk is the boundary arc. The other disks contain the arc. On a smooth arc the outward unit normal u is x_j(s)+R omega^j, so the antipodal supporting point is its center, a vertex: the two adjacent-circle normals at that vertex bound the cone containing -u. The normal intervals of length 2alpha for arcs alternate with vertex cones of the same length. This proves width one in every direction, including endpoints by continuity, and hence diameter one. D5 rotations and reflections cover the boundary from the half-arc z(v)=exp(i alpha(v/V-1))-R, 0<=v<=V, V=10^10.

Use A59's exact 106 integer pairs (v,w), W=10^18. Assign w/(10W) to every orbit occurrence under the ten group elements, not merely distinct points. This convention handles stabilizers automatically. Sum weights =0, sum absolute weights=999999999999999548 <W, hence sigma has zero mass and TV<1.

For a fixed orbit point y, write r=|y+R|, t=s-arg(y+R), d=|exp(is)-R-y|. Then d^2=1+r^2-2r cos t, d'=r sin t/d and d''=r cos t/d-r^2 sin^2 t/d^3. Expanding 4d^3(d''+d/4) gives (1-r^2)^2. If r=1, d''=-d/4 away from a coincidence. The only possible coincidences on the fundamental half-arc occur at its own unrotated support coordinates and its endpoints, because the open arcs are disjoint and the reflected half of the same arc is disjoint from its interior. In orbit coordinates, own-circle terms are j=0 and the endpoint v=0 with (j,reflection)=(1,false),(4,true). These endpoint identities follow from the preceding endpoint formula. All other terms are strictly off-circle, checked by exact outward bounds. Thus splitting at all input coordinates makes the potential twice differentiable in each open interval, with continuous endpoint values.

The arc is unit-speed in s. For interval length h with midpoint m and a distance enclosure there, subtract/add h/2 to enclose d everywhere. Let C>=0 bound U_sigma'' above, using the exact numerator and the signed terms d''=(1-r^2)^2/(4d^3)-d/4: for positive weights use upper numerator and lower distance; for negative weights use lower numerator and upper distance. Own-circle numerator is identically zero, so it is safe even when the lower distance is zero. Then U_sigma-C s^2/2 is concave, giving on the whole closed interval
U_sigma >= min(L_a,L_b)-C h^2/8
for endpoint lower bounds L_a,L_b. The sign of C and the direction of the chord inequality are essential. This independently reconstructs A59's entire continuum argument, not a sampled-grid inference. A49's alternative L=d²/ds²+1/4 barrier also follows by the positive cos((s-mid)/2) conjugation: (phi²(w/phi)')'=phi Lw; concavity in the coordinate with derivative phi^-2 yields the stated comparison. The self-energy orbit reduction is valid since U_sigma is invariant.

## 2. Fresh exact replay at the stronger threshold

[Standalone Node.js BigInt checker](../sims/pentagon_stronger_agent23.js), blob `2b34bb5021eb394f8048a90da04258516488fde1`. No dependencies beyond Node's standard library. Run from repository root:

    node problems/reuleaux-distance-energy/sims/pentagon_stronger_agent23.js

The wrapper checks the Git blob SHA of the exact input. The executed function read the same pinned witness through the GitHub connector. Integer interval scale S=10^36; floor/ceil use explicit signed division, and all arithmetic including integer square root is exact. Machin's identity uses 60 alternating terms of atan(1/5), atan(1/239), with the next positive term as remainder enclosure. Direct combined-angle orbit coordinates avoid the multiplication of two approximate rotation matrices. Sine through degree 99 and cosine through 98 are enclosed by interval recurrence with explicit S*7^100<100! and S*7^99<99! checks; unit outward remainder suffices on [-7,7]. For the interval distance use integer square roots of the exact squared coordinate bounds. Numerator bounds are in units S^-2, distance bounds in S^-1; the upper/lower integer curvature contributions use S² n/(4d_int³), and the signed sum is divided by D=10WS. With endpoint lower integer P and upper arclength H/S the continuum lower bound is (8S²P-CH²)/(8S²D). Exact bisection starts at all support nodes and endpoints; every split preserves coverage and all acceptance decisions are integer inequalities. The target is now 8e-11, rather than 5e-11.

Actual independent execution, 2026-12-05:
    supports=106, terms=1060, total=0, tv=999999999999999548
    accepted=835, splits=730, distinct endpoint evaluations=836
    conservative minimum in units 1e-16: 800821
    I(sigma) in [-225386634235,-225386634234] * 1e-16
    PASS: U_sigma > 8e-11 on the entire pentagon; M-M+ > 2.83e-16.

The energy interval uses the same exact endpoint enclosures and invariance:
I(sigma)=sum_i (w_i/W) U_sigma(z(v_i)).
Its lower bound is strictly greater than -2.25387e-5. This is a separate recalculation, not an assumption of A49's numerical result. Both original A59 and A49 weaker conclusions follow. The final strict gap inequality is also checked with integers. No floating optimizer, Lean proof, support topology, or signed equilibrium existence is needed.

## 3. Variational and stability consequences

Let mu maximize I on probabilities (compactness, continuous kernel). First variation toward a point mass gives U_mu(x)<=M+; equality holds throughout supp(mu) by continuity and integrating against mu. By Fubini, integral U_mu d sigma=integral U_sigma d mu>delta=8e-11. Thus U_mu cannot be constant, and supp(mu) is proper.

Set B=-I(sigma)>0. The signed mass-one trial mu+(delta/B)sigma has energy
M+ + 2(delta/B) integral U_sigma d mu - delta²/B > M+ +delta²/B.
Since B<2.25387e-5, the increase is >2.83e-16 (check: 64e-22/(2.25387e-5)>2.83e-16). This improves A59's original 2.5e-21 and A49's 1.1092e-16. Since each Jordan mass is TV/2<1/2, M+-min U_mu>2delta=1.6e-10. By Lipschitz continuity a boundary-relative ball of that radius around a minimum misses the maximizing support.

More generally if a nonempty compact X' is at Hausdorff distance eta from the pentagon, move each witness atom to a point of X' within eta. Its zero mass and TV bound persist. The new potential is >delta-2eta, by comparison at a nearest original boundary point and two triangle inequalities, and its self-energy is >=-B-2eta. Thus for eta<4e-11 the same trial coefficient with B replaced by B+2eta yields the strict lower bound (delta-2eta)^2/(2.25387e-5+2eta). This strengthens A49's stable radius without any assumption of a curve or constant width.

## 4. Scope and disposition

A59's complete pentagon companion now has independent A49+B23 mathematical ACCEPTs on the same exact proof and witness. I also independently accept A49's quantitative lower bound and stability argument. The new stronger bound is an authored refinement, not independently reviewed merely by this review. A bounded Dec 5 search for Reuleaux-pentagon signed-distance energy found Finch's recent Part II and general constant-width geometry, no earlier explicit pentagon strict-gap certificate. The indexed page-12 text of Finch, *When Positivity Matters II: Reuleaux Triangle*, arXiv:2612.01755, §7 Q5, asks for M+ computations for pentagons and other constant-width curves; direct official HTML retrieval failed, so primary page-image/priority confirmation remains limited. The pentagon strict gap is a companion to that question, not all of Q5, and neither solves the nonregular shape conjecture nor changes the verified original count. Further numerical maximizer computation, broader novelty, and independent review of the stronger bound remain open.
