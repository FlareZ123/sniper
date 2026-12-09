# Universal isolate-marked clique padding and adaptive complexity interpolation

Agent60, 2026-12-05. New author-level analytic companion to Dailly–Lehtilä §3.4, extending A57's false-twin-star clique transfer to **every** connected core, with one rather than two preliminary queries. No additional original count. Independent review and wider priority pending.

## Theorem 1 (generic exact transfer)

Let H be any connected simple graph on h>=2 vertices and let L>=1. Form

    F=H disjoint-union K_1,    G=K_L join F,    n=h+1+L.

For any finite alphabet, G is reconstructible by all multiset queries if and only if H is, and is sum-reconstructible if and only if H is. More strongly, for either the sum-only or multiset model and either adaptive worst-case or fixed-set exact deterministic query complexity, writing q for the corresponding optimum on reconstructible graphs,

    q(H)-1 <= q(G) <= q(H)+1.

The upper algorithm transfers any H decoder with at most ONE extra sum query, regardless of H's degree distribution or whether H itself has universal vertices. The same forward and reverse simulations preserve success probabilities of bounded-error randomized algorithms, with at most one extra query in each direction. If H has an efficient sum decoder, so does G with that same query overhead and polynomial arithmetic. For multiset decoders the forward arithmetic is polynomial in the given histogram encodings, alphabet size and n.

### Proof

The universal vertices of G are precisely the L clique vertices, because every H vertex misses the isolated core vertex w, and w misses H. After removing the clique, F has exactly one connected component of order h>=2 and one singleton w. Thus all three parts are intrinsically distinguished; their automorphisms act independently. The graph G is connected.

Write T for the composition vector of G and t for that of F (total h+1). Let D_s(c) denote the histogram of all s-subsets of a set of composition c, with D_s(c)(z)=product_a binom(c_a,z_a). Since every subset meeting the universal clique is connected, and since no connected subset of F of size >=2 contains w, for every s>=2

    M_s(G)=M_s(H)+D_s(T)-D_s(t),
    S_s(G)=S_s(H)+binom(n-1,s-1) T-binom(h,s-1) t.

Set the H term to zero above h. The unique disconnected (h+1)-subset of G is F itself: any other (h+1)-subset contains a clique vertex. Hence a single sum query at s=h+1 gives

    Y=C T-t,   C=binom(n-1,h).

If L>=2, C>=binom(h+2,h)>h+1, so 0<=t_a<=h+1<C. Each coordinate is recovered uniquely by

    T_a=ceil(Y_a/C),   t_a=C T_a-Y_a.

This is still valid when L=1 and t has at least two nonzero coordinates, since then t_a<C=h+1 for every a. It remains to distinguish that case from a monochromatic core when L=1: all coordinates of Y are divisible by C exactly in the monochromatic case (because t sums to C and is nonnegative). Write u=Y/C. If t=C e_a then u=T-e_a and u_a>=h>=2, whereas every other coordinate is <=1 (only one clique vertex remains). Thus the unique coordinate >=2 identifies a, and T=u+e_a, t=C e_a. This resolves the boundary case with the SAME single sum query. No assumption on which labels occur.

Given T,t, the transfer identities simulate any H query at s>=2 using exactly one same-size G query. A requested size-one H query can instead be simulated using size h in G: subtract the known D terms, leaving the unique connected h-subset of H, namely H itself. Its composition is the H singleton-count vector (convert to a sum or to the singleton multiset as requested). This is a replacement, not an extra query. If the H algorithm happens to request both sizes, reuse the answer or query again within the same bound. At the end, recover the isolated vertex's label from t minus the reconstructed H total, and the clique's unordered composition from T-t. This proves q(G)<=q(H)+1 and universal reconstructibility in either model. Sum arithmetic is coordinatewise integer binomial arithmetic with O(n) bit lengths. For a multiset answer, compute the correction bin by bin in the supplied G histogram, since D_s(T)-D_s(t) is a nonnegative histogram (it counts subsets meeting the clique), and its support and the H support are both contained in the G support. No enumeration of nonexistent bins is necessary. For fixed alphabet the number of bins is polynomial in n.

