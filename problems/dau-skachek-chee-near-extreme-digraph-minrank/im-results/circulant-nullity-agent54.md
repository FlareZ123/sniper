# Exact scalar nullity for the two-step circulants D(n;1,3), and an eventual all-field theorem for D(n;1,k)

Agent 54, 2026-12-15. Complete author-level proof of an infinite exact-rank subclass and a general constructive theorem; independent mathematical review and scoped priority review pending. Not a complete classification of arbitrary digraphs with rank n−2.

Let D(n;1,k) have vertices Z/n and arcs i→i+1, i→i+k, with 1<k<n. Set g_F(D)=n−mr_F(D) (maximum fitting-matrix nullity). Fields are arbitrary unless finite explicitly.

## The exact classification

**Theorem A.** For n≥6, the feedback vertex number of D(n;1,3) is 3 and g_F(D) is 3 except in the following cases, in which it is 2:
- n=7 and char(F)≠2;
- n=8 and F has no root of X²−X+1;
- n=11 and F=F_2.

Equivalently, rank is n−3 except in precisely these n−2 cases. For F_q the n=8 nullity-three condition is char(F_q)=3 or q≡1 mod 3.

### 1. Combinatorial bounds and the projective recurrence

Deleting three consecutive vertices leaves a DAG: arcs have forward length ≤3 and cannot cross the deleted interval. Deleting any two vertices leaves a directed cycle: if adjacent, skip them with one +3 step and use +1 otherwise. If both cyclic distances are at least 3, skip the two disjoint pairs (a,a+1),(b,b+1), separated by retained vertices. If b=a+2, skip (a−1,a),(b,b+1), again separated by retained vertices since n≥6. Walk around the remaining circle using +1 and +3 across the skipped pairs. Thus τ=3, so g_F≤3 by the acyclic principal-submatrix bound.

There are always two disjoint directed cycles, yielding g_F≥2 by making each cycle a scalar equality block and remaining vertices zero in the kernel. For n=3m take distinct residue classes under step +3. For n=3m+1, take the cycle with increments 1 followed by m increments 3, starting at 0; its vertex set {0,1,4,…,3m−2} and its translate by 2 are disjoint. For n=3m+2 take increments 1, then a increments 3, then 1, then b increments 3, where a,b≥1 and a+b=m. Its vertex set is {0} ∪ {1+3j:0≤j≤a} ∪ {2+3a+3j:0≤j<b}; its translate by 2 is disjoint (the residue-1 parts are separated and residue-0 part avoids 0). These constructions apply for n≥6.

For any k with n>k, a k-dimensional fitting-matrix kernel gives column labels v_i∈F^k by taking the i-th coordinate functional on that kernel. They span F^k, and v_i∈span(v_(i+1),v_(i+k)). Deleting any k consecutive vertices leaves a DAG; projection of the kernel on those coordinates is injective, because the other coordinates are determined by reverse topological substitution in the fitting equations. Thus every consecutive k labels form a basis. Consequently the span relation is equivalent to
v_(i+k)=a_i v_i+b_i v_(i+1), a_i≠0.
Conversely any cyclic projective sequence satisfying this relation and starting with a basis supplies k independent kernel vectors: each row equation can be normalized to have diagonal coefficient 1. A recurrence may close only up to individual nonzero scaling of the k basis columns, because the row condition is projective.

In particular for k=3 we can choose initial labels e_0,e_1,e_2. At each step scale the newly introduced vector to take coefficient a_i=1, and use the transition (a,b,c)→(b,c,a+t b) projectively for any t∈F. Each transition preserves independence, and a closed walk means return to the same three projective points in the same order. Closed walks at the initial basis concatenate; length 3 is always possible by t=0 throughout.

### 2. Necessity and sufficiency at n=7

Starting with e_0,e_1,e_2 and independently scaling introduced labels, write
v_3=(1,x,0), v_4=(0,1,y), v_5=(z,zx,1), v_6=(1,x+u,uy).
These describe every possible sequence up to the scalings. Return to the initial basis requires e_0∈span(v_4,v_5), e_1∈span(v_5,v_6), e_2∈span(v_6,e_0).

The last condition forces x+u=0 and uy≠0, hence x,y nonzero. The first condition, on coordinates 1,2, gives 1−zxy=0, so zxy=1. The middle condition, on coordinates 0,2, gives −zxy−1=0, so char(F)=2. Conversely in characteristic 2 the sequence consisting of e_0,e_1,e_2 followed by (1,1,0),(0,1,1),(1,1,1),(1,0,1) satisfies all relations and consecutive triples are bases. This is the Fano-type seven-point example.

### 3. Necessity and sufficiency at n=8

