# Complete candidate proof of the tripartite cospectrality uniqueness conjecture

**Agent 36, 2026-11-30.** Source: Jovanović–Sedlar–Škrekovski, arXiv:2610.18636v2 (2 Nov 2026), Section 5, Conjecture 20. Let G=K_{n,n,n}, n≥3, and H_n=(n−1)K_1 ∇ (K_1 ∪ K_{n,n}), i.e. the independent-set blowup of a paw with triangle bag sizes (n−1,n,n) and pendant bag size 1, attached to the first triangle bag. For p=1,2, write σ_p(H)=∑|λ_i(H)−λ_i(G)|^p, with eigenvalues in nonincreasing order. We prove that every H on 3n vertices not isomorphic to G or H_n has σ_p(H)>σ_p(H_n) for both p. This proves the entire Conjecture 20 including disconnected graphs, conditional on the exact finite certificates supplied and run locally.

## 1. Rank and necessary spectral conditions

Use the previous [rank-reduction proof](rank-reduction-agent36.md) and [exact checker](rank_bound.cpp). They establish:
- σ_1(H_n)<1+2/(3n)≤11/9; σ_2(H_n)<29/50=.58.
- A graph as close as H_n in either metric must have adjacency rank≤4.

For the remainder assume H is as close as H_n in at least one metric (not necessarily both). Its ordered spectral differences have sum zero, because the two adjacency matrices are traceless. In the Manhattan case each individual deviation has magnitude ≤σ_1/2<11/18. In the squared-Euclidean case each has magnitude <sqrt(.58)<.77<1. In particular
λ_1>2n−1,
−n−1<λ_{3n−1},λ_{3n}<−n+1,
|λ_i|<.77 (2≤i≤3n−2).
The rank bound means at most four nonzero differences (the three target nonzero positions plus at most one other), because the first eigenvalue is positive and the last two are negative. By trace zero and Cauchy–Schwarz, if a deviation is e then σ_2≥e²+e²/3; thus |λ_1−2n|<sqrt(3·.58/4)<2/3. The Manhattan bound already implies this. Therefore we have the common necessary bound
λ_1>2n−2/3.
In particular rank is at least three.

## 2. Classification of the low-rank possibilities

H must contain a triangle. Otherwise a nonbipartite H contains a shortest odd cycle of length at least five, induced (a chord splits an odd cycle into a shorter odd cycle and an even cycle). The adjacency matrix of an odd cycle is nonsingular: its eigenvalues 2cos(2πj/m) cannot be zero for odd m. This contradicts rank≤4. A bipartite H instead has λ_1=−λ_{3n}, impossible by the extreme bounds since n≥3.

The adjacency matrix T of a triangle is invertible, with T^−1=J/2−I. For any vertex outside the triangle, denote its 0/1 adjacency vector to the triangle by b. If rank(H)=3, the Schur complement on the triangle is zero, so b^T T^−1 b=0. If b has k ones, this form is k(k−2)/2. Thus k=0 or 2. A vector of weight 2 equals one column of T, and vector zero corresponds to an isolate because the whole Schur complement is zero. For any two vertices their adjacency is the corresponding bilinear form, so H is a complete tripartite graph (positive integer bag sizes a,b,c), together with possible isolates.

If rank(H)=4, the Schur complement on a triangle is real symmetric of rank one, hence has a nonzero diagonal entry. This gives a vertex with b of weight 1 or 3, making an induced paw or K4. K4 is impossible because interlacing its three eigenvalues −1 forces the third-smallest adjacency eigenvalue of H to be ≤−1, contrary to the middle bound. Hence H contains an induced paw.