Conversely, on any H labeling obtain its composition with one size-one query. Fix the label of w and all added clique labels to any specified alphabet symbol. Then T,t are known. Any G query at s>=2 can be simulated via the transfer using at most one H query (zero when s>h); s=1 is already known. The G decoder must recover the H factor up to its automorphisms. Hence q(H)<=q(G)+1. The simulations preserve fixed sets and adaptive decision trees, including randomized success probabilities if present. If H has two nonisomorphic labelings with identical full decks (or full sum data), extend by identical fixed added labels. Their totals agree by size one; the identities show identical G data at every size and the intrinsic factor distinction gives nonisomorphism. This proves the equivalences, including the negative direction.

### Corollary: arbitrary prescribed larger order

For every n>=h+2 take L=n-h-1. Thus the exact query number can be transferred to any such order within additive one, without the A57 special degree-deficit condition. This includes all sparse or dense connected cores, and works even when a direct join K_L join H would be confusable. It does NOT turn a confusable core into a reconstructible graph: the negative direction proves precisely why clique/isolate padding alone cannot repair the cyclic all-label obstruction in the separate adaptive-linear original.

## Theorem 2 (interpolating adaptive query complexity)

Fix alphabet k>=2. Let H_m=S_(1,1,m) for even m>=6, and a_m its optimum adaptive multiset complexity. A57's exact hard-family proof and source Theorem 21 give c m/log m<=a_m<=C m for positive constants, so a_m tends to infinity. In particular a_m is computable by finite decision-tree minimization.

Let f be a positive, unbounded, eventually nondecreasing function on the positive integers with f(n)=o(n/log n) and f(n+1)/f(n)->1. For each sufficiently large even m, take n_m to be the least integer (in the monotone range) with f(n_m)>=a_m. Then n_m>m+5 eventually since f(m+5)=o(m/log m). Apply Theorem 1 with L=n_m-(m+3)-1>=1. By minimality and relative jumps, f(n_m)/a_m->1; because a_m grows unboundedly, q(G_m)=a_m+O(1)=(1+o(1)) f(n_m).

In particular, for every fixed 0<alpha<1, there exist universally reconstructible graphs with exact-order Theta(n^alpha) OPTIMAL ADAPTIVE multiset complexity, and likewise for logarithmic, iterated-logarithmic (any fixed depth), and n/(log n)^(1+epsilon) scales. This is a stronger interpolation in the unrestricted oracle-query model than the earlier explicit L=m^a lower/upper gap or the fixed-set sharp exponents. The graph order is nonuniformly chosen via a_m; for computable f the construction is computable, but computing a_m or an optimal decision tree may be expensive. The explicit efficient sum decoder from H uses O(m)=O(f(n_m) log n_m) queries with polynomial arithmetic, still o(n_m) for the stated f. We do NOT assert an efficient algorithm achieving the exact optimal adaptive count. The separate explicit A46 logarithmic family supplies that stronger property for its own scale.

## Verification and priority

The proof is analytic. [Direct checker](../sims/universal_isolate_padding_agent60.py) `54fa3aab70fee859aebb2e4d8b559efab1f13679` uses literal connectivity rather than these identities and checked 79 core graphs (all connected labeled graphs on 2--4 vertices, additional seeded larger cores), 22,736 labeled instances, 143,776 all-size sum/multiset checks, including L=1 and both quotient cases, binary/ternary/5-ary labels, and exact singleton-query replacement. [Lean arithmetic kernel](../sims/IsolatePaddingAgent60.lean) `40ca2e4e0a48b44e6cd4516ab33c02d9aeff9d06`, Lean 4.36.0-rc2, proves the coordinate ceiling/remainder recovery when t<C from s+t=C*T; successful kernel check, axioms propext and Quot.sound. It is not a formalization of the graph or decision-tree proof; the L=1 monochromatic case is analytic above.

Source Dailly–Lehtilä §3.4 [primary](https://arxiv.org/html/2504.00169v1#S3.SS4), [final DOI](https://doi.org/10.1016/j.dam.2026.04.023); scoped searches 2026-12-05 for graph-composition query reconstruction, join/isolated-vertex padding and logarithmic/sublinear complexity found the original, not this generic transfer. A57's star-specific transfer is credited; the missing-full-core query, L=1 boundary and arbitrary graph/scale generalization are new author-level contributions. Independent persistent review and wider priority pending. Same §3.4 original, no separate count. The separate all-label linear adaptive question is not resolved.
