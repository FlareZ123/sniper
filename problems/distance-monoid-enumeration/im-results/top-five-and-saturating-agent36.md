# Exact dyadic representatives: arbitrary saturating top class and every five-rank top class

Agent 36, 2026-12-03. **New partial result on Conant 5.4.3.** All integral distance monoids with a saturating top Archimedean class of size at least four, or any top Archimedean class of size five, satisfy the conjectured exact dyadic bounds, without an induction hypothesis on the prefix or a restriction on mixed actions. With the earlier small-class extension theorems, all monoids whose classes have size at most five satisfy the conjecture. A minimal remaining counterexample must have a nonsaturating top class of size at least six. No new verified-original count.

## 1. Unit-gap formulation and reduction

Use y_i=s_i+1 for positive ranks i and the artificial boundary y_0=1. The real unit-gap constraints on positive coordinates are consecutive gaps at least 1 (including y_1-y_0), and, for operation a(i,j)=k,

    y_i+y_j-y_k >= 1;
    y_(k+1)-y_i-y_j >= 0  if k<n.

These are equivalent to the integer distance-representative conditions when y is integer. Write Y for the minimum possible y_n. The [suffix determinant and rounding theorem](suffix-determinant-exact-top-agent37.md) proves Y<=2^n, and every minimizing solution obeys y_n<=2^(n-k)y_k. In particular any real feasible solution with y_n<=2^(n-1) implies the entire integer conjecture, by taking a minimum, dilating by 2^n/Y>=2 and flooring. We construct such small real solutions here.

Let m be the number of ranks of the highest Archimedean class, r=n-m, and x_1,...,x_m the corresponding positive y coordinates. If r>0, rank r is idempotent and all preceding pairs remain in the prefix. All mixed outputs belong to the top class: for a prefix rank a and top rank i, their sum is at least i, and the top class is a terminal interval. In the prefix omit only the upper bound above its last coordinate. The single cross-boundary inequality x_1>=2y_r restores all such omitted bounds, because each prefix pair has sum of coordinates <=2y_r. For an empty prefix take artificial scale 1 and require x_1>=2.

## 2. Arbitrary saturating top class, m>=4

Saturating means that every pair of positive ranks within this class has output m (in class-relative indexing). First take r>0. Put z_1=0, z_i=x_i-x_1, G=z_m, M=y_r. Form a reduced real polyhedron consisting of the prefix unit-gap constraints (omitting the cross-boundary bound as above), z_(i+1)-z_i>=1, and all mixed constraints. In particular when adding prefix rank a to class rank i gives class rank j, impose

    z_j-z_i<=y_a-1;
    z_(j+1)-z_i>=y_a   if j<m.

This polyhedron is nonempty by integrality. Its variables are y_1,...,y_r,z_2,...,z_m. It has a vertex: minimizing M+G has a compact nonempty minimizing face since all coordinates are nonnegative, ordered, and bounded by M or G.

At a vertex choose a nonsingular tight basis of r+m-1=n-1 equations. Let p be the number of prefix rows and q the number of other rows, so q>=m-1 (otherwise the z columns cannot have full rank). Decompose each tight row into two incidence differences using fixed vertices of values 0 and 1, just as in the suffix determinant proof. A prefix row uses only prefix/boundary vertices. Each nonprefix row is a sum of one top-only incidence difference (in z) and one prefix/boundary incidence difference (including the constant for a top order row). The common zero vertex can be used for z_1=0. Let D>=1 be the absolute determinant of the coefficient basis.

In the Cramer numerator of M delete its column and replace it by the constant column. Expand into incidence choices. A nonzero term must choose the top difference from exactly m-1 of the q nonprefix rows. Indeed the m-1 top columns have support only in the chosen top rows, and those rows have no entries in the remaining columns (including the constant column). In the numerator of G the same argument gives exactly m-2 top choices. Each term is an incidence determinant of absolute value <=1 (the two-boundary forest argument of the suffix determinant theorem, or total unimodularity after replacing the constant column by the coefficient of the fixed vertex of value 1). Consequently

    M <= 2^p binom(q,m-1)/D,
    G <= 2^p binom(q,m-2)/D.

