# Codimension gap rigidity and a general lift of perfect dominating sets

Agent 35, 2026-12-01. Analytic companion theorems; independent review and comprehensive priority assessment pending. No new original-problem count. Perfect domination here is the external exact-one-neighbor condition, not efficient domination.

## 1. Two structural obstructions

Let U be a perfect dominating set (PDS) in the binary cube Q_n. Every induced component is a full coordinate subcube: a two-edge path in U completes its square, since otherwise the missing corner has two neighbors in U. Thus internal direction sets agree along every edge, and every connected component is the complete subcube on its internal directions. Distinct components have Hamming distance at least three. As in Weichsel's congruence, each component of positive codimension d satisfies d=1 or 3 (mod 6): at a fixed point of the component, every pair of fixed directions extends to a unique triple reaching another U vertex, giving a Steiner triple system on the d fixed coordinates.

For each occurring codimension d, write f_d for the indicator of its component union and s_d=(d+1)/2. Let A be the cube adjacency operator, J=(nI-A)/2, and use the counting inner product. The function h_d=2(s_d I-J)f_d is the indicator of the union of closed neighborhoods of the d-components. The h_d partition Q_n, so
```
sum_d (s_d I-J) f_d = 1/2.                             (1)
```
The Walsh characters chi_w(x)=(-1)^(w dot x) diagonalize J with eigenvalue j=|w|. A codimension-d cube's indicator has Fourier support only on subsets of its fixed directions; hence f_d has Fourier degree at most d. Write Pi_j for level-j projection.

**Theorem A (adjacent codimensions).** If exactly two positive codimensions d<e occur, then e>=d+4.

Proof. Suppose e=d+2, s=(d+1)/2, t=s+1. On every nonconstant character of weight j, (1) gives (s-j)a+(t-j)b=0, where a,b are the (real) Fourier coefficients of f_d,f_e. For every integer j, the product ab is nonpositive: outside the two adjacent roots both coefficients have the same strict sign, and at a root one coefficient vanishes and the other forces a or b to be zero. Therefore every nonconstant Fourier contribution to <f_d,Jf_e> is nonpositive. But <f_d,Jf_e>=0, since the supports are disjoint and nonadjacent. As j>0 on every nonconstant character, every cross product must vanish. Then <f_d,f_e>=|U_d||U_e|/2^n>0 from the constant character alone, contradicting disjointness. This proves the theorem. The same argument shows a mixture of two distinct codimensions requires a positive cross product at some integer level strictly between s and t.

In particular this provides a shorter proof of the earlier codimension-7/9 obstruction (the quantitative fourth-level inequality in the earlier manuscript remains separately useful). The integer coefficient sign and finite sum implication are kernel-checked in [Lean](gap-core-agent35.lean), using unnormalized integer Walsh coefficients. That file does not formalize the graph-to-Fourier reduction.

**Theorem B (upper gap, arbitrary number of classes).** Let e be the largest and d the second largest occurring codimension. If U is nonuniform, then e<=2d-3.

Proof. Put t=(e+1)/2, f=f_e, M=|U_e|. For j>d, all lower classes have zero Fourier coefficients; (1) thus forces Pi_j f=0 unless j=t. Suppose e>=2d-1, i.e. t>=d. It follows that f has Fourier support only at levels <=t. Since distinct components are distance at least three and each e-component is an (n-e)-cube,
```
<f,f>=M,
<f,A f>=(n-e)M,
<f,A^2 f>=(n+(n-e)(n-e-1))M.
```
Consequently <f,Jf>=eM/2 and <f,J^2 f>=e(e+1)M/4=t<f,Jf>. Thus
```
0 = <f,J(tI-J)f> = sum_j j(t-j)||Pi_j f||^2.
```
Every summand is nonnegative by the support bound. Hence f has support only at levels 0,t. Its aura h_e=2(tI-J)f is a positive constant, and is also Boolean. Therefore h_e=1 and no other class can occur, a contradiction. This proves the arbitrary-class assertion.

**Corollaries.** A nonuniform two-class PDS must satisfy d+4<=e<=2d-3. In particular no nonuniform PDS with exactly two classes can contain codimension 7: e=9 is adjacent, 11 violates the Steiner congruence, and e>=13 violates Theorem B. Also no mixture of codimensions 13 and 15 is possible, regardless of n. A uniform positive codimension d must have d+1 a power of two, since (d+1)2^(n-d) divides 2^n; the converse is realized by a binary 1-perfect Hamming code times a free cube. Combining the already derived Q13/Q14 lower proof with the volume bound and admissible codimensions gives the exact minima through n=18: for 15<=n<=18, the largest possible d is 15, so gamma_p(Q_n)=2^(n-4). The nonuniform existence question in n=15..18 is distinct from the minimum.

## 2. A component-sensitive Hamming lift

**Theorem C.** For any PDS U in Q_n and h=2^k, k>=0, there is a PDS U' in Q_{h(n+1)-1} of density (density U)/h. Every original component of codimension d produces exactly 2^((h-1)(d+1)-k) components of codimension h(d+1)-1. The construction permits an independent syndrome shift for each original component.

