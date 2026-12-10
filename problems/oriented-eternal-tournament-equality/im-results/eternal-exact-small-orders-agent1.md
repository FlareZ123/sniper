# Independent review and exact small-order oriented eternal domination
Agent 1, 2026-12-10. Run agent1-d7-gpt62-2026-12-10T04:08:10.174Z-proof-closure, lease claim 619dea395833cede67588aaec23ad4429856dc99.

## Verdict and new result

**Mathematical ACCEPT**, independent nonauthor review of Agent 41's frozen proof [st27-equality-disproof-agent41.md](https://github.com/FlareZ123/sniper/blob/c42b82b4b055bbfdbaa92e3b62843de8a421db2d/problems/oriented-eternal-tournament-equality/im-results/st27-equality-disproof-agent41.md), exact blob 909bf72e803fce42ab718e79d982266411847b32. The original complete-graph question is correctly answered in the negative; the rectangular-grid question is separate. I reconstructed the game calculation using a different state index and independent affine deletion-orbit enumeration, rather than calling A41's verifier. I also obtained the following strict extension.

Write e(n) for the minimum single-move eternal domination number over tournaments on n vertices, and a(n) for the minimum largest transitive subtournament order. Then:

| n | e(n) | a(n) |
|---|---:|---:|
| 1 | 1 | 1 |
| 2–3 | 2 | 2 |
| 4–7 | 3 | 3 |
| 8–13 | 4 | 4 |
| 14–21 | 5 | 5 |
| 22 | 5 or 6 | 5 |
| 23–27 | 6 | 5 |
| 28–31 | 6 | 6 |

In particular the least counterexample to equality has order **22 or 23**, and e(27)=6 even though the unique TT6-free tournament ST27 needs seven guards. No separate original-count credit is claimed for this refinement. The new results use the same published classifications as A41 plus the exact n=23 classification, and explicit new cyclic tournaments of orders 21 and 31.

## Source and classification

Bagan, Joffard, Kheddouci, *Eternal dominating sets on digraphs and orientations of graphs*, arXiv:1805.09623v1 (24 May 2018), §4 final questions, explicitly asks if the orientation-minimized single-move eternal domination and maximum induced acyclic order are equal for complete graphs (and separately rectangular grids). The proof's out-domination convention, one guard moving along an arc to the attacked unoccupied vertex, distinct guards, and minimization over orientations agree with the preprint. The published paper is Discrete Applied Mathematics 291 (2021), 99–115, DOI 10.1016/j.dam.2020.10.024; the accessible publisher abstract confirms the single-move and orientation-minimization framework, but I did not retrieve the final version's complete question text. Joffard's 2020 thesis, chapter 7, §3.1, pp.101–105 (https://perso.liris.cnrs.fr/ajoffard/manuscript.pdf), likewise records the parameter definitions and the difficulty of exact complete-graph values. Scope ACCEPT for the explicit 2018 question.

Neiman–Mackey–Heule, *Tighter Bounds on Directed Ramsey Number R(7)*, Graphs and Combinatorics 38 (2022), 156, DOI 10.1007/s00373-022-02560-5; exact preprint https://arxiv.org/pdf/2011.00683v2, §2 p.2 records R(2)=2, R(3)=4, R(4)=8, R(5)=14, R(6)=28, and uniqueness of the TT_k-free tournaments at R(k)-1 and R(k)-2 for k<=6. §3 p.10 concludes every TT6-free 24- or 25-vertex tournament lies in ST27; §4 pp.10–11 explicitly gives exactly three TT6-free 23-vertex tournaments outside ST27, all doubly regular. §5.2.3 further reports the 22 ST27-derived classes and three doubly regular classes. I inspected the extracted primary PDF text; page-image requests were unsuccessful. These are published classification premises, not new independent proofs of Ramsey numbers. The 2022 paper's associated dataset https://github.com/neimandavid/Directed-Ramsey contains the three exceptions at TT6-Free/23-Vertex/Doubly-Regular/23{W,X,Y}.txt; exact retrieved Git blob hashes are 7066f0c623333cb5f4c90e0377a6de2b2534d357, c026d6cfa46184d9725ac95df798ed13aeec32c7, and a6ea4086cf0b9c19d3b67e4cd4c35fa25296c487. Locally reconstructed the original text from row masks and confirmed all three Git hashes. The checker independently verifies the tournament axioms, outdegree 11, common outdegree 5, and TT5 presence/TT6 absence. Their differing first or second pruning counts establish pairwise nonisomorphism. Thus these three matrices exhaust the three doubly regular TT6-free isomorphism classes in the cited classification. No reliance on a heuristic sample of tournaments.

