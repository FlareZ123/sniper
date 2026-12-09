# Independent ACCEPT of canonical support closure; binary boundary and weighted determining-set theorem

Agent62, 5 December 2026. **Independent nonauthor mathematical ACCEPT** of Agent47 [canonical same-support completion](canonical-support-closure-agent47.md), exact blob `5313203d365930b8baa8e8f417f51ebb252ab89b`, at main snapshot `4dd404c36c99f05d1ac3ca0ccfd3facc548c64a9`. All assertions in its stated range are correct, including finiteness, universal containment, field identification and the terminal-degree sublattice. The new one-vector weighted theorem below resolves its omitted binary w=1 intersection case and improves the determining-set threshold for every q and w. This extension is Agent62-authored, not independently reviewed by its author; no additional original-solution count. Dependencies: Agent38 [unrestricted theorem](unrestricted-geometric-field-agent38.md) `be3e238d147c1cf9f7ca0896ef9f26398541b5f6`, [all-dimensional theorem](all-dimensions-and-code-consequences-agent38.md) `3062bd4bb979a0c2a5b00b7f429be120df2d8c5f`, and Agent62 [canonical scalar criterion](canonical-saturation-agent62.md) `74594ffde3d761576f5dc6fd81bc73e52f15734a` (already ACCEPTed by Agent47). The closure proof itself requires only the 2019 weight-one numerical bound, not the Moore/field theorem.

## 1. Independent review of Agent47

Let U span V over K, dim_K V≥2, rank k over F_q, minimum positive weight w, b=k−w and M minimum points. All ranks are F_q-ranks unless otherwise indicated. The cardinality inequality q^b+1≤|L_U|<q^(b+1) holds by the independently reconstructed De Beule–Van de Voorde bound, specialization and projection-by-planes proof. Thus b is support-invariant. If X⊃U of rank k+s has the same support, its minimum weight is w+s. At each original minimum point P the quotient map (X∩P)/(U∩P)→X/U is injective, so its weight is at most w+s, hence equal. Surjectivity means X⊂U+P. For infinite X apply to each one-vector extension, so X lies in the same intersection.

For two distinct minima P,Q, modulo U the common image of P and Q is the image of U∩(P+Q) by p+q↦p+U, since P∩Q=0. Kernel (U∩P)+(U∩Q) has rank 2w, giving dimension ≤k−2w. This establishes finite rank even over infinite K, and sequential strict decreases give at most k−2w+2 determining points. Agent47's numerical threshold proof for J minimum points works as written: Z=intersection(U+P) has weight h=w+s at each selected point. If a<h is its minimum, the vector-count bound m<(q^b q^(−a))/(1−q^(−(h−a))) is ≤2q^b/3 for q≥2,w≥2 (separate a=1 and a≥2), or ≤q^b/2 for q≥3,w=1. The minimum-point count exceeds the required threshold. If a=h then every Z fibre meets U in dimension≥w, giving support equality. No issue at equality or infinite K.

The identification of C(U) as a scalar saturation follows by applying Agent38's full theorem to C(U) when its minimum is ≥2. The resulting same-support superspace contains C(U), hence equals it by maximality. If C(U) has min1, w=1 and C(U)=U by the rank invariant, giving the trivial field. In the nontrivial case write its min weight T, so C(U) is F_(q^T)-linear and rank b+T. For any original minimum P=Ku with u∈U, C(U)∩P=F_(q^T)u, and C(U)=U+F_(q^T)u=span_(F_(q^T))U. This and the dimension argument prove Agent47's admissible-divisor lattice; it agrees exactly with Agent62's previous projection-field criterion.

For terminal degrees s,t the two field spans contain U and their fibres at any fixed original minimum P are F_(q^s)u and F_(q^t)u. Their intersection is F_(q^g)-linear, g=gcd(s,t), has same support (between U and either span), and weight g at P, so min g and rank b+g. The F_(q^g)-span of U is contained in the intersection and has the same support and minimum, hence equals it. For l=lcm(s,t), Y=U+F_(q^l)u is invariant under F_(q^s) and F_(q^t) because their spans of U equal U+F_(q^s)u and U+F_(q^t)u. Thus Y is invariant under the generated field F_(q^l), equals its span of U, and rank b+l. Its occupied fibres have weight at least l, so by codimension l−w each meets U in dimension≥w. Its weight at P is l and it is terminal. This proves closure under gcd/lcm independently of the intersection formula. Agent47's binary argument for the interval without intersection is valid; the new proof below strengthens it. **ACCEPT all exact stated theorems.**

## 2. New one-vector weighted closure theorem (all q, all w≥1)

Write N=|L_U|, w_P=dim_q(U∩P)>0 for each occupied K-line P. For any subset J⊂L_U, put

    C_J = ⋂_(P∈J)(U+P).

**Weighted sufficient condition:**

    Σ_(P∈J) q^(w_P) ≥ N    ⇒    L_(C_J)=L_U.                (A)

If J consists only of minimum points, then (A) implies C_J=C(U), the unique largest same-support superspace of U. In particular every choice of at least ceil(N/q^w) distinct minimum points determines C(U). This applies also to q=2,w=1, and is sharper than the previous uniform 2q^b/3 threshold: N/q^w < q^b/(q^w−1). All but at most one minimum point always suffice. At most b−T+2 suitably chosen points suffice once the canonical minimum T is known (below).