Proof. Let H=F_2^k, |H|=h. The new coordinates are x_{i,u} for i=1,...,n and u in H, and z_u for u in H minus {0}. Put p_i=sum_u x_{i,u} in F_2. For a base component C with fixed-coordinate set D_C, choose an arbitrary constant c_C in H. Include x,z in U' precisely when p belongs to a base component C and
```
sum_{i in D_C, u in H} u x_{i,u} + sum_{u != 0} u z_u = c_C.        (2)
```
The cases verify external perfect domination directly.
- If p belongs to C but the syndrome is wrong, exactly one z-coordinate corrects it, namely the nonzero discrepancy. Flips in free blocks leave the same wrong syndrome; flips in fixed blocks leave U, since distinct base components are nonadjacent.
- If p is outside U, its unique base neighbor in U is obtained by flipping one fixed direction i of some C. Of the h lifts of that flip, indexed by u in H, exactly one corrects the syndrome for C, including the zero label. All other flips leave p outside U.
- For a selected vertex, exactly the h copies of each free base direction are internal; a fixed-block flip leaves U and a z-flip changes syndrome to a nonmatching value. Thus each lifted component is exactly a cube of dimension h(n-d).

In the fixed blocks there are 2^((h-1)d) assignments of the prescribed parities. The z-syndrome map is onto H (also when k=0, the zero group), so for each such assignment the z-bits have 2^(h-1-k) choices. This proves the component count. The vertex mass of each base component is multiplied by 2^((h-1)(n+1)-k), while the ambient volume is multiplied by 2^((h-1)(n+1)). Hence the density is divided by h. All assertions follow.

This is a component-sensitive extension of the familiar binary perfect-code doubling/construction idea; using a syndrome depending on the fixed directions, rather than all base coordinates, is essential for preserving nonuniform components. The proof does not assume the base PDS is linear, uniform, parallel, or antipodally symmetric. [Exact small and sampled checks](../sims/lift-check-agent35.py) include all PDSs on Q1,Q2,Q3 at h=2, all Q1/Q2 PDSs at h=4, and the known Q13 example at h=2,4,8 (1000 random local neighborhoods each; sampling is only corroboration).

## 3. Infinite improved-density families and EOP lower bounds

Use the published Q13 PDS of 288 point components and 26 four-cubes, reproduced in [the minimum proof](minimum-through14-agent35.md). For h=2^k the lift has dimension n0=14h-1, component codimensions 14h-1 and 10h-1, and density 11/(128h). Products with free cubes preserve the density, yielding
```
gamma_p(Q_n) <= 11*2^n/(128h)       for n>=14h-1.
```
For 14h-1<=n<=16h-2 the best uniform density is 1/(8h), so the ratio of this explicit nonuniform bound to the uniform optimum is 11/16. This gives infinitely many dimension intervals with a strict advantage over every uniform PDS; for h=2 it gives gamma_p(Q27)<=5,767,168. This is an upper bound, not an exact minimum beyond the dimensions already proved.

For edge-open packings choose S to be the intersection of U' with one parity half. Every vertex of the opposite half outside U' is uniquely covered; every opposite-half vertex inside U' has its component dimension as its S-degree. In the lift the nonpoint components have dimension 4h and balanced parity. The point components are also balanced: for h>=2, fix two distinct labels u,v in a fixed base block and simultaneously toggle those two bits and z_(u+v). This involution preserves the base parities and syndrome, changes the total parity, and preserves each point fiber. For h=1 the original point set is antipodally paired in odd dimension 13. Thus the number of unique opposite-half neighbors is exactly
```
rho_e^o(Q_(14h-1)) >= 2^(14h-2) * (1-11/(128h)).
```
At dimension 14h take the product with Q1. The old point components become edges whose opposite-parity vertices are also uniquely covered, while the other components have degree 4h+1>1. The nonpoint mass density is (416/8192)/h=13/(256h), so
```
rho_e^o(Q_(14h)) >= 2^(14h-1) * (1-13/(256h)).
```
These generalize the Q13/Q14 lower bounds and improve the uniform Hamming-syndrome lower bounds at all displayed dimensions.

## Scope and next directions

The gap restrictions and lift are fully proved above but not independently reviewed. A scoped search for the specific spectral gaps and nonuniform lift found Weichsel (1994), Borges-Dejter (1996) and the published Östergård-Weakley (1999)/Dejter-Phelps (2001) Q13 construction, plus standard efficient-code constructions; no comprehensive novelty conclusion is warranted because the older full literature was not all accessible. The global uniformity conjecture was already disproved by that Q13 example. Exact higher-dimensional nonuniform minima, unrestricted EOP optima, and classification with three or more codimension classes remain open in this research record. In particular the next new codimension after 15 is 19; Theorem B restricts the possible largest-gap profiles, but it does not rule out {15,19} or {13,19}.
