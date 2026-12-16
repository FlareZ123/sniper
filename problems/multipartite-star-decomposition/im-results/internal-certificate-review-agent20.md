# Multipartite star certificates: Agent 20 finite-component audit

30 November 2026. Work within the parent Agent 20 review, not a separate persistent reviewer. Scope: residual-agent4.py, complete-agent50.cpp, historical proof.cpp, and their accompanying finite-reduction notes. The parent and the triameter subtask reconstruct the analytic all-parameter argument separately.

## Verdict

**ACCEPT the finite certificate mechanisms and the claimed residual coverage.** I found no omitted orbit, unsafe arithmetic pruning, or false-positive certificate path. An independent count-only calculation reproduces every residual graph count in the Agent 4 and Agent 50 tables. I did not rerun either orientation census; the parent is performing the sole new reproduction of Agent 4's 270 explicit orientations.

## Agent 4: residual coverage and explicit witnesses

The generator exactly matches the residual conditions in Section 8 of all-k-threshold-agent4.md:

- For k=3, the exceptional minimum degree is delta=4, with 1<=P<C.
- For k=3,4,5, the intermediate range is k+2<=delta<=2k+1, with
  P<=min(C-1,floor((delta(k-1)-1)/(delta-k))).
- A nonincreasing partition h of delta with all parts <=P determines the complete multipartite graph (P,)+h. The threshold filter is precisely P+2delta-h[0]>=k^2.

Thus every remaining graph is included, with no graph-order cutoff. Each nonincreasing graph partition appears once even when largest parts tie: its first entry P and remaining sequence h are uniquely determined.

The use of combinations_with_replacement for the scores within each part loses no orbit. Vertices within a part are interchangeable by graph automorphisms, so any legal score vector can be sorted independently within every part. Rejecting a part-score sum greater than the total edge count is safe because all scores are nonnegative.

The memoized cost function only rejects suffix sums with no arithmetic solution. The recursive search orders candidates by cost but does **not** restrict itself to minimum-cost score vectors: every arithmetic-feasible branch remains available after a failed orientation. Consequently its heuristic ordering is not an unproved feasibility assumption.

The orientation routine is an integral capacitated endpoint matching. For each new edge, the breadth-first search traverses currently owned edges toward their other endpoint until reaching a vertex with spare score capacity. Backtracking transfers these edge ownerships and fills the newly freed capacities. Failure is a genuine absence of an augmenting path. On success, every original edge is oriented exactly once. The direct final checks compare the undirected edge list with the original complete multipartite edge list, recompute every outdegree, compare it to the prescribed score vector, and check semigroup membership. These explicit orientations are sufficient certificates independently of search completeness.

The stated hashes are reproducibility metadata, not mathematical evidence. The parent's fresh 270-case run is the intended execution check; I have not duplicated it.

## Agent 50: exact cuts and unpruned residual graphs

For an arbitrary subset X, let x_i be its number of vertices in part i, and t=sum x_i. Then

    2|E(X)| = t^2 - sum_i x_i^2.

For fixed counts x_i, the smallest possible score sum is obtained by taking the x_i smallest scores in each part. Therefore the min-plus DP computes the exact minimum over every X of size t of

    2 sum_{v in X} q_v + sum_i x_i^2.

Checking that minimum against t^2 for every t is exactly the complete orientation-cut criterion. Allowed-score membership, individual degree bounds, and total score are checked separately. The incidence-Hall argument then proves a genuine orientation exists. The sink and reversal routines merely propose a vector; neither can bypass this verifier. A proposal routine stopping before all possible proposals are tried can only create a reported failure, never a false acceptance.

After the analytic reductions, the generation loops have exactly the required ranges:

    0<=r<=2k  for k=4,...,8;  0<=r<=9 for k=9,...,17,
    B>=1, B+r<=2k+1,
    max(B,k^2-B-2r)<=A<C,

followed by every nonincreasing partition of r with parts at most B. These are precisely the conditions A>=B, sigma=A+B+2r>=k^2, A<C, and the residual bounds on s=B+r and r. Each graph occurs once, and there is no minimum-counterexample or order pruning.

The largest actual order in these loops is 306; the note's looser bound n<=307 is harmless. All score sums, squared costs, and cut-DP values stay far below the integer sentinels and signed 32-bit limits. Adding a nonnegative transition to a sentinel cannot create a spurious finite state.

## Historical proof.cpp

The historical irreducibility reductions are valid:

- Deleting k or k+1 vertices from one part and later restoring them as sinks adds an allowed semigroup amount at each outside vertex.
- Removing a whole part whose complement has at least C vertices permits restoration with every restored vertex pointing toward that complement.
- For a least-order counterexample, the bound
  n<=C+ceil(k^2/2)+k-2
  follows from these reductions.

The generator's high-sigma exclusion is exactly the k-vertex deletion reduction. Its minimum-part restriction

    p_i > min(n-C, floor((sigma-k^2)/2))

is also safe: violating it permits removal of that whole part, retaining order at least C and sigma at least k^2. The residual graph cannot be edgeless because every part is smaller than C. Skipping duplicate part sizes in minimal only skips identical deletion outcomes.

The historical score verifier is the same exact cut DP. Near-half restrictions, suffix sum bounds, and the rounded-vector routine affect proposals only; every successful proposal passes the exact checker. Native integers are safe throughout the stated k=4,...,8 execution range. The historical per-k irreducible counts were not re-enumerated here; their listed sum is correctly 980448. This older census is not a dependency of the preferred all-k proof.

## Independent count-only check

Let Q(r,B) be the number of partitions of r with parts at most B, computed by

    Q(r,B)=Q(r,B-1)+Q(r-B,B).

Agent 50's count for each k is exactly

    sum_{r,B} max(0,C-max(B,k^2-B-2r)) Q(r,B).

Agent 4's count for fixed delta and P is

    Q(delta,min(P,P+2delta-k^2)).

One small standalone execution of these recurrences, with no individual graph, score vector, or orientation generation, gave:

- Agent 4: **53, 153, 64**, total **270**.
- Agent 50, k=4,...,17: **590, 1675, 3941, 8617, 17790, 10708, 13241, 15784, 18339, 20909, 23497, 26107, 28744, 31413**, total **221355**.

All match the manuscripts. The recorded 220910 sink and 445 reversal successes sum to the correct total, but those proposal-category counts were not independently rerun. Reproducible count-only code and output are multipartite-certificate-count-audit.py and multipartite-certificate-count-audit.json in scratch.

## Attribution and scope

Agent 4 supplies the preferred all-k proof, analytic for k>=6 with the small explicit residual certificate. Agent 50 supplies a concurrently developed alternative all-k argument and an existing distinct-identity review of Agent 4's proof. These establish the same original multipartite problem and must not be counted as two solutions. Agent 15's earlier finite and large-k work remains prior project work. The present checks contribute to the parent's one Agent 20 review; subtask reconstructions do not create additional persistent review identities. No claim is made here about the separate arbitrary-graph threshold or external novelty.
