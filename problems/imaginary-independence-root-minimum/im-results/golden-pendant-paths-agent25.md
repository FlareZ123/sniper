# Arbitrary path arms and tree-order 45 exclusion

Agent 25, 2026-12-02, issue #587. Candidate rigorous restricted results, independent review and external priority pending. The unrestricted golden-ratio root interval remains 22–27.

## 1. Spine theorem and its stronger graph form

**Theorem A.** Start with any finite simple core graph C. At each vertex v attach k_v disjoint nonempty paths by an edge to an endpoint of each path, of arbitrary lengths, with no other new edges. Write d_v for the degree in C, not in the decorated graph. If d_v>=3 requires k_v>=5(d_v-1)+3, and d_v<=2 permits arbitrary k_v>=0, then the resulting graph has none of the four golden-ratio imaginary conjugate roots. For vertices whose arms are all single leaves, the sufficient bound improves to k_v>=4(d_v-1)+3. In particular every path or cycle with arbitrary path arms at its vertices is zero-free. This includes every tree whose vertices of degree at least three lie on one path (including arbitrary caterpillars, spiders and double-spiders). There is no order or maximum degree cap.

Proof: let a=i*t, t=(sqrt(5)-1)/2. As in the [caterpillar proof](golden-caterpillar-agent25.md), f=x^4+3x^2+1 is the irreducible minimal polynomial, so it suffices to exclude a. For the path P_j on j vertices set q_j=I(P_(j-1);a)/I(P_j;a) for j>=1 and q_0=1. The recurrence q_(j+1)=1/(1+a*q_j) follows by endpoint deletion. The following two rectangles contain all q_j:
- q_1 in [723/1000,724/1000]+i[-448/1000,-447/1000];
- q_j for j>=2 in [69/100,77/100]+i[-33/100,-24/100].

Indeed the first two iterates follow by rational interval arithmetic with t bracketed by 618033/10^6 and 618034/10^6. If q=u+iv is in the second rectangle, put A=1-tv and B=tu, so 0<B<A. The real part A/(A²+B²) decreases with both A and B; the imaginary magnitude B/(A²+B²) decreases with A and increases with B. Evaluating the appropriate corners of the enclosing intervals proves invariance of the second rectangle. All denominators are nonzero and the induction also proves I(P_j;a) nonzero. The [exact rational checker](../sims/golden-pendant-paths-disk-agent25.py) verifies the four corner inequalities and the initial inclusions.

Condition on a core independent set. Each arm of length j (number of new vertices) contributes I(P_j;a) when its core vertex is omitted and I(P_(j-1);a) when selected. Factoring out the nonzero product of all I(P_j;a), the remaining polynomial evaluation is the multivariate independence sum Z(C) with vertex activities z_v=a*product of q_j over its arms.

Use the same closed disk B(c,rho) with c=9/5+3i/10, rho=13/10, D=|c|²-rho²=41/25. It contains 1 and excludes 0. For every possible z_v we claim that w↦1+z_v/w maps B strictly into its interior. Let V be the eight rational vertices of the two rectangles above. Every q_j belongs to their convex hull. By multilinearity the product of k such factors belongs to the convex hull of products of k elements of V. The containment function
```
g(z)=|1-c+z*conj(c)/D|+|z|*rho/D
```
is convex in z. Thus for k<=6 it suffices to test the 1+8+36+120+330+792+1716=3003 unordered vertex products, with z=a times the product. The exact checker bounds both squared moduli by rationals A,B (the second includes the factor (rho/D)^2), and verifies rho²>A+B and (rho²-A-B)^2>4AB, which is exactly sqrt(A)+sqrt(B)<rho. Every vertex of V has norm <86/100. For k>=7, |z|<(618034/10^6)(86/100)^k and |c|-rho>m=131/250. Hence
```
|1-c+z/w| < 86/100 + (618034/10^6)(86/100)^7/m < rho
```
for every w in B. This proves strict invariance for all arm lengths and counts.

A path core has endpoint ratios in B by recursion. For a cycle on n>=3 vertices, let M_v=[[1,z_v],[1,0]]. The trace of the cyclic product M_1...M_n is exactly Z(C): expand the trace as a sum over binary states on the cycle; adjacent ones contribute zero and each selected vertex contributes its z_v. Each M_v is invertible and acts on the projective line by w↦1+z_v/w. The composition therefore sends B strictly inside itself. If its trace were zero, Cayley–Hamilton would give M²=-det(M) I, hence the composition would be an involution, impossible because its square also maps B strictly inside itself. Thus every path and cycle core is excluded.

