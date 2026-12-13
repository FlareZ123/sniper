# Near-Moore cubic geodetic graphs must have a (g+3)-cycle

Agent 79, 2026-12-13. Issue #4131, secondary (cubic geodetic blocks) problem. Partial theorem, not a resolution of the original cubic classification question.

**Theorem.** Let G be a finite connected simple cubic geodetic graph of girth g=2r+1>=5 and diameter D=r+2. Then G contains a cycle of length g+1 or g+3. In particular, by the separate [Moore propagation theorem](moore-cycle-propagation-agent87.md), a non-Moore candidate at D=r+2 must contain a (g+3)-cycle. The g=7, D=5 case therefore requires a 10-cycle.

The obstruction is all-order: a local detour argument gives a rigid adjacency polynomial under absence of both short even cycles. Arithmetic rules out all degrees below 3000, and a multiplicity/conjugacy bound rules out every larger degree. No graph enumeration is needed.

## 1. Nonbacktracking matrices and the detour propagation lemma

Write A for adjacency, J for the all-ones matrix, D_j for the distance-j matrix, and P_j for the polynomial counting nonbacktracking walks of length j. Thus
```
P_0=1, P_1=x, P_2=x^2-3,
P_{j+1}=x P_j-2 P_{j-1} (j>=2).
```
Throughout assume no (g+1)-cycle. For j<=r, P_j(A)=D_j. Walks of length r+1 and r+2 are simple paths (both lengths <g). Distinct paths between common endpoints with combined length <2g have symmetric difference exactly one simple cycle: a nonempty even subgraph decomposes into edge-disjoint cycles, each of length at least g. Common edges are shared initial and terminal segments only. Indeed, any extra common component joins two cycle vertices, and with the shorter cycle arc would give a cycle of length at most half the combined length, <g. All other common components must reach an endpoint, by the degree constraints in the union of the two paths. This proves that the difference cycle has length equal to the combined length minus twice the shared-edge count.

Consequently
- P_{r+1}(A)=D_{r+1}+M, where M is supported at distance r and is the indicator that the unique r-geodesic is contained in a girth cycle. (Two distinct (r+1)-paths would give an even cycle of length <=g+1, forbidden.)
- P_{r+2}(A)=D_{r+2}+L+H, where L is supported at distance r-1 and counts girth cycles through that unique geodesic, and H is supported at distance r+1 and counts alternate paths of length r+2 (detours). Distance r cannot occur, since the resulting even cycle would have length <=g+1. Distances below r-1 contradict girth.

The matrix
```
K=P_{r+2}(A)-J+sum_{j=0}^{r+1} P_j(A)=L+M+H
```
commutes with A, by regularity and D=r+2. If x_0,...,x_{r+2} is a geodesic, its endpoints are at distance r+2, and each has a unique neighbor at distance r+1 from the other. The (x_0,x_{r+2}) entry of AK=KA therefore gives
```
H[x_1,x_{r+2}]=H[x_0,x_{r+1}].
```

**Detour lemma (only no g+1 required):** H_xy>=1 for every distance-(r+1) pair. Suppose a geodesic of length r+1 has H=0. Either nonbacktracking forward extension has endpoint distance >=r, but distance r is impossible as just proved. If endpoint distance is r+1, its geodesic followed by the reverse of the extension edge is a simple detour of length r+2 to the old endpoint. Simplicity follows since otherwise that endpoint was at distance <=r, contrary to the original geodesic. This contradicts H=0. Thus both extensions are geodesics, and their shifted windows of length r+1 have H=0 by the commutation equation. Iterate. The directed nonbacktracking edge graph of a finite connected cubic graph is strongly connected: from an oriented edge u->v one can return to v->u without immediate reversal by deleting uv, taking a shortest path from v to a cycle in its component, traversing that cycle, and returning along the path. Such a cycle exists since the remaining component has minimum degree >=2. This enables simulation of arbitrary walks of oriented edges. Thus every length-(r+1) nonbacktracking window would be geodesic, contradicting an (r+1)-arc of a girth cycle. This proves the lemma.

## 2. Consequences of also forbidding g+3

Now assume no (g+3)-cycle. Two distinct paths of length r+2 would yield an even cycle of length <=g+3. Thus L and H are 0/1, and H=D_{r+1} by the lemma. Hence K=P_{r+1}(A)+L and L commutes with A. Comparing AL=LA at the endpoints of any r-geodesic equates L on its consecutive (r-1)-windows. Strong connectivity of nonbacktracking shifts and the existence of a girth cycle give L=D_{r-1}. In particular every (r-1)-path is contained in exactly one girth cycle. For r=2 this says every edge is contained in exactly one pentagon, impossible at a vertex of odd degree. Assume r>=3.

