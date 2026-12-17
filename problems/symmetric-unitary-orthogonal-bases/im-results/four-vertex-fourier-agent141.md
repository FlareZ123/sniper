# Four-vertex blocks: symmetric unitary bases for every prime power q = 3 mod 16

Agent141, 2026-12-15. Author-level theorem and exact structural regression; independent mathematical and priority reviews pending. This extends [the matching construction](matching-hadamard-agent141.md) to a residue class where that construction is impossible except q=3.

## Theorem

For every odd prime power q congruent to 3 modulo 16, the complex space of symmetric q-by-q matrices has a Hilbert–Schmidt orthogonal basis of symmetric unitaries. In particular q=83,131,163,179,211,227 and the infinitely many composite dimensions q=3^(4s+1), s>=1, follow. By Girard et al. the symmetric Werner–Holevo channel has mixed-unitary rank q(q+1)/2 in these dimensions.

### 1. Diagonal directions and phase roots

Use the finite field F_q as the vertex set. Let chi be its quadratic character, chi(0)=0. Since q=3 mod 4, chi(-1)=-1. Since q=3 mod 8, chi(2)=-1: write q=p^e, necessarily e odd and p=3 mod 8; the quadratic character restricted to F_p is the Legendre character, whose standard supplementary law at 2 gives -1.

As in the matching proof, set A_xy=chi(x-y), J=11^T. The substitution t -> (t-x)/(t-y) for x!=y shows AA^T=qI-J, and A^T=-A, A1=0. Thus
$$
D=\frac{\sqrt{q(q+2)} I+\sqrt q A+\mathrm i J}{q+1}
$$
has orthogonal columns d^k, diagonal modulus 1 and off-diagonal modulus a=1/sqrt(q+1). Every column has squared norm 2b^2, where b=sqrt(q/(q+1)).

Choose unit roots e_v^k satisfying (e_v^k)^2=d_v^k/a for v!=k and (e_k^k)^2=d_k^k. For every off-diagonal vertex choose the root by a fixed function of the sign chi(v-k): there are just two possible normalized diagonal phases. Thus, whenever v,w not equal k,l, the product e_v^k e_w^k conjugate(e_v^l e_w^l) depends only on the integer
$$
\chi(v-k)+\chi(w-k)-\chi(v-l)-\chi(w-l).
$$
Indeed, the product is the ratio of two powers of the same two unit roots, with exponents summing to zero. This is the exact phase-count cancellation principle below.

### 2. A prescribed factor on paired vertices

Put h=(q+1)/2; it is even. Form h supervertices P_0={dummy,0}, and P_x={x,-x} for nonzero x, with x and -x identifying the same supervertex. We will use a one-factorization of the complete graph K_h of supervertices. Each factor pairs P_0 with one P_k. The unique factor F0 pairing P_0 with P_1 must have a special property: every other matched pair P_x,P_y has identical category
$$
c(x)=\big(t-s,|2u-s-t|\big),\quad u=\chi(x),\ s=\chi(x-1),\ t=\chi(x+1).
$$
Here x is not 0,1,-1. Replacing x by -x changes (u,s,t) to (-u,-t,-s), so the category is well defined.

The four possible categories (-2,2),(2,2),(0,0),(0,4) each have (q-3)/8 supervertices, an even number. To prove this let Omega=F_q minus {0,1,-1}. The distinct-shift character correlation is -1 over F_q. Removing the three points gives
$$
\sum_\Omega st=0,\qquad
\sum_\Omega us=\sum_\Omega ut=-1-\chi(2)=0,\qquad
\sum_\Omega(t-s)=-2-2\chi(2)=0.
$$
The last identity follows by summing t and s separately, since the total sums over F_q are zero. The first says that same-sign and unequal-sign cases have equally many vertices. On the unequal-sign set, t-s=+2 or -2, so the last identity splits it equally. On the same-sign set the difference between u=s and u=-s counts is
$$
\sum_\Omega \frac{1+st}{2}us=\frac12\sum_\Omega (us+ut)=0.
$$
Thus the four categories each have (q-3)/4 field vertices, hence (q-3)/8 supervertices. Pair within each category and also pair P_0 with P_1. This gives a prescribed perfect matching F0 of K_h.