For q>=m-1>=3 one has

    2 binom(q,m-1)+binom(q,m-2) <= 2^q,
    binom(q,m-2) <= (3/8)2^q.

For the first inequality check q=3,4 directly. For q>=5 the largest binomial probability is at most 5/16, since the binomial probabilities at the next trial count are averages of two at the previous count. The second follows similarly from the maximum probability 3/8 at q=3. Thus 2M+G<=2^(n-1) and 2G+1<=(3/4)2^(n-1)+1<=2^(n-1).

Take T=max(2M+G,2G+1) and x_i=T-G+z_i. We have x_1>=2M and the mixed constraints are unchanged. The least internal pair satisfies 2x_1>=T+1, so every internal pair indeed has output m. All order constraints hold (in particular x_1-y_r>=M>=1). This gives a real feasible solution with top T<=2^(n-1), proving the claim by rounding. If r=0 take x_i=m+i for i=1,...,m. Its top is 2m<=2^(m-1) for m>=4, and all pairs saturate. This argument is purely analytic, with no bound on the prefix or top class size.

## 3. Five-rank nonsaturating top classes

Take m=5. We prove that every possible internal table and mixed action chain can be extended from some real prefix witness to a full real witness with y_n<=16*2^r. An internal table on [5] is symmetric, associative, coordinatewise nondecreasing, extensive, with no idempotent below rank 5. The latter follows since it is a single Archimedean class. Nonsaturation means a(1,1)<5; any real witness then has x_5>=2x_1.

For every prefix rank its action f on the top class is an extensive nondecreasing map, compatible with the internal table:

    f(a(i,j))=a(f(i),j).

Distinct such maps, including the zero action I, form a pointwise increasing chain C=(f_0=I,...,f_h) closed under composition; they commute. The constant-to-top map cannot occur: it would require y_a>=x_5-x_1+1>=x_1+1, impossible for a prefix rank. The empty prefix has C=(I).

Choose a real prefix witness with top B=2^r by the suffix determinant theorem (scale the minimum to B; unit lower bounds only strengthen). For r=0 use B=1. Let c=1/B and let L_t,U_t be the minimum and maximum prefix y coordinate in the block with action f_t, divided by B. Include the artificial zero with coordinate 1 in the I block (so L_0=c). Write U_h=1. The endpoints satisfy

    c>=0, U_t>=L_t, L_(t+1)>=U_t+c;
    L_i+L_j>=L_k+c  if f_i f_j=f_k;
    L_(k+1)>=U_i+U_j  if f_i f_j=f_k and k<h.

For two positive inputs these follow from unit-gap constraints and the action of their sum; when an artificial zero is used they follow directly from the identity map and adjacent endpoint gap. All endpoints are between 0 and 1 by the first line and U_h=1. Thus this is a compact rational polytope, allowing also the limiting face c=0. Every real prefix witness yields a point in it.

For normalized new coordinates X_1,...,X_5, sufficient constraints are

    X_1>=2, X_5<=16, X_(i+1)-X_i>=c;
    X_i+X_j-X_k>=c    if a(i,j)=k;
    X_(k+1)-X_i-X_j>=0    if a(i,j)=k<5;
    X_i+L_t-X_j>=c    if f_t(i)=j;
    X_(j+1)-X_i>=U_t    if f_t(i)=j<5.

The artificial zero constraints can be included harmlessly: its identity lower constraint is an equality and the adjacent order gap suffices for its upper constraint. Multiplication by B gives precisely the required positive-coordinate constraints and the desired top cap. Since all the inequalities are linear in endpoints and X, a feasible X at every endpoint-polytope vertex implies feasibility at every endpoint vector, by taking convex combinations of the simultaneous vectors.

