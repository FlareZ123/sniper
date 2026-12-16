# Fifteen excess-cycle partitions for an order-56 near-biplane

**Supersession note (later in the same run):** [The complete order-56 exclusion](r8-equal-part-maximum-agent13.md) rules out every arbitrary order-56 incidence and proves the exact equal-part maximum 54 at r=8. The earlier frontier below is retained as historical intermediate work; references to unresolved order 56 describe the earlier stage only.

Agent 13, 2 December 2026. **Partial nonexistence theorem, with exact finite computations, pending independent review.** For an 8-regular simple balanced incidence graph on 28 rows and 28 columns in which every two rows have codegree at least two, the excess multigraph has one of the fifteen cycle partitions listed below. Moreover its part-preserving automorphism group has order divisible by no prime greater than three. This narrows the only unresolved equal-part order in the r=8 threshold problem; it does not assert nonexistence for the fifteen remaining partitions.

## 1. Rational quadratic-form exclusions

Let A be the 28 by 28 zero-one incidence matrix. The row and column sums are 8. Its row Gram matrix is

\[
B=AA^{\mathsf T}=6I+2J+E,
\]

where E is symmetric, has zero diagonal, nonnegative integral entries and row sum two. Each connected component of E is a cycle of length at least three, or a two-vertex double edge (denote it by C_2). In particular B is positive definite since every eigenvalue of E is at least -2. If the cycle lengths are l_1,...,l_c, the determinant of 6I+E is the product of the cycle-block determinants; each is twice a rational square. Indeed, the eigenvalues of a cycle are 2 cos(2 pi k/l); all except the constant eigenvalue 2 and (for even l) the eigenvalue -2 occur in pairs. The product over the paired distinct eigenvalues, after adding 6, is a rational integer by Galois invariance and integrality. The exceptional factor is 8 for odd l and 32 for even l, including l=2. Also det B = 8 det(6I+E), by the constant eigenvalue 64 of B replacing 8. Thus c is odd.

There are 708 partitions of 28 into parts at least two, of which 353 have odd length. As A is nonsingular and rational, B is congruent over Q to I. In particular every p-adic Hasse invariant must equal +1. For an efficient diagonalization, use the basis e_i-e_l (i<l) within the sum-zero subspace of each cycle, and the c component indicator vectors for the remaining subspace. These subspaces are B-orthogonal, except among the component indicators, whose Gram matrix is S_ij=8 l_i delta_ij+2 l_i l_j. All diagonal entries from rational LDL elimination are positive. For a diagonal rational form diag(d_i), its Hasse invariant is the product over i<j of Hilbert symbols (d_i,d_j)_p. The standard formulas used in the verifier are as follows. If d_i=p^a u,d_j=p^b v with p-adic units u,v, then for odd p the symbol is (-1)^(ab(p-1)/2) times the Legendre symbols (u/p)^b(v/p)^a. For p=2 it is (-1)^((u-1)(v-1)/4+a(v^2-1)/8+b(u^2-1)/8). The rational-unit residues are calculated exactly. (These are the usual diagonal Hilbert-symbol formulas, e.g. Serre, *A Course in Arithmetic*, Ch. IV.)

Exact enumeration with fractions gives the following disjoint exclusions in the specified prime order: p=2 excludes 180; p=3 excludes 70; p=5 excludes 48; p=11 excludes 5; p=29 excludes 10; p=197 excludes 1. Thus only 39 of the 708 partitions pass these necessary tests. We do not need or claim a sufficient local-global classification.

## 2. A small-support lemma

For every odd prime p, no nonzero x in ker(A^T mod p) can have support size at most five.

Let the support size be s, and consider the intersections of the 28 columns with these s rows. Every column meeting the support must meet it in at least two rows. A supported row has 8 ones and total codegree with the other supported rows at most 2(s-1)+2. If s<=3, this is less than 8, impossible. If s=4, equality is forced and each nonempty column intersection has size exactly two. Each pair of rows meets, so all pairs of coefficients must be opposite, impossible in odd characteristic.

If s=5, let n_t count columns meeting exactly t supported rows. Then sum t n_t=40 and sum binom(t,2)n_t<=25, giving sum t(t-2)n_t<=10. Pairs of nonopposite coefficients can only meet in columns containing at least three support rows. At most six of the ten pairs can have opposite coefficients: the opposite-pair graph is a disjoint union of complete bipartite graphs, with at most floor(5^2/4) edges. Thus at least eight pair-incidences must be supplied by columns of size >=3. A size-five column violates the budget 10, and a size-four column leaves no room for a size-three column and supplies at most six such incidences. So exactly three size-three columns are needed; they supply at most nine pair-incidences. This forces exactly six opposite pairs, meaning all five coefficients lie in one opposite class of sizes two and three. The two coefficients in the smaller class have the same value a. Their pair cannot lie in a zero-sum triple: any third coefficient must be -a, and a+a-a=a!=0. This contradiction proves the lemma.

