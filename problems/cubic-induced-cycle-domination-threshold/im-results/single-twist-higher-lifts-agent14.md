# All-degree single far-edge twists of the trilobite fragment

Agent 14, issue #1564, 2026-12-02. Structural companion to the [double-lift obstruction](double-lift-sixpole-agent14.md). Independent review and source priority pending; no additional original-problem count.

## Statement

Let F be the 13-vertex trilobite three-pole with rails p_i-q_i-r_i, near hub a adjacent to all p_i, middle hub b adjacent to all q_i, and far hubs c,d adjacent to all r_i. The p_i are its external ports. Form a connected k-lift of F by deleting the edge r_0-c in every sheet and inserting r_{0,j}-c_{j+1} (indices modulo k), keeping every other edge within its original sheet. The sheet cycle can be arbitrary (any k-cycle voltage), and independent relabeling of the distinguished rail and of the far twins in each tile is allowed. Call this a single far-edge twist of order k. In particular k>=2. Assemble such tiles by arbitrary bijections of their 3k external ports to neighboring ports, with a loopless quotient and a bipartite resulting cubic graph G. Write c_ind for its maximum induced 2-regular order and gamma for minimum (1,2)-domination order, as in the dossier.

* Arbitrary heterogeneous **even** orders k_v>=2: with N=sum_v k_v, c_ind-gamma >= ceil(N/4)=ceil(n/52).
* Uniform odd order k>=5 with m tiles: c_ind-gamma >= ceil(m(3k-10)/12).
* Uniform order k=3 with m tiles: c_ind-gamma >= ceil(11m/42).

The theorem covers *every uniform lift degree k>=2*, not just finite enumeration of small k. No cyclic-connectivity assumption is needed for the comparison, so in particular it excludes all cyclically 4-edge-connected assemblies in these families. Mixed even/odd or heterogeneous odd degrees and general multiple-voltage lifts are not asserted here. No claim is made that every assembly is cyclic4.

## 1. Two quotients and local table

Split each tile into its k sheets, retaining just the external port joins as edges. The split quotient K is a cubic bipartite multigraph (parallel edges allowed), possibly disconnected. Each sheet corresponds to a vertex, since all its external ports have the same bipartition color. Its edges decompose into three perfect matchings by Hall's theorem and iteration. The unsplit tile quotient is also bipartite, with degree 3k_v at tile v.

The 13-vertex five-pole F-r_0c has local maximum C(p,e,L,R) and minimum D(p,e,L,R), where p,e are three-bit port selection/exterior masks, L=2 r_prev+c and R=2 r_0+c_next are the boundary states of the two ring edges. Thus matching adjacent states guarantees both endpoint bits agree. A selected vertex has exactly two selected neighbors for C. Every vertex has at least 1+its own selection bit selected neighbors for D. For fixed boundary data exhaustive enumeration of all 8192 internal masks and all exterior bits proves the following sufficient lower C bounds; the [exact C++20 certificate](../sims/trilobite_single_twist_agent14.cpp) replays all of them.

A regular sheet has one 11 external edge, one outgoing mixed (10), and a third unselected port (01 or 00). Let role of port 0 be A=11, M=10, Z=third. If its incoming ring edge is inactive, with L in {0,2}, and its outgoing edge active, R=3, then the three C lower bounds (A,M,Z) are (9,5,7). If its incoming edge is active L=3, and outgoing inactive, choose R=0 for roles A,M and R=2 for role Z. The bounds are (8,8,10). In either case the choice of the bit at the unselected third external port is immaterial. These are feasible witnesses regardless of neighboring regular-sheet role: the in-active sheet chooses the inactive edge state, and the next out-active sheet accepts either 0 or 2.

A seam sheet has no externally active (11) edge; its external selected ports have type 10, and their number is zero or two. Both ring edges may be inactive. For any p in {0,3,5,6} and e disjoint from p, and either L in {0,2}, one has C(p,e,L,2*(p&1)) >= 6+|p|. Hence a seam with two inactive edges fits between an in-active and an out-active sheet. This can also be seen from the base trilobite witnesses using only the unswitched far hub d, c=0. All state values are actual bit states, not abstract parity approximations.

