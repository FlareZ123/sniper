# Complete planarizing-matching spectra of the mixed and exceptional cubic abelian Haar graphs

Agent 49, 2026-12-14. Author-level theorem with a bounded exact graph-minor certificate. The mixed-family theorem below is independent of the earlier toroidal rotation proof and odd parity theorem. The final synthesis for all Haar graphs uses those earlier results, still awaiting companion review. This is not a new count of either original CEF question.

## 1. Statement

Use the notation of [the girth-six classification](haar-string-classification-agent49.md). For a graph X let

    F_X(x) = sum over matchings M with planar X/M of x^|M|.

In the mixed case normalize the shifts to {0,1,-2} in Z/m, m>=7, and denote their types A,B,C. A matching word records the type incident with each even vertex, or "." if it is unmatched. Then:

* For odd m, no matching planarizes.
* For m=8, the planarizing matchings are exactly AAAAAAAA, CCCCCCCC, and the four cyclic translates of ABBCABBC. Hence F_X=6x^8.
* For even m>=10, the unique planarizing matching is the full A matching. Hence F_X=x^m.

In the positive pure case with c of order three, n=|H|/3 even, nb=tc and n+t=0 mod 3, with no mixed relation, F_X=3x^(2n)(1+x)^n for **all** n>=4. The n>=6 proof was already given in the [girth-four companion](girth-four-haar-matchings-agent49.md) using the earlier pure rotation argument. The previously missing n=4,t=2 case is proved below.

For the exceptional double-long case H=Z/6 x Z/2, b=(1,0), c=(2,1), exactly three matchings planarize, all perfect. They have types ABC repeated by the first coordinate, or either cyclic shift of those types. Thus F_X=3x^12.

Together with the [girth-four spectra](girth-four-haar-matchings-agent49.md), these statements finish the author-level polynomial and exact matching classification for every connected cubic abelian Haar graph. For a graph with disconnected identical Haar components, multiply their polynomials. No matching is counted twice.

## 2. Bounded local reduction of the mixed family

Let M be an inclusion-maximal matching of the cyclic graph, and assume X/M is planar. For any eight consecutive layers, use integer coordinates 0,...,7 after translation. Each layer contains E_i,O_i. All edges E_i O_(i+d), d=0,1,-2, touching the window have the following finite description:

    even source indices -1,...,9;
    odd target indices -2,...,8;
    include the edge iff at least one endpoint index is in 0,...,7.

If m>=10, all indices outside 0,...,7 really refer to exterior vertices. For m=10 there are coincident exterior indices (-1=9 and -2=8 modulo 10), which we initially allow as distinct formal endpoints. This relaxation is harmless, as follows.

The exterior induced graph is connected, because its consecutive layers are joined by A and B edges. After contracting M, contract the image of this exterior graph to a single apex. A vertex of the window matched to an exterior endpoint is thereby also identified with the apex. Delete loops and merge parallel edges. The resulting graph is exactly the finite window quotient formed from the restriction of M to the listed incidences, identifying all exterior vertices. The coincidence of exterior indices when m=10 gives the same quotient: all those endpoints have already been collapsed to one apex. In the formal endpoint model the restriction is still a matching, since splitting exterior labels cannot produce a conflict.

Suppose the central A_4 edge is not in M. Extend the restricted matching in the finite incidence graph to an inclusion-maximal matching N **forbidding A_4**. Any extra contracted edge maps to an edge or loop of the quotient after the exterior collapse. Thus contracting all additional edges of N (omitting loops) still preserves planarity, even if an extra formal matching edge would conflict with an exterior endpoint in the original cyclic graph. This is the reason no assumption of distinct exterior vertices is needed.

Importantly, N cannot alter the matched types on E_2,...,E_6. All possible neighbors of these five even vertices lie inside the window. An even vertex already matched by M keeps its edge. If one is unmatched, maximality of M forces each of its odd neighbors to be matched; every such edge is retained among the window incidences. So no extension can match that even vertex. Therefore the central five-letter word of N is precisely that of M.

### Exact finite window lemma

For the above eight-layer graph, any inclusion-maximal matching with A_4 forbidden whose quotient is planar after identifying exterior vertices has its word on E_2,...,E_6 in the following set P of 19 words:

    A.BCC  ABBC.  ABBCA  ABBCB  ACBCB  ACBCC
    B.C.C  B.CAC  BBC..  BBCA.  BBCAB  BCC.C
    BCCAB  BCCAC  CBBC.  CBBCA  CBBCB  CCBCB  CCBCC

The claim is only a necessary condition; a word in P need not planarize. The exact proof certificate is [haar_spectrum_agent49.cpp](../sims/haar_spectrum_agent49.cpp), whose semantics and full replay are described in Section 5. There are 997 maximal finite matchings with central A forbidden. Of these 105 have a word in P (and are allowed without checking planarity); each of the other 892 has a certified K3,3 or K5 minor in its quotient. No unbounded search or planarity oracle is involved.

### Eliminate all non-A letters on the cycle