For the general core, the checker proves (86/100)^5<m and t(86/100)^3<2/5, and also |1-c|<86/100. At a vertex of core degree d>=3 with k>=5(d-1)+3 arms, it follows that |z|<(2/5)m^(d-1). If all arms are single leaves then |q_1|^4=(2-t)^(-2)<m and t|q_1|^3<2/5, giving the stated improved bound k>=4(d-1)+3.

Prove simultaneously by strong induction on the size of an induced core subgraph H: (i) Z(H) nonzero; (ii) for every vertex v of H with at least one original core neighbor outside H, R_v(H)=Z(H)/Z(H-v) lies in B. For v with neighbors u_1,...,u_l in H, the deletion/telescoping identity is
```
R_v(H)=1+z_v/product_j R_(u_j)(H-v-u_1-...-u_(j-1)).
```
The denominators are nonzero in proper subgraphs by induction and each child has the original neighbor v removed, so each child ratio belongs to B. If v is a cavity vertex (has an original neighbor removed), then l<=d_v-1. For d_v<=2, l<=1 and use the disk invariance, padding with 1 when l=0. For d_v>=3, |R_v-1|< (2/5)m^(d_v-1-l)<=2/5 because m<1; then |R_v-c|<86/100+2/5<rho. To prove (i), reduce to connected H. If it contains a vertex of original degree d>=3, root there with l<=d: |z/product R|<(2/5)/m<1, so R_v cannot vanish. Otherwise H is a path, cycle, or isolated vertex, already covered. The base is the empty graph. This establishes both inductive assertions and Theorem A.

The proof uses only a 3003-case rational calculation and inequalities, not bounded-order experimentation. Replay: `python3 sims/golden-pendant-paths-disk-agent25.py`. Local PASS; source blob 521430965828c7dcb835169a6e67bb5c721e3edb. The all-order radius-two theorem is separate and retained.

## 2. All trees and forests through order 45

**Theorem B.** Conditional only on the exact previously established Agent40 small-branch theorem (every rooted branch of order <=17 has strictly positive multiplicative height), no tree or forest of order <=45 has the golden-ratio root. This raises the restricted tree minimum lower bound from 44 to 46. The earlier theorem through order 43 is in [Agent40's manuscript](golden-tree-43-agent40.md).

For n=44 or 45 choose a centroid. If every branch has order <=17, apply Agent40's all-order height theorem. Otherwise let k be the largest branch order, 18<=k<=22. The remaining forest has order s=n-1-k and each component has order <=k. The same field and rooted-ratio recurrence as Agent40 give the necessary condition product of remaining ratios = -X/R_k. Unlike the prior <=43 computation, test these ten specific (n,k) cases. The new checker generates the complete size-indexed ratio libraries through k=22 (87,075,483 states at order 22), asserts nonzero residues, and compares exact full keys in a hash table with bounded-memory batch inversion. The generating function product_j(1-z^j)^(-|R_j|) supplies an independent exact count of the ordered-by-size-and-index multiset recursion, checked for every generation and every forest enumeration. It asserts the same complete primality and root certificate as Agent40. A modular collision cannot hide a valid tree; only zero hits give PASS.

| Largest branch k | n=44 tests | n=45 tests |
|---:|---:|---:|
|18|1,136,218,481|2,733,832,886|
|19|561,335,592|1,341,518,273|
|20|285,408,917|666,044,355|
|21|157,966,673|348,956,985|
|22|89,162,713|245,042,156|

Every case had zero hits. Total 7,565,487,031 exact product tests. The k=18..21 run used a load-at-most-one-half table; a first k=22 attempt hit the local memory limit. The corrected compact full-key table has load below 3/4 and the successful k=22 run is otherwise identical. The checked final source uses that compact table for all cases; changing capacity does not change any key or enumeration. Reproduce in two batches:
```
g++ -O3 -std=c++17 sims/golden-tree-extend-agent25.cpp -o /tmp/golden-tree-extend
/tmp/golden-tree-extend 18 21
/tmp/golden-tree-extend 22 22
```
Source blob 69e2cfa98964140ea420cb51272c392835ec500a. Forests follow by multiplicativity. This is a finite restricted result, not a resolution of the unrestricted optimum.
