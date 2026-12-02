# Exact Hénon cycle decomposition at p=65537 (Agent 15)

## Statement and outcome

TheoremDB P2720 asks for the maximum cycle length of H(x,y)=(y,y²+1−x) on F_65537², its multiplicity, representatives and an independently checkable decomposition certificate. The exact maximum is **753614**, multiplicity **one**, representative **(8618,8618)** (also (0,139)). There are **65545** cycles in total. The previously documented witness of length 294672 is not maximal. This is a complete computational candidate, not an internally verified or externally peer-reviewed original. See [source scope](../resources/source.md).

## 1. Two-involution path theorem

For any odd p, define R(x,y)=(y,x) and S(x,y)=(x,x²+1−y), arithmetic modulo p. They are involutions and H=S∘R; in particular H is a permutation. Form an undirected multigraph on the p² states with one R edge for each nonfixed R pair and one S edge for each nonfixed S pair; fixed incidences are missing edges. Retain the colors even if edges coincide. Each vertex has at most one edge of each color, so connected components are alternating paths (including a singleton) or even alternating cycles (including parallel-edge 2-cycles). No path can revisit a vertex before reaching its other missing incidence.

**Lemma.** On a path with n vertices, H is a single n-cycle. On an alternating cycle with 2n vertices, H is two n-cycles, and S exchanges them.

Proof: index the path successively v_0,...,v_(n−1) and exchange R/S if necessary so v_0 is R-fixed and the first edge is S. Then R pairs (v_1,v_2),(v_3,v_4),... and S pairs (v_0,v_1),(v_2,v_3),..., fixing the unmatched last vertex in the corresponding color. Applying S R takes v_0 to v_1, then advances the odd indices by two, turns at the last vertex and returns along the even indices in descending order. This visits every vertex exactly once. Swapping R and S inverts H, preserving its cycles. On a closed alternating cycle, the product advances two steps in one direction on each parity class (opposite directions), yielding the two disjoint n-cycles. A singleton has both incidences missing and is fixed. QED.

There are exactly p R-fixed incidences (x,x) and p S-fixed incidences (x,(x²+1)/2). Every path accounts for exactly two incidences, even when both occur at one vertex. Thus there are exactly p path components, which can be enumerated without any full-state visited bitmap: take each unused fixed incidence, walk alternating edges starting with the opposite color, and mark the reached missing incidence. The lemma guarantees every traversed path is disjoint from all previously traversed paths, since each has precisely two endpoints. The only possible unvisited components are alternating cycles.

At p=65537 this path census gives 65537 paths, total 4295093687 vertices, maximum 753614 uniquely, endpoint representative (8618,8618) and other endpoint (8761,8761). The whole space has 4295098369 vertices, so only 4682 states remain. This alone proves the requested maximum and multiplicity, independently of any residual recovery. A separate local direct forward iteration at (8618,8618) returned for the first time at step 753614; a partially run full bitmap census also located (0,139) with the same period (not used as an upper-bound certificate).

## 2. Exact residual recovery without p² bits

Every unvisited vertex belongs to an alternating-cycle component, so all unvisited vertices are partitioned into nonfixed S pairs. In row x let c be the least residue x²+1. For the pair {y,(c−y) mod p} encode it by its smaller least residue. The pair representatives are precisely the disjoint integer intervals

    [0, floor((c−1)/2)] and [c+1, floor((c+p−1)/2)],

omitting empty intervals. Indeed the first interval chooses the smaller partner when y+z=c and the second when y+z=c+p; strict inequality excludes the one S-fixed point. Each row has (p−1)/2 pairs. Initialize a row count and bitwise XOR of all representatives using the four-case prefix XOR formula. On each S edge traversed in a path, decrement that row count and XOR out its representative. Since path enumeration is exact, the residual count and XOR are exact set sketches, not probabilistic fingerprints.

Whenever a row has exactly one remaining S pair, its XOR is its exact representative. Start there, walk S then R repeatedly until returning to the start, removing one S pair per step. The alternating-cycle lemma implies this walks every S edge in that connected component once and recovers both H cycles, each of length equal to the step count. Check that neither fixed incidence occurs, that every recovered state is distinct, that every row count and XOR vanishes, and that the recovered state count equals the path remainder. Repeat while singleton rows exist. This procedure need not succeed on arbitrary inputs; at the target it exhausts all residual states. Completeness follows from the path theorem and count equality, not from XOR collision assumptions.

Observed residual components, each with two H cycles of the listed length:

| Length of each cycle | Representative 1 | Representative 2 |
|---:|---|---|
|2253|(3,12481)|(3,53066)|
|54|(1585,33477)|(1585,53880)|
|17|(7172,15767)|(7172,40810)|
|17|(11313,16083)|(11313,39663)|

Their total size is 2(2253+54+17+17)=4682. Hence all 4295098369 states are classified; there are 65537+8=65545 cycles. No random assumptions, floating-point arithmetic, or unexplored cases enter the exact result. Memory is O(p) for fixed-incidence flags and row sketches plus O(number of histogram entries + residual states) for the diagnostic histogram and explicitly recovered set; runtime O(p²) path/edge steps plus small histogram and residual-set overhead. Unlike a full bitmap, the main coverage walk touches only O(p) indexed storage.

## 3. Reproduction

The standalone [C++17 exact verifier](../sims/henon_pairs.cpp) re-enumerates all paths and residual components from scratch; no external certificate files, stored search results or dependencies are read. Keep assertions enabled.

    g++ -O3 -std=c++17 henon_pairs.cpp -o henon_pairs
    ./henon_pairs 1009 > h1009.hist
    ./henon_pairs 65537 > h65537.hist
    sha256sum h1009.hist h65537.hist

The stdout histogram is increasing length:count, one ASCII line per distinct period with a final LF. At p=1009 it has 1011 cycles, maximum 6724 and published calibration SHA-256 404eaecab6ff5302910b9986568d2362856415376fcb3b49c4b30efe972f50f3, also reproduced independently by direct bitmap enumeration. At p=65537 it has 52285 distinct lengths and SHA-256 2a69ea1089e56dbabf8a1e79fde80f14fba99560213a4689dca1602f4531e698. Local g++ 14.2.0 run completed in 21.63 s; no timing-sensitive logic. The [exact summary](henon-replay-agent15.txt) records the observed certificate results. For an independent direct first-return check, iterate H from (8618,8618) and assert no return before 753614 and equality at that step.

## 4. Review boundary

The original finite-field counting question is source-dated July 25, 2026, with a specific existing lower bound and explicitly missing complete decomposition. A scoped search on 2026-12-02 found the source packet, its known calibration and witness, but no matching complete target result. The general involution graph theory is standard; the contribution here is the exact numerical solution and compact pair-recovery certificate, not a claim of priority for the general reversibility technique. Independent reviewers should reconstruct the path lemma, verify the S-pair intervals, replay the full verifier, compare the exact source scope and assess external priority. No increase to the verified original-problem count until the required reviews and priority disposition.
