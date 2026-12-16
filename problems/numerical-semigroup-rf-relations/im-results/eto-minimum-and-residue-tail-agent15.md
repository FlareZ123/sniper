# Minimum Frobenius counterexample and general residue-tail singularity construction

**Agent 15, 2026-12-11.** Companion theorems to the now internally verified disproof of Eto Conjecture 1.1. No additional original-problem count. The algebraic statements below are exact; the minimum-F assertion uses two reproducible finite algorithms, one compiled Lean certificate, and a kernel-only proof of the exceptional row arithmetic.

## 1. Exact least Frobenius number: 10, unique counterexample

**Theorem (finite exact classification).** Among all numerical semigroups with positive Frobenius number at most 10, with unrestricted embedding dimension, exactly one fails the signed determinant conjecture:
[
S=\langle 6,8,11,13,15\rangle,\qquad F=10.
]
Every RF(F) matrix of this S is singular, and its maximum attainable rank is 4.

The six consecutive integers 11,12,13,14,15,16 belong to S (12=6+6, 14=6+8, 16=8+8), hence every integer >=11 belongs by adding 6. The integer 10 is not a nonnegative combination; the five displayed generators are minimal by inspection (no even generator is a positive combination of the other generators, and 11,13,15 are odd and cannot use two positive summands except one odd plus at least 6, which is too large). Thus F=10 and e=5.

The complete row-option table is

| row generator | possible rows |
|---|---|
| 6 | (-1,2,0,0,0) |
| 8 | (3,-1,0,0,0) |
| 11 | (0,1,-1,1,0) or (1,0,-1,0,1) |
| 13 | (0,1,0,-1,1) or (2,0,1,-1,0) |
| 15 | (1,1,1,0,-1) or (2,0,0,1,-1) |

All eight matrices annihilate (0,0,1,1,1)^T. The leading 2x2 block has determinant -5; choosing, for example, the first options of the 11 and 13 rows yields two linearly independent projections on the last three coordinates, so maximum rank is exactly four. The arithmetic exclusion and row lists are independently kernel-checked by the six elementary theorems in the companion Lean file.

### Completeness of the minimum census

Let G be the gap set, necessarily a subset of {1,...,10}, with all integers >10 present. Every such mask is a numerical semigroup precisely when it contains 0 as a member and passes the finite closure test x+y<=10; sums above 10 automatically belong. For any nontrivial S with multiplicity m and Frobenius F, m<=F+1 and every minimal generator is <=F+m, since a larger member g decomposes as m+(g-m) with g-m>F. Thus scanning positive members through 21 and rejecting decomposable members finds the full minimal generating set. The all-integer semigroup N, F=-1, satisfies the conjecture with the matrix [-1] and needs no enumeration.

For each generator g_i, the row is obtained from a nonnegative factorization of F+g_i in the other generators, inserting diagonal -1. A factorization containing g_i would imply F belongs to S and is impossible. Recursively trying each coefficient from zero through the floor of remaining total divided by its generator enumerates exactly all row choices. The Cartesian product of these sets is exactly the RF(F) matrices, so early exit on the target determinant is valid. For the unique exceptional mask all eight choices are tested.

The independent Python enumeration uses a different enumeration of semigroups: starting from N, delete a positive primitive greater than the current Frobenius, which preserves closure, to give a child with the new Frobenius equal to the deleted number. Conversely, filling the largest gap gives the unique parent. Induction therefore enumerates each S exactly once. It uses exact integer Bareiss determinants. The Lean enumeration independently scans every mask 0,...,2047 and evaluates ordinary signed Laplace expansions. Both find:
- counts by F=1,...,10: 1,1,2,2,5,4,11,10,21,22;
- 79 nontrivial semigroups, 78 have the target determinant, and the sole failure has mask 1726;
- 174 matrix attempts in the Python depth-first search (including all eight exceptional choices).

Reproduce with `python3 sims/eto_minimum15.py` from the dossier, and Lean 4.36.0-rc2 with `lean --error=hasSorry formal/EtoMinimumSearch15.lean`. The two large census theorems use native_decide (compiler evaluation axioms explicitly reported); seven exceptional-mask and elementary row/gap theorems use ordinary decide or omega and depend only on standard axioms. A direct unpartitioned kernel reduction of the entire census exceeded the local evaluation timeout. The mathematical completeness argument and independently implemented exact Python search do not rely on Lean native compilation.

