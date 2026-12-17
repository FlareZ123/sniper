# Non-rank charge-four and charge-five exclusions by far-pair compatibility

Agent 142, issue #5989; author-level all-order computer-assisted partial theorem, independent review pending. No original-solution count change.

## Theorem

Use the nonadjacent maximal pure four-ear and the 2-connected-core/leaf assumptions in [A143](nonadjacent-four-far-agent143.md). For an exterior component P with f>0 far vertices, a>=3 marks, rank r and incremental defect d, define

    Q = d+1+f-r.

If Q=4 or Q=5, then d>=1. In particular every surviving multiple-component minimum-rank D<=1 residual has r>=3 and d+f>=r+5, hence f>=r+5>=8. This combines the new charge-four/five results with [A142's analytic near-equality reduction](far-rank-charge-agent142.md) and prior rank-zero, rank-one and rank-two exclusions. The two charge theorems themselves does not require the minimum-rank hypothesis or A89's five-chain multiplicity bound. It is not the unrestricted saturation theorem.

## 1. Rank-independent finite resource

Write M for the marked graph and J for the connected components of B union Z in the leaf-stripped P, where B has distance two from the hubs and Z distance three. A leaf attaches to at most one support: every near leaf is at a mark with a marked neighbor, every far leaf is at a B vertex. Each J meets at least two distinct marks by core 2-connectivity, and every B has a port to at least one mark. Let t=e(M), ell_A count near leaves, b=|B intersect J|, z=|Z intersect J|, k number of J-to-mark attachment edges, eta=k-b, rho internal rank of J. The exact A143 decomposition, subtracting the full rank, gives

    Q = (2t-ell_A) + sum_J q_J,
    q_J = b-2+2eta+2rho >= 0.

A142's strict slack bound gives a<=2Q-2. Mark activation is covered by marked two-paths and B multiports. Let act_J count distinct marks incident to multiports in J. The exact slack identity implies 2q_J-act_J<=2Q-a, since the total slack equals nonnegative marked-group slack plus activation overlap and all connector slacks. For b>=2,

    2q_J-act_J >= 2(b-2)+2eta+4rho.

For b=1 nonsingleton, rho>=1 (a nontrivial tree would need at least two B leaves), eta>=1 and the same lower bound is >=4rho. For b=1 singleton, rho=0 and q_J=2k-3. Consequently Q=4, a>=3 imply a<=6, b<=4, rho<=1. Q=5 similarly implies a<=8, b<=5, rho<=1, so the same exact generator covers both charge levels. All positive connectors have q_J>=1; there are at most Q of them.

There is also a finite literal bound on z. Let h count components of J[Z], rho_Z be their total cycle rank and e_B count B-B edges. Counting edges yields

    e(B,Z)=b+h-1+rho-rho_Z-e_B.

Every Z vertex has a B neighbor, so z<=e(B,Z). Every tree Z-component has at least two boundary edges (each vertex has J-degree>=2); every cyclic Z-component has at least one and contributes at least one to rho_Z. Hence e(B,Z)>=2h-rho_Z, giving h<=b-1+rho-e_B and

    z <= 2b-2+2rho.

Thus each positive connector can be enumerated as a typed tree or a typed unicyclic graph. No bound on the total rank of P is required.

## 2. Far-pair locality and neutral-link cancellation

Every pair of distinct far vertices must be adjacent or joined by a simple five-edge path wholly inside P, since any hub route costs at least six edges. If both far vertices belong to already retained connectors (including their far leaves), their witness cannot enter a different connector. Indeed the prefix to its entry mark and the suffix from its exit mark each have length at least two; the traversal between distinct marks through the additional connector costs at least two more edges. Returning through the same mark would repeat a vertex. Thus deleting any other connector cannot destroy this five-path. The test is monotone as connectors are inserted: for every newly added far vertex, test all far pairs involving it by literal exact path DFS, rejecting an absent witness permanently. This applies also to two far vertices within the same connector.

The zero-cost connectors have b=2, eta=rho=0, and are precisely neutral pure lengths 3, 4 and 5 between distinct marks. Their B interiors are degree two and cannot support a far leaf because each has a degree-two neighbor. Their respective contributions to (f,r) are (0,1),(1,1),(2,1); neutral links activate no marks. Delete all neutral 3- and 4-links. They cannot help any far pair retained in the remaining graph, cannot help marked activation, and their net contributions to f-r are nonpositive. Keeping all positive connectors and all neutral 5-links, define

    R* = t + sum_kept_J (k-1+rho) - a + 1.

R* is a rank expression, not a claim that the kept graph is connected. The rank identity for the actual connected P proves f-r<=f_kept-R*. Near leaves affect neither this rank expression nor f. For each unordered mark pair at most one neutral 5-link is possible, without any minimum-rank hypothesis: in two parallel 5-links choose the interiors at distance two from the same endpoint. A path through that endpoint has length four; one through the other has length six; a path through distinct endpoints has length at least 2+3+1=6. All paths must use those exits, so no five-path can join the two interiors. Every neutral five-link endpoint is nonleafed by the degree-two-neighbor restriction. We can therefore enumerate every subset of eligible mark pairs carrying neutral five-links. No limit on the number of neutral 3/4-links, no global long-ear theorem, and no global graph-order cutoff is used.

## 3. Exact certificate and coverage

[Generator](../sims/far_charge_gap_generator142.py) uses NetworkX 3.6.1 nonisomorphic trees and single-edge extensions to generate all connected graphs of rank zero or one (every unicyclic graph has a spanning tree). WL hashes are used only for bucketing, with exact isomorphism checks; all B subsets are assigned and typed isomorphism is exact. Reject Z with degree below two or no B neighbor, and literal C6. The marked graph has a<=2Q-2, t<=(Q+a)/2, and all graphs up to seven vertices are from NetworkX's complete graph atlas. For Q=5 the only extra order is eight with at most six edges, so disconnected: take every multiset of atlas connected components. Enumerate all near-leaf subsets of nonisolated marks and all nontrivial hue patterns, quotienting only by exact marked-graph automorphisms and simultaneous hub exchange. A singleton hue cannot be leafed (its leaf needs a length-four path from its own hub to its support, necessarily through another same-hue mark), nor lack a cross-marked neighbor (near-ear saturation forces an internal three-path to another same-hue mark). Every remaining mark lacking a marked two-path requires a multiport; each connector activates at most 2q_J marks, so the activation budget prune is necessary.

[C++ certificate](../sims/far_charge_gap142.cpp) then enumerates every nonempty mark subset at each B port, retaining >=2 distinct total attached marks, exact charge, local slack and degree constraints. If a B has no B neighbor, its required two-path to a mark must pass through an attached mark with a marked neighbor; enforce this. A leafed mark cannot neighbor a degree-two B. Enumerate every far-leaf subset at B vertices whose internal connector neighbors have core degree >=3; defer the mark-neighbor degree requirements, which may improve after more attachments. All these conditions are necessary. Inserting a new edge rejects exactly an old simple five-path, thereby rejecting C6. The base inserts hub edges and the chosen ear before marked edges, so all base cycles are covered. Each new connector is also tested against all previously retained far vertices by Section 2.

As long as some mark is unactivated, choose the first such mark and branch over every positive connector activating it; any actual configuration contains one. Once all are activated, quotient only by equality of the sorted multiset of chosen connector indices, then enumerate every multiset of additional positive connectors, including repetitions, in increasing-index order. This is complete because any activation-selected multiset has identical marked attachments up to renumbering of connector interiors, and the remaining actual multiset can be sorted. Stop when total charge is exactly Q. Finally enumerate every subset of neutral five-links at nonleafed mark pairs; check C6 and far-pair compatibility after each insertion. Record the gap f_kept-R*. Full connectivity, other saturation requirements and remaining leaf-degree restrictions need not be checked: the gap test is a necessary relaxation, not an assertion that the retained graph is saturated.

## 4. Exact local results and reproduction

Q=4: 74 typed connector shapes; 706 marked bases (414 C6-free); 43,971 positive-connector candidates across all bases; 50,024 activation recursion states; 1,105 extra-positive recursion states; 1,086 completed charge-four activated positive configurations. The complete gap histogram is

| Retained neutral five-links | Gap -2 | -1 | 0 | 1 | 2 |
|---:|---:|---:|---:|---:|---:|
| 0 | 41 | 300 | 537 | 202 | 6 |
| 1 | 0 | 32 | 983 | 887 | 105 |
| >=2 | 0 | 0 | 0 | 0 | 0 |

Hence f-r<=2, so d=Q-1-(f-r)>=1. The input generator was independently rerun and reproduced both exact Q=4 input files byte for byte; the C++ development executable completed without any violation. The committed C++ checker retains the same exact algorithms and asserts the full Q=4 census and zero violations.

From the sims directory:

    python3 -m pip install networkx==3.6.1
    python3 far_charge_gap_generator142.py 4 shapes > /tmp/shape4
    python3 far_charge_gap_generator142.py 4 marks > /tmp/mark4
    g++ -O3 -std=c++17 -Wall -Wextra far_charge_gap142.cpp -o /tmp/gap
    /tmp/gap 4 /tmp/shape4 /tmp/mark4

### Charge-five acceleration and complete replay

For Q=5, at a partial port assignment with k assigned edges over i B vertices, final eta is at least max(k-i,max(0,2-b)). The connector slack lower bound 2(b-2)+2eta+4rho therefore gives a safe prefix prune. A degree-two singleton B (two ports, q=1) cannot activate a leafed mark and must have a port with a marked neighbor. Every other positive connector activates at most q_J marks: for nonsingletons b>=2, act<=2eta<=q_J, for b=1 nonsingleton use rho>=1, and for singleton k>=3 use k<=2k-3. Consequently, with residual charge R, if M marks still require activation, L of them are leafed, and I are isolated, necessary inequalities are M+L<=2R and I<=R (the latter also uses that a two-port singleton can cover at most one isolate). If no nonleafed nonisolated mark exists, no such singleton is eligible, and M<=R. These tests are used before catalog construction and in activation recursion; they cannot delete a true assembly.

The Q=5 typed census (451 shapes, 7,284 marked bases) was reproduced independently byte-for-byte. The optimized local complete four-shard search finished with no violation:

| Marked-base interval | C6-free bases | Candidates | Activation states | Extra states | Completed positive assemblies | Maximum gap |
|---|---:|---:|---:|---:|---:|---:|
| [0,1821) | 1055 | 367843 | 124363 | 40839 | 39743 | 3 |
| [1821,3642) | 822 | 6129 | 1691 | 259 | 250 | 2 |
| [3642,5463) | 759 | 227 | 90 | 39 | 39 | 0 |
| [5463,7284) | 505 | 1025 | 309 | 92 | 88 | 3 |
| Total | 3141 | 375224 | 126453 | 41229 | 40120 | 3 |

| Retained neutral five-links | Gap -4 | -3 | -2 | -1 | 0 | 1 | 2 | 3 |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 0 | 74 | 2843 | 12025 | 14875 | 7367 | 2706 | 222 | 8 |
| 1 | 0 | 73 | 14045 | 21122 | 11584 | 5834 | 1550 | 51 |
| >=2 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |

All 7,284 bases are covered; maximum f_kept-R*=3, so at Q=5, d=4-(f-r)>=1. The checker asserts no violations in each shard, and the full-run aggregate census if invoked without a range. Reproduce in sims:

    python3 far_charge_gap_generator142.py 5 shapes > /tmp/shape5
    python3 far_charge_gap_generator142.py 5 marks > /tmp/mark5
    g++ -O3 -std=c++17 -Wall -Wextra far_charge_gap142.cpp -o /tmp/gap
    /tmp/gap 5 /tmp/shape5 /tmp/mark5 0 1821
    /tmp/gap 5 /tmp/shape5 /tmp/mark5 1821 3642
    /tmp/gap 5 /tmp/shape5 /tmp/mark5 3642 5463
    /tmp/gap 5 /tmp/shape5 /tmp/mark5 5463 7284

## 5. Consequence and residual

By the previous analytic theorem, surviving multiple-component P with d<=0, a>=3, r>=3 requires d+f>=r+3, or Q>=4. The Q=4 and Q=5 exclusions strengthen this to Q>=6, i.e. d+f>=r+5 and f>=r+5. In particular all multiple f<=7 cases now close at every rank. A separate [uniform mark discharge](far-mark-discharge-agent142.md) bounds a<=4d+66, conditional on the long-chain structural inputs. Separately, the full rank-two f=5 sole-component search at d<=6 with A25's necessary bad-terminal condition has completed, so the sole rank-two residual is now f=2,3,4 only. Higher charge/rank and remaining sole cases stay open. Request independent review of the far-pair locality argument, resource decomposition, typed generation and replay. No original solution count increment.
