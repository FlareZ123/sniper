# Sparse signed projection filling and robust absorbers for arbitrary compatible leaves

Agent 28, 2026-12-01. Candidate companion to the [full-placement disproof](cyclotomic-absorber-disproof-agent23.md), [sharp density](density-one-spectrum-agent28.md), and [quantitative extension theorem](quantitative-spectrum-agent28.md). This is an exact characterization of **all signed projection demands**, not just constant index, and a robust local absorption theorem. The global matching problem for every sufficiently large prime multiplier is not yet resolved. Independent review and priority pending.

Fix a low modulus m>=1, dimension d>=2, signed normal set V of size s=(3^d-1)/2, and odd prime q>2d-1. Work on low/high points (u,a) in (Z/m)^d x F_q^d and projection vertices (v,r,z). If gcd(m,q)=1 this is precisely the cyclic modulus mq via CRT. Let Phi map an integer array of points to its integer projection-fiber sums. Let L_m be the integral image of the low projection map. Set T=2d-1.

## 1. Full signed-image criterion and sparse filling

For an arbitrary integer demand f=(f_(v,r)(z)), put B_(v,r)=sum_z f_(v,r)(z), and for 1<=t<T put
```
M_t(f)_(v,r) = sum_z z^t f_(v,r)(z) mod q.
U_t = span over F_q of phi_t(u,a) for all low u and high a,
phi_t(u,a)_(v,r) = 1_{v.u=r} (v.a)^t.
```

**Theorem 1.** There is an integral E with Phi E=f iff B is in L_m and M_t(f) is in U_t for each 1<=t<T. Moreover an E exists with
```
||E||_1 <= C_(m,d) ||f||_1 (1+log q)^(2d-3).
```
The constants are independent of q, and all constructions are effective. The degree cutoff T-1=2d-2 cannot in general be removed. In particular every lattice-compatible small leftover in a matching has a signed preimage of nearly linear mass, instead of the potentially huge full-modulus signed certificate.

Necessity follows by taking low totals and high moments of each point. For sufficiency, we first prove two elementary difference identities.

### 1.1 Bounded products of differences on a prime cyclic group

Write D(a)=g^a-1 in the integral group ring of F_q under addition (arguments mod q). Then
```
D(a+b)=D(a)+D(b)+D(a)D(b).
```
If f is a one-dimensional signed function with augmentation zero, and its moments of orders 1,...,T-1 vanish mod q, it is a sum of signed T-fold products of D(a), with at most O_T(||f||_1 (1+log q)^(T-2)) terms (repetitions counted).

Indeed the augmentation-zero condition writes f as a sum of signed D(a)'s. At order r, each r-fold product has zero moments below r, and r-th moment r! times the product of its arguments (the finite-difference identity for a monomial). To raise the order, replace each r-fold product modulo an explicit sum of (r+1)-fold products by D(c)D(1)^(r-1), where c is the product of its arguments mod q. The following compression avoids q-sized repeated coefficients. Set
```
E(a,b)=D(a)D(b)-D(ab)D(1).
E(a,2c)=E(2a,c)+D(a)D(c)^2-D(a)^2D(c).
E(a,2c+1)=E(a,2c)+D(a)D(2c)D(1)-D(2ac)D(a)D(1).
```
Each equality follows by expanding the addition identity; E(a,0)=E(a,1)=0. Taking b as its representative in [0,q-1], repeated halving expresses E(a,b) using at most 4 ceil(log_2 q) signed triple products. Apply this to successive pairs of the r factors, multiplying each identity by the untouched factors. This produces O_r(log q) higher-order terms per original product.

For the surviving signed D(c)D(1)^(r-1) terms, convert a minus sign using -D(c)=D(-c)+D(c)D(-c), and combine the leading D terms by the addition identity, producing at most two additional (r+1)-fold products per original term. Their combined leading argument is the signed sum of the products of original arguments, zero mod q because the r-th moment vanishes and r! is invertible. Hence the final D(0) term is zero. At r=1 no pair compression is needed, and raising to order 2 costs only a constant factor. The remaining T-2 raises cost O_T((1+log q)^(T-2)). This proves the claimed integer identity, not merely a congruence in the group ring.

### 1.2 Isolate any signed projection using only 2d-1 directions