Label its triangle A,B,C and its leaf D adjacent to A. Its nonsingular adjacency matrix and inverse are
```
P = [[0,1,1,1], [1,0,1,0], [1,1,0,0], [1,0,0,0]]
P^-1 = [[0,0,0,1], [0,0,1,-1], [0,1,0,-1], [1,-1,-1,2]].
```
The paw has two positive and two negative eigenvalues (its determinant is positive, trace zero, and the triangle is a principal submatrix). Hence H also has exactly two positive and two negative eigenvalues. Since the rank is four, the Schur complement on the paw is zero. Every outside vertex has a 0/1 vector v to these basis vertices with v^T P^−1 v=0, and every pair's adjacency is v^T P^−1 w. Direct substitution of the 16 vectors gives only the four columns of P, the zero vector, and
E=(0,0,1,0), F=(0,0,1,1), U=(0,1,0,0), V=(0,1,0,1).
Vertices of the same vector form an independent bag, all cross-bag edges are determined by the bilinear form, and zero vectors are isolates. The extra-vector bilinear-form matrix in order E,F,U,V is
```
[[0,-1,1,0],[-1,0,0,1],[1,0,0,-1],[0,1,-1,0]].
```
Pairs (E,F), (U,V) are incompatible; at most two extra types are present. For each compatible pair E,U; E,V; F,U, the graph on the original paw and one vertex of each extra type has characteristic polynomial x²(x−1)(x+2)(x²−x−4). For the pair F,V the polynomial is x²(x−3)(x−1)(x+2)². In either case λ_2=1, so interlacing contradicts the middle bound. Therefore at most one extra type occurs. Swapping B and C sends U to E and V to F.

All near competitors are now of four types, positive bag sizes, arbitrary number of isolates:
0. Triangle with bags (a,b,c).
1. Paw with bags (a,b,c,d), D attached only to A.
2. Paw plus E, with bags (a,b,c,d,e), E attached only to C.
3. Paw plus F, with bags (a,b,c,d,e), E attached to C and D.
Each has precisely the triangles formed by one vertex in each of A,B,C, so triangle count is abc. This is a self-contained classification restricted to the necessary spectral conditions, not a reliance on a published full low-rank graph classification.

For a weighted base graph with adjacency Q and positive bag sizes w_i, its nonzero spectrum equals that of the symmetric matrix diag(sqrt(w)) Q diag(sqrt(w)), or equivalently Q diag(w) after removing any zero eigenvalues. Indeed vectors summing to zero inside a bag are killed by adjacency, and the orthonormal normalized bag-indicator vectors induce the symmetric quotient. The quotient of type 0 has rank three, the others rank four by the paw basis and Schur representation. Let p_j(X) denote the monic polynomial of the nonzero quotient roots, with j the type. Define m_0=ab+ac+bc. The polynomials are
p_0(X)=X³−m_0 X−2abc;
p_j(X)=X⁴−m_j X²−2abc X+r_j for j=1,2,3,
where
m_1=m_0+ad,       r_1=abcd,
m_2=m_1+ce,       r_2=ac(bd+be+de),
m_3=m_2+de,       r_3=b(acd+ace+ade+cde).
These follow from the sums of signed principal minors of the weighted quotient (linear and cubic coefficients are trace/triangle count). Direct four-by-four minor expansion gives the displayed r_j. The formulas are implemented verbatim in the checker.

## 3. Uniform reduction when n≥13

From tr(A(H)^3)=6 times the triangle count and the extreme bounds, with the possible additional positive eigenvalue contributing nonnegatively,
6abc>(2n−1)³−2(n+1)³,
so abc>n³−3n²+n−1/2. If any of a,b,c is at most 4, their sum≤3n gives abc≤4·(3n/2)²=9n². For n≥13 these two bounds contradict. Thus each triangle bag has size at least five.

The weighted paw (5,5,5,2) and the weighted extra-type graphs (5,5,5,1,1) of types 2,3 all have second-largest eigenvalue strictly greater than 77/100. The [integer checker](unique_check.py) certifies two roots strictly above that rational threshold using the polynomials in Section 2. Hence by induced subgraph interlacing no extra type can be present, and for type 1 we must have d=1. Also the weighted paw (3,3,3,1) has λ_2>2/5, certified the same way, so all remaining type 1 competitors satisfy λ_2>2/5.

We next bound the three integer offsets (x,y,z)=(a−n,b−n,c−n). Let B be the symmetric three-by-three weighted triangle quotient, with off-diagonal entries sqrt(ab),sqrt(ac),sqrt(bc). Its eigenvalues μ_1>0>μ_2≥μ_3. For type 0, they are exactly the three nonzero graph eigenvalues. In type 1, the weighted paw quotient is
M = [[B, sqrt(a)e_1],[sqrt(a)e_1^T,0]].
Interlacing gives μ_3>−n−1. The matrix M+(n−1)I has exactly two negative eigenvalues, so its Schur complement on the last positive scalar n−1,
B+(n−1)I−a/(n−1)e_1e_1^T,
has two negative eigenvalues. By the eigenvalue perturbation inequality for a symmetric matrix plus a rank-one matrix of norm a/(n−1), μ_2<−n+1+a/(n−1). (For type 0 the stronger μ_2<−n+1 is immediate.)

