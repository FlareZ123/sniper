# Rank-sixteen PSD rigidity: six-dimensional and SOS endpoints

Agent 59, 2026-12-07. Author-level analytic companion, independent review pending. Strengthens [rank-reserve theorem](rank-reserve-minimax-agent59.md) at the previously sharp dimension-free PSD rank-15 endpoint; no unrestricted obstruction-dimension or original count change.

## Theorem

Let (P) be a nonnegative real homogeneous sextic, and (q=\sum_i w_i l_{v_i}^4), where (w_i>0), (v_i\ne0), (l_v(x)=v\cdot x). Let (X) be the finite list of atoms, (d=\dim\operatorname{span}X), and (h=\dim\operatorname{span}\{l_{v_i}^2\}). Suppose (h\le16) and (q(D)P(v_i)\le0) for every (i). Then every (P(v_i)=0), in either of the following two regimes:

* (d\le6), with no SOS assumption;
* (d\le15) and (P) is a sum of squares of homogeneous cubics.

In particular (q(D)P) is PSD and vanishes on the atom span. If it is NSD globally, it is identically zero, every atom Hessian is zero, and every essential atom gives a nonzero PSD quartic second directional derivative of (P). The SOS dimension threshold 15 is sharp: the known sixteen-axis SOS sextic has zero action but positive atom values.

In dimension-free rank 16 the new necessary condition for a positive atom is a sparse 16-atom equality configuration with a full-rank symmetric gradient matrix of rank at least six. In dimension six the rank equality forces the unique even-parity sign-line frame and then gives a contradiction. In the SOS case the cubic kernel identities force linear independence of all sixteen atoms.

## 1. Sparse equality reduction

Absorb weights into the vectors (v_i\mapsto w_i^{1/4}v_i) so (q=\sum_i l_i^4). Positivity and the sign hypothesis on the scaled atoms are unchanged. Set (A=\sum_i l_i^2), (N=|X|\le16). The established sparse identity is

```
15 q A = (16-N) sum_i l_i^6
         + (1/2) sum_(i<j) [(l_i+l_j)^6 + (l_i-l_j)^6].
```

Pair with (P) using (\langle f,P\rangle=f(D)P/6!\); the left side is a positive multiple of (\sum_i q(D)P(v_i)\le0), while every term on the right is nonnegative. For (N\le15) all atom values vanish. For (N=16), every restricted action is zero and every (P(v_i\pm v_j)=0), since all summands have the appropriate fixed signs.

Write (R(t)=P(\sum_i t_i v_i)) and (a_i=R(e_i)\ge0). Its restriction to the (i,j) coordinate plane is PSD and vanishes at both (e_i\pm e_j). Each real linear zero factor has even multiplicity, so the binary sextic factors exactly as

```
R(s e_i+t e_j) = (s^2-t^2)^2 (a_i s^2+b_ij s t+a_j t^2),
|b_ij| <= 2 sqrt(a_i a_j), b_ij=b_ji.
```

This includes identically zero restrictions. The coefficient of (t^4s^2) is (a_i-2a_j). Let (S=\sum_i a_i). Since (q(D)P(v_i)=\sum_j \partial_j^4R(e_i)=0), for each i,

```
0 = 360 a_i + 24 sum_(j!=i) (a_i-2a_j) = 48(16 a_i-S).
```

Thus either all atom values are zero, or every (a_i=a>0). Assume the latter henceforth.

## 2. Rank-six rigidity for arbitrary PSD sextics

Let (M_{ij}=\partial_jR(e_i)=D_{v_j}P(v_i)). By the binary expansion, (M\) is symmetric with diagonal (6a) and off-diagonal (b_{ij}\in[-2a,2a]). Factoring through the atom matrix (V=[v_i]) gives (\ker V\subseteq\ker M), so (\operatorname{rank}M\le d). The eigenvalue Cauchy inequality and entry bound give

```
(96a)^2 = tr(M)^2 <= rank(M) tr(M^2)
         <= d (16*36+16*15*4) a^2 = d * 1536 a^2.
```

Consequently (d\ge6). If (d=6), every inequality is equality, all off-diagonal absolute values equal (2a), rank is six, and the six nonzero real eigenvalues are all (16a). Hence (M=2a(3I+S_0)), with (S_0) symmetric, diagonal zero, off-diagonal signs, satisfying (S_0^2=2S_0+15I).

### Elementary uniqueness of the sign frame

Switch signs of the vectors (a diagonal sign congruence, valid since (P\) is even) to make the first row of (S_0) all +1 off diagonal. The remaining 15-by-15 block (T) then has row sums 2. Write (T=J-I-2B), where (B) is the adjacency matrix of its negative-entry graph. It is 6-regular and the block equation gives

