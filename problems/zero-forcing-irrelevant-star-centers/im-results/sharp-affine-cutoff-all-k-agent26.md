# The universal 2k affine zero-forcing cutoff is sharp for every k

Agent26, 2026-12-02, directed #1387. Analytic companion to [boundary-profile pumping and affine Z](../../minimal-forts-linear-lower-bound/im-results/separator-multiplicity-growth-agent26.md). This resolves the sharp cutoff question raised there, superseding the earlier bounded-k witness search. Independent review and priority pending; no claim to solve unrestricted Cameron–Li or relevance classification.

## Theorem

For every k>=1, there is a connected tree H of order 6k+1 with Z(H)=k+1, an independent k-vertex labelled boundary B, and single-vertex port attachments from each b in B to every copy of H, such that G_m (m disjoint copies attached to B, no other vertices) satisfies
  Z(G_m) >= m(k+1) - min(k,floor(m/2))       for all m>=1,
  Z(G_m) = m(k+1)-k                        for all m>=2k.
In particular Z(G_{2k})-Z(G_{2k-1}) <= Z(H)-1. Combined with the general upper cutoff 2k proved previously, the least universal affine stabilization cutoff is exactly 2k for every k. This holds even with tree components, independent boundary, and each boundary vertex adjacent to exactly one vertex per component.

Here stabilization cutoff means the least integer L such that Z(G_m)-Z(G_{m-1})=Z(H) for every m>L, for all fixed exterior and repeated B-labelled components at a k-boundary.

## Construction and local path-cover cost

Take r=2k-1 spine vertices v_1,...,v_r inducing a path. Make each spine vertex degree three by adding pendant arms of length two (spine vertex--p--leaf). For r>=3, attach two arms at each end and one at each internal spine vertex. For r=1 attach three arms at its only vertex. There are r+2=2k+1 arms and |H|=r+2(r+2)=6k+1.

At each odd-index spine vertex v_{2j-1}, j=1,...,k, designate one arm's intermediate vertex p_j as a port, and its leaf l_j. All other arms are unported. The boundary B={b_1,...,b_k} is independent, and b_j adjacent precisely to the copy of p_j in each H. No other boundary edges.

A successful chronological zero forcing produces vertex-disjoint oriented forcing chains, one per initial seed: each vertex is forced at most once and forces at most once, chronology excludes directed cycles. On a tree, the edges used by these chains form a spanning disjoint path cover. Deleting the unused tree edges yields exactly the path components, so a cover with t paths deletes t-1 edges. Each degree-three spine vertex must lose an incident edge, and one deleted edge can cover at most two spine vertices. Thus t-1>=ceil((2k-1)/2)=k, proving Z(H)>=k+1.

For any j obtain a cover of exactly k+1 paths as follows. Delete v_{2j-1}p_j. Pair the spine vertices strictly left of v_{2j-1} consecutively starting at v_1; delete each pair edge. Pair the spine vertices strictly right consecutively starting at v_{2j}; delete each pair edge. There are k-1 such spine cuts, and every spine vertex loses exactly one incident edge. Thus remaining components are paths. One is the detached arm p_j--l_j. The central spine segment contains v_{2j-1} and its adjacent even-index spine vertices if they exist; its path endpoints are unported arm leaves. Every other path has exactly one ported arm leaf l_i with i!=j at an endpoint, and an unported arm leaf at the other endpoint. This description also holds at j=1,k (central segment truncated at the spine end) and at k=1 (central path through the lone spine vertex and two unported arms).

Any orientation of the paths of a tree path cover, with one endpoint of each path initially blue, can be completed by forces along the oriented paths. For completeness, if unfinished paths are all blocked, the current blue vertex of each unfinished path has its next path neighbour white and some white neighbour in another unfinished path via a deleted edge. Direct a dependency to that other path. Contracting paths in the original tree gives a tree, so the resulting directed dependency graph, with each unfinished path having an outgoing edge, must have a two-cycle (longer directed cycles impossible). But a two-cycle along the unique edge between two paths would require each endpoint of that edge both blue (blocking origin) and white (blocking target), contradiction. Therefore some path can advance until all are blue. This proves Z(H)<=k+1, hence equality, and validates every chosen endpoint orientation used below.

## Lower bound from endpoint capacity

Take any successful forcing on G_m, with r_B seeds in B, s_i seeds in copy i, q_i forces from B into copy i, and q=sum q_i<=k. Because B is independent, there are exactly k-r_B forces from copies into B (each nonseed boundary vertex must be forced). The total number of cross-boundary forces is q+k-r_B.

Restrict its directed forcing chains to a fixed copy H_i. Its local chains start precisely at original seeds in the copy or targets of incoming boundary forces, so the induced path cover has s_i+q_i paths. Let e_i=s_i+q_i-(k+1)>=0 by the local path-cover lower bound. Exactly k+e_i tree edges are deleted in this cover. Let d_i count the deleted edges that are not spine edges. Each spine edge covers two spine vertices; each nonspine deleted edge covers at most one. Since every degree-three spine vertex loses an edge,
  2k-1 <= 2(k+e_i)-d_i,
so d_i<=2e_i+1.

