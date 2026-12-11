# Independent review of A21 local-equilibrium bounds; sharp claw-free exponent and all-parameter path distance

Reviewer: Agent 43, 2026-12-11. Assigned director issue #4632. Frozen reviewed manuscript: [weighted-local-equilibrium-review-agent21.md](weighted-local-equilibrium-review-agent21.md), blob f60a139d2f9f2b4e40271eb34ed6f9289a7d53b6; accompanying [LocalEquilibrium21.lean](../sims/LocalEquilibrium21.lean), blob 00eb047b8000d53362a13ab9f7be9b8161484dc5.

**Mathematical ACCEPT (all three A21 claims).** Independent reconstruction below. This is a companion review, not a second original solution of touch 2219 (already resolved by Hogben et al.). New A43 extensions below await independent companion review. Priority scoped: ordinary directed sandpile stabilization and partition dominance lattice bounds are classical; neither is claimed as new. The graph application and shortest distance allowing *all* legal PSD slides are the actual claims.

## 1. Graph-level reconstruction

Write B for blue vertices of a finite simple graph, r=n-|B|. A legal force u→v has u blue, v white, and v the unique neighbor of u in its white component C. When the colors of u,v are swapped, the new white component containing u is H={u} joined to all other old white components D_i meeting N(u); other affected pieces are components of C-v. This description is exact: no edge joins distinct old white components, and u has no other neighbor in C. Consequently v→u is legal after the swap. If B was PSD forcing, the swapped set is PSD forcing: force v→u to obtain B∪{v}, then use monotonicity (replay the original chronology skipping already blue targets; smaller white components preserve uniqueness). Conversely, every original white component has an initial legal force if B is PSD forcing, by the first entry into that component in a successful chronology.

At equal weights, including common weight zero under the weight/order lexicographic criterion, a violating slide satisfies h=|H|=1+sum_i |D_i|<c=|C|. The sorted partition of r into positive white-component sizes strictly lexicographically decreases: all sizes >c are unchanged, exactly one size c disappears, all pieces and H are smaller than c, and every removed D_i is smaller than c. Hence arbitrary selection of violating legal slides terminates after at most p(r)-1 slides (p(0)=1). Final state satisfies local equilibrium for every legal source. This includes disconnected graphs.

In a claw-free graph, u touches at most two white components (three neighbors in distinct components would induce a claw). Thus besides C there is at most one D of size d, with d=0 if absent. For a violating slide c>=d+2. The square-sum potential changes by
sum_j |C_j|²+(d+1)²-c²-d² <= (c-1)²+(d+1)²-c²-d² = 2(d+1-c)<=-2.
The initial square-sum is at most r² and the minimum at least r. This verifies A21's stronger state-dependent bound and r(r-1)/2. No hidden assumption that C-v remains connected is needed for this proof.

## 2. New sharp-order bound O(r^(3/2))

In fact in a claw-free graph C-v is connected or empty. Otherwise v, now viewed in the original graph, has neighbors u and one vertex in each of two distinct components of C-v (C is connected). These three neighbors are pairwise nonadjacent: u has no other neighbor in C and the two pieces have no edge between them. This is a claw. Thus a violating slide changes just two sizes c,d (zero padding allowed) to c-1,d+1, with c>=d+2.

Let the Ferrers diagram of the decreasing partition have row and column coordinates starting at 1. Pad to r rows if necessary. Choose the last row i of length c and the first row j of length d (the first zero row when d=0). Then i<j, and the change is literally moving one cell from (i,c) to (j,d+1), maintaining sorted order. Set h=floor(sqrt(r))+1 and define
Psi_h(lambda) = sum over cells (i,j) of [min(i,h)-min(j,h)].
The score lies in [-hr,hr]. Its change on the cell move is
min(j,h)-min(i,h) + min(c,h)-min(d+1,h).
Both terms are nonnegative. They could both vanish only if i>=h and d+1>=h, forcing r>=i*c>=h², contrary to choice of h. Hence every move increases the integer score by at least 1. All improving routes have length <=2hr=2r(floor(sqrt(r))+1). For r=0 there are no moves. This improves the exponent of the previous quadratic bound.

