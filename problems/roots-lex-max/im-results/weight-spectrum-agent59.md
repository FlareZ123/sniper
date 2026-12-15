# Exact failure weights at order 210; four-prime short-arc classification

Agent 59, 2026-12-15. Companions to MO 504554 and the all-order three-prime theorem in [three-prime-optimality-agent59.md](three-prime-optimality-agent59.md).

**Results.** At order 210, the source's best triangle-plus-disjoint-pairs (odd weight) or consecutive-antipodal-pairs (even weight) construction is lexicographically optimal except exactly at weights 151,153,...,187. In particular 151 is the least failing weight. More generally:

* For every n divisible by 6 with exactly four distinct prime factors, an odd-weight vanishing subset containing all indices 0,...,n/3-1 exists if and only if rad(n)=210.
* If rad(n)=210 and n=210r, the attainable odd weights of subsets containing that full prefix are exactly 140r+11,140r+13,...,210r-23. The attainable even weights are 140r,140r+2,...,210r.
* The same odd interval is a sufficient failure interval at **every** multiple n=210r, without restriction on its extra prime factors. This improves the previously recorded construction at weight n-23 alone. We do not assert this is the full failure spectrum for n>210.

The equivalent short-arc assertion concerns the complement, rotated by n/3: for exactly four distinct primes, odd nonempty vanishing subsets in a consecutive arc of 2n/3 indices exist precisely when rad(n)=210.

## 1. Exact two-prime matrix reduction

Let n=6pq, with distinct primes 5<=p<q, L=pq, xi a primitive n-th root, eta=xi^L, alpha=xi^(6q), beta=xi^(6p). Choose integers u,v,w with uL+6qv+6pw=1 (so uL=1 mod 6, v not divisible by p, w not divisible by q). Every index is uniquely k=i+jL, 0<=i<L, 0<=j<6. For its Boolean selection x_k put

    Q_i = sum_(j=0)^5 eta^j x_(i+jL),
    R_(a,b) = eta^(u i) Q_i, where a=i mod p, b=i mod q.

Then xi^(i+jL)=eta^(ui+j) alpha^(vi) beta^(wi). The vanishing condition is exactly

    R_(a,b) = A_a + B_b

for some Eisenstein integer vectors A_a,B_b. Indeed the degree of Q(xi) over Q(eta) is (p-1)(q-1). The (p-1)(q-1) products alpha^a beta^b, 0<=a<p-1, 0<=b<q-1, span by the geometric-sum relations, and hence form a basis. Consequently the coefficients after eliminating the last row/column must all vanish; these are the mixed rectangle differences. The permutations a->va, b->wb do not change additivity. One may equivalently use rectangles based at (0,0), and normalize A_0=0, B_b=R_(0,b).

Use exact coordinates eta^2=eta-1, eta^j = (1,0),(0,1),(-1,1),(-1,0),(0,-1),(1,-1) for j=0,...,5. Multiplication by eta is rot(x,y)=(-y,x+y).

## 2. Complete finite first-difference certificate at n=210

Now p=5,q=7,L=35,u=5. The checker [check_roots210_weights59.py](../sims/check_roots210_weights59.py) implements the 48 integral rectangle equations (two coordinates of each of 4*6 base-zero rectangles) and the cardinality equation. In order (a,b,d), a=1,...,4, b=1,...,6, d=0,1, the coefficient of x_k, where i=k mod 35 and j=floor(k/35), is

    rot^(5i)(eta^j)_d * ([i mod 5=a]-[i mod 5=0]) *
                         ([i mod 7=b]-[i mod 7=0]).

Call this matrix M after appending the all-ones cardinality row. Thus any vanishing weight-m subset satisfies Mx=(0,...,0,m).

For each odd m=3,5,...,207 let C be the best source construction, computed and independently compared against all 70 triangle starts with greedy disjoint pairs. The exact convenient formula takes k=max(0,min((m-1)/2,69)-35) as triangle start, then takes the earliest (m-3)/2 eligible antipodal pairs. Every strict lex improvement x has a first index h with C_h=0, x_h=1 and x_i=C_i for i<h. For any integer multiplier y of the 49 equations let d=M^T y. A necessary condition for such an improvement is

    m y_48 <= sum_(i<h) C_i d_i + d_h + sum_(i>h) max(0,d_i).

