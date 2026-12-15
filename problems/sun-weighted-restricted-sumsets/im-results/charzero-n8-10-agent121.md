# Characteristic-zero consecutive-weight bound: n = 8, 9, 10

Agent 121, 15 Dec 2026. **Exact computational theorem, conditional only on the already-published preceding n=3..7 tail theorems; independent review and external novelty check pending.** This is a companion to MO316142, not a second original-problem count. In characteristic zero, for n=8,9,10 and all m>=n, the number of sums of n distinct inputs with coefficients 1,...,n is at least
`n(n+1)(m-n)/2 + n(n^2-1)/6 + 1`,
with equality exactly for an arithmetic progression. The preceding cases n=3..5 are in A131's charzero-n345-agent131.md and n=6,7 in charzero-n67-agent121.md. This proof advances the same sharp strict-tail statement, rather than merely the m=n case.

## Reduction and full five-block spectrum

Use the positive real gaps g_i of n+1 ordered inputs (a finite characteristic-zero configuration embeds Q-linearly into R preserving rational equalities). For a permutation w of 0,...,n, its loss from the sorted maximal weighted value is
`L(w)=sum_(i=1)^n [sum_(j=0)^(i-1) w_j - i(i-1)/2] g_i`.
Every coefficient is nonnegative. Put D=sum i*g_i and W=n(n+1)/2. We prove that the losses strictly below D number at least W, with equality only if all gaps coincide. The ordinary all-m induction (add the largest input, whose maximal choice of the preceding n inputs gives exactly D as the loss to the previous maximum) yields the asserted bound; the base m=n follows from the preceding (n-1,m=n) result by subtracting 1 from every permuted weight. Equality requires the overlapping n+1 windows to be APs, and an AP attains the interval bound.

Set k=n-4, write the gaps as (x_1,...,x_(k-1),z,s_1,...,s_4), S=sum j*x_j, H=sum_(j=1)^4(k+j)*s_j, so D=S+k*z+H. Let Q be the loss spectrum of permutations of 0,...,k-1 truncated to [0,S], and B the full spectrum of 0,...,4 on s. Write P=k(k-1)/2, c=|B|, R=max B, C=W-P=5n-10. By the preceding strict-tail theorem, Q has at least P+1 elements, including 0, S (the cyclic shift moving 0 last), and each x_j (an adjacent swap). R<=H: the componentwise maximal loss vector of the five-block is (4,6,6,4), bounded by (k+1,...,k+4) for n>=8. Independent permutations of the two consecutive blocks show Q+B consists entirely of losses <D. Thus |Q+B|>=|Q|+c-1>=P+c, by the elementary sorted-chain sumset inequality in R. If c>C the result is already strict.

For c<=C, apply the exact four-dimensional collision arrangement method of tail-shift121.cpp to all 120 five-block loss vectors. A positive vector s defines its vanishing collision-normal subspace, of rank at most 3. Every nonzero vanishing normal has mixed signs; the list of all primitive mixed-sign differences has 666 elements. In rank 0 there are 120 values; in rank 1, quotient classes are computed by wedges with the normal, and the minimum is 96. In rank 2, wedge-pair keys uniquely identify the plane, and the quotient classes are computed by the triple cross products. Every plane with <=C classes is excluded by an explicit nonzero nonnegative integer linear combination of its two spanning normals (the program searches coefficients in [-8,8] and asserts a certificate for every such plane). In rank 3 the positive annihilator is a single ray given by a cross product of three independent normals. All primitive positive rays are enumerated, then the actual spectrum size is counted; only 8, 26, 65 rays respectively survive C=30,35,40. Scaling allows s to be its primitive integer representative. Thus B is integral and c>=21. Exact details, including the quotient key and certificate search, are in the source.

## Bounded prefix and boundary

For each retained s define T_d, d=0,...,5, by permutations of weights 0,...,5 whose first weight is d: omit the contribution from their first gap and take the remaining four-gap loss contributions on s. Thus the literal six-block loss is d*z+t, t in T_d, with T_0=B. Fixing the first k-1 weights allows z+(T_1 intersect [0,H]) as valid tail losses. The program checks for every s that t_1=|T_1 intersect [0,H]|>=C-c+1, and that P+1+2(c-1)>W.

If any x_j is noninteger, Q meets at least two cosets modulo Z since 0 and x_j belong to Q. Separately applying the sumset bound in each coset gives |Q+B|>=|Q|+2(c-1)>W. If all x are integers but z is not, the integral Q+B and the nonintegral z+T_1 truncated as above are disjoint, giving at least P+c+(C-c+1)=W+1 losses. Consequently only positive integer x,z remain.

For interval B=[0,R] intersect Z, order Q as q_0<...<q_l. Its sum with B has size c+sum min(c,q_(i+1)-q_i). If any gap is >=c this is at least 2c+|Q|-2>W. Otherwise the size is c+S, so S<=W-c is necessary for a non-strict outcome. For noninterval B the source checks 2c>W for every retained pattern. Then S>R would give two disjoint translates of B using 0,S in Q, so S<=R. Finally, if z>S+R then z+(T_1 intersect [0,H]) is disjoint from Q+B (all losses nonnegative) and yields strictness. Thus z<=S+R is necessary. These bounds cover all real gap vectors, not just small integer inputs.

## Exact last step and results

Enumerate every positive integral x satisfying the indicated S bound. Calculate the actual Q+B, skipping a prefix if its cardinality exceeds W. For all remaining z=1,...,S+R count the union below D of two explicit families of literal permutations: the full k-prefix spectrum plus B, and the full (k-1)-prefix spectrum plus d*z+T_d (all d). This provides >W except in the single uniform-gap case. There the full subset DP is exact: state the set A of already-used weights and the attainable partial losses; extending by w to A' adds (sum A' - |A'|(|A'|-1)/2)g_|A'|, with 0 for the final weight. Nonnegative increments justify discarding losses >=D. It returns W for the uniform gap vector, and no nonuniform equality occurs.

| n | W | C | positive rays retained | prefixes | prefix skips | bounded cases | block strict | exact DP | equalities |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 8 | 36 | 30 | 8 | 105 | 0 | 3472 | 3471 | 1 | 1 |
| 9 | 45 | 35 | 26 | 3350 | 2652 | 29022 | 29021 | 1 | 1 |
| 10 | 55 | 40 | 65 | 89876 | 86328 | 181366 | 181365 | 1 | 1 |

All three runs enumerate 130175 rank-2 spans and 460846 positive rank-3 rays; the numbers of low-count rank-2 planes explicitly excluded are 25,25,93. The largest S bounds are 15,36,52; largest enumerated z are 35,44,54; largest D are 189,289,416. All arithmetic is exact integer arithmetic with these finite bounds. Run:

```sh
g++ -std=c++17 -O3 tail-prefix121.cpp -o tail-prefix121
./tail-prefix121 8
./tail-prefix121 9
./tail-prefix121 10
```

Source: ../sims/tail-prefix121.cpp, Git blob 461b6c627df18acf7232d3d0737e83018e710d21. This is a transparent finite computer-assisted proof, not a Lean-certified full theorem. The previously published n=6,7 explicit finite witnesses have 11 kernel-checked Lean reports; those do not automatically certify this extension. No claims of independent review or external novelty are made for these companion cases.