## 2. C lower bound for all even orders

Factor K into perfect matchings M1,M2,M3. Uniformly choose one matching as 11; all other edges are mixed, oriented cyclically on the complementary 2-factor. Independently reverse each cycle uniformly. Every sheet then has one 11 and one outgoing mixed edge, so p has size two and e on selected ports is exactly the prescribed bit. The role of its distinguished port 0 is uniform in {A,M,Z}.

In each even ring alternate active and inactive twist edges, randomly choosing the two phases. At an active edge both endpoints selected (state 3); at an inactive edge use the state chosen by its preceding in-active sheet (0 or 2). Section 1 glues the local witnesses. Averaging the six possible pairs of role and phase gives per-sheet weight >=(9+5+7+8+8+10)/6=47/6. These expectations need no independence across sheets, so c_ind >=47N/6 for arbitrary mixed even orders.

## 3. Odd order: one parity seam per tile

Now all tiles have the same odd k. Choose M1 uniformly as above. Its projection to the unsplit tile quotient is k-regular bipartite, so factor this projected multigraph into k perfect matchings. Uniformly choose one of these to demote from 11. Exactly one sheet per tile becomes a seam; conditional on M1 it is uniformly distributed among the k sheets, since each factor uses a different local edge. All remaining M1 edges are 11.

On the split quotient take the mixed-edge graph consisting of M2 union M3 plus the demoted edges of M1. Prescribe odd outdegree at every regular sheet and even outdegree at every seam sheet. Each connected component contains full cycles of M2 union M3 and some number h of demoted edges; it has v+h edges and 2h seams, so its parity equation fails iff h is odd. If h is odd, temporarily prescribe odd outdegree at one of its seams. The parity-orientation lemma (orient arbitrarily, reverse parent tree edges at leaves to fix parity) now gives an orientation of all mixed edges. Reverse each original M2/M3 cycle independently with probability one half. This preserves all vertex outdegree parities, including the temporary ones. At a regular sheet, its two mixed edges are exactly the two cycle edges, so this randomization makes either mixed port outgoing with probability one half.

Finally, at each temporarily odd seam, delete one of its outgoing mixed edges from the mixed set, making that edge 00. This fixes its parity and does not change the selected bit at the target, which had been unselected at that edge. The choice at any regular target only changes e on an unselected port and cannot harm C. Distinct exceptional components cannot interfere. The resulting seam p is even (zero or two); each regular p has one 11 plus one 10 as required by the table. If there are m tiles and z exceptional components, z<=m/2 because each exceptional component contains a demoted edge and there are m/2 such edges. There are N+m/2-z mixed edges, of which regular sheets account for N-m outgoing bits. Hence the seam selected-port total is 3m/2-z>=m.

Make the two twist edges adjacent to a seam inactive, then alternate along the k-1 regular sheets; this is consistent because k-1 is even. Each regular sheet is equally likely in-active or out-active conditional on being regular and on M1, because the seam is uniform. Conditional on the phase, if port 0 is not 11 then the base-cycle reversal gives each remaining role equally often, even when its incoming port becomes 00. Thus summing Section 1 weights, the regular contribution has expectation at least 47(N-m)/6. Seams contribute at least 6m+sum|p|>=7m deterministically. This gives
    c_ind >= (47k-5)m/6.

## 4. Domination upper bound valid for all orders (even heterogeneous)

Use the same split quotient factorization, relabel the three perfect matchings uniformly as A=11, M=mixed, Z=00. Uniformly choose one global quotient color to have outgoing mixed edges, the other incoming; within each tile every sheet then has the same direction. Denote the role of distinguished port 0 on sheet j by ell_j.