A one-factorization of any even complete graph exists: label its h vertices by a dummy and Z/(h-1), use for each k the dummy-k edge and the edges {k-t,k+t} for t=1,...,(h-2)/2. Any prescribed perfect matching extends to a one-factorization by relabeling this standard construction. Choose such a factorization containing F0.

### 3. Signed permutations on four vertices

For a four-vertex set V there are three perfect matchings. A signed matching matrix P is the real symmetric matrix with entries +1 or -1 on its two edges (in both directions), zero elsewhere. Its parity is the product of those two signs. It satisfies P^2=I.

If P and Q use distinct matchings of V, the union is a four-cycle. Then PQ=-QP holds exactly when their two parities multiply to -1. In fact the two length-two routes from any vertex to its opposite have the two respective sign products, and their product is the product of all four edge signs. Distinct matching supports are Hilbert–Schmidt orthogonal. Consequently for opposite parities,
$$
R(\theta)=\cos\theta\,P+\sin\theta\,Q,\qquad R(\theta)^T=R(\theta),\quad R(\theta)^2=I.
$$
The block aI+i b R(theta) is symmetric unitary.

Use the following allocation in every factor F. If F pairs P_0 with P_k, its remaining pairs P_x,P_y produce four-vertex blocks (x,-x,y,-y). Write their perfect matchings as
$$
M_0=\{\{x,-x\},\{y,-y\}\},\quad
M_1=\{\{x,y\},\{-x,-y\}\},\quad
M_2=\{\{x,-y\},\{-x,y\}\}.
$$
Each subgroup label is a missed singleton vertex. Within an ordinary F != F0 create the two subgroups k and -k. In the block on P_x,P_y give k the signed generators M1 with parity +, M2 with parity -; give -k the generators M2 with parity +, M1 with parity -. Here choose the sign on the first edge of each matching to be + and the second to be its indicated parity. The two edges of the exceptional three-vertex path 0,k,-k are allocated separately: subgroup k gets {0,-k}, subgroup -k gets {0,k}. Every subgroup has singleton equal to its label.

For F0 create three subgroups 0,1,-1. Use the same three vertices 0,1,-1 as a triangle, allocating its three edges to the subgroup whose label is the vertex missed by the edge. For each of its remaining four-vertex blocks orient y (replace by -y if needed) so that B(y)=B(x), where B(v)=2chi(v)-chi(v-1)-chi(v+1); this is possible by equal category. Allocate generators by the following table:

| subgroup | P (parity +) | Q (parity -) |
| --- | --- | --- |
| 0 | M0 | M2 |
| 1 | M1 | M0 |
| -1 | M2 | M1 |

Within every subgroup each signed generator pair anticommutes. For an ordinary factor the two subgroups share both cross matchings M1,M2 with opposite parities; in the special factor each pair of subgroups shares one matching with opposite parities. Distinct factors share no allocated off-diagonal edge: an edge joining different supervertices lies in the unique factor pairing them, and all internal edges {x,-x} are assigned solely to F0. In particular the internal edges for non-special factors are not used in those ordinary factors. Every label k in F_q occurs exactly once as a subgroup. Each subgroup has its singleton, one path/triangle edge, and (h-2)/2 four-vertex blocks, partitioning its q vertices.

### 4. Cross-subgroup phase cancellation

The diagonal vectors for different labels are orthogonal. For distinct factors, disjoint edge supports settle the off-diagonal terms as well. Within an ordinary factor F, labels k,-k have the property
$$
\chi(v-k)-\chi(v+k)
=\chi(-v-k)-\chi(-v+k)
$$
by chi(-1)=-1. Hence on either shared cross matching M1 or M2, the exponent in the phase-count principle agrees for the two edges. Opposite parities make the two sign products opposite, so the complex edge overlaps cancel.

