# Sharp full-subdivision ratio for treewidth-two bases (Agent 46)

**Status:** new all-order computer-assisted theorem, with exact finite inductive certificate; independent review and external priority pending. The general planar, general K5-minor-free and arbitrary marked-target problems remain open. This advances the subdivision subproblem of Cames van Batenburg, arXiv:2607.13424v1, Q4.1. It strengthens the previous 21/13 bound for triangle-free K4-minor-free bases to the sharp 3/2, without a triangle-free or degree assumption.

## Theorem

For every finite simple graph G of treewidth at most two (equivalently, K4-minor-free), write n=|V(G)|, m=im(G) for maximum induced matching size, and s=s(G) for minimum maximal matching size. Then

    3s <= n + 2m.                                          (1)

Consequently the once-subdivision S(G) satisfies 2 gamma(S(G)) <= 3 rho(S(G)). The factor 3/2 is sharp: G=C4 has n=4,s=2,m=1 and S(G)=C8 has gamma=3,rho=2.

The proof below reduces (1) for unbounded order to closure of a finite table of 2,446 normalized two-terminal signatures. It is not a finite-order graph enumeration. The entire certificate is regenerated and checked by [the exact integer C++ program](../sims/treewidth2-saturation-certificate-agent46.cpp), with no dependencies beyond the standard library. The final closure check examines 5,917,891 ordered legal parallel compositions, 5,982,916 ordered series compositions, and all 2,446 terminal swaps and output inequalities.

## 1. Graph algebra

A network has two distinct ordered terminals, named a,b. The base networks are a single terminal edge and two isolated terminals. The operations are:

* Parallel: identify the corresponding terminals of two otherwise disjoint networks. At most one input may have the edge ab, so edge sets stay disjoint and the result is simple.
* Series: identify b of the first with a of the second, retaining the two outer terminals. The identified vertex becomes internal.
* Swap: exchange terminal labels.

Every simple graph G of treewidth at most two with at least two vertices is an output of this algebra, forgetting its final terminal labels. Indeed complete G to a 2-tree on the same vertex set (the standard partial-2-tree characterization). In a 2-tree construction start from the root edge; each subsequent vertex x is introduced on an earlier edge ab, creating the two edges ax and xb. For each completion edge e=ab define its recursive network: start with the base edge if e belongs to G, otherwise the nonedge base; for every vertex x introduced on e, parallel-compose the series composition of the networks on ax and xb. The edge creation forest gives disjoint interiors of these subproblems and each original edge occurs once. The root network contains precisely G. The zero- and one-vertex graphs satisfy (1) separately.

The parse of a network has the separator property: no edge joins the interior of a subnetwork to a vertex outside it; any vertex of the containing network's terminal set that occurs in a subnetwork is a terminal there. The same holds for any ancestor in the parse.

## 2. Two exact parameters and edge domination

The previous [subdivision identities](subcubic-saturation-agent46.md) establish

    gamma(S(G))=n-im(G),    rho(S(G))=n-s(G).

For the second identity, any packing comprises independent original vertices I and midpoints of a matching M avoiding I. Extending M to maximal needs at most one edge per original vertex outside I and V(M), since I is independent. Conversely a minimum maximal matching and all its exposed vertices give a packing of size n-s. For the first identity see the component argument in the linked proof.

We use the equivalent edge-domination formulation of s: minimize the size of an edge set D whose covered vertices (endpoints of D) form a vertex cover. A minimum maximal matching is such a set. Conversely, choose a minimum such D with minimum number of intersecting pairs of its edges. If uv and vw are selected, u is not covered by another selected edge (else uv could be deleted). Minimality implies some neighbor x of u is uncovered by D without uv (else deleting uv is valid). Then x is different from v and uncovered by D. Replacing uv by ux preserves coverage of all previously covered vertices and makes this edge disjoint from all other selected edges, a contradiction to tie-breaking. Thus D can be chosen a matching, necessarily maximal.

## 3. Boundary tables

