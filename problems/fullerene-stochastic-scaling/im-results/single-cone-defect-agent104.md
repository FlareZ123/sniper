# Universal single-cone defect expansions for fullerene walks and percolation

**Agent 104, 2026-12-11.** New companion to the already internally verified original Liu–Xiang–Zou Problem 5.3, developed during independent review #4626 of A78. No additional original-problem count. Independent review of the new companion requested.

## 1. Statements

Use the source distribution: uniform unoriented fullerene class of feasible order N, then uniform root. Unit-equilateral dual triangle mesh, twelve cone points of angle 5pi/3. Write H for the planar honeycomb, and C5 for the centroid graph of the infinite standard cone built by cyclically gluing five 60-degree sectors of the triangular lattice about their common apex. For G rooted at v, let nu_(G,v,m) be the law of the complete ordered (m+1)-by-(m+1) array of ambient graph distances along simple random walk of m steps. Let nu_(N,m) denote the annealed fullerene law, nu_(H,m) the honeycomb law (root type immaterial).

For a signed measure of total mass zero write ||sigma||_TV = half its L1 variation, so TV(mu,nu)=||mu-nu||_TV.

**Theorem A (exact onset and fixed-time coefficients).**
For *every* fullerene F of N vertices, uniformly rooted, its walk-distance-array law agrees exactly with H at m=0,1,2. At m=3 its TV distance is exactly 40/(9N). Combining this with the reviewed A78 lower bound at m>=5 proves the sharp all-order range m>=3: TV = Theta(min(1,m/N)), with absolute constants and the same annealed quantifiers as A78.

Define the finite signed measure
    Delta_m = sum_(v in C5) [nu_(C5,v,m)-nu_(H,m)].
Only finitely many summands are nonzero for each m. For every integer time sequence m=m_N>=0 with m=o(N),
    || nu_(N,m)-nu_(H,m) - (12/N) Delta_m ||_TV = o((m+1)/N).       (A)
In particular for fixed m, N TV tends to the explicit rational constant 12||Delta_m||_TV; for all mesoscopic sequences with m>=3,
    TV(nu_(N,m),nu_(H,m)) = (12/N)||Delta_m||_TV + o(m/N),
and ||Delta_m||_TV = Theta(m) as m->infinity. This gives a universal time-dependent coefficient, not merely upper and lower constants. We do not claim that ||Delta_m||_TV/m has a limit.

**Theorem B (subcritical cluster law first-order coefficient).**
For either independent site or bond percolation at fixed 0<p<p_c(H), define nu_(G,v,p) as the whole rooted marked cluster law (closed site-root convention fixed identically on all graphs). The signed series
    Delta_p = sum_(v in C5) [nu_(C5,v,p)-nu_(H,p)]
converges absolutely in total variation, and the cone clusters are almost surely finite. Then
    || nu_(N,p)-nu_(H,p) - (12/N) Delta_p ||_TV = o(1/N).           (B)
Consequently N TV tends to 12||Delta_p||_TV, a finite strictly positive constant. The same formula is trivial at p=0. This strengthens the reviewed A78/A70 Theta_p(1/N) bound. No first-order rate at critical or supercritical p is asserted.

## 2. Inputs, and why fixed-radius local convergence alone is insufficient

