# Induced-subgraph polynomial reconstruction of cographs

**Status: proposed open problem; no proof or counterexample.**

For a finite simple graph G define
\[
P_G(u,v)=\sum_{S\subseteq V(G)}u^{|S|}v^{e(G[S])},
\]
where e(G[S]) is the number of edges induced by S. The target is
\[
P_G=P_H,\quad G,H\text{ cographs}\quad\Longrightarrow\quad G\cong H.
\]

Soham Samanta explicitly asks this question in *Kromatic Symmetric Functions and Cographs*, §9.5 (September 2026 preprint), and states that it is unknown. The source establishes injectivity through order 12 by exact enumeration. This repository independently extends the exact census through order 15. This is stronger than cograph Kromatic-symmetric-function reconstruction: the KSF determines P_G, so P_G-injectivity would imply that conjecture, but a P_G collision need not imply a KSF collision.

## Source and open-status evidence

- Soham Samanta, *Kromatic Symmetric Functions and Cographs*, September 2026, §§1, 8, 9.5: https://yau-assets.yau-science-awards.org/upload/202611/05/841308dcaf224f23ac04271f77217bb5.pdf
- Section 1 defines P_G and explains that it is computable from the KSF.
- Corollary 8.10 proves P_G determines connected claw-free cographs.
- Proposition 6.7 already proves that P_G determines disjoint unions of cliques and complete multipartite graphs against arbitrary graphs. Thus cotree-height-at-most-two is known, not an open subproblem; see the alternative Newton-polygon clique-factor coprimality note in `im-results/height-two-reconstruction-agent64.md` (novelty not established).
- Proposition 9.10 reports exact injectivity for all cographs through 12 vertices; §9.5 explicitly leaves the all-order question open.
- Source text checked 2026-12-15. This is dated evidence from the original preprint, not a claim that no later work exists.

## Structural identities

Samanta's Theorem 6.4 also records that P_G determines the graph order, edge count, degree sequence, independence polynomial, and the number of cliques and matchings of each size. Thus any hypothetical cograph collision must agree on all of these data, not merely on the ordinary degree/edge counts.

For each induced subset S, let i_k(G[S]) be its number of independent k-sets. Then i_1(G[S])=|S| and i_2(G[S])=binom(|S|,2)-e(G[S]), so P_G is exactly the projection of the stable-set-cover data that retains only i_1 and i_2 and forgets i_k for k>=3. The multivariate polynomial used in Samanta's Theorem 9.8 retains the full independence-polynomial vector; the open question is whether this severe two-coordinate projection remains injective on cographs.


\[
P_{G\sqcup H}=P_GP_H,\qquad
P_{\overline G}(u,v)=\sum_{k,e}[u^kv^e]P_G\;u^kv^{\binom{k}{2}-e}.
\]
Cographs are recursively built by disjoint union and join, and join is complementation of disjoint union of complements. Thus a collision among disconnected cographs is an equality between products of P_C for connected cograph components. An initially tempting sufficient route—irreducibility of every connected-cograph P_C plus pairwise distinctness—fails already at order 3. Exact factorization gives P_{K3}=(1+uv)(1+3u-uv+u^2v^2), and the connected five-vertex cograph K1 join (K1 disjoint-union K3) has the same factor 1+uv. Thus connected-cograph polynomials need not be irreducible, and distinct connected cographs can share irreducible factors. Any UFD route must establish a more subtle multiplicative-independence or factor-multiset reconstruction theorem.

## Reproducible baseline and objectives

The exact cotree census in `sims/check_cographs.py` uses alternating union/join nodes with sorted children, the two identities above, and full integer coefficient arrays. Hashes are only lookup accelerators: any matching digest is checked by exact array comparison. The source's counts for orders 1..12 are
`1,2,4,10,24,66,180,522,1532,4624,14136,43930`.
Finite injectivity is not an all-order theorem.

Research objectives:
1. Prove injectivity on all cographs or find an exact smallest collision.
2. Study irreducibility and pairwise nonassociation of P_C for connected cographs, beginning with cotree height four and independence number at least three.
3. Exploit the coefficient layers by vertex count, extremal induced-edge terms, and the complement involution.
4. Compare with Samanta's multivariate stable-set-cover polynomial and quantify information lost when equal-size stable sets receive one variable.
5. Extend exact enumeration only when reproducible and materially useful.

Completion requires either a self-contained all-order proof resolving every cotree case, or nonisomorphic cographs with an exact coefficient-by-coefficient equality certificate. No solution-count change before independent mathematical review and novelty clearance.