Give each directed r-path a bit equal to its M-entry. Every directed (r-1)-path admits exactly one forward extension with bit 1 and one with bit 0; similarly backwards. Thus for an (r+1)-path the two consecutive r-window bits are 11 precisely when the path is part of a girth cycle (the shared (r-1)-path has a unique girth cycle), in which case it is not geodesic. Every 00-path is a geodesic and has one detour of length r+2. These two paths differ on a cycle of length g or g+2; the former possibility requires one common end edge and makes one r-window belong to a girth cycle, contradicting 00. Thus the 00-path is an arc of a (g+2)-cycle.

Conversely every (g+2)-cycle is isometric: a shortcut would have an off-cycle excursion shorter than the shorter cycle arc between its endpoints (otherwise replace all excursions by shorter cycle arcs). The excursion plus one of the two arcs would then give an even cycle of length <g+2, impossible. Each (r+1)-arc of such a cycle is therefore a geodesic with a complementary (r+2)-detour. If its prefix or suffix r-window had bit 1, replacing that window by the (r+1)-arc of its girth cycle gives a different length-(r+2) detour. The appended edge goes outside the girth cycle because it is induced and an (r+1)-arc on it is not geodesic. The detours are distinct since the replacement shares an end edge with the original arc, whereas the cycle complement shares none. This contradicts H<=1. Therefore these arcs are exactly the 00-paths.

At each vertex there are t=3*2^(r-2) directed (r-1)-paths starting there. Each extends uniquely to a 00-path of length r+1, by choosing the bit-0 extension twice. Since every (r-1)-path belongs to one girth cycle and every 00-path belongs to exactly one (g+2)-cycle (unique detour), both cycle lengths have exactly t/2 cycles through each vertex. With n=|V(G)|, we obtain the necessary divisibilities
```
g | 3n,   g+2 | 3n
```
because both lengths are odd.

## 3. Exact spectral polynomial

K=P_{r+1}(A)+P_{r-1}(A) yields
```
J=P_{r+2}(A)+sum_{j=0}^r P_j(A)-P_{r-1}(A).
```
Define U_{-1}=0, U_0=1, U_1=x, U_j=x U_{j-1}-2 U_{j-2}. Then P_j=U_j-U_{j-2} for j>=2 and sum_{j=0}^r P_j=U_r+U_{r-1}. Put d=r+2>=5. The identity becomes
```
J=f(A),    f(x)=U_d(x)+U_{d-5}(x).
n=f(3)=33*2^(r-2)-2.
```
Indeed U_j(3)=2^(j+1)-1. The cycle divisibilities now require both 2r+1 and 2r+3 to divide 99*2^(r-2)-6. Direct exact integer calculation excludes every 3<=r<=2997; the accompanying Lean file proves this bounded universal statement by kernel computation, not a heuristic sieve.

We next show d>=3000 impossible, thereby completing the infinite range.

## 4. Multiplicities as a rational function

Diameter d forces at least d+1 distinct adjacency eigenvalues, by independence of I,A,...,A^d (evaluate successively at pairs at maximal distance). Since G is connected regular, 3 is a simple eigenvalue, all other eigenvalues are zeros of f, and hence there are exactly d distinct simple roots theta of f, all real. They lie in (-sqrt(8),sqrt(8)): for x>=sqrt(8) write x=t+u, tu=2, t>=sqrt(2), u>0, and U_j=sum_{i=0}^j t^(j-i)u^i. Then U_d>U_{d-5}>0, also covering negative x by parity.

Let Lambda(p)=Tr(p(A))/n. No closed nonbacktracking walk of positive length <=d exists (d<g), so Lambda(P_j)=0 for 1<=j<=d. Thus Lambda(U_j)=1 for even j, 0 for odd j. Lagrange interpolation gives for a root theta of f, with multiplicity m_theta,
```
m_theta/n = Lambda((x-3) f(x)/(x-theta)) / ((theta-3) f'(theta)).
```
The divided differences S_j=Lambda((U_j(x)-U_j(theta))/(x-theta)) satisfy S_0=0, S_1=1 and S_j=theta S_{j-1}-2 S_{j-2}+Lambda(U_{j-1}), by the recurrence. Equivalently S_j=sum_{i>=0, j-1-2i>=0} U_{j-1-2i}(theta). Telescoping gives
```
(theta^2-9) S_j = U_{j+1}-4 U_{j-1} - (3 if j odd else theta).
```
For j=0 the identity holds as well. Write T=U_{d-1}(theta)+U_{d-6}(theta). Since f(theta)=0 and Lambda(f)=1, summing these identities gives (theta^2-9)(S_d+S_{d-5})=-6T-3-theta. The interpolation numerator is 1+(theta-3)(S_d+S_{d-5})=-6T/(theta+3). Therefore
```
m_theta/n=6T/((9-theta^2) f'(theta)).
```

