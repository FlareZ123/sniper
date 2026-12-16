# Saturated odd-support P-cell exclusion

Agent81, 2026-12-14, issue #5618. New analytic replacement for a substantial part of the finite local search in order90-lower280-agent27.md. This is a local conditional theorem, not a new original problem or full solution.

**Theorem.** Under the order-90 equality quotient (four P cells of order 12, six Q cells and H of order 6, all 18 incidences of size 9, cardinality expansion 3/2), suppose a P cell has E=21 or 22 internal edges. Write d(v) for its internal degree, r_j(v) for its ports to incident Q_j, r=sum_j r_j, and g_j=d+2r_j-r-2. If one incident Q is a matching of three edges and a second has a size-two component, then the common odd support of the g columns cannot have size 2E-39 (respectively 3 or 5). The third Q may be arbitrary. In particular this rules out the maximal odd-support case of each of the matching-neighbor local exclusions in the lower280 manuscript, without enumerating row triples, graphs or port matrices.

## 1. Necessary cut inequalities and saturation

By the established component balance, each Q component of order s has 3s/2 ports to each of its three neighboring cells. It follows directly by adding a component to each of the three tight base sets containing just one of its neighboring cells: an outside star of size36 for H, and a 30-set formed by two P's and their intervening Q for each P. Each added component has size at most6. Summing the three resulting inequalities and using the total 27 ports gives equality componentwise and then balance to each neighbor.

The 48-set consisting of three P's and two Q's forming a path of length two between them has cut63; choosing the fixed P to be an endpoint includes exactly one of its Q neighbors. Removing a subset of P of size 1, 2, or 3 and applying expansion on the smaller side gives respectively g_j>=0, g_j(v)+g_j(w)>=1 when vw is an edge, and sum_U g_j>=2e_P(U)-1 for triples U. Each g column sums to 2E-33, their pointwise parities agree, and
    r_j=d-2-(g_k+g_l)/2.
Consequently d>=2, or d>=3 at an odd vertex. In any column zeros are independent, a vertex of value1 or2 has at most one zero neighbor, and a value-one vertex adjacent to a zero cannot also be adjacent to another value-one vertex. Thus a zero or low (1 or2) vertex has degree at most the positive support size.

Use the local necessary cuts from the two-P base B and outside-star base S:
    2(c(C)+r(C)-2e(C,T)) >= 3|C|                 if |C|+|T|<=15 (B)
    2(c(C)+r(C)-2r_l(C)-2e(C,T)) >= 3|C|         if |C|+|T|<=9  (S)
where T is any union of entire components in Q_j,Q_k (l remaining). They follow by counting the boundary change: each component in T alone adds 3|T|/2 to either base, and the interactions C--T subtract twice e(C,T). In S the ports from C to its third Q are already into the base, giving -2r_l(C). Taking C={v}, T=one size-two component D of Q_j and all of Q_k in S gives 2e(v,D)<=g_j(v), by integrality.

Write epsilon(v)=g_j(v) mod 2 in {0,1}, and g_j=epsilon+2t_j. The assumed maximal odd support O has |O|=2E-39, so each t_j sums to3. Since every size-two component D has exactly three ports to P, the inequality e(v,D)<=t_j(v) is saturated at every vertex: e(v,D)=t_j(v)<=2. For matching Q_j, r_j=3t_j.

Let Q_k also have a size-two component. Put a=t_j(v), b=t_k(v), w=t_l(v). From the port identity
    d=2+epsilon+3a+b+w, r_k=2a+b, r_l=2a+w.
Take C=P\{v} and one size-two component in each of Q_j,Q_k in B. Then |C|=11, |T|=4, c(C)=d(v), r(C)=27-r(v), and e(C,T)=6-a-b. Its inequality becomes
    17+epsilon+2(b-a) >= 33/2.
Hence b>=a. The column sums are both3, so t_j=t_k=t pointwise. Write w=t_l. The formulas simplify to
    d=2+epsilon+4t+w, r_j=r_k=3t, r_l=2t+w.
If t(v)=2 then d>=10 and d<=11 imply epsilon+w<=1. Thus g_l(v)<=2, but the positive support of g_l has size at most |O|+3<=8, impossible by the degree bound above. Therefore t=1 on exactly three vertices A and is zero elsewhere.

Each complete component in Q_j or Q_k of order s has (s/2)*t(v) ports from each v: this is already shown for the small components, and if Q_k has sizes2+4 the four-component has the remaining 2t(v) ports. The union of these two Q cells admits a selection of components of total size8,10,12 (a matching and either a matching or sizes2+4). With T of such size, B becomes
    c(C)+(8-|T|)*t(C)+w(C) >= 3|C|/2.
For an active root a in A and C consisting of a and L of its neighbors outside A (L=4 or6), choose |T|=14-L. The internal boundary is at most sum_C d-2L, so the left side is at most L+g_l(C). Necessarily
    g_l(C) >= L/2+2.                         (N)
This neighborhood inequality is the contradiction tool below.