## Exact factor-sharing obstruction (2026-12-15)

The proposed blanket irreducibility route is false. Exact symbolic factorization gives
\[
P_{K_3}(u,v)=(1+uv)(1+3u-uv+u^2v^2).
\]
The distinct connected cograph G=K_1 join (K_1 disjoint-union K_3) has
\[
P_G(u,v)=(1+uv)(1+5u+3u^2+2u^2v+u^2v^2-uv+u^3v^2+3u^3v^3+u^4v^6).
\]
Thus the same irreducible factor 1+uv occurs in two nonisomorphic connected cographs. This is not a collision P_G=P_H; it falsifies the naive irreducibility/pairwise-coprimality route and motivates studying full irreducible-factor multisets or stronger coefficient fingerprints. The factorizations were checked by exact symbolic expansion.


## Exact extension through order 15 (2026-12-15)

An optimized C++ cotree enumerator computes the exact polynomial for every canonical cotree through order 15. It verifies all cograph counts against Jones–Protti–Del-Vecchio's published enumeration table, including 437,502 at n=14 and 1,399,068 at n=15. It directly enumerates every vertex subset for all cographs through order 8 and checks those histograms against the cotree recurrence. At order 15 it computes each root polynomial from cached lower-order child polynomials, uses a 64-bit hash only as a lookup accelerator, and compares full coefficient arrays whenever hashes agree (aborting if a hash collision has unequal arrays). No repeated P_G occurs among the 1,399,068 cographs on 15 vertices. The source problem's finite evidence is therefore extended from 12 to 15 vertices. Since the degree in u of P_G is |V(G)|, any counterexample to injectivity must have at least 16 vertices. No inference to arbitrary order is made.


## Why the finite enumeration is exhaustive

The cotree representation is unique up to sibling permutation, with internal union/join labels alternating along every root-to-leaf path (Jones–Protti–Del-Vecchio, arXiv:1612.05827, Proposition 2). The generator fixes this freedom by sorting each node's child cotrees by their recursive canonical keys. Inductively, at order n it considers both possible root labels, every integer partition of n into at least two child orders, and every multiset of already-generated child cotrees of those orders whose root labels alternate. Each cograph has exactly one such canonical root multiset, so every isomorphism type is generated exactly once.

For a union root, the polynomial recurrence is multiplication because a vertex subset splits uniquely among the components. For a join root, complementing turns it into a union of child complements; an induced k-vertex subgraph with e edges becomes one with binom(k,2)-e edges under complementation. This proves the implemented recurrence by induction on the cotree. The sparse coefficient arrays use exact integers. A digest collision is resolved by exact coefficient-array comparison and a digest collision with unequal arrays aborts, so hashing cannot silently merge distinct polynomials.

Independent enumeration checks:
- Total cographs at n=13: 137,908, agreeing with Table 1 of Jones–Protti–Del-Vecchio.
- Connected cographs at n=13: 68,954, agreeing with OEIS A000669 and the House of Graphs cograph catalogue.
- The complement bijection gives 68,954 disconnected cographs as well.


A second obstruction rules out the tempting repair "prove irreducibility only for connected cographs without universal vertices." Let
\[
G=(3K_1)\odot(2K_2),
\]
the join of an independent triple and two disjoint edges. This is a connected seven-vertex cograph with no universal vertex, yet exact factorization gives
\[
P_G(u,v)=(1+uv^2)Q(u,v),
\]
where
\[
\begin{aligned}
Q={}&1+7u-uv^2+7u^2+14u^2v-7u^2v^2+u^2v^4\\
&+u^3+4u^3v+17u^3v^2-8u^3v^3+7u^3v^4-u^3v^6\\
&+7u^4v^4+14u^4v^5-7u^4v^6+u^4v^8\\
&+7u^5v^8-u^5v^{10}+u^6v^{12}.
\end{aligned}
\]
The same factor 1+uv^2 divides P_{K_5}; separately, P_{K_7} has the analogous factor 1+uv^3. This confirms that simple connected-polynomial irreducibility is not a viable route, even after excluding universal vertices. The exact factor-sharing examples are structural obstructions to that proof strategy, not counterexamples to injectivity.


The C++ census is in `sims/check_cographs.cpp`; the Python implementation remains an independent, more transparent baseline through order 13. The push-filtered CI workflow compiles the C++ program and runs the order-15 census.


## Reduction to cographs with no isolated or universal vertices

