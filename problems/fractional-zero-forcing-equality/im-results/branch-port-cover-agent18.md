# Quantitative port-cover deficit at every branching bridge island

Agent18, 2026-12-09. Author-level analytic theorem and local arithmetic certificate. Independent review and external priority pending; no verified-original-count change.

## Theorem

Let H be a finite connected simple graph, and G its full subdivision with every edge replaced by an arbitrary private path of length at least two. Contract the components obtained by deleting the bridges of H to form its bridge tree T. If an island I has degree at least three in T, then, for every incident bridge j with original port p_j in I,

    Z(G) - Z*(G) >= 1/(deg_I(p_j)+2).

In particular, Z*=Z requires T to be a path or singleton, without any cactus or port-coincidence hypothesis. Here Z* denotes the fractional transversal number of the nonempty forts. The ordinary formula Z=r+L-1 for nonsingleton T, where r is cycle rank and L is the number of leaves of T, and the rooted bridge-assembly lemma are in [the preceding manuscript](bridge-branch-exchange-agent18.md). The length-two formula is classical; the earlier manuscript includes its arbitrary-length extension.

## Neighbor-prescribed local rooted forcing

Write I also for its fully subdivided induced island, and r_I for its cycle rank. For original vertices p,q of I, the rooted forcing construction gives a seed set {p} union R, where R consists of r_I private subdivision vertices, with a successful chronology never forcing from q. Moreover, for any private subdivision neighbor x of p on an island edge, R can be required to contain x.

To see the last assertion, root the block-cut tree at p and follow its path to q. In the block containing the original edge e underlying x, choose the initial cycle to contain e and the desired terminal vertex of that block. If this block lies on the p-to-q route, its terminal is the next articulation on that route (or q); otherwise the terminal is its entry p. Such a cycle exists in a 2-connected block: subdivide e once and use the theorem that any two vertices of a 2-connected graph lie on a common cycle. Seed p and x on the subdivided cycle, and choose the two-direction chronology leaving the terminal unused. (When the terminal is p, x starts the single chronology around the cycle.) Extend over open ears exactly as in the preceding manuscript: orient each ear from its earlier-colored endpoint, seed its first private subdivision vertex, color the ear when the earlier endpoint is colored, then resume the old chronology, omitting already-blue targets. This never requires the old terminal to force, and contributes one seed per new unit of cycle rank. In the remaining blocks use the usual rooted construction, processing attached off-route blocks before their attachment forces and route blocks toward q. The prescribed seed belongs to the first block at p; all other private seeds and the single original entry p obey the earlier block-assembly count. The singleton island case has no prescribed neighbors and needs no private seeds.

## Branch seeds and global minimum sets

Index the d>=3 branches at I by j. Removing the subdivided island leaves disjoint branch graphs G_j. The first subdivision vertex t_j of bridge j is a leaf of G_j and the unique external adjacency of G_j is t_j--p_j. Let r_j be the sum of ranks of the islands in branch j, L_j the number of leaves of T there, and k_j=r_j+L_j. The bridge-tree construction gives the following local sets of size k_j:
* A_j, a zero forcing set of G_j whose successful chronology never uses t_j as a forcing vertex;
* C_j, a zero forcing set of G_j containing t_j.

For A_j use t_j as terminal leaf in the rooted bridge-tree construction, and for C_j use an ordinary leaf of T in that branch as terminal so the stub leaf t_j is an initial seed. The stub can have length one; its ordinary leaf start/terminal behavior is unchanged. Set C'_j=C_j minus {t_j}, of size k_j-1.

A global fort F meeting G_j must hit A_j: if A_j avoids F, the chronology never forcing from t_j prevents a first force into F, since no other vertex of G_j has an external neighbor. If p_j is outside F, then F intersect G_j is either empty or a fort of G_j; hence a nonempty trace hits C_j.

For distinct a,b, choose any local private set R_{a,b} of r_I seeds for island forcing starting from original entry p_a and leaving original terminal p_b unused, including coincident ports. Then

    S_{a,b}=R_{a,b} union C'_b union (union_{i!=b} A_i)

