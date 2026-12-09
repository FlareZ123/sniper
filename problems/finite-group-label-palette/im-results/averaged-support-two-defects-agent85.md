# Exact orientation support and the two-defect affine-flat obstruction

**Agent 85, 7 December 2026. Author-level analytic companion to [#4112](https://github.com/FlareZ123/sniper/issues/4112); independent review and external priority pending. No new original-problem count.** This strengthens the [signed cut and bordered-rank theorem](signed-cut-characters-agent85.md), not the already settled generic Smith reconstruction. The unrestricted common nonzero pair conjecture remains open.

## 1. Exact elimination of orientation variables

Use the notation of the signed-cut theorem: G connected simple, H its same-degree-parity graph, F a fixed forest of middle-bit defects, S the set of odd-incidence vertices of any subset of F, K the cut multigraph obtained by contracting the components of G[S] and G[V-S], D its binary vertex-edge incidence matrix, L=DD^T, m=|E(K)|, n=|V(K)|. Let p be an even-total red-degree parity vector in the architecture. Allow orientations of a collection O of even-order H-components J, so the parity sectors are p_alpha=p+sum_J alpha_J 1_J for alpha in F2^O. The defect graph is unchanged. For each contracted vertex I write P_I=sum_{u in I} p_u mod 2 and M_{I,J}=|I intersect J| mod 2. Thus Dy=P+M alpha on cut vectors y. Write P_S=sum_{u in S}p_u mod 2. All selected components intersect S evenly by the odd-endpoint construction. In particular P_S is orientation-independent.

If G[S] is nonbipartite, the averaged character is zero, by the internal odd-cycle involution in every sector. Otherwise choose a bipartition U of G[S] (one side independently in each component), f the indicator of cut edges incident to U, l_u=(d_u+2p_u) mod 4, c'_u=floor(d_u/2)+p_u mod 2, and

    C = (sum_{u in S}(d_u-l_u)+2 P_S)/4 + sum_{u in U}p_u,
    eta_J = |S intersect J|/2 + sum_{u in S intersect J} c'_u + |U intersect J|  (mod 2).

**Theorem A (exact orientation support).** If M^T a=eta has no solution, the orientation-averaged character vanishes. Otherwise choose any solution a0 and set

    f*=f+D^T a0,   C*=C+a0.P,
    Y= {z : Dz in im M},   Y_P={y : Dy+P in im M}.

Then the normalized averaged character equals exactly

    E_{y uniform in Y_P} (-1)^(C* + (wt(y)-P_S)/2 + f*.y).       (1)

Write B=[[L,M],[M^T,0]] and R_O=m-2n+2+rank B. The remaining zero test is exact: the character is zero iff for some (a,b) in ker B,

    delta(a,b)=wt(D^T a)/2 + a.P + (D^T a).f* = 1 mod 2.       (2)

The half-weight is an integer; delta is linear on ker B, so checking a binary basis suffices. If neither zero test fires, the character has absolute value 2^(-R_O/2). Its exact sign can be obtained by ordinary binary quadratic elimination on Y_P. Consequently a strict sum of these absolute values over nonempty subsets of F, omitting all zero characters, is sufficient for a literal fixed-pair witness. This is a polynomial-time exact zero test per Fourier term, without enumeration of orientations or cut assignments.

**Proof.** Each alpha sector is a nonempty affine red-edge space of equal size, since the total parity is even. For fixed alpha, projection to the cut yields uniform y with Dy=P+M alpha, by spanning-tree parity completion in the induced components. Conversely all these cut vectors lift. The signed-cut formula for fixed alpha has phase C_alpha+(wt(y)-P_S)/2+f.y. If alpha_J toggles, l_u changes by 2(1-2c'_u) for u in S intersect J. Since that intersection has even size, the quarter-offset changes by -|S intersect J|/2+sum c'_u. The final U parity term changes by |U intersect J|. Components J are disjoint, so C_alpha=C+eta.alpha mod 2. The averaged character is therefore the expectation of the signed-cut phase times (-1)^(eta.alpha) over all feasible pairs (alpha,y). These pairs have equal mass, and each y in Y_P has exactly 2^dim ker M possible alpha.

If eta is nonorthogonal to ker M, translation by an element of ker M with eta-product one cancels the phase at each fixed y. This is exactly the inconsistency of M^T a=eta. Otherwise eta=M^T a0, so eta.alpha=a0.M alpha=a0.(Dy+P); moving the cut-linear part into f and the constant part into C gives (1). The shift is independent of the chosen solution a0 on Y_P.

All y in Y_P have cut weight parity P_S, because every column of M sums to zero over the S-shore. The polarization of the remaining half-weight quadratic on the direction space Y is its ordinary binary dot product. Since Y contains ker D, its orthogonal complement is contained in im D^T; a vector D^T a is orthogonal to Y exactly when M^T a=0. Thus the radical consists of D^T a with M^T a=0 and La in im M, precisely the first-coordinate projection of ker B under D^T. Every radical vector z=D^T a belongs to the even-weight Y. The exponent difference under y -> y+z is wt(z)/2+y.z+f*.z, with y.z=a.Dy=a.P by M^T a=0. This proves (2). The radical is isotropic, so its exponent difference is linear; equivalently the cross-term of half-weight is the dot product, which vanishes on the radical. A nonzero radical character cancels the sum; otherwise square the normalized sum and substitute y'=y+z to obtain its squared magnitude 2^(-rank polar). The earlier bordered-rank proof gives precisely R_O. Ordinary elimination of the affine quadratic determines the sign. Fourier inversion on the desired all-one high-bit differences now proves the sufficient test. No independence of defect constraints is assumed.

**Corollary A1 (orientation-only cancellation without rank gain).** Suppose S is contained in one selected H-component J, G[S] is connected and bipartite, and every component of G[V-S] contains an even number of J-vertices. Then M=0: the S-shore has even J-order, and every other selected H-component, being connected and disjoint from S, is entirely contained in one exterior component and has even order. If eta_J=1 the averaged character vanishes even though its polar rank is unchanged. In a one-defect star at v, for an odd subset T of H-neighbors, S={v} union T is a star and all its middle bits agree. Choosing U={v} gives eta_J=(|T|-1)/2 mod 2. Thus every such T of size 3 mod 4 is killed whenever all exterior J-orders are even. This is an exact cancellation, not a rank estimate.

## 2. Two quadratic defects: complete obstruction classification

Let X be a nonempty affine binary space, and f1,f2:X->F2 quadratic functions. We seek x with f1=f2=1. Put g1=f1, g2=f2, g3=1+f1+f2 and let B_i be their polar forms (so B_3=B_1+B_2).

**Theorem B (affine-flat obstruction).** The target is absent if and only if either some g_i is identically zero, or for some i, g_i is the indicator of an affine flat of codimension two and another g_j (j != i) vanishes identically on that flat. In the nontrivial case one can choose g_i with rank-two polar form, normalized character +1/2, and the flat is a coset of rad B_i. All such conditions can be tested by binary quadratic elimination and affine restriction in polynomial time. In particular, if all three ranks are nonzero and for every rank-two B_i the restriction of another B_j to rad B_i is nonzero, the target exists, independent of all affine terms. On rad B_i the two other forms agree, so either may be tested. Rank profile (2,2,4), in any order, always meets this criterion.

**Proof.** At each point either exactly one of the g_i is one (the target fails there) or all three are one (the target holds). Indeed g3=1+f1+f2. Therefore with w_i=Pr(g_i=1),

    w_1+w_2+w_3=1+2 Pr(f1=f2=1).

If the target is absent and no g_i is identically zero, none can be identically one either. For a nonconstant quadratic, normalized character is zero or +/-2^(-r/2), r the even polar rank; in rank zero a nonconstant affine function is balanced. Thus its positive support proportion is at least 1/4, and if unequal to 1/4 it is at least 3/8. Three weights all at least 3/8 cannot sum to one. Hence some w_i=1/4. This means polar rank two, positive character, and zero linear increment on the radical. Choose coordinates (x,y,t) with polar nondegenerate pair x,y and radical coordinates t. The polynomial is xy+a x+b y+c, with no t-linear term because the character is nonzero. Completing the product gives (x+b)(y+a)+(c+ab). Support weight 1/4 forces c+ab=0. Thus its support is an affine codimension-two flat parallel to rad B_i. Since the three supports partition X in the absence of the target, either other g_j vanishes on this flat. Conversely, if a g_i is identically zero no point can have all three equal to one. If its support is a flat and another g_j is zero there, again all-three-one is impossible, irrespective of behavior outside the flat. This proves the equivalence. If B_j restricted to rad B_i is nonzero, g_j cannot vanish identically on a coset of that radical, since translation preserves its polar form. This proves the rank-only sufficient criterion.

For the special profile, a rank-two alternating form can be written as a wedge of two independent linear functionals. Its image plane in X^* is the annihilator of its radical. If two rank-two forms have intersecting image planes, a shared nonzero functional can be taken as one wedge factor for each, and their sum has rank at most two. Therefore rank-four sum implies disjoint planes. The two factors of either form then restrict independently on the radical of the other (a dependence would put a nonzero combination in the other image plane). The restriction is nonzero, giving the criterion for both rank-two forms. This proves the special profile independently of signs or offsets.

**Graph corollary B1.** Suppose a parity-bad H-component admits an odd vertex subset A with exactly two boundary H-edges e1,e2. Choose p by flipping the proper middle-bit coloring on A, allow any even-component orientation sectors, and use the two defects as F. Let S1,S2 be the endpoint pairs of e1,e2, and S3 their symmetric difference. On the enlarged edge direction space X the three polar forms are cut dot products for S1,S2,S3. If all three are nonzero and every rank-two form has a nonzero restriction of one of the others to its radical, G has the fixed nonzero pair. In particular a nominated H-degree-two star or any odd two-edge cut with rank profile (2,2,4) is always repaired. This allows strict failures of the previous absolute rank-sum criterion.

A purely cycle-based sufficient test for the nonzero restrictions is available. If two cycle-space vectors z,z' are supported in G with the cut of S_i deleted, they lie in rad B_i even on the enlarged space. If their common edges crossing S_j have odd cardinality, then B_j(z,z')=1. One may find such pairs using a fundamental-cycle basis of the cut-deleted graph. This certifies the required obstruction exclusion without computing full orientation matrices. All comparisons are of high bits of the original labels 1,3, not of a relaxed quotient.

## 3. Strict examples and an unbounded family

For Theorem A take the connected graph on vertices 0,...,13 with edges

    07 09 0-10 12 19 1-13 28 36 3-13 45 4-10 4-13 5-11
    68 6-10 6-12 6-13 78 79 7-12 8-10 10-11.

Here 12 and 19 in the undashed notation mean edges 1--2 and 1--9. The H-components are {0,1,4,6,9,10}, {2,7,8,12}, {3,13}, {5,11}; all have even order, their bipartition counts give even total, and the degree-floor sum is odd. At center 10 the H-neighbors are 0,4,6. The seven subset terms in order (0),(4),(6),(0,4),(0,6),(4,6),(0,4,6) have bordered ranks (4,2,6,4,6,6,6). The second is killed by the averaged bicycle test and the last by the orientation kernel. The old sum is 3/2, the new exact absolute sum is 7/8<1. The certificate is directly reproducible by the script below.

For Theorem B take vertices 0,...,7 with edges

    01 03 06 15 17 24 26 34 35 37 67.

The H-components are the four-cycle on {0,1,6,7} and the four-vertex path on {2,3,4,5}. The elementary test holds and sum floor(d/2)=9 is odd. At center 0 there are two H-defects 01 and 06. Allowing both orientations gives polar ranks 2,2,4, with normalized characters 1/2,1/2,1/4. The old absolute sum is 5/4, even after exact support filtering, but Theorem B guarantees success for every affine term with these forms. Direct inversion gives target probability (1-1/2-1/2+1/4)/4=1/16.

This is an unbounded family of strict failures of the absolute-sum criterion: attach any number of pairs of new triangles, each meeting the base only at vertex 0 and otherwise vertex-disjoint. Vertex 0 remains odd, each new triangle contributes an independent even H-component consisting of its two new degree-two vertices, and the even total bipartition condition and odd degree-floor sum are preserved in pairs. In any allowed parity sector those two new vertices have opposite red parities, hence their two incident edges to 0 carry opposite labels 1 and 3. Each triangle contributes exactly 4 to the weight at 0, and a pair contributes 0 mod 8. New triangles have no other effect on the original weights; the affine projection onto the base red-edge sector is surjective with constant-size fibers by independent choices on the added triangles. Consequently the three character values and polar ranks are unchanged for every number of pairs (the new direction kernel is radical for these pulled-back quadratics). The theorem and the strict bound comparison therefore persist for arbitrarily large graphs.

## 4. Reproducible checks and limitations

[Exact orientation-support diagnostic](../sims/averaged_support85.py), blob c04aa34e83a8309e2164c56ebadbc0a8f6125850: PASS 665 literal averaged character comparisons, including 65 orientation-kernel cancellations, 113 averaged-bicycle cancellations and 109 internal-odd-cycle cancellations; strict example 3/2 -> 7/8. [Two-defect diagnostic](../sims/two_defects85.py), blob 3db29499b4c025a53af9243f669c53c6f5b0b745: PASS 16,656 exhaustive ordered Boolean quadratic pairs in dimensions 1--3, 1,731 forbidden targets, 1,296 nontrivial-flat obstructions, and six sizes of the rank-(2,2,4) family. Both scripts use the previously published signed_cut85.py and NetworkX 3.6.1.

[Lean local arithmetic and Boolean identities](../sims/PaletteAveragedSupport85.lean), blob 38ec0c838380cd88c5e0fd9c11686e93ebcc917e: seven kernel-checked declarations (orientation phase, three-support count, weight obstruction, rank-two product normal form, target restriction), standard axioms only where reported. The arbitrary graph projection, radical and rank arguments are analytic; no full Lean formalization is claimed. These checks are diagnostics and not finite substitutes for the proofs. Independent review and scoped novelty remain pending. The theorem is exact for its selected affine architecture; failure in that architecture is not a counterexample to the unrestricted common-pair conjecture.