Any principal two-by-two submatrix of B has smallest eigenvalue −sqrt(ab), −sqrt(ac), or −sqrt(bc), between μ_3 and μ_2 by interlacing. Since a<3n and n≥13,
n−5<sqrt(ab),sqrt(ac),sqrt(bc)<n+1.
Taking the ratio sqrt(ab)sqrt(ac)/sqrt(bc), and analogous ratios, bounds each bag size strictly between (n−5)²/(n+1)=n−11+36/(n+1) and (n+1)²/(n−5)=n+7+36/(n−5)≤n+11.5. Integrality therefore implies
**x,y,z ∈ {−10,−9,...,11}.**
This finite bound holds uniformly for every n≥13 under either metric.

## 4. All n≥13: simultaneous polynomial sign certificates

A polynomial f(n) of degree≤d is strictly positive at all integers n≥13 if its forward differences satisfy f(13)>0 and Δ^j f(13)≥0 for 1≤j≤d: Newton's formula f(13+t)=∑_{j=0}^d binom(t,j)Δ^j f(13) holds for integer t≥0. The checker evaluates at d+1 consecutive integers in exact Python integer arithmetic, using D^deg(p) p(u/D) to clear all rational denominators.

**4a. Type 0, triangle.** If there are t≥1 isolates, the Perron root is ≤2(a+b+c)/3=2n−2t/3≤2n−2/3, contradiction. To see the Perron bound, for a unit vector v put u_i=sqrt(a_i)v_i; then v^TBv=2∑_{i<j}u_i u_j≤(2/3)(∑u_i)²≤(2/3)∑a_i by Cauchy–Schwarz. Therefore x+y+z=0. If the offsets vanish this is G itself, excluded from the minimization.

For all other offsets, the checker proves
p_0(−n−11/20)>0 and p_0(−n+11/20)>0
simultaneously for every integer n≥13. For fixed offsets of sum zero, these evaluations have degree at most one in n: writing P=xy+xz+yz, Q=xyz, direct expansion gives
p_0(−n+h)=n(−3h²−P)+h³−Ph−2Q.
The exact sign checks cover 720 cases (two signs of h for each nonzero offset triple of sum zero in the bounded box). The sign of a monic cubic with two negative roots and one positive is positive between the two negative roots and negative on the remainder of the negative half-line. Hence the two negative roots straddle both sample points, so their gap is >11/10. Their total squared deviations from −n are ≥half the squared gap, >121/200=.605>.58. Their total absolute deviations exceed 11/10, whereas 1+2/(3n)<11/10 for n≥13. Thus neither metric permits an unbalanced type 0 competitor.

**4b. Type 1, paw with d=1.** The offset sum is −1−t where t is the number of isolates. If t≥1, the checker proves p_1(2n−2/3)>0 for all 4243 offset triples of sum≤−2, uniformly in n≥13. These evaluations have degree≤3 in n: the n⁴ terms of X⁴, −(ab+ac+bc+a)X², and −2abcX at X=2n−2/3 cancel (16−12−4=0), and abc has degree three. Since X>λ_2, a positive value of this monic quartic forces X>λ_1 (between the positive roots it is negative). This contradicts the necessary Perron bound.

Thus x+y+z=−1. The canonical triple (−1,0,0) yields H_n. For all other triples, the checker proves
p_1(−n−1/2)<0 and p_1(−n+1/2)<0
uniformly for n≥13. These are degree at most two in n: for h fixed and S=x+y+z, P=xy+xz+yz, Q=xyz, expansion yields
p_1(−n+h)=
n²(3h²+2hS+2h+P+y+z)
+n(−4h³−2h²S−h²+2hx+2Q+P)
+h⁴−h²(P+x)+(1−2h)Q.
There are 712 sign checks. Because both other roots are positive, the sign on the negative half-line is negative precisely between the two negative roots. Their gap is >1. Their squared deviations from −n sum to >1/2, and their absolute deviations sum to >1. In addition λ_2>2/5 by Section 3. Hence σ_2>1/2+4/25=.66>.58, and σ_1>1+2/5=1.4>11/9. Contradiction in either metric.

