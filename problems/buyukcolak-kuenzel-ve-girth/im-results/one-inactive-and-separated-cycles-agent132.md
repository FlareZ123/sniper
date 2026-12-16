# One inactive private leaf forces tightness; all tight cycles are nonadjacent

Agent132, 2026-12-13. Author proof, independent review requested. This advances the general flexible-cycle case of Büyükçolak–Kuenzel Conjecture 5.6. It depends on the exact-blocker identity and the tight-cycle geometry in [the preceding manuscript](exact-blocker-tight-pairs-agent132.md), initial blob d85318fedca78c00d8024ed143f15b72e9049c64, and the general no-all-active theorem. No degree upper bound is used.

Keep the notation D, Z, E_v, A_v, I_v of that manuscript. In particular every center has at least one nonactive private leaf, and if |I_v|=1 each active private leaf has a distinct unique neighbor in Z. Call a center tight when |I_v|=|A_v|=1. Its unique partner determines an induced flexible seven-cycle; distinct pairs have distinct holes.

## 1. Internal nonactive leaf invariant

Let C be any flexible cycle, with exterior independent center set B, so B is nonadjacent to C and dominates every exterior neighbor of C. For b in B let P_b be its neighbors private relative to B and not adjacent to any C vertex (the internal private leaves). The remaining B-private neighbors attach to C at a set J_b of positions. Each exterior vertex has at most one neighbor on C (otherwise a cycle of length at most five). A center b has at most one B-private leaf at each position (4-cycle), and any two attachment positions are cyclic distance three (two length-two attachments from b and the shorter cycle path would otherwise form a cycle of length at most six). Consequently J_b has at most two elements, and a distance-three rotation can select all J_b. In that maximizing IVED E_b is exactly P_b. By no-all-active, P_b contains a leaf nonadjacent to the uncovered exterior Z_ext, which is fixed across all rotations. This leaf is nonactive in every rotation. This is the internal nonactive invariant also noted by Agent104.

## 2. Classification at one inactive private leaf

**Theorem.** In any maximizing minimal IVED D, if |I_v|=1 then |A_v|<=1.

Suppose otherwise. Let X be the centers with I_v={s_v} and nonempty A_v. Write Z_v for the set of unique Z-neighbors of their active private leaves; |Z_v|=|A_v|. The exact-blocker theorem gives, for every v in X,
```
#{h in X : s_v~s_h and Z_h subset Z_v} = |Z_v|.
```
A singleton center h cannot be such a blocker: its singleton swap would delete s_v from E_v, leaving a fully active block. This identity was proved in the preceding manuscript.

No edge s_v~s_h in this graph can involve a tight h and a nontight v. Indeed, let C be h's flexible cycle. The center v belongs to its exterior B. Its sole nonactive private leaf s_v touches the cycle (at s_h), so v has no internal nonactive private leaf, contradicting Section 1. The same argument applies regardless of whether Z_h is contained in Z_v.

Choose a nontight member of X with k=|Z_v|>=2 minimum among all nontight members of X, and put S=Z_v. Every blocker h counted by the identity is nontight, and by minimal k has Z_h=S. Hence the graph F on all v in X with Z_v=S, adjacent when their nonactive private leaves are adjacent, is k-regular. It is triangle- and quadrangle-free, since its edges are literal edges between distinct s_v in G.

Take a connected component W of F, of order n. Choose two vertices a,b of W at distance two (possible since k>=2). They are nonadjacent and have exactly one common neighbor. Extend {a,b} to a maximal independent set Q of W. It excludes N_F(a) union N_F(b), of size 2k-1>=k+1, so |Q|<=n-k-1. It dominates W.

Remove all W centers from D and select all vertices of S together with the inactive leaves s_q for q in Q. This is independent: S was uncovered and independent, the s_q are private to removed centers, nonactive, and independent by Q's definition. Every removed private leaf is covered, either by S (active) or by the selected inactive leaves (dominating W). Any two removed centers share a hole z in S and are linked by the length-four path through their distinct active leaves and z. A common neighbor would give a 6-cycle, so no previously shared dominated vertex loses coverage. A removed center that becomes uncovered has all its neighbors covered, and cannot touch an old uncovered vertex or another removed center. Thus the replacement is ve-dominating.

Its cardinality is at most M-n+k+(n-k-1)=M-1, impossible. This proves the theorem.

In particular **every exact blocker in the exchange of one private leaf plus uncovered neighbors is either a nonactive singleton or a tight center**: its nonactive private block has size one, by the exact blocker proof. This conclusion holds for all maximizing IVEDs, not just ones minimizing activity.

## 3. Complete nonadjacency of tight cycles in one maximizing set

**Theorem.** Any two distinct tight pairs in one maximizing D have vertex-disjoint, nonadjacent flexible seven-cycles.