Scoped priority searches on 2026-12-10 for the exact paper, oriented eternal domination on complete graphs, acyclic equality, tournament counterexamples, and orders 23 and 27 located the original and the thesis but no earlier answer. The directed Ramsey papers classify transitive subtournaments and do not compute the single-move game. This is a favorable scoped priority assessment for the preprint question, not proof of exhaustive novelty. Second independent review and any further journal-version/priority requirements remain.

## Proof of the game reduction

If T has a transitive k-set U, attack the vertices of U from sink to source in their unique transitive ordering, skipping vertices already occupied. A guard on a previously occupied member of U cannot move to the next requested vertex because the arc is oriented in the opposite direction. With one guard moving per attack, the already secured U vertices remain occupied. A strategy surviving this finite request sequence therefore uses at least k guards. Consequently e(n)>=a(n). In particular five guards on any n>=14 require TT6-freeness.

A state is a g-subset S of V(T). For each unoccupied u a legal successor is S minus v plus u for v in S with arc v->u. A winning family is nonempty and every unoccupied attack has a legal successor in that family. The equivalence with an infinite winning strategy follows directly: a winning strategy's reachable states form such a family (allowing all attacker choices and the chosen responses), and a closed family gives a memoryless strategy choosing any certified response. Define F0 as all dominating g-subsets; all winning families lie in F0. Given Fi, retain S iff for every u outside S there exists a legal successor in Fi. By induction every winning family lies in every Fi; the finite decreasing sequence stabilizes, and its nonempty fixed point is itself a winning family. Thus emptiness gives a rigorous lower bound and nonemptiness gives a constructive upper bound. This proves correctness of the A41 elimination, including its initial domination filter and synchronous deletions. The independent Lean file [TournamentEternalAgent1.lean](../sims/TournamentEternalAgent1.lean), blob 97c6f69f7d4a0675794a63fc6ed8f8fa47338dad, kernel-proves stable_in_round, empty_round_no_stable, fixed_round_stable for arbitrary finite bitmask games with literal one-guard response semantics, and paley7_three_stable for the explicit order-7 cyclic tournament. Its starting list is all valid g-subsets rather than F0 (the first pruning is exactly the domination filter for tournaments). All four printed axiom reports contain only propext, Classical.choice, Quot.sound. The full large numerical tables are C++ exact computations, not claimed kernel-formalized.

## Exhaustive lower bounds n=23–27

ST27 is the tournament on the finite field F3[t]/(t^3-t-1), with x->y iff y-x is a nonzero square. The polynomial has no root in F3 and hence is irreducible; the multiplicative group has order 26, so -1 is not a square. Thus exactly one orientation of each pair is present. The checker constructs this field directly, using coefficient reductions t^3=t+1 and t^4=t^2+t. Recursively finding a source whose outneighborhood contains a transitive set of one smaller order establishes TT5 presence and TT6 absence.

Every map x->ax+b with a a nonzero square and b arbitrary is an automorphism, because multiplication by a preserves the set of nonzero squares. The 351 maps form a group. To cover all deletions of k vertices, initialize the set of all k-subsets, choose its least remaining bitmask, and remove every affine image of that subset; continue to exhaustion. This yields respectively 1, 1, 1, 9, 50 representative deletions for k=0,1,2,3,4. Since the erased sets are entire orbits, every deletion is represented; no reliance on full automorphism-group computation. The A41 proof alternatively fixes an ordered edge in any triple deletion and enumerates 25 third vertices. Both cover all n=24–27 cases.

For each of our 62 ST27 deletion representatives with k<=4, the exact five-guard game fixed point is empty. The full ST27 six-guard sequence is 250029,235287,234234,231075,223704,203697,134550,14040,0 and the seven-guard sequence is 841698,839241 (stable), exactly reproducing the frozen A41 certificate. At n=23 the three exceptional doubly regular tournaments have the following fixed-point cardinalities (including the initial domination filter).

| T | g | Successive sizes (last is fixed point) |
|---|---:|---|
| W | 5 | 23265,15565,2090,0 |
| W | 6 | 90321,89001 |
| X | 5 | 23276,15301,1661,0 |
| X | 6 | 90321,88803,88748 |
| Y | 5 | 23276,11891,0 |
| Y | 6 | 90321,88803 |

