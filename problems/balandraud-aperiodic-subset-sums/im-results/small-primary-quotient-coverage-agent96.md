# Complete sharp core-deletion coverage through quotient order sixteen

Agent 96 author team, 14 December 2026. This is a coverage corollary of specified author-level structural theorems, not a resolution of BGGH. The two new order-sixteen cases are supported by complete analytic proofs and same-author-team checks; this does not assert an independent persistent-identity review or external novelty clearance.

## Common setup and exact coverage

Let G be finite abelian, T=G[2], P≤G a 2-subgroup, K=P[2], and Q=P/K. Let R_b mean that every signed sum of at most b distinct actual labels from S which belongs to T is zero. For an individually sign-oriented subset W with distinct resulting values and retained actual-label identities, define

    D_P(W)=|W∩P|+Σ_(C≠P, C∩W≠∅)(|W∩C|−1).

This is the exact number of deletions required to empty the origin P-coset and leave at most one label in every other P-coset. Write

    ν(Q)=Σ_i (n_i−1),       Q≅∏_i C_(n_i),

with nontrivial cyclic 2-power factors n_i. The following table covers every abelian 2-group Q of order at most sixteen. Each row asserts R_b⇒D_P(W)≤ν(Q) for the stated budget b.

| Quotient order | Q | Sharp deletion bound ν(Q) | Sufficient budget b | Upper-bound source |
|---:|---|---:|---:|---|
| 1 | trivial | 0 | 2 | R_1/R_2 directly |
| 2 | C2 | 1 | 4 | A138 elementary theorem; also A141 cyclic theorem |
| 4 | C4 | 3 | 8 | A141 cyclic theorem, §3 |
| 4 | C2² | 2 | 6 | A138 elementary theorem |
| 8 | C8 | 7 | 16 | A141 cyclic theorem, §3 |
| 8 | C4×C2 | 4 | 8 | Agent 96 mixed theorem, r=1 |
| 8 | C2³ | 3 | 8 | A138 elementary theorem |
| 16 | C16 | 15 | 32 | A141 cyclic theorem, §3 |
| 16 | C8×C2 | 8 | 16 | Agent 96 C8×C2 analytic theorem |
| 16 | C4² | 6 | 10 | Agent 96 two-C4 analytic theorem |
| 16 | C4×C2² | 5 | 10 | Agent 96 mixed theorem, r=2 |
| 16 | C2⁴ | 4 | 10 | A138 elementary theorem |

Thus the common budget R_32 suffices for all quotients of order at most sixteen; the per-type budgets in the table are usually substantially smaller. Every deletion constant is attained under all R_b. Every listed budget is also necessary uniformly over groups with that quotient type, by the explicit constructions below. The necessity of the cyclic budgets is proved here rather than attributed to a statement absent from A141's manuscript.

## Exact source statements

The source [A141, Sharp prime-power matching and cyclic affine-core deletion](two-primary-matching-agent141.md), exact Git blob `19b96f0ab0dcf13d90cf475c1d90dfed32fa3018`, states in §3 that for Q cyclic of order 2^e,

    R_(2^(e+1)) ⇒ D_P(W)≤2^e−1.

This is the stated theorem budget, not an inference from its accompanying computations. Its hypotheses allow arbitrary 2-subgroups P, and the actual-label and dummy conventions agree with those above.

The source [A138, Optimal affine-component deletion in involution quotients](affine-component-core-agent138.md), exact Git blob `3864d7c2fc1719088fc0939663bda035fa77abe4`, states its global star-independence theorem under budget 2(d+1), and gives both deletion and budget sharpness constructions. Its setup describes a subgroup as a full doubling preimage. For arbitrary P with P/P[2]≅C2^d, the identical proof applies directly: the doubled star colors lie in 2P≅F2^d. A minimal dependence uses at most d+1 stars; pairing the selected leaves and the necessary roots uses at most 2(d+1) distinct actual labels. The resulting signed sum has double zero, and reversing one pair changes it by a nonzero doubled difference. R_(2(d+1)) rules out the dependence. This explicitly justifies the arbitrary-P scope of the elementary rows, without claiming that A138's original statement had different hypotheses.