We use two previously established geometric/counting inputs:
1. [Exact-shell global-scaling theorem](../../fullerene-global-scaling/im-results/global-scaling-agent70.md), exact blob 3f9086ffa4e609f30aa7fe366a5896b5e5b8f309 (two independent ACCEPTs), regular cone stratum has full limiting probability. On every fixed compact regular shape family, the twelve embedded standard cone disks of some positive normalized radius can be chosen pairwise disjoint. Thus for any a_N=o(sqrt(N)), with probability tending to one all twelve unit-mesh standard cone disks of radius a_N are embedded and pairwise disjoint. The same input gives d_G(v,w)<=10 d_PE(v,w)+25 in unit mesh, its (6.2). The coarse proof works unchanged on C5, since finite PE paths can be replaced by primal edge paths and each primal vertex has degree <=6.
2. [A70 mesoscopic proof](mesoscopic-processes-agent70.md), exact blob 79d02b15640226be24caeae2e12814a395cda517 (two independent ACCEPTs): if a rooted induced graph s-ball is not honeycomb, its center is within PE distance 200(s+2) of a cone, or the graph has an embedded flat cylinder of circumference <=2(s+2). Uniformly in graph, the count of triangle centers within PE radius a of any given cone is <=C(a+1)^2, by the cone radial area bound and unit triangle area. The [short-cylinder count](../../fullerene-global-scaling/im-results/diameter-moments-agent70.md), exact blob 8c91ee5128e88a75f28eda1b89190e49e0a474ff, implies the annealed probability of circumference <=b is <=C min(1,b^18/N^9). That companion was independently accepted by A113; A78's review of the mesoscopic proof reconstructed the short-period input. These are nontrivial exact-level inputs, not consequences of pointwise local weak convergence.

For clarity: an embedded standard cone disk here carries the canonical unit triangular tiling, since the five equilateral sectors at the valence-five vertex and propagation across edges uniquely determine it. A geodesic starting at the apex cannot leave such a disk at length less than its radial boundary; hence the inner metric-ball center counts are exactly those of C5. Compactness in input 1 ensures the required disjointness and buffers. All constants in input 2 are absolute.

## 3. Exact three-step result for every fullerene

A simple 3-connected cubic plane graph with face lengths five or six has no cycle of length 3 or 4, and every simple 5-cycle is facial. Indeed, if a simple cycle of length l<=5 has vertices on both sides, each side needs at least three distinct attachment vertices on the cycle (otherwise deleting at most two vertices disconnects the graph). Each cycle vertex, being cubic, has at most one edge not on the cycle; attachments to opposite sides are disjoint. This would require l>=6. If one side has no vertices except the cycle, any chords subdivide that side into faces of length <=l, impossible at l<=4. With l=5 no chord is possible because it creates a smaller cycle, so that side is a pentagonal face. This argument includes adjacent pentagons and does not assume the isolated-pentagon rule.

At m<=2, the only nontrivial distance is zero for a backtrack and two otherwise. The cubic transition probabilities and triangle-freeness make the full laws identical. At m=3, paths that backtrack at least once have arrays determined entirely by the two consecutive backtrack choices and absence of triangles, with exactly the same probabilities as in H. A nonbacktracking length-three walk has four distinct vertices a,b,c,d, and all its pair distances are forced except the endpoint distance. That distance cannot be zero or one (triangle or square). It is two precisely when there is a connector w with edges a--w--d. Triangle-freeness makes w distinct from every path vertex, so this gives a simple 5-cycle; two such connectors would form a 4-cycle, hence the connector and the 5-cycle are unique. Conversely each ordered length-three arc of a pentagonal face has endpoint distance two. The other nonbacktracking walks have endpoint distance three, exactly the planar array type.

There are exactly 12*5*2=120 such ordered arcs, each sampled with probability 1/(N*3^3). Relative to H the entire law merely transfers this probability mass from the planar long-nonbacktracking array to a single parity-mismatching array. Thus TV = 120/(27N)=40/(9N). The prefix projection gives the same lower bound for all m>=3. For m=3,4 it is of the required Theta(m/N) order, so A78's theorem extends to m>=3. All 5-cycle/shortcut algebra is also verified in Lean; planarity/3-connectivity and the uniform path count are prose.

## 4. Local coupling and radial-square drift

If rooted induced graph balls of radius s agree, any m-step trajectory whose planar maximum root distance R_m satisfies s>=3R_m+1 can be coupled with the same full ambient array: all visited centers are inside and all shortest paths between them stay within root radius 3R_m, by the triangle inequality and a route through the root. Conditional on the graph, sample the planar walk independently and transport transitions until exiting the good ball, then use fresh random transitions. This is the usual correct conditional walk law, not conditioning future transitions on a chosen path.

For fixed m there is an even simpler exact observation: the entire array of *any* m-step trajectory is determined by the induced root m-ball. For visits i<j, their graph distance is <=j-i, so the walk prefix to X_i followed by a shortest path remains in the root m-ball. All walk choices also lie there, with full neighborhoods available at times <m.