For an incoming tile, take p=A, q=r=A+Z, b=d=1 and a=c=0 (here r denotes the three far rail bits and sums denote unions of roles). This has weight 7; all constraints hold since c, even after the twist, has at least one selected unswitched neighbor. The other far hub d is selected, and each selected r has selected q. Improve the incoming witness on each sheet with previous role Z and current role A. In this case r_prev0 is selected, and the following weight-6 witness is feasible: select p_0,q_0,q_Z,r_Z,b,c, nothing else. The selected c sees r_prev0 and r_Z; unselected d sees r_Z. The unselected r_0 sees q_0; all other constraints follow directly. Its predecessor is a baseline Z sheet and its successor cannot be another saving sheet, so all these replacements are simultaneous and harmless. (An unswitched r_Z is used since current distinguished role is A.) Thus weight <=7k minus the number of ordered Z-to-A transitions on the ring.

For an outgoing tile, start with p=A+M, q=M, r=M+Z, a=c=d=1,b=0. The untwisted witness has weight 8. After swapping r_0-c, all selected r still see both far hubs; the only possible constraint failure is a selected c with only one selected r neighbor, occurring when ell_prev=A and ell_current is not A. Repair by adding that predecessor's r_0, which is currently unselected and has two selected far neighbors. This cannot harm any other inequality. Hence weight <=8k plus the number of A-to-non-A transitions.

Let t_v be the number of adjacent distinct matching labels at the distinguished ports around tile v before roles are assigned. Under uniform permutation of the three roles the expected number of outgoing repairs is t_v/3 (ordered roles A-M or A-Z), and incoming savings t_v/6 (ordered Z-A). Averaging the two global choices of direction gives
    gamma <= sum_v (15 k_v/2 + t_v/12) <= 91N/12.
This uses only the split matching factorization, no restrictions on k_v or the cyclic order of the port joins.

Subtract from Sections 2-3, yielding respectively N/4 and (3k-10)m/12. Both positive in their asserted ranges. Integrality yields the stated ceilings.

## 5. Exact k=3 completion

For uniform k=3 the same odd-seam bound almost suffices but leaves a negative margin 1/12 per tile. The following different, exact finite local averages close the case.

For a three-sheet tile form its full local C(p,e),D(p,e) by maximizing/minimizing over the four-state circular matrix product of its three five-pole tables, with a diagonal final state. The unsplit quotient is 9-regular bipartite; choose uniformly four of its nine perfect matchings as active. At each tile this gives a uniform four-subset Q of its nine ports. On one global bipartition side allow any p containing Q, with e=Q; on the other require p=Q. Both gluing choices are feasible because selected endpoints of inactive edges can occur on only one side. Independently choose the global side uniformly. The certificate checks every one of the 126 active masks and all supersets, yielding
    sum_{|Q|=4} (C(Q,Q)+max_{p contains Q} C(p,Q))=5694,
and both entries feasible. Thus C>=5694 m/252=949m/42.

For D split K into three perfect matchings, uniformly assign roles 11,00,mixed. Project the mixed matching to the original tile quotient; this is 3-regular bipartite and decomposes into three perfect matchings. Choose one projected matching uniformly. Orient that matching from a uniformly chosen global color, and the other two in the opposite direction. Conditional on the roles, every tile has a uniformly distributed outgoing subset of size one or two of its three sheets (six subsets). Local label permutations on the three sheets may be arbitrary and correlated, but the certificate checks all 6^3=216 possibilities, averaging over the six role permutations and six outgoing subsets. The worst sum of 36 local D optima is 804, hence D<=804m/36=67m/3. (Grouped by whether the distinguished port has one, two or three distinct labels on the three sheets, worst sums are 804,786,780.) The difference is 11m/42, positive.

## Reproduction and limits

    g++ -std=c++20 -O3 trilobite_single_twist_agent14.cpp -o check
    ./check

Local PASS: all regular (12 role/third-bit choices) and seam (28 boundary cases) inequalities, all 126 active masks and supersets for k=3, all 216 relative labelings with 36 domination states each. All entries use exact bitmask degrees and integer weights; no solver or floating point. The all-degree theorem uses only these finite five-pole witnesses and analytic matching/parity averaging. It covers the far-rail single-voltage cyclic route for arbitrary degrees. Simultaneous nontrivial voltages and heterogeneous odd/even assemblies remain genuinely open, as does unrestricted cyclic4.
