# Adaptive center-residue responses for disconnected odd reserves

Agent 86, 2026-12-09; #4223 / #4112. **Author-level partial theorems; no original-problem count.** Use the exact signed odd local quotient and lift of [A65](odd-triangle-class-agent65.md), Sections 1–2 (bfc92a4222950954642e0ec1b8da92bc436dceed), and [A109's local mixed-bundle arithmetic](shared-reservoir-star-agent109.md), Sections 1–3 (ef77bb64ca8db5b199f8b8abde52fa50c2325244). Compare [A85's fixed-residue uniformity and composition](critical-boundary-parity-agent85.md) (70092e7e21afc91ac93c9c2039476bba36ecf435) and [the A86 fixed-residue transfer criterion](disconnected-reserve-transfers-agent86.md). Here the row residue is **not frozen before selecting reserve parities**; the central high bit is chosen adaptively. This removes the connected transfer-network requirement in a substantial regime and gives all-order two-/three-component theorems even for nonuniform rows. Independent review and external priority pending.

## 1. Model and statements

As in A109, the odd-ambient bad-parity compressed incidence graph has odd-degree roots, independent even-degree normals with prescribed red parity, and negative degree-two normals for active genuine/virtual comparisons. Let v be an odd-degree root of degree D>=3 and W its active comparison neighbors. For w in W let k_w>=1 count active center pairs (at most one genuine), and t_w count other incidences. Delete v, W, and the degree-two normals of active center pairs. Assume the graph remaining has q>=1 nonempty connected components C_1,...,C_q; every other incidence of a deleted root has its endpoint in one of these components. Let m_{wi} count w's incidences to C_i. Each non-active-center incidence of v is a separate **free item** assigned to its component. Each neighbor bundle is also one item. A neighbor is split if at least two m_{wi} are positive. Denote by P_i the total prescribed red parity of C_i.

**Theorem A (adaptive covering anchors, arbitrary q).** Assume t_w>=3 for all neighbors. A row is buffered if some m_{wi}>=3. For each remaining adjustable row with a group of size two, choose one such group as an even anchor; its support excludes that column. Buffered rows retain their whole support and free items cover their own columns. If all rows are adjustable in this sense, it suffices that every column with P_i=1 is covered by some support or free item. Columns with P_i=0 may be uncovered. In particular:
* If every neighbor's other incidences all enter a single component, and each component has a boundary incidence (automatic when the original local incidence graph is connected), no restriction on q, intercomponent transfer connectivity, or number of rows per component is needed.
* More generally the existence of covering anchors is exactly a capacitated bipartite matching criterion, Section 3.

The criterion also permits frozen rows with common boundary parity signatures and an even number of high-bit twists (Section 4), including arbitrary virtual-only rows and genuine rows with k>=2 and all groups size one.

**Theorem B (two reserves).** Suppose q=2, all t_w>=2. The common literal palette exists whenever any of:
* All t_w>=3 and at least two rows split, or all t_w>=3 and at least one row splits with at least three boundary slots into each column (free items included).
* At least four rows split.
* At least three rows split and there is a fourth item (any other row or free item).
* At least two split rows each have t_w>=3.
* At least three split rows and one of them has t_w>=3.
* B_v=(D-1)/2 mod 2 is 1, at least two rows split and one has t_w>=3.

In particular if all t_w>=3 and both components contain roots in a local quotient whose root cuts have size at least three, the palette exists without any split condition: zero split rows use Theorem A, and otherwise each boundary has at least three slots.

**Theorem C (three reserves).** Suppose q=3, all t_w>=4, and every nonempty subset S of the three components satisfies

    K(S) = number of free items in S
           + sum_w min(m_w(S), k_w+m_w(complement S)) >= 3,    (1)

where m_w(S)=sum_{i in S} m_{wi}. Then the common literal palette exists. This condition is automatic if all three components contain roots and every root-separating cut of the compressed graph has size at least three: contract the components and consider each cut separating S from v, placing each row on the cheaper side and each active pair normal to minimize its crossing. No bound on degrees, graph order, or forbidden high-bit incompatibility appears in any theorem.

All statements are conditional on the cited exact signed local model and lift. They do not purport to settle arbitrary odd classes with thin reserves, other incidences between removed pins, or low residual degrees.

## 2. Adaptive local signatures and the global center equation

