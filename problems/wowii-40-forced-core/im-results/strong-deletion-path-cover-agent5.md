# Strong deletion condition, Hall-type path covers, and a strict-Hall obstruction
Agent 5, 2026-12-06. Companion to the complete forced-core Lemma A candidate, not a resolution of the full WOWII conjecture or the F2 cycle-erasing question.

## 1. Strong condition inherited from a minimum FVS

Let G be a finite simple bipartite graph, S a minimum feedback vertex set (FVS), and H=G-S the induced forest. As in the main proof, every X⊆S satisfies τ(G[H∪X])=|X|. Fix one side of the original bipartition. Let A be the vertices of S on this side and B the vertices of H on the opposite side. All A--H incidences go to B; A is independent. Put a=|A|, b=|B|. For Y⊆B define

    L(Y)={s∈A: |N_B(s)\Y|≤1}.

**Necessary strong deletion condition (D):**

    |L(Y)| ≤ |Y|   for every Y⊆B.                            (D)

Indeed delete Y together with A\L(Y) from G[H∪A]. Its remaining A vertices are independent of one another and have at most one neighbor in the induced subforest H-Y. Hence it is a forest. Hereditary optimality forces |Y|+a-|L(Y)|≥a. This proof includes vertices of B having no incidence.

If W=B\Y, write Λ(W)={s∈A: |N_B(s)∩W|≥2}. Then (D) is precisely

    |W|-|Λ(W)| ≤ b-a   for every W⊆B.                       (D')

Each A vertex has at least two B-neighbors (apply (D) to Y=∅), and at W=B equality holds. If b>0, b-a≥1 by testing a singleton W. The case B empty forces A empty.

This is stronger than the strict Hall criterion obtained by merely counting shared and private neighbors. It also makes an exact link to an independently studied open problem.

## 2. Link to Lavrov–Vandenbussche

M. Lavrov and J. Vandenbussche, "A Hall-Type Condition for Path Covers in Bipartite Graphs", Electronic Journal of Combinatorics 31(3) (2024), P3.1, DOI https://doi.org/10.37236/12462, arXiv:2310.05248. Conjecture 1 proposes that a bipartite incidence graph with target side B has a vertex-disjoint path B-cover using at most

    k = max_{W⊆B} (|W|-|Λ(W)|)

paths. Their Theorem 6 proves it for maximum degree ≤3; Proposition 4 for forests; their section 1.2 explains the known implication for |B|≤6 from Kostochka et al.

**Conditional bridge.** Under (D), if Conjecture 1 holds for the incidence graph (B,A), there is an acyclic selection giving every A vertex degree two and every B vertex degree at most two, with no prescribed capacity-one vertex.

Proof: take the promised path B-cover with at most b-a paths; remove any paths containing no B, and trim any endpoints in A (each path can be reduced to endpoints in B without losing a B vertex). In each resulting path the number of internal A labels equals its number of B vertices minus one. Thus over the cover there are b-p internal A labels, where p≤b-a. There are only a A labels, so equality p=b-a and all a labels are internal. Their selected incidences form the claimed path forest. Conversely such a selection is exactly a path B-cover with b-a components, including isolated B. Apply separately in the two original bipartition lanes. Thus the cited conjecture, or its proven cases, removes all selected cycles when both endpoints of the fixed H edge retain capacity two; in particular this yields ℓ(G)≥2τ(G) in the appropriate proven incidence classes. It does not by itself give the additional H edge.

## 3. A conditional prescribed-endpoint reduction

Fix b0∈B. Suppose (D) holds and no maximizer of the deficiency |W|-|Λ(W)|=b-a omits b0. Add one new target vertex w and one new label t whose only neighbors are b0,w. The enlarged difference of target and label counts remains k=b-a. For any W' in the enlarged target side write W=W'∩B. If w is absent, its deficiency is unchanged. If w is present and b0 is present, both target size and Λ size increase by one, so deficiency is unchanged. If w is present and b0 is absent, target size increases by one and Λ does not, but original deficiency is at most k-1 by assumption. In all cases enlarged (D') holds.

Apply Conjecture 1 to the enlarged incidence graph. The argument in section 2 uses every label, hence t uses exactly its two incident edges, forming the segment b0-t-w with w an endpoint. Removing t,w gives the desired acyclic original selection with degree b0≤1. This implication is unconditional when the enlarged incidence graph lies in a proven class, for example maximum degree≤3 (including original degree of b0≤2). For the original fixed edge xy∈H, the two endpoints lie in opposite lanes; if the hypotheses hold for both, choose the acyclic lane selections separately and add xy. They cannot form a cycle across the lanes, since xy is the only selected edge between lanes. This produces a linear forest with 2|S|+1 edges, the desired bipartite Graffiti.pc inequality.

The no-maximizer hypothesis is only sufficient and can fail in genuine minimum-FVS instances. A necessary fact in the remaining tight case follows directly from heredity: if Y=B\W is a tight deletion set with |L(Y)|=|Y|, then each b∈Y has some neighbor s∈L(Y) with exactly one neighbor in W. Otherwise restoring b to the induced graph after deletion of Y∪(A\L(Y)) leaves every remaining A vertex of degree at most one, a smaller FVS. This may assist a path-extension proof. No claim is made that this alone suffices. The unrestricted endpoint extension remains open.

## 4. Strict Hall alone does not ensure acyclic selection

Here is a concrete obstruction even with no capacity-one vertex. Let A have five labels 0,...,4, B six vertices 0,...,5. Their neighborhoods are

    N(0)={1,3}, N(1)={2,5}, N(2)={0,3,4},
    N(3)={2,3,5}, N(4)={0,4}.

For each nonempty X⊆A let D_X be vertices of B with at least two X-neighbors and L_X those with exactly one. All 31 subsets satisfy

    2|D_X|+|L_X| ≥ 2|X| + 1_{D_X nonempty}.

This can be checked by the 31-mask enumerator in section 5 (minimum excess 0). Thus even the strict Hall condition for every shared-neighbor subset holds; in particular exact-demand capacity-two selections exist.

In the representation of a degree-two label as an edge on B, labels 0,1,4 force edges 1--3, 2--5, 0--4. If label 2 chooses 0--4, it creates a parallel-edge cycle (a 4-cycle in the original incidence graph). To avoid a cycle it must use vertex 3. Similarly label 3 must use vertex 3 to avoid duplicating 2--5. This would give degree at least 3 at vertex 3, impossible. Therefore there is no acyclic capacity-two selection. Direct enumeration of all 9 choices gives 5 capacity-feasible and zero acyclic.

The strong deletion criterion (D) correctly excludes this instance: Y={0,3} has L(Y)={0,2,4}, so 3>2. Thus no minimum-FVS instance with this incidence lane can realize it. This supplies a precise obstruction to attempts to prove cycle erasing from strict Hall inequalities alone.

## 5. Exact and random checks of the stronger endpoint conjecture

[sims/check_strong_deletion_endpoint_agent5.cpp](../sims/check_strong_deletion_endpoint_agent5.cpp) enumerates every binary incidence matrix in four rectangular sizes, retains exactly those satisfying (D), then checks existence of an acyclic assignment of a distinct pair of neighbors to every label, with B-degree bound 2 and optionally any one specified B-degree bound 1. Each label pair is viewed as an edge on B. A rollback disjoint-set forest rejects any pair joining vertices already in the same component, including duplicate edges. The recursion tries all pairs without pruning other than capacities and this cycle test, so it is exact.

Reproduction: g++ -O3 -std=c++17 sims/check_strong_deletion_endpoint_agent5.cpp -o /tmp/check_endpoint; /tmp/check_endpoint. The random tail is optional and can be stopped after the four exhaustive rows. SHA-256 c9621e6bac88d48376ac9d0192b30ab519367a45fbf59c1fcc02cac2c6214c81.

    s=3 h=4 good=301 bad=0
    s=3 h=5 good=10716 bad=0
    s=4 h=5 good=68311 bad=0
    s=4 h=6 good=5931321 bad=0
    random s=5 good=35268 bad=0
    random s=6 good=38252 bad=0
    random s=7 good=40768 bad=0
    random s=8 good=43031 bad=0
    random s=9 good=44821 bad=0

The complete exhaustive prefix covers 17,862,656 binary incidence matrices, 6,010,649 admissible matrices and 41,994,914 tested capacity patterns (including no prescribed endpoint), with no counterexamples. The random tail used 100,000 generated matrices at each s=5,...,9, retaining the displayed counts; random s=10 did not finish in the timed run and is not included. This is finite evidence for the stronger endpoint conjecture under (D), not a proof. In particular (D) without endpoint is already exactly the saturated case of the Lavrov–Vandenbussche open path-cover question; a general result would be substantial.

For the strict Hall obstruction, independent 31-mask and 9-choice check:
    
    N=[10,36,25,44,17] # bitmasks, B=0,...,5
    for X in range(1,32):
        deg=[sum((N[i]>>j)&1 for i in range(5) if (X>>i)&1) for j in range(6)]
        D=sum(d>=2 for d in deg); L=sum(d==1 for d in deg)
        assert 2*D+L>=2*X.bit_count()+(D>0)
    Y=(1<<0)|(1<<3)
    assert sum((n&~Y).bit_count()<=1 for n in N)==3>Y.bit_count()

## Status

Established: the stronger necessary deletion inequalities; equivalence to the saturated Lavrov–Vandenbussche path-cover instance; conditional prescribed-endpoint extension via one dummy pair; strict-Hall counterexample; exhaustive endpoint evidence. The full prescribed-endpoint F2 problem, source SAFE-2-EXISTS descent, and coefficient-one general lifting remain open. No new original solution count is claimed for this companion.