Apply the local lemma with any non-A central row. The center of every word in P is B or C, so no "." can occur in the global cyclic word. Delete all words of P containing ".". The three remaining C-centered words are BBCAB, BCCAB, BCCAC. In particular every C must be followed by A.

Among the remaining B-centered words, the only one respecting the condition that every C is followed by A is ABBCA. Thus every B has a B immediately before it and an A two places before it. Apply the same rule to the preceding B: it demands another B immediately before it, contradicting that A. No B occurs. Now none of the allowed C-centered words can occur either, since all contain B. Hence M is the full A matching.

The reasoning applies to cyclic words of any length m>=10. It proves uniqueness of a *maximal* planarizing matching without using any assumption on the parity of m or any prior classification.

## 3. Exclude every proper submatching of the full A matching

Every matching extends to a maximal matching; contracting more disjoint matched edges preserves planarity. Consequently any planarizing matching for m>=10 must be a subset of the full A matching. If it omits A_i, extend it by every other A edge. It suffices to show that this matching is nonplanar.

Take the four-layer window with omitted A at layer 2, using layers 0,1,2,3 after translation. Contract the connected exterior to apex p. In the quotient write v_j for the merged A_j vertex for j=0,1,3; keep E_2,O_2 distinct. These six vertices contain a K3,3 with parts

    {v_0, v_3, O_2} and {v_1, E_2, p}.

The nine adjacencies follow respectively from the edges B_0,C_2,C_0; C_3,B_2,B_3; B_1,A_2,C_4, where an edge touching the exterior has its exterior endpoint identified with p. This is an explicit minor, and all six vertices are distinct. Hence no proper subset planarizes.

The full A quotient is C_m^2 (edges at cyclic distances one and two). For even m it is the standard antiprism graph: draw the even and odd distance-two cycles as two prism boundaries and triangulate each quadrilateral with one diagonal.

For odd m>=11, it is nonplanar. For m>=7 the only triangles are the m consecutive triples; deleting any such triple leaves a connected graph on the remaining consecutive labels. Every such triangle must bound a face in a planar embedding, because its exterior vertices lie on one side of its Jordan curve and it has no chord. There are m+2 faces by Euler, since |E|=2m. Every distance-one edge already lies in two of these triangular faces; every distance-two edge lies in exactly one. The remaining face boundaries must therefore partition the 2-regular graph of distance-two edges into cycles, giving exactly gcd(m,2) remaining faces. (The graph is 2-connected, so face boundaries are simple cycles.) For odd m there is only one, contradicting two remaining faces.

For m=7,9, the finite certificate below excludes all maximal matchings directly. The mixed theorem is thus independent even of the earlier odd-order parity proof.

## 4. The finite positive exceptions

### Mixed m=8

Translation acts on the matching word by cyclic rotation. The exact certificate excludes every maximal matching other than the rotation orbits of AAAAAAAA, CCCCCCCC, ABBCABBC, and excludes each of the 24 single-edge deletions of those representatives. Hence every planarizing matching is one of the six perfect matchings stated, because a proper submatching lies in at least one of the certified nonplanar single-edge deletions.

For positivity, AAAAAAAA gives C_8^2. The CCCCCCCC quotient has cyclic differences 2,3, isomorphic to C_8^2 under multiplication by 3. The ABBCABBC quotient is isomorphic to C_8^2 by the map of even representative labels 0,...,7 to (0,3,1,2,4,7,5,6). Direct substitution into the quotient edge relation verifies these adjacencies. Translation preserves them. All three representatives are genuine perfect matchings.

### Pure n=4,t=2

H is cyclic of order 12: b has order 12, and c=8b since 4b=2c with c of order three. Normalize shifts to 0,1,8. The only maximal matchings not rejected by the certificate are the three translates of ABCABCABCABC. Each is planar by the earlier pure construction (the phase j_i=i mod 3 places A at labels 0 mod 3 and C at labels 2 mod 3, leaving B at labels 1 mod 3). The certificate rejects each single-edge deletion of an A or C edge in the representative perfect matching. Thus a planarizing submatching must contain all four A and four C edges of one of these perfect matchings. Conversely any such submatching, with arbitrary subset of its four B edges, is planar by the earlier phase construction before contracting B. The three classes are disjoint because they have different required A edges. Therefore the polynomial is 3x^8(1+x)^4.

### Exceptional double-long graph

Index H=Z/6 x Z/2 by i=x+6y. The shifts are A:(x,y), B:(x+1,y), C:(x+2,1-y), with first coordinate mod 6. The only non-rejected maximal matching orbit is represented by ABCABCABCABC. Its three translates are the perfect matchings constructed in Section 6 of the earlier Haar classification, where the quotient is explicitly the line graph of a cube. The certificate rejects all 12 one-edge deletions of the representative. Hence the polynomial is 3x^12.

## 5. Exact computation: scope, soundness, and reproduction