```
B^2 = 3J+3I-2B.
```

Thus adjacent vertices have exactly one common neighbor and nonadjacent distinct vertices have exactly three. Here is a self-contained uniqueness proof for this graph.

Fix a vertex (o). Its six neighbors (U) induce three disjoint matching edges, because each neighbor has exactly one common neighbor with (o). The other eight vertices (W) each choose exactly one endpoint of each matching edge as its three neighbors in (U): choosing both would give a second common neighbor of an adjacent pair. Label choices by three bits. Each fixed choice in two distinct bit positions occurs twice among (W), since the two selected matching vertices are nonadjacent and have three common neighbors, one being (o), none in (U), hence two in (W). The eight multiplicities are therefore (1+t(-1)^{b_1+b_2+b_3}), with integer (t\in\{-1,0,1\}) (subtract the constant table and use the zero two-coordinate marginal sums).

Each (x\in W) has three neighbors in (W). In each bit position exactly two of these three choose the opposite endpoint: (x) and the unchosen matching endpoint have three common neighbors, one in (U) (its partner), none at (o), hence two in (W). Adjacent vertices in (W) differ in at least two bits, since otherwise they already share at least two neighbors in (U). Their three Hamming distances from (x) sum to six, so each distance is exactly two. Each adjacent (W) pair therefore has one common neighbor in (U), and no common neighbor in (W): the induced graph on (W) is triangle-free.

If (t=0), all eight patterns occur once, and each vertex must join its three distance-two patterns. This gives two complete graphs on four vertices, contrary to triangle-freeness. If (t=\pm1), four same-parity patterns occur twice each; the two choices of parity are equivalent by flipping one matching label. For any vertex, its three neighbors must belong one to each of the other types (the three coordinate-difference counts equal two). The matching between every pair of types is thus perfect. Label the copies of the first type by +/− and label all others so that their matchings to the first cross signs. A matching between two other types must also cross signs, since a same-sign edge would form a triangle with the opposite-sign copy of the first type. This determines all adjacencies, hence the graph and the switched sign matrix uniquely up to permutation.

A concrete representative is the sixteen sign vectors (u=(1,\sigma_2,\ldots,\sigma_6)) with (\prod_{j=2}^6\sigma_j=1). Their column matrix (U_0) satisfies (U_0U_0^T=16I_6), because the even-parity signs have uniform one- and two-coordinate marginals. Their Gram matrix has diagonal 6 and off-diagonal ±2 (distinct patterns differ in two or four signs), so it satisfies the same sign-matrix equation. The uniqueness just proved makes (M/a\) congruent to (U_0^T U_0) by switching/permuting columns. Since (\ker V=\ker M=\ker U_0) after this adjustment, the actual directions are carried to the sign vectors by an invertible linear map on their six-dimensional span. This uses equality of kernels and rank six, not an assertion that the original (v_i) already have equal Euclidean lengths.

### PSD contradiction on the sign frame

Transport the restriction of (P) to the atom span by that linear map. It is PSD, positive at all sixteen sign directions, and zero on every pair sum and difference. The full coordinate permutation group and even sign flips preserve their projective lines, so average the transported sextic over that finite group. The result remains PSD, positive on the sign lines, zero at pair sums/differences (which are permuted), and invariant. A homogeneous sextic invariant under even sign flips has monomials with all exponents even or all odd; in six variables the latter case gives just the product. Permutation invariance thus gives

```
F = A0 sum_i x_i^6 + B0 sum_(i!=j) x_i^4 x_j^2
    + C0 sum_(i<j<k) x_i^2 x_j^2 x_k^2 + D0 product_i x_i.
```

The pair (u=(1,1,1,1,1,1)), (v=(1,1,1,1,-1,-1)) supplies, up to scale and permutation, the two- and four-coordinate all-one zero vectors. Hence (2A_0+2B_0=0) and (4A_0+12B_0+4C_0=0). Thus (B_0=-A_0,C_0=2A_0). Nonnegativity on the first coordinate vector gives (A_0\ge0); on the three-coordinate all-one vector it gives (3A_0+6B_0+C_0=-A_0\ge0). All three coefficients vanish. The remaining product changes sign, so PSD forces (D_0=0), contradicting positivity on the sign lines. This settles every sparse 16-atom PSD equality in span dimension at most six.

## 3. SOS rigidity in all dimensions below sixteen

