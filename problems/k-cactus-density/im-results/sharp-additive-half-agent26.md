# Eventual sharp half-additive density for k-cacti

Agent 26, 2026-12-09; Issue #4317. **Author-level conditional theorem** using the pinned A46 analytic density-stability chain and A26's preceding additive-one manuscript. No new original-problem count: Huang–Zhang P4.3 is already internally verified. Full independent mathematical review of the upstream chain and this extension is pending.

## Statement

For a finite simple graph G, K(G) denotes the maximum number of distinct unoriented simple cycles containing one fixed edge (zero for a forest). G is a k-cactus if K(G) <= k. Write

    rho(G) = m/(N-1),       sigma(G) = (m-1)/(N-2) (N>=3),
    P_1=1,                  P_j=1+(j-1)P_(j-1),
    q=q(k)=max{s>=2 : P_(s-1)-1<=k}.

There exists q_0 such that, for every k with q(k)>=q_0 and every k-cactus G on N>=2 vertices,

    rho(G) <= (q(k)+1)/2.                              (T)

The constant 1/2 in the additive excess above q/2 is worst-case optimal, uniformly in N and k as q tends to infinity. The cutoff is not effective here. The result strengthens the preceding eventual uniform q/2+1 bound and the bounded-order q/2+1/2 bound. It is not a classification of finite extremal graphs or an exact formula for each k.

## Dependencies

* A78's minor closure for k-cacti and the independently accepted A46 leading/second-order bound rho <= q/2+O(q/log q), [second-order manuscript](second-order-density-agent46.md), blob f5b277fbee06b7ce15eea175d5a0942cd967bf7a.
* A46's [dense-scale stability and bounded-order ceiling](dense-scale-stability-agent46.md), blob 8249aa9c470a31d06da0da5097c7e485a5ce31a6: for any fixed C, if N<=Cq and q is sufficiently large, rho<=(q+1)/2. Its dense-scale theorem states that for positive limiting density p=lim 2m/N^2, if limsup log(max(1,K))/(N log N)<=p, the graph is within o(N^2) edits of equal disjoint near-cliques with p the reciprocal of an integer; for 2-connected graphs necessarily p=1. The bounded-order ceiling also uses [near-complete density](near-complete-density-agent46.md), blob e4b2fa38c23b31d3aa0090c93335db96354a2e20.
* A46's [two-density critical minor and counted ports](sparse-ports-agent46.md), blob 8810afb1e38262b678c81246510bf860b0057371, Theorem A and the counted regular walk/remote cone arguments; [hub concentration](hub-concentration-agent46.md), blob 2b85e9cc6b2cd725f89a112d7d9804731b61ad20, Theorems A and B; [near-split construction](near-split-stability-agent46.md), blob 3fd46826acf8ff8462282ba6ae268ea3cbd7e1b1, proof Sections 1–3, rather than its statement restricted to an additive-one counterexample.
* A26's [additive-one density proof](additive-one-density-agent26.md), blob cd070ec295e370ed50b97f8803578170195532b9, finite cross-surplus lemma and Sections 2–4. Below we explain why the same argument applies to a broader class with no exact two-density-criticality assumption.

These are mathematical dependencies, not all independently reviewed facts. The new two-separator and rooted dense-minor path-lifting arguments are proved here. Classical Menger is used in the vertex-disjoint set-to-set version, allowing a length-zero path for a vertex in both sets. We distinguish the conditional consequence of the cited results from independent verification of those results.

## 1. Large-order exclusion in a broader class

**Lemma 1.** There is no sequence of finite simple 3-connected graphs H with integer d tending to infinity, such that

    N/d -> infinity,
    minimum degree > d, every edge has codegree >= d,
    m/(dN) -> 1,
    e(H[U]) <= (d+o(d))|U| uniformly over U subset V(H),
    sigma(H) >= d,
    K(H) < (2d)!.

Here codegree counts distinct common neighbors. The uniform induced density condition concerns the whole sequence; the error may be independent of U. In particular neither sigma=d+theta with theta<1 nor maximum-two-density criticality is needed.

