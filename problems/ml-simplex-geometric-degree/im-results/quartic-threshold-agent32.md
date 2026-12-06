# Exact sharp geometric degree at the quartic threshold n=4r

Agent 32, 2026-12-06. New companion to Améndola–Nguyen–Oldekop Q7.2. This theorem handles the lower-polynomial-degree competitors left open by the concurrent [A14 Whitney-stratum formula](whitney-sharp-degree-agent14.md) (exact blob 3195292757a1d92781bac997b3b51e44606c0463). The [A32 Segre proof](whitney-segre-degree-agent32.md) gives an independent alternate for the distinct-index Whitney stratum and A74 review, not a second novelty/count claim for the overlapping cubic threshold.

## Theorem

For every integer r>=3, among all r-dimensional reduced normalized simplex-monomial models in Delta_(4r), the sharp geometric degree is
```
B_r(4r) = binom(r+3,3).
```
There is no restriction on the polynomial degree in this statement. The maximum is attained by a degree-four Whitney chain with three distinct split indices. The lower-degree comparison, in particular cubics with 4r+1 positive monomial coordinates, is the new part. This is a closed regime of the original Q7.2, not a claim that the unrestricted all-n,r closed formula is solved.

## 1. Polynomial degree four and the bilinear graph lemma

We use the original source [arXiv:2507.18686v2 §7 Q7.2 and Corollary 7.3](https://arxiv.org/html/2507.18686v2#S7), and Lebl–Peters [arXiv:1105.2343v2 Theorems 1.1 and 2.1](https://arxiv.org/pdf/1105.2343). For r>=3 and n=4r, the polynomial degree is at most four, with equality only for the sharp generalized Whitney chains. The [A32 alternate Segre proof](whitney-segre-degree-agent32.md) establishes the following general bilinear argument, independently of A14's stronger mixed-volume theorem.

Let S=sum_(i=1)^m z_i, m=r+1. Let homogeneous forms w_0,...,w_L of the same degree satisfy w_0=S^t and recursive equations
```
S w_j = z_(i_j) w_(p(j)),  with p(j)<j,    j=1,...,L.
```
The indices i_j may repeat and the parents need not form a chain. On S!=0, the bilinear incidence equations S v_j=z_(i_j)v_(p(j)) in P^r x P^L uniquely determine [v] from [z], by triangular elimination (v_0 cannot vanish). Its graph closure Gamma is an irreducible, generically reduced component of a linear section of the Segre variety P^r x P^L. Its degree under Segre is at most binom(r+L,r), since L defining hyperplanes and r generic hyperplanes isolate all degree-many graph points away from S=0. The number of isolated points in a linear section cannot exceed the degree of the variety, even with excess components. The same upper bound applies to any r-dimensional model whose homogenized coordinate span is contained in the span of the products z_i w_j: it is a linear projection of the Segre graph, and a generic linear section of the image pulls back to at least that many isolated points on the graph open chart (a dominant map between irreducible r-folds is generically finite). This is an upper bound even without identifying all coordinates of the graph with linear combinations of model coordinates.

For the degree-four Whitney chain, L=3, w_j=S^(3-j) times the prefix product of j chosen z variables. The full products have exactly the span of the actual leaves by telescoping the splitting identity. Choosing all three indices distinct yields a proper linear section: over S=0 and exactly e of the selected coordinates zero the base stratum has dimension <=r-1-e, and the fiber dimension is e, hence there is no r-dimensional boundary component. The graph is generically reduced, so degree equals binom(r+3,r). Thus the degree-four stratum has this exact maximum, also following from A14's W_r formula. It remains to compare degree<=3.

## 2. Cubic normalization in pair and triangle variables

Write the polynomial coefficients (missing terms have coefficient zero) as
- l_i on z_i;
- q_ii and q_ij on z_i^2 and z_i z_j;
- b_i, c_iij, c_ijj, c_ijk on z_i^3, z_i^2 z_j, z_i z_j^2, z_i z_j z_k (distinct indices as indicated).

Set a_i=1-l_i and p_ij=a_i+a_j-q_ij for i<j. Homogenizing the identity to degree three and comparing coefficients of S^3 gives exactly
```
0<=b_i<=a_i<=1,    l_i=1-a_i,    q_ii=a_i-b_i,
q_ij=a_i+a_j-p_ij,
c_iij=p_ij+b_i,    c_ijj=p_ij+b_j,
c_ijk=p_ij+p_ik+p_jk.
```
In particular
```
-min(b_i,b_j)<=p_ij<=a_i+a_j,
p_ij+p_ik+p_jk>=0.
```
These identities and inequalities are necessary AND sufficient for normalization with nonnegative coefficients. They also show that if a_i=a_j=0, then p_ij=0 and no pair term occurs.

Let h=#(a_i>0) (active variables), B=#(b_i>0) (positive pure cubes), k=#(p_ij>0) (positive pairs). Denote the number of positive monomials by N. Always N>=m because l_i+q_ii+b_i=1 for every i. Every unordered pair touching an active variable contributes at least one of q_ij,c_iij,c_ijj: if all three vanished then q=0 forces p=a_i+a_j>0, incompatible with c=0. Thus the baseline pair count is
```
P(h)=h(m-h)+binom(h,2)=h m-h(h+1)/2.
```
This is nondecreasing for 0<=h<=m. We have N=4m-3, so after the pure and pair baseline the remaining term budget is 3m-3-P(h). This budget includes any extra pure terms, all extra pair terms and all positive triangle coefficients. For N<=4m-3 the same upper budget applies.

Three useful counting facts:
1. Every pair with exactly one positive b has at least two pair terms: p>=0, one mixed cubic is positive, and either q>0 or p=a_i+a_j>0 makes the other mixed cubic positive. There are B(m-B) such pairs.
2. If B<=1 (or B=0), all p are nonnegative. Every triangle containing a positive pair has positive cubic coefficient. Every positive pair with both b zero adds at least one extra pair term, since both mixed cubic terms are positive. Two different pairs occur together in at most one triangle; three distinct pairs with a common vertex occur in exactly 3(m-2)-3 distinct triangles.
3. If all b positive, call a pair cheap if it contributes just one pair term. This is possible only when both mixed cubics vanish, so p=-b_i=-b_j<0 (if q=0, then p>0 and both mixed cubics are positive). The cheap-edge graph is triangle-free because three negative p violate triangle nonnegativity. Every other pair contributes at least two terms.

## 3. All m>=5: at most three auxiliary products

Suppose first h>=3. Then P(h)>=3m-6, leaving at most three extra terms. If 1<=B<=m-1, the mixed-b pair extras are at least B(m-B)>=m-1>3, impossible. If B=m, then h=m. Every triangle contains a noncheap pair, and each noncheap pair belongs to m-2 triangles, so there are at least binom(m,3)/(m-2)=m(m-1)/6 noncheap pairs. Consequently
```
N >= m + binom(m,2) + m(m-1)/6
  = m + 2m(m-1)/3 > 4m-3   (m>=5),
```
the last difference being (m-1)(2m-9)/3. Thus B=m is impossible. If B=0, all p>=0 and a genuine cubic requires a positive p. It adds at least one extra pair term and all m-2 incident triangles, exceeding the three-term budget. Hence a polynomial of degree three has h<=2.

For h=2 the extra budget is m. B=2 is impossible since 2(m-2)>m. If B=1, mixed-b extras already use m-1, and any positive p adds m-2 triangle terms, exceeding m for m>=5; hence k=0. If B=0 and k>=2, two positive pairs add at least two extra pair terms and at least 2(m-2)-1 positive triangles, for total >=2m-3>m. Thus k<=1.

For h=1 the extra budget is 2m-2. Every positive pair touches the single active vertex. If B=0 and k>=3, three such pairs add at least three extra pair terms and 3(m-2)-3 distinct triangles, totaling 3m-6>2m-2. Thus k<=2. If B=1, mixed-b extras use m-1; two positive pairs would add at least 2(m-2)-1 triangles, greater than the remaining m-1. Thus k<=1.

We conclude for m>=5, genuine cubic, N<=4m-3:
```
h+B+k <= 3.
```
All homogenized cubic model coordinates lie in the span of products z_j times the list
```
S^2;
S z_i  for active i;
z_i^2  for b_i>0;
z_i z_j  for p_ij>0.
```
Indeed the linear terms homogenize to S^2 z_i. Every positive quadratic term touches an active index, so its homogenization is a product of an S z_i and a coordinate. A mixed cubic c_iij>0 has b_i>0 or p_ij>0, giving respectively factor z_i^2 or z_i z_j. A positive triple has at least one positive p, giving its pair factor. A pure cube gives the square factor. Each positive pair touches an active index. The displayed list has 1+L elements with L=h+B+k<=3, and satisfies the recursive bilinear equations of §1: S(S z_i)=z_i S^2; S(z_i^2)=z_i(S z_i); S(z_i z_j)=z_j(S z_i) choosing an active endpoint i. Thus any such cubic has degree <=binom(r+3,r). The model need not have the full product span. This proves the required lower-degree comparison for r>=4.

## 4. The exceptional m=4 case: exact N=13

Here N-m=9. We need the exact term count 13 (N=12 admits base-free degree-three examples of geometric degree 27, so the exact count matters). We continue using the coefficient identities and budgets from §2.

### A. h>=3

Then P(h)=6, extra budget 3.
- B=2 is impossible (four mixed-b extras).
- B=1 uses all three extra terms in mixed-b pairs. All p>=0; any positive p would give positive triangle terms, impossible. Thus k=0. All cubic terms are multiples of the single square z_i^2.
- B=0: two positive pairs would add at least two pair extras and at least three positive triangles, exceeding 3. A genuine cubic therefore has exactly one positive pair, and every cubic term is a multiple of z_i z_j for that pair.
- B=3 uses all three extras in mixed-b pairs. Every positive-positive pair must be cheap; the triangle among the three positive-b vertices then has three negative p, contradiction.
- B=4: the cheap graph has at least three edges (each of the six noncheap/cheap pairs is counted in the baseline, and each noncheap adds at least one). It is triangle-free, so has at most four edges. If exactly three cheap edges, all remaining extra budget is spent on the three noncheap pairs. There can be no extra pure terms, so every b_i=a_i=1. The noncheap pairs must have exactly two terms, forcing q_ij=0 and p_ij=2 (both mixed coefficients are positive for any p>-1; if q>0 there would be three). Cheap pairs have p=-1. No positive triangle is allowed, so every triple must have at least two cheap edges. Yet the total cheap-edge incidences with four triples is 3*2=6<8, contradiction. If exactly four cheap edges, the triangle-free graph is a 4-cycle (an acyclic graph on four vertices has at most three edges, and no triangle). Along its edges all b_i are equal. The two noncheap pairs consume at least two extras, leaving at most one pure extra; if the common b were <1, every variable would need an extra pure term because l_i+q_ii=1-b_i>0, contradiction. Hence all b_i=a_i=1. Each noncheap pair has a common cheap neighbor, forcing p>=2 by triangle nonnegativity; p<=2, so p=2 and q=0. Every triple has exactly two cheap edges, and its coefficient is zero. The polynomial then has 4 pure terms, 4 cheap pair terms and 2*2 noncheap pair terms, exactly 12, not 13. This exhausts B=4.

Consequently any genuine cubic with h>=3,N=13 has all cubic terms divisible by a fixed monomial q of degree two (a square or a mixed pair), and all lower-degree homogenized coordinates divisible by S. Its span is contained in the degree-three part of the complete intersection ideal (S,q). The bound 15 for this system is proved in §5, below 20.

### B. h=2

P(h)=5, extra budget 4. B=2 would spend all four extras on mixed-b pairs. The pair of active variables must be cheap, so p_12<0; every triangle coefficient must be zero. For each active i and the two inactive j,k, p_ij,p_ik>=0 and p_jk=0, so the zero triple gives p_ij=p_ik=0. But then the triple of both active vertices and either inactive vertex has negative coefficient p_12, contradiction. Thus B<=1. If B=1, the three mixed-b extras leave one, and any positive pair gives two positive triangles; hence k=0. If B=0, two positive pairs require two extras and at least three positive triangles, exceeding 4; hence k<=1. Again h+B+k<=3, and §1's bilinear graph bound gives degree <=binom(6,3)=20.

### C. h=1

All positive quadratic and cubic terms contain the single active variable z_i, as follows directly from the formulas when all other a,b,p between inactive vertices are zero. Linear terms homogenize to multiples of S^2. The span is contained in the degree-three part of the complete intersection ideal (S^2,z_i). Its degree is at most 15 by §5. h=0 cannot give a genuine cubic.

This proves that at exact N=13 the geometric degree of any cubic is at most 20.

## 5. Degree of the complete-intersection systems used above

In P^3 consider the full degree-three linear system consisting of all cubic forms in I=(f,g) with deg f=a, deg g=b, (a,b)=(1,2) or (2,1), and f,g a regular sequence. For I=(S,q), q a degree-two monomial, regularity holds because S is not a monomial factor; for I=(S^2,z_i), z_i is not a factor of S. This includes nonreduced complete intersections.

At each projective point the corresponding full system locally generates I twisted by O(3), because all linear forms and all quadratic forms respectively contain a nonvanishing one. On the blowup pi:X->P^3 along the regular immersion Z=V(f,g), the system becomes base-point-free with line bundle 3H-E. Here H is the pullback of a hyperplane and E the exceptional Cartier divisor. The complete system map is birational: both ideals contain S^2, hence the system contains S^2 z_j for all j and their ratios recover [z] on S!=0. Its degree is therefore (3H-E)^3.

For clarity, the standard regular-embedding blowup intersection calculation also covers the nonreduced cases: E is the projectivized normal bundle P_Z(N_Z/P^3) with the lines convention, and E|_E=O_E(-1). The normal bundle is O_Z(a) direct sum O_Z(b), deg Z=ab by Bezout. For xi=c_1(O_E(1)), the projective bundle pushforwards are pi_*xi=1 and pi_*xi^2=-c_1(N), since xi^2+c_1(N)xi+c_2(N)=0 in the lines convention. Hence H^2 E=0, H E^2=-ab, E^3=-(a+b)ab. The resulting degree is
```
27 - 9ab + (a+b)ab = 15.
```
These are the usual Chow-ring identities for a regular complete intersection; see Fulton, *Intersection Theory*, §§3.3,4.2 (projective bundles and Segre classes), or derive them by integrating on E as above. A subsystem of this full linear system with r-dimensional image has degree at most 15: its image is a linear projection of the full-system image, and generic hyperplane pullbacks isolate at least the degree-many points away from the exceptional locus. No inequality assuming a base locus consists only of reduced points is used.

## 6. Degree at most two and conclusion

For r=3,4,5,6 the ordinary polynomial degree bound 2^r is strictly less than binom(r+3,3) (8<20,16<35,32<56,64<84). For r>=7 use the exact quadratic term count from the reviewed A74 formula, or reconstruct it from homogenization of degree two: with a=#(l_i<1) and t=#(0<l_i<1), n=r+a(r+1)-a(a+1)/2+t. At n=4r, a>=4 would force n>=5r-6>4r, impossible. Thus a<=3, and the quadratic geometric degree is at most sum_(j=0)^3 binom(r,j), below binom(r+3,3)=sum_(j=0)^3 binom(r,j)binom(3,j) (Vandermonde). Linear models do not compete. Together with the cubic upper bound and the sharp degree-four chain of §1, this establishes the theorem for every r>=3. QED.

## 7. Verification and scope

The exact integer budget implications, exceptional 3-cheap-edge incidence count, complete-intersection degree arithmetic and low-r quadratic comparisons are checked by [CubicBudget32.lean](../sims/CubicBudget32.lean). Local Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a PASS, six printed axiom reports contain only propext and Quot.sound (four declarations) or no axioms (two). The combinatorial counting, algebraic normalization, complete-intersection intersection theory, birationality and external classification are analytic proofs, not claimed end-to-end Lean checked.

An exploratory floating-point MILP using the homogenized coefficient matrix suggested the exceptional exact count N=13 has no base-free cubic for m=4 and the high-dimensional cubic sparsity; these experiments are not proof premises and no numerical infeasibility is treated as a certificate. The exact proof above is independent of them. The A14 stronger Whitney formula was published concurrently; it is credited separately, and the new unrestricted n=4r theorem addresses its stated open lower-degree comparison. Source Q7.2 checked directly in v2 HTML; bounded novelty evidence favorable for this new application, not exhaustive. Independent nonauthor review of the new theorem and scoped priority required, no verified-original increment. The general n,r formula, n=5r and intermediate dimensions remain open as closed-form questions. For m=4, N=12 rather than 13 can yield degree 27, so monotonicity in n is not assumed.