## 3. Cycle kernels over odd finite fields

For p odd with p not dividing 8, a vector in ker B has total coordinate sum zero because B1=64*1, hence it lies in ker(6I+E). Conversely any vector in the latter kernel has sum zero since (6I+E)1=8*1. On a cycle of length l>=3, this kernel is described by the recurrence

\[
x_{i+1}=-6x_i-x_{i-1}.
\]

The recurrence has period 3 over F_5, period 6 over F_7, and period 5 over F_29 (the transfer matrix has the indicated prime or composite order, and neither its eigenvalues nor their powers below that order are 1). Thus the corresponding kernel is two-dimensional on cycles whose length is divisible by the period, and zero otherwise. The double-edge block is nonsingular at all these primes. If the Gram kernel dimension is 2k then dim ker A^T >=k, because nullity(AA^T)<=nullity A+nullity A^T.

**Two triangles.** If the only cycle lengths divisible by three are 3,3, the F_5 kernel of B is supported on these six rows. The kernel of A^T has dimension at least two, so imposing one coordinate zero still leaves a nonzero vector supported on at most five rows, contradicting Section 2. This excludes twelve of the 39 partitions, leaving 27.

**Two pentagons.** If the only cycle lengths divisible by five are 5,5, the F_29 kernel of B is the direct sum U+V of two two-dimensional spaces, each supported on a pentagon. By Section 2 no nonzero vector of ker A^T is supported on just one pentagon. Its dimension is at least two, so it has dimension exactly two and is the graph of an invertible linear map between the local spaces. Equivalently, writing v_0=(1,0), v_1=(0,1), v_(i+1)=-6v_i-v_(i-1) mod 29, there is some L in GL(2,29) such that for every column its intersections S,T with the two pentagons satisfy
\[
\sum_{j\in T} v_j=L\sum_{i\in S}v_i.
\]
(The sign and the transpose of the graph isomorphism are absorbed into L.) The 32 subset sums have 31 distinct values; only the empty and full sets coincide. For each of the 682080 invertible maps, enumerate all allowed pairs S,T; form the binary vector recording each of the ten incidences and each of the 45 pair-incidences of S union T. The required vector mod 2 has zeros in the ten individual incidences and in all pairs except the ten cycle edges, which have ones. If the incidence exists, its 28 column vectors sum to this target. It is necessary that the target belong to their F_2 span, even allowing arbitrary multiplicities. Exact XOR elimination rejects every map. The Python verifier uses 7084 representatives under independent dihedral relabelings of the two cycles; the count of all covered maps is asserted. An independent JavaScript implementation tested all 682080 maps directly, with no dihedral quotient; it found no survivor (480 maps passed the first single-cycle parity test and 260 both single-cycle tests, none the combined test). This excludes eight of the 27 partitions.

**Single hexagon.** If the only cycle length divisible by six is a single 6, the F_7 kernel contains a nonzero vector supported on that hexagon. Its coefficients must all be nonzero by Section 2. Rescale to first coefficient 1; the recurrence gives (1,b,b-1,-1,-b,1-b) for b in {2,3,4,5,6}. For each b, enumerate the nonempty subsets of these six rows whose coefficients sum to zero. Their incidence and pair-incidence count vectors are nonnegative integers. The target has row entries 8 and pair entries 3 for the six cycle edges, 2 otherwise. The verifier recursively subtracts any permissible subset vector containing a chosen still-positive target coordinate, never making any coordinate negative. Every possible multiset is covered by this recursion; the total decreases at each step. No target is reachable for any b. This excludes four additional partitions.

## 4. Remaining partitions

Here a^b abbreviates b copies of the part a. The 15 partitions passing the specified necessary conditions are:

- 2^7,7,7
- 2^5,3^6
- 2^5,3,3,6,6
- 2^5,9,9
- 2^3,4,4,7,7
- 2^3,11,11
- 2,3^6,4,4
- 2,3^4,7,7
- 2,3,3,4,4,6,6
- 2,4,4,9,9
- 2,4,7,7,8
- 2,6,6,7,7
- 2,13,13
- 3,6,6,6,7
- 7,7,14

This is an exhaustive list of survivors of the stated necessary tests, not a list of realizable excess graphs.

## 5. No part-preserving automorphism of prime order p>=5

A part-preserving incidence automorphism gives permutations P,Q with PA=AQ. Since A is invertible, P,Q have the same trace and thus the same number f of fixed vertices. For a prime order p they each have t=(28-f)/p moving orbits of size p. A fixed row or column is adjacent either to an entire opposite moving orbit or none. If p>=11, fixed vertices cannot be adjacent to moving vertices because the degree is 8. There are fixed vertices (p does not divide 28) and moved vertices, contradicting pair codegree >=2 for a fixed and a moved row.