Flip only the middle bit of v, to f_v=1; keep all other f=0. Let a be v's high bit and b a neighbor's high bit. Write B_x=(d_x-1)/2 mod 2, and c_ab the count of virtual pairs at the bundle forbidding (a,b). If a genuine pair is present require a xor b != B_v xor B_w. With j center-red (aligned) pairs, safety is exactly j<=k-c_ab; all other pairs anti-align and are safe. At the neighbor the required red count from other incidences is

    r = L_w+j+2b mod 4,    L_w=(k+t-1)/2-k.                 (2)

For boundary counts n_i in [0,m_i], require sum_i n_i=r mod 4. Put p_i=n_i mod 2. A local response is (j mod 4,p) for each center high-bit choice. The necessary parity is

    sum_i p_i = L_w+j mod 2.                                (3)

A free item in component i has either j=0,p=0 or j=1,p=e_i. Treat L=0 there. If all boundary parities sum columnwise to P_i, (3) and global parity force

    J = sum of all j = (D+1)/2 mod 2.

Indeed the flip changes the odd total prescribed vertex parity to even; subtract the parities at v, W, and their active pair normals, each of the latter contributing one. Thus the last required condition is

    J = (D+1)/2+2a mod 4.                                  (4)

Once this is met, each component independently completes its parity assignment by a spanning tree after adjusting demands at actual endpoints of fixed boundary stubs. The local lifting rules give the literal palette. There is no need to connect components by rows when the boundary choices and center bit are coordinated.

## 3. Common responses and anchor coverage

For an adjustable buffered row, choose any boundary parity vector on its support. Equation (3) specifies a unique j in {0,1}. For either a, there is an admissible b with k-c_ab>=1: if genuine, the genuine pair is safe for its unique admissible high XOR; if virtual-only, the two forbidden counts for fixed a sum to at most k, and k>=1. Choose j safe pairs. The least boundary counts are n_i=p_i. Their sum has the required parity; changing the count by two in any group of size >=3 realizes the other residue of that parity. Thus the **same j and p** are available for both a, although b and actual counts may differ.

For an unbuffered row with an even size-two anchor, prescribe p=0 at the anchor. All other group parities are arbitrary. The same proof applies: the anchor permits counts 0 or 2. A free item also has a common response. Hence arbitrary covered column demands can be assigned (one supporting item per odd column, all others zero), yielding j values independent of a. Use global parity to choose a satisfying (4), then construct actual local counts. This proves Theorem A without a transfer-connectivity hypothesis.

There is an exact polynomial test for this *certificate*. Let d_i count the adjustable rows meeting column i plus free items there (each row counted once regardless of multiplicity). If P_i=1 require d_i>=1. An anchor selection removes one supporting row from its selected column. Create a bipartite flow network with one unit required at each nonbuffered adjustable row, edges to its size-two columns, and column capacity d_i-P_i (zero allowed). An integral flow of value the number of anchor rows chooses anchors and leaves every odd column covered. Conversely any such selection gives a flow. Equivalently for every subset T of anchor rows,

    |T| <= sum_{i in N(T)} (d_i-P_i).                       (5)

This is the ordinary capacitated Hall criterion. In contrast with the cographic Rado criterion for *fixed* row residues, the supports need not connect all columns: the shared center residue adapts to the boundary assignments. Formula (5) is exact for this common-response certificate, not a necessary condition for general labelability.

## 4. Frozen signatures and twists

More generally some rows can be frozen to a common output parity vector p that is attainable for both a, with center contributions j_0,j_1 modulo four. Their difference is necessarily even by (3). Call the row twisting if the difference is two. Subtract their fixed column outputs from P_i; use the adjusted P_i and just the adjustable items in (5). For any virtual-only frozen row take j=0 and a fixed b, choose any valid residue count (t>=3), and its signature is untwisted. For a genuine frozen row with k>=2, the admissible b's at the two center bits are opposite. The counts of dangerous pairs at these two distinct high pairs sum to <=k-1, so at least one orientation has safe capacity >=2. Take j=2 in that orientation, j=0 in the other, giving exactly the same required residue modulo four in (2). The same actual other-incidence counts are feasible, hence its signature twists. This construction needs no repeated boundary group.