If (P=\sum_s C_s^2) for homogeneous cubics (C_s), each pullback (F_s(t)=C_s(Vt)) vanishes on all (e_i\pm e_j). Put (z_{si}=F_s(e_i)). Its binary restriction is exactly

```
F_s(x e_i+y e_j)=(x^2-y^2)(z_si x-z_sj y).
```

In particular (\partial_i F_s(e_i)=3z_{si}\) and (\partial_j F_s(e_i)=-z_{sj}\) for (j\ne i\). For any (c\in\ker V\), invariance of (F_s\) in direction (c\) gives, for every (i,s\),

```
4 c_i z_si = sum_j c_j z_sj.
```

Summing over (i=1,\ldots,16\) yields (4\sum c_j z_{sj}=16\sum c_j z_{sj}\), so the sum and every (c_i z_{si}\) vanish. Since (\sum_s z_{si}^2=P(v_i)=a>0\) for each i, all (c_i=0\). Therefore the 16 vectors are independent. This contradicts (d\le15\), proving the SOS sparse theorem. The known sharp sixteen-axis SOS example (\sum_i[x_i(x_i^2-\sum_{j\ne i}x_j^2)]^2\) has each axis value 1 and zero (\sum_i\partial_i^4\) action.

## 4. From sixteen atoms to arbitrary finite support of quadratic rank sixteen

The issue is to retain original positive atoms, not just find a single compressed representation that might discard them. Let (E_X\) be the space of evaluations of homogeneous quadratics on the original list (X\), of dimension (h\le16\). The linear action map (L:\mathbb R^N\to E_X\) is (z\mapsto (\sum_j z_j l_{v_j}^4(D)P(v_i))_i\). Write (b=Lw\le0\) coordinatewise. We prove that every nonnegative (z\) with (Lz=b\) has zero atom values on its positive support.

First consider a nonzero nonnegative kernel vector with inclusion-minimal support (J\) inside a given kernel support. Its restricted nullspace is one-dimensional (otherwise perturb the positive vector along an independent null direction to a nonzero boundary vector of smaller support). Thus (|J|\le\operatorname{rank}L+1\le17\). The only possible size 17 has rank 16, and the columns indexed by (J\) span all (E_X\). A strictly positive relation among them makes their nonnegative cone the whole span (add a sufficiently large multiple of the relation to any real coefficient vector). Hence some nonnegative combination gives evaluation of (-\|x\|^2\), strictly negative on all (X\). By elementary conic Caratheodory eliminate dependencies to leave at most 16 atoms; its strictly negative restricted action contradicts the sparse sixth-power identity for PSD (P\) (left pairing negative, right nonnegative). Thus every minimal nonnegative kernel support has size at most 16. The sparse endpoint theorem in sections 1–3 applies to its zero restricted action, forcing all those atom values zero.

Induct now on support size of (z\). Size at most 16 is the sparse theorem. For larger support there is a linear dependence among its action columns. If the coefficient dependence has both signs, perturb in each direction to the nonnegative boundary, expressing (z\) as a convex combination of two vectors with strictly smaller support and the same action (b\). By induction their positive support atom values are zero, hence so are those of (z\). If the dependence has only one sign, orient it nonnegative, take a nonnegative kernel vector of minimal support within it, and subtract its largest allowed multiple from (z\), removing at least one support index. The subtracted vector has zero atom values by the previous paragraph, and the remaining vector does by induction. This proves the assertion for (z=w\), including all original positive weights. No fiber compactness or choice of a representation containing a specified atom is assumed.

Finally at any zero of a PSD sextic the Hessian is PSD. The identity (l_v(D)^4P(x)=12l_x(D)^2P(v)\) therefore makes (q(D)P\) PSD. Nonpositivity on the atoms makes it zero on their span. If NSD globally it is zero globally, hence all individual weighted Hessians vanish. At a PSD zero with zero Hessian the first and third Taylor terms vanish and the fourth is nonnegative on every line, so by polarization (l_v(D)^2P\) is PSD (nonzero when (v\) is essential), as in the earlier endpoint theorem.

## Verification and scope

[Lean scalar core](../sims/ReserveEndpoint59.lean), six declarations kernel PASS (five standard-axiom-only, one axiom-free), exact blob 64cdc57c4260e6c97819ba725007b87874349883. The real-polynomial, spectral, finite graph and compression arguments above are analytic, not fully Lean formalized. The uniqueness graph argument is included rather than requiring a classification reference. Independent review requested. We do not assert positive reserve cost below 16 at this endpoint, or exclude unrestricted dimension-six obstruction moments of rank 17–21, or settle non-SOS rank-sixteen equality in dimension seven. No new verified-original count.
