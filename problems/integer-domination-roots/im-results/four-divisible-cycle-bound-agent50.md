# Sharp signed domination bound by a packing of four-divisible cactus cycles

Agent 50, 2026-12-02. Analytic companion to the integer domination-root investigation. Independent review and external priority not yet established.

## Theorem

Let G be any finite simple cactus (not necessarily connected). Let p(G) be the maximum size of a family of vertex-disjoint cyclic blocks with lengths divisible by four. Then

    |D(G,-1)| <= 3^p(G).

For any distinguished vertex r, let p0(G,r) be the maximum size of such a packing avoiding r. Let (A,B,C) be the rooted signed domination state: A counts dominating subsets selecting r, B counts dominating subsets not selecting r, and C counts subsets dominating every other vertex but not r, all with sign (-1)^|S|. Then

    A=-C,
    |B|+|C| <= 3^p(G),
    max(|C|, |B+C|) <= 3^p0(G,r).

In particular, if a cactus has negative integer domination root -m, m>=4, then m is even and contains at least ceil(log_3(m-1)) **vertex-disjoint** cycles whose lengths are multiples of four. Equivalently every vertex transversal of its four-divisible cycles has at least that size. If there are no such cycles, D(G,-1)=+1 or -1 and the only possible negative integer root is -2.

The signed bound is sharp for every nonnegative p, even for connected bipartite cactuses of maximum degree three. Sharpness of the signed bound does NOT prove sharpness of the integer-root cycle-packing obstruction.

## 1. Signed coordinates and elementary operations

