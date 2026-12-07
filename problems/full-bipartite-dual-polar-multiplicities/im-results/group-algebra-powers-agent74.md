# A coupled group-algebra algorithm for every modular Jordan block

Agent74, 2026-12-07. A companion to the full-bipartite dual-polar multiplicity dossier, not a new numbered original. Earlier work established the modular word/valley formula and explicit largest/second-largest block counts, and the rank of individual line-valley blocks. This note gives a uniform exact coefficient-closure algorithm for the *whole* adjacency power, preserving coupling between its layers. It also gives a separate smaller interface formula for adjacency rank, and an exact obstruction to a plausible binary rank pattern.

## 1. Restriction groups

Use the chart coordinates of [the modular frontier](modular-jordan-frontier-agent74.md) and [the metric theorem](metric-and-all-powers-agent74.md). Let F be the fixed D-dimensional opposite projection space over F_q, K the anisotropic summand, and W a subspace of F. A chart on W is a linear map c:W->K and a bilinear (or sesquilinear, linear in the first variable) form b on W satisfying the relevant isotropy constraint:

* Symplectic: K=0, b symmetric.
* Quadratic: b(u,u)=-Q_K(c(u)), equivalently with the polarization identity.
* Hermitian: b(u,v)+conj(b(v,u))=-H_K(c(u),c(v)).

In the quadratic case write B_K for the polar form of Q_K, and in the Hermitian case write B_K=H_K. Define a product of charts
```
(c,b)*(c',b')=(c+c', b+b'-B_K(c'(u),c(v))).
```
In the symplectic case the cross term is zero. In either other case the displayed cross term has the required diagonal or Hermitian polarization, so the product is again a chart. Associativity follows by expanding the bilinear cross terms; zero chart is identity, and inverse of (c,b) is (-c,-b-B_K(c(u),c(v))). Thus the charts on W form a group G_W. It is a finite p-group: the homogeneous forms (c=0) are an elementary abelian central subgroup, with quotient the additive space of linear maps W->K. Every such map c admits b: choose its free coordinates in any basis, then impose the diagonal and opposite-entry constraints. In the Hermitian case the trace map is surjective, including characteristic two. Its order is E^j q^(j(j-1)/2), j=dim W, as in the dossier.

For H<=W, restriction is a *surjective homomorphism* r_WH:G_W->G_H. Multiplicativity is the displayed product; surjectivity follows by extending a basis of H and independently choosing all as-yet unspecified chart coordinates. In particular G=G_F acts simultaneously on every G_W by left multiplication through restriction. The kernels K_W of G->G_W are normal; this avoids the unsupported use of characteristic-zero averaging operators in characteristic p. Restriction of a chart is compatible with this action. The case K=0 recovers the additive symmetric/skew-Hermitian chart groups; in quadratic characteristic two, dim K=1, c is determined by the diagonal of b via the inverse Frobenius, and the polar cross term is zero, giving the additive symmetric-form model.

## 2. Coupled coefficient formula

Put k=F_p (the defining characteristic), P=k[G], and V=direct_sum_(W<=F) k[G_W], considered as a P-module via the restriction homomorphisms. A chart delta basis is the group basis of each summand, but the algorithm below uses coefficient coordinates instead. Write e_W for the identity basis element in the W summand. In a covering pair H<W the lowering map is the natural algebra quotient r_WH and the raising map sends a basis element g of G_H to the sum of all its lifts. Both are P-linear. This is exactly full-bipartite adjacency, with raising/lowering defined in the modular frontier.

For H<=T set
```
nu(T,H) = sum_{g in ker(r_TH)} [g] in k[G_T].
```
For a source projection S, nonnegative exponent a, and target projection T let i=dim S, j=dim T, h=(i+j-a)/2. Define
```
v(S,a)_T = sum_{H<=S intersect T, dim H=h} nu(T,H),
```
where the sum is zero for nonintegral h or h outside [0,min(i,j)]. Then the exact full rank is
```
rank A^a = dim_k span_P { v(S,a) : S<=F }.                   (1)
```
Indeed LR=0 over k by the modular frontier, hence only R^r L^s words survive. For each intermediate H and source identity, lowering gives identity on H and raising gives nu(T,H). Each chain multiplicity is a product of q-factorials, congruent to 1 in k. The exponent forces r=j-h,s=i-h; there is exactly one surviving word for this pair of layers, so no binomial factor. This proves that v(S,a)=A^a e_S, including a=0. Every source chart on S is a translate of e_S, and A commutes with the common G-action. Taking the image therefore proves (1).