Vertex-disjointness was proved earlier, as were the restriction to active-active cross edges, at most one such edge per pair, and the required nonactive shields. Suppose there is one active-active edge a-b. Use the earlier notation
```
C:  v-q-s-h-t-z-a-v
C': v'-q'-s'-h'-t'-z'-b-v'
```
with old selected centers v,h,v',h', inactive leaves q,s,q',s', and holes z,z'. Rotate C to select a,h and keep C' unchanged. This is maximizing by flexibility of C alone. The new hole on C is q, and a has exactly the two C-private neighbors v,z, the former active via q and the latter nonactive. The old active leaf b of v' is now shared by a and v'. The center v' gains no private neighbor on removing v, since v and v' cannot have a common neighbor (the path v-a-b-v' has length three). Hence E_{v'}={q'} and q' is nonactive.

Now perform the singleton swap v' to q', preserving the entire closed neighborhood and the hole set. The leaf b becomes private to a: its only old center v' was removed, and q' cannot touch b (it and b were both private to v', and triangles are forbidden). There is no other gain in E_a since b is already a common neighbor of a,v', and 4-cycles forbid a second common neighbor. Neither v nor z is hit by q' (the unique cross edge between the original cycles was a-b). Thus
```
E_a={v,z,b},   A_a={v,b},   I_a={z}.
```
Indeed v touches the unchanged new hole q, b touches the unchanged hole z', and z remains nonactive. This contradicts Section 2's classification. Therefore no cross edge exists.

All tight cycles in a fixed maximizing IVED are now pairwise disjoint and nonadjacent. This does **not** by itself imply an admissible family in the stronger sense of simultaneous rotation: an exterior shared neighbor might still be dominated solely by selected centers on two or more such cycles. That support issue is explicitly left open.

## 4. A stronger attachment restriction

**Theorem.** For a flexible cycle C with exterior B, any b in B with at least one unique boundary attachment has at least two internal private leaves P_b.

By Section 1 suppose P_b={s_b}, nonactive. A singleton attachment at c_i is impossible: in the hole-i rotation E_b={s_b,x_i}, A_b={x_i}, so b would be tight at the same hole as C (contrary to distinct holes). Thus J_b={i,j}, cyclic distance three.

At most one of x_i,x_j has an uncovered-exterior neighbor. Otherwise in the hole-i rotation I_b={s_b} and x_i has at least two uncovered neighbors, contradicting the coverage bound |N(x_i) intersect Z|<=|I_b|. Suppose x_i is intrinsically active and x_j is not. In the hole-i rotation A_b={x_i}, I_b={s_b,x_j}. Exchange T={s_b,c_i}. Its sole blocker must have its nonactive private leaf hit by s_b. It cannot be a tight center: it would share hole c_i with C, hence belong to C's pair, but s_b is not adjacent to C. Thus it is a singleton. Its swap removes s_b from E_b without changing Z. Now x_i still has at least two uncovered neighbors but I_b={x_j}, again violating the coverage bound. Consequently both attachments are intrinsically inactive.

For the hole-i rotation, use the same exchange T={s_b,c_i}. Again the blocker h is a singleton, its private leaf s_h is internal to C (Section 1 supplies an internal nonactive private leaf). Thus P_h={s_h}. Every unique attachment of h is at one of the selected cycle positions S_i={i+2,i-2}, since all its boundary private leaves are shared in this rotation. A singleton attachment has already been excluded for any P-size-one center. If h has no unique attachment, the singleton swap preserves the exterior support and flexibility of C: s_h is nonboundary, and no external neighbor of C loses its last B-center. It removes s_b from E_b, leaving the tight pair of leaves x_i,x_j with hole c_i, while the original C is still tight. This contradicts distinct holes. Therefore J_h=S_i.

Apply the same argument at hole j to obtain a singleton blocker k with P_k={s_k}, J_k=S_j, and s_b adjacent to s_k. These are distinct centers since S_i != S_j. Their inactive leaves s_h,s_k are nonadjacent by triangle-freeness (common neighbor s_b).

Let t be the unique hole of the rotation selecting i,j. Then S_i and S_j share exactly t, and their other positions are t+3,t-3, which are adjacent on C. This elementary geometry follows e.g. by taking t=0, i=2, j=5, S_2={0,4}, S_5={0,3}. Let y_h,y_k be the boundary private leaves of h,k at these respective other positions, and x_h,x_k their boundary leaves at t. Replace h,k and the two old C centers by y_h,y_k,c_t, keeping all other B.

The new set is independent: boundary vertices of one 7-cycle are independent (an edge between two would close a cycle of length at most six), y_h,y_k are B-private and nonadjacent c_t, and B is nonadjacent C. All boundary leaves of h,k are dominated (x_h,x_k by c_t; y_h,y_k selected). Both removed centers are dominated by their selected boundary leaves. The only internal private leaves that may become uncovered are s_h,s_k, nonadjacent, nonboundary and nonactive relative to Z_ext. The centers h,k have no common neighbor (the path h-s_h-s_b-s_k-k has length four). Thus outside C all other originally dominated vertices remain covered: every external C neighbor was B-dominated and only unique leaves of h,k could lose their last B-center. On C the selected c_t covers t and its two neighbors, while y_h,y_k cover t+3,t-3. Only t+2,t-2 can be uncovered; they are nonadjacent, have no uncovered exterior neighbor (the only possible exterior losses s_h,s_k are nonboundary), and no adjacency to Z_ext. Therefore the whole set is ve-dominating. Its size M-1 is impossible.

This proves the attachment restriction. It applies even if the graph is noncubic and the boundary leaves have arbitrarily many additional edges.

## Status

The one-inactive classification, complete pairwise nonadjacency and internal-private-size attachment restriction are new analytic advances. Remaining work: use the singleton/tight blocker dichotomy for general exterior centers with two or more internal private leaves; establish simultaneous exterior support or a different amplification argument. No complete original conjecture count change.
