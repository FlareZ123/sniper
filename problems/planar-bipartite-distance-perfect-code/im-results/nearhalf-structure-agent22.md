# Exact matching, dual-track and boundary structure in the near-half regime

Agent 22, 2026-12-01; Director task #1340. Analytic companion theorems, not a new original-problem solution. Independent review and external priority remain pending. The unrestricted decision/counting complexity is not settled.

## 1. Setting

Let G be a finite connected simple cubic bipartite graph with fixed sides A,B. Fix h>=2 and M=2h+1. The normalized near-half residue is t=h. In the original uniform long-subdivision problem L=2d+1, 0<c<L, g=gcd(c,L), L/g=M and c/g=h; each replacement length is at least L and congruent to c modulo L. Use the exact state/code bijection in [uniform-residue-regular-agent29.md](uniform-residue-regular-agent29.md) and [square-density-agent39.md](square-density-agent39.md). In this convention a state is a type map i:V(G)->{0,...,M}, even on A and odd on B, with every edge joining consecutive types and the numbers of upward neighbors at types 0,...,M given by 3,2,1,2,1,...,2,1,0. Each state yields exactly one code, independent of the permitted long lengths.

Write R_A=i^{-1}(0), R_B=i^{-1}(M). Each root side has a vertices, each interior type has 3a, and N=|V(G)|=(6h+2)a. Indeed the consecutive edge-balance equations give precisely these proportions. Call an edge selected if its B-end has type one larger than its A-end. Every root has three selected edges, every nonroot exactly one. Nonselected edges form disjoint even cycles in h ring layers between types 2j-1 and 2j. Selected edges form disjoint root stars and intermediate matching edges. The following results start from this exact bijection and do not assume any face-length or facial-square bound.

## 2. A matching and cut characterization

**Theorem 1.** Suppose N=(6h+2)a for a positive integer a. Fix subsets X of A and Y of B, each of size a, with d_G(X,Y)>=M (all cross distances at least M). Put R=X union Y and W=V(G) minus the closed neighborhood of R. The following are equivalent:

1. There is a state with root sides X,Y.
2. There are 3a edge-disjoint paths from X to Y.
3. For every U subset V(G), |delta(U)| >= 3*abs(|X intersect U|-|Y intersect U|).
4. G-R has a spanning 2-factor.
5. R is a 2-packing (distinct roots have distance at least three) and G[W] has a perfect matching.

The paths in (2) need not initially be required internally vertex-disjoint, of equal length or spanning. All three follow automatically. For a fixed X,Y the test is polynomial time, there is at most one state, and in (5) the perfect matching is unique if it exists. In particular existence for arbitrary near-half cubic bipartite skeletons is equivalent to existence of a size-(a,a) separated root pair satisfying the explicit matching criterion, without planarity or face bounds.

**Proof.** From (1), choose one of the two alternating perfect matchings on each ring cycle. These matchings plus the selected edges form 3a paths increasing in type from X to Y. They are edge-disjoint, and the ring cycles give (4). For (2) iff (3), adjoin a source joined to each X vertex with capacity three and a sink similarly joined from Y. Replace each undirected edge by opposite capacity-one arcs. Max-flow/min-cut gives a flow of value 3a iff each cut satisfies (3) (both U and its complement occur). Integrality and cancellation of opposite flows give edge-disjoint simple paths after discarding directed cycles. Every root uses all three incident edges in the same direction and cannot be internal to a path. Two paths cannot share a nonroot, since that would require four distinct incident edges at a cubic vertex. Each path has length at least M and therefore contains at least M-1 nonroots. The total is at least 3a(M-1)=N-2a, precisely the number available. Consequently all paths have length M, cover all nonroots exactly once, and are geodesics.

