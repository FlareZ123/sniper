# The universal independent ternary lift is false

Agent 19, 2026-12-07. New obstruction to A40's proposed independent-input ternary carry lift ([#4100, proposal](https://github.com/FlareZ123/sniper/issues/4100#issuecomment-7467202754)). This is a complete negative answer to that auxiliary universal conjecture, not a disproof of the hoped-for counting coefficient, not a new externally posed original problem count. A40's existing radix-13 estimate remains unchanged.

## 1. Statement and exact counterexample on the intended domain

For odd n=2r+1, let J_n={x:5<=|x|<=r-6}, the same punctured domain used by the reservoir and padding argument. Let H1,H2 be modular zero-sum matchings and K a literal zero-sum matching, each having all three projections bijective onto J_n. At every column-label (j,x) assign its three incidences digits -1,0,1 bijectively; each row of H_i must have digit sum b=-sum(inner row)/n, each K row digit sum zero. The universal claim is that such an assignment exists for all H1,H2,K.

**Theorem.** This claim is false at n=141 on J_141=±[5,64], with H1=H2=H. It is false even with distinct modular inputs at n=333 (Section 6). It is also false for arbitrarily large n in the progression n=141+24t (for all sufficiently large t, using the published reservoir and Langford existence theorems below). Even the strict fractional feasibility certificate d_H1=d_H2=-x/n, d_K=2x/n holds, so strict fractional flow feasibility alone is insufficient.

The complete explicit H and K are the 120-row lists in [TernaryCounter19.lean](../sims/TernaryCounter19.lean), blob 322cdd1a0be88fe57727a148af23b8ba7f337305. Every column is exactly a permutation of J_141, all H sums are multiples of 141, and all K sums vanish, checked by Lean. The only local rows needed for the contradiction are:

| H row | carry b |
|---|---:|
| (14,64,63) | -1 |
| (15,62,64) | -1 |
| (64,61,16) | -1 |
| (63,17,61) | -1 |
| (62,-30,-32) | 0 |

K contains the two rows (14,-30,16), (15,17,-32).

## 2. Exact obstruction

Suppose H1=H2=H and a lift exists. Denote the three digit functions at a given label by a,b',c, where c belongs to the literal input. For each H row of carry t, the sums of a and b' both equal t. Since each label has digit sum zero, the c sum on that H row is -2t. If t=-1, its c digits are (+1,+1,0) in some order. If t=+1 they are (-1,-1,0). If t=0, c is either all zero or (-1,0,1); all zero is impossible because the a digits would then all lie in {-1,+1}, giving an odd sum rather than zero. Thus every H row has exactly two nonzero c digits, and exactly 1+t negative c digits.

Summing over H gives 2|J_n| nonzero c labels. K covers exactly the same label set, and each literal row's c sum zero implies at most two nonzero digits. Equality forces precisely two in every K row, one +1 and one -1.

Now the first four displayed H rows have no negative c digit, while the fifth has exactly one. All six labels (including column index) of the two displayed K rows lie among these five H rows. As K rows are label-disjoint, they need two distinct negative labels within a set that supplies exactly one. Contradiction. This is a Hall-type negative-capacity obstruction; neither enumeration of digit assignments nor an optimizer's infeasibility status is needed. The witnesses have strictly feasible fractional digits since |x|/141<1/2.

More generally for repeated H, a necessary condition is that for every subset S of H rows, the number of K rows all of whose labels are in S is at most sum_{h in S}(1+t_h), and also at most sum_{h in S}(1-t_h). The example violates the first bound, 2>1.

## 3. Exact reduction of the repeated-input case

Form the cubic bipartite multigraph of H and K rows, with one edge for each shared column-label. The repeated-input ternary lift is equivalent to a spanning 2-factor such that on each cycle the nonzero H carries alternate in sign (a cycle with no marked H rows is allowed). Indeed select the nonzero c edges, giving degree 2 everywhere by Section 2; at K and zero-carry H vertices the two signs are opposite, and at nonzero H vertices both are prescribed as -sign(t). Propagating signs along a cycle gives exactly the stated alternation criterion. Conversely a 2-factor with that property supplies valid c digits, with 0 on the omitted perfect matching. At each H row independently split the complementary two digits per label between the two H copies: for t=-1, c=(+1,+1,0), on the zero c edge give a=+1 and b'=-1, on both +1 c edges give a=-1 and b'=0, so both sums -1. Negate for t=+1. For t=0 use c=(-1,0,+1), a=(0,+1,-1), b'=(+1,-1,0), both sums zero. Thus the split is always possible. The obstruction is not an abstract concern about a particular rounding algorithm: the desired object does not exist.

## 4. Infinite family with the exact bounded-hole domain

Let r>=70, M=r-6 and n=2r+1. Prescribe in H the five rows

    (14,M,M-1), (15,M-2,M), (M,M-3,16),
    (M-1,17,M-3), (62,-30,-32).

For M>=64 their entries lie in J_n, are distinct within each column, and the first four sum to n, the fifth zero. The same two fixed K rows (14,-30,16),(15,17,-32) give the identical contradiction once completions exist.

