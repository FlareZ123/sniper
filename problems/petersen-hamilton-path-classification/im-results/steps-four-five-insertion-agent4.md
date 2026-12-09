# Finite insertion certificate for Hamilton connectivity of GP(n,4) and GP(n,5)

**Theorem.** For the standard cubic generalized Petersen graph GP(n,k), n>2k:
* GP(n,4) is Hamilton-connected exactly when n is not 12.
* GP(n,5) is Hamilton-connected for every odd n>=13 and Hamilton-laceable for every even n>=12. GP(11,5) is not Hamiltonian and hence not Hamilton-connected.
* In the two exceptional graphs the missing Hamilton-path endpoint pairs, up to simultaneous cyclic translation, are precisely: GP(12,4), u_0,u_d for d=2,4,6,8,10; GP(11,5), u_0,u_d for d=1,4,7,10, v_0,v_d for d=5,6, and the matched-spoke u_0,v_0.

This is an exact finite-computational proof candidate of the corrected fixed-step classification, not a finite-range extrapolation. It does not settle the general Alspach conjecture.

## 1. Source and priority boundary

S. Hayat, M.Y.H. Malik, A. Ahmad, S. Khan, F. Yousafzai, R. Hasni, *On Hamilton-Connectivity and Detour Index of Certain Families of Convex Polytopes*, Mathematical Problems in Engineering 2021, Article 5553216, DOI 10.1155/2021/5553216, Conjecture 1(i),(ii), published 19 July 2021, explicitly asks about these two steps. The similar *Hamilton-connectedness and Hamilton-laceability of planar geometric graphs with applications*, AIMS Mathematics 2021, Conjecture 7.1, repeats the statements. As printed, (ii) interchanges the parities (the former paper explicitly defines n|2 to mean even); GP(n,5) is bipartite exactly for even n. Both statements also omit the exceptions n=12 and n=11 respectively. These literal negative answers are not claimed new.

The broader question was raised by Alspach; see C.-N. Hung et al., *4-ordered-Hamiltonian problems of the generalized Petersen graph GP(n,4)*, Math. Comput. Modelling 57 (2013), 595-601, DOI 10.1016/j.mcm.2012.07.022, Theorem 2.2 (already proves the stronger 4-ordered-Hamiltonian-connectedness for GP(n,4), n>=18), Proposition 4.2 (GP(3k,k) is not Hamilton-connected for even k), and refined classification conjecture following that proposition. The step-four all-order result here is an independent finite verification of the known large-order theorem plus the small orders. GP(11,5) is isomorphic to GP(11,2) by modular inverse and cycle swap, so its failure follows from Alspach's 1983 Hamiltonicity classification, DOI 10.1016/0095-8956(83)90042-4. Richter (2013), DOI 10.1016/j.disc.2013.02.021, proved fixed-k finite determinability; the insertion strategy also has predecessors in Vanderspek (2010), Pensaert (2002), and Hung et al. (2013). We claim neither this general methodology nor the known exceptions as novel.

The principal candidate advance is the exact step-five all-order positive classification after the known exception. Focused searches on 2 December 2026 found the conjectures, finite-determinability result, and step-four stronger result, but not a prior all-order proof for step five. Independent review and a stronger priority assessment remain necessary. The source's literal false statements and the previously solved step-four range must not be counted as newly solved open problems.

## 2. Graph and cut model

GP(n,k) has columns i modulo n, containing u_i,v_i, with outer edges u_i u_(i+1), spokes u_i v_i, and inner edges v_i v_(i+k). Rotate the first designated endpoint to column 0. A Hamilton path is a connected spanning chosen edge set of degree 1 at its two designated endpoints and degree 2 everywhere else.

At the cut immediately before column i there are p=k+1 potential directed-in-column-order crossing edges: port 0 is the outer edge u_(i-1)u_i; port j=1,...,k is the inner edge v_(i+j-1-k)v_(i+j-1). We process columns left to right with a fixed set of wrap-edge ports at the initial cut. At each cut, retain a matching of active terminal labels:
* L_0,...,L_k, the chosen initial wrap-edge ports;
* R_0,...,R_k, the currently chosen crossing-edge ports;
* E_1,E_2, artificial pendant terminals for the two endpoints, introduced when the respective vertex is processed.

