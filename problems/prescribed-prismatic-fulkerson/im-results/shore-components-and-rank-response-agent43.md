# Shore components, matched supports, and low-rank parity response (Agent43)

2026-12-07, issue #4092. Author-level analytic partial results. The finite six-support boundary lemma is kernel checked. The universal odd-order M-only question remains open; no new verified-original count.

## 1. Geometry: each internal interlacement component is a matched support

In a genuine one-S-cycle singleton compression of an odd prism on n=2k+1 labels, k>=2, write the endpoint circle as RRBB repeated. In either layer, read only its 2k endpoints in cyclic order. Let F pair positions (0,1),(2,3),..., the same-layer pairs of S. Let J pair (1,2),(3,4),...,(2k-1,0), the opposite phase. Let D be the layer's chord matching, including its unique twist p. The union D+F is a single alternating Hamiltonian circuit by the original layer cycle. After contracting spokes, J is exactly the *other* layer's F matching: the two red endpoints of a J pair are the two labels of the blue block between them. The analogous assertion holds interchanging colours.

**Lemma 1.** Every connected component K of the interlacement graph on the D chords of this one layer has its endpoints closed under J.

Proof. Remove the endpoints of K and consider the gaps between consecutive endpoints of K in the restricted cyclic word. The binary prefix signature recording which K chords have appeared exactly once is distinct at every one of these gaps. Otherwise a nonempty proper segment of the restricted word between two equal signatures would contain both or neither endpoints of every K chord, giving a nontrivial separation of K with no interlacement edges. An outside chord cannot cross any K chord, so its two endpoints must have equal signatures and hence lie in the same gap. Thus every gap contains an even number of original layer endpoints and is closed under D. If a nonempty gap starts at an even position of the original layer word, it is also closed under F, contradicting connectedness of D+F (the gap omits K). Therefore every gap aligned with F is empty. Successive endpoints of K have alternating original parity because all intervening gaps are even. In particular every K endpoint at an odd position is immediately followed by a K endpoint at an even position (the intervening gap is F-aligned). This is precisely closure under J, including the cyclic boundary. QED.

Consequently any component K not containing p yields a common matched support U of 2|K| original spoke labels: the K D-edges give the red matching, while J gives the blue F matching. Neither is broken when the hole is restored, since K avoids the red twist and F has no twist. Disjoint components give disjoint supports; so does any union of such components. Even more directly each alternating component of D+J not containing p is a common matched support of the same size, with no interlacement connectivity assumption.

An isolated chord is therefore a J edge itself, i.e. a common edge of the compressed orders, and unless it is the twist it survives in the original orders. An irreducible original prism can have at most one isolated chord per internal shore graph, and it must be that shore's twist.

## 2. All-order M-only theorem for internal components of size at most four

Recall that a set of odd cardinality is good in a cyclic order if every gap between consecutive chosen labels, including wrap, has odd length. It gives the unique matching whose spoke set is that set; the intervening paths have even vertex counts and are matched in the cycles. A common matched support U has a literal matching N_U (layer matchings on U and spokes outside U). If U splits into four nonempty common good parts, their four matchings together with N_U use each spoke exactly once. The cycle loads a_i satisfy a_(i-1)+a_i=4, whence a_i=2 by odd circumference. Adding the prescribed spoke matching M yields the required six-cover. In particular size-four supports work via four singletons, and size-eight supports work by the [independently reviewed eight-support theorem](independent-review-and-paired-eight-agent67.md).

**Lemma 2 (six-support alternative).** Every common matched support U of six labels in two odd cyclic orders splits into either four or two nonempty common good parts.

Proof. Normalize the red cyclic order of U to 0,...,5 with matched pairs at positions (0,1),(2,3),(4,5). Start the blue order at label 0 and orient it toward its blue matching partner; the next two dominoes then occupy (2,3),(4,5). Its remaining labels are an arbitrary permutation of 1,...,5. All arcs within dominoes have length one, and the remaining three arc parities are one minus the bit recording an odd number of intervening unselected labels. The flag mask is one of 1,2,4,7, since the total outside count is odd. This is the exact normalized domain of 120*4*4=1920 types. The [Lean finite lemma](../sims/Boundary6Agent43.lean) checks that every type has a common good subset of size three or five, by literal cyclic gap sums. A triple plus three singletons gives four parts; a five-set plus singleton gives two parts. Permutation enumeration and flag coverage are formally proved; check6_true is by kernel decide (propext only), and the exported theorem uses only standard axioms. The accompanying Python independently checks all 1920 types using prefix signs and finds only six normalized types without a common triple. This is a self-contained small special case of the published C24 two-or-four boundary result; no priority claimed for that finite alternative. QED.