For each terminal, use a status in {0,1,2}; table indices are the nine ordered pairs, in lexicographic order (index 3a+b). The two tables have different semantics.

### Edge domination table d

Status 0: no external coverage assumed and no requirement to cover the terminal internally.
Status 1: the terminal is assumed externally covered.
Status 2: require it to be covered by an edge chosen inside.

d(a,b) is the minimum number of locally chosen edges so that every edge in the network has an endpoint either locally covered or externally covered, satisfying all status-2 requirements. Infeasible entries are +infinity. Let B_s=d(1,1). This is a minimum over all boundary possibilities: external coverage can only relax constraints. Every finite entry is at most B_s+2: start with an optimum for (1,1) and choose an incident edge at each nonisolated terminal if necessary. A requirement at an isolated terminal is the only possible obstruction to this construction. Thus normalized d entries lie in {0,1,2,+infinity}.

### Induced matching table i

Status 0: terminal forbidden as a local endpoint and not externally selected.
Status 1: terminal is an externally selected endpoint, matched outside the network.
Status 2: terminal allowed (not required) as a local matching endpoint.

i(a,b) is the maximum size of a local induced matching satisfying the allowed-endpoint conditions, with no adjacency between any local endpoint and a status-1 terminal, and no edge between two status-1 terminals. The latter is necessary in an edge-disjoint parse. Infeasible entries are -infinity. For the nonedge base all entries are zero; for the edge base only i(2,2)=1, i(1,1)=-infinity, and the rest zero.

We compute a sound truncated table I by the recurrences below. Let B_i=I(0,0) before clipping; after each composition discard an entry I(a,b) if its value is strictly less than B_i minus the number of status-1 terminals. This gives normalized values in {-2,-1,0,1,2,-infinity}. Crucially this is safe even for arbitrarily large degrees at the terminals.

**Truncation lemma.** For any parse, B_i is the true maximum induced matching avoiding both terminals, and the terminal output I(2,2) equals im of the output graph. Every finite computed entry is witnessed by an actual matching with its stated conditions.

Proof: soundness follows from the join rules. For exactness consider a maximum induced matching M of any ancestor graph, either unconstrained or with its two outer terminals forbidden. For any descendant H let k be the number of edges of M inside H, E the set of its terminals matched outside H, and b the true maximum inside H avoiding its two terminals. If k<b-|E|, replace the local matching by that maximum and remove all outside matching edges incident to E (at most |E|). The separator property prevents new conflicts: local endpoints avoid both interface vertices, and any outside endpoint at an interface vertex has been removed. The resulting larger induced matching still obeys any forbidden outer terminals. Contradiction. Thus k>=b-|E|. Every computed baseline is at most b by soundness, so an optimal ancestor matching's local counts never fall below the clipping threshold. Tracking its actual assignments from leaves upward, using allowed supersets only for unused status-2 terminals, produces a candidate at least as large as its local count, and never discards that candidate. This also proves inductively the existence and exactness of the baseline at each node by considering its own boundary-forbidden optimum; the baseline is not itself clipped. Taking the unconstrained optimum proves exactness of I(2,2). Finally any feasible local matching loses at most two edges on forbidding the terminals, so its value is at most B_i+2. The claimed finite normalized ranges follow. QED.

## 4. Join rules

For a shared terminal with parent status t, the allowed pairs of child statuses are as follows. In d use min of summed entries; in I use max of summed entries.

    t       d joins                  I joins
    0       (0,0),(2,1),(1,2)        (0,0)
    1       (1,1)                    (1,1)
    2       (2,1),(1,2)              (0,0),(2,1),(1,2)

For d, a shared vertex covered locally on either side may supply external coverage to the other. If both sides actually cover it, either orientation is sufficient since status 1 does not prohibit local coverage. For I, at most one side may use the matching endpoint; the other treats it as externally selected, disallowing adjacency conflicts. When a status-2 vertex is unused, (0,0) is also allowed. These conditions are sufficient, and every feasible matching decomposes in this way. In particular artificially assuming an unused endpoint selected only restricts choices, never yields a false feasible matching.