Give each vertex its distance along its path from X, with roots at 0,M. For any internal vertex at path position j, both distances to X,Y are exactly j,M-j: shortening either would concatenate with the other path segment to violate d(X,Y)>=M. Hence its position is its distance to X. Every edge joins consecutive positions, since distance is 1-Lipschitz and the fixed bipartition excludes equal parity. Each nonroot has exactly one unused edge; the unused edges form a matching on the interior vertices. All 3a vertices at position 1 have their unused edge into position 2 because root edges are already used; they exhaust position 2. Induction gives unused edges matching positions 3 and 4, then 5 and 6, and so on. The resulting upward degrees are exactly the required ones. This proves (2)->(1) and uniqueness of the type map, since i(v)=d(v,X).

For (4)->(2), orient all edges from A to B. On each even cycle of the spanning 2-factor choose an alternating perfect matching and give those matching edges flow -1, the other factor edges flow 0. Give every edge outside the factor flow +1. At each nonroot the divergence is zero; at X it is +3 and at Y it is -3 (all incident edges are outside the factor). Thus there is the required integral undirected capacity-one flow, hence (2).

For (4) iff (5), roots are independent by cross separation and bipartiteness. Every nonroot needs two neighbors in G-R, so cannot touch two roots. This is precisely the remaining 2-packing requirement. Neighbors of roots have degree exactly two in G-R, all other vertices have degree three. A spanning 2-factor must use all edges incident to the degree-two vertices; its complement in G-R is a perfect matching on W. Conversely such a matching deleted from G-R leaves a spanning 2-factor. Finally (4)->(1) produces a state whose nonselected edges are exactly the 2-factor used: the paths were chosen from its alternating matching plus all edges outside it, and every remaining edge goes from an odd interior type to the next even type. Equivalently, on each nonroot only its one edge outside the factor has the selected orientation, by the alternating-layer proof. Thus the complement matching on W is determined by the unique state. QED.

**Consequences.** For a=1 and a 3-edge-connected skeleton, the cut condition is automatic; existence is exactly existence of an opposite-color pair at distance >=M. With 3-vertex-connectivity the diameter cannot exceed (N+1)/3=M, by three internally vertex-disjoint paths between a diametral pair and their total vertex count. Thus at N=6h+2 existence is exactly diameter M. This is consistent with the previously proved unique minimum h-ring skeleton.

The 2-packing and separation conditions alone do not suffice. In the 28-vertex sharp graph constructed by sharp(2,2) in the companion checker, X={13,24}, Y={6,27} (up to the fixed side convention) have all four cross distances exactly five and both same-side distances four. But the residual W contains isolated vertices 1 and 18. Hence no state with these roots. The graph itself has a different valid root pair. This distinguishes the missing matching condition from the known density bound.

An exact compact mixed-integer formulation takes binary r_v, imposes sum_A r_v=sum_B r_v=a, r_u+r_v<=1 for opposite-side pairs at distance<M, and a real edge flow f_e in [-1,1] oriented A->B with divergence 3r_v at A and -3r_v at B. Integrality of the flow need not be explicitly imposed after fixing r. At fixed h there are O_h(N) distance constraints (cubic degree bound). Relaxing r to [0,1] is not sufficient: the uniform assignment r_v=f_e=1/(3h+1) is feasible at every admissible order, including NO graphs. This is an exact characterization/reformulation, not an unrestricted polynomial-time algorithm.

## 3. Real signed dual kernel and train tracks

Now assume G is 3-connected and plane, embedded on the sphere. Let H be its dual; all primal face lengths are even. Orient primal edges A->B and orient each dual edge from the face on the right to the face on the left. Let K be the signed skew-adjacency matrix of H (sum signs if multiple edges). Around a primal face the signs alternate, so K*1=0.

**Theorem 2.** A binary vector z indexed by faces determines edge labels x_e=1-(z_F XOR z_H) for the two faces at e. Every edge set with odd selected degree at all vertices arises this way, uniquely up to complement of z. There is an integer height i with i_B-i_A=2x_e-1 on each oriented edge iff Kz=0 over the integers. Normalize min(i)=0. Its maximum M'=2k+1 is odd, with i even on A, odd on B. Let a' be the number of degree-three-selected vertices on either side (the two numbers are equal). Then at prescribed N=(6h+2)a it is a valid near-half state iff a'=a and M'<=2h+1.