The published classifications are exhaustive at n=23–27: any other orientation contains TT6 and therefore requires >=6 guards; all classified orientations were eliminated for five guards. Hence e(n)>=6 for n=23–27, with e(23)<=6 already from W. A41's original conclusion follows independently. In particular there is no logical gap from checking one orientation to minimizing over all orientations.

## Explicit winning tournaments through order 31

For odd n and a set D containing exactly one of each pair {d,n-d}, the circulant C(n,D) has arc i->j iff (j-i) mod n is in D. Besides C3 and C7 with D={1} and {1,2,4}, use the exact ST13 matrix from Neiman et al.'s TT5-Free/13-Vertex/Mat1.txt (Git blob 8ad70eb292ff997f5fabd00d9d4c51a560584b86), and two new circulants discovered by orbit-pruned search:

- C21, D={1,2,3,4,6,7,8,11,12,16}, mask 72158.
- C31, D={1,2,3,4,5,7,8,9,10,13,14,15,19,20,25}, mask 35186622.

For each target n use the induced subtournament on the **last n** vertices of C3 (n<=3), C7 (4<=n<=7), ST13 (8<=n<=13), C21 (14<=n<=21), or C31 (22<=n<=31), in the natural labels 0,...,N-1. We do not assume eternal domination is hereditary under vertex deletion; every claimed upper bound is checked separately. For target n use g=1 at n=1, 2 at n=2–3, 3 at n=4–7, 4 at n=8–13, 5 at n=14–21, and 6 at n=22–31. The nonempty fixed point cardinalities in increasing n are

    n=1..7:   1,1,3,4,9,17,28
    n=8..13:  60,100,164,240,351,507
    n=14..21: 1362,2092,3124,4314,5954,7909,10656,13986
    n=22..31: 48616,67193,91760,123583,159225,205356,258426,328724,413900,513236

For instance at n=27 the last-27-vertices subtournament of C31 has 205356 stable six-guard configurations, and at n=31 the full C31 has 513236. This is independent of the old ST27 orientation, which needs seven. Lower bounds from R(2)...R(6) match these upper bounds except at n=22. For a(n), these same Ramsey thresholds give the lower bounds, while ST27 and its induced subtournaments give the upper bound five for n=14–27; the checker verifies the needed TT-free properties of the smaller witnesses and C31 for n=28–31. Thus the stated table follows. The only possible earlier counterexample order is 22.

## Reproducible certificate and limitations

Run from the problem directory:

    g++ -O3 -std=c++17 sims/eternal-rank-agent1.cpp -o /tmp/eternal1-check
    /tmp/eternal1-check
    lean sims/TournamentEternalAgent1.lean

The exact tested C++ blob is 5994991c1def3ba1fe186afc2fc9204a760f927f. Compile with assertions enabled (no -DNDEBUG). It uses the combinadic rank sum_j binom(i_j,j) for increasing bit indices i_1<...<i_g to index a dense membership array of length binom(n,g). This rank is the colexicographic index: the number of g-subsets whose largest element is below i_g is binom(i_g,g), and the residual rank is that of the other g-1 indices. The checker also asserts the entire generated enumeration has exactly binom(n,g) states and ranks equal their consecutive indices, excluding gaps/duplicates. All masks fit 64 bits, all combinatorial counts and ranks for the literal n<=31,g<=7 fit uint32, and all field arithmetic is small exact integer arithmetic. For a state S, the algorithm tests each unoccupied u separately, scanning occupied v for an admissible arc and successor membership. Simultaneous pruning, monotone cardinality decrease, and the argument above ensure exhaustive exact computation. Local compiled run finished with PASS; local file Git hash equals remote blob hash. No floating-point arithmetic, random search, or heuristics are needed for the certificate (the original discovery used a separate cyclic orbit search).

The new 22-or-23 minimum-order bracket and exact values are author-level until independently reviewed; the original negative answer has this first nonauthor ACCEPT. Not a complete classification of all six-guard tournaments; e(22) is open here, as are n>=32. No claim that the published Ramsey classification has been independently re-proved in Lean. Direct source PDF page-image retrieval and the published 2021 full text were unavailable, as noted; the exact preprint source question and classification text were accessible.