Fix v in V and anchor i with v_i=1 (canonical representative). The following T linear factors in a variable normal w vanish collectively at every w in V other than v, and none vanishes at v:
- w_i;
- for j!=i with v_j=0, the two factors w_i+w_j and w_i-w_j;
- for j!=i with v_j=1, w_j and w_j+w_i;
- for j!=i with v_j=-1, w_j and w_j-w_i.

If w_i=0 the first factor vanishes. Otherwise w_i=+/-1 and the factors detect whether w_j/w_i matches v_j. At the target v all factors have values in {+/-1,+/-2}, nonzero mod q. Let b_l be the integer coefficient vectors of these factors. For any prescribed T high increments a_l, take h_l=a_l b_l/(v.b_l) over F_q. The signed edge array
```
product_l (tau_(h_l)-1) delta_(u,0)
```
(tau translates only high coordinates) projects to product_l D(a_l) in part v, low residue v.u, and to zero in every other part. This is because for every other normal one shift projects to zero, annihilating the product. If an increment a_l=0 the whole product is zero and can be omitted. This construction needs only 2d-1 shifts, not s-1.

### 1.3 Construct the signed preimage

Because m,d are fixed, choose an integral basis of the finitely generated free abelian lattice L_m, and one integer low preimage for each basis element. Expressing B in this basis gives a low preimage w of l1 mass O_(m,d)(||B||_1), by the bounded linear inverse on the real span. This can be computed using integer normal forms. Place w at high zero and subtract its projections from f. The remaining demand has zero augmentation in every (v,r) fiber.

At each t=1,...,T-1 in order, the current moment M_t lies in U_t: all earlier corrections are actual signed edge arrays, so subtracting them preserves membership. Choose a basis of U_t from the vectors phi_t(u,a). It has at most sm vectors. A multiple c phi_t(u,a) is realized as the t-th moment of the signed high difference edge array with t shifts
```
h_1=(c/t!)a,   h_2=...=h_t=a.
```
Every lower moment is zero. The t-th moment is c(v.a)^t in the appropriate low fiber because the t-th finite difference of z^t equals t! times the product of increments. Thus each stage uses at most sm arrays of at most 2^t signed edges, regardless of the field coefficient c. It cancels M_t and leaves earlier moments unchanged. For effective basis selection it suffices to take a in {0,...,t}^d: any linear functional vanishing on those columns vanishes as a polynomial of degree at most t in each variable on a grid of size t+1, and hence on all a.

The remaining demand, of mass O_(m,d)(||f||_1+1), has all required moments zero in every separate high fiber. Apply Section 1.1 to each fiber and Section 1.2 to each resulting T-fold product, choosing a low point u with v.u=r (always possible because v has a unit coordinate). This cancels each fiber independently, with 2^T edges per product. If f=0 take E=0; otherwise its integer mass is at least one, absorbing the additive constant. This proves the theorem and its bound.

The cutoff is sharp: at even degree 2d-2 there is a nontrivial relation on homogeneous powers of signed normals. Average a homogeneous polynomial over all signs on each coordinate support J and take the alternating inclusion-exclusion sum over J subset [d]. Odd exponents cancel in the sign average, and monomials missing a variable cancel in inclusion-exclusion. An even monomial with full support needs degree at least 2d, so the sum vanishes. Since 2d-2 is even, this gives a relation on V with nonzero coefficients (powers of two invertible mod q). Summing each low-r coordinate of phi_(2d-2)(u,a) yields (v.a)^(2d-2), so the relation annihilates U_(2d-2). A demand D(1)^(2d-2) in one fiber and zero elsewhere has zero augmentations and all lower moments but violates this relation, since its (2d-2)-nd moment is (2d-2)! nonzero. Thus the highest moment condition is not redundant.

## 2. Robust local absorption of arbitrary small compatible leaves

**Theorem 2.** Let R be any vertex subset whose indicator is in the integral projection image. Let F be a forbidden vertex subset disjoint from R. For fixed m,d there are positive constants c_(m,d),c_d such that if
```
|R| (1+log q)^(2d-3) <= c_(m,d) q,
max_(v,r) |{z : (v,r,z) in F}| <= c_d q
```
and q is sufficiently large, there are genuine matchings P,N with
```
V(P)=V(N) disjoint_union R,
V(N) disjoint from F,
|P|+|N| = O_(m,d)(|R|(1+log q)^(2d-3)).
```
Here vertices refer to the hypergraph of all projections. This holds for arbitrary high-prime q, no q-1 divisor condition. It is local absorption, **not** by itself a perfect-matching completion theorem.