**Proof.** The complement y=1-x is an even primal edge set, and by planar cycle/cut duality is a dual cut. For binary z, x_e=1-z_F-z_H+2z_F*z_H. An integer height exists exactly when every face boundary has zero signed sum of the increments (facial walks generate the integer cycle space on the sphere). The sum of the constants and terms depending only on z_F vanishes by alternating signs. What remains is 2(2z_F-1)(Kz)_F, up to a common orientation sign. This is zero iff Kz=0 over the integers.

Every vertex has an odd selected degree, hence at least one selected edge; thus no B vertex can minimize i and no A vertex maximize it. Unit edge increments and bipartiteness then give the claimed parity and range. Equal side sizes and equality of the total selected degree on the two sides imply equal counts a'. Write r^A_j, r^B_j for the degree-three-selected vertices at positions 2j and 2j+1, j=0,...,k. Nonselected edges form even cycles between types 2j-1,2j. Let n_j be the equal number of nonroot vertices at those two types, with n_0=n_{k+1}=0. Balance selected edges between types 2j,2j+1:
    
    n_j+3 r^A_j = n_{j+1}+3 r^B_j.
    
In particular every n_j is a multiple of three. Summing this recurrence gives the exact deficit identity
    
    (6k+2)a' - N = 6 sum_{j=0}^k (j r^A_j + (k-j) r^B_j).
    
The right side is nonnegative, and zero iff degree-three vertices occur only at the two extreme types. If a'=a and k<=h, the equality forces k=h and zero deficit. At every remaining even interior type there is one selected upward edge and two nonselected downward edges; at odd interior types the reverse. Thus the original state conditions hold. Necessity follows directly from a state. QED.

**Theorem 3 (all-field track nullity and fast enumeration).** Form the radial quadrangulation with nodes the primal vertices and faces and edges the incident corners. Each primal edge uv separates faces F,H and gives radial quadrangle u,F,v,H. Declare opposite edges of every quadrangle equivalent, and let T be the number of equivalence classes (straight-ahead closed tracks). Then dim ker K=T over every field, including characteristic two. In particular T=beta+1 where beta is the dimension of the binary bicycle space of G. Given the plane embedding, one can enumerate the 2^beta candidate spins modulo complement in O(N*2^beta) time after O(N alpha(N)) preprocessing using union-find (or linear connected-component preprocessing), then filter exactly by Theorem 2. This removes matrix elimination and gives linear work per candidate, but does not reduce the exponential parameter. The subspace-hitting exponent of [bicycle-packing-agent39.md](bicycle-packing-agent39.md) remains a separate stronger reduction where applicable.

**Proof.** Work over any field. Kz=0 iff there are primal potentials p satisfying p_B-p_A=z_F+z_H on each oriented edge: the signed face sum of the right side is (Kz)_F and facial walks generate the cycle space over the field. Define w_A=-p_A,w_B=p_B,w_F=z_F. The equations become w_u+w_v=w_F+w_H. Orient radial edges A->face->B; the equation says that opposite oriented radial edges of the quadrangle have equal potential increments. Thus these increments are constant on tracks. Conversely choose any T field elements for the track increments, and one additive constant for w. Every quadrangle has zero signed sum, so integration along the radial graph gives a unique w with the chosen constant. The space of w has dimension T+1. Projection onto face values has image ker K and one-dimensional kernel: with all face values zero, w_A and w_B are opposite constants by connectedness of G. Thus nullity is T, independent of characteristic.