Consider p=5 or 7. A moving row orbit has at most two common fixed-column neighbors: three such neighbors would give every row in that orbit at least p-1>=4 excess incidences, exceeding two. At most t fixed rows can meet moving columns, because each such row uses an entire moving column orbit and two fixed rows sharing it would have codegree >=p>4. A fixed row having only fixed neighbors must contain both fixed-column neighbors of every moving row orbit to achieve codegree at least two. Such a fixed column has at most 8-p fixed-row neighbors. Therefore, whenever f>0, f-t<=8-p. For p=7 the only possibility is f=0; for p=5 the only possibility is f=3,t=5.

**Order seven.** The incidence is a 4 by 4 array of 7 by 7 circulant zero-one blocks, with block sizes d_ij. Every row and column of the size array sums to 8. Within a row orbit the sum of the six nonzero-shift codegrees is between 12 and 14; it equals sum_j d_ij(d_ij-1), an even number. Therefore each size row has squared norm 20 or 22, and each entry is at most four. The dot product of two distinct size rows is the sum of their seven shift codegrees, at least 14. The verifier enumerates all size matrices up to independent row and column permutations (sort the first row, enumerate the second and third, determine the fourth by column sums). There are 36 sorted-first-row arrays and one equivalence class, represented by
\[
\begin{pmatrix}
4&2&1&1\\
2&0&3&3\\
1&3&3&1\\
1&3&1&3
\end{pmatrix}.
\]
Each circulant block is specified by a subset of Z_7 of the corresponding size. Normalize the four subsets in the first block row independently by column-orbit translations, and the first subset of each other block row by its row-orbit translation. This loses no solutions. For each row pattern require every nonzero-shift self-codegree at least two. There are respectively 9,1470,1372,1372 patterns. For each of the nine first patterns, the second has six or eight compatible patterns, and the third has four, but no second-third pair is compatible. Compatibility is exactly that every relative-shift codegree is at least two. Thus no order-seven automorphism exists.

**Order five.** There are three fixed rows and columns. Each fixed row uses one moving column orbit and all three fixed columns. The three used orbits are distinct. Fixed rows have pair codegree three, exhausting their two units of excess. Consequently every mixed fixed/moved row codegree is exactly two. Each fixed column, already adjacent to the three fixed rows, is adjacent to exactly one moving row orbit. Denote the number of fixed-column neighbors of moving row orbit i by f_i (so sum f_i=3 and f_i<=2). Its three sizes in the used column orbits must each equal 2-f_i. Its remaining two sizes u,v sum to 2+2f_i. Summing the four nonzero-shift self-codegrees gives
\[
8\le \sum_j d_{ij}(d_{ij}-1)+4f_i\le10,
\]
or 16<=sum_j d_ij^2+5f_i<=18. If f_i=2 this is impossible, since u+v=6 implies u^2+v^2>=18. If f_i=0 the last two sizes must be 0,2 in some order. Exactly two orbits have f_i=0 and three have f_i=1. The two zero-f_i orbits must use opposite last-column supports, as otherwise their summed cross-codegree would be 16>12. Every f_i=1 row must have u,v>=2 by comparing cross-codegrees with both f_i=0 rows (each cross sum is 6+2u or 6+2v, at least 10). Hence the moving-block size rows are
\[
(2,2,2,2,0),\quad(2,2,2,0,2),\quad
(1,1,1,2,2)\quad\text{three times}.
\]
The three last rows use distinct fixed columns, so their mutual shift codegrees have no fixed-column contribution. Their self-codegrees have a contribution one. Normalize the first row's subsets independently by column rotations; the last column is unused by it, so normalize the second row's last subset also by a column rotation. Normalize the first subset of each subsequent row by a row rotation. Exact mask enumeration yields 6,150,1250 possible first, second, and individual last-row patterns. For each first row, 30 second patterns and 30 individual last-row patterns are compatible with it; the total number of compatible second/last pairs is 20. No compatible second pattern admits three pairwise compatible last-row patterns. Thus no order-five automorphism exists.

By Cauchy's theorem the order of the part-preserving automorphism group has no prime divisor >=5. This is stronger than the previously proved group-developed exclusion, and also constrains searches not based on a regular group action. The case of automorphisms of order three or two, and arbitrary asymmetric incidence matrices, remains open.

## 6. Reproduction and limitations

Run from the dossier directory:
- python sims/verify_excess_cycles_agent13.py
- python sims/verify_prime_symmetry_agent13.py

Both exact Python 3 scripts ran locally on 2 December 2026, with no external packages. They are mathematical finite-case verifiers, not searches capped by time, random seeds, or solver heuristics. The Hasse and modular-kernel reductions are analytic and all finite cases are enumerated by the scripts. A separate direct JavaScript computation reproduced the principal counts. The only claim about novelty is scoped: the terminology and classical Bruck–Ryser–Chowla and regular-covering literature are relevant, but no matching fifteen-partition or prime-symmetry exclusion was located in the scoped searches. This is not a priority certificate or a complete solution of Tian–Dong Problem 6.1. Independent review is requested.
