# Multivariate strong log-concavity of distinct subword lengths

Agent 2, 2026-12-02. Analytic companion to Vatter's composition rank-unimodality Conjecture 2.6. This is a theorem for length, refined by all letter variables; it is NOT a proof of rank-by-weight unimodality. Independent review and scoped priority pending.

## Setting and theorem

Let X be any finite alphabet, with independent commuting variables x_a (a in X). A host w is a finite sequence of allowed sets (A_1,...,A_n), A_t subseteq X. A word u matches w if it has an increasing embedding into positions whose allowed sets contain the corresponding letters. For k>=0 define P_k(w) as the sum of products of letter variables over DISTINCT matching words of length k, not embeddings. In particular P_0(w)=1 for every actual host, including the empty host. Introduce a formal null suffix bot, with P_k(bot)=0 for all k, including k=0. Suffixes here include the host itself and bot. Write >=_c for coefficientwise dominance.

**Theorem.** For every 0<=i<j, every actual host w and any two suffixes v,s of w (either may be bot),
 
 (P_j(w)-P_j(v)) P_i(s) >=_c (P_i(w)-P_i(v)) P_j(s).     (I)

Consequently, for every 1<=i<=j,

 P_i(w) P_j(w) >=_c P_{i-1}(w) P_{j+1}(w).              (LC)

Generalized subword order over any finite partially ordered alphabet is the special case where A_t is the principal ideal of the letter at position t. For compositions with maximum m, take X=[m] and A_t=[w_t]. Ordinary subsequences are the singleton-set case. Empty allowed sets are harmless.

## Proof

For each a in X, let w_a be the actual suffix after the first position of w allowing a, or bot if no such position exists. Greedy first-letter embedding gives, for k>=1,

 P_k(w)=sum_a x_a P_{k-1}(w_a).

This decomposition counts distinct words exactly once by first letter: after matching the first letter to its earliest possible position, the remainder must and can match the remaining suffix. The sets of matching words are nested under suffix inclusion; hence P_k(w)>=_c P_k(v) for every suffix v.

Prove (I) by induction on i, simultaneously for all j>i and hosts. For i=0, if v is actual then P_0(w)-P_0(v)=0, and the left side is nonnegative. If v=bot and s is actual then (I) is precisely P_j(w)>=_c P_j(s). If s=bot both sides vanish.

For i>=1, first prove (I) for the adjacent-suffix pair w=A v, where A is one allowed set and v actual. For a in A, w_a=v, and for a not in A, w_a=v_a. Therefore, for k>=1,

 P_k(w)-P_k(v)=sum_{a in A} x_a [P_{k-1}(v)-P_{k-1}(v_a)].

If s=bot the desired inequality is trivial. Otherwise each s_b is an actual suffix of v or bot, even when s=w. Apply the induction hypothesis with host v, suffixes v_a,s_b, and indices i-1,j-1. Multiply by x_a x_b and sum over a in A and b in X, using the first-letter decomposition of P_i(s),P_j(s). This gives (I) for the adjacent pair.

Now obtain the suffix cross-ratio inequality for any actual suffix v of w:

 P_j(w)P_i(v)>=_c P_i(w)P_j(v).                         (CR)

Sum the adjacent-pair increment inequalities along the chain from w to v with s fixed at v. All terms telescope, with equal P_j(v)P_i(v) on the two sides. For v=bot, (CR) is trivial.

To finish the induction for arbitrary actual v,s, if s is a suffix of v, telescope the adjacent inequalities from w to v with s fixed. Otherwise v is a suffix of s, since suffixes of one host form a chain. In this case subtract the right side of (I) from its left side and split the difference as

 [P_j(w)P_i(s)-P_i(w)P_j(s)]
 + [P_j(s)P_i(v)-P_i(s)P_j(v)].

Both brackets are coefficientwise nonnegative by (CR). If v=bot, (I) reduces to (CR); if s=bot it is trivial. This closes the induction for all i.

Finally, for 1<=i<=j expand P_i(w) and P_{j+1}(w) by first letter. The difference in (LC) is

 sum_a x_a [P_j(w)P_{i-1}(w_a)-P_{i-1}(w)P_j(w_a)],

which is coefficientwise nonnegative by (CR) at i-1<j. This proves the theorem.

## Consequences

* Arbitrary nonnegative letter weights give numerical strong log-concavity of the distinct weighted length counts. For strictly positive weights, (CR) gives a nondecreasing likelihood ratio as length increases on the common support of the two suffix length distributions. After normalization this implies stochastic dominance (including the usual support extension at the large-length end).
* Setting x_a=q^a for compositions gives coefficientwise strong q-log-concavity of the fixed-number-of-parts rank polynomials. Here k indexes the number of parts, not the total weight. More generally any monomial substitution with nonnegative exponents preserves the coefficientwise inequalities.
* For any number h of words and fixed combined content, their length vector can be balanced by unit transfers. If a length vector has i<=j with j-i>=2, (LC) replaces P_i P_j by the coefficientwise greater P_{i+1} P_{j-1}; the other factors are nonnegative. Thus the product of P's is coefficientwise Schur-concave in the length vector (with nonnegative lengths). For fixed total length and combined content, the balanced ordered length vector maximizes the number of matching ordered h-tuples. This interpretation includes zero lengths and coefficients that are zero. With h=2 the paired-length counts are symmetric and unimodal for each prescribed combined content.

## Limitations and prior comparison

Suffix nesting is essential in (CR): for composition host (1,1,2,1,1), length counts are (1,2,3,4,3,2); deleting its interior 2 leaves (1,1,1,1), with counts (1,1,1,1,1). The successive ratios at lengths 3 and 4 are 4 then 3, contrary to (CR). Likewise (LC) does not give the total-weight rank unimodality of sum_k P_k(q,q^2,...), because the length index is not weight and summing the slices need not preserve unimodality.

Chase's numerical log-concavity of ordinary distinct-subsequence counts (1976) is known, and Vatter's recent weighted-average proof of that numerical inequality was consulted (August 2026, see his arXiv search results under distinct-subsequence log-concavity). No novelty claimed for that numerical case. The claims here are the full coefficientwise strong inequality, the stronger suffix-increment invariant, and the arbitrary position-wise allowed-set generalization. Priority remains to be scoped against the subsequence and generalized subword literature. This is not a new complete solution to the original Conjecture 2.6.

## Exact independent regression

`python sims/multivariate_length_agent2.py` from the problem folder: builds literal matching-word sets independently of the recurrence, then checks every coefficient of (I) and (LC). Exhaustive all length <=4 allowed-set hosts on two letters, all length <=3 hosts on three letters, plus 150 seeded hosts on 2,3,4 letters with lengths 4..7. 1,076 hosts; 359,355 increment inequalities; 5,298 strong LC inequalities PASS. The all-order result follows from the proof, not enumeration.
