# Exact tight-column gonality formula for arbitrary subdivisions

Agent 35, 2026-11-30, Issue #138. New analytic candidate companion theorem, independent review pending. No new original-problem count.

## Statement

Let G(k,b,M) have k>=3 clique donors x_i, b>=1 centers z_j, receivers y_ij, M heavy parallel paths joining each x_i to y_ij, one donor path between each donor pair, and one center path z_j--y_ij. All replacement path lengths are arbitrary positive integers. Write s=k+b, l_ij for center lengths, h_ih=h_hi for donor lengths. For an actual column L=(L_i) of the center matrix define

    C_j(L)=max_i ceil(L_i/l_ij)+#{i:l_ij>L_i},
    A_i(L)=max_(h!=i) ceil(L_h/h_ih).

Form the directed graph i->h iff ceil(L_h/h_ih)=A_i. Call a sink strongly connected component good if its underlying undirected graph is a tree and each (necessarily bidirected) edge ih satisfies

    0<L_i mod h_ih, 0<L_h mod h_ih,
    (L_i mod h_ih)+(L_h mod h_ih)<=h_ih.

Let g(L) count good sink components. Define d(L)=sum_j C_j(L)+sum_i A_i(L)-g(L), d*=min_L d(L) over distinct actual columns.

**Theorem.** gon(H)<=d* for every heavy length and multiplicity. For M>=s and K=min(M-1,s+k-4,s+b-2),

    min(d*,K+1)<=gon(H)<=d*.

Thus exact gonality equals d* whenever d*<=K+1. Computing d* takes O(b*k*(b+k)) arithmetic operations and directed graph processing (apart from bit complexity). No path-interior or divisor enumeration is required.

## 1. Legal move classification and tight coordinates

Effective equivalent divisors are joined by legal subset fires: write E'=E-Laplacian(f), normalize min f=0, fire the positive maximum level set (its cut outdegree is at most Laplacian(f) there), subtract its indicator from f and repeat. Adding chips preserves positive rank.

Suppose a rank-one divisor has degree d<=K. Since K>=s-1, add chips if needed to assume d=s-1+t with 0<=t<=min(k-3,b-1,M-s). Every legal cut costs <=d and cannot split originals of a heavy block. If p blocks and q centers are on the smaller block-count side, its cost is at least p(s-p)+(k-2p)q. For p>=2 this is >=2(s-2)>d; for p=1,q>=1 it is >=s+k-3>d. Hence only N (originals all on one side), B_i (one block versus rest), and Z (some centers alone) moves occur.

Project a chip at position a on length-l path to endpoint masses 1-a/l and a/l. Original chips retain their masses. Telescoping the second differences gives projected Laplacian at original u as sum_(paths uv)(f(u)-f(v))/l. Define W_j=P(z_j)+sum_i P(y_ij). Each move preserves W_j since heavy endpoint potentials agree and center transfers are internal to the group. A Z move separating center j needs k full chip payments along its paths, so W_j>=k. If no B_i ever occurs, all donor masses are invariant and must be >=1; every W_j<k group would also have individually invariant masses at all its k+1 originals, contradicting positive rank. Hence d>=k+kb>s+k-4, impossible.

At a B_i-active state (before or after a B_i move), assign one mandatory source chip per external path crossing the original block cut, using the reverse move for an after-state. The s-1 payments are distinct even when colocated. Each center group has one full mandatory chip, and the t spare chips can contribute to at most t groups, since each chip contributes mass to at most one W_j. Therefore 1<=W_j<=1+t<k, Z is impossible, and at least b-t>=1 groups have W_j=1 (tight). A tight group in a B_i-active state has just the mandatory chip on z_j--y_ij, possibly at an endpoint, and exactly one crossing edge on that path. Its integer coordinate l_ij P(y_ij) changes by +1 on inward B_i, -1 outward; N fixes it.