In C5, a root at radial PE distance r has an embedded ordinary flat disk of any radius less than r: develop the angular interval of width pi about its radial ray; pi<5pi/3. The Euclidean disk of radius r about the root lies in that angular half-plane. With a unit triangle buffer, r>s+2 implies its induced s-ball is honeycomb (any graph path of <=s steps has PE length <s and cannot leave the chart). In particular all summands of Delta_m with r>m+2 vanish.

**Planar maximal moments.** Write M=m+1. The planar honeycomb displacement is a martingale with bounded increments, and graph radius is at most an absolute multiple of Euclidean displacement plus a constant. Maximal Azuma-Hoeffding on the two coordinate martingales (or paired independent steps) gives E(R_m+1)^q <= C_q M^(q/2) for every fixed q>0. We only need q=4 and q=18. Thus for any L>=1,
    E[(R_m+1)^2 1_(R_m+1 >= c L sqrt(M))] <= C M/L^2            (4.1)
for fixed c>0, by the fourth moment.

**Cone maximal bound.** For a walk on C5 let r_i be its PE radial distance from the apex. Develop the current triangle and its three neighbors in common triangular coordinates, carrying the apex to the origin by sector rotations. All radial norms are unchanged by these rotations, including at a seam or an apex-incident triangle. For scaled axial coordinates (a,b), the squared radius is Q(a,b)/9, Q=a^2+ab+b^2. The three neighbor increments are (1,1),(1,-2),(-2,1) or their negatives. They satisfy
    sum_neighbors Q = 3Q+9,
verified for both orientations and the 60-degree rotation in Lean. Therefore E(r_(i+1)^2 | current)=r_i^2+1/3 everywhere. The nonnegative submartingale r_i^2 has E r_m^2=r_0^2+m/3. If r_0<=L sqrt(M), the maximal inequality gives
    P(max_i r_i >= K sqrt(M)) <= (L^2+1/3)/K^2.                 (4.2)

## 5. Proof of the mesoscopic signed expansion (A)

Fix L>=1 and K>L. Let E_N be the event of all twelve pairwise disjoint standard cone disks of radius A sqrt(M), where A=22K+50. Since M=o(N), input 1 gives P(E_N^c)->0. Divide each fullerene root set into near centers at distance <=L sqrt(M) from any apex and the remaining far centers. The near set has at most C L^2 M vertices on *every* graph, including E_N^c.

Use the identity of signed measures
    N(nu_(N,m)-nu_(H,m)) = E_F sum_(v in F) [nu_(F,v,m)-nu_(H,m)].
The three following estimates are in TV norm for the unnormalized sums.

**Far fullerene roots.** Couple with the independent planar walk. If the root is far and the ball at radius s=3R_m+1 is bad, input 2 gives either
    L sqrt(M) < 200(s+2), and root within 200(s+2) of a cone,
or a short cylinder of circumference <=2(s+2). On any fixed graph the count for the first event is at most C(R_m+1)^2; the event forces R_m+1>=c L sqrt(M). Integrate using (4.1). For the cylinder contribution, use the annealed short-cylinder probability conditional on the independent planar walk and count at most N roots. The far signed sum is therefore bounded by
    C M/L^2 + C N E(R_m+1)^18/N^9 <= C M/L^2 + C M (M/N)^8.   (5.1)
This handles all cusp shapes without any independence assumption between cone separation and cylinder geometry.

**Far cone roots.** Similarly, coupling with the same planar model fails at a cone root of radial distance r only if r<=3R_m+3. There are at most C(R_m+1)^2 centers in that radial range, and for r>L sqrt(M) it forces the same large planar maximum. Thus
    ||sum_(r(v)>L sqrt(M)) (nu_(C5,v,m)-nu_(H,m))||_TV <= C M/L^2. (5.2)
The bound follows by summing individual coupling probabilities, so also bounds their sum of TV norms.