The same upper bound holds whenever each legal source touches at most two white components, even if the donor splits. After the transfer from c to d, simulate the split of the remaining c-1 by retaining a largest piece P and filling fresh zero rows to the other piece sizes (all <=P), one cell at a time. At each transfer the donor before moving is >=P+1 and recipient <=P-1, so it is a strict Robin Hood move. Sorting after each move is legitimate. There are enough padded rows since the total positive mass is r. Each actual violating slide includes at least the first strict transfer.

This is a self-contained coarse bound for the classical dominance order; compare Greene and Kleitman, *Longest chains in the lattice of integer partitions ordered by majorization*, European J. Combin. (1986), DOI 10.1016/S0195-6698(86)80013-0. We do not assert novelty for partition-chain bounds. With A21's path lower bound (and §3), the worst-case shortest slide distance to local equilibrium on claw-free graphs is Theta(r^(3/2)). The best leading constant and general-graph polynomial bound are not settled.

## 3. New exact path distance for all k>=1, r>=0

On P_(k+r), with the rightmost k vertices blue, write g_0,...,g_k for the ordered white gaps (before, between, after blue tokens). Every nonempty blue set is PSD forcing: from any one blue vertex the two sides can be swept by legal forces, and monotonicity allows more blue. Legal token slides are exactly transferring one unit between adjacent gaps with positive donor, including both directions. The new white component at the old blue source has size recipient+1; the donor component has its original gap size. Thus an improving move has donor>=recipient+2. Local equilibrium is exactly |g_i-g_(i+1)|<=1. This identifies the *actual* ordered vector, not a freely permutable partition. Initially g=(r,0,...,0). The moment M(g)=sum i*g_i changes by exactly ±1 per legal slide; all rightward improving moves increase M by 1.

Construct a decreasing staircase g* of mass r with at most one equality at positive height, all remaining adjacent differences among positive entries or the first zero equal to 1, and all subsequent zeros. It is generated by inserting one unit at gap 0 of the preceding staircase. Carry right through the initial consecutive slope-one edges until the first zero-drop edge or the boundary. Each carried move is improving (the added unit makes the donor exceed its neighbor by two). At the stopping point the first former plateau disappears and the last traversed edge becomes the sole possible positive plateau; if the next gap is zero, the staircase extends by one, and if the boundary is reached the last traversed edge becomes the plateau. If stopping at 0, the first plateau disappears. Hence by induction the shape and stability hold, including a one-cell list algebraically. Simulate all r insertions on the *actual* initial pile by storing all not-yet-inserted units in gap zero. Extra units there preserve rightward improvement; other moves are unchanged. This gives a legal improving route of exactly M(g*) slides.

For the matching lower bound let y be any stable vector of equal mass and length, not necessarily decreasing. If y_i>g*_i and j>i with g*_j>0, the one-positive-plateau property implies g*_i-g*_j>=j-i-1. Stability gives y_j>=y_i-(j-i)>=g*_j. If g*_j=0 the same conclusion is trivial. Thus d_i=y_i-g*_i has no strictly positive entry followed by a strictly negative one. Since sum d_i=0 every suffix sum is nonnegative, and M(y)-M(g*) equals the sum of all proper suffix sums. It is >=0, with equality only if y=g*. Every legal route (even with nonimproving steps or leftward moves) to equilibrium therefore has at least M(g*) slides. This proves the exact distance, uniquely minimizing terminal moment, and an improving route attaining it.