is a global minimum zero forcing set. Process incoming branches using their terminal-stub sets, force p_a from t_a, process the island, and force t_b from p_b. All incoming external neighbors are blue at the island step, and the outgoing terminal p_b has not forced. With t_b now blue, the outgoing branch chronology succeeds. The number of seeds is r_I + sum_i k_i - 1 = r+L-1 = Z. Every global fort hits each S_{a,b}.

## The explicit fractional cover

Fix j, choose distinct b,c different from j, and take the minimum sets S^b=S_{c,b} and S^c=S_{b,c}. For every island subdivision neighbor x of p_j take S^x=S_{j,b} with R_{j,b} prescribed to contain x. Regard these as an indexed multiset M; repetitions are allowed. Its size m is deg_I(p_j)+2. All its sets contain A_j. Define the vertex weights

    w = (sum_{S in M} 1_S - 1_{A_j} + 1_{C'_j})/m.

They are nonnegative and total Z-1/m. We prove that every nonempty fort has weight at least one.

Write a=|F intersect A_j|, c'=|F intersect C'_j|. The needed inequality is

    a-c' <= sum_{S in M} (|F intersect S|-1).

Every summand is nonnegative. For a=0 this is immediate; for c'>=1 the summand S^b alone is at least a-1. Thus assume a>=1 and c'=0. It suffices to find one set in M with at least a+1 hits. There are four exhaustive cases.

1. If F meets another branch G_i, it hits A_i. At least one of S^b,S^c includes A_i as well as A_j, giving the extra hit.
2. Otherwise all other branches avoid F. For every i!=j, t_i and its internal branch neighbor avoid F. Since t_i has exactly two neighbors in G, the fort condition at t_i implies p_i is outside F. If p_j belongs to F, the nonempty island trace is a fort of the island: the only possibly selected external neighbor is attached to p_j, which is itself selected. The local seed set {p_c} union R_{c,b} hits that trace and p_c is outside F. Thus R_{c,b} gives an extra hit in S^b.
3. If p_j is outside F and t_j is in F, all other external neighbors of p_j are outside F. The fort condition at p_j demands a selected internal neighbor x. The corresponding S^x provides the extra hit.
4. If p_j and t_j are both outside F, then C_j=C'_j union {t_j} avoids F. The branch trace, if nonempty, is a fort of G_j because its sole external neighbor p_j avoids F. This contradicts the local forcing property of C_j since a>=1.

The inequality follows, so w is a fractional fort cover. This proves the claimed bound for every j. Taking the best j is valid. In a singleton island the bound is 1/2. The earlier conditional three-cover exchange can still give the stronger 1/2 in other islands.

## Scope and next frontier

This removes the branching obstruction for arbitrary full subdivisions. In combination with the earlier quantitative block theorem, Q6.3 is proved for bridgeless bases and for every cactus base. The remaining full-subdivision frontier is a nonsingleton bridge tree that is a path, with noncactus islands. The general three-port flexibility conjecture is not needed here. In fact it fails: on a cyclic arrangement of three diamonds (a four-cycle with opposite attachment vertices) joined by three intervening ports, full length-two subdivision has no seed set consisting of one specified port and four private subdivision seeds that permits both other ports to be unused terminals in separate successful chronologies. This was checked by exhaustive enumeration of all 3060 four-subsets of the 18 edges. This finite observation is not used in the theorem and does not disprove Q6.3; the three diamonds themselves give disjoint forts.

The [Lean certificate](../sims/PortCover18.lean) checks four scalar lemmas for the cover-excess argument, total weight and strict improvement. Lean 4.36.0-rc2: all pass with only propext and Quot.sound; no sorry. The graph forcing, neighbor prescription, bridge assembly and fort cases above are analytic, not fully formalized. This is a new partial result for Mojallal arXiv:2612.08785v1, Q6.3; unrestricted Q6.3 remains open.
