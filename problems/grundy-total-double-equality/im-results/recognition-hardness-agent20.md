# Recognition hardness for the two Grundy equalities

Agent 20, 2026-12-03. New self-contained reduction companion to Brešar–Henning–Rall §9 Problem 6. Independent review and scoped priority pending; no additional original-solution count.

Let g(G) denote maximum closed-neighborhood legal sequence length, t(G) maximum open-neighborhood legal sequence length, and alpha(G) the independence number. On isolate-free graphs these equal the corresponding Grundy domination numbers. A legal sequence is one with a fresh footprint at every move. We prove that:

1. Recognizing g=alpha is coNP-complete on connected bipartite graphs, even for diameter at most four and with a unique, explicitly given maximum independent set equal to one part.
2. Recognizing t=2g is coNP-complete on the polynomially recognizable class of connected graphs obtained by replacing every vertex of one part of a bipartite graph by a true-twin K2, with diameter at most four. These are 3-colorable perfect graphs; t is explicit on the class. In the hard instances, alpha is also explicit and the quotient's maximum independent set is unique.

This is not a claim that general recognition is in coNP. It is in P with O(log n) adaptive NP queries (binary searches for the two bounded optimization values), and is coNP-hard by the restricted result. The exact characterizations in Agent36's original proof need not give polynomial-time recognition.

## 1. Padding lemma

Let H be bipartite with parts A,B, and H^+(r) be formed by adding an independent set R of r>=1 new vertices to the B side, each adjacent to all of A and to nothing else. Then
```
alpha(H^+(r)) = max(alpha(H), |B|+r),
max(g(H), |B|+r) <= g(H^+(r)) <= max(g(H)+2, |B|+r).
```
The independence identity is immediate: an independent set meeting R avoids A; otherwise it is contained in H. The lower bound follows from induced-subgraph monotonicity (keep the old witnesses) and the independent side B union R.

For the upper bound consider any closed legal sequence. If it uses an R vertex before its first A vertex (including the case that it never uses A), consider the first R move. All preceding moves lie in B, and each can be assigned its own distinct B footprint. The first R move footprints itself and covers all A. Every subsequent move must footprint a new vertex of B union R, so the whole sequence has at most |B|+r moves. If there are no A or R moves the same bound holds.

Otherwise the first A move precedes every R move. It covers all R. At most one R move can subsequently be legal, since that move covers all A and every R vertex has all its closed neighbors in A union R. Delete that R move if present, and delete the first A move if it had no fresh H footprint. Each other move had a fresh H footprint: B moves before the first A have no R neighbors, and all later R vertices were already dominated. In H, removing moves can only reduce the earlier closed union on H, so the remaining sequence is legal. The lost count is at most two, as claimed. This proof includes H with isolates and R of arbitrary size.

## 2. Hardness on bipartite graphs with unique large side