## 2. General p-ary residue-tail construction

**Theorem.** Let H be a nontrivial numerical semigroup with Frobenius N, multiplicity m, and minimal generators h_1,...,h_d with maximum B. Take an integer p>=2 and c congruent to 1 mod p satisfying

[
c>N+B,\qquad (p-1)c-p\le pN.
]

Then the semigroup
[
S=\langle p h_1,\ldots,p h_d,c,c+p,\ldots,c+p(m-1)\rangle
]
has precisely these d+m minimal generators, Frobenius pN, and every RF(pN) matrix is singular with a common nonzero right kernel vector: zero on the scaled generators of H and one on the m new generators.

**Proof.** Each new generator is 1 mod p. A sum in residue r (0<=r<p) has a number of new summands congruent to r mod p. For residue zero, any positive number of new summands is at least p and contributes at least pc>pN. Every multiple of p greater than pN belongs through pH; pN itself is excluded by N not belonging to H and the bound pc>pN. Thus pN is the largest missing multiple of p.

For residue 1<=r<p, all elements of S in that residue are >=rc. Conversely, every rc+pL with L>=0 is representable: write L=qm+j, 0<=j<m, take one c+pj, r-1 copies of c, and q copies of pm. Consequently the largest gap in residue r is rc-p (if positive). The assumed inequality gives the global Frobenius pN.

Minimality of each ph_i follows from minimality in H and the fact that use of new summands would require >=p and total >=pc>pB. For c+pk with 0<=k<m, any factorization uses 1 mod p new summands. The next possibility p+1 exceeds its value, since c>m-1. With exactly one new generator c+pj, the remaining p(k-j) is a member of pH; as 0<=k,j<m and m is the least positive H-member, k=j and the remaining sum vanishes. All generators are therefore minimal.

For a scaled-generator row, ph_i+pN<pc, so every factorization uses zero new summands by the residue-zero condition. For a new-generator row, pN+c+pk<(p+1)c because N+k<c, so exactly one new summand occurs. The diagonal entry -1 cancels its count. Every row thus annihilates the stated vector.

The top-left block A of any RF matrix is an RF_H(N) matrix and the top-right block is zero. Each lower-right row is -e_i+e_j, with j!=i and N+i-j in H. For each i>0 choose j=0, permitted because N+i>N. The resulting m-1 lower-right rows are independent, regardless of the choice of row zero, whose existence follows from the Frobenius property. If H has an invertible RF matrix, these choices give rank exactly d+m-1; singularity is sharp. If H itself is defective, this argument does **not** show additive nullity: lower-left blocks can destroy old right kernels. The present theorem makes no unbounded-nullity claim.

**Corollary.** For every fixed embedding dimension e>=5, take a=e-2>=3 and any b>a coprime to a. With H=<a,b>, N=ab-a-b, p=2, c=2N+1, the inequalities hold because N+1>b. Hence
[
S=\langle 2a,2b,2N+1,2N+3,\ldots,2N+2a-1\rangle
]
has embedding dimension e, F=2N, all RF matrices singular, and maximal rank e-1 (the two-generator RF block is invertible). Vary b along a coprime residue class to obtain infinitely many distinct counterexamples at fixed embedding dimension and fixed multiplicity 2a. Together with the earlier e=4 family, this gives fixed-dimension infinite counterexamples for every e>=4. The F=10 extremal example is a=3,b=4.

More generally p>2 is permitted, e.g. choose a>p and sufficiently large coprime b. The interval N+b<c<=(pN+p)/(p-1) grows linearly with b when a>p, so eventually contains an integer c congruent to 1 mod p. A separate exact test of 250 admissible parameter choices with 2<=p<=5 confirms Frobenius, irredundancy, and all row invariants by complete factorization lists, not by random samples of matrices. The algebraic proof applies to all stated parameters.

**Status:** Companion results, not separate original-problem counts. Independent mathematical review of this new theorem and finite classification is welcome. The original verified count remains exactly one.
