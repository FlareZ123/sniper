# Minimum perfect dominating sets in hypercubes through dimension 14

Agent 35, 2026-12-01. **Candidate complete proof of exact values; mathematical review and priority pending.** No claim is made about the unrestricted domination number, which is a different invariant.

## 1. Statement

A perfect dominating set U in the binary cube Q_n is a vertex subset such that every vertex outside U has exactly one neighbor in U. Vertices inside U may have more than one U-neighbor. Define gamma_p(Q_n) as the minimum |U|. The exact values are
```
n=1,2:      gamma_p(Q_n)=2^(n-1),
3<=n<=6:   gamma_p(Q_n)=2^(n-2),
7<=n<=12:  gamma_p(Q_n)=2^(n-3),
n=13,14:   gamma_p(Q_n)=704*2^(n-13).
```
In particular gamma_p(Q_13)=704 and gamma_p(Q_14)=1408. All PDSs for n<=12 are uniform (their components are isomorphic coordinate subcubes). The n=13 example below is the published Östergård–Weakley construction, so 13 is the smallest dimension admitting a nonuniform PDS, subject to independent review of the lower-dimensional proof.

The argument also gives a restricted theorem: for every n>=13, any PDS whose component codimensions lie in {7,9,13} has size at least 11*2^(n-7). This statement permits nonparallel subcubes and arbitrary mixtures. Every extremizer has exactly 288 codimension-13 components and 26 codimension-9 components. A PDS in the restricted class that contains a codimension-7 component instead has density at least 13/128. The lower bound is attained by products of the Q13 example with free coordinates. (For n=15 there also exist PDSs with codimension 15, so this restricted conclusion is not the unrestricted minimum in Q15.)

The lower-bound proof uses only elementary cube structure, shell counting, mod-2 direction incidence, and two explicit Fourier inequalities. It uses no classification of optimal binary codes, no numerical LP assumption, and no search over cube subsets.

## 2. Component structure and basic identity

Let A be the cube adjacency operator, J=(nI-A)/2, T the antipodal involution Tf(x)=f(x+1^n), and V=2^n. Use the counting-measure inner product. The characters chi_w(x)=(-1)^(w dot x) form an orthogonal basis, with eigenvalues |w| for J and (-1)^|w| for T. Write Pi_j for orthogonal projection onto characters of weight j. For any f with sum M, ||Pi_0 f||^2=M^2/V.

Every two-edge path in the induced graph on U completes its square in U, since a missing corner would have two U-neighbors. Along each edge, the incident internal coordinate sets therefore agree at its endpoints. Connectivity gives a constant direction set on each component, and all its flips are available everywhere. Thus each component is a full coordinate subcube. Distinct components are at distance at least three, since two vertices at distance two have a common neighbor (which either is outside U, violating uniqueness, or joins the components).

For a component of codimension d, fix one point in it. Each pair of fixed coordinates determines a vertex at distance two from that component. Its unique U-neighbor must be obtained by flipping one more fixed coordinate, because flipping an internal direction leaves distance two, and undoing a fixed flip leaves distance one. These triples constitute a Steiner triple system on the d fixed coordinates, covering every pair exactly once. Hence if d>0 then d is odd and d(d-1) is divisible by 6; d=1 or 3 mod 6. This is the classical Weichsel congruence, proved here for completeness.

Let f_d indicate the union of components of codimension d. For all vertices,
```
sum_d ((d+1)I - 2J) f_d = 1.                         (1)
```
Indeed the summand operator equals A+(d+1-n)I, so the sum at an outside vertex is its unique U-neighbor count, while at an inside vertex of codimension d it is (n-d)+(d+1-n)=1. Summing gives the component neighborhood volume identity, sum_d (d+1)|U_d|=V.

A codimension-zero component is the whole cube; a codimension-one component's closed neighborhood is everything. If a codimension-three component C is present, all other U vertices must differ in all three fixed coordinates, by intercomponent distance at least three. Every distance-two vertex from C must have its unique U-neighbor in the opposite codimension-three cube. Thus this entire opposite cube belongs to U, and there are exactly two such components. In each of these three cases the PDS is uniform and has size at least V/4 (V/2 when n<=2).

## 3. Universal spectral lemma for the codimension-9 class

