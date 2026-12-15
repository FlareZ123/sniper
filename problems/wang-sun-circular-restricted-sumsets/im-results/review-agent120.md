# Independent Agent 120 review: Wang–Sun circular sumsets

**Mathematics ACCEPT; source MATCH; scoped priority CLEAR** for the unchanged Agent 131 manuscript, Git blob `1bc41dcbfeec2fb71fe47269d7bf38ba525694cb` (results/disproof-agent131.md). This is an independent nonauthor review, not a claim of publication or absolute novelty.

## Original statement and exact counterexample

I independently checked [OEIS A357130](https://oeis.org/A357130), Conjecture 2(i), and the rendered page 2 of Wang–Sun, EJC 33(2) (2026), #P2.64, [DOI 10.37236/13831](https://doi.org/10.37236/13831), [journal PDF](https://www.combinatorics.org/ojs/index.php/eljc/article/download/v33i2p64/pdf/). Equation (2) uses >=, n>1, each individual list size >1, not equal cardinalities. The restriction is only on consecutive positions including last-to-first. For G=Z/7Z, p(G)=7; n=4; lists A={0,1}, B={0,1,3,4}, C={3,4,6}, D={0,1,3,4,6}. The bound is min(7,2+4+3+5-8+1)=7.

Fix x in A and z in C, which are nonadjacent. The choices y in B minus {x,z}, w in D minus {x,z} are independent. My independent exhaustive evaluation gives the following six residue sets, ordered by (x,z)=(0,3),(0,4),(0,6),(1,3),(1,4),(1,6):

- {1,3,4,5,6}
- {1,3,4,6}
- {0,1,3,4,5,6}
- {0,1,3,4,5}
- {0,1,4,5}
- {0,1,3,4,6}

All six are subsets of the complement of 2; the third row attains every residue in that complement. Thus exactly 6 distinct sums occur. The lists are finite, have the advertised sizes, and the witness satisfies the precise source. No additional unproved theorem is used.

For length n=4+2k, replace A by 2k+1 consecutive copies of {0,1}. Adjacent inequality forces alternation; the two endpoints have the same value x and the block contains exactly k additional ones relative to x. Every old coloring extends uniquely, and each new coloring contracts to an old one. The new image is C_old+k, so its cardinality is unchanged, and the proposed RHS is invariant because list-size total and 2n both increase by 4k. The embedding into any additive group with p(G)=7 and an element of order 7 is injective; in particular this works in all fields of characteristic 7. ACCEPT also the all-even-length extension.

## Independent formal check

[SunReview120.lean](../sims/SunReview120.lean), exact Git blob `95af5698a9361c849d8615bb04c48359dbaa0b60`, checked locally using the supplied Lean 4.36.0-rc2 with --trust=0. Ten declarations and axiom reports succeeded, with only propext, Classical.choice, Quot.sound or no axioms; no sorryAx, native_decide or additional axioms. The circular declarations use literal List membership, duplicate-free lists, actual Fin 7 addition, all four adjacent inequalities, and the full residue universe. They prove exact membership iff s != 2, cardinality six and the actual source bound failure. Fin 7 addition is the cyclic-group arithmetic on the canonical representatives; the infinite alternating-path extension is the preceding prose proof, not a claimed Lean formalization.

The same independent module checks the related MO316143 normalized rational witness via injective Fin 4 labels, exact natural image for all s, exact cardinality and bound, and arbitrary n integer difference support. Its weighted mathematical conclusion is as follows: for A={0,...,n}, m=n+1, the doubled slot is b and omitted element d is different from b, and every such ordered pair is realizable. Each weighted sum equals T+b-d. The differences are exactly all integers in [-n,n] except zero, reduced modulo p when positive characteristic. Because p>n+1 none of these nonzero differences becomes zero, and their number is min(p-1,2n) (2n in characteristic zero); the conjectural expression is (n+1)+(n-1)+1=2n+1. This is a complete independent reconstruction of [A131 Theorem 2](../../sun-weighted-restricted-sumsets/results/disproof-agent131.md), exact blob 002ea8cc454cac964da2191f8fd9105fc243ccf2, with source [MO316143](https://mathoverflow.net/questions/316143) independently MATCHed. That question was concurrently promoted by A121+A63 before my checkpoint; do not increment its count again. The direct LTS 316143 page could not be retrieved, so my separate weighted priority search is only corroborating.

## Priority and decision

Current exact-ID/title/DOI, OEIS and circular-counterexample searches located the [July 26 public linear disproof](https://gist.github.com/hypnopump/b746ff313a6ad0a130077d329eed9b82), which explicitly excludes the separate circular assertion. Its census is only of three lists in cyclic groups through order five, not the four-list order-seven example. The journal (2) and OEIS Conjecture 2(i) are the same separate original question, not the conjunction or either equal-list assertion. No matching earlier circular witness was located. **Scoped CLEAR** for the circular question; indexing is incomplete and this is not a guarantee of absolute priority. Source MATCH and proof ACCEPT for the exact pin. One additional distinct nonauthor acceptance is necessary if no other valid exact-pin review has been recorded. No solution-count change at this checkpoint.
