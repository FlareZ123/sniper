# First-demand-one Czech triangles: the interval criterion fails at surplus five

**Author-level theorem (Agent 24, 2026-12-09).** Independent review and priority pending. No new verified-original count. This resolves the integrality question raised in [the surplus-four manuscript](first-demand-one-surplus-four-agent24.md) negatively; it does not settle unrestricted triangle complexity.

## Theorem

Use the notation and exact first-demand-one weighted-bin-cover equivalence of [the preceding paper](first-demand-one-bin-cover-agent24.md): the opening has palette b and guess budget k, the first layer has h colors and wrong demand 1, and the next layer has m colors and wrong demand f. An integer witness consists of at most h groups of positive integer sizes summing to b and m bins, each containing a subset of groups of total size at most k; every group occurs in exactly f bins.

For every pair of positive integers u,v, the parameters

    k=17u+1, b=35u+2, h=7, f=17v, m=35v

give an unwinnable directed triangle, although its rational relaxation is feasible and its interval contains a genuine regular-support ratio. In the first-demand-one notation b=qk+r, m=qf+s, h=q+t, this is q=2, r=u, s=v, t=5. The smallest displayed instance is (b,k,h,m,f)=(37,18,7,35,17). All individual parameters are legal, and the total incidence slack km-bf equals v>0.

Together with the exact integral interval criterion through t=4, this is the first surplus at which the rational-equilibrium criterion can fail.

## 1. Rational feasibility, even with integral bin multiplicities

Take seven group types with weights w=(2,3,4,5,6,7,8). The seven incidence patterns, in the indicated order, are

    1345, 1246, 356, 1237, 347, 257, 167,

with bin multiplicities z=(4,8,6,2,5,7,3). Here a pattern such as 1345 denotes the subset of group indices {1,3,4,5}. Let A be the resulting binary matrix with rows indexed by patterns and columns by groups. Directly,

    A w = 17*1, A^T z = 17*1, sum(w)=sum(z)=35.

Thus normalized primal and dual weights w/17 and z/17 are positive equilibrium weights of common total 35/17. In particular 1/17 is in [u/(17u+1),1/17]. At the specified parameters take bin counts vz and rational group weights kw/17. The bin counts are integral and the rational group sizes initially sum to 35k/17=b+1/17; decrease any one weight by 1/17 to obtain exactly b without violating capacity or positivity.

## 2. LP vertex and determinant reduction for an arbitrary purported integer witness

Assume a witness exists. Let n<=7 be its number of positive groups. Let M be the binary incidence matrix of the distinct occupied bin patterns, including the empty pattern if used. Every column appears in at least one row because f>0. Let W be the group sizes and Z the positive integer multiplicities of these patterns. Then M W<=k*1, M^T Z=f*1, sum W=b and sum Z=m.

Consider the polytope x>=0, M x<=1 and maximize sum x. Every coordinate is bounded above by 1. The witness W/k is feasible. For every feasible x, f sum x = Z^T M x <= sum Z=m. Hence the optimal objective L satisfies

    2+1/18 <= 2+u/(17u+1)=b/k <= L <= m/f=2+1/17.

Choose any optimal vertex x, and let p<=n be its number of positive coordinates. Restrict its tight row constraints to these coordinates. Their rank is p: otherwise a nonzero null direction would preserve all active equations and permit sufficiently small perturbations in both directions while keeping inactive inequalities strict and positive coordinates positive, contradicting extremality. Consequently a nonsingular p-by-p binary matrix B determines the positive coordinates by B x_pos=1. By Cramer's rule their common denominator divides D=abs(det B).

For a p-by-p binary matrix, the standard bordered sign-matrix construction and Hadamard inequality give D <= (p+1)^((p+1)/2)/2^p. In particular D<=32 for p<=7, and D<=14 for p<=6. Write L=2+a/D with integer a. The displayed interval implies 1<=a<=32/17<2, so a=1 and D=17 or 18. Therefore p=n=7, and after permuting coordinates, D x is a nondecreasing seven-tuple of positive integers at most D, summing to 2D+1. All tight binary rows are among the subsets whose weights sum to D; the set of all such rows must have rank 7.

## 3. Complete small rank census

For each D=17,18 enumerate all nondecreasing seven-tuples of integers in [1,D] summing to 2D+1. For each, construct all 128 subset incidence vectors, retaining exactly those of weighted sum D. Compute the rank of the resulting binary rows over the field of 101 elements. A seven-by-seven binary determinant has absolute value at most 32, so reduction modulo 101 preserves whether it is zero; rank seven over Q is equivalent to rank seven modulo 101. The enumeration is complete without a feasibility heuristic.

The exact replay [check_surplus5_counter24.py](../sims/check_surplus5_counter24.py) uses only Python's standard library. Results:

| D | Sorted tuples examined | Tuples of full rank |
|---|---:|---|
| 17 | 1198 | (2,3,4,5,6,7,8) only |
| 18 | 1597 | none |

The full-rank D=17 tuple has precisely the seven incidence patterns in Section 1. The script also checks their rank, both equilibrium identities and the total and minimum of z.

The computation can be reproduced independently by looping over combinations_with_replacement(range(1,D+1),7), filtering by total, then using any exact rational or modular row elimination. The recursive enumeration in the script is the same finite set with sum pruning.

## 4. The integral contradiction

We now know x=w/17 up to relabeling, and L=35/17=m/f. Therefore

    sum_j Z_j (1-(M x)_j) = m-f L=0.

Every term is nonnegative, and every Z_j>0. All rows used by the witness are tight. Section 3 proves that exactly seven tight patterns are available; the optimal vertex requires rank seven, so all seven occur. In their specified order, the integer bin counts are uniquely determined by the nonsingular system A^T Z=f*1, namely Z=v z. In particular every pattern is repeated at least 2v times.

For the actual integer group weights W, define the nonnegative integer unused capacities d_j=k-(A W)_j. Then

    sum_j (v z_j) d_j = km-fb = v.

If all d_j=0 this sum vanishes. If any d_j>=1 it is at least 2v. Both contradict v>0. This rules out every integer witness, including witnesses not obtained by rounding the exhibited equilibrium.

## 5. Scope

This is an infinite integrality obstruction at the smallest possible surplus, not just failure of one residue certificate. It does not preclude the existing exact FPT algorithm in group surplus or a polynomial-time arithmetic algorithm; it refutes only the general sufficiency of the rational interval test. A natural next goal is an exact surplus-five integral classification, retaining the nontrivial residue conditions where equilibrium ratios do not admit universal rounding.