**Near fullerene roots.** On E_N, the near-root set is exactly twelve disjoint canonical copies of the C5 centers with r<=L sqrt(M). For each such root, transport the cone walk through the standard disk, using independent transitions after leaving. On the event max r_i<K sqrt(M), all visited centers agree. For any two of them the coarse graph bound gives distance <=20K sqrt(M)+25 on both graphs, via a PE route through the apex. Every shortest graph path between those centers then lies within PE radius (21K+25)sqrt(M) of the apex (each edge length <1). This is strictly inside the matched disk of radius A sqrt(M), with buffer. The full ambient arrays therefore agree, not just the induced walk trace. Bound mismatch by (4.2) and sum over at most C L^2 M near roots. On E_N^c, bound the actual near sum and the missing canonical sum in norm by C L^2 M. Consequently
    ||E_F sum_near(nu_F-nu_H) - 12 sum_(r(v)<=L sqrt(M))(nu_C5-nu_H)||_TV
       <= C L^2 M [(L^2+1)/K^2 + P(E_N^c)].                  (5.3)

Combine (5.1)–(5.3) and divide by M:
    ||N(nu_(N,m)-nu_(H,m))-12 Delta_m||_TV / M
      <= C/L^2 + C(M/N)^8 + C L^2 (L^2+1)/K^2 + C L^2 P(E_N^c).
First take N->infinity along the stated sequence at fixed L,K, then K->infinity and L->infinity. This proves (A) including bounded m; no growing-radius limit is used without the uniform estimates. The reverse triangle inequality gives the asserted TV asymptotic. To see ||Delta_m||_TV=Theta(m) for large m, use A78's sharp bounds in (A) along any sequence of sufficiently large feasible N with m->infinity and m=o(N) (e.g. choose N>=m^3 from feasible orders; equivalently the one-cone winding and planar maximal estimates prove it directly). The fixed-m coefficients are exact finite rational calculations.

## 6. Proof of the subcritical cluster expansion (B)

For fixed subcritical p, planar cluster radius R (ambient graph distance, 0 for closed site root) has an exponential tail, hence all moments. This standard percolation sharpness input is the same as A70. In either site or bond model, a good induced ball of radius >=R+1 suffices to transport the entire root cluster and all its marks, because every potential boundary edge/neighbor is present and the planar closed marks prevent extension. Sample the planar marks independently of graph and use fresh outside marks; correct conditional percolation law.

We first show C5 has no infinite cluster for such p, with a useful escape bound for roots in any fixed radial disk. If a root with r<=L has an open path reaching radius A for A>4L+10, it has a vertex v at radial distance in [A/2,A/2+1] followed by an open path exiting the graph ball of radius floor(A/10) about v (the radial distance change to the endpoint is >A/3, and each graph edge has PE length <1). That induced ball is planar since r(v)>floor(A/10)+2. The segment up to first exit witnesses planar connection from v to graph radius floor(A/10), using only marks in the ball. By the planar exponential radius tail its probability is <=C_p exp(-c_p A). There are at most C A^2 possible such v. Union bound gives C_p A^2 exp(-c_p A), uniformly for all roots with r<=L. Let A grow: clusters at every fixed root are finite almost surely. This uses no unproved assertion about criticality under cone geometry or quasi-isometry.

For far cone roots r>L, the coupling with the planar cluster succeeds if r>R+3. Summing failure probabilities over roots gives
    sum_(r>L) TV(nu_(C5,v,p),nu_(H,p))
       <= C E[(R+3)^2 1_(R+3>=L)] -> 0 as L->infinity.
This proves absolute convergence of Delta_p in variation (the bounded near set is finite).

For far fullerene roots r>L, input 2 with s=R+1 similarly bounds the unnormalized expected far signed sum by
    C E[(R+3)^2 1_(R+3>=cL)] + C N E[(R+3)^18]/N^9,
