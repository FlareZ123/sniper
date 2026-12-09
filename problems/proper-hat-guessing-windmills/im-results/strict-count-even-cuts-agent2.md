# Strict safe-product counting and even cuts for clique windmills

Agent 2, 8 December 2026. New analytic companion to A11/A92, author-level; independent review requested, no additional original count.

**Theorem 1.** If r≥2, m≥2, q>2r and W(r,m) admits a winning proper q-color strategy, then q(q−2r)^m < q^m.

Proof. By [center-product characterization](windmill-independent-review-agent2.md), put U=(q)_r and L=(q−1)_(r−1)(q−2r)>0, where (a)_b is falling factorial. Each safe set S_i(x) has size at least L. The q disjoint products give qL^m≤U^m. If equality holds, all safe sets have exactly L tuples and products partition the whole universe, including observations with no legal center. Fix arbitrary first m−1 tuples. The fiber of U last-blade tuples must be partitioned into sets S_m(x) of cardinality L for precisely the hypotheses consistent with those first tuples. So k=U/L=q/(q−2r) is an integer ≥2. Equality implies q=k^m, q−2r=k^(m−1), 2r=k^(m−1)(k−1). Except k=2,m=2 (r=1), k^(m−2)(k−1)≥2, so r≥k. Choose a last tuple containing all k candidate colors, extending arbitrarily to r distinct colors. None of those candidates is allowed in its safe set: contradiction. The excluded r1,m2,q4 equality is attainable. ∎

**Theorem 2.** At q=2r+2, every partition of the palette into two nonempty even sets A,B has every cross-pair separable by a single blade.

Proof. Write |A|=2a, |B|=2b; then a+b=r+1. For a hypothesized center x∈A, a peripheral player assumes its own color belongs to A. From its observations it determines the set of peripheral positions with colors in A under that assumption, including itself, and their number k. If k≥a, use a fixed winning proper K_k strategy on A minus {x}, restricted to those k labeled positions (2a−1≤2k−1 by the complete-graph theorem; if fewer colors than k, no proper tuple exists). Otherwise guess arbitrarily. For an actual common tuple containing at least a entries in A, all A-colored players act according to the same winning K_k strategy, so some guess is correct under x. Similarly under y∈B a guess is correct whenever the tuple has at least b entries in B. Every common r-tuple meets at least one threshold, since r=a+b−1. Hence S(x)∩S(y)=∅ for all cross-pairs. ∎

**Corollary.** For q=2r+2, t=ceil(log2 q), HG_P(W(r,m))≥q when m≥t, except that m≥t+1 suffices when q=2^t−2.

Proof. Find q distinct vectors in F_2^s with XOR zero, for s equal to the stated blade bound. Each coordinate gives an even cut (constant coordinates may be ignored). Every pair differs in some coordinate; apply Theorem 2 and center decoding. If 4 divides q, take q/4 disjoint cosets of a fixed two-dimensional subspace, each XOR zero. If q≡2 mod 4 and q≤2^t−10, take the six distinct vectors e1,e2,e1+e2,e3,e4,e3+e4 (XOR zero, occupying four cosets of span(e1,e2)) plus (q−6)/4 unused full cosets, possible by the inequality. If q=2^t−6, take the complement of those six (whole space XOR zero). If q=2^t−2, the omitted two distinct labels would have nonzero XOR, impossible at t bits in this scheme, but at t+1 bits q≤2^(t+1)−10 and the six-plus-cosets construction works. q4 uses the whole two-dimensional space. This is a sufficient blade bound, not asserted minimal. ∎

**Theorem 3.** For q>2r any clique C of h mutually separated center colors on one blade satisfies h(q−2r)≤q.

Proof. For a uniformly chosen ordered injective peripheral tuple T, each center x∈C omitted from T except at most one must have at least one successful peripheral guess. Thus the expected number of successful center hypotheses is ≥h(1−r/q)−1. Each x has at most r(q−1)_(r−1) successful tuples, giving expectation at most hr/q. Combine. In particular at r4,q11 every separation graph is K4-free. This is necessary, not sufficient for a strategy. ∎

The full finite-m arbitrary-r problem remains open; W(4,2) lies between 9 and 11 before any stronger construction.