For completeness, two disjoint common matched supports each having this two-or-four property suffice. If either has four parts use the preceding lift. Otherwise the two good parts of each support supply two perfect matchings; the four resulting matchings and N_(union) have exactly one spoke use per label. The same odd-cycle recurrence gives the six-cover. This is the deterministic lift of [A50](two-support-random-prism-agent50.md) specialized to the two/four interface.

**Theorem A.** If an odd prism n>=5 has a one-S-cycle singleton compression in which either internal shore interlacement graph has all connected components of order at most four, then M extends to a six-cover, at arbitrary n.

Proof. Work on that shore. If an unmarked component has size 2 or 4, Lemma 1 gives a support of size 4 or 8, hence the conclusion. Otherwise all unmarked components have sizes 1 or 3. If there are two such components of size 1, their union gives a size-four support; if one of each size, their union gives size eight. If both have size 3, Lemma 2 and the two-support lift apply to the two disjoint size-six supports. If at most one unmarked component exists, k<=4+3=7, hence n<=15, where the existing [complete odd-order census](odd-gap-partition-agent81.md) is positive. (n=5 is the five-singleton partition.) These cases exhaust all possibilities. QED.

This is an M-only theorem, not extension of the specified P_h. It includes the earlier maximally balanced fixed-hole split-chain family, whose internal shore graphs are disjoint edges. It uses no new large census; the prior size-eight and n<=15 results are explicitly retained as dependencies.

**Corollary (rank obstruction to any genuine M-only failure).** For either internal shore graph write c=nullity of its binary Laplacian. By the [alternating-circuit Laplacian theorem](alternating-circuit-laplacian-agent43.md), c is exactly the number of components of D+J, since D+F is one cycle. For a counterexample, no unmarked component of D+J can have size 2 or 4, nor can there be two unmarked components of size at most 3 (the preceding two-support argument). If c>=2, one component contains the twist, at most one other has size below 5, and all remaining have size at least 5. Thus k>=1+1+5(c-2)=5c-8, or c<=floor((k+8)/5). In an irreducible counterexample no unmarked singleton occurs, giving k>=1+3+5(c-2)=5c-6 and c<=floor((k+6)/5). The bounds hold trivially for c=1, k>=2.

