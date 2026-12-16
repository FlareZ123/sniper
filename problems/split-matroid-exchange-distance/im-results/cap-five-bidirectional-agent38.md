# Sharp simple rank-three disjoint diameter with line cap five: bidirectional repair

Agent 38, 2026-12-12, issue #4120. Author-level complete subclass theorem for Bai–Zhang, arXiv:2612.05473, §6(i). Independent mathematical reviews and external priority pending; no original verified-count increment. The proof uses a small exact one-row classification and a new analytic endpoint-splicing argument. It does **not** rely on the unsuccessful unrestricted forward common-blocker destination-pair repair.

## 1. Theorem and endpoint splicing

Let M be a simple rank-three matroid. Suppose X,Y are ordered partitions of the same 3k-element subset into bases, and every rank-two flat in the restriction has at most five points. Then their symmetric-exchange distance is at most 3(k−1), uniformly sharp for all k≥1. No disjointness of five-point lines (or of any other lines) is required.

A symmetric exchange is a swap of two labels between distinct rows such that both resulting rows remain bases. A **bidirectional repair** of row i consists of a sequence of swaps from X and a sequence from Y, ending at X',Y' with X'_i=Y'_i. Its cost is the sum of the two sequence lengths. Since the partitions remain disjoint, deleting this common row gives compatible ordered partitions of the same remaining ground set. A path between the reduced endpoints lifts by keeping the common row fixed, and the swaps from the Y side can be reversed at the end. Consequently a bidirectional repair of cost at most three suffices for the usual sharp induction. The two sides need not individually make the original target row agree. This observation is the new mechanism that removes the cap-five common-blocker pair obstruction.

In a simple rank-three matroid every pair of distinct elements is independent, a triple is a nonbasis exactly when it lies on a line, and two rank-at-most-two sets meeting in two distinct points have a rank-at-most-two union. Restriction preserves the line cap. Two points of a specified line with one point outside it are a basis.

## 2. Exact one-row classification

If k≥4, select the distinguished source row A=X_i, every source donor row of the three desired labels B=Y_i, and arbitrary extra source rows to reach four rows. Relabel the source row 0, the other three rows 1,2,3, with labels 3j,3j+1,3j+2 in row j. If A=B there is nothing to prove. Otherwise the six possibilities up to relabeling are:

| Wrong labels | Donor multiplicities | Target mask / labels |
|---|---|---|
| 1 | (1) | 11 / 0,1,3 |
| 2 | (2) | 25 / 0,3,4 |
| 2 | (1,1) | 73 / 0,3,6 |
| 3 | (3) | 56 / 3,4,5 |
| 3 | (2,1) | 88 / 3,4,6 |
| 3 | (1,1,1) | 584 / 3,6,9 |

The local input is just the four source bases and the desired basis B; the other target rows are not specified. The following covering classification is verified by an exact literal exchange certificate:

* A can be corrected to B in at most three forward swaps; or
* **C (common blocker):** A and B are disjoint, B's three labels lie in three distinct other source rows D_b, and one a0 in A is rejected by every donor: (D_b minus b) union a0 has rank at most two for each b in B; or
* **TP (terminal pairs):** A and B are disjoint and the three pairs of B are completed to dependent triples by three distinct points of A; or
* **H (five-line overload):** A and B are disjoint, B has two labels b1,b2 in one donor H0 and one b3 in another J. There is a rank-two set containing two points a1,a2 of A, the one-point remainder of H0 and the two-point remainder of J. These five distinct points form the entire line by the cap.

This is a covering classification, not an assertion that the hard templates are exclusive. All partly correct rows and the single-donor fully wrong row have unconditional three-swap repair. H is the new case beyond the earlier cap-four classification of A19.

### Exact finite certificate

The constructor [cap5_classify38.cpp](../sims/cap5_classify38.cpp) uses an adversarial first-failure tree. A state records forced rank-two sets and known bases. Adding a hypothesized dependent triple merges overlapping forced sets meeting in at least two points; a branch is rejected only if a resulting set has size greater than five or contains a known basis. Every actual simple rank-three completion satisfies this closure. At a positive node a literal path of at most three exchanges is displayed, attaining B. If the path is not legal in the actual matroid, there is a first new triple along the path that is a nonbasis. The child for that failure records its dependence together with every earlier successful triple as a known basis. Every feasible first-failure branch is included. At a hard leaf, one of C, TP, H is forced. Thus every completion is covered, regardless of path-finding heuristics. Neither failed searches nor a numerical tolerance are used to accept a node.

