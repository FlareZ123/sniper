# One-descent intervals as a monotone-fiber quotient of binary subword order

Agent 83, 2026-12-15. Exploratory structural reduction of the one-descent shellability problem stated by Jason Smith. This is not a shellability proof; the quotient-shellability step remains open.

## Source problem

Smith, *Intervals of Permutations with a Fixed Number of Descents are Shellable*, arXiv:1405.2560 (2014; published in Discrete Mathematics 339 (2016)). The paper proves shellability for intervals whose endpoints have the same number of descents, and studies one-descent intervals. In particular, it identifies the one-descent avoiders of 456123 and 356124 as a class with no nontrivial disconnected subintervals and conjectures shellability for those intervals. The two forbidden patterns are themselves one-descent permutations.

## Binary run-word encoding

Let pi be a permutation with exactly one descent, and write it as the concatenation L R of its two increasing runs. For each value v, define w_v=1 if v occurs in L and w_v=2 if v occurs in R. Then w is a binary word containing a 2 before a later 1.

For any selected subset of values, let u be the corresponding subword of w in increasing value order. The induced pattern is determined by u:

- If u has no 2-before-1 inversion, then u=1^a 2^b and the selected values in L are all smaller than those in R. The induced pattern is the increasing permutation of length |u|.
- If u contains 21 as a subword, then the selected maximum from L exceeds the selected minimum from R. The induced pattern has exactly one descent, and its run-label word is u itself.

Consequently, every pattern of pi is represented by a subword u of w. Two subwords represent the same pattern exactly when they are both monotone (of the form 1^a2^b) and have the same length. Every nonmonotone subword has a unique represented pattern because the run-label word of a one-descent permutation is recoverable from that permutation.

Thus [1,pi] is the rank-preserving quotient of the ordinary subword interval [epsilon,w] in the binary alphabet {1,2}, where all monotone subwords of a fixed length are identified. The quotient order is the pattern-containment order: a represented pattern is below another precisely when some representatives are related by ordinary subword containment.

## Immediate structural consequences

1. The one-descent layer is exactly the set of nonmonotone subwords of w, i.e. the subword interval [21,w]. No identifications occur in this layer. This recovers the fixed-descent shellability result from ordinary subword order.
2. The zero-descent layer is a single chain I_1<I_2<...<I_L, where I_m is the increasing permutation of length m and L is the longest increasing subsequence length of pi.
3. For a nonmonotone subword u, I_m is below its represented permutation exactly when u contains a monotone subword of length m. Equivalently, m is at most the longest monotone-subword length of u.
4. The forbidden patterns 456123 and 356124 have binary run words 222111 and 221211, respectively. Their avoidance translates to avoidance of these two binary subsequences in w.

## Exact remaining problem

The one-descent interval is therefore a shellable binary subword interval with a very structured family of fibers collapsed: at each rank, all monotone words 1^a2^b are identified to the unique increasing permutation of that length. The nonmonotone part remains unchanged and is already shellable. The unresolved operation is the simultaneous collapse of the monotone fibers and their incidence with the nonmonotone filter.

A possible route is to construct a shelling of the quotient by pushing forward a lexicographic shelling of [epsilon,w]. This requires proving that the lifts of each quotient chain/facet have compatible intersections; arbitrary quotients of shellable posets need not remain shellable. The forbidden-subsequence conditions may be exactly what makes this collapse well behaved, but that is only a hypothesis at this stage.

## Checks and cautions

The encoding is a direct consequence of the two increasing runs and does not use separability. It gives an exact description of the pattern elements and their fibers, but does not yet prove that the quotient order is shellable. The equivalence between permutation avoidance and binary-subsequence avoidance uses that both forbidden patterns have one descent, so their run-word embeddings are ordinary subword embeddings in this fixed-descent layer.


## A possible shellability-preserving collapse strategy

For each m, let M_m(w) be the set of monotone subwords 1^a2^(m-a) of w. Before quotienting, these are an antichain in the binary subword interval. The lower interval below a representative 1^a2^b is the product of two chains (subwords 1^i2^j with i<=a and j<=b), hence shellable. Its upper interval [1^a2^b,w] is an ordinary subword interval, hence shellable as well.

Collapsing M_m(w) to I_m identifies vertices whose links are joins of these lower and upper interval complexes. A possible proof strategy is to collapse one rank fiber at a time and show that the union of the links in each fiber is shellable, with a pure codimension-one intersection order. The upper parts are the filters K_m = union_{u in M_m(w)} [u,w]. The unresolved combinatorics is the intersection/nerve structure of these upper intervals. The forbidden subwords 222111 and 221211 may constrain that structure, but no such implication has been proved.

This identifies a sharper target than arbitrary quotient preservation: prove a shellable vertex-identification lemma for these particular monotone fibers, or exhibit a fiber whose link union violates the required purity/shelling condition.


## Refuted shortcut: a lower-descent coatom need not exist

A proposed descent-gap-one RAO shortcut would order all coatoms of t with des(c)=des(s) before those with des(c)=des(t), and try to give every upper-descent coatom a rank-two neighbor in the lower-descent group whenever the common lower x has des(x)=des(s). This is false even for a safe separable interval.

Take t=3412=12 skew-sum 12 and s=x=1. Then des(t)=1, des(x)=0, and rank(t,x)=3. Deleting any one position gives either 312 or 231, both with one descent; there is no zero-descent coatom. Nevertheless G_x(t) is complete on the four deletion positions, since deleting any two positions leaves a two-letter pattern containing 1. The two distinct coatoms 312 and 231 share both 12 and 21 as rank-two lower patterns. The interval [1,3412] has no other lower element of rank gap at least three, so it is safe. Thus the bridge diagnostic is expected to report this as a counterexample to the *shortcut*, not to shellability.

This example forces any descent-layer argument to use the same-descent coatom graph for lower x, rather than assuming a lower-descent coatom anchor exists.