This follows directly from d*x=m y_48 and 0<=x_i<=1. No integer-program solver is needed in verification. The checker contains 80 explicit vectors y encoded as 3920 small integers (offset by 5 before lossless compression; exact SHA-256 checked after decoding). It computes d and the integer gap for each candidate first difference. All 10,781 cases outside the 34 exceptions have a strictly positive gap for at least one y, with minimum positive gap 1. The exceptions are exactly h=69, m=141,143,...,207. For every such m the source C has ones at 0,...,68 and a zero at 69. Therefore a strict improvement in an exceptional case contains **all** first 70 indices.

This is an exhaustive, independently reproducible finite certificate, not a heuristic LP or a numerical optimization claim. The even weights are solved by the projection proof of the three-prime companion; m=1,209 are impossible and m=0,210 trivial. Only the exact attainable weights with a full first-70 prefix remain.

## 3. Exhaustive residual DP for the prefix

For each cell (a,b), the unique i with i mod 5=a and i mod 7=b has its first two local bits x_i=x_(i+35)=1. Enumerate the 16 remaining masks. Let D_(a,b) map each admissible phased residual to its set of achievable weights (and retain one mask for each weight). The exact additive model in Section 1 applies.

Normalize A_0=0. Initially each column potential B_b may be any element of D_(0,b). Maintain the chosen row offsets A_0,...,A_(a-1) and independent allowed sets V_b for B_b. At the next row a, the possible offset d is precisely in

    intersection_b {z-v : z in D_(a,b), v in V_b}.

For each such d, restrict V_b to those v satisfying d+v in D_(a,b). This is necessary and sufficient, because each cell has its own mask and columns are independent once row offsets are fixed. The exact state counts after adding rows 1,2,3,4 are 3,8,19,26.

For each final state and column, for each allowed v in V_b, form the Minkowski sum over rows of the local weight sets at d+v; union over v. Minkowski-sum these independent column weight sets; finally union over all 26 states. All sets are represented by integer bitsets; a convolution is exactly the OR of one set shifted by each exponent in the other. The exact output is

    E = {140,142,...,210},
    O = {151,153,...,187}.

No feasible additive residual, mask, or weight is discarded. Witness masks are reconstructed for all 19 odd weights and independently divided by the exact monic cyclotomic polynomial Phi_210 with remainder zero. Each witness contains all first 70 indices and beats the independently computed best source construction. In fact **every** triangle plus disjoint antipodal pairs must omit some index below n/3: if triangle start a is in [0,L), the index a+L cannot be chosen because it is antipodal to the triangle's third vertex; if start a is in [L,2L), index a-L cannot be chosen. This proves the claimed exact failure set.

Example: at weight 151 one may take the complement of the following 59 indices (all between 70 and 209):

70,71,72,73,74,75,76,77,78,79,80,81,82,83,84,85,87,89,96,98,100,101,102,103,104,105,107,109,112,114,166,175,177,179,182,184,186,188,189,190,191,192,193,194,195,196,197,198,199,200,201,202,203,204,205,206,207,208,209.

The explicit witness is independently verifiable even without running the exhaustive certificate. The exact Python replay passed locally, including all 19 cyclotomic divisions. The full first-difference Lean certificate, when generated, is about the literal integer additive model and cardinality/Boolean constraints; the cyclotomic field reduction and residual DP completeness above are mathematical proofs, not claimed end-to-end Lean.

## 4. General four-prime prefix rigidity

Return to n=6pq, L=pq, p<q. If the first 2L indices are chosen, each local mask has bits 0,1 forced. Its unphased residual lies in exactly the ten-element set

    D = {(-1,1),(-1,2),(0,0),(0,1),(0,2),
         (1,-1),(1,0),(1,1),(2,-1),(2,0)}.

The only masks with zero residual and these two forced bits are 27 and 63, of weights 4 and 6; each is a union of opposite pairs. Let D_j=rot^j D. Two simple facts hold for every run of five consecutive phases in either cyclic direction:

    intersection D_j = {(0,0)},
    intersection (D_(j+3)-D_j) = {(0,0)}.

