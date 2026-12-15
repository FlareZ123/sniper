# A132: signed gain pencil and quadratic-primary elimination

**Author-level mathematical theorem and exact counting refinement, 2026-12-14.** This is a new route toward the finite sharp directional-asymmetry companion (issue #5358). It does not change the original verified conjecture count. The current finite frontier remains 46 per factor sharp, 45 strict until a complete smaller-order union certificate succeeds.

## 1. Spectral pencil of the signed order

Use A43's alternating order b1,a1,...,bn,an, and its congruence by diag(I,F^{-1}), with F the lower triangular all-ones matrix. Let Delta be the fixed reverse perturbation, J the symplectic matrix, T=J Delta, W=im T, and E projection to the second coordinate plane. Define h(u,y)=Omega(u,x+Ey) for Tx=y. Thus h+h^T=Omega|W.

For any extension field of characteristic two and lambda not 0 or 1,
the kernel of h+lambda Omega on W is isomorphic to the kernel of
I+T(E+lambda I) on the full space. Indeed a vector y in the first
kernel has a lift x with Tx=y and x+(E+lambda I)y in W^perp=ker T;
adjusting x by this vector proves y=T(E+lambda I)y. The converse is
immediate. Since E+lambda I is invertible, put x=lambda/(1+lambda).
Changing variables and undoing the congruence gives the pencil

    M_x = [[P, G+x F], [G^T+x^{-1} F^T, Q]],

where G is the reverse Ferrers cross matrix in the original coordinates,
and P,Q are the within-color inversion matrices plus their arbitrary
diagonals. This also defines M_x at x=1, where M_1 is exactly the original
symmetric perturbation D.

Let i range over the alternating order, c_i=x on a-vertices and c_i=1
on b-vertices. Write U_0 and U_pi for the strict upper precedence
matrices of the base and target order. Then

    M_x = U_pi + diag(c) U_0 diag(c)^{-1} + diag(delta) + C_x,

where C_x is zero on same-color pairs, x on (a,b), and 1 on (b,a).
For a kernel vector v let A=sum_a v_i, B=sum_b v_i. Denote the before
and after prefixes of v_i/c_i in base order by p_i^-,p_i^+, and of
v_i in target order by q_i^-,q_i^+. The row equations become

    q_i^+ + c_i p_i^+ + delta_i v_i = k_i,
    k_a=B, k_b=A/x.

This follows by replacing upper sums by total plus after-prefix and
using the cross constants. Since v_i=q_i^-+q_i^+=c_i(p_i^-+p_i^+),
the target endpoints satisfy q_i^s=c_i p_i^{s xor delta_i}+k_i.

Form the two perfect matchings on the 2N signed endpoints, N=2n.
The base matching joins after i to before its cyclic successor;
the target matching joins the corresponding switched endpoints.
Mark the base wrap and the target wrap. Their union is a disjoint
union of alternating cycles, including double edges. Let l be its
number of components, and q the number of components containing
at least one mark (q=1 or 2). Orient each alternating component.
For every directed target edge from endpoint at i to endpoint at j,
assign exponent 1_{i in a}-1_{j in a}; sum these to obtain e_C.
Changing orientation only changes the sign.

**Exact zero-total gain theorem.** For x nonzero and x not 1, the
kernel of M_x intersected with A=B=0 has dimension

    b_x = #{unmarked components C : x^{e_C}=1}.

Indeed zero totals imply p and q have equal cyclic wrap endpoints,
and k_i=0. The base matching imposes equality and the target
matching imposes c_i p_i=c_j p_j. A component has one scalar degree
of freedom iff its gain around the cycle is 1, and otherwise only
the zero assignment. Both marked components have their start
value zero. Conversely such endpoint assignments reconstruct v
uniquely from p_i^-+p_i^+, with base start zero. They give valid
target prefixes, also with start zero. The reconstructed weighted
and ordinary totals are zero; since x not 1 these two equations
imply A=B=0. The row equations follow. In particular

    b_x <= nullity(M_x) <= b_x+2.                         (1)

At x=1 the homogeneous endpoint assignments have dimension l-q.
They reconstruct v with A+B=0; imposing A=0 costs at most one more
dimension, and then gives actual vectors in ker M_1. The endpoint
to v map is still injective. Consequently, with d=rank Delta,

    N-d >= l-q-1.                                        (2)

The x=1 argument needs this extra total condition; one cannot use
the exact x!=1 formula at the singular specialization.

Take xi a root of t^2+t+1 in F4. Then x=xi/(1+xi) has order three.
The number k of F4 null vectors in the sense of dimension of the
kernel of h+xi Omega is at most b_x+2. In particular if u of the
unmarked components have e_C not divisible by 3,

    k <= l-q-u+2 <= (N-d)+3-u.                           (3)

The last inequality does not need the marked rank classification or
a matching census.

## 2. Simultaneous binary and Hermitian extension lemma

Let h be any binary square matrix of size d, with polar matrix
Omega=h+h^T, binary nullity a and F4 Hermitian pencil nullity k at xi.
For any prescribed new polar column v, there is a binary border

    h' = [[h, u], [u^T+v^T, epsilon]]

such that

    k'=max(0,k-1),   max(0,a-1) <= a' <= max(1,a).        (4)

Here the Hermitian matrix P=h+xi Omega satisfies conjugate(P)^T=P.
Its new column is w=u+xi v, its row w*, its diagonal epsilon in F2.
If k>0, a choice w outside im(P) increases Hermitian rank by two,
so k'=k-1 independently of epsilon. Such a binary u exists since
the binary vectors span the extension space. If also a>0, choose
a nonzero f in ker h^T and restrict to the affine hyperplane f^T u=1.
This hyperplane cannot be entirely bad: if every w on it lay in
im(P), all z in ker P would annihilate its direction ker f. Thus
ker P would be spanned over F4 by the binary vector f (and k=1).
Then f^T w=1+xi f^T v is never zero, a contradiction. Our choice
also increases binary rank by at least one, so a'<=a. If a=0,
choose epsilon for invertibility of the binary Schur complement.

If k=0, the Hermitian Schur scalar before adding epsilon belongs
to F2; choose epsilon to make it nonzero. For a>0 choose u outside
im h, ensuring a'<=a. For a=0 allow a'<=1. Rank grows by at most
two and gives the lower inequality in (4).

Apply the lemma successively when extending W to the full binary
symplectic space V, always prescribing the ambient polar form.
For c=N-d, the resulting full bilinear form htilde satisfies

    max(0,a-c) <= nullity(htilde) <= max(1,a),
    dim_F4 ker(htilde+xi Omega)=max(0,k-c) <= max(0,3-u).  (5)

In particular **every signed-order perturbation admits an extension
whose nontrivial quadratic eigenspace has dimension at most three**.
The extension is chosen separately for each fixed perturbation,
independently of the random graph Lagrangian K. For a bad K in
A43's rank identity, rank(htilde|K)<=c+g-1, since at most n-t rows
and columns are added to the restriction on U=K cap W. Thus (5)
can be used directly in an all-Lagrangian rank-restriction upper
bound. No assumption of exact preservation of binary nullity is
made.

## 3. Invariant Lagrangians with controlled quadratic primary

Let V now be nondegenerate of dimension 2m. Write h(v,w)=Omega(v,Hw);
H^*=I+H. Let a=dim ker H=dim ker(H+I), k=dim_F4 ker(H+xi I).
Primary spaces pair only for irreducibles f(t), f(t+1): this follows
from the adjoint identity and Bezout for coprime polynomials.
Invariant subspaces split by the primary projectors. For a nonself
pair the two primary spaces are perfectly paired and isotropic, and
an invariant Lagrangian is U plus its annihilator in the other.
For a self-paired irreducible of degree e, e is even, and on its
primary module choose the semisimple part by a sufficiently large
Frobenius power of H (power exponent divisible by e). Its field
action is F_{2^e}; adjoint acts by the involution of this field.
The symplectic pairing is the trace of a nondegenerate Hermitian
pairing, as follows by nondegeneracy of the field trace and the
adjoint identity. An invariant binary Lagrangian in this primary
is a maximal Hermitian isotropic subspace. The nilpotent part N
of H is self-adjoint for that Hermitian pairing (subtract the
semisimple part, whose adjoint is itself plus I).

The zero/one pair has half-dimension b0 and a Jordan chains over F2.
For Jordan column sequence lambda=(lambda_1,...,lambda_L), write
Z_lambda(i) for the number of invariant subspaces meeting ker N in
dimension i. The exact recurrence is

    Z_empty(0)=1,
    Z_lambda(i)=sum_j Z_tail(j) [lambda_1-j choose i-j]_q
                         q^{j(lambda_1-i)}.

Indeed choose the image N U, whose intersection with ker N has
dimension j, choose U cap ker N containing that intersection,
and choose the lift sections. The section must agree on N(NU);
the remaining j coordinates have q^{lambda_1-i} choices each.
This is A117's primary count, restated to fix conventions. Maximize
sum_i Z_lambda(i) over all partitions of b0 with first column a.

For the quadratic self-paired factor t^2+t+1, the primary space has
F4 dimension b2, even if a Lagrangian exists, with k Jordan chains.
The following new Hermitian recurrence is stronger than forgetting
the nilpotent action.

### Hermitian highest-layer cut

Let N be a self-adjoint nilpotent on a nondegenerate Hermitian space
over F_{q^2} of even dimension b, with Jordan columns lambda.
If L=max chain length>1 and h=lambda_L, put T=im N^{L-1} (dim h).
It is totally isotropic. The induced form

    beta(N^{L-1}x,N^{L-1}y)=<x,N^{L-1}y>

on T is well-defined, nondegenerate Hermitian. For an invariant
Lagrangian U, S=U cap T satisfies N^{L-1}U=S^{perp_beta}:
inclusion follows by self-adjointness, and dimensions agree since
ker N^{L-1}=T^perp and U=U^perp. Hence S is beta-coisotropic and
j=dim S >= ceil(h/2). There are exactly I_q(h,h-j) choices for S,
where I_q counts isotropic subspaces of the indicated Hermitian
dimension.

The quotient S^perp/S is nondegenerate and N descends. For p<=L-2,
N^{-p}S is contained in S^perp (lifts of S can be taken in im N,
and ker N^p pairs to zero with S). Hence the kernel dimension of
the quotient's pth power equals the old dimension. For p=L-1,
the image of admissible lifts is S cap S^{perp_beta}, dimension
h-j. Therefore the quotient kernel at p=L-1 has dimension
dim ker N^{L-1}+h-2j, which is already the quotient dimension
b-2j. Its Jordan columns are

    lambda'_j=(lambda_1,...,lambda_{L-2},
               lambda_{L-1}+h-2j), ignoring a trailing zero.