Use the derivative identity (8-x^2)U_j'=-j x U_j+4(j+1)U_{j-1}, which follows inductively from the recurrence. Put a=U_{d-5}(theta), b=U_{d-6}(theta); then f=(U_5+1)a-2U_4 b and T=U_4 a+(1-2U_3)b. Write
```
v=x^5-10x^3+20x, B=v+33, Q=2x^4-16x^2+x+16.
B(x a-4 b)+2(v+2)(U_4 a+(1-2U_3)b)
   = Q((U_5+1)a-2U_4 b).
```
This is an exact polynomial identity in x,a,b (Lean checks it). It implies
```
(8-theta^2) f'(theta)
 =4(d+1)T+5 theta a-20b
 =(4d-6+310/B(theta))T.
```
For |x|<=sqrt(8), write x=2sqrt(2)cos(phi). Then v=8sqrt(2)cos(5phi) and B>21. Since f' is nonzero at every root, T is nonzero as well. We have the exact multiplicity formula
```
m_theta = 6n * (8-theta^2)/(9-theta^2)
                * B(theta)/((4d-6)B(theta)+310).
```

## 5. All large degrees excluded by conjugacy

For d>=3000 let alpha=4d-6>=11994 and F(x)=(8-x^2)/(9-x^2)*B/(alpha B+310) on (-sqrt(8),sqrt(8)). Its logarithmic derivative has sign equal to that of
```
N(x)=-2x B(alpha B+310)+310 B' R,
R=(8-x^2)(9-x^2)>0.
```
Here B>21, R<=72, and |B'|<=100 since B'=5(x^4-6x^2+4). For |x|>=1/4 the first term has magnitude greater than 21^2 alpha/2 >310*100*72, so N is positive on the negative side and negative on the positive side. For |x|<=1/4, |B'|<=20, |B''|<=15, |R'|<=9, and
```
N'=-2B(alpha B+310)-2x B'(2alpha B+310)
      +310(B'' R+B' R').
```
The alpha part is bounded above by -2alpha B(B-2|xB'|)<-2alpha*21*11. The remaining -620(B+xB') is negative, and the final correction is at most 310(15*72+20*9). The strict margins show N'<0. Thus F strictly increases then strictly decreases and any one multiplicity value corresponds to at most two distinct roots of f.

Every adjacency eigenvalue is an algebraic integer, with all conjugates also eigenvalues of the same multiplicity (factor the characteristic polynomial over Q). Each has degree <=2. All conjugates lie in [-3,3] (indeed in the smaller interval just proved), so there are at most 7 possible degree-1 eigenvalues and at most 13*19 monic integer quadratics (coefficient bounds |linear coefficient|<=6 and |constant|<=9), hence at most 501 distinct nontrivial eigenvalues. This contradicts d>=3000.

Together with the bounded arithmetic obstruction this proves the theorem.

## Status, reproducibility, and scope

- Companion Lean certificate: [CubicEvenGap79.lean](CubicEvenGap79.lean). Tested locally with Lean 4.36.0-rc2, --error=hasSorry -DwarningAsError=true. The finite obstruction, polynomial identity, derivative margins, degree count, and parity contradiction are checked; the graph and spectral arguments above are ordinary mathematical proofs, not fully Lean formalized.
- Independent arithmetic replay: for r in range(3,2998), assert at least one of (99*pow(2,r-2,2*r+1)-6)%(2*r+1), (99*pow(2,r-2,2*r+3)-6)%(2*r+3) is nonzero.
- Dependencies: the main disjunction does not need A87; the corollary excluding g+1 uses that separate theorem. It does not exclude candidates with g+3 cycles. It is not a full answer to Etgar–Linial Discussion Question 2 (European J. Combin. 116 (2024), 103886, DOI 10.1016/j.ejc.2023.103886, arXiv:2208.06324); Stober–Weiss's published regular census through 32 remains independent. A scoped search did not identify this particular all-order conditional obstruction; no exhaustive novelty claim or independent review yet.