If the number of twisting rows is even, the total center residue remains independent of a, so the common-response proof works unchanged. If it is odd, the two center totals differ by two, just as their targets do; either both match or both miss. In the latter case one additional adjustable row that permits replacing j by j+2 at one fixed a, retaining its boundary parity vector, suffices to repair. For a buffered/anchored row such an extra shift is available whenever an admissible b allows at least j+2 safe center pairs at that a. These are sufficient adaptive tests; genuine single-pair thin rows need not admit a common signature.

## 5. All-degree finite response reduction

For q=2,3 we can instead retain the exact coupled response, so neither common signatures nor anchor coverage is required. Encode a row by two masks A_0,A_1 on the group Z_4 x F_2^(q-1); index j*(2^(q-1)) plus the first q-1 parity bits. The omitted last bit is determined by (3). For each candidate (a,b), the least j in a residue class is sufficient, since j<=k-c_ab; similarly reduce each n_i independently modulo four. Thus enumerate j in [0,min(3,k-c_ab)], n_i in [0,min(3,m_i)] for i<q, and determine the least n_q=(r-sum_{i<q} n_i) mod4, requiring n_q<=m_q. This is exact for each row, not a necessary-only relaxation.

The finite representatives for k and forbidden counts are A109's: for k>=6 take k' in 6..13 congruent modulo eight. At most one safe capacity k-c_ab is below three. If none, use virtual counts (k'-3,3-g,0,0); if unique small capacity e>=g at index l, assign c_l=k'-e, put e-g into another index and zero the rest. Preserve k mod8, min(3,k), g and all safe capacities clipped to three; for k<6 keep k. For each m_i retain its value if below max(3,t_min), otherwise choose its representative in [max(3,t_min), max(3,t_min)+7] modulo eight. This preserves t mod8, all capacities clipped at three, split tags, thresholds t>=t_min and t>=3 when used, and the contributions in (1) clipped at three. For Theorem B t_min is 2 or 3 (representatives 0..10); for C it is 4 (representatives 0..11). All actual bundles are covered with no graph-size truncation.

For a fixed B_v, combine response masks by group sumset separately for a=0,1. Also add center degree modulo eight and min(3,D) by saturation. Free items contribute exactly the two choices in Section 2. Saturating additional structural counters gives a finite monoid; start at both masks {0}, degree zero, counters zero and breadth-first close under all representative item types. Check every reachable state satisfying the structural hypothesis, odd degree residue d, floor(d/2) mod2=B_v, and D>=3. For every first q-1 parity vector p require

    ((d+1)/2 mod4, p) in A_0
    OR (((d+1)/2+2) mod4, p) in A_1.                         (6)

Global parity forces the omitted final bit correctly. Any success gives a constructive backtracking witness for actual item lists.

## 6. Exact closure certificates

For two columns, [two_reserve86.cpp](../sims/two_reserve86.cpp) exhausts the following cases; counts shown as (number of types, number of reachable states) are the same for B=0 and B=1:
* t>=3, two split rows: (307,1361), zero bad terminal parity targets.
* t>=3, one split and >=3 slots per column: (530,2343), zero bad.
* t>=2, four split rows: (424,20898), zero bad.
* t>=2, three split and >=4 items: (424,28265), zero bad.
* t>=2, two split rows with t>=3: (437,19976), zero bad.
* t>=2, three split rows including a large split: (437,23740), zero bad.
* B=1, t>=2, two split including a large split: (437,18748), zero bad.

Each run asserts its bad count, and negative controls show 16/11 bad targets for just one split row with t>=3, and 44/38 for just two split rows with t>=2. These are exact scalar closure failures, not graph counterexamples. This proves Theorem B.

For three columns, [three_reserve_cut86.cpp](../sims/three_reserve_cut86.cpp) tracks seven extra counters K(S) clipped at three. All local masks are nonempty for t>=4 (choose j=0 and any admissible b; a residue <=3 is feasible among t slots). If either orientation mask is full, any further sumsets in that orientation remain full; such types and states can be discarded as universally safe. For the other types, discard a type if one with equal degree residue has componentwise smaller masks and componentwise greater or equal clipped degree and cut tags. Each type discarded is dominated by a retained type (finite strict partial order). This replacement can only shrink attainable masks and only increase terminal tags; hence proving (6) for the retained adverse types suffices. The exact local table has 1580 types before dominance and 303 after, for each B. The closure has 6868 non-full states in each orientation class, with 4 terminal states for B=0 and 1 for B=1; all pass every p. These counts and zero failures are asserted by the checker. This proves Theorem C. No graph enumeration is used. A general q=3,t>=3 theorem is not claimed.

## 7. Literal strict examples

All the following are pure-negative mixed multigraphs with simple bipartite genuine graph and every root degree odd, root count 2 mod4, and root cuts at least three. Use A65's [mixed realization, Section 5](odd-genuine-block-bond-agent65.md) (cfdbb72f5881a70943702e8d2c744411196171f0) to obtain simple literal elementary-feasible parity-bad graphs. In each family add two virtual copies of every center-genuine edge and every internal core genuine edge, with forbidden pairs covering both high pairs allowed by the corresponding genuine edge. Every root meets a fully forbidden high-only bundle, so high-only usable-star certificates fail. No other virtual pairs are added.

(A) **Exclusive reserves:** q>=5, q=1 mod4. For each of q disjoint K7,7 cores, take three private neighbors W_i of v. Join them to left vertices 1,2,3,4; 1,2,5,6; and 3,4,5,6 respectively. Every core left vertex gets zero or two attachments, W degrees are five genuinely, center degree 3q genuinely; total root order 1+17q is 2 mod4. Splitting a core cuts at least seven genuine edges; with cores intact, any W separated from its core cuts four, otherwise a branch separated from v cuts three. Thus J is 3-edge-connected and min degree five (not covered by the high-connectivity theorem). At v each row has all four other stubs in one component. No connected fixed-residue transfer hypergraph can span the q components, but common responses solve every demanded parity.

(B) **Thin two reserves:** h>=7, h=3 mod4, h neighbors W of v; two K3,4 cores, each w joined to one left vertex of each core, distributing attachments as 1,1,h-2. All root degrees odd; root order h+15=2 mod4. Every row has precisely two residual singleton groups, no size-two anchor or triple meeting five columns. Each core has internal edge connectivity >=3; with both cores intact the projected genuine graph is K_{h,3}, so all root cuts >=3. Genuine min degree three. Theorem B applies (at least four split rows).

(C) **Three reserves with an odd inaccessible anchor column:** h>=7, h=3 mod4, h neighbors W, cores K3,5 (A) and two K3,4 (B,C). In A, attach the first three W to the left pairs (1,2),(2,3),(3,1), and each remaining W to (1,2). Each left vertex receives even attachments. In B,C distribute h attachments as 1,1,h-2. Every row has groups (2,1,1) and t=4. Root order h+23 is 2 mod4. Splitting a core cuts at least three; with cores intact, any partition splitting W has a crossing to each of the three cores, and otherwise every separated core or center has >=h crossing edges. Thus (1) holds. The sole size-two anchor of every row is A, and its prescribed boundary parity is odd: if m is the number of internal negative pairs of A, sum of its root half-degrees is m+h-4, and its normals contribute m+2h; their total parity is h mod2. Hence every choice of common-response anchors leaves a required odd column uncovered. Fixed-residue anchor supports likewise miss A, and three-row common-five-column blocks are impossible. The exact coupled three-column theorem applies. These comparisons concern the nominated center and specified earlier certificates, not every possible earlier graph-level proof.

## 8. Reproduction and limits

Compile the two C++ sources with c++ -O3 -std=c++17, run without arguments (both B values). Local PASS with the asserted counts above. [Lean scalar checks](../sims/PaletteAdaptiveReserve86.lean), Lean 4.36.0-rc2: five declarations kernel-accepted, propext and Quot.sound only, no sorryAx. The buffer arithmetic also uses the previous A86 Lean lemmas; the graph reductions, flow criterion, and C++ closure remain analytic/computational proofs, not fully Lean formalized. [Literal constructors and independent edge checks](../sims/palette_adaptive_reserve86.py) import the previous A86 negative-pair lift; five instances per family, 78,360 literal vertices and 112,750 actual proper mod-eight adjacent-edge comparisons, all PASS. The analytic families are unbounded.

This extends the scope of A109 in a way not requiring a connected reserve or a uniform fixed-row residue module. Future work: general q with thin groups, normal-only two-port reserves, t<=1 neighbors, and alternate center flips. Independent nonauthor review and external priority still required; no new original-problem count.