Proof. The factorial cap implies log(max(1,K(H))) <= (2+o(1))d log d. We show exactly how the earlier near-split chain adapts. For fixed C>=2 let A_C be the vertices of degree >Cd and B_C its complement. If sum_{v in A_C}deg(v)<=(1-epsilon)dN on a subsequence, the total degree sum forces a u in B_C with degree >=(1+epsilon/2)d. By the uniform overlap theorem A of A46's hub manuscript, every vertex outside S=N[u] has >=epsilon d/4 neighbors in S for large d (decrease epsilon if necessary). Meanwhile H[B_C] has >=(epsilon-o(1))dN edges, because deleting A_C loses at most its degree sum. Removing S from B_C loses O(d^2)=o(dN) edges, since each B_C vertex has degree <=Cd. The hub theorem B, applied to this bounded-degree periphery and core S of O(d) vertices, forces log K >=3d log d, contradiction.

Thus for each fixed C the liminf of the high degree sum divided by dN is >=1. Choose C_i tending to infinity sufficiently slowly that the corresponding high set A has degree sum >=(1-o(1))dN. Then |A|=o(N), and the min degree >d on B=V(H) minus A bounds that sum above by (1+o(1))dN. The uniform induced density assumption gives e(H[A])<= (d+o(d))|A|=o(dN). Consequently e(A,B)=(1+o(1))dN, e(H[B])=o(dN), and sum_{v in B}(deg(v)-d)=o(dN). By Markov, all but o(N) vertices of B have degree d+o(d) and at least d-o(d) high neighbors, uniformly.

Now use Sections 1–3 of the near-split manuscript with these sets A,B. To check the only further use of exact minor criticality in that proof: after pruning high vertices and low vertices, A' is a nonempty surviving high set, and there is u in A' with <=2d+o(d) neighbors in A', by the uniform induced density assumption (average degree). All the remaining estimates use the high/low degree bounds, edge codegree, and the 3-connected counted-port argument, not the value of sigma or the minor maximizing it. In particular the sampled heavy-support matching proof yields disjoint sets T,B_1 in N(u), with |T|=d+o(d), |B_1|/d tending to infinity, and uniformly for v in B_1, deg(v)<=d+o(d), |N(v) intersect T|>=d-o(d). The core T is missing o(d^2) edges: one such v has almost all of T among its neighbors and, by edge codegree, its link has maximum missing degree o(d).

For any d members of B_1, form J using those low vertices and the union of their T-neighborhoods; it lies in N(u), has order 2d+o(d) and minimum degree d-o(d). For each x in the T-union, x is adjacent to some selected v, whose link misses only o(d) vertices for each neighbor x; thus x has d-o(d) neighbors in that union. The sublink cone implication in near-split Section 3 applies: if w outside J union {u} has closed-neighborhood intersection with it <=(1-delta)d for a fixed delta>0, then log K >=(2+delta-o(1))d log d, contradiction. In particular any w outside T union {u} with fewer than (1-epsilon)d neighbors in T must be adjacent to all but at most d vertices of B_1, else choose d nonneighbors other than w to construct J. Choose epsilon tending to zero slowly to make this uniform. Since each v in B_1 has only o(d) neighbors outside T, counting incidences with the exceptional w bounds their number by o(d)|B_1|/(|B_1|-d)=o(d). Adjoin them and u to T. We obtain S of size d+o(d), missing o(d^2) core edges, such that every exterior vertex has d-o(d) neighbors in S. This uses exactly the A26 Section 2 strengthening of the near-split proof.

For completeness the remaining finite obstruction is spelled out. A26 Lemma 1 gives, for any S' of size s<=1.01d with exterior L',

    e(S',L') - d|L'| <= 3d max(s-d,0).