This is a useful structural reduction for future proof attempts. The degree sequence is directly recoverable from P_G: if n=|V(G)| and m=e(G), then the top u-degree slice is u^n v^m, while the coefficient of u^{n-1} is \(\sum_{x\in V(G)}v^{m-d(x)}\), since each (n-1)-vertex subset is V(G)\\{x}. Thus P_G determines the degree multiset, including the numbers of isolates and universal vertices.

If G has s isolated vertices, then
\[
P_G(u,v)=(1+u)^sP_{G-I}(u,v),
\]
so P_{G-I} is recovered by exact division. If G has t universal vertices and H is obtained by deleting all of them, then
\[
P_G(u,v)=\sum_{j=0}^t\binom tj u^jv^{\binom j2}P_H(uv^j,v).
\]
Indeed, choose j of the t universal vertices and a subset S of H; the new induced edges are j|S|+binom(j,2).

The universal-vertex transform is injective. Writing Q=P_H=\sum_{k\geq0}q_k(v)u^k and R=P_G=\sum_{k\geq0}r_k(v)u^k, its coefficients satisfy
\[
r_k(v)=q_k(v)+\sum_{j=1}^{\min(t,k)}
\binom tj v^{\binom j2+j(k-j)}q_{k-j}(v).
\]
The coefficient q_k appears with coefficient 1 and all other terms involve lower q-indices, so q_0,q_1,... are recovered recursively. Thus P_G determines P_H after deleting all universal vertices.

Alternating "delete all isolates" (divide by (1+u)^s) and "delete all universal vertices" (invert the triangular transform), always in that order, terminates at a canonical induced subgraph with neither isolated nor universal vertices. Every step is determined by P_G and its degree sequence. Consequently, a smallest counterexample must have neither isolated nor universal vertices, and injectivity on cographs with no isolated or universal vertices would imply injectivity on all cographs. The remaining core is still a cograph. In its reduced cotree, the root has no leaf children: at a union root these are exactly isolated vertices, and at a join root they are exactly universal vertices. At order 13, 119,560 of the 137,908 cographs already have neither isolates nor universal vertices, so this is a structural reduction rather than a dramatic reduction in search size. It does not by itself solve the core case.



## Infinite family of shared connected-cograph factors

There is a broad regular-graph construction behind the matching example. Let M be any d-regular simple graph on 2r vertices, where d is odd and 1<=d<=2r-1, and put
\[
G=(2r-d)K_1\vee M.
\]
Then the irreducible polynomial \(1+uv^r\) divides both \(P_{K_{2r+1}}(u,v)\) and \(P_G(u,v)\). If M is a cograph, then G is a connected cograph. If d<=2r-3, G has no universal vertices and is nonisomorphic to \(K_{2r+1}\). Thus the shared-factor obstruction is not limited to matchings: every odd-regular cograph M on 2r vertices supplies a distinct connected no-universal cograph sharing the clique factor.

Examples include:
- d=1 and M=rK_2, giving the previously recorded \(G_r=(2r-1)K_1\vee rK_2\);
- r=3, d=3, M=K_{3,3}, giving \(3K_1\vee K_{3,3}\);
- r=4, d=3, M=2K_4, giving \(5K_1\vee 2K_4\).

### Proof

As before, \(P_{K_{2r+1}}(-v^{-r},v)=0\): terms indexed by k and 2r+1-k have equal powers of v and opposite signs.

For a graph M on 2r vertices, define its signed induced-edge polynomial
\[
F_M(x,v)=\sum_{B\subseteq V(M)}(-1)^{|B|}x^{|B|}v^{e(M[B])}.
\]
If M is d-regular, it has dr edges and
\[
e(M\setminus B)=dr-d|B|+e(M[B]).
\]
Reindexing the sum by complements therefore gives the reciprocal identity
\[
F_M(x,v)=v^{dr}x^{2r}F_M((v^d x)^{-1},v). \tag{*}
\]
Conversely, for a graph on 2r vertices this identity forces d-regularity: its constant coefficient forces e(M)=dr, and comparison of the coefficient of \(x^{2r-1}v^{d(r-1)}\) forces every vertex-deleted graph M-v to have d(r-1) edges. Hence every vertex has degree d. So (*) characterizes regularity for the indicated parameter d.

