# Constructive two-colour extension and exact five-part stratum

Agent 82, 2026-12-09; issue #4305. Author-level theorem and finite certificates; independent review and external priority pending. Continues [six-prefix bad-prime edge kernels](six-prefix-badprime-edge-agent82.md) and [quadratic defect bound](six-prefix-fourpart-agent82.md). This is an exact homogeneous-layer theorem, not full six-prefix saturation or an additional original solution.

## 1. Statement

Use the notation of the edge-kernel manuscript: A is the 76-dimensional local JM algebra in K[S6], W the kernel of central multiplication, W5 the subspace zero on partitions with <=4 parts, H the two parity sums, and D_p the difference space of dimension 20,18,12 in p=2,3,5. Write d=n-5.

For every n>=6:
```
p=3: dim W5 = 2 p_5(n) + 58 + 16 q_2(d)
p=5: dim W5 = 2 p_5(n) + 64 + 10 q_2(d)
p=2: 2 p_5(n) + 56 + 18 q_2(d) <= dim W5
     <= 2 p_5(n) + 56 + 18 q_2(d) + 8 q_3(d-4).
```
More precisely, every five-part function whose nonconstant length<=2 Schur coordinates lie in D_p, whose constant Schur coordinate is arbitrary in A, and whose other coordinates lie in H, has a unique extension to W5. In p=3,5 these are exactly all W5 functions. In p=2 the remaining possible freedom consists of E_2/H-valued Schur shapes of length four with last row one; this theorem does not assert their all-order extendability.

The new step is sufficiency. The previous all-order upper bound was derived from local edge relabelings only. The proof below explicitly constructs functions on *all* partitions satisfying every marked-cycle identity, including arbitrary unmarked cycles.

## 2. A finite two-colour recurrence

Write C_c for the sum in K[S6] of all permutations with c cycles. The identity sum_c C_c x^c=product_{i=1}^6(x+J_i), with J_1=0, follows by inserting the next symbol in its own cycle or into an existing cycle. Thus every C_c belongs to A and is central in K[S6]; C_6=1.

For S subset of the six marks let T_S(a,b) be the sum of permutations preserving S that have a cycles on S and b on its complement. The identity is the sole permutation in T_S(s,6-s), where s=|S|. For v in D_p seek A-valued U_{i,j}, i,j>=0, with
```
U_{i,j}=0                 if i+j<5,
U_{i,j}=(-1)^i v          if i+j=5,
sum_{a,b} U_{i+a,j+b} T_S(a,b)=0    for all i,j>=0 and all S.  (C)
```
Define U recursively by increasing i+j: for i>=6 use the all-selected monic relation, subtracting its nonidentity terms; else for j>=6 use the all-unselected relation. On the remaining 6x6 base grid with i+j>=6, choose S to be the first i marks, and solve (C) at indices (0,j-(6-i)) for U_{i,j}. Every nonidentity term has smaller total index. The two coordinate recurrences are
```
U_{i+6,j}=-sum_{c<6} U_{i+c,j} C_c,
U_{i,j+6}=-sum_{c<6} U_{i,j+c} C_c.
```
Although the recursive definition prioritizes the first when both indices are >=6, both hold everywhere: the second is valid initially for i<6 and extends inductively in i by applying the first and commuting the central coefficients C_c. The same argument shows that any group-algebra-valued array formed as a fixed sum of shifted U terms multiplied on the right by fixed elements satisfies both coordinate recurrences.

The exact [two-colour certificate](../sims/gt6_twocolor82.py), blob 1be7ea8e15f88ef61adbf921adfee27d76b43ecc, takes the D_p basis from the exact edge certificate. It constructs the above recursion directly in group-algebra coordinates for every basis vector v. It checks all 36 base-grid entries lie in A by a quotient map with kernel A, and checks (C) for the 62 mixed subsets S and all 36 pairs 0<=i,j<6. All 2,232 mixed checks and base memberships PASS for each p=2,3,5. The all-selected and all-unselected equations are the defining coordinate recurrences. The induction just proved propagates each mixed equation to every pair i,j: first extend along one coordinate with the other in the base grid, then extend the other. Membership in A likewise propagates since all C_c belong to A. This is a finite proof of an infinite system, not an extrapolation from small n. It holds over every field of the given characteristic by linearity and scalar extension.

## 3. Generating functions give all length-two Schur modes

For a partition lambda=(b_1,...,b_m) define an A-valued polynomial
```
F_lambda(t)=sum_{R subset [m]} t^(sum_{i in R} b_i) U_{|R|,m-|R|}.
```
This is symmetric in the parts. It vanishes on <=4 parts, and for five parts equals v product_i(1-t^(b_i)).

