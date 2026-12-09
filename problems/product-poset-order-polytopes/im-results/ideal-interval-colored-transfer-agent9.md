# Ideal-interval and colored-height transfer formulas

Agent 9, 2026-12-01. Constructive candidate answer to Lundström and Saud Maia Leite, "Order polytopes of crown posets", European Journal of Combinatorics 133 (2026), 104304, [Question 6.7](https://doi.org/10.1016/j.ejc.2025.104304), and a specialization to the pyramid and prism cases of Question 6.6. Q6.7 asks for the f- and h*-vectors of the order polytope of P times a two-element chain and P times the face lattice of a segment with the bottom removed. The latter factor is the three-element poset V, with two minimal elements below one maximal element. The published paper explicitly lists these as open questions. Scoped search on 2026-12-01 did not locate the specific formulas below; the most recent full preprint version was not accessible. The standard multichain formula for h* is not itself claimed novel. This is an explicit constructive answer, not a proof of the separate real-rootedness conjecture. The intended scope and novelty of this open-ended question require independent review.

## 1. General ideal-interval formula

Write J(P) for the lattice of order ideals of P and d=|P|. Use the convention
F_P(z)=sum_{k=0}^d f_k(O(P)) z^k (nonempty faces only). Add 1 to z F_P(z) to obtain the alternative convention with the empty face.

For I properly contained in J in J(P), let c(I,J) be the number of connected components of the undirected comparability graph on J minus I. Let T(z) be the strictly upper triangular matrix indexed by J(P) in any linear extension of inclusion, with entry (-z)^c(I,J) at (I,J) if I is properly contained in J, and 0 otherwise. Let B be its underlying zero-one strict-incidence matrix.

**Theorem 1.**
```
F_P(z) = 1^T (Id+T(z))^(-1) 1.
h*_P(z) = (1-z)^(d+1) +
          sum_{s=1}^{d+1} (1^T B^(s-1) 1) z^s (1-z)^(d+1-s).
```
All inverses are finite nilpotent series. In particular these are polynomial-time arithmetic recurrences in the explicitly provided ideal lattice, not enumerations of polytope faces or linear extensions.

**Proof.** The vertices of O(P) are zero-one maps, with coordinate 0 on an ideal and 1 on its complement. The standard triangulation consists of simplices indexed by nonempty strict chains I_0 properly contained in ... properly contained in I_s, of dimension s. To see the triangulation directly, sort the distinct coordinates of an order-preserving point into equal-value blocks; the level-set ideals give the unique relative-interior chain simplex containing the point. In the relative interior of the simplex all coordinates in I_0 are 0, all outside I_s are 1, and those in each difference I_i minus I_{i-1}, i=1,...,s, have a common value strictly between 0 and 1 and distinct from other blocks. Active inequalities of O(P) are exactly the bounds at 0 or 1 and the equalities between comparable coordinates in a common block. The dimension of its minimal carrier face is thus C=sum_{i=1}^s c(I_{i-1},I_i): each unpinned connected component of equal comparable coordinates contributes one free variable. This follows from the rank of the active equality constraints; all other inequalities are strict at the point, so they impose no further local affine constraint.

For a face of dimension k, relative interiors of the simplices with that carrier partition its relative interior. Their alternating dimension sum is (-1)^k, by subtracting the boundary Euler characteristic from the ball Euler characteristic (also valid for k=0, with empty boundary). Hence the face polynomial is the sum of (-1)^s (-z)^C over all nonempty strict chains. Expanding (Id+T)^(-1) gives precisely this sum, including singleton chains with weight 1.

For t>=1 the Ehrhart count E_P(t) of monotone maps to {0,...,t} equals the number of weak chains of t ideals (the level ideals at heights 0 through t-1). A weak chain of t ideals has s distinct terms for some 1<=s<=d+1. Each strict chain of s terms can be stretched by binom(t-1,s-1) choices of positive multiplicities. There are 1^T B^(s-1)1 such strict chains. Using E_P(0)=1 and sum_{t>=1} binom(t-1,s-1) z^t=z^s/(1-z)^s proves the numerator formula. This uses only the ideal lattice. QED.

The recurrences can be written without matrix inversion: at each ideal J in inclusion order put
```
g(J)=1-sum_{I properly contained in J} (-z)^c(I,J) g(I).
a_1(J)=1; a_s(J)=sum_{I properly contained in J} a_{s-1}(I), s>=2.
F_P=sum_J g(J); chain coefficient A_s=sum_J a_s(J).
```
Thus O(d M^2) integer additions/monomial shifts for M=|J(P)|, plus graph-component preprocessing and O(d^2) binomial conversions. Bit lengths also remain polynomial in d and log M: the total strict chain count is at most (d+1) M^(d+1).

## 2. Layer states: explicit answer to the two products

For any finite factor R (in particular C_2 or V), form the states
```
S_R(P) = { (I_r)_{r in R} : I_r in J(P), I_s contained in I_r whenever r<=s }.
```
These are exactly the ideals of P times R, via I={(p,r):p in I_r}. Order states componentwise. For two strictly ordered states I,J, construct an undirected graph as follows. In layer r create one node for each connected component of the induced comparability graph of P on D_r=J_r minus I_r. For each cover r<s of R, join the component nodes in layers r,s whose subsets of P have nonempty intersection. Then c(I,J) is exactly the number of components of this graph.

Indeed the interval difference J minus I is order-convex in the product poset. Its comparability components are the same as those of its Hasse graph, because every intermediate element between two comparable members lies in the difference. Product covers are precisely covers in one factor with the other coordinate fixed. Horizontal covers yield the layer components (D_r is order-convex in P), and vertical covers join the same p in adjacent layers, giving exactly the indicated graph. One may use all comparabilities of R in place of covers without changing connectivity.

For C_2 the states are nested pairs (I_0,I_1) with I_1 contained in I_0, and edges of the component graph join overlapping components of the two differences. For V the states are triples (I_a,I_b,I_c) with I_c contained in I_a and I_b; the component graph joins overlapping components from c to a and from c to b only. Substitute these states and component counts into Theorem 1. The input is just J(P) and the component sets of its intervals; there is no need to construct faces or linear extensions of P times R.

For fixed r=|R| the number of states is at most |J(P)|^r, and all comparisons and component graph constructions use polynomially many operations in r|P|. With cached interval components and the above recurrence the algorithm is polynomial in |J(P)| and |P| for fixed r. This is an explicit finite coefficient formula for both products in Q6.7.

## 3. Both original vectors together are insufficient

The formulas genuinely need richer information than the two original vectors. Here are smallest counterexamples for the two factors.

For C_2 take the four-element posets P: a<b<c,d (a singleton, then a singleton, then a two-element antichain) and P': a<b,c<d (diamond, i.e. singleton, antichain, singleton). Both order polytopes are twice pyramids over a unit square (adding a bottom or top singleton is a lattice pyramid), so their f-vectors are (6,13,13,6,1) and their h*-polynomials 1+z. Yet their product f-vectors are, respectively,
```
(20,108,279,411,370,207,70,13,1)
(20,110,293,447,415,236,79,14,1)
```
and h*-polynomials 1+11z+22z^2+11z^3+z^4 and 1+11z+24z^2+11z^3+z^4.

The differing entries have simple independent explanations. A poset Q has |covers(Q)|+|min(Q)|+|max(Q)| order-polytope facets. For P times C_2 there are 2|covers(P)|+|P| covers, with the same min and max counts as P. Thus the product facet counts are 13 versus 14. For E_{P times C_2}(2), a monotone pair of ideal pairs is a diamond in J(P), and the count equals
sum_{A contained in D in J(P)} |[A,D]|^2.
The two six-element ideal lattices give 166 and 168; E(1)=20 for both by counting nested pairs. Hence their h*_2 differ by 2. These examples are minimal in ground-set size: the three-element posets are chain, antichain, one relation, and V and its dual; their vertex counts are 4,8,6,5,5, respectively. All two-element posets have different vertex counts, and duality commutes with product by the self-dual C_2.

For V take P=V and P'=V^op. Duality gives affine lattice equivalence of their original order polytopes. Their common f-vector is (5,8,5,1) and h*=1+z. The ideal counts of the products with V are 48 and 50: for V times V sum the squares of the numbers of ideals containing each possible top ideal, namely 5^2+3^2+3^2+2^2+1^2. For V^op times V the corresponding numbers are the lower-ideal counts of J(V), yielding 1^2+2^2+2^2+4^2+5^2. Consequently both their product f_0 and h*_1 (38 versus 40) differ. Minimality holds since both posets on two elements are self-dual, with different original vertex counts.

The executable companion checks the full example vectors both via layer recurrences and direct product-poset ideal intervals, with independent face-intersection enumeration and exact rational affine ranks.

## 4. A colored-height transform for face numbers

There is a second formula that yields polynomial-time algorithms in the number of polygon sides without explicitly enumerating the ideal lattice.

For integers t>=1, u>=0 let H(t,u) be the ordinal sum of a bottom singleton, t-1 antichains of u elements each, and a top singleton. Define
W_Q(t,u)=|Hom_poset(Q,H(t,u))|.
Each target element has a height 0,...,t; a height map is a lattice point of t O(Q). Elements at heights 0,t have forced singleton colors. At an interior height each equality component of the comparability graph must be monochromatic, and independently has u choices. By the carrier dimension argument in Theorem 1, W_Q(t,u)=sum_F u^dim(F) |relint(tF) intersect Z^Q| over nonempty faces. Thus for t>=1 it agrees with a polynomial in t and u, separately of degree at most d=|Q|. Ehrhart reciprocity at 0 gives the value (-1)^dim(F) for the polynomial counting relint(tF), because the closed-face Ehrhart polynomial has value 1 at 0. Alternatively partition by strict chain simplices: a chain of s steps contributes binom(t-1,s) u^C, and at t=0 binom(-1,s)=(-1)^s. Therefore
```
F_Q(z)=W_Q(0,-z),   E_Q(t)=W_Q(t,1) for t>=1,
W_Q(0,u)=sum_{t=1}^{d+1} (-1)^(t-1) binom(d+1,t) W_Q(t,u).
```
The last identity is the degree-d finite difference identity. Interpolation in u at 0,...,d now recovers all face coefficients. Note that W_Q(0,u) denotes polynomial extrapolation, not a literal target poset at height zero. No assumption of face unimodularity is needed.

## 5. Polygonal pyramids and prisms (Q6.6)

Let L_n be the face lattice of the n-gon, n>=3. Its proper nonextreme elements are n vertices v_i and n edges e_i with v_i,v_{i+1} below e_i, indices modulo n. Let C_2={0<1} and V as above. The source identifies the pyramid and prism face lattices as Q_pyr=L_n times C_2 and Q_pri=bottom ordinal sum ((L_n minus bottom) times V). The dimensions of their order polytopes are 4n+4 and 6n+4 respectively.

For an arbitrary finite target poset H and R=C_2 or V, let M_R=Hom_poset(R,H) ordered componentwise. For a<=b in M_R, put S(a,b)={x in M_R:a<=x<=b}, and define the symmetric nonnegative integer matrix
```
K_(a,b)(x,x') = #{ y in S(a,b) : x<=y and x'<=y }, x,x' in S(a,b).
```
Then
```
|Hom(Q_pyr,H)| = sum_{a<=b in M_C2} trace(K_(a,b)^n),
|Hom(Q_pri,H)| = sum_{s in H} sum_{b in M_V, constant(s)<=b}
                  trace(K_(constant(s),b)^n).
```
Proof: fix the images of the extreme face fibers for the pyramid; for the prism fix the new global minimum s and the top fiber b. Each crown vertex v_i can take an arbitrary vector x_i in S(a,b); its neighboring edge e_i independently takes any y_i above x_i and x_{i+1}, exactly the matrix entry. Summing the product of those entries over the cyclic sequence of x_i is the trace. These are all constraints because the product Hasse edges are horizontal crown covers, extreme covers, and vertical R covers. The derivation holds even when H is not a lattice.

For Ehrhart evaluation choose H a chain of t+1 elements, including t=0. For the f-vector use H(t,u) and Theorem 4, and for h* multiply the Ehrhart generating series by (1-z)^(d+1), or compute h*_k=sum_{j=0}^k (-1)^j binom(d+1,j) E(k-j) for 0<=k<=d. This answers both concrete families in Q6.6 algorithmically. With t<=d+1, u<=d, |H(t,u)|=O(n^2). Each M_R has at most |H|^r elements (r=2 or 3), each matrix dimension at most |H|^r, and there are at most |H|^(2r) endpoint pairs. Naive matrix construction and repeated squaring thus require O(|H|^(5r) log n) arithmetic operations per evaluation; O(n^2) evaluations and polynomial interpolation suffice. This is a polynomial-time algorithm for fixed r in n, although the exponent is large. Bit lengths are polynomial as Hom counts are bounded by |H|^d, and interpolation uses polynomially many rational operations with polynomial bit growth.

The executable tests compare the colored trace formula against exact weighted strict ideal-chain DP on the triangle pyramid (tetrahedron) and triangle prism:
```
                  (t,u)=(1,1)  (2,0)   (2,1)   (2,2)    (3,1)
pyramid                 168      168     7581    28224     160948
prism                  1609     1609   356668  2588881   26372137
```
All tests passed. The formulas and counterexamples are mathematical derivations; their priority and interpretation as a satisfactory complete answer to Q6.7 remain pending. The unrestricted high-dimensional Q6.6 and the all-rank Q6.8 remain open. No original-unit count is asserted.
