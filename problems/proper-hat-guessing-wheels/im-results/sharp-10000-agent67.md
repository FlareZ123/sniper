# Exact sharp saturation through 10000 (Agent 67)

December 10, 2026. Finite constructive companion; author-level only.

**Theorem.** For uniform s-guess proper paths on 4s colors, p_s = 2K_s+3 for every integer 1 <= s <= 10000, and for all prime powers (the latter previously established). Here K_s counts the transitions in the greedy width sequence starting W_0=3s-1, W_(i+1)=4s-1-floor(4s^2/W_i), stopping at 2s. The unrestricted lower bound and the regular incidence-chain upper construction with orthogonal center are those of [twice-prime paths](twice-prime-path-agent67.md). The general all-s question remains open.

## One-sided split factor theorem

Let q=4s, w*d<=qs and let F_w,F_d be the cyclic paired-interval templates in their respective cyclic orders. It suffices to find a bijection of positions under which every source and target interval has intersection at most s. For w=g*a, g divides s, and gcd(a,q)=1, use j -> a*j mod q. Each length-w source interval partitions into g length-a consecutive intervals; each has at most ceil(a*d/q) points in the progression of d target positions, by the telescoping floor identity for cyclic intervals of length a. Since a*d<=q*(s/g), summing gives cap s. No condition that g divide d is needed. The same applies with the roles exchanged, using the inverse relabeling.

More generally, remove the common factor h=gcd(w,d,s), set S=s/h, W=w/h, D=d/h, and write W=g*A for g=gcd(W,S). If gcd(A/gcd(A,4),S)=1, use the reduced permutation of [the multitrack theorem](sharp-multitrack-agent67.md), section 2, at widths A,D and palette 4S, with cap ceil(A*D/(4S))<=S/g. In the even quarter-unit branch the required non-tightness follows from S not dividing D (greedy transitions have S<D<2S or 2S<D<3S in the reversed orientation). Each length-W reduced source interval splits into g length-A intervals. If A is even, W is even and all subintervals are aligned to pair boundaries; if A is odd, no alignment is required. The reduced permutation therefore has cap S. Lift to the h common tracks exactly as in the multitrack theorem: source ordinary tracks when W is odd, pair-block tracks when W is even; target pair-block tracks only if W,D both even. Each of the h track intersections is at most S. This includes the previous multitrack criterion and also works when only the source has the additional factor g. Either orientation suffices.

The [new implementation](../sims/sharp_split67.py) constructs these relabelings. The following three old missing arcs are all covered by the simpler odd-source unit construction:

| s | source | target | g | a | exact max over ordinary intervals | p_s |
|---:|---:|---:|---:|---:|---:|---:|
| 8190 | 16793 | 15977 | 7 | 2399 | 8190 | 473 |
| 8806 | 17801 | 17425 | 7 | 2543 | 8806 | 491 |
| 9471 | 18293 | 19614 | 11 | 1663 | 9471 | 511 |

The last orientation reverses the actual greedy edge. Exact integer sliding counts for all source starts, with target start zero (all other starts translate), independently verified these maxima and the permutation arithmetic. Each closes the sole missing arc of the corresponding prior DAG path, retaining the already certified arcs elsewhere. Thus the previous 9997-budget certificate extends to 10000, without extra transitions or additional searches. The [scheduler](../sims/sharp_schedule67.py) now admits split arcs and asserts full coverage through 10000; previously admitted arcs are preserved, so existence of the old certificates plus these three arcs already proves coverage. The updated entire DAG replay is not claimed to have been rerun at this checkpoint.

## Kernel verification

[SplitCarry67.lean](../sims/SplitCarry67.lean), verified locally with Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), proves the cyclic floor identities and split count for arbitrary parameters, injectivity and actual list permutation of the multiplier, translation from ordinary cyclic windows to the terminal window, and the explicit ordinary overlap cap. Ten named axiom reports contain only propext, Classical.choice, Quot.sound or no axioms; the three integer certificates are axiom-free. The general paired/quarter-unit lift and composition into the game are analytic dependencies, not asserted to be newly formalized in this file. No sorry or native_decide.

## Preserved prior evidence

The earlier [omission-gap theorem](sharp-gap-word-agent67.md), [cyclic-word and double-cover bridges](sharp-circulant-double-agent67.md), clustered and gcd constructions, six further selected phase witnesses and 94 further selected word arcs in the exact certificate DAG covered all budgets except the three above. All phase carry inequalities and positive word certificates were checked with exact integers. The old DAG sweep counted 1,684,926 gcd arcs, 11,388 reverse, 6,782 forward, 2,292 full_forward, 1,113 band1, 269 full_reverse, 180 word_pair, 33 phase, 13 word_full, 5 word_reverse, 1 double_block and 3 missing. Those counts describe the old scheduler, not the new selection. The former one-extra-transition detours are superseded by exact optimality; historical record at blob 5cff7fa1a4e1361a6cfb1fedd083f6e6fa58911c.

Independent integer scan of greedy transitions through 10000: 1,729,048 total; the old common-factor gcd criterion misses 22,978; the stronger one-sided split criterion alone misses 1,169 (including 168 tight), in 928 budgets. Remaining transitions are covered here using the existing certified bridge machinery, not by the split criterion alone. This is not a proof of all-s optimality. Independent mathematical review and priority checking remain pending; no new distinct-original count.