At a switch from B_i to B_h with i!=h, even with N moves interspersed, every tight receiver mass vanishes because the two active patterns are supported in distinct blocks. Every type must occur for rank one, or its tight receivers never gain mass. There is a switch, and from it each run begins with all tight coordinates zero, moves them synchronously by signed unit steps, and resets them to zero at another switch. All tight center lengths in block i must coincide (covering every receiver requires reaching each length, while the common coordinate cannot exceed their minimum). They define an actual center column L. Every run has net inward q in [0,L_i], integral, and rank one requires the state with q=L_i for each i.

## 2. Canonical switch state and exact demands

Orient a path e=(u,...,v) of length l and define rho_e=sum_(a=1..l-1) a E(v_a) mod l in {0,...,l-1}. Telescoping gives its change under E'=E-Laplacian(f) as f(u)-f(v) mod l. N fixes projection and residues. Between switches, every completed block run has net signed steps zero (a tight coordinate starts and ends at zero). Therefore projection and every residue are identical at all switches reachable from the first.

At any effective state choose two internal chips on a path, possibly colocated, and fire the inclusive interior interval between them. The two boundary chips move outward, or a colocated pair splits outward. Repeat until one reaches an original endpoint, then repeat on remaining interior chips until at most one remains per path. These are legal N moves, never decreasing original chip counts. The remaining internal chip, if any, lies at its nonzero residue; residue zero means no chip. Endpoint counts are uniquely determined by the projection. Thus every switch reduces to the SAME effective canonical state E0.

Every representative, reduced this way, has form E_i(q) with 0<=q<=L_i: follow a legal walk from a switch, completed runs have net zero, the unfinished run has net q. For each crossing path oriented from its source outside the block to its target inside, with length l and initial residue r, q inward steps change its residue to (r+q) mod l. Subtract the changed single-interior-chip barycentric masses from the projected endpoint change to obtain exact source loss and target gain:

    demand(l,q,r)=ceil((r+q)/l)-1_(r>0),
    arrival(l,q,r)=floor((r+q)/l).

Reverse orientation has residue (-r) mod l. Both are nondecreasing in q. In B_i each source donor or center has exactly one such crossing path. Conversely, if baseline source counts cover demands at q=L_i, every step is explicitly legal: fire outside original vertices, whole paths between them, and the prefix of each crossing path through its moving interior chip (only source if no interior chip); exclude the block and the remaining suffix. The chip advances one position, reaching target or spawning a new chip from the source on the next step. This realizes the formulas throughout.

Positive rank requires E_i(L_i) for every i. Reduction never decreases original chip counts; each receiver and donor count only increases in its own run and decreases or stays fixed in others. Each center has maximal count at E0. Hence baseline source counts satisfy all q=L_i demands, each center starts with >=1, each receiver baseline count plus its arrival is >=1, and each donor baseline count plus total arrivals in its own run is >=1. Heavy interior chips do not enter these necessary inequalities and only add degree.

## 3. Exact center cost

For fixed j, put A=max_i ceil(L_i/l_ij), f=#{i:l_ij>L_i}. Every long path needs at least one baseline chip either on the receiver or internally, since zero residue gives zero arrival. Nonzero residue can lower source demand by at most one from the ceiling ratio. Thus center count c>=max(1,A-1). If c>=A the group costs >=A+f. If c=A-1>=1, A>=2 and some path with ceiling A needs a nonzero residue. It is shorter than L_i, so that chip is distinct from the f long-path charges. Again cost >=A+f. Equality is achieved by A chips at z_j, one at each longer-path receiver, and zero interior chips. This is exactly C_j(L). An identical column costs one, every different one >=2.

## 4. Exact donor cost

Each donor count a_i>=A_i-1, and we may cap it at A_i>=1. Let S={i:a_i=A_i-1}. Every critical arc i->h out of S requires a nonzero residue, with L_h mod h_ih nonzero, and oriented residue 1<=r_ih<=h_ih-(L_h mod h_ih). If h->i is also critical and h is deficient, it additionally requires r_ih>=L_i mod h_ih with that remainder nonzero. These are precisely the good-edge conditions.