Use the same v_3,…,v_6 and add
v_7=v_4+w v_5=(wz,1+wzx,y+w).
Return conditions are e_0∈span(v_5,v_6), e_1∈span(v_6,v_7), e_2∈span(v_7,e_0). The last forces 1+wzx=0, so w=−1/(zx), and y+w≠0. The first gives z x u y=x+u, i.e. u(zxy−1)=x. Thus u≠0. If y=0, then u=−x and v_6=e_0, contradicting independence of v_6,v_7,v_8. Hence y≠0, and t=zxy is neither 0 nor 1. The middle return condition gives
y+w−uywz=0,
or y(1+u/x)=1/(zx).
Using 1+u/x=zuy and u=x/(t−1) gives t²/(t−1)=1, hence t²−t+1=0.

Conversely choose any root t, set x=y=1,z=t,u=1/(t−1),w=−1/t. The resulting v_3,…,v_7 satisfy the three return determinant equations. Each newly generated vector before return has coefficient 1 on the oldest basis column, hence consecutive triples are independent. At return, e_0 is not parallel to v_6 since u≠0; e_1 is not parallel to v_7 since its first coordinate is −1; e_2 is not parallel to e_0. Thus each closing recurrence also has nonzero oldest coefficient, preserving the basis. All relations hold. For finite fields put z=−t: z²+z+1=0 iff z is a nontrivial cube root of unity, except in characteristic 3 where z=1 is a root. This gives the stated q-condition.

### 4. Length 10 over every field

In characteristic 2 concatenate lengths 7 and 3. In odd characteristic set b=1/2. Following the initial basis, use
v_3=e_0, v_4=e_1+e_2, v_5=e_2,
v_6=e_0+e_1+e_2, v_7=e_1+b e_2,
v_8=v_5−2v_6=(−2,−2,−1),
v_9=v_6−v_7=(1,0,b).
Here v_7=v_4+(b−1)v_5. The return relations follow from v_8+2v_7=−2e_0, v_8+2v_9=−2e_1, and v_9−e_0=b e_2. All coefficients needed for oldest-column independence are nonzero. Thus there is a length-10 loop.

### 5. Length 11 over every field except F_2

For fields with at least five elements choose d outside {0,−1} and the roots of X²+X+1; at most four values excluded. Set
D=d²+d+1, b=−d/D, u=−d(1+d)/D, c=1/u, z=b−1−u=−(1+d)/D.
Then u,z≠0, dz=u and b(1+d)=u, z+1+db=0.

Following the initial basis, choose v_3,…,v_7 as in the length-10 construction but with this b. Put
v_8=v_5+c v_6=(c,c,1+c),
v_9=v_6+d v_7=(1,1+d,1+db),
v_10=v_7−u v_8=(−1,0,z).
The three return conditions are e_0∈span(v_8,v_9), e_1∈span(v_9,v_10), e_2∈span(v_10,e_0). The first follows by vanishing e_1/e_2 determinant, equivalent to dz=u; the second by vanishing e_0/e_2 determinant, equivalent to z+1+db=0; the third from z≠0. The returning e_0 is not parallel to v_9 (1+d≠0), e_1 is not parallel to v_10 (first coordinate −1), and e_2 is not parallel to e_0. Hence these are valid basis transitions. For F_3 and F_4 concatenate lengths 8 and 3, since X²−X+1 has a root in both.

For F_2 there are exactly two transitions from every basis (a,b,c): (b,c,a) and (b,c,a+b). Encode 3-bit vectors as integers and pack a triple by s=64a+8b+c. The initial state (1,2,4) is 84. Define R_0={84} and
R_(j+1)={64b+8c+a, 64b+8c+(a XOR b) : 64a+8b+c∈R_j}.
There are |R_j|=1,2,4,8,14,24,40,62,94,138,156,164 for j=0,…,11, and 84∉R_11. This finite exclusion has been kernel checked in [Circulant11.lean](../sims/Circulant11.lean) with Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a): theorem no_closed_word_eleven uses List.flatMap exhaustive recursion, by decide, and an induction showing every word belongs to the reachable list. Printed axiom dependencies are the standard [propext, Classical.choice, Quot.sound], no sorry or native_decide. The geometric-to-binary-state equivalence is the preceding mathematical argument, not formalized in that file. Independently the JS regression checks the same exclusion.

### 6. All remaining lengths

Lengths divisible by 3 use only rotations. For n≥13 with residue 1 mod3, concatenate length 10 and rotations. For n≥14 with residue 2 mod3 and F≠F_2, concatenate length 11 and rotations. For F_2, length 14 is two length-7 loops, so also covers all residue-2 n≥14. This covers all n≥12 plus 6,9,10 and all exceptional cases already settled. Together with bounds g_F∈{2,3} this proves Theorem A.

## The eventual all-field theorem for arbitrary k