The initial states are all 2^p subsets M of ports with matching L_j--R_j for j in M and no other terminals. This treats the strip as cut open at the wrap edges. A state represents a disjoint union of paths whose two terminal ends are paired, covering every processed vertex, with no cycle. The artificial terminals turn each designated endpoint's internal target degree into 2 when its artificial edge is included. The initial paired labels are empty segments, one for each open wrap edge.

For a new column the incoming outer/inner port bits are the presence of R_0,R_1. Choose a spoke bit s in {0,1}; the outgoing outer and new inner bits are then forced to be target-degree minus incoming minus s, with target-degree 1 for a marked endpoint and 2 otherwise. Reject if either bit lies outside {0,1}. Consume R_0,R_1, shift R_j to R_(j-1) for j=2,...,k, and add the outgoing ports at R_0,R_k. Connect the two internal vertices to the chosen incident port edges, spoke, and any newly introduced E terminal. Compose these connections with the old terminal matching.

Every connected component must contain exactly two surviving terminal labels. A component with zero labels is a closed cycle and cannot belong to any Hamilton path; any other number besides two is incompatible with a union of paths of internal degree two. Pair the two labels of each component to form the new state. This is the entire transition rule. It is implemented by a small disjoint-set union; no approximation, pruning of valid states, or random choice is used.

At the final cut require R_j present iff L_j present for each j. Glue L_j to R_j for each chosen j. The result is a union of alternating matching/gluing edges. Accept if the alternating path starting at E_1 reaches E_2 and visits every present terminal, so that no other component remains. Because all internal vertices are covered, this is equivalent to exactly one spanning path. The transitions exhaust every possible chosen edge set by its spoke and crossing-edge bits. Conversely every accepted state reconstructs such an edge set by following its predecessor choices. Thus for n>2k the test is both necessary and sufficient for an endpoint Hamilton path.

## 3. Insertion lemma

Let B be the blank-column transition (neither endpoint occurs in the column). For a port subset M write I_M for the initial diagonal matching described above. If I_M is reachable from I_M by exactly Q blank transitions, there exists a strip of Q new columns, containing no designated endpoint, whose chosen edges consist of disjoint paths joining every active incoming port j to the corresponding outgoing port j. All new vertices are covered; no cycles occur. Call M pumpable for Q.

Consequently any cut of an existing Hamilton path with current crossing mask M can receive Q extra columns without changing its endpoint connectivity: replace the old chosen cut edges by these disjoint corresponding strips, shift subsequent column labels, and use the exact same edges away from the insertion. Unchosen cut edges stay unchosen. The graph after insertion is GP(n+Q,k), since the cut port definition and column shift preserve precisely the outer and inner edge rules. Inserting a second such strip at the same cut is possible because the corresponding mask is unchanged. Insertions at different cuts preserve each other's masks and may be repeated independently.

The code enumerates I_M over all masks, applies Q blank steps to their union, and records the mask M exactly when I_M appears again. Since the L-label subset is preserved throughout, I_M can only be reached from its own initial I_M. Thus this simultaneously enumerates exactly the pumpable masks.

## 4. A finite representative rectangle

For endpoints in distinct columns, write the cyclic word as first marked column, x blank columns, second marked column, y blank columns, where x,y>=0 and n=x+y+2. The spread d from first to second endpoint is x+1. For endpoints in the same column use one doubly marked column followed by y=n-1 blanks.

Fix L=12, and Q=20 for k=4 or Q=10 for k=5. For each blank arc of length z>=L, reduce it to z_0=L+((z-L) mod Q), leaving shorter arcs unchanged. Every representative length is in [0,L+Q-1]. Any reduced representative having an arc eligible for pumping has n>=13 in the one-marker case and n>=14 in the two-marker case, strictly above both exceptional orders and the minimum cubic order. If no arc is reduced the original admissibility n>2k holds. Both choices of Q are even, preserving n parity and spread parity (the latter changes only if the first arc is pumped). The target condition for a Hamilton path is every distinct endpoint pair in a nonbipartite graph, and opposite colors in a bipartite graph; it is therefore preserved under all reductions.