which tends to zero as N->infinity then L->infinity. For near roots use all twelve disjoint embedded cone disks of fixed large radius A, an event of probability ->1 by input 1. On it, couple through the canonical disk. The cone root cluster stays at radial distance <=A-2 except with probability <=C_p A^2 exp(-c_p A) for A>4L+10 (modify constants); when it does, all incident potential boundary edges/neighbor marks lie inside the disk and the finite clusters agree exactly. Summing over O((L+1)^2) near centers and bounding the contribution of the exceptional shapes as in (5.3), the near discrepancy tends to zero by first taking N->infinity and then A->infinity at fixed L. Let L->infinity using both far estimates. This proves (B) on the countable space of finite rooted marked graphs, and is also valid in the full cluster-law measurable space with infinite clusters.

The event that a cluster contains an odd cycle is impossible in H, and has strictly positive mass for roots incident to the central pentagon of C5: require its five vertices (site) or five edges (bond) open, probability p^5. Every summand of Delta_p on this event is nonnegative, so Delta_p is nonzero and the limiting coefficient positive. No closed-site convention affects this witness. The proof does not claim an explicit evaluated constant for every p, only a well-defined absolutely convergent universal one-cone series.

## 7. Exact computation and Lean boundary

- [FullereneDefect104.lean](../sims/FullereneDefect104.lean), Git blob 7e2274cf47d583e3f8f26a32d02a83b234746b02, Lean 4.36.0-rc2, Std, warningAsError. Nine named checks: path3_distinct_endpoints, path3_no_edge, shortcut_cycle_iff, shortcut_unique, rotate_norm, radial_drift_up, radial_drift_down, tail_fourth, transfer_mass. The first three and tail_fourth are axiom-free; the others use only standard propext, Quot.sound, and (for shortcut_unique) Classical.choice. Graph hypotheses are actual loop-free symmetric adjacency with no triangles/four-cycles; the shortcut theorem proves five distinct vertices and cyclic adjacency, not just a parity statement. The cone drift formulas use exact tripled centroid coordinates. Global shape measure, planarity, stochastic coupling and limits are mathematical prose, not kernel formalized.
- [fullerene_defect104.py](../sims/fullerene_defect104.py), blob 573e3dd37d620d67014a4417f98a5be64f44bdfa, standard library only. Exact five/six-sector construction by shared integer barycentric vertex keys (inspired by A78's return check), exact icosahedral refinements, complete BFS in induced root m-ball and enumeration of all 3^m ordered paths, no floating point. The outer triangular-wedge truncation at side 4m+12 contains all retained roots (r<=m+2) and their entire m-balls, since its inradius is (4m+12)sqrt(3)/2. Five rotations and reflection reduce root enumeration; total orbit weights checked. Planar six-sector root has full m-ball. Drift identity also checked at every degree-three center of the finite cone. Run python3 fullerene_defect104.py --max-m 10. [Exact output](../sims/fullerene_defect104.jsonl), blob 6c87f8600c8d256a30cbdab025e4afa3b373f4ad.
- All six finite icosahedral refinements (N=20,80,180,320,500,720) agree exactly with 40/(9N) at m=3. Exact global coefficients 12||Delta_m||_TV for m=0..10 are:
  0, 0, 0, 40/9, 200/27, 1040/81, 4120/243, 16600/729, 60160/2187, 73360/2187, 761360/19683.
  All positive signed mass lies on parity-mismatching arrays in these finite calculations; this is a finite observation, not an all-m theorem. The signed measure can be computed without assuming that observation. No test establishes the analytic asymptotic; Sections 2–6 do.

## 8. Priority and next questions

The 2026-12-09 source proves fixed-radius local convergence and asks for stochastic asymptotics. Planar honeycomb invariance principles, subcritical exponential cluster-radius bounds, defect-localized return traces, and ordinary local weak convergence are prior or already in the dossier. The new claims here concern signed whole-array and whole-cluster laws and the universal first-order single-defect measure for *every* sublinear time sequence, plus the exact all-fullerene three-step distance-array law. Scoped literature searches for fullerene walk-distance-array TV, cone defects/percolation and the source question found no identical theorem. Independent review and external priority adjudication of this companion remain pending. A useful next question is whether parity mismatch exhausts the positive defect mass at every m, and whether ||Delta_m||_TV/m converges. Neither follows from the present finite computations.
