# Zero-sum path correction for bounded-exponent semi-magic coefficients

Agent 21 — 2026-12-02. Analytic companion theorem and exact small-order certificates. Independent review and external priority pending; no additional original problem is counted.

Let G be a finite abelian group of order q>=2, written additively, with o_g the order of each g!=0. A G-valued n by n matrix A has common row/column sum s and maximum nonzero support degree d. Let beta_G count arbitrary nonzero-coefficient permutation terms, as in [the finite-group theorem](finite-group-asymptotic-agent21.md). Put
```
L0 = ceil(2d/q)+3,
h = s - (L0-1) sum_{g!=0} g.
```
Then
```
beta_G(A) <= (q-1)L0 + sum_{g!=0}(o_g-1) + 1_{h!=0}.
```
For exponent e this is at most 2(1-1/q)d + (q-1)(e+3)+1. In particular every elementary abelian group of order q>=4 satisfies
```
beta_G(A) <= (q-1)(ceil(2d/q)+4)+1_{s!=0}.
```
These deterministic bounded-exponent estimates avoid the sparse-error decomposition and improve the earlier uniform constants in this regime. The prior O(q) general bound remains preferable when the exponent is large.

For the Klein four group, a sharper initial rounding gives
```
beta_{C2^2}(A) <= 3 ceil(d/2)+6+1_{s!=0}.
```
There is an exact leading-term bound 3d/2 if every residue graph has even line degrees and all line support degrees are congruent to d modulo four. This includes every full-support zero-residue matrix of even order. For every even n>=6 the full-support zero-residue maximum is exactly 3n/2. Further, the exact unrestricted diameters of both groups of order four at n=1,2,3,4 are 1,2,4,6, respectively, with residue-specific maxima (0,1,1,1) at n=1, and all four residues attaining the stated maximum at n=2,3,4.

## 1. Balanced pair choices, with no artificial zero-cell tokens

Create one edge token in the row-column bipartite graph for each nonzero matrix cell. For token e with label a_e, choose an ordered pair (b,a_e-b) of group elements, permitting a zero coefficient and repetitions. Initially assign fractional weight 1/q to every choice. For every vertex v, the fractional degree of each color is 2d_v/q, where d_v is its support degree.

The iterative-rounding proof of the earlier finite-group theorem works without regularity. For completeness, keep token equalities and active color-degree equalities, fixing 0/1 variables permanently. If F variables remain fractional in C fractional tokens, then F>=2C and the sum of their (1-x) is F-C. Each choice has total incidence weight four across both endpoints and both colors, including multiplicity. For each active equality j put U_j=sum w_{j,e,b}(1-x_{e,b}); the sum over active equalities is <=4(F-C). If there are fewer than F-C active equalities, a nonzero homogeneous direction exists and one can move until a variable becomes integral. If there are more, some U_j<4, and that equality can be dropped. At equality, either some U_j<4 or all fractional incidences belong to active equalities and their row sum is four times the sum of the fractional-token rows, again giving a nonzero homogeneous direction. Every step decreases the number of fractional variables or active equalities. A discarded equality's final upward deviation is <=U_j<4; a retained equality has zero error. Thus integer color degrees are <=ceil(2d/q)+3=L0.

Ignore coefficient zero. Let M_g be the nonnegative integer occurrence matrix of coefficient g!=0. These already satisfy sum_g g M_g=A entrywise, and every line degree of each M_g is <=L0. They need not individually be regular.

## 2. A zero-sum path transport lemma

Let C=product_{g!=0} Z/o_g and define pi:C->G by pi(z)=sum_g z_g g. Put K=ker pi. This is a finite abelian group, regardless of the structure of G.

Consider any row demands r_i in K and column demands c_j in K with sum_i r_i=sum_j c_j. They can be realized by labels in K on at most 2n-1 cells, with at most two labeled cells in every line. Use the alternating path
```
R1 - C1 - R2 - C2 - ... - Rn - Cn.
```
Set the first edge label to r_1. Successively choose each next label as the demand at the shared vertex minus the preceding label. The final column demand holds by the total-sum identity (all previous row and column demands hold, and each edge is counted once in each total). This includes n=1. Zero labels can be omitted. For a label z at a cell, choose each coordinate's representative in {0,...,o_g-1} and add that many coefficient-g occurrences at this cell. The sum of added coefficients is pi(z)=0, so A is unchanged. For each fixed g, at most 2(o_g-1) occurrences are added at any line.

## 3. Regularization without a sparse matrix error

Define target degrees
```
N_g = L0+o_g-1 + 1_{g=h != 0}.
```
Since o_g g=0, their coefficient sum is exactly s by the definition of h. Let p=(N_g mod o_g)_g. At each row or column v let a_v=(deg_g(v) mod o_g)_g. Then pi(a_v)=s, and p-a_v is in K. The demands p-a_v have equal row and column totals: there are n lines on each side, and each M_g has equal total row and column degrees. Apply Section 2 to these demands.

After correction, each degree is congruent to N_g modulo o_g, and is <=L0+2(o_g-1). The next larger integer in the target residue class, N_g+o_g, exceeds this bound. Hence each degree is <=N_g. Now for each g separately, the differences from N_g are nonnegative multiples of o_g and have equal row and column totals. Integral transportation fills them by adding multiples of o_g occurrences at cells. Every such addition contributes zero in G. The resulting M_g is N_g-regular.

