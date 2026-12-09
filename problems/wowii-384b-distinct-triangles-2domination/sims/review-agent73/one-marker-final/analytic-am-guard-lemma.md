# Additional structural lemma for the three residual h=15 AM branches

This is an author-level support observation within Agent73, not a separately counted review and not a complete analytic replacement for the verified interval search. It uses exactly the reduced setting of complete-candidate-agent35.md §2.

## Lemma: neither B heavy has cross degree two

Assume the remaining AM profile `(a,u,z,b,s,t)=(1,0,0,1,5,2)`. Let `a` be the unique A tight and `b` the unique B tight, both of type `(1,2,0)`. Assume `a` is unanchored, as it is in all three remaining branches. Then every B heavy has at least three A neighbors.

**Proof.** Write `p` for the A-only marker and `r` for the mixed marker. Because no B vertex meets `p`, a B heavy `t` with `c(t)=2` must have `(i,c,e)=(1,2,1)`: strict B margin gives `i≤1`, and heaviness gives `i+e≥2` with `e≤1`. Thus it meets `r`. The packing `A∪{t}` forces `t` to meet the unanchored unique A tight `a`.

Flip `a` and `t` across the cut. Their old margins are both one, and their mutual edge is present, so the cut loss is `1+1−2=0`. Both side sizes are unchanged. The new larger side is `A'=(A\{a})∪{t}`. The cut was chosen to minimize its number of tight vertices, so `A'` must contain at least one tight vertex.

The moved vertex `t` is not tight: its new triple is again `(1,2,1)`. Let `v∈A\{a}` be a new tight. Originally `v` was non-tight. Its cross-plus-marker count can decrease only by one, so necessarily

`v~t`, `v≁a`, and `c(v)+e(v)=3`.

In the new maximum cut its own and cross counts are `i(v)+1` and `c(v)−1`. Thus `c(v)−i(v)≥2`. The old degree of `v` is `i(v)+3`. The two degree-three tights `a,b` already use labels 2 and 3, so every other W vertex has degree at least four; hence `i(v)≥1`. Together these conditions force

`(i(v),c(v),e(v))=(1,3,0)`.

Such a vertex is ordinary, so it is the unique A ordinary vertex `O`. Since `t` has precisely two A neighbors, they are `a,O`, and the preceding argument also gives `a≁O` and `O≁r`.

Let `z` be the sole B neighbor of `t`. Its entire high neighborhood is `{a,O,z,r}`. Among these four vertices, `ar`, `Or`, and `aO` are absent, so the only possible induced edges are `za,zO,zr`. Consequently `τ(t)≤3`, contradicting distinctness from the labels 2 and 3 of `a,b`. ∎

## Consequences for guard coverage

Let `X` be the A heavies of internal degree at least two. In the packing `B∪P∪{x}`, for `x∈X`, the selected vertex `x` is safe. Every B ordinary has `c≥3`; the lemma gives the same for each B heavy. The A-only marker has at least two A neighbors, since otherwise its triangle label is at most two. Therefore the only possible failures are:

1. the B tight `b`, if `b~x`; or
2. an unanchored mixed marker `r` having `x` as its unique A neighbor.

Thus `X⊆N_A(b)∪U_r`, where `U_r` is empty if `r` is anchored or has more than one A neighbor, and otherwise is its unique A neighbor.

* In row 35, anchor class 10, the mixed marker is anchored and `|X|=2`; hence `N_A(b)=X`.
* In row 36, anchor class 7, `|X|=3`; hence `b` meets exactly two vertices of `X`, and the mixed marker has the third as its unique A neighbor.
* In row 35, anchor class 7, either `b` meets both vertices of `X`, or it meets one and the other is the mixed marker's unique A neighbor.

Every A neighbor of `b` has positive margin: an A tie can only meet B vertices of margin at least two, while `b` has margin one.

## Independent small corollary from the MM argument

No non-tight A vertex can have type `(1,1,2)` in these profiles. Once such a vertex exists, the remainder of the analytic MM proof is independent of marker types: flipping it forces its B neighbor to have type `(1,3,0)` by minimal tight count and `s>t+2`, after which the two adjacent degree-four vertices are forced into the already exhausted label range through four. This only rules out ties among the low-internal A heavies. It does not by itself rule out high-internal A ties `i=c≥2`.

The three residual AM graph branches remain covered by the exact v4 interval replay. These lemmas are a possible shorter starting point for later analytic closure; no such closure is claimed here.