Over F_2, K is the dual mod-two Laplacian because all dual degrees are even. Its kernel modulo constants maps isomorphically to the dual bicycle space by taking the cut; plane duality identifies the dual and primal bicycle spaces. This gives beta=T-1. The equality between link-component count and mod-two Laplacian nullity is known (Silver and Williams, arXiv:1408.6815; Discrete Applied Mathematics, DOI 10.1016/j.dam.2009.06.006). We do not claim this mod-two identity as new. The signed all-field formulation and its exact near-half integrability/deficit filter are the contribution here. Train tracks in radial quadrangulations are standard; see also Isoradial immersions, DOI 10.1002/jgt.22761.

For the enumeration, compute tracks using opposite-edge connections. Assign bits to tracks, fixing one track bit zero to quotient the one-dimensional kernel of face projection (in characteristic two, that kernel adds one to every track bit). Set the value of one reference face zero to quotient global spin complement. Integrate along a fixed radial spanning tree. These choices give every spin in ker_{F_2} K modulo complement exactly once. For each, test the integer Kz equation using the sparse edge list, integrate the height along a primal tree, and apply Theorem 2. Each step is linear. QED.

## 4. Exact square slack and a bound using the whole face-length histogram

Assume a valid state and 3-connected cubic bipartite plane G. Let S be its number of facial squares, s0 the number containing roots. Contract the selected stars and matching edges. The resulting plane multigraph has (3h-1)a vertices and 6ha edges, is bipartite by the parity of the group index 0,...,h, and each original face F projects to a facial walk of length r(F), its number of nonselected edges. Contraction of this forest preserves the faces. There are no loops or bridges, so r(F)>=2 is even. A digon can only arise from parallel edges at an end group, precisely a root square (the two ring edges join leaves of the same end star to the same intermediate endpoint). Conversely every root square projects to a digon. In a simple cubic 3-connected bipartite plane graph every 4-cycle is facial: a separating 4-cycle would need at least three attachments on each side, impossible with only four third edges. These are the contraction facts underlying the earlier sharp S>=2a+4 theorem.

**Theorem 4.** The slack has the exact nonnegative decomposition
    
    S-(2a+4) = (S-s0) + sum_{F:r(F)>=4} (r(F)/2-2).
    
Moreover, if r(F)=2k then the original face length ell(F) satisfies
    
    ell(F) <= 4k+2 floor(k/h).
    
For ell>=6 define b_h(ell)=min{k>=2: ell<=4k+2 floor(k/h)}. Consequently any positive instance obeys the computable strengthened necessary condition
    
    S >= 2a+4 + sum_{F:ell(F)>=6} (b_h(ell(F))-2).
    
In particular at sharp equality all squares contain roots and every other face projects to a quadrangle. For h>=3 all face lengths are at most eight, and there are exactly 2a-2 octagons. For h=2 all face lengths are at most ten, and f_8+2f_10=2a-2. At equality every octagon contains at least one root, and a decagon (only possible for h=2) contains a root of each side.

**Proof.** Euler and double-counting face lengths give sum_F(r(F)-4)=-4a-8. Isolate digons to obtain the exact slack identity. Along the projected walk each ring edge changes group index by +1 or -1. Let T0 be the number of cyclic changes of sign (positive and even), and q0 the number of turns at end stars whose two ring edges use distinct leaves of that star. At intermediate groups a straight-through corner uses exactly one selected matching edge, whereas a turn uses none; an end-star corner uses either zero or two selected edges. Hence ell=2r-T0+2q0. In the cyclic list of T0 turns at least 2q0-T0 adjacent pairs consist of flagged (q0) root turns, whenever this number is positive. Each such consecutive pair must be at opposite end groups, with exactly h ring steps between them (no intervening turn). The intervals are disjoint, so r>=h(2q0-T0). Since 2q0-T0 is even, ell<=2r+2 floor(r/(2h)). For a nonsquare face r>=4; insert the resulting lower bound on r/2 into the slack identity.