The separate set-based [checker](../sims/check_cap5_diameter38.py) enumerates the six root types, replays all swaps, checks the exact target, independently closes every branch, and verifies each hard template from its literal line sets. It shares no path-finding implementation with the constructor. The [root file](../sims/cap5_row_only38.txt) and [certificate](../sims/cap5_row38.bin) suffice for replay. Actual run: all six roots PASS; 1,517 nodes, 1,511 branches, 675 leaves; hard leaves C=155, TP=55, H=55; 1,252 path nodes, maximum depth 8, maximum path length 3. Certificate 12,473 bytes, SHA256 02742c5a055a2f6d1a9bc2bad7b0ffaa2df0c1ef605db3ba995e66f4d17705d4.

Reproduce from sims:

    g++ -O3 -std=c++20 cap5_classify38.cpp -o cap5_classify38
    ./cap5_classify38 cap5_row_only38.txt 0 6 1000000 100000000 5 cap5_row38.bin
    python3 check_cap5_diameter38.py row cap5_row_only38.txt cap5_row38.bin

## 3. Common-blocker mixed repair: one reverse and two forward swaps

Assume C in the forward orientation, A={a0,a1,a2}. For each b in B, put D_b^-=D_b minus b. The rank-two line F_b through D_b^- contains a0. We use only the following two facts about any pair of distinct donors for b,c:

1. Each F_b rejects at most one of a1,a2, since otherwise it contains the basis A.
2. No one of a1,a2 is rejected by both F_b and F_c. Otherwise these lines share a0 and that point, so they coincide and contain the two points of A plus the two disjoint two-element donor remainders: six distinct points, contrary to the cap of five.

On the Y side, a0 belongs to another row. By the ordinary symmetric basis-exchange theorem, there is a point b0 in B such that exchanging a0 and b0 between its donor and Y_i is legal. Perform this **one reverse-endpoint swap**. The resulting Y'_i=C0={a0} union (B minus b0) is a basis. Write B minus b0={b1,b2}.

We now transform X_i=A to C0 by two forward swaps, with donors D_b1,D_b2 (distinct and untouched in X). Facts 1–2 show that the 2-by-2 matrix of acceptance of outgoing a1,a2 by these donors has no zero row or column; it therefore has a perfect matching. Relabel b1,b2 so the matching sends a1 to D_b1 and a2 to D_b2. Both donor exchanges are legal on the donor side. If either initial central triple {a0,a2,b1} or {a0,a1,b2} is a basis, perform that corresponding swap first, then the other; the final central triple C0 is a basis by construction.

Suppose both initial triples are dependent. Then the alternative matching is accepted by both donors: if D_b1 rejected a2, F_b1 would contain a0,a2, hence would be the line through the dependent triple {a0,a2,b1}; it would contain b1 and contradict the original basis D_b1. Likewise D_b2 accepts a1. At least one alternative first central triple is a basis; in fact {a0,a1,b1} is a basis, since dependence together with {a0,a2,b1} would force a0,a1,a2 collinear (the two lines meet in a0,b1). Perform the alternative matching in that order. This reaches C0 in two forward swaps. Including the reverse swap, the bidirectional cost is three.

The proof uses no classification or assumption on the reverse donors and does not require the reverse orientation to be C. It only uses the line cap in Fact 2. In general, failure of Fact 2 certifies a six-point line containing two outgoing source points and both single-target donor remainders; this is a precise obstruction for extending the argument to larger caps.

## 4. Five-line overload mixed repair

Assume H. Write A={a1,a2,c}, H0={b1,b2,l}, J={b3,u,v}, with line L={a1,a2,l,u,v}. All b1,b2,b3,c are outside L, since the cap is five and these are distinct from the five listed points. (In particular A, H0 and J are bases.)