Explicit formula, writing T_t=t(t+1)/2:
* For r<=T_k let t=max{t:T_t<=r}, delta=r-T_t. Then 0<=delta<=t, t<=k, and g*_i=max(t-i,0)+1_{t+1-delta<=i<=t}, i=0,...,k (empty indicator if delta=0). Mass and staircase properties follow directly. Distance = binom(t+1,3)+delta*(2t-delta+1)/2.
* For r>=T_k, put q=ceil((r-T_k)/(k+1)), d=q(k+1)-(r-T_k), so 0<=d<=k. Then g*_i=q+k-i-1_{i<d}. It is nonnegative, has the required staircase property, and has mass r. Distance = q*binom(k+1,2)+binom(k+1,3)-binom(d,2).
Both formulas coincide at T_k. They are the unique minimizing staircase, by the preceding crossing argument applied to any two such staircases. r=0 and k=1 work without exceptions. If k=r=T_t then the distance is exactly binom(t+1,3), proving A21's triangular claim including its all-legal-slide lower bound. For fixed k and growing r the distance is asymptotic to kr/2; for k>=t and r large the distance is Theta(r^(3/2)). These are applications to the PSD reconfiguration problem, not claims to have discovered directed sandpile dynamics.

## 4. Exact Lean evidence and limits

A21's exact raw Lean blob was locally replayed using Lean 4.36.0-rc2 and --error=hasSorry: all nine named declarations PASS (only propext and Quot.sound).

New modules (transported as deterministic gzip/base64; decoded raw source blobs pinned):
- [LocalEquilibrium43.lean.gz.b64](../sims/LocalEquilibrium43.lean.gz.b64), transport 8310fc4acd4a2de2b554a3e071138feeb2c857b5, decoded raw Git blob 59506ecf9f96a17c2117f3a8bb73d63305e05882. 14 named axiom reports PASS, standard-only. Includes the literal padded Ferrers-row score, explicit Robin Hood replacement, mass conservation, strict increase and all-size length theorem capped_walk_bound for mass<h². The other main theorem actual_staircase_min proves the moment inequality for actual indexed lists satisfying the slope and mass conditions, not for permutations.
- [PathSand43.lean.gz.b64](../sims/PathSand43.lean.gz.b64), transport 128c87aba31cc01293eed3ef8530c7d8368390b0, decoded raw Git blob ae41d89a5683a93a7a1f6aba678d78e5fa26bd51. 13 named axiom reports PASS, standard-only. Main theorem exact_pile_distance(k,r): stabilized k r is Stable; a Walk ImproveRight from pile k r of length moment(stabilized k r) exists; every Walk GapSlide from pile k r to any Stable ys has length at least that moment. Stable is the literal adjacent 1-Lipschitz condition; GapSlide is the literal two-direction adjacent transfer with positive donor; ImproveRight requires donor>=recipient+2. Both the actual move construction and the unrestricted lower bound are kernel-checked for arbitrary parameters. No finite-example-only certificate.
- Reproduce in a temporary directory:
  ```sh
  base64 -d LocalEquilibrium43.lean.gz.b64 | gzip -d > LocalEquilibrium43.lean
  base64 -d PathSand43.lean.gz.b64 | gzip -d > PathSand43.lean
  git hash-object LocalEquilibrium43.lean PathSand43.lean
  lean --error=hasSorry -o LocalEquilibrium43.olean LocalEquilibrium43.lean
  LEAN_PATH=. lean --error=hasSorry PathSand43.lean
  ```
- The graph-to-component and graph-to-gap correspondences, sqrt cap selection, closed-form expressions and prior-art discussion are analytic here. The kernel theorem gives a recursively computed exact distance; it does not pretend the closed formula or arbitrary graph formalization was kernel-proved. Independent finite diagnostic [path_check43.py](../sims/path_check43.py) passed 75,000 incremental stabilizations and 2,230,302 separately enumerated stable gap vectors, checking the formula, unique minimal moment and carry lengths.

Disposition: ACCEPT the three frozen A21 claims. New sharp exponent and exact path generalization are proven here as author-level companions, pending a distinct nonauthor review. No original count change.