Every U containing S gives a unique quotient invariant Lagrangian.
For the upper count discard the extra condition that the quotient
avoids T/S. Thus a uniform upper bound F_q(lambda) obeys

    F_q(lambda) = min(I_q(b,b/2),
        sum_{j=ceil(h/2)}^h I_q(h,h-j) F_q(lambda'_j)),

with F_q((b))=I_q(b,b/2) for N=0, F_q(empty)=1, and zero for
odd dimension. The count of isotropic lines in Hermitian dimension h
is (q^h-(-1)^h)(q^{h-1}-(-1)^{h-1})/(q^2-1), obtained by counting
norm-zero vectors in diagonal coordinates. Iterating line incidence
gives I_q(h,t)=I_q(h,1) I_q(h-2,t-1)/[t choose 1]_{q^2}.
The upper count maximizes F_2(lambda) over partitions of b2 with
first column k. This bound does not require classifying Hermitian
nilpotents up to isometry.

For all other factors, the nonself degree e>=3 pair with half
dimension b (e divides b) has at most sum_i [b/e choose i]_{2^e}
subspaces; the self-paired even degree e>=4 factor has at most
I_{2^{e/2}}(2b/e,b/e). Maximize products over all dimension
partitions, allowing repeated factors (safe relaxation).

Define I(m,a,k) by maximizing the product of the preceding three
bounds over b0+b2+b_other=m, with b0=0 iff a=0 and b2=0 iff k=0.
It bounds the number of invariant Lagrangians. In particular
a+k<=m. Only the quadratic factor receives the new highest-layer
bound; all other nontrivial factors may be fully semisimple.

## 4. Joint spectral rank-update counting

For each rank j>=1 and nonsingular symmetric j-form C over F2
(alternating if j is even, and nonalternating), consider every
binary map Q:V->F2^j and the correction h'=h+Q^T C Q. If h|K
has rank j and the indicated type, precisely |O(C)| surjective
maps Q|K represent its restriction, and each has 2^{mj} extensions
to V. For every such extension h'|K=0, equivalent to invariance
under the corrected H'. This gives the standard correction
incidence; we bound its numerator more sharply.

Let E0,F0 be right and left binary kernels of h, each of dimension a.
Put u=rank(Q|E0), v=rank(Q|F0). If a' is the corrected nullity,
then

    a-min(u,v) <= a' <= a+j-u-v.

The lower bound comes from the unchanged intersections with ker Q.
For the upper bound, x in ker h' has Qx in the C-annihilator of QF0,
dimension j-v, and the kernel of this map on ker h' is E0 cap ker Q.

Apply the same argument over F4 to P=h+xi Omega. Its left kernel
is the conjugate of its right kernel. Because Q is binary, both
restriction ranks equal w, so

    k-w <= k' <= k+j-2w.                                  (6)

The joint multiplicities are exact. E0 and F0 are distinct binary
primary eigenspaces of H at 0 and 1; the rational quadratic
socle ker(H^2+H+I) has binary dimension 2k and is complementary
to their sum. Restriction of a binary functional on that socle
to the xi eigenspace is an arbitrary F4-linear functional:
injectivity follows by conjugation and the two eigenspaces span,
and the domain and codomain each have 4^k elements. Thus the
number of Q with the three indicated ranks is exactly

    2^{(2m-2a-2k)j} C_2(a,j,u) C_2(a,j,v) C_4(k,j,w),
    C_q(a,j,u)=[a choose u]_q prod_{i=0}^{u-1}(q^j-q^i).

For each (u,v,w) multiply this count by the maximum of I(m,a',k')
over the intervals (6) and their binary counterparts, with
a'+k'<=m. Sum, divide by 2^{mj}|O(C)| and round down for each
type, and sum over j up to the rank cap, adding I(m,a,k) at j=0.
The resulting integer is a valid all-Lagrangian upper bound.
The group orders are |Sp(2s,2)|=2^{s^2}prod_i(2^{2i}-1);
for a nonalternating symmetric j-form they are |Sp(j-1,2)| if
j is odd and 2^{j-1}|Sp(j-2,2)| if j is even. For the latter,
fix the characteristic vector and pass to its perpendicular
symplectic quotient; the kernel has 2^{j-1} elements.

For the signed-order perturbation, use the extension (5) and
maximize over the possible binary and quadratic nullities.
This is pointwise compatible with taking a minimum with every
previous valid graph-count or joint-kernel upper bound.

## 5. Reproducibility and initial exact improvement

The standalone implementation is [spectral132.py](../sims/agent132/spectral132.py).
A local execution of the same recurrences for n=45,g=2 gave the
following binary lengths for the old primary correction bound
with exact ordinary nullity a (using exact A117 nilpotent counts)
and the new extension + spectral correction upper count, before
the stronger inherited graph-specific refinements:

| d | a | cap | old bits | new bits |
|---:|---:|---:|---:|---:|
|77|18|14|948|783|
|78|19|13|882|751|
|81|17|10|783|649|
|84|14|7|672|537|
|88|15|3|430|301|
|90|12|1|368|209|
|77|30|14|805|749|
|80|10|11|927|684|
|82|20|9|693|579|

These are exact integer pointwise comparisons, not a smaller-order
existence certificate. The diagnostic of the gain theorem checked
all signed orders for N=2,4 and 500 seeded samples for each
N=6,8,...,18 (3892 instances); the Hermitian border extension was
checked for every binary matrix and border polar column through
dimension 3 and 200 seeded samples in each dimension 4,...,10
(5565 instances). Further literal diagnostics and integration into
the all-rank count are in progress. No Lean formalization or
independent review is asserted at this checkpoint.