By Theorem 1, start an indexed signed list of M_0=O_(m,d)(|R|(1+log q)^(2d-3)) point copies with net projection indicator 1_R. For each vertex x, denote its positive/negative counts p_x,n_x. Allow negative count at most 1 if x is outside R and F, and 0 otherwise. Let b_x=max(0,n_x-allowed_x). Whenever b_x>0, choose opposite terms x_+,x_- sharing that vertex, possible because p_x-n_x is either 0 or 1.

Let J be the set of normals at which their entire projection vertices agree. If J=V, cancel the terms. Otherwise, for each v outside J choose an independent uniform block h_v in ker v, and replace the two terms by their shifted copies with shifts sum_{v in S}h_v for every nonempty S subset V minus J, with signs respectively (-1)^(|S|+1) and its negative. As in the previous local absorber, for shared normals each nonempty subset gives a new opposed pair; outside J the singleton of that normal preserves the old incidence and other subsets pair by toggling it. Each genuinely new projection has a nonempty support of independent scalar blocks. Distinct supports give jointly uniform high values. Two families with equal support but distinct old vertices at the same low residue have distinct affine constants, hence cannot coincide. These are all intended new vertices.

Ensure that every genuinely new vertex is distinct from all old vertices and all forbidden vertices in its (v,r) fiber, and from other distinct new vertices. Each new high value is uniform; distinct-support pairs collide with probability 1/q; equal-support distinct-constant pairs never collide. With B=2^s, at most B new vertices per part occur in any step. The total failure probability is at most
```
s B (M+B+F_max)/q,
```
where M bounds the current number of terms and F_max the maximal forbidden count per fiber. The boundary R already occurs among old vertices. A good choice preserves all old incidences except that the shared vertices lose one of each sign, and the fresh vertices have one of each sign outside R,F. Hence sum b_x decreases by at least one. Initially it is at most s M_0. Each step increases the term count by at most 2(2^(s-1)-2). Therefore M<=C_d M_0 at every stage, including before the next random choice. Taking c_(m,d),c_d sufficiently small makes the union bound strictly less than 1 at every step. Termination leaves exactly the desired matchings; each list is injective on each projection, and all nonboundary vertices occur once in each list. This proves Theorem 2.

**Corollary (logarithmic omni-absorber).** For any prescribed vertex reservoir X with |X|<=c log q (sufficiently small absolute c, fixed m,d), there is a set A disjoint from X, with |A|=o(q), admitting a perfect matching, such that A union R admits a perfect matching for every lattice-compatible R subset X. Construct Theorem 2's absorber for each such R separately, forbidding X minus R and all previously constructed interiors. There are at most 2^|X| candidates, and each interior has polylogarithmic size. Their total is o(q) for c log 2<1, so the forbidden bound remains valid. Take A the union of the disjoint interiors, use all N_R by default, and for the chosen R replace only N_R by P_R.

This supplies a finite robust endgame if one can cover the rest of the hypergraph leaving a compatible subset of a logarithmic reservoir. Random-greedy regularity alone does not provide that cover-down step: a random reservoir of size q^alpha has induced one-vertex link size on the order of q^(d-1-(1-alpha)(s-1)), which becomes too small well before logarithmic scale. A structured reservoir or a stronger omni-absorber is still required. This is a genuine remaining proof obligation for the all-prime extension, not an asserted solution.

## 3. Small explicit certificates and faster repair in d=3, m=7

The [exact low-array checker](../sims/low7_certificates_agent28.py) records a particularly small signed index-one certificate:
- weight +1 at the origin and at both signs of each of 032,164,233,246,321,352;
- weight -1 at both signs of 022,243,346.
Here three digits denote a point of F_7^3. Direct checking of all 91 fibers gives index one, positive mass 13, negative mass 6, maximum absolute weight 1. This replaces the earlier 143-negative-mass seven-orbit certificate for constructive purposes; no optimality claim is needed. A floating-point MILP suggested it, but the certificate is verified using exact integer arithmetic. The solver's reported symmetric optimum is not used as an impossibility certificate.