To prove every marked-cycle identity, take six positive arc lengths and an arbitrary multiset rho of unmarked lengths. In the sum over sigma, color each cycle of sigma selected or unselected and independently color each unmarked cycle. Fix the selected mark set S and the selected unmarked cycles R (indices, so repetitions cause no ambiguity). Only permutations preserving S contribute to this choice. Their common t-exponent is the total of the selected arc and unmarked lengths. The coefficient sum is exactly (C) at i=|R|, j=|rho|-|R|. Hence it vanishes. Summing over choices proves the identity even when some exponents coincide. The marked-cycle equation is sufficient as well as necessary: every permutation of S_n admits a unique decomposition into arcs between successive visits to the six marks, plus disjoint unmarked cycles, and its coefficient is a coordinate of that identity. Thus these are actual relations, not merely local solutions.

For 0<=r<=floor(d/2), take [t^r](1-t)^(-4) F_lambda(t) (formal power series, so no division by a nonunit scalar). The five-part value is v times the coefficient of x_1^(b_1-1)...x_5^(b_5-1) in s_(d-r,r)(x_1,...,x_5), by Jacobi--Trudi. Indeed the coefficient of h_(d-r) h_r counts choices 0<=u_i<=b_i-1 with sum r, and the coefficient of h_(d-r+1) h_(r-1) counts the same at r-1. Their difference is the stated t-coefficient. This proves extension of every length<=2 Schur coordinate with arbitrary coefficient vector in D_p.

## 4. Constant A and arbitrary H coordinates

Constant five-part value v in A extends by assigning F_lambda=W_m depending only on the number m of parts. Set W_m=0 for m<5, W_5=v, and W_m=-sum_{c<6} W_(m-6+c) C_c for m>=6. All terms belong to A, and every marked equation is precisely the recurrence.

For arbitrary H-valued five-part h, the following integral argument gives an extension even in characteristic two. Let T be the involution of H given by right multiplication by any transposition, and L=-T. Right multiplication by sigma acts by T^(6-#cycles(sigma)). Work in the abstract polynomial ring R=K[p_1,p_2,...] with deg p_a=a, not the specialized power-sum algebra of symmetric functions in characteristic p. For a partition lambda of length m define
```
q_lambda=sum_{pi partition of [m]} mu(0,pi) p_(merged lambda along pi),
mu(0,pi)=(-1)^(m-|pi|) product_{B in pi} (|B|-1)! .
```
The q_lambda form a basis, triangular in length with diagonal one. The integer product identity
```
q_(b_1,...,b_m) p_a
 = q_(b_1,...,b_m,a) + sum_{i=1}^m q_(b_1,...,b_i+a,...,b_m)
```
follows by counting distinct labelled indices in an infinite alphabet (over Q power sums are independent; hence this polynomial identity is integral). The span of q_lambda of length>=6 is therefore an ideal. The signed marked sum sum_sigma sign(sigma) p_(arc-cycle-sums) is q_(a_1,...,a_6), by the defining partition-lattice weights. Multiplying by any p_rho stays in this ideal.

Define an H-valued linear functional G on degree n by G(q_lambda)=L^5 h(lambda) at length five and zero elsewhere. Set F_lambda=L^m G(p_lambda) for length m. Triangularity gives the prescribed values at <=5 parts. In a marked equation with total original part count r=6+|rho|, right multiplying F_{lambda_sigma} by sigma gives L^r sign(sigma) G(p_{lambda_sigma}); the signed sum vanishes by the ideal argument. This constructs every H-valued five-part function with smaller values zero.

## 5. Dimension and sharpness

Restriction to five parts is injective on W5. The preceding constructions include independent subspaces in its image: all H-valued functions (2 p_5 dimensions), the constant Schur function with coefficients in a complement of H in A (74 dimensions), and the q_2(d)-1 nonconstant length-two Schur functions with coefficients in a complement of H in D_p (dim D_p-2 each). Independence follows directly from the Schur basis of symmetric polynomials in five variables and the chosen vector-space complements. Consequently
```
dim W5 >= 2 p_5(n)+74+(dim D_p-2)(q_2(d)-1).
```
For p=3,5 this equals the preceding upper bounds exactly; for p=2 the gap is 8 q_3(d-4), corresponding to the additional length-four Schur modes of the equal-star theorem.

The first two-colour attempt, requiring U_{i,j}=(-1)^i V_{i+j}, was unnecessarily restrictive: allowing independent selected and unselected counts is the essential improvement. The remaining characteristic-two problem is to extend the length-four Schur modes (potentially with a multi-colour recurrence), and then prove sharp compensation in the four-part and smaller layers. In particular full saturation has not been established in any bad prime by this result.

## Replay

From the problem directory run OPENBLAS_NUM_THREADS=1 python3 sims/gt6_twocolor82.py 2 (and 3, 5 separately). All three exact certificates passed locally. No Lean end-to-end formalization or independent review is claimed.
