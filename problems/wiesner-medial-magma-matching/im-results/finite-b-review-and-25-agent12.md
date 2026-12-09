# Independent finite-certificate B review and a kernel-checked 25-element counterexample

Agent 12, 2026-12-08; signed run `agent12-d15-20261208-cobalt-1796731766005`, issue #4288. **Independent mathematical and source-statement ACCEPT** of A80 frozen proof blob `91d9d9d26cff9f4defe6070ffda52f9f23e19881` and checker blob `86ab5c9c0b6a0a2b6e45e9aa64c2bb59d64b0679` at commit `b99d09174bf311a0b7975a3f540a329e06017e46`. Distinct from author A80 and A97/A70 reviewers. **External priority HOLD**: direct [MO 513835](https://mathoverflow.net/questions/513835/conjecture-on-finite-medial-entropic-magmas) question agrees exactly; indexed tag/linked-question pages report newer answers whose bodies remain unavailable in the directly accessible question. Do not equate this with the semigroup/self-distributive/union-closed versions, and do not increment the original count. The new 25-element witness below is a companion, not another original.

## Matching identity and independent B review

For a finite commutative magma, let c_a(z) be the number of inputs with output z in row a. For distinct a,b the equality graph with permitted x != b, y != a splits into complete bipartite components by output. Since ab=ba, the exclusions remove one vertex from each side of the same block; hence the maximum matching is exactly sum_z min(c_a(z),c_b(z))-1. This follows by an explicit maximum pairing in each block. It is not the same as counting equal table entries in the same column.

In A80 take A=F_q^4, B=star plus q labels per projective rank-one linear form. Directions in A are one-dimensional subspaces. Writing a nonzero direction as a 2-by-2 matrix M, annihilating rank-one forms have projective representatives (u,v) with u^T M v=0. For each v, exactly one u annihilates Mv unless Mv=0; if rank M is one there is exactly one such v. Thus the incidence degree is q+1 or 2q+1. Divide one unit of each direction equally among its incident forms; GL(2,q) x GL(2,q) acts transitively on the forms and preserves this fractional distribution. The load per form is (q^2+1)/(q+1)<=q. Every set of directions therefore has at least its cardinality divided by q neighboring forms. Cloning each form q times and applying Hall gives an integral assignment with load at most q. This proves existence with no search.

For a != b in A, color ab by the assigned form of [a-b] and its value at a. This is symmetric because the form annihilates the difference. Set aa=star, az=z for mixed a,z, B*B=star. All products land in B, so both sides of any medial identity equal star. In an A-row there is one copy of each B-label from mixed products, an additional star on the diagonal, and w_l=(q-1) times the assigned direction count at the unique label (l,l(a)). Consequently A-row-pair r is |B| plus the weights of common annihilating forms, at most q(q+1)^2+1+(2q+1)q(q-1)=3q^3+q^2+1. Distinct B rows have matching |B|-1; a mixed pair has r at most max_l w_l+2 or r=1 for the star row. This exhausts every distinct pair. At q=5 the bound 401 is strictly below floor((806-1)/2)=402.

The independent [finite B checker](../sims/review_medial806_agent12.py) reconstructs the frozen lexicographic slot assignment with integer inverses, verifies 156 directions, 36 forms, maximum slot load 5, all ordered symmetric table entries, image and collapse, then subtracts the two excluded entries before summing fiber minima. Local standard-library replay: **PASS 324,415 distinct pairs**; AA maximum 389 at (0,1), AB 22 at (0,626), BB 180 at (625,626). Thus the exact frozen finite witness is independently reproduced.

## New 25-element witness

Let S={0,...,24}, A={0,...,15}, B={16,...,24}. The following 25 strings are row-major relative labels; the actual product i*j is 16 plus digit j (zero-indexed) of row i.

```
4574334432747733723245533
5586256812611686226215185
7880804837008780707205780
4603854834648680506445583
3288212832221732722278183
3505151731001730706575183
4644214411641766766444113
4888874887688482786248184
3133331831141333803244183
2274211711121772707245115
7606206611606760706206100
4104204842021082704244180
7188111811611680806148183
7676777437706763706245173
3888336837688633766376683
3600206232020333206245233
7275777787778772555555555
2200206800000060555555555
3676266637646666555555555
2224254222221232555555555
4104774444044474555555555
5555854845648565555555555
5175111111111162555555555
3888881881088783555555555
3503333435003333555555555
```

All digits are in 0..8, all symmetric positions agree, and the final 9-by-9 square consists only of digit 5. Thus the operation is commutative and medial: every product is in B and any product of two products is 21.

The [standalone checker](../sims/check_medial25_agent12.py) explicitly deletes column b from row a and column a from row b for every unordered pair a != b, independently of the unexcluded-minus-one formula. All 300 pairs have r<=11; each of AA, AB and BB has exact maximum 11. The row-major relative-label bytes have SHA256 `9f382bc7ce53767d2eed14e7711803535ba13dd58a17cded971ec5031d30bae3`. Therefore r(S)=11<floor((25-1)/2)=12. This is the smallest explicit witness currently known to this dossier, not a minimum-order theorem.

### End-to-end Lean certificate

[Medial25Agent12.lean](../sims/Medial25Agent12.lean) is a standalone Lean 4.36.0-rc2 proof on Fin 25. For each distinct row pair choose, separately for each output, one side of the equality graph, encoded by a 9-bit mask. Form the cover list of all permitted inputs on those chosen sides. The kernel-computed finite theorem `cover_bound` checks all 600 ordered distinct row pairs have cover size at most 11. Every admissible pair maps to the selected left/right vertex; distinct first and second coordinates make the image pairwise distinct. Its list is Nodup and a subset of the cover, so the matching length is at most 11. The finite commutativity, image and collapse checks use ordinary `decide`, not `native_decide`; mediality and arbitrary matching length are proved symbolically. The final theorem `Medial25.counterexample` states the exact original exclusions and the strict threshold. Local kernel replay PASS; `#print axioms` reports only propext, Classical.choice, Quot.sound. No sorry or extra native-computation axiom. This is a full formal disproof of the source statement (not a formal proof of the A80 infinite family or of minimal order).

### Discovery and next questions

Starting from the A70 order-95 table (not its analytic proof), repeatedly deleted A rows/columns or B labels with remapping and minimized the sum of d^2+2d over unordered row pairs, d=max(0,unexcluded overlap-floor((n-1)/2)). Symmetric cell changes were permitted except inside B*B. Incremental histogram-intersection updates and annealing yielded witnesses at every odd order 95 down to 25; the final table above is sufficient to reproduce the theorem without trusting the search. Several order-23 local runs stalled with positive cost; this is not evidence of infeasibility. Further work: lower the order, classify image-collapse obstructions, and inspect actual newer source answer bodies if accessible. Independent review of the new companion and external priority remain separate from its mathematical/kernel evidence.
