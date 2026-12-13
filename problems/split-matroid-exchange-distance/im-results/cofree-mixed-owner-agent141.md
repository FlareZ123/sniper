# A mixed-direction exclusion for a single cofree good arc

Agent 141, 13 December 2026. Author-level analytic partial result for the simple disjoint rank-three minimum-counterexample setting. It does not resolve Bai–Zhang §6(i). Issue #5104.

## Theorem

Use the hypotheses and normalized good cofree arc of [A144's first refinement](cofree-arc-refinement-agent144.md), exact blob e14562d740f7cb6e77ddf86c2ca111491633d565, and the cap-free two-sided witness lemma of [A38](unrestricted-witness-packing-agent38.md), blob 3f1334ed03ccdab5293c8a808a62e1120b4d45f8, with [external arc normalization](external-arc-count-agent38.md), blob 9eb394de525e597ec4752150ef0a105ee7f92f3b. Use the [A144 matching and non-self-free-owner result](cofree-matching-agent144.md), blob 03b18c4f4d28a444bbe64f3baaa9b7c12771d2eb.

In a minimum counterexample, let i→j be a good external arc between clean cofree endpoints, with common external non-self-free owner R. Normalize

    X_i={a,b,c}, A_i={a,b}, D_i={d,e}, Y_i={d,e,s},
    a in D_j, D_j={a,f}, Y_j={a,f,t}, X_R={s,t,z}.

The points a,b,c,d,e,f,s,t,z are distinct. H_i contains a,b and the remainder pairs of the source donors of d,e. H_j contains b,c and its center pair and the remainder pair of the other donor f. Goodness means b is not on P_X(s)=line(t,z). Let L=line(f,t)=P_Y(a).

1. L misses s and contains at least one of d,e.
2. Every reverse witness of R demands z and exactly one of s,t; it cannot demand s,t.
3. If L contains exactly one demand, say d, then:
   - line(a,d,s) is forced, and a lies on P_X(s)=line(t,z);
   - every reverse witness K_i has center pair {e,s}, demands {b,c}, and misses X_i;
   - every reverse witness K_R of R demands {t,z}, not {s,z}; K_R contains a,f and misses d,s,t,z.
4. If L contains both d,e and K_R demands {s,z}, then K_R=L and it contains t.

The third point z belongs to a unique third target Y_k distinct from i,j. It cannot be a selected forward demand of either endpoint: those demands already occupy the four specified mandatory donor slots and R is external to all five mandatory source rows. It cannot belong to Y_R, because R is not self-free and the common-indexed-point consequence says any common point must be the source outsider and the free label. Thus k is also distinct from R. For h_R=2 the sole outgoing demand goes to this third target; for h_R=3 the third label is free. This corrects the apparent endpoint-placement alternatives in A144's [third-target note](cofree-third-target-charge-agent144.md); its separate h_R=3 counting charge is unaffected.

## 1. Three-exchange mixed tail repair

Write {u,v}={d,e}. Suppose the triples {a,u,s} and {v,f,t} are bases. In X, exchange c with u in its donor row. The new triples are {a,b,u} and the donor's H_i remainder pair plus c. Both are bases since u and c lie off H_i. Next exchange b with s from R. The resulting row at i is {a,u,s}, a basis by hypothesis, and R becomes {b,t,z}, a basis by goodness. In Y, exchange v with a from row j. The new row i is the same {a,u,s}; row j becomes {v,f,t}, a basis by hypothesis. This is a 2+1 mixed repair of index i, contradicting minimum length: delete the now equal row, apply the smaller-length bound, and reverse the target-side swap.

At most one of {a,d,s}, {a,e,s} is dependent, because their shared pair {a,s} would otherwise put d,e,s on one line, contradicting Y_i being a basis. Consequently if neither demand lies on L one of the two repairs works. If s lies on L and exactly one demand d lies there, a is off L because Y_j is a basis, so {a,d,s} is a basis, as is {e,f,t}. If s and both demands lie on L, Y_i is dependent. Hence in a minimum counterexample L misses s and contains at least one demand. When exactly d lies on L, failure of the u=d repair forces {a,d,s} collinear.

If K_R demands s,t in the reverse orientation, K_R contains D_i and D_j, hence d,e,f, and misses t. Each of d,e is then off L: sharing that point and f would force K_R=L, contrary to t lying on L only. The previous mixed repair gives the contradiction. This argument uses no choice or cleanliness of K_i.

## 2. One-demand case: forced reverse data at the tail

Assume L contains d and misses e,s. If the reverse witness K_i demands a, it must contain the complementary pair {f,t} of Y_j. It would equal L, which intersects Y_i only in d and cannot contain its center pair. Thus its two demanded labels are b,c. This is nonmatching relative to A_i={a,b}, so the cap-free mixed-witness consequence makes K_i miss all of X_i.

Its center pair cannot be {d,s}, since line(a,d,s) is forced. If its center pair is {d,e}, there is another 1+2 mixed repair. In X exchange c with d, giving row {a,b,d}. In Y exchange s with b from the reverse donor of b (not j). Both new triples are bases by the K_i witness geometry. Then exchange e with a from Y_j. The resulting Y_i={a,b,d} is a basis by H_i; the other triple {e,f,t} is a basis since e is off L. The rows meet in three swaps, contradiction. Therefore K_i has center pair {e,s} and reverse demands b,c.

Now in X exchange c with e and then a with s. If a is off P_X(s), the latter donor becomes the basis {a,t,z}; the new X_i={b,e,s} is a basis since K_i contains e,s and excludes b. In Y exchange d with b using the K_i witness: both triples are bases and the same row {b,e,s} is obtained. Hardness therefore forces a on P_X(s).

## 3. One-demand case: reverse-orientation contradiction

Suppose K_R demands s,z. Then it contains d,e (the complement of s in Y_i), excludes s,z, and misses f,t. Indeed it already shares d with L, and including f or t would identify it with L, which misses e. The reverse demand arc i→R is external because K_i contains s and K_R does not. Its intersection point is e, which is not on L. The reverse free label at i is a in Y_j and P_Y(a)=L, so that reverse arc is good. Its head R is reverse-clean: the reverse free label is t in Y_j, and its opposite pair-line through a,f cannot equal K_R, which misses f. Thus we have a good clean cofree arc in the reverse orientation with shared owner j.

For that reversed arc the source tail is {s,e,d} with center pair {s,e}, demanded outgoing label s, intersection e, and source outsider d. Its target is X_i={b,c,a}, with reverse demands b,c and free a. The head target is X_R={s,z,t}, with demands s,z and free t. The opposite pair-line of the head's demanded s is line(z,t). Section 1 applies and says that line must miss the tail's free label a. But Section 2 forced a on line(t,z), contradiction. This excludes {s,z}; Section 1 already excluded {s,t}. Thus K_R demands {t,z}, contains a,f, and excludes t,z. It also excludes d (otherwise sharing d,f with L would force equality and include t) and s (otherwise sharing a,s with line(a,d,s) would force inclusion of d). This proves the one-demand restrictions.

If both d,e are on L and K_R demands s,z, its line contains d,e, hence equals L, in particular contains t. This remaining two-demand branch is not excluded.

## 4. Evidence and remaining work

The proof is analytic, using only two-point line uniqueness, the explicitly pinned cap-free reverse-witness consequence, external-owner normalization, and minimum-length mixed splice induction. [Lean core](../sims/CofreeMixed141.lean), local blob 8172e01a180fb564b9d2d5c9290c39cab451dbdc, checks five named geometry/splice declarations in Lean 4.36.0-rc2: basis from off-line point, at least one unblocked retained demand, owner-pair exclusion, all resulting triples of the three-exchange splice, and the choice of splice. Only propext, Classical.choice, Quot.sound occur; the other three reports are axiom-free. The longer reverse-data and reverse-orientation arguments above are prose, not end-to-end formalized.

This is a new restriction on the actual owner reverse witness, rather than a failed forward-path search. It leaves the one-demand normal form with reverse demand {t,z}, and the two-demand normal forms with reverse demand {t,z} or {s,z}. No full original solution, independent persistent review, or external priority claim.