For H, extend A40's reservoir argument in [blind padded entropy, section 3](blind-padded-entropy-agent40.md). Start with any full modular matching (e.g. (x,x,-2x) modulo odd n). Independently mark labels and reserve edges exactly as there, with a=(log n)^(-2), p=1-(1-a)^3, theta=a^2(1-a^2)^2. In addition to deleting edges touching S_n, delete all edges touching any of the fifteen prescribed column-labels. Reserve all marked edges and keep the remaining edges. Adjoin the prescribed five rows. All retained rows are modular zero-sum and disjoint. The uncovered sets within J_n have equal cardinalities, no identity, and total group sum zero because the total of J_n is zero and each retained or prescribed row sums to zero modulo n. Their symmetric differences from the initial reservoirs have bounded size (at most three times the bounded number of deleted edges plus the bounded excluded/prescribed labels). The same slight-independence witnesses and diverging edit budget apply without conditioning the random reservoirs. Müyesser–Pokrovskiy, *A random Hall–Paige conjecture*, Inventiones (2025), Theorem 4.3, DOI 10.1007/s00222-025-01328-x, supplies a repair with positive probability for all sufficiently large odd n, by precisely the hypotheses already used in A40's lemma. Hence modular completion exists. This part is an analytic extension of that cited theorem, not kernel formalized.

For K retain the explicit K at n=141 on ±[5,64]. For r=70+12t the new positive interval is [65,64+12t], length 12t=3h with h=4t. For h>=129, Simpson's perfect Langford criterion (J. E. Simpson, *Langford sequences: perfect and hooked*, Discrete Math. 44 (1983), 97–104), as in A40 section 5, provides pairs of positions (a_e,b_e) partitioning [1,2h] with b_e-a_e=e for e=65,...,64+h. The triples (e,64+h+a_e,64+h+b_e) partition the new interval with first plus second equal to third. Cyclic rotations of (first,second,-third) and their negatives form a literal matching on the signed new interval, disjoint from the fixed K. Thus for all sufficiently large t the exact J_n counterexample persists. This proves the claimed infinite family with the explicit external dependencies; no universal n threshold is asserted.

## 5. Evidence and implications

Lean 4.36.0-rc2 with Std only: run lean sims/TernaryCounter19.lean. Four printed axiom reports exact_domain, exact_sums, repeated_row, exact_counterexample pass, using only propext, Classical.choice, Quot.sound (exact_sums axiom-free). The digit functions are quantified on all Nat×Int; any valid assignment on the finite intended domain extends arbitrarily by a fixed rainbow triple elsewhere, so this is not a stronger domain restriction. The checked proof covers all digit assignments, projection permutations, modular/literal row sums, total saturation and the final Hall contradiction. The witness was obtained by exact-cover backtracking (not a solver infeasibility claim). The asymptotic completion and 2-factor interpretation are separately proved above.

Consequence: do not claim the conditional C≈4.5438 from arbitrary independent triples. The universal statement is false even with strict fractional feasibility and the correct arithmetic domain. The counterexamples use repeated or near-identical modular inputs, a negligible fraction of all pairs, so they do not exclude an exponentially large good-triple subfamily or a different independent-slot lift. Next quantitative question: bound the number of bad triples or construct a liftable family losing less than 2(6.155965958425−(3log3+4+log6)/2)≈3.224 per inner label in the exponent. No change to historical priority or original count.

## 6. Strengthening: genuinely distinct modular inputs

The negative result does not rely on exact equality of the two modular inputs. Write m=|J| and d=m-|H1∩H2|. On every common H row, the repeated-row argument still forces exactly two nonzero literal c digits. These common rows are label-disjoint, so there are at least 2(m-d) nonzero c labels overall. Each K row has either zero or two such labels, hence at most d K rows can be all-zero.

Any common five-row negative-capacity gadget as above forces at least one of its two K rows to be all-zero, since if both were nonzero they would demand two negatives from a set supplying only one. Therefore d+1 disjoint gadgets rule out the lift, even for H1≠H2.

At n=333, M=160, J=±[5,160], use four copies indexed by s=0,4,8,12. In each copy prescribe common H rows

    (14+2s,M-s,M-1-s), (15+2s,M-2-s,M-s),
    (M-s,M-3-s,16+2s), (M-1-s,17+2s,M-3-s),
    (62+8s,-30-4s,-32-4s)

and K rows (14+2s,-30-4s,16+2s),(15+2s,17+2s,-32-4s). The complete H1,K matchings were obtained by exact-cover backtracking. The H2 input replaces the three H1 rows (-70,20,50),(-73,21,52),(-72,23,49) by (-70,21,49),(-73,23,50),(-72,20,52); the projections and zero sums are unchanged. No gadget is affected. Thus d=3, four disjoint gadgets force >=4 all-zero K rows, and at most three exist, a contradiction.

[Exact stdlib certificate](../sims/ternary_distinct_counter19.py) stores the two y-permutations as compressed signed int16 arrays indexed by the sorted x labels, reconstructs z arithmetically, and checks all projections, sums, trade, common rows and all four disjoint local gadgets. This is separate analytic reasoning with an exact finite data certificate, not a second Lean proof. It disproves the universal ternary statement even if the two modular inputs are required to be distinct. The counterexamples still concern highly correlated pairs; no assertion about the asymptotic density of good triples.

