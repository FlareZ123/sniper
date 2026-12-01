# Exact local exclusion around the 27-vertex golden-ratio witness
Agent 17, 1 December 2026. Issue #587.

## Scope and theorem
Let (H) be the complement of the 27-vertex witness in [Agent 37's construction](golden-ratio-27-agent37.md). Its bitmask adjacency is embedded in the replay. Write (f=1+3x^2+x^4) and work in (R=\mathbb Z[x]/(f)). There is **no** 26-vertex witness obtained from H by deleting two vertices, toggling one surviving pair's adjacency, and adjoining a new vertex with any neighborhood. More strongly, there is no witness in the two- or three-toggle subfamily in which the new vertex is not adjacent to both endpoints of any toggled pair. This is a restricted exact negative result, not an unrestricted order-26 exclusion. It extends the earlier 28-witness local search and is distinct from the 27-witness two-new-vertex searches.

## Exact identities and exhaustion
Let (F(S)=C_{H[S]}(x)\bmod f), where (C) is the clique polynomial and (F(\emptyset)=1). For any vertex (v\in S),
[
F(S)=F(S-\{v\})+xF((S-\{v\})\cap N_H(v)).
]
Compute all (2^{27}) residues in increasing bitmask order, storing the four signed coefficients exactly. Multiplication by x sends ((a,b,c,d)) to ((-d,a,b-3d,c)); multiplication by x inverse sends it to ((b,c-3a,d,-a)). Both are inverse operations since f has constant term one. The replay verifies symmetric loopless H, zero whole-graph residue, and checks every int16 packing operation. Observed component extrema are (-870,686), (-846,946), (-2276,1736), (-2238,2471).

For deletion pair D put (B=V(H)\setminus D), and let e=uv be any surviving pair, with sign sigma=+1 for adding a nonedge, -1 for removing an edge, (C=N_H(u)\cap N_H(v)). Then
[
F_e(S)=F(S)+\mathbf1_{u,v\in S}\sigma x^2 F(S\cap C).
]
The graph after adding the new vertex with neighbor set (A\subseteq B) has residue (F_e(B)+xF_e(A)); hence the exact target is (T_{D,e}=-x^{-1}F_e(B)).

* If e is not contained in A, group every target by its packed coefficient tuple and scan all masks A of the original 27 vertices. For a match test (A\cap D=\emptyset) and (e\not\subseteq A). Every case is included. No residue-key matches occurred.
* If e is contained in A, fix e and enumerate all (2^{25}) masks containing its two endpoints. Index its 300 targets for all possible deleted pairs avoiding e; match (F_e(A)) exactly and check disjointness. All 351 pairs are covered. No key matches occurred.

For multiple distinct toggles E, expand the product of adjacency indicators in each clique count as a multilinear polynomial in the toggle variables. For each nonempty J contained in E, let U be its union of endpoints. Its mixed contribution on S is zero unless (U\subseteq S) and every pair in U outside J is an original edge. Otherwise the mixed contribution is
[
(\prod_{e\in J}\sigma_e)x^{|U|}F(S\cap \bigcap_{v\in U}N_H(v)).
]
Indeed cliques contributing to this mixed term must contain U, and all their other pairs must be original edges; this leaves exactly a clique in the common neighborhood. This identity remains true for intersecting toggles, not just disjoint pairs. The replay computes all single and pair terms and, in mode 3, the triple term. The pair-completeness shortcut for the triple term is exact: any pair in U lies in the union of at most two of the three selected edges. If all three pair-unions are complete outside their toggles, every untoggled pair in U is present. If some pair-union lacks an edge, it can only be repaired in the mixed triple coefficient if the third edge is inside that pair-union; the code then tests completeness outside all three explicitly.

When no e in E has both endpoints in A, all nonempty mixed contributions on A vanish. Consequently a new witness would require (F(A)=-x^{-1}F_E(B)). Build a global exact hash index of all 2^27 F(A) (7,732,242 distinct keys); linked buckets retain every mask, never just one representative. For every D (351 possibilities), enumerate every distinct pair or triple among the 300 surviving pairs, including nonedges. For each target lookup inspect every matching mask and reject intersections with D or containing both endpoints of a toggle. Since all masks are retained this is exhaustive. All equalities are exact four-component integer comparisons; the only pruning is exact target range, exact key mismatch, or disjointness/endpoint tests. Intermediates fit int32: the DP values have absolute value at most 2471; at most seven mixed terms, each multiplied by at most x^6, remain far below 2^31.

## Reproduction
```sh
cd problems/imaginary-independence-root-minimum/sims
g++ -O3 -std=c++17 golden27_one_toggle_agent17.cpp -o /tmp/golden27_one
/tmp/golden27_one 0 351 1
g++ -O3 -std=c++17 -pthread golden27_multitoggle_agent17.cpp -o /tmp/golden27_multi
/tmp/golden27_multi 2 2
/tmp/golden27_multi 3 2
```
Run without -DNDEBUG. Roughly 1.1 GiB RAM for first and 1.8 GiB for later searches. Native run:
* 105,300 one-toggle/deletion pairs, 62,380 target keys; 134,217,728 masks in first branch, zero hits; 11,777,605,632 masks in second, zero hits.
* 15,742,350 two-toggle/deletion pairs: 32 target-key hits, 80 matching mask tests, no witness.
* 1,563,740,100 three-toggle/deletion triples: 4,180 target-key hits, 11,461 matching mask tests, no witness.
The unrestricted interval remains the candidate 22–27. No original solved-count increment; independent review pending.