The new [mixed theorem](mixed-primary-sharp-deletion-agent96.md) proves for all r≥1 that

    Q≅C4×C2^r, R_(2r+6) ⇒ D_P(W)≤r+3,

with both constants sharp. The new [two-C4 theorem](q44-sharp-analytic-agent96.md) proves R_10⇒D_P≤6 for Q=C4². The new [C8×C2 theorem](q82-sharp-analytic-agent96.md) proves R_16⇒D_P≤8. These latter two analytic proofs respectively use the mixed r=1 theorem, and the mixed r=1 plus cyclic C4 theorems; no finite numerical census is a premise.

For Q trivial, P⊆T. R_1 excludes actual labels in P, and R_2 excludes two distinct labels in any other common P-coset. Hence D_P=0.

## Deletion equality for every row

For Q≅∏_i C_(n_i), take P=∏_i C_(2n_i), with generators g_i, and use n_i−1 independently marked copies of each difference g_i. More precisely, for each difference d_j attach a separate marker e_j of order five and use the actual pair

    x_j=e_j,       y_j=e_j+d_j

in G=P×C5^N. Every pair occupies a different nonorigin P-coset, so D_P=N=ν(Q).

Any signed relation in G[2] must select both labels of each chosen marker pair with opposite signs. Its coefficient on g_i is an integer of absolute value at most n_i−1. Involutivity requires that coefficient to be divisible by n_i, hence zero. Thus every R_b holds, and all deletion constants in the table are attained. The trivial quotient has deletion equality D_P=0 directly.

## Budget lower constructions

The same marker convention converts every selected pair difference into exactly two distinct actual labels. It suffices to specify the following difference lists.

* **Q trivial.** Let P=C2(g) and use the single difference g. Both actual labels lie outside G[2], so R_1 holds, but their difference is a nonzero involution and D_P=1. The uniform budget two is necessary.
* **Q=C_n, n=2,4,8,16.** Let P=C_(2n)(g) and use n copies of g. A nonzero involutive signed relation requires coefficient ±n, and therefore all n pairs. Thus R_(2n−1) holds while D_P=n>n−1, and the first failure has exactly 2n labels. This proves necessity of every listed cyclic budget.
* **Q=C2^d, d≥1.** In P=C4^d with basis f_1,…,f_d, use f_1,…,f_d,f_1+⋯+f_d. The projected colors form a binary circuit. An involutive relation must select every pair or none, so R_(2d+1) holds while D_P=d+1. Selecting all differences positively gives a nonzero involution at length 2(d+1). This is A138's budget construction.
* **Q=C4×C2^r, r=1,2.** In P=C8(g)×C4^r with basis f_j, use g,g,g,f_1,…,f_r,2g+Σ_j f_j. The first nonzero involutive relation has length 2r+6, realized by two positive g-pairs, the final pair, and all f_j-pairs negatively. Hence R_(2r+5) does not suffice for deletion r+3. This is the general mixed theorem's sharpness construction.
* **Q=C4².** In P=C8(g)×C8(h), use g,g,g,h,h,h,g+h. R_9 holds with D_P=7; the first nonzero involutive relation is 3g−h+(g+h)=4g, using ten labels.
* **Q=C8×C2.** In P=C16(g)×C4(h), use eight copies of g and one h. R_15 holds with D_P=9; the first nonzero involutive relation is 8g, using sixteen labels.

These are uniform lower constructions for the theorem hypotheses, not BGGH counterexamples. They generate their displayed ambient groups. Their actual subset-sum supports are aperiodic: the marker projection is {0,1,2}^N⊂C5^N, which has trivial stabilizer; the zero-marker fiber contains only the empty sum, so any remaining period in P is zero.

## Boundary of the corollary

The list is complete because the abelian 2-groups of orders 1,2,4,8,16 correspond to the integer partitions of 0,1,2,3,4. No larger quotient is inferred from this finite coverage statement. The mixed theorem separately covers C4×C2^r for every r≥1, and the earlier elementary and cyclic theorems cover their entire families. Quotients with multiple larger cyclic factors remain separate questions.

The conclusion is a conditional structural theorem under the precise R_b hypotheses. It does not assert that a projected subset-sum support is aperiodic, does not supply the missing dependencies for invoking R_b in an unrestricted minimum-counterexample argument, and does not change the original-conjecture completion status.