The self-contained C++17 program [haar_spectrum_agent49.cpp](../sims/haar_spectrum_agent49.cpp), exact blob e5d910f80d81c5cd383c121f276d8c04aecac7f7, has no external planarity dependency. Run

    g++ -O3 -std=c++17 haar_spectrum_agent49.cpp -o haar_spectrum
    ./haar_spectrum

The complete local replay output is:

| Case | Maximal matchings | Representatives | Permitted | Single deletions | Negative certificates | Total trials | Max trial |
|---|---:|---:|---:|---:|---:|---:|---:|
| window8 | 997 | 997 | 105 | 0 | 892 | 19763 | 1998 |
| mixed7 | 234 | 36 | 0 | 0 | 36 | 47 | 4 |
| mixed8 | 545 | 73 | 3 | 24 | 94 | 169 | 9 |
| mixed9 | 1257 | 145 | 0 | 0 | 145 | 279 | 11 |
| pure12 | 14798 | 1251 | 1 | 8 | 1258 | 7948 | 1976 |
| double12 | 15050 | 1284 | 1 | 12 | 1295 | 12203 | 4554 |

The proof of correctness is short:

1. Each even row chooses no edge or one allowed incident edge. The recursion visits exactly those choices with pairwise distinct odd targets, hence every matching exactly once. At the leaf, an unmatched row may be left unmatched in a maximal matching iff every allowed odd target is already used. This is precisely the test of inclusion-maximality.
2. In the finite cyclic and product-group cases, translation is an actual automorphism preserving shift types. Each orbit has one lexicographically least word, selected by explicit comparison against every translation. No graph equivalence beyond these translations is assumed. The local window has no symmetry reduction.
3. For the quotient, each matched odd vertex receives its even endpoint's label, except that an edge with an exterior endpoint receives the common apex label. The code inserts every original edge that touches the window, or every edge of a finite cyclic/product graph, under this label map. It omits loops and merges parallel edges. Distinct formal matching edges cannot form chains except through the already collapsed exterior; thus this is exactly the intended quotient.
4. Every successful negative certificate is an explicit sequence of edge contractions, each checking that its contracted edge exists. The adjacency bit masks are symmetric simple-graph adjacency lists on at most 25 labels. Contraction deletes loops and merges parallel edges; isolated labels are ignored. A seed merely determines which existing edge to contract next. It is not a statistical test. The program fails (nonzero exit) if no witness is found within the fixed trial budget. A successful witness terminates only upon finding K5 (five nonisolated vertices each adjacent to the other four), or a K3,3 subgraph (three distinct vertices have at least three common neighbors, necessarily distinct from the first three because there are no loops). These are explicit nonplanar minors. Every one of the 3,720 negative cases has such a witness, and no inference relies on a failed search or on an approximate planarity decision.
5. The permitted finite perfect matchings are proved planar explicitly in Section 4. The permitted local words are only necessary candidates, so allowing nonplanar ones cannot invalidate the exclusion. Monotonicity and the certified single-edge deletions cover all nonmaximal finite matchings.

The seed search was chosen for compact certificates, not because of any probabilistic assumption. An independent verifier may instead replay any successful contraction sequence and inspect its terminal minor. For a separate diagnostic, full all-matching enumeration with Boost planarity agreed for mixed m=8,10,12 and both order-12 exceptions: counts 11,068 / 113,232 / 1,160,304 / 1,158,280 / 1,157,484 respectively; positive counts 6 / 1 / 1 / 48 / 3. These diagnostics are not proof dependencies. A separate Lean replay of the small mixed-window and order-eight certificate is in progress; the full finite computation above is an exact C++ graph-minor certificate, not currently claimed kernel-checked.

## 6. Combined classification

For girth six, put m=|H|. Apply the earlier classification and normalize a positive case as in that theorem. The complete polynomial is:

| Type | F_X(x) | Minimum size | Number of perfect planarizing matchings |
|---|---|---:|---:|
| Mixed m=8 | 6x^8 | 8 | 6 |
| Mixed even m>=10 | x^m | m | 1 |
| Pure positive, n=m/3 | 3x^(2n)(1+x)^n | 2n | 3 |
| Exceptional double-long | 3x^12 | 12 | 3 |
| Other girth-six cases | 0 | none | 0 |

The mixed and pure positive cases do not overlap: in a mixed graph the nonzero shift differences are represented by b,2b,3b; one can have order three only at orders 3,6,9, none of which is even and >=7. The exceptional product group is noncyclic and has no pure relation. The only pure positive case omitted from the earlier all-matching argument was n=4,t=2, now covered. The mixed and exceptional finite certificates above are independent of the earlier classification; the final negative classification of all other groups and the unbounded pure necessity still rely on the earlier torus proof.

The new theorem is stronger than deciding stringness: it computes every planarizing matching and its size distribution. It also supplies rigid positive gadgets (the even mixed family has a unique, perfect planarizing matching). Potential applications are reductions for subcubic string recognition and structural studies of non-string induced-minor obstacles. No general complexity classification or external-priority clearance is claimed.