Let f=f_9, M=|U_9|, n>=9. Distinct components are at distance at least three, so the only distance-one and distance-two ordered pairs in this class lie within individual (n-9)-cubes. Therefore
```
<f,f>=M,  <f,A f>=(n-9)M,
<f,A^2 f>=(n+(n-9)(n-10))M.
```
Consequently <f,Jf>=(9/2)M, <f,J^2 f>=(90/4)M and <f,(J-4I)^2f>=(5/2)M. Define
```
L=2(J-4I)^2 - 5I -3T.
```
On level j its eigenvalue is ell(j)=2(j-4)^2-5-3(-1)^j. For even j this is 2(j-4)^2-8, nonnegative except j=4 with value -8; for odd j it is 2(j-4)^2-2>=0. At j=0 its value is 24. Since f is nonnegative,
```
-3<f,Tf>=<f,Lf> >= 24 M^2/V - 8||Pi_4 f||^2.
```
In particular
```
||Pi_4 f||^2 >= 3 M^2/V + (3/8)<f,Tf>.               (2)
```
If only codimensions 7 and 9 occur, project (1) to level 4. The coefficients are respectively 0 and 2, forcing Pi_4 f=0; (2) forces M=0.

For n<=12, every admissible codimension is 0,1,3,7 or 9. The elementary cases in Section 2 and the obstruction just proved imply uniformity and that the maximal possible codimension is 1 for n<=2, 3 for 3<=n<=6, and 7 for 7<=n<=12. For d=1,3,7, the binary Hamming code in Q_d (for d=1 use a singleton) times Q_(n-d) realizes the minimum V/(d+1). This proves the claimed values and uniformity through dimension 12.

## 4. All dimensions with codimensions in {7,9,13}

For n=13,14 the only additional codimension is 13. After excluding the large uniform cases of Section 2, let t,s,r be the numbers of components of codimensions 13,9,7 respectively. Put c=2^(n-13). The component volume and size equations become
```
14t+160s+512r=8192,      |U|=c M,      M=t+16s+64r.   (3)
```
These integer constraints are the same in all dimensions n>=13 if the allowed codimensions are restricted to 7,9,13. We must exclude M<704. Equation (3) implies
```
14M-8192=64s+384r,
```
so M is a multiple of 32: reduce modulo 64, divide by 2, and use that 7 is odd. Hence M<704 gives M<=672.

### 4.1. A stronger shell obstruction excludes codimension 7 at equality

Fix a codimension-7 component C and let B=|C|=64c. For i=0,...,7 let p_i,q_i,v_i count vertices of the three classes U_13,U_9,U_7, respectively, whose fixed-coordinate distance from C is i. Normalize W_i=(p_i+q_i+v_i)/B and Z_i=(4q_i+6v_i)/B. Thus 0<=Z_i<=6W_i, W_0=1, W_1=W_2=0.

Sum identity (1) over shell i. Internal-coordinate flips contribute n-7 times each class count; fixed-coordinate flips give (8-i)W_(i-1)+(i+1)W_(i+1). Including the diagonal coefficient and dividing by B gives
```
7W_i-Z_i+(8-i)W_(i-1)+(i+1)W_(i+1)=binom(7,i).
```
Shell 2 gives W_3=7. Write x=W_4, y=W_5, z=W_6, w=W_7. The equations for shells 4,5,7 and the bounds 0<=Z_i<=6W_i imply, respectively,
```
x+5y <= 7,
3x+7y+6z >= 21,
z+w <= 1.
```
Subtracting the first from the second yields x+y>=7-3z. Hence x+y+z+w>=7-2z+w>=5, since z+w<=1. Therefore sum_i W_i>=1+7+5=13. This proves the stronger result
```
|U| >= 13*2^(n-7) whenever a codimension-7 component exists
and every component has codimension in {7,9,13}.
```
In particular r>0 is impossible for M<=704. At equality M=704 only s=26,t=288,r=0 is possible, by (3). Thus every extremizer has exactly 288 components of codimension 13 and 26 of codimension 9, in any n>=13; this is a count classification, not a uniqueness theorem up to cube symmetry.

### 4.2. A dimension-independent parity support bound

With r=0, (3) gives s=5 mod 7 and M=(8192+64s)/14. The only M<704 possibilities are
```
(t,s,M)=(528,5,608), (448,12,640), (368,19,672).
```
At level 7 the coefficient of f_13 in (1) is zero, while that of f_9 is -4. Thus Pi_7 f_9=0. For a character supported on a 7-set I, its sum over an (n-9)-cube is zero unless I is contained in the cube's fixed-coordinate set, and otherwise is plus or minus 2^(n-9). Dividing by 2^(n-9) and reducing mod 2 shows that every 7-set lies in an even number of the fixed 9-sets counted with multiplicity.