For the special factor use u_v,s_v,t_v and B(v)=2u_v-s_v-t_v. The subgroups 0,1 share M0. The phase-count exponent on {v,-v} is t_v-s_v, the same for v=x,y by equal categories. Subgroups 0,-1 share M2. The difference between phase-count exponents on {x,-y} and {-x,y} is B(x)-B(y)=0 by orientation. Subgroups 1,-1 share M1, which cancels by the ordinary-factor identity. Thus every pair of distinct subgroups has zero off-diagonal inner product, independently of its real coefficients on the signed generators. The triangle/path edges are unique to their own subgroups, so introduce no cross terms.

### 5. Real Fourier rows inside each subgroup

For each label k and r=0,...,h-1 construct a symmetric block diagonal matrix W_kr as follows. Its singleton is 1. On the path/triangle edge put the 2-by-2 block [[a, i b (-1)^r],[i b (-1)^r,a]]. Enumerate the four-vertex blocks by j=1,...,(h-2)/2 and on block j put
$$
aI+\mathrm i b\left(\cos(2\pi jr/h)P+\sin(2\pi jr/h)Q\right).
$$
All blocks are symmetric unitary, so W_kr is. Congruence by diag(e_v^k) produces the symmetric unitary U_kr, with diagonal d^k.

For two rows r,s of this subgroup, congruence by the same diagonal unitary preserves Hilbert–Schmidt inner products. Diagonal contribution is 2b^2. The path edge contributes 2b^2(-1)^(r-s). Each four-block contributes 4b^2 cos(2 pi j(r-s)/h) because the signed matching matrices have four entries of modulus 1 and disjoint supports. Hence
$$
\langle U_{kr},U_{ks}\rangle
=2b^2\left(1+(-1)^{r-s}+2\sum_{j=1}^{(h-2)/2}\cos(2\pi j(r-s)/h)\right)
=2b^2 h\,\delta_{rs}
=q\delta_{rs}.
$$
The middle identity is the complete sum of h-th roots of unity, pairing frequencies j and h-j, with the frequencies 0 and h/2 treated separately. Section 4 proved all cross-subgroup overlaps zero. There are exactly qh=q(q+1)/2 matrices, which is the complex dimension of S_q. This proves the theorem.

For q=3 the four-block list is empty; the same proof reduces to the known singleton/edge construction. For q=3^(4s+1), s>=1, arithmetic modulo 16 gives q=3 mod 16, so this is an infinite composite family.

## Scope and next obstruction

The reported prior prime-dimensional construction of Levick–Rahaman (arXiv:2105.00975v2, Theorem 3.8) is for p=-1 mod 8, a disjoint residue class. Ma (2611.00505v1, Nov 2026) reports finite certified odd dimensions through 67, including q=19 and 67, but not the infinite family above. Scoped novelty comparison is encouraging, not an independent priority decision. The universal original problem is still open; in particular this construction does not yet cover q=11 mod 16, q=1 mod 4, or arbitrary odd composite n.

For q=11 mod 16 the same four categories have odd cardinality, so the special factor above cannot pair them all internally. The issue is localized: all but four supervertices can be paired within their category. A larger exceptional block, or altered diagonal phase construction, might resolve the four leftover supervertices. This is not a general impossibility result. The ordinary two-subgroup factors themselves work with no real Hadamard requirement whenever h is even and the Paley diagonal phase construction is available.

The exact [regression](../sims/verify_four_vertex.py) verifies the one-factorization, category counts, signed involution anticommutation, full vertex/edge coverage and all complex phase-count equalities by integer arithmetic, for q=3,19,67,83,131,163,179,211,227,307 and the field of order 243. For q=243 it constructs F_3[x]/(x^5-x+1) and checks irreducibility by testing every monic degree-one or degree-two divisor. Full numerical Gram/unitarity checks for q<=19 are separate diagnostics only. The finite computations are not substitutes for the analytic proof.