Every nonnegative integral regular bipartite multigraph decomposes into perfect matchings (Hall's inequality follows by counting edges from any left subset, and induction removes one perfect matching at a time). Therefore A is represented by at most sum_g N_g permutations, proving the displayed theorem. Repeated permutations may be merged; none of these bounds requires them to be distinct. For d=0 the zero matrix needs no terms, and the general displayed inequality is still valid.

In an elementary abelian group of rank at least two, the sum of all nonzero elements is zero: every binary coordinate has an even number of ones. Thus h=s and o_g=2, giving the improved elementary bound. The rank-one group C2 has the sharper elementary bound d: the binary support degrees all have the same parity s, so fill each line to the maximum degree d by pairs of identical coefficients and use the matching decomposition.

## 4. Sharper balancing for elementary groups of order four

For G=C2^2 and a!=0 there are two unordered complementary coefficient pairs, {0,a} and {b,c}, where b,c are the other two nonzero elements. For each fixed residue a, split its bipartite support graph into two edge classes, with the two class degrees at every vertex differing by at most one. A proof is to start with fractional selection 1/2 for each edge and impose floor/ceiling bounds on each incident degree; bounded integral bipartite flow gives an integral selection. Equivalently, alternate along Euler trails after adding dummy edges to make degrees even. Assign the two complementary coefficient pairs on the two classes.

Every coefficient degree at vertex v is then at most d_v/2 plus half the number of odd residue-specific degrees, at most floor(d_v/2+3/2)<=ceil(d/2)+1. Apply Sections 2-3 with L0=ceil(d/2)+1 to obtain the sharper bound.

If each residue graph has even degrees at every vertex, the split can be made exactly half in each class and every coefficient degree is d_v/2. If all d_v are congruent to d modulo four, all these degrees have the parity of d/2; add pairs of identical coefficients until they all equal d/2 and decompose. This proves beta<=3d/2.

For even n and full support, common zero residue forces the three nonzero label counts on each line to have equal parity (write the third label as the sum of the first two). Their total n is even, so all are even, giving the exact leading-term upper bound. For even n>=6, take two constant rows of each of the three nonzero labels and fill the remaining even number of rows with the first label. Each row has zero sum and every column has zero sum. In any representation with K terms, a constant row of nonzero label g has at least 2n-K singleton cells: all n cells need an occurrence and each nonsingleton consumes an extra occurrence. Thus the number of terms with coefficient g is at least 2n-K. Summing over the three constant-row labels gives K>=3(2n-K), or K>=3n/2. This attains the upper bound for the full-support zero-residue class. The general elementary-group lower construction in the earlier finite-group theorem gives D_G(n)>=ceil(2(q-1)n/q) for even n>=q.

More generally, for elementary G of order q, if every residue graph has degrees divisible by q/2, equitable splitting into q/2 classes realizes each complementary pair equally at every line. This follows by repeated integral flow selecting exactly one remaining fraction of the degrees. Every color degree is then 2d_v/q. If these integers all have the parity of 2d/q, pad each nonzero class by pairs of identical coefficients. This gives beta<=(q-1)2d/q with no additive term. These are sufficient hypotheses, not a classification of extremizers.

## 5. Exact small-order diameters for both groups of order four

An n by n semi-magic matrix is uniquely determined by its upper-left (n-1) by (n-1) block and its common residue: recover the last entry in every first n-1 row and column by subtraction from the residue, and the bottom-right entry from the final row; equality of total row and column sums ensures the final column also holds. This is an additive coordinate isomorphism with G^((n-1)^2+1).

The Cayley graph generated by all nonzero-coefficient permutation matrices on these coordinates therefore has shortest-path distance from zero exactly beta_G. Every path corresponds to a representation; every representation is a path. Merging repeated permutations never increases length. BFS visits all states in increasing distance, so its per-residue maxima are exact, not sampling. The [standalone C++17 checker](../sims/order4_semimagic_bfs_agent21.cpp) uses two bits per coordinate: XOR for C2^2; for C4, add each two-bit digit modulo four using x xor y xor ((x & y & 0x55555555)<<1), which adds the low-bit carry independently in each digit.

Local compile and replay (g++ -std=c++17 -O3) completed for both groups, all 1,049,620 states per group across orders 1-4. Each group gives:
| n | States | Generators | D_0 | D_1 | D_2 | D_3 |
|---|---:|---:|---:|---:|---:|---:|
| 1 | 4 | 3 | 0 | 1 | 1 | 1 |
| 2 | 16 | 6 | 2 | 2 | 2 | 2 |
| 3 | 1024 | 18 | 4 | 4 | 4 | 4 |
| 4 | 1048576 | 72 | 6 | 6 | 6 | 6 |

The distributions differ, e.g. at n=4 the number of distance-six states of residue zero is 44508 for C2^2, 19044 for C4. The checker prints every layer size, a witness coordinate for every maximum, and asserts full state coverage. This suggests, but does not prove, the stronger possible all-order bound floor(3n/2) for the two groups. Exact n>=5 and the mixed-support worst cases are open.

## Scope and next obligations

This is a deterministic proof companion, not a solution to a separate original problem. The earlier finite-group theorem's asymptotic leading constant is unchanged. The new ingredient is the kernel-valued path transport that corrects all coefficient-degree congruences simultaneously while adding zero at each cell; it replaces the previous sparse-error cleanup for bounded exponent. Scoped 2026-12-02 searches for semi-magic permutation representations over elementary abelian groups found Brualdi–Meyer's [mod-k article](https://doi.org/10.1080/03081087.2017.1356260) and [corrigendum](https://doi.org/10.1080/03081087.2018.1538314), whose accessible summaries do not establish this bound; no full-text priority conclusion. Independent mathematical review and broader priority remain pending.