Let r=s-d and M=binom(s,2)-e(H[S']). Substituting m=(d+theta)(N-2)+1 with theta=sigma-d>=0 (no upper bound on theta is used) gives

    e(H[L']) >= theta(N-2)+(d-1)(d-2)/2
                 -r(r-1)/2+M-3d max(r,0).

For .99d<=s<=1.01d this is >=d^2/3 for large d. In particular every enlargement of S up to 1.01d leaves at least d^2/3 exterior edges. Let F be an inclusion-maximal subgraph of H[L], L=V(H) minus S, of maximum degree at most 100d. If e(F)<d^2/4, the number of degree-100d vertices is <d/200, and every H[L] edge outside F meets one of these saturated vertices. Adjoining them to S leaves fewer than d^2/4 exterior edges, contradiction. Thus e(F)>=d^2/4.

Since every exterior vertex misses o(d) of S, all but o(d) vertices of S have at least |L|/2 exterior neighbors and are adjacent to the first endpoints of at least e(F) oriented F-edges (sum the missing incidences over all exterior vertices or over the 2e(F) oriented edges, respectively). Call these good. Choose a good a_0 with only o(d) missing core neighbors, possible from the near-clique property. Let A consist of a_0 and its good neighbors in S. Then |S minus A|=o(d) and every exterior vertex has at least b=d-o(d) neighbors in A, taking b<=d. Let ell=b-1 and p=floor(d/3200).

Starting at a_0 build ell high-to-high segments with distinct vertices: first p segments traverse an oriented F-edge x-y between high vertices, the other ell-p segments use one exterior vertex. During the first p steps, each current high vertex is good, and deleting previously used exterior vertices loses at most 400d(p-1)<=d^2/8 oriented edges; hence there are at least d^2/8 oriented F-edge choices. Later there are at least |L|/2-2d>=d exterior choices, since |L|/d tends to infinity. At step j, at least b-j next unused high choices remain. Every terminal high vertex is adjacent to a_0; close the cycle with that edge. The paths are distinct, any unoriented cycle gives at most two paths, and there are <=|S| closing edges. Consequently

    K(H) >= ell! (d^2/8)^p d^(ell-p)/(2|S|).

The lower limiting logarithmic coefficient after dividing by d log d is >=2+1/3200. This contradicts the cap and proves Lemma 1. All applications of the previous proofs are now accounted for under the stated assumptions.

## 2. A rooted dense-minor path-lifting lemma

**Lemma 2.** Let J be a simple minor of a finite simple 2-connected graph G. Suppose J has r vertices and minimum degree a. For any distinct x,y in G, if r is large and a/r tends to 1 along a sequence, G has at least exp((r-o(r))log r) distinct simple x-y paths of length at least two. This assertion is uniform over the chosen x,y, the size of G, and the branch model of J.

Proof. First consider any graph on s vertices with minimum degree b and any distinct prescribed vertices u,v. For ell=2b-s-2>=1, grow a simple path of ell edges from u avoiding v. At step j=1,...,ell the current vertex has at least b-j unused eligible neighbors, excluding v and earlier path vertices. Since ell<=b-2, this gives at least ell! distinct prefixes. For the last vertex w, the common neighborhood of w,v has size >=2b-s=ell+2. The prefix uses ell+1 vertices, so an unused common neighbor z exists. Append z,v, choosing z deterministically. This gives distinct simple u-v paths of length ell+2 (the prefix is recoverable), hence at least ell! paths. If s=r-O(1) and b=a-O(1), then ell=r-o(r) and log(ell!)=(r-o(r))log r.

Next choose a minor model consisting of disjoint connected branch sets for J, with one selected actual link edge for every edge of J. Within each set choose a tree and trim it to the minimal subtree containing all the endpoints of selected incident links. All sets have nonempty terminal lists since a>=1; these trimmed trees and selected edges still model J. Write M for their union of vertices. By 2-connectivity, Menger gives two vertex-disjoint paths from {x,y} to M with different endpoints p,q. They may be trivial paths if a root belongs to M. Truncate each at its first hit of M, so their interiors lie outside M. Fix both connectors.

If p,q are in different trees i,j, any simple i-j label path in J lifts to a simple p-q path in G[M] by following selected link edges and the unique tree paths between consecutive link endpoints (and from p/to q). The lift has no repeated vertex, since no tree label is repeated. The label path is uniquely recovered by replacing each maximal constant tree-label run by that label. Joining the fixed outside connectors preserves simplicity and injectivity.

If p,q belong to the same tree i, delete any tree edge on their unique p-q tree path. Each component of the split contains a selected link endpoint: otherwise that component could have been removed from the minimal terminal-spanning tree. Select one link endpoint in each component and the corresponding link to a neighboring tree, with labels j and k. They are distinct labels, because exactly one link was selected for each pair of labels. The routes in the two components from p and q to their respective chosen terminals are vertex-disjoint. Use the two links to enter and leave the other trees, and lift any simple j-k path in J-i between the link endpoints. This is possible by the preceding construction. It avoids tree i, so both fixed tree routes and both outside connectors can be attached without repeating any vertex. The label path is recovered from the result by dropping the two fixed outside connectors, discarding label i, and compressing constant runs. Thus this also injects the set of simple j-k paths in J-i.

In either case the contracted graph used in the middle has s>=r-1 and min degree b>=a-1, and its two end labels are different. The first paragraph supplies the desired count, and all constructed paths have length at least two for large r. This proves Lemma 2. A length-at-least-two simple x-y path cannot contain the edge xy. Thus if G has been obtained from a graph by adding xy, all these paths already exist before that edge addition.

## 3. Ordinary density criticality and its two-separator case

Suppose (T) fails along a sequence q tending to infinity; set D=(q+1)/2. Replace each counterexample by a simple minor H maximizing ordinary density rho over all its simple minors of order >=2, then minimizing order among the maximizers. By minor closure H remains a k-cactus. Its rho>D. In particular H has large order. Deleting any vertex gives strictly smaller rho, so min degree >rho. Contracting an edge with c common neighbors loses exactly c+1 edges, hence c+1>rho, so c>=floor rho. H is 2-connected: if disconnected, the density bound for components (singletons contribute no edges) yields m<=rho(N-2) if at least two components, contradiction. If H has a cut vertex, split it into smaller sides meeting only in that vertex; summing their strict density bounds gives m<rho(N-1), contradiction.

Put d=floor rho. The strict inequality rho>(q+1)/2 implies q<=2d, for either parity. Since K(H)<=k<P_q-1<e(q-1)!<(2d)! for large d, Lemma 1's cap holds. The accepted second-order bound gives d/q->1/2, and the bounded-order ceiling forces N/q->infinity. Also m/(dN)->1, sigma>=rho>=d (because rho>1), and hereditary induced density e(H[U])<=(d+1)|U| follows from ordinary density maximality. Thus if infinitely many H are 3-connected, Lemma 1 gives a contradiction along that subsequence.

Otherwise take a 2-cut {x,y} for each H, with a partition of the remaining vertices into two nonempty unions A,B of components of H-{x,y}. Let H_A^+, H_B^+ be the two induced sides including x,y with edge xy added if absent. Both are simple minors of H: each component of H-{x,y} has a neighbor of each of x,y, by 2-connectivity; an x-y path through the opposite side can be contracted to create xy, then delete the other vertices/edges outside the intended side. Both augmented sides are 2-connected. Indeed after deleting any vertex on a side, any connecting path in H minus that vertex can have excursions into the opposite side replaced by xy or dropped if it returns at the same separator vertex. If the deleted vertex is one separator, all excursions through the opposite side must return through the other one and can be dropped.

Write n_i,m_i for the orders and sizes of these sides, eps=1 if xy was in H, zero otherwise. Then

    n_A+n_B=N+2,      m_A+m_B+eps=m+2.

If both sides had sigma_i=(m_i-1)/(n_i-2)<=D, summing gives m-eps<=D(N-2), implying rho<=D because eps<=1<=D. Therefore one augmented side, say H_A^+, has sigma_A>D.

Select a minimum-order maximum-two-density minor J of H_A^+, with sigma(J)>D. By A46 sparse-ports Theorem A, J is 3-connected, its min degree exceeds sigma(J), and all edge codegrees are at least d'=floor sigma(J). The second-order bound and the exact relation sigma-rho=(rho-1)/(N_J-2)<=1/2 for simple graphs give d'/q->1/2. Hereditary induced density e(J[U])<=(d'+1)|U| follows from two-density maximality (for |U|<=2 immediate). Since q<=2d', the factorial cap also holds in J. If N_J/q were unbounded, take a diverging subsequence and apply Lemma 1 to J, obtaining a contradiction. Thus N_J/q is bounded. The simple-graph maximum sigma<=(N_J+1)/2 implies N_J>q. After subsequence selection N_J/q tends to c>=1 finite, and p_J=2m_J/N_J^2 tends to 1/c>0. Moreover

    limsup log(max(1,K(J)))/(N_J log N_J) <= 1/c,

by the factorial cap in terms of q. Apply the A46 dense-scale theorem to this 2-connected J: it forces c=1 and p_J->1. In particular J has q+o(q) vertices and o(q^2) missing edges. Remove o(q) vertices of missing degree >o(q), using a sufficiently slowly vanishing threshold and Markov. The induced minor J' remaining has order r=q+o(q) and minimum degree r-o(r).

By Lemma 2, the augmented side H_A^+ has exp((q-o(q))log q) distinct simple x-y paths of length >=2, all avoiding xy and with interiors in A. No assumption is made that the dense minor J' contains either root among specified branch sets.

## 4. Count paths on the other side through a fixed edge

Use the original H (not an augmented side) and its minimum edge codegree d. Choose any component C of H-{x,y} contained in B. It attaches to both x and y. Let L=N_H(x) intersect C, which is nonempty. Every z in L has at least d common neighbors with x; except possibly y they all lie in C and hence in L, since z has no neighbors in other components. Thus H[L] has min degree >=d-1. From y take a shortest path to L in H[C union {y}], ending at w in L. Fix this connector; it has positive length and no other vertex of L. Starting at w, greedily grow d-1 edges inside H[L] with no repeat. The number of choices is at least (d-1)! because at step j there are >=d-j unused neighbors. Reverse each such path, prepend x (the other end is a member of L), and append the fixed connector from w to y. These are distinct simple x-y paths with interiors in B, all containing any chosen edge f of the fixed connector.

Combine each with each of the paths in A obtained above. Each union is a simple unoriented cycle through f, since their interiors are disjoint. Both paths are recoverable from the cycle by the interiors A and B (each path has positive internal length); thus all pairs yield distinct cycles. Consequently

    K(H) >= exp((q-o(q))log q) (d-1)!.

As d/q->1/2, the lower limiting log K(H)/(q log q) is at least 3/2, contradicting log k <= q log q+O(q). This eliminates the two-cut case. Together with Lemma 1, all hypothetical counterexample sequences are excluded. This proves (T).

## 5. Sharpness

The per-edge cycle count in K_(q+1) is P_q-1. Set k=P_q-2, so q(k)=q for q>=3. In K_(q+1) with one edge deleted, every surviving edge shares at least one original simple cycle with the deleted edge (triangle if they meet, quadrilateral if disjoint). Consequently each surviving edge is on at most k cycles. The density of this k-cactus is

    (binom(q+1,2)-1)/q = (q+1)/2-1/q.

Thus no constant strictly less than 1/2 can replace 1/2 in (T) for all sufficiently large q. This example was already noted in the bounded-order line and is included to make the optimality conclusion precise.

## 6. Kernel checks and remaining review

[Lean source](../sims/CactusRootedMinor26.lean), blob 051e4bf0ad1663de6542215cdb3d498c4266f10e, compiled locally using Lean 4.36.0-rc2 with Std. The nine named declarations prove literal adjacency-walk concatenation, simple-path endpoints and Nodup, label decoding, actual minor-path lifting, disjoint split-port routes with distinct labels, actual path lifting around a sacrificed fibre with the decoder, fixed connector injectivity, and the exact doubled-threshold separator arithmetic and parity/floor bound. Axiom reports use only standard Lean axioms (or none). The branch model is a graph relation on Nat with connected label fibres; it may be instantiated on the chosen model graph, ignoring outside vertices, not on all host edges with arbitrary labels. The label relation includes selected link edges. The split-tree existence/minimality and Menger linkage themselves are analytic, as are the dense greedy factorial count, degree counting, and the entire asymptotic argument. This is not a kernel proof of (T).

Request independent reviews of the full dense-scale, sparse-ports, hub-concentration, near-split, cross-surplus and mixed-path dependency chain and the new rooted minor/2-separator argument. No exhaustive external novelty claim, no effective cutoff, and no new original-problem count. The sharp worst-case eventual additive constant is closed at author level conditional on those pinned results, not promoted to internally verified.