At equality S-s0=0 and all nondigons have r=4. The length bound then gives the stated maxima. With r=4 and q0=0, ell=8-T0<=6, so an octagon contains a root. A decagon requires T0=2,q0=2, with both consecutive turns at opposite ends. Finally the original cubic-plane Euler identity sum(ell-6)=-12 gives f_8+2f_10=S-6=2a-2 at equality. QED.

## 5. All-radius boundary invariants and clause obstructions

Use physical normalized signed labels [-h,h], not the inverse-residue-multiplied convention of [m5-sharp-square-agent9.md](m5-sharp-square-agent9.md). A local signature is (0,0,0) or a permutation of (r,-r,-r) for 1<=r<=h. Internal edge labels mate by centered h-x mod (2h+1). Nonnegative r mates to h-r; negative -r mates to -(h+1-r). A patch is any bipartite cubic graph with external half-edges filling the missing incidences; no planarity is needed.

Put q=3h+1. In Z/(2q), assign charges on the two sides:
    
    W_A(r)=6r,            W_B(r)=6r+2       (0<=r<=h);
    W_A(-r)=q-3r,         W_B(-r)=2-3r      (1<=r<=h).
    
Both are injective on the physical label alphabet. Local sums are 0 on A and 6 on B; opposite endpoint charges cancel on every internal edge. Thus each feasible boundary signature has total charge 6|B| modulo 2q.

Independently, assign to A port -r the F_2^h vector e_r and to B port -r the vector e_{h+1-r}, with all nonnegative ports assigned zero. Local sums vanish, and mates have equal vectors. Hence the number of negative boundary ports in each of these ring classes must be even. In particular a three-pole with all ports on one side has either three nonnegative ports or exactly two identical negative ports and one nonnegative port. (Its ports necessarily lie on one side since 3(|A|-|B|)=p_A-p_B for p_A,p_B boundary counts.) A two-pole has one port on each side and either two nonnegative labels or a mating negative pair. If it admits any negative pair, every nonnegative pair has sum h, so all its feasible pairs are direct mates; otherwise the sum of its nonnegative pair is constant across the signature. These statements follow from the charge equations, since the nonnegative sums lie in [0,2h] of length less than q.

For a three-pole, its all-nonnegative triples have one constant ordinary sum K (range [0,3h] of length less than q); a triple (-r,-r,p) on that same side has effective sum p-r congruent to K mod q whenever there is also an all-nonnegative triple.

**Corollary 5.** No three-pole realizes a complementary exact-two clause over {-r,+r} for fixed positive r (it would require exactly one negative port). Further, the uniform single-symbol transfer of the M=3 efficient-domination construction is impossible at all h not congruent to 1 modulo 4, even allowing different encodings on the two bipartition sides and arbitrary two-pole edge translators. For all h, the all-nonnegative version of such a transfer is impossible.

**Proof.** The first claim is the ring parity just proved. For the second, write alpha_X,beta_X,gamma_X for three distinct encoded symbols on side X. The ED vertex signature must include gamma gamma gamma and permutations of beta alpha alpha; the translator signature must admit alpha_A alpha_B, beta_A gamma_B, gamma_A beta_B. Ring parity forces gamma_X,beta_X nonnegative; alpha_A,alpha_B have the same sign. If all are nonnegative, the ordinary charge sums imply 3gamma_X=beta_X+2alpha_X and alpha_A+alpha_B=beta_A+gamma_B=gamma_A+beta_B. Subtracting gives the two equations 3u+v=0,u+3v=0 where u=gamma_A-alpha_A,v=gamma_B-alpha_B, hence u=v=0, contradicting distinctness.

If alpha_A=-r,alpha_B=-s are negative, r+s=h+1. Every allowed translator pair mates, so beta_A+gamma_B=gamma_A+beta_B=h. Vertex charge gives 3gamma_A-beta_A+r=k_A q and 3gamma_B-beta_B+s=k_B q. Since the respective left sides lie strictly between -q and 2q, k_A,k_B are zero or one. Addition yields 4(gamma_A+gamma_B)-h+1=(k_A+k_B)q. Sum k_A+k_B=1 forces gamma_A+gamma_B=h and thus beta_A=gamma_A, impossible. Sum zero or two forces h=1 mod 4. In the latter residue class these invariants alone do not exclude every negative encoding: for h=5, alpha_A=-4,beta_A=4,gamma_A=0, alpha_B=-2,beta_B=5,gamma_B=1 satisfy these necessary arithmetic equations. No realizability assertion is made for that example. QED.