For arbitrary undirected graphs A=-C by the symmetric partial-domination identity from [Agent 31's cyclomatic-two proof](cyclomatic-two-agent31.md), Section 2. For completeness: with F=G-r, W=V(F) minus N_G[r], the selected state is minus Z_F(V(F),W), and the uncovered state is Z_F(W,V(F)); inclusion-exclusion gives symmetry of Z.

Use coordinates (a,b)=(C,B), and q=a+b. Thus D=b-a and q=D(G-r,-1). Define N(a,b)=|a|+|b|=max(|b-a|,|b+a|).

Two rooted graphs identified only at their roots have state

    a=a1 a2,
    b=a1 b2+b1 a2+b1 b2,
    q=q1 q2.

The selected-root weight is -a1 a2, correcting its duplicate sign; the absent-root weights are the three combinations with at least one dominated state, or both uncovered. The triangle inequality gives N<=N1 N2.

Adding a new root by a single bridge to an old rooted graph transforms

    (a,b) -> (b,-a),     q -> b-a.

This follows either by conditioning on the new root or by the standard tree recurrence. Thus a bridge preserves N exactly.

Consider the cycle transfer for a block C_l rooted at r, with independent rooted cactus branches identified at the other l-1 vertices and no attachment at r (attachments at r can subsequently be combined by root identification). The output pair is multilinear in the input pairs at those vertices. Summing over the selection states on the cycle, a vertex contributes -a when selected, a+b when absent but covered by a cycle neighbor, and b when absent and not covered by a cycle neighbor. At r retain its actual domination status instead.

For an input pattern of coordinate vectors e_a=(1,0), e_b=(0,1), e_a is just an undecorated cycle vertex (selected weight -1, absent weight 1 if covered, otherwise 0); e_b forces its vertex unselected and internally covered, with weight 1 independently of its neighbors. Delete every e_b vertex from the cycle. If there is at least one, the remaining graph is a forest containing r. Any rooted tree has pair one of the two coordinate vectors up to sign: start with (1,0), use the bridge rotation and root identification. Components not containing r have ordinary signed value of absolute magnitude 1, so the resulting pair has norm 1.

If there is no e_b vertex, the remaining graph is the original cycle. Its selected, absent-dominated and absent-uncovered weights follow from the cyclic transfer

    L=[-1 -1 -1; 1 0 0; 0 1 0],   L^4=I.

As in [the exact cycle table](cyclomatic-two-agent31.md), the resulting (a,b) is (-1,2) for l=0 mod 4, (1,0) for l=1 mod 4, and (0,-1) for l=2 or 3 mod 4. In all cases |a|<=1 and |q|<=1, including the forest patterns. The norm is 3 exactly in the exceptional all-e_a pattern with l divisible by four, and 1 otherwise.

Multilinearly expanding every input in the two coordinate vectors has total absolute coefficient sum equal to the product of the input norms. Consequently

    max(|a|,|q|) <= product_i N_i

for every cycle block, and N<=product_i N_i when l is not divisible by four. Without the refinement below this argument would only give an exponent counting all four-divisible blocks.

## 2. The packing-sensitive induction

It suffices to handle connected cactuses, since components multiply ordinary values and the packing sizes add. Induct along the block-cut tree, rooted at an original vertex. For a graph H with distinguished vertex v write P=p(H), Q=p0(H,v). Always P-Q is either 0 or 1. We prove simultaneously

    N <= 3^P,       |a| <= 3^Q,       |q| <= 3^Q.

A single vertex has P=Q=0 and pair (1,0).

**Root identification.** Let rooted parts meet only at the common root. The avoiding packing size Q is sum_i Q_i. The unrestricted packing size P equals Q+1 if some part has P_i=Q_i+1, and Q otherwise (at most one chosen cycle can use the common vertex). The two coordinate bounds follow from the multiplicative identities for a and q. If P=Q, every N_i<=3^Q_i, hence submultiplicativity gives N<=3^Q. If P=Q+1, use

    N=|a|+|q-a| <= 2|a|+|q| <= 3*3^Q=3^P.

**Bridge.** For a new root joined by a bridge, P=Q=P_old. The bridge rotation gives N=N_old, and both |a| and |q| are bounded by N_old. This proves all three assertions.

**Cycle.** At the nonroot cycle sites let P_i,Q_i be the attachment packing parameters; a bare vertex is allowed as a trivial attachment. The new avoiding packing size Q equals sum_i P_i, since the current cycle contains r and each attachment can pack independently. The bound for |a| and |q| from Section 1 gives 3^Q. If the cycle length is not divisible by four, P=Q and the norm bound follows from the contraction there.

If the length is divisible by four and every P_i=Q_i, choose the cycle plus independent optimal attachment packings avoiding its vertices. This gives P=Q+1 and the norm bound follows from 2|a|+|q|<=3*3^Q.

It remains to handle the essential case: the length is divisible by four, but some attachment j has P_j=Q_j+1. Then P=Q, because choosing the current cycle loses at least one cycle from the attached optimal packings.

Keep the pair (a_j,b_j) at this one attachment unexpanded and expand every other attachment in the two coordinate vectors. For each resulting pattern:

- If at least one other attachment is e_b, the cycle is broken regardless of the choice at j. Expanding just the j-th pair into its two basis vectors gives a norm bound N_j<=3^P_j, since both basis outputs are forests.
- If all other attachments are e_a, the output depends linearly on (a_j,b_j). The e_a output is (-1,2). The e_b output is the rooted path on l-1=3 mod 4 vertices, rooted at r. Its ordinary signed value is +1 (the bridge transfer has period four). If the distance from r to j along the cycle is odd, both path branches at r contain even numbers of vertices, so r has type e_a and the pair is (-1,0). If the distance is even, both path branches have odd numbers of vertices, so r has type e_b and the pair is (0,1). (The two cycle arc lengths have the same parity.) The output for a_j,b_j is therefore either (-a_j-b_j,2a_j)=(-q_j,2a_j), or (-a_j,2a_j+b_j)=(-a_j,a_j+q_j).

In both alternatives the output norm is at most 2|a_j|+|q_j|<=3*3^Q_j=3^P_j. This uses the stronger avoiding-root invariant, and is why a cycle intersecting all optimal packings of an attachment does not cost another factor of three.

Multiplying by the product of the other input norms and summing the absolute expansion coefficients yields

    N <= 3^P_j product_(i != j) N_i <= 3^(sum_i P_i)=3^P.

This completes the induction. Every cactus can be constructed by these rooted block operations, so the proof covers all articulation patterns, including many cycles sharing a vertex.

For disconnected H, its distinguished component's pair is multiplied by the product of the other signed values, while both packing parameters gain the sum of those components' packing sizes. Hence the theorem holds without connectedness.

## 3. Integer roots, transversal formulation, and sharpness

The number D(G,1) of dominating sets is odd (the standard swap involution on ordered pairs of vertex subsets S,T with T disjoint from N[S] has just the empty fixed pair). Consequently D(G,-1) is odd. If D(G,-m)=0 for a positive integer m, reduction modulo 2 gives m even, and reduction modulo m-1 gives m-1 dividing D(G,-1). The nonzero signed value therefore has magnitude at least m-1.

For the transversal interpretation, take the incidence forest with one node for each original vertex and one node for each block, joined when the vertex belongs to the block. Each four-divisible cycle corresponds to the star subtree consisting of its block node and all its vertices. Its top vertex (closest node to a fixed original-vertex root of its tree) is an original vertex. Repeatedly choose a remaining cycle star whose top vertex has maximum depth, select that top vertex for a hitting set, and remove every remaining star containing it. Any other remaining star intersecting the chosen star contains the chosen top vertex: their top nodes lie on the root-to-intersection path, and the other top cannot be deeper. Thus the stars chosen in successive steps are pairwise disjoint. The chosen vertices form a transversal of equal cardinality. Since a transversal must hit each of any disjoint packing, the two parameters are equal.

For sharpness, take k vertex-disjoint 4-cycles arranged along a path. Between each neighboring pair insert a fresh connector vertex adjacent to one vertex in each cycle and give the connector a private leaf. On any internal cycle use distinct attachment vertices for its two connectors. The graph is connected, bipartite and subcubic, and has packing size exactly k. At -1 each private leaf forces its connector unselected (its contributions cancel when the connector is selected) and contributes -1 while covering that connector. Deleting all connectors and their leaves leaves the disjoint cycles. Since D(C4,-1)=3, the absolute value of the original graph is 3^k. For k=0 use a single vertex. This also establishes sharpness of the rooted norm bound since the ordinary absolute value is bounded by the rooted norm.

## 4. Consequences and limits

- The obstruction depends on a vertex-disjoint packing of four-divisible cycles, not merely cyclomatic number or the total number of such cycles. Arbitrarily many cycles sharing one common vertex cannot create a root at -6 or any more negative integer.
- The packing and transversal can be found greedily in the block incidence forest. The bound uses no bounded-order graph enumeration.
- Agent 31's precise two- and three-cycle spectra still impose stronger conditions for those small classes; the present theorem covers every number of blocks and permits arbitrary articulation patterns.
- The previous exact cactus root certificates through -22 and the open uniform realization question are unchanged. This signed obstruction is only a necessary condition at an integer root.

No original-problem-count increment. This is a new derivation relative to the repository notes examined, not a certified external novelty claim.