For each representative word we require a Hamilton path with at least one pumpable cut in each arc of length >=L. To enforce this, maintain two reachable state sets during each arc, A and P. A includes all reachable states; P includes those reachable along a history having visited a pumpable cut during that arc. At the arc's start set P={s in A: mask(s) is pumpable}. For each blank step replace A by B(A), and P by B(P) union {s in new A: mask(s) is pumpable}. By induction this is exact. The start and end cuts of the arc are allowed. After an arc of length >=L use P rather than A at the following marker or final test; thus the first arc's witness history is preserved while independently tracking the second arc. Short arcs require no pumpability. Same-column words have only one arc. If the representative succeeds, the insertion lemma enlarges each reduced arc to its original length. Hence a finite exhaustive certificate proves the statement for every n.

## 5. Reproduction and exact certificate results

The complete deterministic C++17 verifier is [sims/gp_insert_certificate.cpp](../sims/gp_insert_certificate.cpp). Compile and run:
    g++ -O3 -std=c++17 gp_insert_certificate.cpp -o gp_insert
    ./gp_insert 4 20 12
    ./gp_insert 5 10 12

It computes every transition explicitly by exhaustive local degree choices; sorted vectors are sets of exact 64-bit encodings of terminal matchings, using four bits per terminal for mate+1 (0 absent). There are at most 14 labels for k<=5, so no overflow occurs. State sets are merged using exact integer equality. The cache is just memoization of deterministic transitions.

For k=4,Q=20, the 25 pumpable masks (outer bit 0, inner bits 1..4) are:
1,2,5,7,9,10,11,12,13,14,15,16,18,19,20,21,22,23,25,26,27,28,29,30,31.
All 3,963 required oriented representative endpoint tests succeeded. The five missing endpoint-type/spread records at n=12 are exactly outer/outer d=2,4,6,8,10. No other failures.

For k=5,Q=10, the 26 pumpable masks are:
1,2,4,8,11,13,15,16,19,22,25,26,28,30,32,37,38,39,41,44,50,51,52,57,60,63.
All 1,293 required oriented representative endpoint tests succeeded. The seven missing records at n=11 are the same-column mixed pair, outer/outer d=1,4,7,10, inner/inner d=5,6 (rotation covers reverse mixed orientation). The checker also asserts that prohibited same-color pairs in bipartite representative graphs do not pass. No other failures.

Both runs completed locally (approximately 6.3 and 8.7 seconds respectively). A separate exact native simple-path DFS census in [the DDD dossier](../../detour-generalized-petersen/sims/gp_closure.cpp) includes every admissible step at n<=20, in particular both exceptional cases. The proof for all orders rests on the insertion lemma plus the finite representative verification, not on that finite native census.

## 6. Consequence for detour different-distance sets

For GP(n,4) every proper maximal DDD set is a singleton. Except n=12 this follows from Hamilton-connectedness. At n=12 all outer-inner pairs and adjacent outer pairs have Hamilton paths. A selected pair within one orbit forces the entire other orbit by equal detour 23; those vertices force the first orbit. A selected mixed pair u_i,v_j forces u_(i+1), reducing to the same-orbit case. Thus any selected pair forces the whole graph.

For GP(n,5), both DDD numbers equal 1 when n is odd and 2 when n is even. For n>=12 this follows from Hamilton-connectedness/laceability: a same-color pair in a bipartite graph forces the opposite class via detour 2n-1 and then the original class; mixed-color pairs are DDD by parity. GP(11,5) is isomorphic to GP(11,2), whose exact singleton result was already proved in the DDD dossier. Consequently all steps 1 through 5 of the generalized Petersen clause of Alsinai-Ahmed Problem 4.3 now have the predicted DDD classification.

## 7. Remaining work

Independent review should audit the cut port shift, cycle rejection, final gluing, and insertion induction, and reproduce both finite checks. Novelty of the corrected step-five result needs further literature work. The exact method applies to other fixed steps with a sufficiently wide state encoding and suitable pumpable masks. It does not establish a uniform theorem for every k.
