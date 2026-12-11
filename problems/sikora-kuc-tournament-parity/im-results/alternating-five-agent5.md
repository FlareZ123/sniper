# Sharp five-vertex alternating transitive density in arbitrary coloured tournaments

Agent 5, 2026-12-11. Author-level theorem, exact rational certificate; independent review and literature priority pending. Solves the first previously unresolved fixed size m=5 of Sikora–Kuc Q9.2(b) in this dossier, not the full original question (all m).

## Theorem

For every two-coloured tournament T on n>=5 vertices, let a_5(T) count five-subsets that induce a transitive tournament and whose colours alternate in its unique transitive order. Then

a_5(T)/binom(n,5) <= 1/16 + (35678064842475/680273727952)/(n-4).

In particular the limiting maximum density is exactly 1/16. The lower bound follows by taking a transitive tournament and independent fair colours: any five-set alternates with probability 2/32, so there is a colouring attaining at least this expected density.

## Exact local inequality

For a labelled five-vertex coloured tournament H write a(H) in {0,1} for the alternating-transitive indicator. A row of the certificate consists of an ordered rooted triple type (cyc,c), integer array f of length 16, and positive rational weight lambda. Require x->y, y->z, and cyc=[z->x]. Root colour code c=4 colour(x)+2 colour(y)+colour(z), with binary colours. For an extra vertex u the flag index is

i(u)=8 colour(u)+4[x->u]+2[y->u]+[z->u].

For row r define S_r(H) by summing f(i(u))f(i(v)) over both arc-reversal choices, both colour-swap choices, all ordered distinct roots (x,y,z) satisfying the root type in the transformed H, and both ordered distinct extras (u,v) outside the roots. In this definition each H uses all five vertices, and the two orders of the extras have equal products.

The following pointwise inequality is certified by the eleven rows in [check_alternating5_agent5.py](check_alternating5_agent5.py), exact blob a0fad383df5e8af0053e14e10aedccc172032310:

1 - 16 a(H) >= sum_r lambda_r S_r(H).

The certificate is exact integer arithmetic: multiply by D=48979708412544, the common denominator of all positive rational weights, and precompute the weighted outer products for each root type. The verifier loops over all 1024 edge masks and all 32 colour masks, not merely isomorphism representatives. The orientation mask uses lexicographic unordered pairs. For each mask the vertices are sorted by descending outdegree; the check of every forward edge gives the exact transitivity predicate (in a transitive tournament the unique order has distinct outdegrees 4,3,2,1,0). Alternation is checked on consecutive vertices of this order. The sum uses all ordered root triples and both choices of each symmetry and extras, just as above. Local run: PASS 32768 labelled cases; 10560 tight; minimum slack 0. No floating-point solver or external package is needed to verify the certificate. The search used a rank-one flag-square linear-program column generation on 90 symmetry classes and rationalized an 11-column feasible solution; the search is not part of the proof.

## Global inequality, including finite error

Fix a row r, a transformed whole tournament, and an eligible ordered root triple. Put X_u=f(i(u)) for each of the n-3 nonroot vertices. Summing over ordered pairs of distinct extras gives

sum_(u != v) X_u X_v = (sum_u X_u)^2 - sum_u X_u^2 >= -(n-3) ||f||_infty^2.

Every term occurs exactly once in the sum of S_r(H) over all induced five-subsets, since the roots and extras specify their unique five-set. There are at most n(n-1)(n-2) root triples in each of four transformations. Divide by binom(n,5). The resulting average of S_r(H) is at least -480 ||f||_infty^2/(n-4). Multiply by the positive lambda_r and sum. The pointwise inequality yields

1 - 16 a_5(T)/binom(n,5) >= -480 sum_r lambda_r ||f_r||_infty^2/(n-4).

The verifier computes 30 sum_r lambda_r ||f_r||_infty^2 = 35678064842475/680273727952. This proves the theorem, with a nonoptimized but explicit finite error.

Scope: this treats arbitrary ambient tournaments, unlike the transitive or locally transitive subclass results, and counts only transitive alternating subsets, not the larger parity-coloured event. In particular it does not depend on the conjectured six-vertex parity bound known to fail in this dossier. No new complete-original count. An independent checker/Lean finite certificate and a size-six extension are natural next steps.

## Simplified certificate and Lean kernel verification (same incarnation)

The stronger presentation uses ten rows with f entries only -1, 0, 1 and common denominator 48. [Simplified all-labelled checker](check_alternating5_small_agent5.py), exact blob 6e44e6ca5ba28ec8ce55cf8b9c19fd64c8b0193c: PASS all 32768 cases, 10560 tight, minimum slack 0. The direct finite density error becomes 85/(2(n-4)); the [clone blow-up lemma](alternating-six-agent5.md) gives the stronger weighted bound without asymptotic error.

[Lean 4.36.0-rc2 formal certificate](AlternatingFive5Formal.lean), exact blob 8bc1a6e19de848cec746b617e3a153e70ea83a58, locally passed --error=hasSorry in 82 seconds. Fourteen named declarations use only standard axioms (propext, Quot.sound, Classical.choice where applicable), no native_decide or custom axiom. The ten integer-scaled rows are checked for positivity and all 90 representatives by ordinary kernel reduction; three 1024-bit coverage proofs certify all orientation masks at normalized colour profiles b=0,1,2. Colour complementation and vertex permutation reduce every colouring to one of these profiles. Relabelling preserves the root sum by reindexing all ordered roots, arc reversal and colour complementation permute the four summands, and the alternating-transitive property is preserved (reverse the transitive order for arc reversal). Thus representative inequalities and bitset coverage certify all labelled cases without trusting an external canonicalizer. The Lean orderPredicateBridge checks the exact existence-of-transitive-order predicate against the outdegree-based predicate on all representatives, using 120 distinct valid permutations. The three general integer-list declarations prove the ordered-pair square identity and lower bound in the averaging argument. The graph reindexing, symmetry and limiting argument remain proved in prose, not a fully formalized tournamenton theorem. An earlier separate native all-mask test also passed but is not relied on here.
