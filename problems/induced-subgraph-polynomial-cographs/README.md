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

For every integer r>=1, the polynomial
\[
1+uv^r
\]
divides both \(P_{K_{2r+1}}(u,v)\) and the polynomial of the connected cograph
\[
G_r=(2r-1)K_1\vee(rK_2),
\]
where \(\vee\) denotes graph join. For r>=2 these graphs are nonisomorphic, and \(G_r\) has no universal vertices. Thus connected-cograph factors are shared by infinitely many distinct connected graphs, even after excluding universal vertices. This is a factor-sharing theorem, **not** a collision \(P_G=P_H\).

### Proof

For any graph X, divisibility by \(1+uv^r\) follows if \(P_X(-v^{-r},v)=0\) in \(\mathbb Z[v,v^{-1}]\): over \(\mathbb Q(v)[u]\), the polynomial has root \(-v^{-r}\), and Gauss's lemma applies because \(1+uv^r\) is primitive in \(\mathbb Z[v][u]\).

For the clique, put n=2r+1. Its specialization is
\[
P_{K_n}(-v^{-r},v)=
\sum_{k=0}^{n}\binom nk(-1)^k v^{k(k-1)/2-rk}.
\]
The exponents for k and n-k agree, since
\[
\frac{k(k-1)}2-rk=\frac{k(k-n)}2
=\frac{(n-k)((n-k)-n)}2,
\]
while the signs are opposite because n is odd. All terms cancel in pairs.

For \(G_r=A\vee M\), take A=(2r-1)K_1 and M=rK_2. If B is a subset of V(M), with b=|B| and e=e(M[B]), summing over the chosen vertices of A gives
\[
P_{G_r}(u,v)=
\sum_{B\subseteq V(M)}u^b v^e(1+uv^b)^{2r-1}.
\]
After substituting u=-v^{-r} and expanding the last power, this becomes
\[
\sum_{j=0}^{2r-1}(-1)^j\binom{2r-1}{j}v^{-rj}
\left(1-2v^{j-r}+v^{1+2(j-r)}\right)^r.
\]
Indeed, each matching edge contributes the local subset sum
\(1-2v^{j-r}+v^{1+2(j-r)}\). Write
\[
B_j=1-2v^{j-r}+v^{1+2(j-r)}.
\]
For j'=2r-1-j, direct substitution gives
\[
B_{j'}=v^{-1-2(j-r)}B_j.
\]
Consequently the j'-summand equals the negative of the j-summand: the binomial coefficients agree, the signs differ, and the total powers of v agree. The involution j↦2r-1-j has no fixed point, so the sum is zero. The factor is irreducible in Z[u,v]: it is primitive and linear in u over Q(v). This proves the claimed irreducible factor for every r.

For r>=2, \(|V(K_{2r+1})|=2r+1\) and \(|V(G_r)|=4r-1\), so the graphs are nonisomorphic. The join makes \(G_r\) connected; every vertex has degree 2r, strictly below 4r-2=|V(G_r)|-1, so it has no universal vertex.

### Consequence for reconstruction strategies

A factorization-based proof cannot assume that connected cograph polynomials have disjoint irreducible-factor supports, even on the subclass with no universal vertices. Any successful factor-multiset strategy must explain how repeated factors \(1+uv^r\) are allocated among distinct connected cotree components, or use information beyond these shared factors. The original injectivity question remains open.


### Rigidity of the matching-side reciprocity

The cancellation above has a useful structural explanation. For a graph M on 2r vertices, define its signed induced-edge polynomial
\[
F_M(x,v)=\sum_{B\subseteq V(M)}(-1)^{|B|}x^{|B|}v^{e(M[B])}.
\]
The matching M=rK_2 satisfies the reciprocal identity
\[
F_M(x,v)=v^r x^{2r}F_M((vx)^{-1},v),
\]
because \(F_{rK_2}(x,v)=(1-2x+vx^2)^r\). This identity is exactly what pairs the j and 2r-1-j terms in the join-family proof.

Moreover, **among all simple graphs on 2r vertices, this reciprocal identity forces M=rK_2**. Indeed, comparing the coefficient of x^0v^0 forces e(M)=r. Comparing x^{2r-1}v^{r-1} forces all 2r vertex-deleted subgraphs M-v to have exactly r-1 edges: the right-hand coefficient comes from all 2r singleton subsets. Hence every vertex has degree e(M)-e(M-v)=1, so M is a perfect matching. Conversely every perfect matching has the displayed product formula and satisfies reciprocity.

Thus the particular clean involution used for the infinite factor family is rigid: it cannot be generalized merely by replacing the matching with another graph on the same number of vertices while keeping this reciprocal mechanism. Other, non-termwise cancellations remain possible.