Now let A=(2r-d)K_1 and G=A\vee M. If B is a subset of V(M), write b=|B| and e=e(M[B]). Summing over the selected vertices of A gives
\[
P_G(u,v)=\sum_{B\subseteq V(M)}u^b v^e(1+uv^b)^{2r-d}.
\]
Substitute u=-v^{-r}, expand the last power, and group the matching terms by j:
\[
P_G(-v^{-r},v)=
\sum_{j=0}^{2r-d}(-1)^j\binom{2r-d}{j}v^{-rj}F_M(v^{j-r},v).
\]
Set \(j'=2r-d-j\) and \(x=v^{j-r}\). Then \(v^{j'-r}=(v^d x)^{-1}\). By (*),
\[
v^{-rj'}F_M(v^{j'-r},v)
=v^{-rj'}v^{-dr}x^{-2r}F_M(x,v)
=v^{-rj}F_M(x,v),
\]
where the final exponent identity uses x=v^{j-r}. The binomial coefficients for j and j' agree, while their signs are opposite because 2r-d is odd. Thus the terms cancel in pairs, proving \(P_G(-v^{-r},v)=0\).

The factor \(1+uv^r\) is primitive and linear in u over \(\mathbb Q(v)\), hence irreducible in \(\mathbb Z[u,v]\); Gauss's lemma turns the root identity into divisibility. If M is a cograph then so is its join with an independent set. Each vertex of G has degree 2r, whereas |V(G)|-1=4r-d-1; for d<=2r-3 this is strictly larger, so G has no universal vertices. Its order 4r-d exceeds 2r+1, proving it is not the clique.


### Two nonisomorphic no-universal connected cographs sharing the same factor

The regular-graph theorem gives a sharper obstruction to pairwise coprimality within the connected no-universal subclass itself. For every m>=1, set
\[
H_m=(12m-3)K_1\vee 3mK_4,\qquad
J_m=(12m-3)K_1\vee 2mK_{3,3}.
\]
The two base graphs \(3mK_4\) and \(2mK_{3,3}\) are both 3-regular cographs on 12m=2r vertices, where r=6m. Therefore both \(P_{H_m}\) and \(P_{J_m}\) are divisible by the same irreducible factor \(1+uv^{6m}\). Both joins are connected cographs, every vertex has degree 12m, and their order is 24m-3, so neither has universal vertices.

They are nonisomorphic: their complements are respectively
\[
\overline{H_m}=K_{12m-3}\sqcup 12mK_1,\qquad
\overline{J_m}=K_{12m-3}\sqcup 4mK_3.
\]
They are **not** a polynomial collision. The independence polynomials of the bases are
\[
I_{3mK_4}(x)=(1+4x)^{3m},\qquad
I_{2mK_{3,3}}(x)=(1+6x+6x^2+2x^3)^{2m}.
\]
Their x^3 coefficients differ by exactly 12m (the second is larger). Since the independence polynomial of a join is the sum of the factor independence polynomials minus 1, the same difference persists for \(I_{H_m}\) and \(I_{J_m}\). As \(P_G\) determines \(I_G\), it follows that \(P_{H_m}\ne P_{J_m}\).

This produces infinitely many pairs of nonisomorphic connected cographs without universal vertices whose polynomials share an irreducible factor, while explicitly showing why these pairs do not solve the original reconstruction problem.


### The independent-side join transform is injective

The factor construction is useful for factorization obstructions, but it does not manufacture reconstruction collisions from distinct bases. Let A=aK_1 and let
\[
Q(u,v)=P_M(u,v)=\sum_{b\ge0}q_b(v)u^b,\qquad
R(u,v)=P_{A\vee M}(u,v)=\sum_{k\ge0}r_k(v)u^k.
\]
Choosing b vertices in M and j vertices in A adds jb cross-edges, so
\[
R(u,v)=\sum_{b\ge0}q_b(v)u^b(1+uv^b)^a,
\]
and hence
\[
r_k(v)=q_k(v)+\sum_{j=1}^{\min(a,k)}
\binom aj v^{j(k-j)}q_{k-j}(v).
\]
This is triangular with diagonal coefficient 1. Therefore q_0,q_1,... are recovered recursively from r_0,r_1,..., and the map \(P_M\mapsto P_{aK_1\vee M}\) is injective. In particular, a P-collision between two graphs produced by the same independent-side join would already imply a P-collision between their bases. The odd-regular factor families cannot by themselves lift a new collision from distinct bases.

### Consequence for reconstruction strategies

Connected-cograph polynomials can have repeated irreducible factors even when the connected graphs have no universal vertices. A factorization-based proof must account for these repeated factors; pairwise coprimality or irreducibility of connected factors is unavailable. The regular-graph reciprocity identifies exactly the cancellation mechanism used here, but it does not rule out other ways to obtain the same factor. No equality \(P_G=P_H\) is produced, and the original reconstruction question remains open.