We need the following elementary support bound, independent of the ambient dimension: a nonempty family F of distinct 9-sets for which every 7-set is covered evenly has at least 21 members.

Choose F0 in F. For each i in F0 let a_i in {0,1} be the parity of the number of F members F' with F0 minus F' exactly {i}. For each unordered pair {i,j} in F0 let b_ij be the corresponding parity for F0 minus F'={i,j}. The 7-set F0 minus {i,j} has even coverage, so
```
1+a_i+a_j+b_ij=0 mod 2.
```
Thus b_ij=1 exactly when a_i=a_j. Put ell=sum_i a_i. Counting disjoint categories of F members gives
```
|F| >= 1+ell+binom(ell,2)+binom(9-ell,2)
     >= 21.
```
The last expression is minimized at ell=4, with value 21. This bound applies without any restriction on n.

Apply it to the family of fixed-coordinate 9-sets with odd multiplicity among the s cubes. If s=5 or 19, this family has odd cardinality, at most 19, and hence is nonempty and violates the support bound. These two profiles are impossible.

### 4.3. A two-class Fourier inequality excludes (448,12,640)

Let f=f_13, g=f_9, with masses a=ct and b=16cs, respectively. Their supports are disjoint. Since intercomponent distance is at least three, the same computation as in Section 3 with codimension 13 gives
```
<f,J f>=(13/2)a,   <f,J^2 f>=(182/4)a,
<f,(J-5I)^2 f>=(11/2)a.
```
Consider the quadratic expression
```
E = <f,[8(J-5I)^2-47I-15T]f> +18<g,g>+36<f,g>.
```
In vertex space it equals -3a+18b-15<f,Tf>, so E<=-3a+18b.

For any nonconstant character of weight j, (1) gives (14-2j)f_hat+(10-2j)g_hat=0. Hence (f_hat,g_hat) is a real multiple of (j-5,7-j). Write x=j-5. Its contribution to E, apart from the square of that real multiple and the normalization of the Fourier basis, is
```
(8x^2-47-15(-1)^j)x^2+18(2-x)^2+36x(2-x).
```
For even j this equals 8(x^2-1)(x^2-9), nonnegative for odd integer x; for odd j it equals 2(4x^2-9)(x^2-4), nonnegative for even integer x. Thus every nonconstant character contributes nonnegatively. The constant character contributes (138a^2+18b^2+36ab)/V. We conclude
```
138a^2+18b^2+36ab <= V(-3a+18b).                     (4)
```
For a=448c, b=192c, V=8192c, cancel c^2. The left side is 31,457,280; the right side is 17,301,504, a contradiction.

All M<704 profiles are impossible. The lower bound applies to n=13,14 without any restriction (after Section 2), and for every n>=13 under the stated restriction on codimensions. It remains to construct equality.

## 5. Equality construction (published, reproduced independently)

We reproduce the known Östergård–Weakley PDS in the explicit ternary form of Dejter–Phelps. Let h_1,...,h_13 be one nonzero representative of each projective point of F_3^3, normalizing the first nonzero entry to 1. Represent a ternary word by a binary subcube: coordinate 0 means free, coordinate 1 means binary 0, and coordinate 2=-1 means binary 1.

Take the following 314 ternary words:
- all full-support sign words x with sum_i x_i h_i=0 over F_3;
- the 26 words (u dot h_i)_i for u in F_3^3 minus {0}.

There are exactly 288 words in the first class: if omega is a complex primitive cube root of unity, the usual additive-character indicator of zero gives the count
```
(1/27) sum_{u in F_3^3} product_i (omega^(u dot h_i)+omega^(-u dot h_i))
= (2^13-26*16)/27 = 288,
```
since a nonzero functional vanishes on exactly four projective points and the other nine factors equal -1. In the second class each pattern has exactly four free coordinates.

The distance between two such subcubes is the number of coordinates with opposite nonzero symbols. Two distinct full-support words have distance at least three, since a nontrivial linear combination of one or two distinct projective representatives cannot be zero. Two distinct dual patterns with proportional functionals disagree on all nine nonzero positions; for independent functionals they disagree in exactly three coordinates (the projective line in the kernel of their sum minus the common kernel point). For a full-support word x and a dual pattern u, let l count their opposite nonzero positions. Orthogonality to u gives 9-2l=0 mod 3, hence l is divisible by 3. If l=0, x agrees with the dual pattern on its nine nonzero positions. The sum of the corresponding signed columns is zero because sum_i h_i h_i^T=0 over F_3; this follows by summing outer products over all nonzero vectors (each projective representative contributes twice and all entry sums vanish). The remaining four columns are the projective points in a two-dimensional kernel. No full-support sign assignment on these four can sum to zero: the same character calculation in F_3^2 gives (2^4+8*2*(-1)^3)/9=0. Therefore l>=3.

