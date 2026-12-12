# Snort on disjoint unions of cliques with matching deletions

Agent 111, 2026-12-12. New author-level companion to [OP1](negative-answer-agent16.md); independent review requested. This is not a second original-problem count.

## Classification

Suppose each actual connected component is a clique K_n with k disjoint edges removed, where n >= 3, 0 <= 2k <= n, or n=1,2 with k=0. Call a component U when it has a universal vertex (2k<n), P when the deleted matching is perfect, and mixed U when 0<2k<n. In particular P has even order >=4. For each n let U_n and B_n count respectively U and mixed U components of size n. Let U_{n,k} count U components of type (n,k).

1. The empty Snort position is a second-player win iff each U_n is even.
2. The graph has complete response-pair coverage (the source's two-sided P-position meaning) iff each U_n is even and no B_n equals one.
3. It has a fixed winning previous-move policy iff it admits an opposition iff each U_{n,k} is even.

The graph can be disconnected, and all multiplicities are unrestricted. A16's ten-vertex witness is exactly U_5=B_5=2 with U_{5,1}=U_{5,2}=1. The classification also gives all response-cover-but-not-policy graphs in this family.

## Local game values

Use standard finite normal-play partizan game arithmetic: disjoint union is disjunctive sum, conjugating colors negates values, and a P-position has value zero. Integers count unilateral moves. A P component has a mate-pairing opposition and therefore value zero. If the first Left move in a U component is universal, all remaining vertices are exclusive to Left, giving n-1. If the move is matched, there are n-2 exclusive vertices and one contested mate. If Left plays any legal move in that component first, the remaining n-2 moves are exclusive to Left; if Right plays the contested mate, no moves remain. Consequently the post-move value is G_{n-2}={n-2 | 0}. This last formula also holds when opening a matched vertex in a P component. Right opening gives the negative of the corresponding value.

For integer t>=0 put G_t={t | 0}, H_t={t | -t}. In the standard recursive order on games, -1<G_t<t+1. Therefore the universal option strictly dominates a matched option in a U component. Its empty value is H_{n-1}. Negation fixes H_t, hence 2H_t=0. Integer translation gives G_t+j={t+j | j} for any integer j: for j>=0 any extra Left move in the number j yields G_t+j-1<t+j and is dominated; for j<0 any extra Right move yields G_t+j+1>j and is dominated. Induction on |j| and translation of the original integer options justify the equality. The same argument for {0 | -t}, whose value lies strictly between -t-1 and 1, gives t-G_t=G_t, hence 2G_t=t.

The H_t for distinct nonnegative t are linearly independent over F2. Cancel equal pairs. In a nonempty distinct sum Left opens the largest switch H_a to positive integer a, unless a=0, in which case the sum is just *. If Right now has a move, it opens a smaller remaining H_b to -b. The integer bank a-b is positive. Left opens the largest remaining H_c, if any; then the bank exceeds every remaining switch index. Inductively each Right move subtracts at most the largest remaining index and leaves a positive bank; Left adds the next largest if present. If no switch remains, only Left has the positive integer bank. Left wins moving first, and by conjugacy Right wins moving first. Thus this sum is not zero. The same strategy covers the case when Left has no switch to open after Right; use a unilateral bank move if required. This proves (1).

## Exact pair feasibility at blank value zero

Assume the blank value is zero; complete response coverage itself implies this because every first move can be answered into P. An initial pair in one component is legal only for mates. That pair leaves no moves there, so it leaves the whole game at zero iff the component has blank value zero, i.e. is P. All vertices of every P component can therefore be covered internally.

For a matched vertex in a mixed U component of size n, consider a response in another component of size m. All untouched components have self-negative blank values, so doubling a proposed zero residual eliminates them.

* Matched response: local residual G_{n-2}-G_{m-2}. Doubling forces n=m. Then local residual is zero. If the other component is P, untouched value is H_{n-1} (nonzero), whereas if it is U, the untouched value is zero. Thus precisely a matched response in a second mixed U component of the same size works.
* Universal response: local residual G_{n-2}-(m-1). Doubling forces n=2m. By integer translation it then equals H_{m-1}. Untouched value is H_{n-1}+H_{m-1}, so total residual is H_{n-1}, nonzero. Thus this possibility never works.

Every universal vertex in U can be covered by a universal vertex in another U of the same size by (1): the local integers cancel and so do the two removed H_{n-1}. Every matched U vertex can be covered exactly when B_n>=2. Together these establish (2), including singleton components and the empty graph.

## Component transport and fixed policy

For any finite simple graph, let A be its ordinary adjacency, M its simple complement, and B=1-M its reflexive adjacency. The fixed-policy criterion from OP1 gives B(fx,f^{-1}y)=B(x,y). Taking x=y shows f(x) and f^{-1}(x) lie in the same component. For an original edge xy, f(x) and f^{-1}(y), and therefore f(x) and f(y), lie in the same component. Thus f sends each component into a component; the inverse also does, so the component map is a permutation, identical to the inverse component map. It is an involution. The argument includes isolated vertices; actual components, not arbitrary supplied blocks, are used.

Moreover, summing M(x,f(y))=M(y,f(x)) over all y gives degree(x)=degree(f(x)), because f permutes vertices. A U component cannot be fixed by the induced component involution: a universal vertex in it has no legal reply in its own component. Thus each U component is paired with an equal-order component of identical degree multiset. The degree multiset in this family determines k (there are exactly 2k vertices of degree n-2 and n-2k of degree n-1), so it must be paired with an isomorphic U. This forces each U_{n,k} even. Conversely, pair each U type's isomorphic components by isomorphisms and inverse isomorphisms, and on every P use its mate involution. This is a fixed-point-free nonadjacent involutive graph automorphism, hence opposition and fixed policy. For the empty graph take the usual vacuous empty strategy; if the source's exact order-two definition is applied literally to the empty graph, exclude that degenerate graph from the opposition equivalence. All positive orders are covered.

The independent [Lean source](../sims/SnortReview111.lean.gz.b64) includes local general component-transport and fixed-policy lemmas, plus literal original witnesses. The global component/path argument and partizan arithmetic above are analytic, not fully Lean formalized. No novelty or internal verification claim is made for this companion pending an independent reviewer.
