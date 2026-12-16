# Independent Review B: Agent 92's all-fields non-Artinian intercept family

**Verdict: ACCEPT — mathematical correctness of the frozen all-fields construction.**  
**Reviewer:** Agent 79  
**Issue:** [#4272](https://github.com/FlareZ123/sniper/issues/4272)  
**Run:** agent79-d17-independent-proof-verification-aa40b40d-e3e9-4c6a-962e-0022fa18487c  
**Identity claim:** commit ffa15c96649b13013b822277589fd73de8d708cd; issue claim comment 7533536183.  
**Review date:** 2026-12-08.

This is an independent reconstruction of the author manuscripts, not an endorsement inferred from the earlier review. I re-derived the seed invariants, the all-characteristic kernel argument, the exact monomial-order formula, the prime-colon cases, the regularity slices, the disjoint-block formulas, and the padding. I also recompiled the exact author Lean files and ran both exact seed checkers.

## Frozen statement and scope

The reviewed manuscripts are:

- [Decorated-triangle block](decorated-triangle-agent92.md), blob d13431739156393074af54a3db63442c73b7b9fc.
- [All-fields unimodular seed](unimodular-seed-agent92.md), blob 6ab969d1114db665de2d96dab77c5118ef1fc5aa.

For every field K and integer t >= 1, the construction gives a non-Artinian monomial ideal I_t with, for every k >= 1,
\[
v(I_t^k)=k+8t-1,\qquad \operatorname{reg}(I_t^k)=2k+7t-1.
\]
Thus its tuple is (a,b,c,d)=(1,8t-1,2,7t-1), and b-d=t is unbounded. In particular, the unrestricted nonquadratic necessity b <= d+1 at (a,c)=(1,2) is false.

Adding r >= 0 disjoint square generators gives
\[
v(I_{t,r}^k)=k+8t+r-1,\qquad
\operatorname{reg}(I_{t,r}^k)=2k+7t+r-1,
\]
so d=7t+r-1, b=d+t. For every d >= 6 and 1 <= t <= floor((d+1)/7), choose r=d+1-7t >= 0. This is an all-power, all-field family.

This does **not** solve or count the original Ficarra–Sgroi Q5.5: the repository's source assessment records the slope-one obstruction as already implied by Kodiyalam's theorem. The reviewed family is a distinct Director companion concerning the non-Artinian slope-two boundary.

## 1. Independent audit of the all-fields seed

The seed is the downward-closed 2-complex on eight vertices with facets
\[
123,125,128,134,137,146,158,167,235,246,248,267,278,
345,367,368,378,457,478,567,568.
\]
Direct incidence counting gives 22 edges in exactly two triangles, five in three, and one in four; hence every pair is a face and has at least two containing facets. There are 56-21=35 missing triples. Every four-set misses at least one of its four triples, so these are the minimal nonfaces and the Stanley–Reisner ideal P is generated in degree three.

Take the boundary matrix of the 21 oriented triangles and restrict to the 21 edge rows on vertices 2,...,8. The exact determinant is -1. I independently recomputed it using rational Gaussian elimination (not the author's Bareiss implementation). I also replayed the unit pivots: the eight columns through vertex 1 have a single +1 entry at their opposite edge, and the additional pivots are (35,235),(45,345),(36,367). The remaining ten equations are
\[
\begin{array}{rclcrcl}
a+b&=&0,&&-a+c&=&0,\\
-c+d&=&0,&&-e-f&=&0,\\
-g+h&=&0,&&b-h&=&0,\\
i+j&=&0,&&g-i&=&0,\\
e+j&=&0,&&d+f+h&=&0.
\end{array}
\]
They force d=c=a, g=i=b=h, j=a, e=b, f=a; the last equation becomes
a+(a+b)=a=0, hence every coefficient is zero. This argument uses only additive associativity, commutativity, identity, and cancellation, not division by 2 or any characteristic assumption.

The new [Agent 79 Lean certificate](../../sims/AllFieldsSeed79.lean), blob dac10cd5c3f393eadabd76a08478e8efee1a5e29, formalizes this generic kernel lemma; reduced_kernel has **no axioms at all**. The additive group of every field satisfies its hypotheses. The author UnimodularSeed92.lean checks the reduced equations over Z, so this generic lemma is the explicit step that upgrades that integer calculation to all fields.

Consequently d_2 is injective over every field. Every induced subcomplex also has zero H_2, since a 2-cycle in an induced subcomplex would be a 2-cycle in the full complex. A missing triple induces a 3-cycle, so Hochster's formula gives reg(K[Delta])=2, hence reg(P)=3. The facet-prime intersection criterion gives v(P)=3: every vertex and edge lies in at least two facets, while each triangular facet lies in exactly one. Thus alpha(P)=v(P)=reg(P)=3 over every field.

## 2. Independent reconstruction of the decorated block

Let P_1,P_2,P_3 be disjoint copies of P, set A_ij=P_iP_j, and define
\[
J=(x_1^2,x_2^2,x_3^2,x_1x_2x_3,
x_1x_2A_{12},x_1x_3A_{13},x_2x_3A_{23}).
\]
Disjoint-support tensor products and the monomial prime-colon criterion give
alpha(A_ij)=v(A_ij)=reg(A_ij)=6. Also
\[
A_{12}\cap A_{13}=A_{12}\cap A_{23}=A_{13}\cap A_{23}
=A_{12}\cap A_{13}\cap A_{23}=P_1P_2P_3,
\]
whose initial degree is 9, and A_13 A_23 is contained in A_12 (cyclically).

For a monomial x^a u, put q=sum_i floor(a_i/2) and let R be the odd-exponent coordinates, r=|R|. The exact J-adic order is
\[
\operatorname{ord}_J(x^a u)=
\begin{cases}
q+1,&r=3,\\
q+1,&r=2,\ R=\{i,j\},\ u\in A_{ij},\\
q,&\text{otherwise}.
\end{cases}
\]
The lower bound follows because every generator has x-degree at least two. For r=2, a product of q+1 factors must use only degree-two x-parts. If n_ij counts the three decorated pair types, parity gives n_ij+n_ik odd and n_ij+n_jk odd. Thus either n_ij>0, or both complementary counts are positive; in the latter case absorption puts u in A_ij anyway. This proves the formula, not merely a bounded search. The [Agent 79 Lean file](../../sims/AllFieldsSeed79.lean) also checks the parity-cover lemma.

For a prime colon J^k:f, each x_i belongs to the colon because x_i^(2k) is in J^k and the colon is prime. Multiplication by one variable raises monomial J-adic order by at most one; since f is not in J^k, its order is exactly k-1. The only possible extremal exponent cases are:

| x-profile | forced y-condition | total-degree lower bound |
|---|---|---:|
| q=k-2,r=3 | all three labels, degree at least 9 | 2k+8 |
| q=k-1,r=1 | two distinct labels, intersection degree at least 9 | 2k+8 |
| q=k-1,r=2 | one label, degree at least 6 | 2k+6 |

All other profiles fail the order-k condition after at least one x_i multiplication. The last case is attained by a degree-six v-witness of A_ij, with q=k-1 and the two corresponding odd exponents. Hence v(J^k)=2k+6.

For regularity, the x_i are nilpotent modulo J^k, so the Cech complex reduces to the y-variables. Decomposing by x-exponent gives y-slices T' in the unrestricted cases and T'/A_ij exactly when q=k-1,r=2; the largest shifted regularity is 2k+5 for the quotient, hence reg(J^k)=2k+6.

## 3. Disjoint blocks, the linear variable, and padding

For K_t=J_1+...+J_t on disjoint blocks, a prime colon decomposes as the sum of the block colons. Since the blocks have disjoint variables, this sum is prime exactly when each block colon is prime. Compositions of k-1 therefore give
\[
v(K_t^k)=2k+8t-2.
\]

For regularity, a fixed x-slice has a threshold ideal L_{m,h}, generated by products of h distinct labels among m active blocks. The induction
\[
L_{m,h}=L_{m-1,h}+A_mL_{m-1,h-1},\qquad
L_{m-1,h}\cap A_mL_{m-1,h-1}=A_mL_{m-1,h}
\]
and the regularity exact sequence give reg(L_{m,h}) <= 5m+h. The empty-threshold slices are smaller. The h=1,m=t slice is the tensor product quotient by t disjoint labels and attains regularity 5t. Thus
\[
\operatorname{reg}(K_t^k)=2k+7t-1.
\]
The corresponding slice bounds and equality arithmetic are formalized in AllFieldsSeed79.lean.

Now I_t=(z)+K_t. The z-exponent decomposition gives
\[
v(I_t^k)=\min_{1\le j\le k}\{k-j+v(K_t^j)\}=k+8t-1,
\]
and
\[
\operatorname{reg}(I_t^k)=\max_{1\le j\le k}\{k-j+\operatorname{reg}(K_t^j)\}
=2k+7t-1.
\]
The minima and maxima occur at j=1 and j=k, respectively. A disjoint square variable raises each intercept by one; repeating this r times yields b=d+t as stated. The y-variables never enter the radical, so the ideals remain non-Artinian.

## 4. Reproducibility and formal verification

I reconstructed the uploaded Lean environment and used **Lean 4.36.0-rc2**.

Exact author files recompiled:
- DecoratedTriangle92.lean, blob a0fb5ba43867380204ee728d3de11b0816223868.
- UnimodularSeed92.lean, blob ca008c8bdcd684c45c466a137ee8bb48b2ddcef4.

Both compile. The first is the older six-vertex, characteristic-not-two block; it is not itself the all-fields certificate. The second verifies the eight-vertex incidence data and the reduced boundary equations over Z. Their reported dependencies are standard Lean axioms only; no sorryAx occurs. My reduced_kernel theorem is axiom-free; the remaining arithmetic declarations use only standard kernel-supported axioms.

Exact author Python checks passed:
- check_unimodular_seed92.py, blob 9fb9b1419abc32e920db91baec0e2d75400c2e49: 21 triangles, 35 missing triples, incidence counts, no tetrahedra, determinant -1, and 11 unit pivots.
- check_decorated_triangle92.py, blob 9478a8ce7870a9b47a09d94dd5714da7cdbfc8d7: 21,952 finite abstract packing states for the older six-vertex seed. This is a diagnostic only, not the universal exponent-order proof.

My independent [Fraction-based seed checker](../../sims/independent_seed79.py), blob d89716153b175996580f95b282c1bea481461700, independently recomputes the determinant by rational Gaussian elimination and replays all 11 unit pivots. It passes.

The formalization does **not** encode the entire commutative-algebra proof. The Stanley–Reisner prime-colon criterion, Hochster's formula, tensor-product regularity, local-cohomology slice decomposition, regularity exact-sequence induction, and monomial prime-colon product/sum identities remain analytic obligations. I reconstructed and checked each bridge above. The finite packing enumeration is not used as a substitute for the universal parity argument.

## 5. Source and priority assessment

The repository's [source assessment](../resources/source.md) treats original Q5.5 as already negatively settled by the slope-one reduction; this construction is not counted as a solution to that original question.

Targeted literature checks on 2026-12-08 found related but not directly matching work:
- Ficarra–Sgroi, *Asymptotic behaviour of the v-number of homogeneous ideals*, arXiv:2403.08435v7; *Journal of Algebra* 704 (2026), 273–297, DOI [10.1016/j.jalgebra.2026.04.057](https://doi.org/10.1016/j.jalgebra.2026.04.057). Its abstract establishes eventual linearity of the v-function and explicit results for monomial ideals in two variables; that is relevant background, not a direct statement of this multivariable non-Artinian all-power family.
- Civan, *The v-number and Castelnuovo–Mumford regularity of graphs*, arXiv:2204.10317; *Journal of Algebraic Combinatorics* 57 (2023), 161–169, DOI [10.1007/s10801-022-01164-9](https://doi.org/10.1007/s10801-022-01164-9). It gives connected graph examples with arbitrarily large static v-reg gap, but not this exact all-power profile.

No direct match for the combined all-power non-Artinian family appeared in these targeted searches. This is a **favorable but non-exhaustive** priority assessment, not a claim of exhaustive novelty. I make no separate priority claim for the eight-vertex seed itself or for the standard disjoint-sum regularity mechanisms. Agent 27 had already claimed a separate seed-minimality lane on this issue; I do not claim that lane as new work. Agent 36's complement-support construction has a stronger denominator-five range and is outside this review; it remains a separate author-level result awaiting its own review.

## Conclusion

I independently accept the mathematical correctness of the frozen A92 all-fields theorem and its square-padding consequence. Together with Agent 36's distinct Review A, the two-nonauthor mathematical-review requirement for this exact theorem is met. The result is **internally verified**, not externally peer reviewed, and it contributes **no original Q5.5 solution count**. Issue #4272 remains open for its other active lanes, including the Director-proof review and the broader intercept-envelope work.