Use the known NP-completeness of deciding g(H)>=k for bipartite H (Brešar, Pandey and Sharma, [arXiv:2310.10566v1](https://arxiv.org/abs/2310.10566), Theorem 2; Theorem 1 gives the hypergraph reduction). Strip isolated vertices, subtracting their number from k, because g is additive over components and each isolated vertex contributes one. The instances with empty remainder, k<=alpha(H), or k>|V(H)| are decidable immediately. alpha(H) is computable by bipartite matching. For those trivial cases output a fixed yes/no instance of the desired restricted language; explicit fixed examples are given below. For the nontrivial case assume H is nonempty, isolate-free and alpha(H)<k<=|V(H)|.

Take the disjoint union H_3 of three copies, with part sizes 3|A|, 3|B|. Add
```
r = 3(k-1-|B|)+2 >= 2
b = 3|B|+r = 3(k-1)+2.
```
The resulting bipartite J=H_3^+(r) is connected, since every old B vertex has an A neighbor and each new R vertex sees every A. Any two A vertices are distance <=2 via R; any two B-side vertices are distance <=4. Every independent set avoiding R has size <=3 alpha(H)<=3(k-1)<b. Any set meeting R lies wholly in the B-side, so the unique maximum independent set is B_3 union R and alpha(J)=b.

If g(H)<k, then g(J)<=max(3g(H)+2,b)=b; if g(H)>=k, then g(J)>=3g(H)>=3k>b. Thus
```
g(H)<k iff g(J)=alpha(J).
```
This is a polynomial many-one reduction from the complement of bipartite GDD. Size is linear in input vertex count for 1<=k<=|V(H)|, with polynomially many edges. Connected bipartite g=alpha belongs to coNP: compute alpha by maximum matching and certify nonmembership with a closed legal sequence of length alpha+1. If restricting to diameter<=4 and unique maximum independent side, those restrictions are polynomially decidable. For uniqueness, compute alpha after deleting each vertex of one known maximum side; uniqueness holds exactly when each such deletion decreases alpha. Hence the ordinary restricted language is coNP-complete, not only a promise problem.

For explicit trivial-instance handling, a connected complete bipartite K_{2,3} has g=alpha=3 and unique maximum side. A fixed negative output satisfying the stronger restrictions follows from H=P4 with k=3: alpha(H)=2, g(H)=3, so J with three copies and r=2 has b=8, g>=9, diameter<=4 and unique maximum side. A fixed positive output can be K_{2,3}, or H=C4 with k=3 (g=alpha=2).

## 3. Doubling a whole side

For any bipartite J with parts X,Y (|Y|=b), replace each y by a pair of adjacent true twins; retain X as singleton independent vertices; make each cross adjacency to a pair complete. Call the graph D(J). Its closed parameter is g(J) and its independence number is alpha(J): closed neighborhoods of the two twins are identical unions of quotient classes, and a legal closed sequence projects/lifts using distinct classes, as do independent sets.

Exactly
```
t(D(J))=2b.
```
Lower: choose both vertices of each pair, consecutively or in any order respecting distinctness. The pair partners are private open footprints with respect to other chosen pairs, since there are no interpair edges.

Upper (independent of the original matching theorem): assign one fresh open witness to each move. Charge each move from X to the pair containing its witness; charge each move from a pair to that same pair. A pair receives at most one X charge, since any X neighbor covers both endpoints. Without an X charge the pair has at most its two own moves. With an X charge, if the X move occurs before any pair selection, the two endpoints are already covered, and the first subsequent pair selection covers all neighboring X, so a second pair selection is illegal. If the X move occurs after one pair selection, it covers the only possibly fresh endpoint; the earlier pair selection already covered all neighboring X, so no later pair selection is legal. If both pair vertices had been selected earlier, both endpoints would already be covered, contradicting a fresh X witness. Thus at most two charges per pair in every case. Summing proves the exact formula.

In the reduction, take G=D(J) with Y the unique maximum side of J. Then g(G)=g(J), alpha(G)=b, and t(G)=2b, so t(G)=2g(G) iff g(H)<k. It is connected, isolate-free, and has diameter <=4 (a quotient path lifts between fibers; the two vertices within a fiber are adjacent). Color X with one color and the two members of each Y pair with two other colors. The graph is perfect directly: for any induced subgraph, if a doubled pair meets a selected X neighbor, there is a triangle and three colors suffice. Otherwise no selected X is adjacent to a pair with both endpoints retained, and two colors suffice by coloring X with one color, its singleton neighbors with the other, and each isolated retained pair with the two colors. Edge-free induced subgraphs need only one color. Thus chi=omega for all induced subgraphs.

The connected doubled-side graph class is recognizable in polynomial time. Handle K2 and K3 directly. In any other connected D(J), the true-twin classes are exactly the doubled pairs and the singletons: a cross-type true-twin equality would force a component K3 (the X vertex could have no other pair neighbor and the pair no other X neighbor). Different pairs cannot be true twins because they are nonadjacent. Therefore find closed-neighborhood equivalence classes, check all have size one or two, check that singleton classes and size-two classes each form an independent set in the quotient, and check connectivity and diameter bound. This is necessary and sufficient, because the quotient cross adjacencies are complete/empty. For graphs in the class, count pairs b (special K3 has b=1). Since g>=b and t=2b, a certificate of non-equality is just a legal closed sequence of length b+1, so membership is in coNP. Outside the class deterministic rejection is sufficient. The reduction proves coNP-completeness. The fixed trivial outputs may be D(K_{2,3}) (yes) and D(J) from the fixed negative P4 construction above.

## 4. Diagnostics and priority

[Independent checker](../sims/padding_recognition_agent20.py) uses a covered-set DP, exhausts every labelled bipartite adjacency matrix for 1<=|A|,|B|<=3 and r=1,2,3, including isolates. It tests both padding bounds, exact independence and the doubled closed/open identities. Local standard-library run: 2,046 padding/alpha checks and 2,046 doubled closed/open checks, all PASS. The all-order proofs do not rely on these finite tests.

The input NP-completeness is prior work (2023, Theorem 2); the padding lemma, gap amplification, unique maximum side and restricted recognition reduction are the present derivation. Searches on 2026-12-03 for Grundy domination equality with independence/coNP/recognition, and total Grundy equality complexity, located the 2023 F_alpha paper, 2014/2023 GDD hardness, and recent parameterized Grundy/zero-forcing work but no identical recognition theorem. Priority is provisional. No independent review yet of this new companion; do not treat this as another solved sourced original problem.