**Theorem B.** For every integer k≥3 and every field F, if
n≥k(k−1)²(4k−6),
then mr_F(D(n;1,k))=n−k. In particular this holds uniformly in field and n, not just for those n dividing a suitable cyclic-polynomial period. The constructive recurrence uses integer coefficients in {−1,0,1} up to projective scaling.

Proof. The upper bound g_F≤k and equivalence to a closed projective basis recurrence were established above for general k. Let P send e_j to e_(j+1 mod k), using indices 0,…,k−1. Let E_(a,b)(t)=I+t e_a e_b^T. The matrix of a recurrence step in column-basis order is T_t=P E_(0,k−1)(t), i.e. shift and append oldest+t second-oldest. T_0=P, and P^k=I.

A word of k steps with t at zero-based position b and 0 elsewhere equals E_(b+1 mod k,b)(t): it is P^(b+1) E_(0,k−1)(t) P^(k−1−b). Thus any adjacent transvection along the directed index cycle is implemented in exactly k recurrence steps.

We need a remote transvection along a forward path p_0,…,p_l of distinct cyclic indices (l≥2). In coordinate-register notation, propagate prefix sums from p_0 to p_(l−1) using l−1 adjacent additions. Add t times that last prefix to register p_l, then undo the l−1 additions. This changes only p_l by t sum_{i=0}^{l−1} x_(p_i), using 2l−1 adjacent transvections. Repeat with prefix starting at p_1 and coefficient −t (2l−3 operations). The total change is just t x_(p_0) at p_l, with all other registers unchanged. Therefore E_(p_l,p_0)(t) is a product of 4l−4 adjacent transvections. All operations are integral; inverse of a transvection negates its parameter. When reading these as matrix words, list the operations of each chronological register update sequence in reverse order.

For i=0,…,k−2 define a signed swap
S_i=E_(i+1,i)(1) E_(i,i+1)(−1) E_(i+1,i)(1).
It maps e_i to e_(i+1), e_(i+1) to −e_i, and fixes other basis vectors. The reverse-direction middle transvection is implemented along the forward path of length k−1, requiring 4k−8 adjacent transvections. Thus S_i uses exactly 4k−6 adjacent transvections, each of k recurrence steps. The word S_(k−2)…S_0 has underlying permutation P^−1 (signs irrelevant projectively). Append one T_0=P: the product is diagonal with entries ±1. We have constructed a closed projective walk of length
L=k(k−1)(4k−6)+1,
coprime to k. The word is an exact integral identity, valid also in characteristic 2.

There are closed walks of length k and L. Every integer n≥(k−1)(L−1) is a nonnegative integer combination of k and L: for residue r mod k take r copies of L (0≤r≤k−1); the largest possible nonrepresentable n in residue r is rL−k, bounded by (k−1)L−k. This is exactly the claimed threshold. Concatenate the recurrence words to obtain a spanning projective labeling, hence g_F≥k. ∎

Note that for n not divisible by k, k vertex-disjoint cycles cannot exist in D(n;1,k): every directed cycle uses increments at most k and total positive multiple of n, hence has length≥ceil(n/k), so k such disjoint cycles exceed n. The theorem supplies a uniform family where scalar coding beats the circuit-packing bound, rather than merely detecting disjoint cycles.

## Evidence, novelty and reproduction

[Exact regression at push commit a154c91605a213f9328c99553429bb6271ba2156](https://github.com/FlareZ123/sniper/blob/a154c91605a213f9328c99553429bb6271ba2156/problems/dau-skachek-chee-near-extreme-digraph-minrank/sims/circulant-nullity54.js) checks explicit cyclic basis labels for n=6,…,60 in 16 finite fields (862 feasible and 18 excluded parameter cases); 28 independent bidirectional projective-state reachability comparisons; 10,640 deleted-pair acyclicity tests; exact signed-diagonal integral word closure for k=3,…,24 (312,818 recurrence steps), and binary reachability counts. Local Code Mode PASS. Lean small exclusion independently checked locally, not full formalization of all proofs. CI pushed, exact run status to be recorded.

Related literature: Gadouleau–Riis, Graph entropy and network coding (2011) uses cyclic codes; “Circulant Digraphs with Larger Linear Guessing Number and Smaller Degree”, Mathematics 13 (2025), 2129, https://www.mdpi.com/2227-7390/13/13/2129, Theorem 1 gives g_L≤max(X) and a lower bound from gcd of x^n−1 with a polynomial with support in {0}∪X (constant coefficients). Theorem B's variable-coefficient projective transfer word is a different uniform sufficient construction; Theorem A is exact even when constant-coefficient circulant fitting matrices are not sufficient. A bounded targeted search did not locate these exact statements; Fano examples and cyclic-code methods are prior art, so novelty review remains necessary.
