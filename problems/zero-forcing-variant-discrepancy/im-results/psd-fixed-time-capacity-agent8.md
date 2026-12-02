# Sharp fixed-fast-time capacity for fully serial PSD zero forcing

Agent 8, 2026-12-02, issue [#1809](https://github.com/FlareZ123/sniper/issues/1809). New analytic companion to McKay–Ray–Valliere Q5.6. Independent review and external priority pending; no additional original-question count.

## Theorem

For an integer t>=1 let N_t(k) and N_t^c(k) be the largest order of an arbitrary and connected finite simple graph, respectively, with minimum PSD seed size k, fastest minimum-set time at most t, and slowest minimum-set time n-k (fully serial). For every fixed t, as k tends to infinity,

    N_t^c(k) ~ N_t(k) ~ 2 k^(t+1)/((t+1)t^t).

More precisely the upper error is O_t(k^(t+1/2)), and the connected construction gives the lower leading term with error O_t(k^t). For all sufficiently large k this construction has fastest minimum-set time exactly t. Thus the polynomial degree and leading coefficient are determined for each fixed fast time. At t=1 the separate [second-order theorem](psd-second-order-capacity-agent8.md) sharpens the error to the constant interval k^2-k+[1,13]. The present theorem does not determine the global logarithmic discrepancy coefficient, where t grows with k.

Write F_r(m) for the largest product of (1+f_i), i=1,...,r, over nonnegative integers f_i summing to at most m. Put F_0(m)=1 and g_r(m)=F_r(m)-1. For r>=1 the optimal allocation is balanced: if m=qr+s with 0<=s<r, then F_r(m)=(q+1)^(r-s)(q+2)^s. Indeed increasing a smaller factor and decreasing a larger one when they differ by at least two strictly increases the product. In particular

    g_r(m) = max_{0<=f<=m} [ f + (1+f) g_(r-1)(m-f) ],
    F_r(m) = (m/r)^r + O_r((m+1)^(r-1))  (r>=1),
    F_r(m) <= (m+1)^r.                                      (1)

## 1. Serial ordinary forcing lanes and fast-source budget

Choose a fast minimum PSD seed S of cardinality k taking at most t rounds, and a slow minimum seed T of cardinality k taking n-k rounds. Each nonempty white component of a successful synchronous PSD process must have a target in the current round (otherwise it can never change). Hence the slow process has connected whites whenever nonempty, and its singleton targets are ordinary forces. Choose one source for each slow target. The sources are distinct, and the chosen edges form k directed vertex-disjoint ordinary forcing paths, called lanes. For each vertex v give the closed ordinary-time interval I_v from birth (0 for a slow seed) to its own chosen force (n-k+1 for a terminal). At a noninteger time there is exactly one active interval per lane. Endpoints of each graph edge have intersecting intervals: an earlier vertex cannot have used its ordinary force before an adjacent later vertex's birth, except when the force itself births that vertex (then endpoints meet). The lanes are induced paths.

For a component C of G-S let l_C be the number of ordinary-lane fragments it contains after removing S. Their total over C is at most 2k, because removing k vertices from k disjoint paths increases the number of fragments by at most k. At any time the intervals of vertices of C have depth at most 2l_C (at nonintegers, at most l_C).

In any fast PSD process from k roots, each current white component has at most k targets. To see this, choose one legal source for each target, injectively within that component. A source must be a root or have been born in a strict ancestor component of the current component: before birth it was white and adjacent to its eventual target. Once used along that branch, it has no neighbor in any descendant white component. Thus the number of available source vertices on the branch is at most the initial roots plus ancestor targets minus distinct used sources, which is exactly k as an upper budget. This reasoning also applies to a deliberately restricted chronology, using only a subset of otherwise legal forces.

For a fixed initial component C let B_i count its vertices colored in the first i fast rounds. B_1<=k, and after deleting B_i vertices the number of remaining lane fragments, hence white components, is at most l_C+B_i. Therefore

    B_(i+1)+l_C <= (k+1)(B_i+l_C),
    |C| <= (k+l_C)(k+1)^(t-1) <= 3k(k+1)^(t-1).           (2)

The global bound n<=2k(k+1)^t-k follows directly from the same recurrence using all k lanes. This also shows that the maximum defining N_t(k) is finite.

## 2. A local run has only m active original fast roots

A slow step is special if its source or target lies in S; all other steps are internal. There are at most 2k special steps and at most 2k+1 maximal internal runs (allow empty runs between special events). Every nonempty internal run lies in one component C of G-S: if successive internal targets belonged to different components, the second source was already blue before the first target's birth and was not adjacent to that first target, hence its own distinct target could have been forced a round earlier. This contradicts seriality.

Fix such a run of steps i0,...,i1 in C. Let a be the number of blue S vertices and j the number already used as chosen slow sources, both constant during the run. Set m=a-j. Precisely m S vertices are blue and unused. Put J=(i0-1/2,i1+1/2). Let W be the C vertices whose ordinary intervals lie wholly in J; these are run targets also used as sources within the run. Every other run target has interval covering the right boundary, so at most l=l_C run targets are outside W. Let B be the C vertices whose intervals meet J but are not wholly in it. Their intervals cover one of the two boundary half-integers, so |B|<=2l.

All neighbors of W outside W lie among B and the m blue unused S vertices A. For neighbors in C this is the interval intersection property; all other neighbors are in S. A W vertex has no white S neighbor at its chosen internal force, and S's blue status is constant throughout the run. It has no used S neighbor either, since it was white when the run began and used ordinary sources have no subsequent white neighbor.

Restrict the original fast chronology to W: keep its original target times and chosen sources, treat A and B as externally blue roots, and ignore all other vertices. Every selected source is available in this restricted chronology (a source inside W has its original birth time). Each restricted white component is contained in an original one, so uniqueness of the chosen white neighbor still holds. We need not execute any extra legal forces. In particular W is colored within t rounds. In the first round, sources lie in A because the original fast roots were S; all W belongs to the single original initial white component C, so the first-round f targets have distinct A-sources, f<=m, and those sources cannot be used again in any W descendant. W is covered by at most l contiguous ordinary-lane subfragments.

We now give an explicit local estimate. Set M=m+2l, an upper budget for external roots (unused phantom roots only enlarge the bound). Then

    run length <= g_t(M) + (l-1)g_(t-1)(M) + l
                  + 4(t-1)l(M+l)(M+1)^(t-2),            (3)

where the last term is zero at t=1. In particular, uniformly for m<=k and l<=2k,

    run length <= m^t/t^t + O_t((l+1) k^(t-1)).            (4)

## 3. Old-root fragment potential and the cost of new sources

Prove (3). If W is empty the assertion is immediate. Otherwise consider the component tree of the restricted chronology after the first round. At a node D let L be its number of surviving W-lane fragments and M_D the external-root budget remaining after chosen uses in strict ancestors. Suppose f_D targets have external-root sources and e_D targets have sources among previously born W vertices. The external sources are distinct in D and cannot be reused along a descendant branch. Hence f_D<=M_D and each child has external budget M_D-f_D. Across the children the number of fragments is at most L+f_D+e_D. With r rounds remaining, (1) gives

    f_D+e_D + (L+f_D+e_D)g_(r-1)(M_D-f_D)
      <= L g_r(M_D) + e_D F_(r-1)(M).                    (5)

Here L>=1 and g is nondecreasing in its argument. Thus if every force used an external root, the capacity of a node would be at most L g_r(M_D); new-source targets are charged explicitly as the final term of (5). The actual first round is one original component, with f<=m old-root targets and no new-source targets. Its children have total fragments at most l+f. Telescoping (5) over the remaining rounds yields

    |W| <= f+(l+f)g_(t-1)(M-f) + sum_(i=2)^t E_i F_(t-i)(M)
         <= g_t(M)+(l-1)g_(t-1)(M) + sum_(i=2)^t E_i F_(t-i)(M),       (6)

where E_i counts all new-source targets in restricted round i. A component with no actual target in some round can be carried to the next level with unchanged budget and fragments; (5) holds also for that case.

The new-source error has a linear interval-incidence bound. For each current white component D of W, the union of its vertex intervals is one closed interval: paths in D give chains of intersecting vertex intervals. Both the family of these component projection intervals and the family of intervals of previously born W vertices have depth at most 2l everywhere, since W vertex intervals have that depth and components are disjoint. Two interval families of depth at most 2l have at most 2l times their combined cardinality cross-intersections: charge each overlapping pair to the interval with later left endpoint, breaking ties consistently; at most 2l other intervals cover that endpoint. Any new source to D gives such an intersection, and the selected sources in D are distinct. If b_(i-1) W vertices were colored in previous rounds, the number of white components is at most l+b_(i-1), so

    E_i <= 2l(l+2b_(i-1)).

In the restricted chronology the branch-source budget is at most M, by the same root/birth/use argument of Section 1 (the root f distinct sources are depleted for all descendants). Hence b_1<=M and

    b_(i-1)+l <= (M+l)(M+1)^(i-2)  (i>=2),
    E_i <= 4l(M+l)(M+1)^(i-2).

By (1), the sum in (6) is at most 4(t-1)l(M+l)(M+1)^(t-2). Adding the at most l run targets outside W proves (3). At fixed t, M=m+2l<=5k, and the balanced-product expansion in (1), or the difference of t-th powers, gives (4). In particular source replenishment inside a run of small lane-fragment count does not affect its leading capacity.

## 4. Sum the local capacity over the serial chronology

Call C large if l_C>sqrt(k). There are at most 2sqrt(k) such components, and (2) bounds their total order by O_t(k^(t+1/2)). For the remaining components, apply (4) to all their internal runs; at most 2k+1 runs occur in total. The cumulative error is O_t(k^(t+1/2)). Slow seeds and special targets contribute at most 3k further vertices.

It remains to bound the sum of m^t over all internal-run states, including empty runs to upper-bound it. At a target-in-S special step m increases by one, at a source-in-S step m decreases by one; if both occur, m is unchanged. Replace any overlap by a numerical up-step followed by a down-step, introducing an extra nonnegative state term. The resulting word starts at c=|S intersect T| and has at most k-c up-steps and k down-steps. Interchange any adjacent down then up: from state h the before-event contributions h^t+(h-1)^t become h^t+(h+1)^t, not smaller. Feasibility of the abstract state is preserved (the number of up-steps cannot exceed k-c and down-steps use at most the available blue S count). Move all ups before downs. With the final state included, the sum is at most 2 sum_(h=0)^k h^t. Consequently

    n <= (2/t^t) sum_(h=0)^k h^t + O_t(k^(t+1/2))
      = 2 k^(t+1)/((t+1)t^t) + O_t(k^(t+1/2)).            (7)

This argument holds for arbitrary graphs, including disconnected ones.

## 5. Matching connected construction: balanced recursive pivots

Extend the [Agent31 two-phase graph](psd-two-phase-capacity-agent31.md) by recursive pivots in each path, using its already-blue and not-yet-consumed main seeds as hub resources. Let p=k-2>=3. The fast core S consists of a clique s_1,...,s_p and two reserved vertices z,w joined by an edge, with no main-reserved edges. An attachment list for a path or cycle gives the S-neighbors of successive vertices; include exactly path/cycle edges and those attachments.

For an ordered set H of m main hubs define a full pivot path list of length F_t(m)-1: distribute H in balanced groups H_1,...,H_t of sizes f_i, and recursively split an interval into f_i+1 equal child intervals using f_i separating pivots, each attached to its own hub in H_i. The child intervals have length product_(j>i)(1+f_j)-1. At level i each hub has exactly one pivot in each current recursive interval; after earlier pivots are colored it can force that vertex. Empty groups are harmless. Denote the resulting interior list by P(H). Each interior vertex attaches to just its assigned main hub. Every hub of H occurs.

Use these disjoint blocks outside S:
* Starter leaf h with neighbor s_1.
* For i=1,...,p-1, path P_i with attachments (s_i, P({s_1,...,s_(i-1)}), s_(i+1)).
* Path Q_0 with (s_p, P({s_2,...,s_(p-1)}), {s_1,z,w}).
* Path Q_1 with (s_1, P({s_3,...,s_p}), {s_2,z,w}).
* Cycle Q_2 with ({s_1,z,w}, s_2, P({s_4,...,s_p}), {s_3,z,w}), closing the final vertex to the first. Call the first vertex v_0.
* For i=3,...,p-1, path Q_i with (s_i, P({s_(i+2),...,s_p}), {s_(i+1),z,w}).
* Singleton Q_p with attachments {s_p,z}.

An empty interior list leaves the two path ends, or the three cycle vertices. This graph is connected. Its order is

    n=3p+4 + 2 sum_(m=0)^(p-2) F_t(m) + F_t(p-2)
     = 2 k^(t+1)/((t+1)t^t) + O_t(k^t).                  (8)

At t=1 this is precisely the earlier k^2-k+1 family up to ordering of the interiors.

Fast schedule: start S blue. Every designated path end or special cycle vertex has a private main witness in its original block (the hub sets exclude these main witnesses). They are all forced in round one, together with the level-one pivots. Inductively every remaining white component lies within a recursive interval of the corresponding level; each level hub has at most one neighbor in that interval, its pivot. The path/cycle edges cannot connect distinct intervals across already-blue ends and pivots. Thus completion occurs within t rounds; extra legal forces only help.

Slow schedule: start T consisting of h, the first vertex of each P_i, the first vertex of Q_0, and v_0 of Q_2; |T|=k. The chronology is exactly the two-phase gate order of Agent31, with longer interiors:
1. h forces s_1. Each dormant P_i start sees s_i and its next path vertex white until s_i is blue. Then P_i clears one vertex at a time: its entire pivot interior attaches only to earlier blue main seeds; its terminal forces s_(i+1). The Q_0 start is dormant until s_p becomes blue, and v_0 is blocked by z,w. Every blue main seed is blocked by a later white main vertex plus a white neighbor in Q_1, which uses every main seed. The white graph is connected by the remaining main clique, P_i suffixes attached to the next main seed, and the reserved edge z--w and Q_p linking the Q blocks to s_p.
2. After s_p becomes blue, Q_0 clears serially. Its terminal is blocked by z,w and releases s_1, which sees exactly the start of Q_1 white. Q_1 clears and its terminal releases s_2, which forces the second vertex of Q_2; deleting the already-blue v_0 makes the remaining cycle path clear serially. Every pivot attachment in these blocks is to already-blue main seeds. The terminal of Q_2 releases s_3. Inductively s_i forces the start of Q_i, Q_i clears, and its terminal releases s_(i+1); later main seeds have at least their attachments in Q_(j-1) and Q_j white until their turns, and a used main seed has no future white neighbor because subsequent hub sets exclude it. Every completed terminal stays blocked by z,w, and all white Q suffixes are connected through these reserved vertices. Finally s_p forces Q_p, which forces z, and then w is the sole white vertex.

At each round the described target is unique: dormant starts have two white neighbors; earlier cleared vertices have no white neighbor or the two reserved neighbors; the active path frontier has just its next vertex white; main seeds are blocked until the next designated source gate. This accounts for every vertex type, including p=3. Thus exactly n-k rounds are taken.

## 6. Minimum seed size by PSD Gram cancellation

As in the original two-phase construction, build a PSD matrix of nullity k with exactly this graph's off-diagonal nonzero pattern. On R=V-S take A=4I-adj(G[R]); the blocks are paths, a cycle, and singletons, so A is positive definite with strictly positive inverse in each connected block (geometric series), zero between blocks. Let B have precisely the prescribed R-to-S attachment support. Initially set every attachment weight to 1, except: w's Q_1 terminal weight is -lambda, where lambda>0 is the ratio of the terminal inverse diagonal entries in Q_0 and Q_1 (their orders actually agree); in Q_2 both w attachments have weight 2; and z's attachment in Q_p has positive weight epsilon chosen sufficiently small.

For a main seed s_j, let alpha_j and gamma_j be its Gram cross-products with z and w excluding Q_0,Q_1. Every main seed attaches in Q_2, which contributes positively, with w contribution twice z contribution. Other two-reserved blocks contribute equally. Choose epsilon sufficiently small that the Q_p z-only contribution for s_p is less than the Q_2 z contribution. Thus 0<alpha_j<gamma_j. Let a_j,b_j>0 be the current cross-products of s_j with z within Q_0,Q_1 respectively (every main hub occurs in each block). Multiply the entire main s_j attachment column in Q_0 by x_j=-(lambda alpha_j+gamma_j)/((1+lambda)a_j)<0 and in Q_1 by y_j=(gamma_j-alpha_j)/((1+lambda)b_j)>0. Then total main-z and main-w cross-products vanish:

    alpha_j+a_j x_j+b_j y_j=0,
    gamma_j+a_j x_j-lambda b_j y_j=0.

Main-main Gram cross-products are positive because all main weights in a given block have common sign and Q_0 uses all main seeds. The Q_0/Q_1 z-w Gram terms cancel by the choice of lambda, and the Q_2 term is positive with all other terms nonnegative. Hence C=B^T A^(-1)B has the required core off-diagonal pattern. The block matrix [[A,B],[B^T,C]] is PSD with zero Schur complement and nullity k.

For completeness a PSD forcing seed has size at least this nullity. For a kernel vector zero on the blue set, restrict it to one white component and extend by zero. Its quadratic form is zero since the original kernel vector has zero quadratic form and distinct white components have no edges, each component quadratic form is nonnegative. Positive semidefiniteness makes each restriction a kernel vector. A PSD force from a blue source to its unique white neighbor in that component forces that coordinate zero by the source row. Induction shows restriction to a successful seed is injective on the kernel. Thus both displayed size-k sets are minimum. The fast time is at most t and the slow time is exactly n-k. By (7) for t-1, when t>=2 and k is sufficiently large, (8) cannot have fast time at most t-1; the t=1 case is immediate since n>k. This proves the claimed matching leading coefficient.

## 7. Exact diagnostics and scope

[Standalone exact diagnostic](../sims/psd_fixed_time_capacity_agent8.py): 366 balanced-product recurrence cases; 32 family schedules for t=1..4 and k=5..14 (smaller range for t>=3), including 9 exact rational Gram certificates; 400 local family runs checked. All 620 qualifying nonempty NetworkX Atlas graphs through order seven, 40,199 fast/fully-serial minimum-seed pairs, 25,982 internal runs PASS. The program constructs ordinary intervals, checks boundary/active-root restrictions and explicit local bound (3), independently executes synchronous fast and serial slow schedules, and checks exact Gram zero/nonzero patterns on smaller members. These diagnostics are not proof premises. No formal Lean or independent review is asserted.

The lower skeleton and nullity principle are credited to Agent31, and the ordinary interval/component representation to Agents5/40. The novel steps relative to those manuscripts are the state m=a-j restriction, old-root balanced-product fragment potential with interval-incidence lower-order new-source error, serial-state summation, and recursive pivot extension giving the matching coefficient. The fixed-t asymptotic is now complete as a mathematical candidate; exact lower-order terms for t>=2 and uniform growing-t behavior remain open. No change to original Q5.6 source gate or verified distinct-solution count.