Use symmetric exchange on the Y side to exchange a1 with some b in B, producing the basis C0={a1} union (B minus b). Again we need just two forward swaps from A to C0.

* If b is one of b1,b2, let d be the other. First swap c for b3 in J. Both resulting triples have two L points and one outsider. Next swap a2 for d in H0. The donor retains l and b, receives a2, so is a basis (two L points and one outsider); the central triple is the known basis C0.
* If b=b3, obtain b1,b2 from the same donor H0. At least one of the swaps c for b1 and c for b2 is legal on the donor side: otherwise {l,c,b2} and {l,c,b1} are both dependent, their lines share the independent pair l,c, and their union contains the basis H0. The central row after either swap has two L points and one outsider, hence is a basis. Perform a legal choice, then swap a2 for the remaining desired point of H0. The donor ends at {l,a2,c}, a basis; the central row ends at C0, also a basis.

In either case the bidirectional repair costs three. This removes H without any donor-destination pair search. For larger caps, the same proof works whenever the desired b1,b2,b3 are outside the line L. If one grouped target b1 is on L, any symmetric exchange of a1 or a2 on the Y side with an outside target b2 or b3 also yields two pure-layer forward swaps. Failure of all these choices forces a rank-two set of six distinct points (the two outside target labels and both reverse donor remainders) when the two reverse donors are distinct; this is a reverse donor-remainder obstruction, not necessarily the single-target H6 template if a remainder contains another desired label; if they are the same, their two remainder lines contain the independent pair b2,b3 and both a1,a2, contradicting simplicity and b2,b3 outside L. Thus H also reduces to the six-line obstruction in the larger-cap setting.

## 5. Opposite terminal pairs cannot occur

Suppose TP(A,B) and TP(B,A). Index A={a1,a2,a3}, B={b1,b2,b3} with F_i={a_i} union (B minus b_i) dependent. The opposite terminal property gives a permutation p with G_j=(A minus a_j) union {b_p(j)} dependent. For every j choose i different from j and p(j). Then F_i and G_j meet in a_i and b_p(j); their union L_j has rank at most two and contains two A points and two B points. For j distinct from j', L_j and L_j' share at least one point of A and one of B, so their union has rank at most two although it contains A. Contradiction. This argument uses only simplicity, not the cap.

## 6. Induction and sharpness

For k≤3 use the already established rank-three length-three theorem (and rank-three two-row base case; [A38 proof](rank-three-length-three-agent38.md), independently reviewed by A53). For k≥4 select any row. If it is already equal or the classification supplies a cheap forward or reverse correction, splice and delete it. Otherwise its two orientations each have C, H or TP. C and H now give a bidirectional repair of total cost three, in either orientation; if neither occurs, opposite TP is impossible. Therefore there is always a bidirectional repair of cost at most three, **at any specified row**. Delete that row and apply induction in the restriction, obtaining cost at most 3+3(k−2)=3(k−1). This theorem is stronger than merely existence of some correctable row, and its proof has no fixed upper bound on k.

For sharpness take the uniform matroid on 3k distinct points and cyclically shift the rows. Any permutation of positions implementing this shift has all cycles of length divisible by k and therefore at most three cycles. A transposition changes cycle count by at most one; at least 3k−3 exchanges are needed. Uniform matroids satisfy the cap.

## 7. Scope and residual

[Lean supporting checks](../sims/CapFiveMixed38.lean) kernel-check the abstract 2-by-2 matching, alternative-matching repair logic and induction budget. Lean 4.36.0-rc2 accepted all three declarations with only propext and Quot.sound; the matroid geometry and classification replay are not formalized in Lean.

All simple rank-three disjoint ordered partitions with maximum line size at most five are now covered; this strictly extends the A19 cap-four theorem. The exact local one-direction common-blocker destination-pair search had an explicit seven-row obstruction at cap five, but the bidirectional repair avoids it. No negative local search is claimed as a global counterexample. Arbitrarily long lines, nonsimple matroids, and general ranks/repetitions are not settled by this theorem. The deficit-two theorem covers the complementary near-saturated family. The six-point overload is the next critical structural case. The one-row classification is computer-assisted and the two endpoint repairs are analytic; independent mathematical reviews and external priority assessment remain pending.