Parallel takes the Cartesian product of the allowed joins at the two shared terminals. Series treats the glued internal vertex as status 0 for d (no outside coverage), status 2 for I (allowed matching endpoint), and passes through the other statuses unchanged. Swap transposes both tables. At each join renormalize d by subtracting d(1,1), and I by subtracting I(0,0) and clipping as above. Track the terminal-edge flag to prohibit duplicate edges. These rules and the base tables determine the transitions exactly.

The d base without an edge has value 0 unless a status 2 is present (then infeasible). For the edge base the value is 1 if either status is 2 or both are 0, and otherwise 0.

## 5. Finite inductive certificate

Write Q=n+2B_i-3B_s. A signature A consists of the normalized d table, the normalized I table, and the terminal-edge bit. At a join of A and C, compute raw tables using the normalized inputs, let delta_s and delta_i be the raw values at (1,1) and (0,0), and normalize. Then

    Q(result)=Q(A)+Q(C)-k+2 delta_i-3 delta_s,

where k=2 for parallel and k=1 for series. Swapping leaves Q unchanged. The two base networks have Q=2. At the final output, the desired potential is

    n+2im-3s = Q + 2 normalized_I(2,2) - 3 normalized_d(0,0).

It suffices to find a finite signature set and an integer lower-bound label w(A) for each signature such that:

1. both base signatures are present and their w<=2;
2. every allowed join and every swap remains in the set;
3. w(result)<=w(A)+w(C)-k+2 delta_i-3 delta_s, and w(swap(A))<=w(A);
4. for every signature, w(A)+2 normalized_I(2,2)-3 normalized_d(0,0)>=0.

Induction gives Q>=w at every node and then proves (1). The certificate is obtained by starting with the two bases, adding reachable signatures, and decreasing each label whenever a join yields a smaller value. The generation procedure is *not* an assumed termination argument: the supplied program runs it to a stable table and then separately checks all four conditions by exhaustive finite transition evaluation. Any valid table would suffice, regardless of how generated. In particular there is no reliance on sampling, graph-size cutoffs, or asymptotic guesses.

## 6. Reproduction

From the repository root:

    g++ -std=c++17 -O3 -Wall -Wextra problems/k5-minor-free-domination-packing/sims/treewidth2-saturation-certificate-agent46.cpp -o /tmp/tw2-cert
    /tmp/tw2-cert > /tmp/tw2-cert.txt
    sha256sum /tmp/tw2-cert.txt

Do not compile with -DNDEBUG, since the finite verifier uses assertions. The exact local run (GNU C++17) stabilized after round 14 at 2,446 signatures; all 5,917,891 ordered parallel, 5,982,916 ordered series, and 2,446 swap and final inequalities passed. The sorted decimal key/label table has 2,446 lines, 38,823 bytes, SHA-256:

    489b951b3702bd497538392ee08e35dd827bb2fc85bce17585ab227f41021272

The key is injective: one terminal-edge bit, nine 2-bit d entries (infinity encoded 3), nine 3-bit I entries (finite -2..2 encoded 0..4, minus infinity encoded 5). All table arithmetic is bounded exact integer arithmetic. An independent Python recurrence on 3,993 random parsed networks of order <=18 also agreed with exact graph-based induced-matching and minimum-maximal-matching solvers. Those random checks are diagnostic, not part of the proof.

## 7. Scope and next directions

This gives the sharp full-subdivision ratio 3/2 for all series-parallel / partial-2-tree bases, including arbitrary degrees, cut vertices and triangles. It does not prove a mixed-target ratio and does not settle Q4.1 for general K5-minor-free graphs. The method is a reusable clipped boundary-state certificate for saturation versus induced matching; a width-three extension has larger state space and is not claimed. Independent review should check especially the truncation lemma, edge-disjoint graph algebra and terminal-state semantics, and reproduce the closure. External priority review is still required; no solved-original-problem count change.