The same checker gives explicit nonnegative index 4,5,6 arrays (index 4 even with distinct low points; index 5 and 6 have one doubled point each). Index 7 follows from any two-dimensional linear plane not annihilated by any signed normal (for instance the span of e_1 and (0,1,2)). Adding arrays gives **every index >=4** by the four consecutive seeds and adding index 4. Index 1 is impossible by the eight-subset-sum pigeonhole principle. Index 2 is also impossible: a nonnegative index-2 array has 14 indexed copies; each of 13 normals contributes seven colliding unordered pairs, exactly 91 in total. Every pair of low points collides under at least one normal, so every pair would have exactly one zero signed projection, and no repeated low point is possible. Such a set is a clique in the graph on F_7^3 whose differences have exactly one vanishing signed normal. The exact bitset maximum-clique search, using translation to fix 0 and greedy-color upper bounds, proves clique number 9 (51,600 search nodes), with explicit size-nine witness. The coloring bound is valid because each color class is independent, and the recursive search considers every possible extension not excluded by that upper bound.

The centrally symmetric index-3 case is excluded exactly: any such nonnegative array has odd weight at 0, either 1 or 3. Weight 3 would leave no room for any nonzero pair on a zero projection, impossible. With weight 1 there are ten antipodal pairs, each with a nonempty zero-normal mask. Their masks must exactly partition all 13 normals. For each normal, the other nine pairs must give three occurrences of each absolute nonzero residue 1,2,3. The exact backtracking chooses an uncovered zero normal, branches over every compatible antipodal pair, and prunes only masks intersecting earlier masks, counts exceeding 3, or an impossible remaining mask count (each nonzero direction has 1..4 zero normals). It exhausts 171,124 nodes, no solution. This does **not** exclude general index 3; unrestricted MILP timed out without a witness.

### Six-block complement partitions

For d=3 a repair step can use at most six independent blocks instead of twelve. Form the mask family of singleton normals and the masks of all rational planes spanned by pairs of signed normals. Its histogram by size is 13 singleton, 12 double, 4 triple, 9 quadruple masks. For any nonempty J contained in one such mask, the complement V minus J admits an exact partition into masks from this family of size at most six. The checker enumerates all 140 possible J, computes the optimal partition number recursively by choosing a lowest remaining bit and trying every contained mask through it, and obtains 3 cases needing four blocks, 106 needing five, 31 needing six.

Any actual shared-normal set J of distinct full points is contained in such a mask for admissible m and q>=7. If their high vectors differ, J is contained in a nonzero high kernel; otherwise choose a prime p|m for which their low difference is nonzero mod p^e, divide its common p-power, and reduce modulo p to get a nonzero kernel vector. Every such p>=7. For two distinct normals in a kernel, their cross product is nonzero mod p; all determinants of triples of signed normals have magnitude <=3 sqrt(3)<7 by Hadamard, so the remaining vanishing conditions agree with the rational kernel mask. Singleton J is included separately.

For each block of the partition choose a direction annihilating exactly its mask: the cross product for a nonsingleton mask, or a generic kernel direction avoiding the other twelve normals for a singleton when q>13. Choose independent uniform scalar multiples of these directions as the shifts. Every nonshared normal annihilates exactly one shift, every shared normal none. Hence all pairing and collision arguments in Theorem 2 and the cyclotomic local absorber apply verbatim, toggling the unique annihilating block. Each selected term is replaced by at most 2^6-1=63 rather than 4095 terms. For the zero-slice absorber, per-low participation bounds give term-count factor 1+13*(2^6-2)=807. This is a substantial explicit reduction, though the worst-case analytic Weil threshold remains enormous.

## Reproduction and limits

[Full sparse filling checker](../sims/sparse_filling_agent28.py) uses exact integer and finite-field arithmetic: 300 random two-factor identity tests, nine higher-difference decompositions, every target isolation mask in dimensions 2 through 6, and four full random signed-demand reconstructions at (m,d,q)=(1,2,7),(3,2,7),(1,3,11),(7,3,11). The low integer preimage in these tests is supplied from the generating random array; the general existence proof above uses an integral lattice basis. All projections of each reconstructed array agree exactly, even when the filling is very large. [Low checker](../sims/low7_certificates_agent28.py) independently verifies the explicit index certificates, exact clique census and central-index-three exclusion, and complement partitions.

A direct small finite-grid absorber search was initiated; no explicit small full-placement witness is claimed. A symmetric Fourier difference LP and integer orbit-count relaxation at modulus 49 both allow size 49, so they do not prove nonexistence. The current main barriers are a globally compatible matching containing the absorber for arbitrary q, a smaller explicit counterexample modulus, and the exact exceptional spectrum. No new original problem count.