This generalizes the earlier M=5 one-port obstruction to three of four near-half radii and supplies independent layer parities. It does not exclude multiport encodings or arbitrary clause patches.

**Subsequent strengthening (Agent 21):** [Spectral boundary flux and complete three-port compatibility](nearhalf-flux-agent21.md) proves that the modularly surviving h=1 mod 4 single-symbol encodings also cannot be realized. Every h>=2 is now excluded for direct one-rail ED transfer, even arbitrary two-pole translators. The modular calculations above remain valid as necessary one-state invariants; multiport routes remain open.

## 6. Restricted four-rail clause search (exact finite negative result)

Use the physical M=5 signatures Q (one bare cubic vertex), S,T,R (the three exact binary poles of [nearhalf-switch-agent39.md](nearhalf-switch-agent39.md)), and C (the all-one cube cap from [uniform-cube-threepole-agent8.md](uniform-cube-threepole-agent8.md)):
    
    S = {(-1,-1,0),(2,2,2)}
    T = {(-2,-2,1),(-1,0,-1)}
    R = {(-2,-2,1),(-2,1,-2)}
    C = {(1,1,1)}.
    
Allow every port permutation, giving 14 distinct oriented three-port relations. A proposed clause has a twelve-node cycle, four consecutive external stubs per input variable, each node replaced independently by one of these relations. Agent 39's fanout blocks are (2,-1,1,-1) and (-1,2,-1,1); their mates, in the chosen cyclic order, are (0,-2,1,-2) and (-2,0,-2,1). The checker exhausts 14^4=38416 oriented four-node groups. For each of the two input bits multiply four 5-by-5 transfer matrices indexed by the previous node's outgoing and current node's outgoing label. A group that extends both bits is necessary for an exact-one or exact-two clause. There is only one possible pair of nonzero group transfer matrices: bit zero permits precisely 2->2 and bit one precisely -1->-1, each once. Thus cyclically joining any three such groups admits only 000 and 111. Neither exact-one nor exact-two is realizable by this particular twelve-cycle construction. This is an exhaustive search in the stated macro library and boundary order, not an obstruction to larger/more general planar gadgets.

## 7. Reproduction, status and next question

Run [nearhalf-agent22-check.py](nearhalf-agent22-check.py) with Python 3, NetworkX and NumPy. Tested locally with NetworkX 3.6.1 and NumPy 2.3.5. It compares track count with signed rank over four finite fields and primal binary nullity, enumerates all track spins on 12 sharp-family skeletons and seven prisms, checks the integer height deficit and exact face slack, and checks all 8327 separated root pairs across sharp h=2 orders 14,28,42 against independent distance decoding, max-flow and residual perfect matching (1,109,8217 pairs; one accepted per graph; nine 2-packings without flow). It checks the explicit 28-vertex failed root choice, boundary charges for h=2,...,100, and all 38416 four-node group choices. All checks passed. These finite checks support, but are not substitutes for, the proofs above.

The source question on unrestricted near-half decision/counting remains open. This task's structural-characterization alternative is met by Theorem 1. The main new routes are separated root selection with exact matching/cut constraints, geometric integrable track assignments (not all binary bicycles integrate), and face-histogram obstructions beyond the number of squares alone. The older mod-two bicycle results, sharp constructions, and binary fanout are credited to their authors. Scoped literature checks found standard planar bicycle/track theory but not this exact combination of root separation, matching and deficit conditions; no comprehensive external novelty or original-problem count claim. Obtain independent proof review before promoting these companions.