This is a genuinely *coupled* image span. Closing the T components independently instead would lose the simultaneous source relations and need not give the rank. As an optional further seed reduction, GL(F) acts by pullback on the restriction groups and permutes the summands. It commutes with A and is transitive on each Grassmannian, so one can instead take D+1 source seeds and close under both G and GL(F), using elementary matrices and diagonal generators. No transitivity on chart data beyond the already proved surjections is required.

## 3. Coefficient-only computation in arbitrary characteristic

For each W construct a central F_p-basis z_1,...,z_b of homogeneous forms, and lifts g_1,...,g_c of an F_p-basis of the additive quotient of c maps. Every element has a unique normal form
```
z_1^a1 ... z_b^ab g_1^d1 ... g_c^dc,   0<=a_i,d_i<p.
```
Uniqueness is first by quotient coordinates then central coordinates. Consequently products of (z_i-1)^a_i and (g_j-1)^d_j in that fixed order are a coefficient basis of k[G_W]: expansion gives a triangular unit-diagonal change of basis to the normal forms. Even when lifts have order p^2, this remains true. To multiply use the explicit group law, with commutators and p-th powers of lifts central; reorder and reduce powers, expanding finite binomial polynomials. Restriction maps are calculated by restricting the generating charts, then expressing them in normal form. No chart enumeration is needed to specify the ring operations.

To construct nu(T,H), choose a basis of the central homogeneous forms vanishing on H and lifts of a basis of the c maps vanishing on H, with b also zero on H. Such lifts exist by the adapted-basis extension above. These form the same unique normal forms for the kernel, even if the kernel is noncommutative. If their ordered list is t_1,...,t_l, then
```
nu(T,H) = product_(r=1)^l (1+t_r+...+t_r^(p-1))
        = product_(r=1)^l (t_r-1)^(p-1).                   (2)
```
The first equality uses uniqueness of ordered products, not commutation; the second is the polynomial identity in F_p. In the abelian elementary case this is ordinary truncated polynomial multiplication: k[G_W]=k[x_1,...,x_m]/(x_i^p). Formula (2) also puts the norm in the (p-1)l-th power of the augmentation ideal.

Compute all seed vectors from (2) using only subspaces of F, their restriction matrices, and chart generators. Maintain a row-echelon basis of their joint span, and for each newly independent vector insert all its products by each ambient generator minus 1, acting through its restriction on *every* summand simultaneously. Once the queue empties the space is stable under every generator and hence P, since the finite generator group includes its inverses as positive powers. Conversely every inserted vector belongs to the P-span. Termination follows since each insertion raises the dimension by one, at most N=sum_W |G_W|. This proves an exact finite algorithm for all powers a and every classical family, including anisotropic cases. It requires no full adjacency/Gram matrix or enumeration of all literal chart vertices, but coefficient dimension may itself be N: no polynomial-time bound in D or q, no uniform prime-only factorization for the lower ranks, and no closed scalar formula for all small blocks is claimed.

If r_a is the resulting rank, the exact number of Jordan blocks of size a>=1 is r_(a-1)-2r_a+r_(a+1), with r_0=N and r_a=0 for a>=2D+1. Thus the algorithm determines the entire defining-characteristic Jordan type. It supplements rather than supersedes the closed high-rank formulas; the original problem P7.13 concerns characteristic-zero multiplicities.

## 4. Independent adjacency interface formula