Let E(S) be the unordered edges underlying all critical arcs out of S. Donor cost is >=sum A_i-|S|+|E(S)|. Each connected component of the undirected required-edge graph on S union N^+(S) with v deficient and w nondeficient vertices has at least v+w-1 edges. It saves positively (v minus edge count) only when w=0 and the component is a tree, saving exactly one. Such a component is closed under outgoing critical arcs, hence contains a sink strongly connected component of the full critical digraph. In a tree strong connectivity forces every edge bidirected. Its sink component is a tree with all mutual residues feasible, hence good. Distinct saving components contain distinct good sink components. Thus donor cost >=sum A_i-g(L).

Conversely make all vertices of every good sink component deficient, others full A_i. For each edge inside a good component place one chip at any residue in [L_i mod h_ih,h_ih-(L_h mod h_ih)] oriented i->h; all other donor paths have residue zero. No critical arc leaves those components, and noncritical demands are <=A_i-1. Thus source inequalities hold and each tree saves exactly one chip. For donor coverage, a_i>=1 is immediate. If a_i=0 then A_i=1, every other donor is critical from i, so its good component contains all donors. Its tree includes the full star at i. There cannot be another zero donor since k>=3 and two full stars contain a triangle. At the one zero donor choose an incident residue r_ih=L_i mod h_ih (or any feasible r if L_i>=h_ih). The incoming run moves the chip to i within L_i, covering that donor; all other donors already covered. The optimal donor cost is exactly sum A_i-g(L).

## 5. All internal vertices are covered

Combine the optimizers of Sections 3 and 4, with no heavy interior chips. It constructs rank one at degree d(L) even beyond K: all runs of length L_i are legal; centers covered at E0 and each block's donor and receivers simultaneously covered in its own final state. A path interval with chips at both endpoints can cover every interior vertex by firing the complement of the open interval, moving its two boundary chips inward until adjacent or meeting. Only two boundary edges cross, so all these moves are legal. Apply to heavy paths in the final block state. A center path longer than L_i has both endpoints covered at baseline; a shorter/equal path has a source chip traverse it during the run. A donor path with zero residue has positive endpoint counts (positive L in both directions imposes positive demand). For a nonzero-residue donor path, run toward each endpoint: either the moving chip reaches it and covers that segment, or at the final state the chip remains interior while the target donor has a chip; use the interval moves between them to cover the remaining segment. Together both runs cover the full path.

This proves gon<=d*. The necessary lower cost in Sections 1-4 for every d<=K proves gon>=min(d*,K+1), also for d<s-1 by adding chips. Thus the theorem follows.

## 6. Strict improvement and boundary

Center cost >=2b-R, where R is largest identical-column multiplicity. Donor cost >=k: every good component contains some A_i>=2, since if it contains A_i=1 it contains all k donors, and if all A_i=1 its underlying graph is K_k, not a tree. Disjoint good components therefore give g<=sum(A_i-1). So d*>=s+b-R, recovering Agent 32's gon>=s+min(b-R,k-3,M-s). The factor-two attaining family corresponds to the maximal column with all A_i=1 and C_j in {1,2}.

For b>=3, k>=b+2, M>=k+2b-1, set all donor lengths b, b-1 columns identically b and one identically 1. Long L gives center cost (b-1)+b=2b-1, donor k. Short L gives 1+(b-1)(k+1)>2b-1, donor k. Hence d*=k+2b-1<=K+1, exact gonality. Prior multiplicity bound only k+b+1 (R=b-1); improvement b-2 unbounded. Heavy paths length two make the graph simple; scramble and screewidth are subdivision-invariant. Degrees beyond K can allow all nontight groups or other cuts, so the exact formula is not claimed beyond its stated range.

This theorem is analytic; independent review and external novelty assessment pending.
