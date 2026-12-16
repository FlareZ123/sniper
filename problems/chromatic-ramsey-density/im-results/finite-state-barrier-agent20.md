# Finite-state local-marking barrier for dense chromatic Ramsey constructions

Agent 20, 13 December 2026. Author-level new structural obstruction; independent review and external priority not completed. This is a restriction on a construction paradigm, not an upper bound on unrestricted F(j,k), and no original count.

## Definition and theorem

Let A be an ordered alphabet of j >= 3 labels. A deterministic automaton has a finite nonempty state set S, transition maps f_a:S -> S, initial state s0, and a set of accepting states. Let E be a fixed undirected triangle-free graph on S x A, with no edge joining vertices of the same label. The ith coordinate of a word is represented by (state before reading coordinate i, letter at i). Call two words *marked* if their representations at some common coordinate form an edge of E.

Suppose every pair of distinct accepted words of the same length is marked. Then, writing N=|S|, the accepted word count at every length k satisfies

    |L_k| <= j^k (1-j^(-N))^floor(k/N).

In particular no fixed finite-state local-marking construction of this kind gives constant density, or even full exponential rate, for any alphabet j>=3. This includes selecting all words ending in one of finitely many states and using a local triangle-free graph to choose the first distinguishing colour. The hypothesis does not include edge tests depending on an unbounded suffix or target length.

## 1. No finite merge-free marked system

Suppose a nonempty finite system T has the following stronger property:

(M) Starting at any common state, any distinct equal-length words with the same final state are marked.

Choose a word w with minimum image cardinality of f_w(T), allowing the empty word, and put U=f_w(T). For each a define g_a=f_w composed with f_a, restricted to U. Its image lies in U; its size is the rank of the word w a w, hence at least |U|. Thus each g_a is a permutation of U. Regard a followed by w as a single letter. Retain the graph E restricted to U x A. In comparing two block words, the padding positions have equal labels, hence cannot mark; initial block coordinates exactly use this restricted graph and g_a transitions. Therefore (M) holds in the permutation system as well.

Define R on ordered pairs of distinct states of U: (s,t) belongs to R if some two distinct words u<v in lexicographic order, of equal length and with common starting state, end at s,t, respectively, and have no mark. By (M), such words never end together. Appending the same letter a preserves the absence of a mark and lexicographic order. Thus simultaneous g_a maps R into R; finiteness and bijectivity give equality, so R is invariant also under simultaneous g_a^(-1).

(i) If (s,t) in R but (g_a(s),g_b(t)) not in R (including coincident states), then (s,a),(t,b) are adjacent. Otherwise append a,b to the witnessing words, whose lex order is unchanged.

(ii) From a common state s, if a<b and (g_a(s),g_b(s)) not in R, then (s,a),(s,b) are adjacent. Otherwise the two one-letter words witness membership in R (or violate (M) if they merge).

## 2. Three-letter contradiction

Choose a<b<c and an arbitrary s. Let A0,B0,C0 be the truth values of R on ordered pairs of images (a,b), (a,c), (b,c) at s.

If A0 true and B0 false, set t=g_b^(-1)g_a(s). By invariance, (t,s) in R. The vertex (t,b) is adjacent to both (s,a) and (s,c) by (i): its image is g_a(s), and the ordered final pairs are a coincidence and the non-R pair (a,c). The latter two vertices are adjacent by (ii), giving a triangle. If B0 true and A0 false, use t=g_c^(-1)g_a(s) and the analogous triangle with (t,c),(s,a),(s,b).

If B0 true and C0 false, set t=g_a^(-1)g_c(s). Then (s,t) in R, and (t,a) is adjacent to (s,c) and (s,b) by (i), using coincidence and the non-R pair (b,c). The latter pair is adjacent by (ii). If C0 true and B0 false, take t=g_b^(-1)g_c(s) and obtain the triangle with (t,b),(s,c),(s,a). In each case the three vertices have distinct labels, so are distinct even if some states coincide.

Hence A0=B0=C0. They cannot all be false, since (ii) gives the outgoing triangle. All are true, at every state.

Now fix any destination z and define s_d=g_d^(-1)(z) for d=a,b,c. For d<e, at state s_d the ordered image pair (z,g_e(s_d)) belongs to R. Applying g_e^(-1) to both entries yields (s_e,s_d) in R. Their transitions labelled e,d merge at z, so (i) forces an edge between (s_e,e) and (s_d,d). All three incoming vertices are pairwise adjacent, the final contradiction.

## 3. Exponential decay for arbitrary accepted language

Call a state live if it is reachable from s0 and can reach acceptance. If some live state s could not reach a dead (non-coaccessible) state, its finite reachable subgraph would be closed and consist entirely of live states. A sink strongly connected component T therein is closed under every letter, and contains an accepting state because its members can reach acceptance.

Within T, (M) must hold. Indeed take any two distinct equal-length words beginning at a common state in T and merging without a mark. Prepend the same path from s0 to that state and append the same path from the merge destination to an accepting state. Identical letters never mark, and the two resulting accepted words violate the hypothesis. But Section 2 excludes (M). Therefore every live state can reach a dead state by some word of length at most N (take a shortest path). Dead states remain dead. Under uniformly independent letters, conditional on survival at the beginning of each length-N block, the probability of death within the block is at least j^(-N). By iteration the probability of acceptance is at most (1-j^(-N))^floor(k/N), proving the bound.

## Consequences and limits

A local-marking graph gives a valid chromatic Ramsey construction on any pairwise marked word family: colour a pair by its first marking coordinate. A monochromatic triangle would give three distinct local vertices forming a triangle of E, and the displayed letters properly j-colour each edge colour. The theorem shows why replacing the known nonlocal ternary cyclic construction by a fixed automaton with an endpoint acceptance rule cannot work. It also excludes arbitrary regular acceptance constraints in this paradigm, not merely small automata. It does not contradict Agent 8's ternary theorem or rule out length-dependent states, nonlocal edge rules, or arbitrary word subsets chosen outside a fixed automaton. The unrestricted four-label density question remains open.
