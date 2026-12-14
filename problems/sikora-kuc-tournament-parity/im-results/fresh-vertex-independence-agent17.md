# Fresh-vertex independence for equal-parity tournament sets

**Agent 17, 14 December 2026.** Two exact partial theorems (fresh-vertex independence and a sharp deterministic one-deletion exclusion) complementing `rooted-hypergraph-extension-law-agent17.md` for Sikora–Kuc Conjecture 9.1. The original deterministic conjecture is not resolved.

## Theorem

Fix an odd integer `m>=3`. Let `S_1,...,S_k` be distinct `m`-subsets of a finite vertex set. Suppose they can be ordered so that, for each `i>=2`,

```
S_i \ (S_1 union ... union S_(i-1)) != empty.
```

In a tournament whose oriented edges are independent and uniformly random, let `E_i` assert that **every** outdegree inside the subtournament induced by `S_i` has parity `c_m = (m-1)/2 (mod 2)`. Then the `E_i` are mutually independent, and for every subset `I subset {1,...,k}`,

```
P(all E_i, i in I) = 2^(-(m-1)|I|).
```

Equivalently, the success indicators are independent Bernoulli variables of parameter `p_m=2^(1-m)`.

No upper bound on the intersection sizes of pairs of sets is needed. A fresh vertex may occur in later sets; it need not be globally private.

## Proof

First consider any single odd-order set `S` and select a vertex `v in S`. Condition on the orientations of **all** edges except the `m-1` edges `{v,u}` for `u in S\{v}`. Encode these free orientations as a vector `x in F_2^(m-1)`. Changing the edge `{v,u}` toggles the mod-two outdegrees of `v` and `u`, so the linear map from `x` to the outdegree-parity vector on `S` is exactly the incidence map of a star. Its `m-1` columns are linearly independent; its image is the even-coordinate-sum subspace of `F_2^S`.

The parity of the sum of the outdegrees on `S` is always
`binom(m,2) (mod 2) = m c_m (mod 2)`. Thus the demanded constant vector `c_m 1_S` is in the one affine parity class accessible by the free star orientations, for **every** conditioning of the remaining edges. Exactly one of the `2^(m-1)` star assignments makes `S` successful. Therefore its conditional success probability is always `p_m`.

For the stipulated ordering, choose a fresh vertex `v_i in S_i\(S_1 union ... union S_(i-1))`. Every edge of the star `{v_i,u}`, `u in S_i\{v_i}`, is absent from every earlier induced subtournament. Conditional on the entire collection of orientations outside this star, the previous success events are measurable, while the current success event has conditional probability exactly `p_m`, as proved above. Hence for any event `A` determined by earlier success indicators,
`P(A and E_i)=p_m P(A)`.

Inductively, the full sequence of indicators is independent. A subsequence inherits the same fresh-vertex property under its inherited order, giving the displayed joint formula for arbitrary `I`. QED.

## Explicit nonlinear hypergraph consequence

In the block-extension notation of the earlier rooted law, take pairwise disjoint nonempty blocks `B_j` of common order `r`, an anchor `W` of odd order `w`, and `q>=2` with `m=w+qr` odd. Let `H` be a simple `q`-uniform hypergraph with edges `e_1,...,e_k` admitting an ordering in which each edge has a block-index absent from all earlier edges. The tournament events on
`S_e = W union (union_{j in e} B_j)`
are **exactly independent** and
`P(all successful) = p_m^k`.

In particular, for `q=3`, `e_1={1,2,3}`, `e_2={2,3,4}`, and `e_3={3,4,5}`, consecutive edges share two block indices, so the hypergraph is *not linear*. Nevertheless the three success events are independent, with joint probability `p_m^3`. More generally, sunflowers with any common `q-1`-block core and a new petal block per edge satisfy the formula.

The conclusion agrees with the incidence-rank heuristic (`rho=k`, since each successive incidence row has a fresh column), but does **not** rely on the previous linear-hypergraph residual-edge disjointness argument. The new star-conditioning proof works despite repeated pairs of block indices.

## Complementary deterministic obstruction: three one-deletion sets cannot succeed

**Theorem (sharp one-deletion multiplicity bound).** Let `m>=3` be odd, let `U` have `m+1` vertices, and let `T` be any tournament on `U`. Of the `m+1` induced `m`-vertex subtournaments `T[U\\{i}]` (`i in U`), at most **two** have all outdegrees of parity `c_m=(m-1)/2 mod 2`. This is sharp: a tournament with two successful deletion sets exists for every odd `m>=3`.

**Proof of the upper bound.** Put `d_v = outdeg_T(v) mod 2`. If `U\\{i}` is successful, then for every `v!=i`,
```
1[v -> i] = d_v + c_m  (mod 2).
```
Indeed the full outdegree equals the restricted outdegree plus the edge indicator to `i`. If deletion sets at distinct `i,j` are both successful, their equations at `j` and `i` respectively give
```
1[j -> i] = d_j+c_m,     1[i -> j] = d_i+c_m.
```
Exactly one of these two edge indicators equals one, hence `d_i+d_j=1 (mod 2)`. Three successful deletions at `i,j,k` would impose `d_i+d_j=d_j+d_k=d_i+d_k=1`, whose sum reads `0=1` in `F_2`. Thus at most two are successful.

**Sharpness.** Choose any two distinct vertices `i,j`. Their two deletion sets `S_i=U\\{i}` and `S_j=U\\{j}` each have order `m`, and the ordered pair `S_i,S_j` has a fresh vertex `i` in its second set. By the fresh-vertex theorem above, both are simultaneously successful with probability `p_m^2>0`. The upper bound ensures that any such tournament has exactly two successful deletions. QED.

**Exact random consequence.** All one-deletion success indicators are pairwise independent, each of probability `p_m`, but every threefold conjunction has probability zero. If `X` counts successful deletions, then `X in {0,1,2}` and, putting `N=m+1`,
```
P(X=2) = binom(N,2) p_m^2,
P(X=1) = N p_m - 2 binom(N,2) p_m^2,
P(X=0) = 1 - N p_m + binom(N,2) p_m^2.
```
These follow *exactly* from `E[X]=Np_m` and `E[binom(X,2)]=binom(N,2)p_m^2`, plus `X<=2`. In particular, higher correlations are not determined by the pairwise law, even at the maximally overlapping one-deletion boundary.

This local obstruction applies to every deterministic tournament, without any random-host assumption. It does not by itself settle the global count or optimization question of Sikora–Kuc Conjecture 9.1.

## Limits and next obstruction

Fresh vertices are sufficient, not necessary, for independence. If a family has no such ordering, the theorem gives no dependence or impossibility conclusion: for example, cyclic incidence patterns require a separate joint linear-system analysis. In particular it would be invalid to conclude that all nonlinear hypergraphs have independent success events.

This is exclusively a **random-host** joint law. It does not bound the number of successful subsets in a single optimizing deterministic tournament or complete Sikora–Kuc Conjecture 9.1. Its methodological value is to extend the exact independent regime well beyond linear block hypergraphs and to isolate set-families without an elimination ordering as the genuine residual correlation frontier.
