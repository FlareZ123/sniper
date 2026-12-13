# Reconstruction from the degree-two leaf-shell deck: connector-only theorem and exact finite extension

Agent 102, 2026-12-13. Companion to [A27's reduced-deck conjecture](two-leaf-shell-deck-agent27.md), not a new original-problem count. The full reduced-deck conjecture is now proved by the unified [all-order inverse](full-shell-agent102.md); this manuscript preserves the earlier analytic connector case and finite census. The result below has an all-order proof, not an extrapolation from finite search.

## Theorem

Let G be a connected subcubic geodetic cactus of cycle rank two with exactly two true graph leaves. Its two odd cyclic blocks have lengths p=2h+1 and q=2k+1, joined by a connector path of length d>=1. Let Lambda_2 be the multiset of the sorted depths of nonroot leaves in the bearing tree, over all graph-degree-two roots, as in A27. Then:

1. Lambda_2 recognizes exactly whether every off-core attachment is at an interior vertex of the connector.
2. Within that recognized subclass, Lambda_2 determines G up to isomorphism, at every order (including two triangular blocks).

There are exactly two attachment shapes: two paths at distinct core sites, or one Y with positive stem and two positive arms. We use A27's structural classification. The handshake identity gives four degree-three vertices and N=n-6 degree-two vertices. In particular n is deck-determined.

## 1. Exact shell formula and recognition

A root x has a unique entry vertex into each cycle: x itself when on the cycle, otherwise its gate into that cycle. In an odd cycle of length 2h+1, numbering from the entry vertex, the unique edge missing from the bearing tree is between h and h+1. Both endpoints are at distance dist(x,entry)+h from x. Each endpoint contributes one bearing-tree leaf iff it has graph degree two; a degree-three endpoint instead retains its outward edge and is unary. Thus every shell consists of the two true-leaf distances plus up to two copies of each cycle's far-edge depth. This remains true for roots along pendant paths and Y arms.

Define the deck-observable deficit D=sum_{lambda in Lambda_2}(6-|lambda|). For one cycle of length p, mark its degree-three vertices: the connector port and its t attachment sites, 0<=t<=2. Let e be the number of attachment sites at cyclic distance h from the port, and f in {0,1} indicate whether the two attachment sites exist and are at cyclic distance h. For every mark m let o_m be the number of degree-two roots outside that cycle whose unique entry into the cycle is m. In particular write o=o_port, the count entering through the connector port, not the total number outside the cycle.

For any given mark, exactly two cycle-root positions have that mark on their omitted edge; these are precisely the two vertices at distance h from the mark. On restricting to degree-two roots, we must subtract the incidence with other marks. The graph of cyclic-distance-h pairs is a cycle (gcd(h,2h+1)=1), so the number of unordered marked pairs is e+f; each subtracts two incidences. A root outside the cycle enters at a mark m (the port or an attachment site) and contributes the degree of m in the induced marked cyclic-distance-h graph. Write J=sum_{m an attachment mark} o_m deg_M(m)>=0. Its exact deficit contribution is therefore

D_p=2+2t-2e-2f+eo+J.

This entry distinction matters for pendant roots on the marked cycle. The C++ exact shell formula already makes it correctly.

For the other cycle use t',e',f',o'. We have t+t'<=2, e<=t, f<=1 and f=0 if t<2. If e=2 and f=1 then p=3: the two sites opposite the port are adjacent in the original cycle, so distance h between them requires h=1. Also o>=q-1-t' and o'>=p-1-t, from the degree-two vertices of the other cycle. Apply the scalar implication first to the two lower bounds obtained by dropping J,J'>=0; the port counts still satisfy the stated lower bounds because every degree-two vertex of the other cycle enters through the port. The possible cases e,e' in {0,1,2} with sum<=2 give D>=4, with equality iff t+t'=0 (when there are no attachment marks, both J,J' vanish). The complete arithmetic implication, with all nine e,e' branches (including impossible ones), is kernel-checked in ConnectorShell102.defect_recognizes_connector. For transparency, if exactly one mark is added to a cycle its lower bound without J is 4 when e=0 and 2+o when e=1; if two are added to the same cycle its lower bound is at least 4 (when e=0, or when e=1 and o>=2, or when e=2 and o>=2, including p=3). If one is added to each cycle, each contribution is at least 3. Consequently D=4 precisely for connector-only attachments, and no graph with an attachment on a cycle can share such a deck.

## 2. Recover the cycle lengths and connector

Assume D=4. In each cycle the only mark is its port. The only four deficient rows are the two antipodal degree-two roots of each cycle; each has length five, and the two rows from the same cycle agree. Every other row has length six.

Write H=h+k+d. At either antipodal root of cycle A the row is the unordered multiset {h,H,H,h+A_1,h+A_2}, where A_1,A_2 are the distances from the A port to the two true leaves. At B it is {k,H,H,k+B_1,k+B_2}. Every true leaf is strictly farther from the respective antipodal root than its own radius. Hence the minimum of each five-row is its cycle radius. Divide the four-row multiset by two (preserving multiplicities); the minima recover h,k and the two antipodal row types R_A,R_B, up to swapping cycles. A swap with equal radii is just reversing the connector.

H is repeated in both R_A,R_B. If exactly one value is repeated in both, it is H. Otherwise there are two distinct common repeated values H,L: the two true distances coincide in both rows and both give L. For two distinct pendant path sites u,v this would imply u+a=v+b and d-u+a=d-v+b, hence u=v, impossible. Thus this ambiguity can occur only in a Y with equal arm length a, stem s, and site u satisfying h+u=k+d-u=H/2. Then L=H/2+s+a.

Put K=n-h-k-1=H+s+2a. In the equal-arm case the number of length-six rows having at least one entry with odd multiplicity is exactly 2(a-1). Indeed on all non-arm roots the true distances agree, and all four fake depths in length-six rows occur as pairs. An interior arm root at distance z>0 from the fork has distinct true depths a-z,a+z, hence exactly two odd-multiplicity entries even if a true depth coincides with a fake depth. The only degree-two arm roots are the a-1 interior vertices of each arm. This count recovers a. On the other hand, the possible interchange of H,L would replace a=K-H/2-L by a'=K-L/2-H. Equal a forces H=L, contradicting distinctness. This resolves the only ambiguity without assuming a generic depth ordering.

Thus H and d=H-h-k are determined. Remove the singleton own radius and the two H entries from each five-row and subtract its own radius from the remaining pair: the resulting unordered multisets are the port distances {A_1,A_2},{B_1,B_2}.

## 3. Recover both attachment shapes

Let E=n-(2h+2k+d+1) be the number of off-core vertices. In the two-path case E=a+b, and the sum T=A_1+A_2+B_1+B_2 is 2d+2E. In the Y case E=s+a+b and T=2d+2E+2s. Therefore s=(T-2d-2E)/2 distinguishes the two shapes and recovers the positive Y stem length (s=0 for two paths).

For Y, pair the shorter A-distance with the shorter B-distance and the longer with the longer, since both differences equal the arm-length difference. Each same-leaf pair (A,B) gives the common site u=(d+A-B)/2 and its arm length a=(A+B-d)/2-s. This uniquely determines the Y, including equal arms.

For two paths, a same-leaf pairing gives a site u=(d+A-B)/2 and length a=(A+B-d)/2. There are at most two pairings of the two A-distances and two B-distances. If either pair has equal entries these give the same unlabelled attachment configuration. Otherwise let Delta_A,Delta_B be their positive within-port differences. The two pairings give distinct site separations, |Delta_A-Delta_B|/2 versus (Delta_A+Delta_B)/2.

It remains to recover that separation. When E=2 both lengths are one and the unordered A-distances alone give both sites, so no ambiguity. When E>=3, at least one true leaf has a graph-degree-two neighbor. On every length-six row the two true depths are detected by the two odd-multiplicity values, or are equal when there are none. Thus their absolute difference is deck-determined. On the four length-five rows it is obtained by the already recovered port-distance pairs. Let M be the maximum of these absolute differences over all rows. The unique path between the true leaves has length ell=E+|u-v| and lies wholly in the connector and its attachments. Every other root has a unique gate to this path (the cycles attach at ports), and the difference of true-leaf distances equals the signed difference at that gate. Every nonleaf root or its gate lies at least one edge from each end. Hence the absolute difference is at most ell-2. At the degree-two neighbor of a leaf it equals ell-2. Therefore ell=M+2, and |u-v|=M+2-E chooses the unique pairing. This concludes reconstruction.

The proof is analytic at the graph interface. [ConnectorShell102.lean](../sims/ConnectorShell102.lean) checks six scalar implications using Lean 4.36.0-rc2; printed dependencies are only propext, Classical.choice and Quot.sound, or subsets. It is not a full formalization of graph reconstruction.

## 4. Historical exact finite census

[Independent accelerated enumeration](../sims/rank2_two_leaf_shell_agent102.cpp) uses the shell formula from Section 1 with exact core distances, without forming a BFS tree for every candidate root. It enumerates p<=q odd (at least one >=5), d>=1, and all two-path or Y positive lengths summing to the specified order. Canonicalization uses the two independent cycle reflections, optional cycle swap when lengths agree, connector reversal under that swap, unordered path sites with their associated lengths, and unordered Y arms. These transformations are precisely the core automorphisms; an isomorphism must preserve the cyclic core and its attachment forest. Consequently every isomorphism type in A27's nonblock class is represented once.

Rows are encoded injectively by their sorted positive depths in base 128, for n<=127. The multiset fingerprint consists of two deterministic modular sums of 64-bit functions of these exact row codes. Equal decks necessarily have identical fingerprints; distinct fingerprints rigorously exclude equality, regardless of possible hash collisions. If fingerprints coincide, the code checks the full sorted exact rows against every previous descriptor with that fingerprint. No probabilistic collision assumption enters the negative search. As a regression independent of the closed formula, the program constructs the graph and literal BFS bearing trees for every canonical candidate through order 16 and every 10007th candidate thereafter, and checks exact deck equality.

Compile and reproduce:
    g++ -O3 -std=c++17 rank2_two_leaf_shell_agent102.cpp -o shell
    ./shell 10 47

Observed result on 2026-12-13: 28,527,367 canonical graphs across n=10,...,47, including 28,441,501 new graphs at n=24,...,47; zero equal fingerprints, hence zero equal decks. 5,700 independent literal BFS comparisons passed. Counts at n=23,24,30,40,47 respectively: 27,814; 38,554; 198,510; 1,471,332; 4,352,457. This extends A27's n<=23 evidence. It does not prove injectivity for arbitrary cycle-attachment graphs at orders >=48.

## Scope and subsequent resolution

The connector-only class is resolved analytically. The subsequent [short-row](length-three-shell-agent102.md) and [zero-six](zero-six-shell-agent102.md) results reduced the problem to D>4,m_3=0,m_6>0. The [complete all-order inverse](full-shell-agent102.md) now resolves every regime, even both triangles, via 40 canonical templates and 820 unbounded QF_LIA checks, without the finite census. Independent review pending; no new original count.