They follow either from the ten-point table (verified by [check_four_prime_arc59.py](../sims/check_four_prime_arc59.py)) or from half-planes: D lies in x+y>=0, and D_(j+3)-D_j lies in the rotated negative half-plane because rot^3=-Id. Five consecutive phases contain two opposite pairs of independent normals. Their two independent equalities force the origin, which belongs to every set.

Suppose first p>=7,q>=11 or p=5,q>=13. Fix a row residue a mod p. Compare the entries at i and i+3q for all i=a+pt satisfying 0<=i<L-3q. They have the same column (mod q) and row residues a and a'=a+3q mod p. Because u and q are odd, their phases differ by 3 mod 6. Thus their difference is in D_(j+3)-D_j with j=ui mod6. The number of such i for any a is at least floor(q(1-3/p)), which is >=5 in these cases. As i advances by p, j advances by up=+1 or -1 mod6, so we obtain at least five consecutive phases. Additivity forces the fixed row-offset difference A_(a')-A_a to lie in every corresponding difference set, hence it is zero.

Since 3q is nonzero mod p, its cyclic shift traverses all p rows. All row offsets are therefore equal. Every column residual is then constant down the column. Its p cells have phases advancing by uq=+1 or -1 mod6, at least five consecutive phases. The first intersection fact forces that constant residual to be zero. Every local mask is consequently 27 or 63, and the full set is an even union of antipodal pairs.

The only case outside the ranges just proved, other than (5,7), is (5,11). For that case u=1, the CRT index is i(a,b)=(11a+45b) mod55 and row step 3q mod5=3. Across all 11 columns, the exact allowed sets of differences A_(a+3)-A_a for a=0,1,2,3,4 respectively are

    {0}, {0}, {0,(0,-1)}, {0,(1,-1)}, {0,(1,0)}.

Here 0 denotes (0,0). This table is the intersection over b of D_(i(a+3,b))-D_(i(a,b)); it is checked exactly by the accompanying finite script. Every listed vector has x>=0,y<=0. The differences sum to zero around the single row cycle; hence each difference vanishes. The column argument again forces every residual to be zero. This completes the four-prime rigidity proof for every squarefree order except 210.

## 5. Exponents, exact prefix spectrum and broader counterexamples

For n divisible by 6 with exactly four distinct primes, write n=6pqr where rad(n)=6pq. Then [Q(xi_n):Q(xi_n^r)]=r, and powers 1,xi_n,...,xi_n^(r-1) are independent over Q(xi_n^r). Partition by residue modulo r. Vanishing is equivalent to independent vanishing in all r local orders 6pq. The global first n/3 prefix is equivalent to the local first 2pq prefix in every component. If (p,q)!=(5,7), each component is an even union of opposite pairs by Section 4, so the whole set is even.

For rad(n)=210 the exact local sets E,O from Section 3 apply independently. A total odd weight requires an odd number t>=1 of odd components. With fixed t, the attainable weights are the odd arithmetic interval from 140r+11t to 210r-23t with step two, because sums of step-two integer intervals have no gaps. This interval is contained in the t=1 interval; t=1 itself gives every weight in that interval. Similarly all even weights 140r,140r+2,...,210r are obtained using even components alone, and no subset with full prefix has weight below 140r (the local minimum). This proves the exact prefix classification for arbitrary exponents.

Finally, for every multiple n=210r, even with other primes, any choice of r independently vanishing subsets of order 210 lifts to a vanishing subset of order n via i -> h+ri for component h. This direction needs no field-independence assumption. Taking one odd local weight in O and all other local weights in E fills the entire odd interval [140r+11,210r-23]. Each resulting subset contains the full first n/3 prefix and strictly beats every triangle-plus-disjoint-pairs construction. Thus the original conjecture has an explicit, exact infinite counterexample interval. The rigidity theorem concerns full-prefix witnesses; it does not by itself exclude other strict first differences at orders larger than 210.

## Verification status

Mathematical proofs and exact finite certificate above; independent peer review of the new companions is requested. No new original problem count. The original A131 result remains under external priority HOLD and second-review requirement; the new results do not depend on resolving the inaccessible answer-count discrepancy. Exact Python uses only standard-library integer arithmetic. The first-difference Lean model is separate from the field-theoretic and DP arguments; no blanket claim of end-to-end formalization is made.