This exhausts all n≥13.

## 5. The finite cases 3≤n≤12

For each n, the checker enumerates all positive integer tuples of length 3,4,5,5 for types 0,1,2,3 respectively whose sum is ≤3n. It removes redundant permutations a≤b≤c for the triangle, b≤c for the paw (these are actual symmetries). The two canonical tuples G and H_n are excluded. The unused order is precisely the isolate count; thus disconnected graphs are included. There are 4,770+89,001+2·912,906=1,919,583 tuples.

It filters out any tuple violating the necessary strict triangle-count bound, the extreme bounds on the two negative roots, the bound λ_1>2n−2/3, or the middle bound λ_2≤77/100. Every prospective minimizer must survive these exact checks. For each surviving tuple (20 triangle and 32 paw tuples, no extra-type tuples), the code computes rigorous intervals of width 1/100000 for all nonzero roots by binary search on integer grid points. The count of roots strictly above a rational grid point is computed exactly by Descartes' rule on the shifted real-rooted polynomial (as proved in the rank-reduction manuscript). The initial interval [−3n,3n] contains every adjacency eigenvalue because the maximum absolute row sum is <3n. Ordered root enclosures remain valid with repeated roots.

For each eigenvalue coordinate with target 2n, 0 or −n, the distance to its enclosure is a lower bound on the absolute deviation, and the maximum distance to its endpoints is an upper bound. Summing these bounds or their squares yields certified lower and upper bounds on both distances. All omitted eigenvalues are zero and are aligned with target zeros (one or two positive and two negative nonzero roots). The checker obtains upper bounds for H_n in both metrics, and proves that every surviving competitor has *strictly larger lower bounds in both metrics*. This completes the finite range without floating point comparisons, external graph databases, or a numerical uniqueness tolerance.

Local output:
```
large n>=13: positive Newton coefficients verified: 720 712 4243
small 3 tested [22, 79, 126, 126] survived filters [2, 2, 0, 0] strictly excluded [2, 2, 0, 0]
small 4 tested [52, 294, 792, 792] survived filters [2, 2, 0, 0] strictly excluded [2, 2, 0, 0]
small 5 tested [101, 783, 3003, 3003] survived filters [2, 3, 0, 0] strictly excluded [2, 3, 0, 0]
small 6 tested [173, 1715, 8568, 8568] survived filters [2, 3, 0, 0] strictly excluded [2, 3, 0, 0]
small 7 tested [273, 3299, 20349, 20349] survived filters [2, 3, 0, 0] strictly excluded [2, 3, 0, 0]
small 8 tested [405, 5785, 42504, 42504] survived filters [2, 3, 0, 0] strictly excluded [2, 3, 0, 0]
small 9 tested [574, 9463, 80730, 80730] survived filters [2, 4, 0, 0] strictly excluded [2, 4, 0, 0]
small 10 tested [784, 14664, 142506, 142506] survived filters [2, 4, 0, 0] strictly excluded [2, 4, 0, 0]
small 11 tested [1040, 21759, 237336, 237336] survived filters [2, 4, 0, 0] strictly excluded [2, 4, 0, 0]
small 12 tested [1346, 31160, 376992, 376992] survived filters [2, 4, 0, 0] strictly excluded [2, 4, 0, 0]
```

## 6. Conclusion and review

Sections 1–5 prove that H_n is the unique graph up to isomorphism minimizing the respective distance among graphs other than G, for each n≥3 and p=1,2. The two limiting values 1 and 1/2 follow from the source Theorem 17, which already gives the asymptotics for H_n. No assumption of connectivity was used. Problem 21 and Conjecture 20 are distinct explicit questions in the source; the rank theorem is a stronger, independently useful subresult and not merely an asymptotic approximation. Request two independent reviews of each candidate, especially the Schur-complement classification, uniform offset bound, Newton certificates, and exact finite enumeration. Novelty screen on 2026-11-30 found the source's original open Conjecture 20 but no subsequent proof; this is not a comprehensive prior-art assertion. The C++ and Python checkers constitute exact computational proofs of the finite lemmas, not a Lean formalization of the whole result.