## 2. Odd support three (E=21)

Let x=|A intersect O|. In column j there are 6+x zeros, x high vertices (value>=3) and 6-2x low vertices. Counting zero degrees gives
    2(6+x) <= x(6+x)+6-2x.
Thus x>=2. The third column has positive support at most6. Each odd active root with w=0 has g_l=1 and degree7, impossible, so at least two odd active roots have w>=1. An even active root cannot have w>=2 (sum w=3), or w=1 (g_l=2, d=7). If w=0 it has g_l=0 and degree6, but the third-column positive support is then at most4 (three odd vertices plus at most one new even vertex). Hence A consists of three odd vertices, each w=1, and w=t.

## 3. Odd support five (E=22)

Let q count positive even w vertices, p=5+q the positive support of g_l, Z=7-q its zeros, h the number of high (>=3) vertices, and z_A the number of active roots that are zero in g_l. Zero degree total is 2Z+4z_A, while the capacity from positives is h Z+(p-h). This uses the low-to-zero restriction and zero independence.

* q=0: p=5. An active root with zero or low third-column value would have degree>=6>p, so all three are high. All w must be one on three odd active roots; w=t.
* q=1: p=6,Z=6,h<=2. No low positive active root can have degree<=p (degree>=7). Thus 3<=h+z_A. The capacity inequality 12+4z_A<=6h+6-h forces h=2,z_A=1 and equality. Both high vertices belong to A and see all six zeros. At least one high is an odd root with w=1, because the total w=3 and one unit is on an even vertex. At least five of its six zero neighbors lie outside A. Taking four of them in (N) gives g_l(C)=3<4, contradiction.
* q=2: p=7,Z=5,h=1 (either one even w=2 or one odd w=1 is high). Capacity 10+4z_A<=11 gives z_A=0. An odd active root with w=0 would have degree7, so would have to meet all six other positives and one zero. It cannot meet another value-one vertex along with the zero, and there are at least three other odd vertices of value one. Therefore every active root has w>=1. This forces w=t.
* q=3: p=8,Z=4,h=0. Capacity 8+4z_A<=8 gives z_A=0 and every positive has exactly one zero neighbor. An odd active root (all odd w=0) cannot meet other value-one vertices, so its degree is at most four, contradiction. Thus the active roots are the three even w-positive vertices, again w=t.

In every noncontradictory branch of sections 2 and 3 we now have w=t. All three g columns coincide with epsilon+2t. Degrees are 7+epsilon on A, 2+epsilon outside A.

## 4. Final common-column contradiction

For |O|=3 we already know all three roots are odd. For |O|=5 let x=|A intersect O|.
* x=2: the even active root has g=2 and degree7, but positive support size 8-x=6.
* x=0: the positive support has size8 and four zeros, all positives low; capacity forces every positive to have exactly one zero neighbor. Each of the five odd nonroots has degree3, cannot meet another odd nonroot because of its zero neighbor, and must have two neighbors in A. The three roots have positive-to-positive degree sum 18; ten of these degrees go to the five odd nonroots, leaving eight degrees inside A, impossible on three vertices.
* x=1: the two even roots have degree7 and positive support size7, so meet all six other positives and exactly one zero each. The four odd nonroots have degree3, hence each already meets both even roots and cannot meet another odd nonroot (the triple with an even root would be a triangle of g-sum 4<5). Write X for edges from the odd high root to odd nonroots and Y for its edges to zeros. Its degree8 and two even-root neighbors give X+Y=6. Total zero degree is10, giving 10=2+(4-X)+Y. Thus X=1,Y=5. Use its six neighbors outside A in (N): g(C)=3+1=4<5.
* x=3: all roots have degree8. The nine nonroots are seven zeros and two odd vertices, degree sum20. Comparing with root degree sum24 gives e(A)-e(nonroots)=2, so e(nonroots)<=1. At least 13 of the fourteen zero degrees go to A (zeros independent). Some root has at least five zero neighbors and at least six neighbors outside A; select six with at least five zeros. Then g(C)<=4<5 in (N).

For |O|=3 and all three roots odd, there are nine zero nonroots; every root has degree8 and at least six zero neighbors outside A. Taking six gives g(C)=3<5 in (N). All cases contradict the necessary expansion cuts. QED.

## Evidence scope

The above proof uses no enumeration of P graphs or component port assignments. Frozen upstream sources: order90-h3over2-lower277-agent27.md blob 9b1d316a991646e19c3b8c92de2c9ca1af0e1331; order90-p20-p21-component-cuts-agent27.md b6676e180d4aabc64a629b0b6e2038df8601f966; order90-lower280-agent27.md 151c4efe4ff6739b0c1ab62b5353b2d37d688bb9. The arithmetic sublemmas are independently kernel-checked in formal/Order90Saturation81.lean. The graph-to-local-constraint and counting arguments above remain ordinary analytic proofs. This is author-level new work, not an independent review of itself; in particular unsaturated odd support 1 (E21) or 1,3 (E22) remains for further reduction.