A useful reduction even outside the chart setting is as follows. Write R_i:V_i->V_(i+1), L_i=R_i^T, and set a_i=rank R_i; maps and a_i outside the layer range are zero. On each V_i put S_i=im R_(i-1), T_i=im R_i^T, I_i=S_i intersect T_i, c_i=dim I_i. For x in I_i and y in I_(i+1), define
```
beta_i(x,y)=<u,y>=<x,v>, where R_i^T u=x, R_i v=y.
```
The values are equal and independent of lifts by orthogonality. Let C be the map from the direct sum of I_j for odd j to the dual of the direct sum of I_i for even i, with components beta_i(x,z_(i+1))-beta_(i-1)(z_(i-1),x). Then
```
rank A = 2(sum_i a_i - sum_i c_i + rank C).                 (3)
```
To prove this, use the even-to-odd block of A. The pair-output space from even i is U_i=im(v -> (R_i v,R_(i-1)^T v)) in S_(i+1) direct_sum T_(i-1). Its dimension is a_i+a_(i-1)-c_i by transposing the pair map. Its annihilator in the dual of those two image spaces consists exactly of the linear relations arising from x in I_i: choose u,v with R_i^T u=x=R_(i-1)v, and pair the two outputs against (u,-v). This description is injective and has dimension c_i, so exhausts the annihilator. Assemble the pair spaces by adding their outputs in each odd layer. Cancellation requires outputs there of the form z_j and -z_j for z_j in I_j, and at source i membership of (z_(i+1),-z_(i-1)) in U_i gives the displayed interface constraints with a **plus** between the two beta terms. Replacing z_j by alternating signs along the chain of odd layers gives the minus convention in C, with identical rank (also in characteristic two). Thus assembly kernel dimension is sum_(odd j)c_j-rank C. Subtract from sum_(even i)dim U_i. The other parity block is the transpose, proving (3). Neither LR=0 nor any false general nesting of incoming/outgoing spaces is used here. Interface dimensions can be much smaller than the full chart count.

For example, literal binary symplectic D=4 gives a=(1,25,180,394), c=(0,11,77), C rank 0, hence rank A=1024. Odd symplectic q=3,D=3 gives a=(1,32,194), c=(1,20), C rank 1, hence rank A=414. So even ignoring this residual coupling is not generally valid. These are exact finite illustrations, not assumptions in the proof.

## 5. Reproduction and limits

[Coefficient implementation](../sims/group_coeff74.py) uses the binary symplectic specialization, with no chart enumeration in coefficient_rank. Bitmask monomials, nullspace bases of restriction maps, norm products (2) and coupled multiplication by ambient generators implement the proof. A separate literal chart adjacency and repeated powers give independent checks for every a through 2D+1 at D=1,2,3,4. PASS; the rank sequences are:
```
D=1: 3, 2, 1, 0
D=2: 15, 8, 3, 2, 1, 0
D=3: 135, 64, 17, 4, 3, 2, 1, 0
D=4: 2295, 1024, 235, 34, 5, 4, 3, 2, 1, 0
```
For D=4 only 67 projection seeds are required (2295 total chart vertices); their span at a=2 starts at 53, and coupled closure gives 235. This demonstrates that the coefficient closure is not merely counting nonzero columns or summing block ranks.

The observed rank A=2^(D(D+1)/2) in binary symplectic ranks 1--4 is **false** at D=5. The separate [exact C++ parity-block checker](../sims/binary_rank5_agent74.cpp) constructs restrictions directly in reduced row echelon coordinates, generates a 42750 by 32985 binary incidence block with 1565190 edges, and uses bit-packed elimination. Its rank is 16332, so rank A=32664, whereas the top layer has size 32768. Run g++ -O3 -std=c++17 binary_rank5_agent74.cpp -o rank5; ./rank5 5. This is a finite counterexample to the empirical pattern, not a counterexample to an asserted source conjecture.

The all-family coefficient theorem is analytic; the executable tests currently cover the binary symplectic specialization. Independent review and external priority remain pending. A bounded search for dual-polar defining-characteristic full-bipartite ranks returned ordinary dual-polar character decompositions (Bernard--Crampe--Vinet, Discrete Math. 2022 and related 2025 work) and real incidence-rank literature, not this coupled modular group-algebra construction. Those characteristic-zero decompositions are not valid by dividing by group orders in F_p. No exhaustive novelty claim, no new verified-original count. Next frontier: nonabelian coefficient implementation and closed lower-block ranks via augmentation filtration or exact interface ranks.