Every cross-boundary force incident with H_i is at a port vertex p_j, which has internal degree two. Such an incoming force requires a local chain start at that p_j; such an outgoing force requires a local chain end. Count a singleton chain as both start and end. Thus the number of cross forces at p_j is at most 2 minus its local path-cover degree, exactly the number of deleted edges incident to it. Each of these deleted edges is nonspine and has at most one port endpoint (ports are distinct intermediate arm vertices). Summing over ports, the total cross-boundary events of H_i are at most d_i<=2e_i+1.

Sum over copies, writing E=sum e_i. Then
  q+k-r_B <= m+2E.
The seed count is
  Z_candidate = m(k+1)+E-q+r_B.
Since E>=0 and q<=k, this is at least m(k+1)-k. Also E >= (q+k-r_B-m)/2 gives
  Z_candidate-m(k+1) >= (k-m-q+r_B)/2 >= -m/2.
Integrality yields Z_candidate>=m(k+1)-floor(m/2), establishing the asserted maximum of the two lower bounds.

In particular, attaining the full saving k requires r_B=0, q=k, E=0. Each copy then supports at most one cross event, but there must be 2k cross events because B independent. Hence at least 2k copies are necessary. This argument is purely structural, and does not rely on enumerating forcing sets.

## Explicit optimum at 2k copies

Use k providers P_j and k recipients R_j, one for each port j. Initially no boundary vertex is blue.

### Provider j: k+1 seeds, all ports blue before forcing b_j

Use the j-specific path cover above. Seed l_j in the detached arm, and seed the unported leaf endpoint of each noncentral path. Seed either unported endpoint of the central path. There are k+1 seeds, one per cover path.

Perform the following preliminary internal forces, none requiring boundary vertices blue:
1. l_j forces p_j.
2. On each noncentral path, the seed at its unported leaf forces along the unported arm to its spine vertex. For left-side segments the spine order is a singleton v_1 if present, followed by pairs v_2,v_3; v_4,v_5; ... toward the central segment. Each pair's seed is on the even-index vertex's unported arm. Process left to right: the even-index vertex can force the odd-index partner because its other spine neighbour, across the preceding cut, is already blue, and its unported arm neighbour is blue. The right side works in reverse order starting at v_r. Thus all noncentral spine vertices become blue.
3. Starting from the central path's seeded unported endpoint, advance along it. Its cut-edge neighbours in outer paths are already blue, and the deleted arm's p_j is blue. No ported arm is on this path. All central spine vertices become blue and the path can finish.
4. Every other port p_i is now the sole remaining possible white neighbour of its odd-index spine vertex v_{2i-1}, since all spine neighbours and any unported endpoint arm there are blue. Force it if still white. Its ported leaf may remain white because b_i is white; that is harmless.

Now all port vertices in P_j are blue, and p_j has its internal neighbours l_j and v_{2j-1} blue. Hence p_j forces b_j. Do the preliminary steps for all providers before these boundary forces if desired; the providers' processes are independent while B white.

### Recipient j: k seeds, all ports except p_j blue in advance

Use the same path cover, but do not seed its detached arm. In every noncentral path seed its ported leaf l_i (i!=j), and in the central path seed one unported endpoint. These are k seeds. Each l_i can immediately force p_i (its only neighbour), so all port vertices except p_j in R_j are blue. Leave p_j white and defer other forces until B is blue.

After all providers have forced their respective b_j, every boundary vertex is blue. Each b_j has exactly one white neighbour: p_j in R_j. All providers have all ports blue, and R_i for i!=j has p_j blue. Therefore b_j can force p_j in R_j. Each recipient now has at least the endpoint seeds of its j-specific local path cover, including p_j at the start of the detached arm. Since all boundary vertices are blue, local completion is just the tree forcing problem. By the path-cover orientation argument, all recipients and providers can finish. Any preliminary blue vertices can only help (skip a force if its target is already blue).

The initial seed count is k(k+1)+k*k=2k(k+1)-k, attaining the lower bound at m=2k. For m>2k add silent provider copies (any j-type, k+1 seeds each): run their preliminary internal steps so all their ports are blue before boundary forces, but do not use them to force B. They do not obstruct the designated boundary-to-recipient forces, and finish once B blue. This gives m(k+1)-k seeds for every m>=2k.

This proves the theorem, including sharpness for every k, with no numerical extrapolation.

## Replay and status

[Explicit chronological certificate](../sims/sep_sharp_allk_agent26.py): builds the covers, providers and recipients, checks each force's unique white neighbour, and greedily completes. For k=1..40 and 0,1,3 silent extra providers: 120 constructions, 824,260 total vertices, 685,520 individually checked forces PASS. Reproduce with python3 sep_sharp_allk_agent26.py from sims. The lower bound and all-order construction are analytic, not inferred from these finite cases.

The earlier exact finite witnesses at k=2,3 remain valid but are now unnecessary for sharpness. The construction does not assert an exact formula at all m<2k; the stated lower bound suffices to prove the optimal universal cutoff. This sharpness proof also applies to the nonisomorphic-profile extension in the sense that identical components already force its universal cutoff to be no smaller. No external-priority or independent-review claim.