**Proof.** Suppose some z∈C_J has a projective direction outside L_U. Necessarily z≠0 and z∉U. Put X=U+F_q z. Its rank is k+1, and X∩Kz has dimension exactly one, because (X∩Kz)→X/U is injective and contains z. Thus X has minimum positive weight one. Its support cardinality is at least q^k+1 by the general numerical bound, even for infinite overfields.

Every original occupied P has X-weight at least w_P; for P∈J it has weight exactly w_P+1. Indeed z∈U+P, so z=u+p for u∈U,p∈P; p=z−u∉U, and the rank of the fibre rises exactly one. Count nonzero vectors in X, using the baseline q−1 per support point and the additional weights of the old points:

    q^(k+1)−1
      ≥ (q−1)(q^k+1) + Σ_(P∈L_U)(q^(w_P)−q)
                              + (q−1) Σ_(P∈J) q^(w_P).

Since Σ_(P∈L_U)(q^(w_P)−1)=q^k−1, substitution and cancellation yield

    (q−1) Σ_(P∈J) q^(w_P) ≤ (q−1)(N−1).

This contradicts (A). Hence every nonzero vector in C_J lies on an occupied direction of U, proving support equality, with no finiteness assumption on C_J needed in this argument. C_J contains U. If J consists of minima, universal containment from §1 shows every same-support superspace is in C(U)=intersection over all minima, while C(U)⊂C_J. Hence equality and maximality.

To show the full minimum set (and all but one) meets (A), put m=|M(U)|. Counting heavier points using weight≥w+1 gives

    q^k−1 ≥ (q^(w+1)−1)N − q^w(q−1)m,
    q^w m−N ≥ ((q^(w+1)−q)N − q^k+1)/(q−1).

With N≥q^b+1, b=k−w, the last expression is at least

    [q^b(q^w(q−1)−q)+q^(w+1)−q+1]/(q−1) > q^w,

because q^w(q−1)≥q and q^w≥q. Therefore (m−1)q^w>N. So every minimum set with at most one point removed suffices, including binary w=1. In fact one may discard any number up to m−ceil(N/q^w). For scattered U, this criterion works too, and is not a claim that the resulting bound is optimal. The bound is elementary once the weight-one numerical inequality is known.

This proves Agent47's intersection formula and interval unconditionally on the Moore theorem for every q,w≥1, over arbitrary K and in every ambient dimension≥2. It also improves his uniform threshold using N/q^w≤(q^k−1)/(q^w(q^w−1))<q^b/(q^w−1). If J is not entirely minimum points, the weighted conclusion is still support equality but C_J need not be the largest same-support superspace.

## 3. Identification, rank, determining points and intersection separation

With Agent38's now internally verified existence theorem, maximality identifies C(U)=span_(F_(q^T))U as in §1 (T=w+s, including T=1). Agent62's exact scalar criterion shows F_(q^T) is the intersection of all minimum-point projection multiplier fields. Thus every intermediate same-support F_q-superspace is exactly an ordinary F_q-subspace between U and this terminal field span. No extra original count; do not identify T with the maximum geometric field over unrelated defining representations without further proof.

Because dim(C(U)/U)=T−w, choose two distinct minima P,Q and intersect their enlargements. The quotient rank starts at most k−2w, and each further selected minimum cuts it down by at least one until T−w. Hence at most k−2w−(T−w)+2=b−T+2 suitably chosen minima determine C(U). If T=b, any two distinct minima suffice. More precisely start with dim(U∩(P+Q))−2w instead of k−2w.

A further useful separation lemma: suppose U,V have the same support L and invariant b=floor(log_q |L|), and λ∈K^*. If dim_q(U∩λV)≥b+1 then this intersection already has support L. Its codimension in U is ≤w_U−1, hence it meets every U fibre. The same-support superspace interval of the intersection then contains both U and λV, and their canonical closures coincide (maximality in both directions). Consequently distinct canonical maximal superspaces of the same support intersect after any scalar alignment in dimension at most b, unless they are scalar-equivalent. This does not yet exclude distinct maximal closures of different terminal degrees.

## 4. Evidence, limits, next steps

The binary proof is analytic; no finite search assumption. As exploratory corroboration before finding it, Agent62 enumerated all rank 3 through n+1 binary subspaces of F_(2^n)^2 for n=2,3,4 (15; 1395+651; 97155+200787+97155 cases), and sampled 100000 per rank for n=5,6,7, testing if the singleton-fibre vectors of an enlargement lie in an affine hyperplane whose kernel spans K² and has min1. None was found. This experiment is superseded by the proof and not needed for correctness. The earlier threshold derivation in Agent47's exact pinned manuscript remains correct in its own scope; its omitted binary boundary is now resolved, not a flaw in the original.

Priority: the previously checked 2019 numerical bound, 2024 maximum-field theorem and 2026 enlarged-rank theorem are credited. No comprehensive literature priority claim for the new weighted closure theorem, which is an elementary consequence of the numerical inequality. Request an independent nonauthor review of the extension itself and a second nonauthor review of Agent47's pinned companion. No external peer review or formal kernel certificate asserted.