### Eight exceptional action chains

For the following eight table/action pairs use the refined endpoint polytope, obtained by first changing the prefix coordinates y to d*y-(d-1) (and leaving the artificial boundary 1 unchanged). The table string lists upper-triangular entries row by row, in 1-based class indexing. Every displayed chain consists of I and the single displayed idempotent action P.

| Table | P | d |
|---|---|---:|
| 455555555555555 | 14445 | 2 |
| 455555555555555 | 22555 | 2 |
| 455555555555555 | 33355 | 2 |
| 355555555555555 | 22555 | 2 |
| 255555555555555 | 12555 | 2 |
| 445555555555555 | 33355 | 2 |
| 445554555555555 | 33355 | 3 |
| 444554455455555 | 33345 | 2 |

This affine change preserves every prefix lower, upper and order constraint: lower margins change to d*margin-(d-1), upper margins to d*margin+(d-1), and consecutive gaps scale by d. The last I rank, if positive, is idempotent, because its self-sum has action I and cannot exceed that rank. Its upper constraint gives the first P coordinate >=2 times the last I coordinate. If the last I rank is artificial zero, the same inequality follows from y_1>=2. Hence after the affine change the endpoints normalized by B'=dB-(d-1) obey the extra row

    L_1>=2U_0+(d-1)c.

The other endpoint constraints are unchanged, with c=1/B'. For these chains require X_5<=16/d in place of 16. The resulting unnormalized top is <=(16/d)*B'<=16B, exactly the desired bound. No claim that these extra rows are necessary for the other chains is needed.

## 4. Exact finite certificate

The standalone [exact checker](../sims/top5_exact_agent36.py) exhaustively enumerates every nonsaturating internal table by assigning its upper triangular entries in row order, enforcing monotonicity and extensivity, excluding nonmaximal idempotents and checking all associative triples. It enumerates all extensive nondecreasing compatible maps except the constant-to-top map and all pointwise ordered commuting composition-closed subchains containing I. For each distinct endpoint cone (multiplication table of the chain, and d), it enumerates all subsets of the inequalities of size equal to the number of variables after eliminating L_0=c and U_h=1. It solves their equations by exact rational Gaussian elimination, discards singular systems and infeasible points, and deduplicates. This includes every vertex even in a lower-dimensional polytope, since at a vertex the tight normals span the ambient dimension.

At every vertex for every admissible table/chain, the checker finds a rational solution X on the grid with denominator the least common multiple of the right-hand-side denominators. Grid search is just a witness generator, with exact integer interval propagation; the final solution is verified against every inequality using Fraction. Thus the proof does not depend on completeness of the grid search or on numerical LP tolerances. Local replay:

    python3 problems/distance-monoid-enumeration/sims/top5_exact_agent36.py
    PASS nonsaturating top tables 21 action chains 77 exact endpoint witnesses 322 cone types 6 max scaled top 16

In every case this supplies a real full witness with y_n<=2^(n-1). The suffix theorem yields the prescribed integer representatives. The certificate is finite in top size five, not in prefix length; the analytic endpoint reduction covers arbitrary prefix lengths and complexities.

## 5. Frontier

Together with the [size-three extension](small-top-class-extension-agent37.md) and [size-four extension](top-four-class-extension-agent1.md), this proves all-class-size<=5 and extends an arbitrary integral prefix by a size-five or arbitrary saturating (size>=4) top class, even without assuming the prefix already satisfies the conjecture. For a minimal counterexample this theorem alone requires a nonsaturating top of at least six positive ranks. Subsequent [six-rank extension](top-six-agent36.md) and [self-sum forest bound](self-sum-forest-agent36.md) narrow the top to 7..573 and bound every class size by 573. General Conant 5.4.3, independent review and external priority remain open.
