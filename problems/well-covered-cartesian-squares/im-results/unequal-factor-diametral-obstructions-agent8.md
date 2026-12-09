# Unequal Cartesian factors: top-power spectrum and diametral-lift obstructions

**Source:** Ma, Vu and Zhang, [arXiv:2611.03956v1](https://arxiv.org/abs/2611.03956), Question 1.1: if G □ H has well-covered powers, must at least one factor have well-covered powers? Here all graphs are nonempty finite connected simple graphs. This note gives candidate necessary conditions, not a complete answer to Q1.1. The square question Q1.2 has a separate complete candidate [proof](cartesian-square-characterization-agent8.md).

Write D_X=diam(X), alpha_r(X)=alpha(X^r), i_r(X)=minimum size of a maximal independent set of X^r, and S_r(X) for the complete spectrum of maximal independent-set sizes. Allow r=0, where X^0 is edgeless. A nontrivial connected X has D_X>=1. Let q_X=alpha_{D_X-1}(X), the maximum size of a set of pairwise diametral vertices, and m_X=i_{D_X-1}(X). Products with a singleton factor are trivial, so assume D_G,D_H>=1.

## 1. Exact top-power spectrum

**Theorem.** For F=G □ H and p=D_G+D_H-1,

    S_p(F) = {min(a,b): a in S_{D_G-1}(G), b in S_{D_H-1}(H)}.

Consequently F^p is well-covered iff min(m_G,m_H)=min(q_G,q_H).

**Proof.** By the distance formula, two distinct vertices of F are nonadjacent in F^p iff their first coordinates are at distance D_G and their second at distance D_H. Thus an independent set is a bijective matching between two equally sized sets A subset V(G), B subset V(H), each of whose distinct members are pairwise diametral. (Each projection is injective because both diameters are positive.) Such a set can be enlarged iff both A and B admit a further vertex diametral from every member; pair the two new vertices. Hence a matching is maximal iff at least one projection is maximal as an independent set of the corresponding top power.

Given maximal diameter sets of sizes a,b, match all vertices of the smaller set to a subset of the larger one. At least one projection is maximal, so this produces a maximal independent set of F^p of size min(a,b). Conversely, given a maximal matching, extend the other projection, if necessary, to a maximal diameter set. Its size is at least the matching size, and the already maximal projection has exactly the matching size. Thus every size is represented by the formula.

Its minimum and maximum are min(m_G,m_H) and min(q_G,q_H), respectively. Equality characterizes well-coveredness. QED.

If both G^{D_G-1} and H^{D_H-1} fail well-coveredness, then F cannot have WCP. Indeed each m_X<q_X, and the factor attaining the smaller q_X gives strict inequality of the minima. More precisely, if G's top power is not well-covered but F's top power is, then H's top power must be well-covered and q_H=m_H<=m_G<q_G.

## 2. A lift for any failed factor power

**Lemma.** Let X,Y be nontrivial connected graphs, 1<=r<D_Y. If i_r(Y)<alpha_r(Y) and i_r(Y)<q_X, then (X □ Y)^{D_X+r} is not well-covered.

**Proof.** Put s=i_r(Y). Choose a maximal independent set A of Y^r of size s, and assign each of its vertices a distinct label from a fixed maximum pairwise-diametral set Q of X (size q_X). Any two distinct vertices of the lifted set have X-distance D_X and Y-distance at least r+1, so they are independent in the product power. Every y in V(Y) is within distance r of some a in A, by maximality, and every x is at X-distance at most D_X from that a's label. Thus the lifted set dominates the entire product within radius D_X+r; it is maximal and has size s.

Choose s+1 members of a larger independent set of Y^r, and assign distinct labels from Q, which is possible because q_X>s. Their lift is independent by the same distance argument and extends to a maximal independent set of size at least s+1. The product power is not well-covered. QED.

There is a useful coloring variant. For an independent set A in Y^r, define its conflict graph with edges between pairs of Y-distance at most D_X+r (and therefore at least r+1). If it can be properly colored using q_X colors, label colors by Q. Distinct-colored pairs have total distance at least D_X+r+1; same-colored pairs already have sufficient Y-distance alone. If A is maximal, its lift is maximal exactly as above. Thus any two maximal independent sets of Y^r of different sizes whose conflict graphs are q_X-colorable give an obstruction. It suffices for the larger set to be independent (not necessarily maximal), since its lift can be extended.

## 3. Necessary conditions for a counterexample to Q1.1

If F has WCP, then:

1. By Hartnell–Rall (2013), at least one factor is well-covered.
2. By the source's necessary self-centeredness condition, both factors are self-centered.
3. For every failed power r of G, i_r(G)>=q_H; for every failed power s of H, i_s(H)>=q_G.
4. Their highest noncomplete powers satisfy min(m_G,m_H)=min(q_G,q_H).

For instance if G has diameter two and is not well-covered, then m_G=i_1(G)<q_G=alpha(G). H must be well-covered by item 1; H's top power must be well-covered of size q_H<=i_1(G). If H fails WCP at all, its failed powers must occur below its top power and have minimum maximal-independent-set size at least alpha(G). In particular H has diameter at least four: diameter two permits only the first noncomplete power, and diameter three permits only first and top powers. Hence **Q1.1 holds when one factor has diameter <=2 and the other has diameter <=3**, and also when both factors are well-covered and have diameter <=3 (in the latter case simultaneous failure of WCP would mean simultaneous top-power failure). The unrestricted diameter-three pair remains open: one factor may fail only its first power and the other only its top power.

The important general obstruction is item 3, not an assertion that the first and top powers alone control every intermediate power. No complete resolution of Q1.1 is claimed. The exact top-power formula and lifting argument are self-contained; independent review and comprehensive novelty assessment pending.