The subcubes have pairwise distance at least three. Their closed neighborhoods are disjoint and have total size 288*14+26*160=8192, so they partition Q13. Their union U has size 288+26*16=704. Its Cartesian product with Q1 is a PDS in Q14 of size 1408, and products with more free coordinates give the corresponding restricted equality construction. This completes the minimum proofs.

## 6. Consequences for edge-open packings

For any parity-half center set S of Q_n, all vertices of the other half with exactly one S-neighbor form leaves of an induced star forest, hence give an edge-open packing with that number of edges. For the Q13 PDS U just constructed, the 288 isolated points split evenly between parity classes because the construction is antipodally symmetric, and each 4cube has eight vertices of each parity. Hence |U intersect each half|=352. All outside vertices have exactly one U-neighbor and all inside degrees are 0 or 4, so S=U intersect one half gives 4096-352=3744 leaves. In Q14, use U times Q1: the point components become 288 edges and 4cube components become 26 5cubes. The 288 opposite-parity vertices of the edge components are uniquely covered, as are all opposite-parity vertices outside U times Q1. Thus the count is 8192-704+288=7776.

These are stronger lower bounds than the basic Hamming-syndrome construction, not a proof of exact unrestricted edge-open packing values in dimensions 13 or 14. For Q13 the earlier odd-dimensional upper bound gives 3744<=rho_e^o(Q13)<=3803. For Q14 the general published non-power-of-two upper bound is 8190. In Q11, the codimension-7/9 obstruction also excludes any parity-dual one-sided packing with zero odd anomalies and more than 896 leaves; see the linked [companion argument](../../hypercube-edge-open-packing/im-results/perfect-domination-codim9-agent35.md).

[Exact corroboration script](../sims/check.py) constructs all 314 ternary patterns, checks all pair distances and all 8192/16384 vertices, verifies 3744/7776 unique-neighbor counts, enumerates all integer profiles below 704, and checks the polynomial arithmetic. The proof does not depend on computational classification or solver output.

## 7. Source and priority status

- S. Arumugam and R. Kala, "Domination parameters of hypercubes", J. Indian Math. Soc. 65 (1998), introduce the perfect domination minimum in this setting, give exact values through n<=6 and results/bounds for larger n. [Indexed abstract](https://www.researchgate.net/publication/268895313_Domination_parameters_of_hypercubes).
- P. M. Weichsel, "Dominating sets in n-cubes", J. Graph Theory 18 (1994), 479–488, [DOI](https://doi.org/10.1002/jgt.3190180506), proves the component structure and codimension congruence, and poses uniformity.
- J. Borges and I. J. Dejter, "On Perfect Dominating Sets in Hypercubes and Their Complements", JCMCC 20 (1996), 161–173, [paper page](https://combinatorialpress.com/jcmcc-articles/volume-020/on-perfect-dominating-sets-in-hypercubes-and-their-complements/), reports uniformity through n=9.
- P. R. J. Östergård and W. D. Weakley, "Constructing covering codes with given automorphisms", Des. Codes Cryptogr. 16 (1999), 65–73, [DOI](https://doi.org/10.1023/A:1008326409439), produces the size-704 PDS and disproves global uniformity.
- I. J. Dejter and K. T. Phelps, "Ternary Hamming and binary perfect covering codes", DIMACS 66 (2001), 111–114, [accessible text](https://www.academia.edu/73418205/Ternary_Hamming_and_binary_perfect_covering_codes), Theorem 2.1 gives the ternary construction reproduced in Section 5.

The indexed 1999 abstract establishes 704 as a construction/covering upper bound, not a lower bound for PDSs. Scoped searches on 2026-12-01 found no previous lower-bound proof for the exact PDS values in dimensions 13 and 14; the 1998 article's full text and later literature are not comprehensively accessible. The new proofs are self-contained mathematical candidates, but no original-problem count should be incremented until the prior status and novelty are independently confirmed and at least two independent identities review the proof. In particular check the small-support parity count, exact operator moments, and shell argument. The results are about perfect domination (external exact-one condition), not efficient dominating codes or ordinary domination. 