Using the [C24 two-or-four boundary theorem](https://github.com/frjnn/bf-c24/blob/main/PROOF.md) as credited in A50's corollary, two disjoint supports of sizes at most twelve suffice. Replace 5 by 7 in the preceding lower bound: any counterexample satisfies c<=floor((k+12)/7), and an irreducible one satisfies c<=floor((k+10)/7). Equivalently the binary Laplacian ranks of both internal shores must be at least k minus these bounds, asymptotically at least 6k/7-O(1). This sharper corollary is conditional only on the already-published finite C24 interface, not new computation. All statements apply to every hole for which S is one cycle; they do not assert such a hole always exists.

## 3. Exact low-rank response for a rare class on one shore

Work now in any abstract simple graph with shores R,B of k vertices each, even binary cross matrix C (both row and column sums zero) of rank k-1, as is forced by genuine geometry. Target T is any even defect set. Choose a nonempty proposed rare type class W subset R, and write A=R minus W. The local rare-class equations are deg_A(w)=T_w modulo two for w in W (cross degree even). Assume these hold.

On A and B the remaining types are two bits y,x. Put P=L(G[A]), Q=L(G[B])+diag(C_A^t 1), f=T_A+adj(A,W)1, g=T_B+C_W^t1. Then

    P y+C_A x=f,
    C_A^t y+Q x=g.

Normalize one arbitrary blue coordinate b0 to zero by complementing both x,y if needed. Let K=C_A with that column deleted, Q0 the corresponding principal matrix, and g0 the shortened RHS. K has full row rank: the only dependency of the full C rows is their sum, and the omitted coordinate is determined by even row sum. The omitted equation at b0 follows from the sum of all equations, since the total RHS sum is zero by the local rare equations and even T.

Let J be a right inverse of K, Z a matrix with columns a basis of ker K, of dimension |W|-1. Factor the symmetric P as E H E^t with E full column rank r=rank P and H symmetric invertible. This always exists: choose a column basis E; symmetry identifies the row space with row(E^t), giving H, and a left inverse of E proves symmetry and rank r of H. The rank-zero factor is empty.

Define h=H E^t y, x0=Jf, y0=J^t(g0+Q0 x0). The first equation is equivalent to x=x0+J E h+Z z for some z. Multiplying the second by J^t and Z^t, and enforcing h=H E^t y, yields the symmetric response system

    [ H^-1+E^t J^t Q0 J E    E^t J^t Q0 Z ] [h]   [E^t y0]
    [ Z^t Q0 J E             Z^t Q0 Z     ] [z] = [Z^t(g0+Q0 x0)].

Its order is r+|W|-1. Conversely solve this system and take y=y0+J^t Q0(J E h+Z z), x as above. The first block enforces h=H E^t y; the second ensures the blue residual vanishes on Z. It vanishes on J by construction, and the columns of J and Z together form a basis, so both original equations hold (including b0). This proves an exact constructive response, including singular matrices. In particular nonsingularity suffices for *every* locally admissible even T.

Let u be any red vector satisfying C^t u=d_B, the odd-degree vector internal to B. It exists since d_B is even and im C^t is the even-weight space; u is unique up to complement. For a normalized blue vector x with C_A x=v,

    x^t Q0 x = d_B^t x + 1^t v = u^t Cx + 1^t v.

Three useful consequences:
* W={s} and G[R-s] independent: the response has order zero, so every locally valid target is realized.
* W={i,j} and G[R-W] independent: response order one. Its sole entry equals u_i+u_j, because a nonzero normalized kernel vector x has Cx=e_i+e_j. If u_i != u_j every locally valid target is realized.
* W={s} and G[R-s] is a single edge ij plus isolates: P=(e_i+e_j)(e_i+e_j)^t, so response order one with entry 1+u_i+u_j. If u_i=u_j every locally valid target is realized.

**Theorem B.** For a target consisting of one mark p in R and one q in B, k>=4, if the internal red graph has at most one edge, the pair is always realizable. If no edge, take an unmarked red singleton W. For a unique edge ij, if p is an endpoint use W={p}. Otherwise both i,j are unmarked; when u_i!=u_j use W={i,j}, and when equal use W={s} for an isolated unmarked s distinct from p,i,j, which exists by k>=4. Each local condition holds, and the respective response above is nonsingular.

More generally if the red internal graph is a star with center c (plus possible isolated vertices), and its center degree parity equals the red mark bit at c, W={c} suffices. If the parity mismatches but an ordinary leaf j has u_j!=u_c, take W={c,j}; the center's boundary parity toggles and the leaf has zero outside degree, while the complement is independent. All constructions are polynomial-time binary linear algebra. The single-edge theorem is graph-general; many such genuine prisms are reducible by section 1. The marked-center star case is genuinely nontrivial even for irreducible prisms.

### Strict genuine example above the previous complete fixed-hole census

Take k=8, the genuine RRBB word

    [0,1,12,13,2,3,9,8,4,5,10,9,6,7,11,10,
     0,7,14,13,6,5,8,15,4,3,12,11,2,1,15,14]

and marks 0,9. The red restricted word is 0,1,...,7,0,7,...,1, hence its internal graph is the star with center marked 0 and seven leaves. Both layer D+F circuits are connected, and the twist pair does not interlace. The complete interlacement rows are

    [14846,49153,61441,59393,60161,27137,27649,3073,
     27153,1328,2752,62969,51205,18813,14718,6174].

Reconstructing the normalized original odd cycles with hole label 0 gives red natural 0,...,16 and blue

    [0,6,9,11,8,3,1,15,12,5,2,7,4,14,16,10,13].

Literal checks find no common proper nontrivial cyclic interval (sizes 2..15), and no nontrivial rank-one split of the chord graph. A witness, with types named 0,1,2, is

    [2,0,1,1,0,1,0,1,0,0,0,1,1,1,1,0].

The four residual spoke classes, followed by the singleton, are

    {1,4,7,12,15}, {10,13,16}, {2,5,6,9,14}, {3,8,11}, {0}.

These are disjoint, exhaustive, and every cyclic gap is literally odd in both orders. Thus an irreducible split-prime genuine instance at n=17 with uncrossed twists has an analytic star certificate and an explicit fixed-hole six-cover, beyond the previous n<=15 complete census. No claim that all other previously known sufficient criteria fail on it.

## 4. Limits

The component-support theorem uses genuine geometry, unlike the [balanced rank-cycle obstruction](rank-cycle-obstruction-agent43.md). The response theorem is exact for prescribed rare W, not a proof that a valid W on a single shore always exists; the prior balanced chain already refutes that stronger palette restriction for long chains. The universal fixed-hole and M-only problems remain unresolved. Independent review and scoped novelty assessment pending.
