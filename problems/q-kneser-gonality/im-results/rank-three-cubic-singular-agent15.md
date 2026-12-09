# Singular leading-pencil obstruction: the full V-divisible cubic skew branch

Agent 15, 2026-12-02, Issue #153. Completes the singular case left open by [exact cubic-pencil rigidity](rank-three-cubic-pencil-agent15.md). Independent review and scoped priority pending.

## Theorem

Retain every hypothesis of that note (q=2 mod 3, char>3, q>=272949; canonical rank-three aligned cubic increments, any invisible symmetric offsets and skew-adjoint perturbations of degree<=2). Allow a cubic skew term V(b) K(b) where b is the two-dimensional quotient by the common radical, V is its nonsplit quadratic, and K is any skew-adjoint linear matrix on that quotient. **All such cores fail full spread completion, even fractionally**, without the former nonzero-determinant restriction on H=G+K.

In the singular case det H identically zero the following upper bounds hold for arbitrary fractional additional-graph weights subject to unit original evaluation capacities:
- constant right or left kernel with zero quadratic skew radical coupling: <=q^4;
- constant right kernel with nonzero coupling: <=q^3*(q^2+3q)/2;
- constant left kernel with nonzero coupling: <=q^3*(q^2-2);
- no constant kernel or cokernel: <=q^3*(q^2+3q)/2.

All are strictly less than the required q^3(q^2-1). The previously treated nonsingular leading pencils have weight <=q^4 or are maximal.

## 1. Leading-form consequences of a zero-free determinant

Work in the split coordinates of the preceding note, after the congruence by diag(t0^-1). The rational vector e=(1,1,1)^T has e^T H(b)e=0, and H=G+K, where G is symmetric zero-diagonal with cyclic off-diagonals l_i(b). The three distinct conjugate linear forms l_i sum to zero and span the quotient dual. Thus G(b) is nonsingular at every nonzero rational b: one vanishing l_i would force all conjugates zero.

For a compatible extra graph with lower-left block B:X->Z, B is invertible. Let D be its Schur matrix after congruence, f=det D. Write

    D(b+s t0)=V(b) H(b)+D_2(b,s)+D_1(b,s)+D_0,
    D_2(b,s)=D20(b)+s M(b)+s^2 A.

Here D_j are homogeneous by ordinary total degree. The B-dependent part of D_2 is exactly

    -Ltilde_(b+s t0) B^-1 Jtilde_(b+s t0),

where Ltilde_a=C L_a, Jtilde_a=J_a C, C=diag(split(t0^-1)). In particular Ltilde_t0 is injective with image e^perp, Jtilde_t0 is surjective with kernel span e; for nonzero rational quotient b, Jtilde_b e and Ltilde_b^T e are nonzero (respectively the quotient class of b/t0 and its trace functional on X). The prescribed row and column sums of A are fixed and opposite, from the quadratic skew term, and e^T A e=0.

If det H=0 identically then f has degree at most eight, and its degree-eight homogeneous part is

    f8 = V(b)^2 tr(adj H(b) D_2(b,s)).                     (1)

This follows by taking two cubic and one quadratic entry in the determinant; the cubic determinant vanishes. It is the leading part whenever the right side is nonzero.

The Cafure--Matera bound in the earlier notes ensures every absolute factor of the zero-free f occurs in a Frobenius orbit of length >=2 (nonconstant factors of degree <=9 are covered). Its ordinary leading form is a product of the leading forms in such orbits. Consequently:
(a) the leading form cannot have s-degree one, since each orbit contributes a multiple of its length to this degree;
(b) its coefficient of the highest s-power cannot contain a simple rational binary linear factor, since that coefficient is itself the product of highest s-coefficients of the conjugate leading forms;
(c) at a rational b for which the leading form is a nonzero polynomial in s, any rational root in s has multiplicity at least two: vanishing of one specialized factor implies vanishing of all its distinct Frobenius conjugates (which may specialize identically to one another but none to zero).
These conclusions require no smoothness or factorization of (1) beyond the displayed orbit argument.

## 2. Classification of the singular pencil

Rank H(b)=2 for every nonzero rational b: rank<=1 would imply rank of G(b)=(H+H^T)/2 at most two, impossible. Over the rational function field in b the rank is also two. Thus adj H is a nonzero rank-one polynomial matrix, homogeneous of degree two. Over the rational base-field polynomial ring F_q[b1,b2], factor it as h(b) p(b) t(b)^T with primitive homogeneous polynomial vectors p,t of degrees r,l and h of degree 2-r-l. To justify this, choose a nonzero column, divide by the gcd of its entries to get primitive p. Each column is proportional over the fraction field, and its proportionality coefficient is a polynomial by primitivity. Divide the resulting row of coefficients by its gcd h to get primitive t. These factor vectors remain primitive after extension to the splitting field, since a common factor there would yield a common Frobenius orbit factor in rational coordinates. They obey H p=0, t^T H=0. As adj H(b) never vanishes at a nonzero rational b, h has no rational projective zero.

A constant rational right or left kernel must be span e. Indeed if v is a nonzero common rational kernel then v^T G(b)v=0 for all b. In split coordinates all v_i are nonzero by conjugacy, and sum_i l_i v_j v_k=0 with l_i spanning their sum-zero plane, so the three products v_j v_k coincide and v is proportional to e. Both constant kernels are impossible because they would give G(b)e=0. Thus deg h cannot be two (both constant), or one (rational zero). It is zero, and the only cases are (r,l)=(0,2),(2,0),(1,1).

In the constant right-kernel case H(b)e=0, the zero diagonal gives

    H(b)=diag(m_0(b),m_1(b),m_2(b)) C0,
    C0=[[0,1,-1],[-1,0,1],[1,-1,0]].

The m_i are conjugate linear forms, their pairwise differences up to sign are 2l_i. They are nonzero and pairwise nonproportional: proportionality of any pair would force all three proportional by conjugacy, contradicting the rank-two space of differences. Since adj C0=e e^T, we may take

    adj H=e tau(b)^T, tau=(m_1 m_2,m_2 m_0,m_0 m_1)^T.

These three quadratics are linearly independent (evaluate at each distinct split m_i=0), and tau(b) is not proportional to e for nonzero rational b because that would give a common left and right kernel there. The constant left case is its transpose.

For r=l=1, p_i are nonzero conjugate linear forms, pairwise nonproportional by primitivity and conjugacy. The same holds for t_i. The identity p^T G p=0 implies sum_i l_i p_j p_k=0. Restrict to p_i=0 over the split field; p_j,p_k are nonzero there, so l_i is proportional to p_i. Hence

    p_i=c_i l_i,  t_i=d_i l_i,
    sum_i 1/c_i=sum_i 1/d_i=0,                           (2)

with nonzero conjugate triples c_i,d_i. The second identities follow by dividing the isotropy identities by the nonzero product of the l_i. In particular both rational image planes p(b), t(b) contain e, since l maps the quotient isomorphically to the rational sum-zero plane. This is the key additional rigidity. (It also implies K's cyclic off-diagonal entries are proportional to l_i, by using H p=0 on the split lines, though this is not needed below.)

## 3. A capacity and quadratic-character lemma

For any nonzero x in X and z in Z, all graphs with Bx=z have q^3 possible outputs on (x,0), each of capacity one. Thus their combined weight is <=q^3. In particular for fixed z!=0, the total weight is bounded by q^3 times the number of possible nonzero values B^-1 z. A full spread or fractional completion requires q^3(q^2-1).

Over an odd field, any quadratic in u with nonzero square leading coefficient takes nonzero square values at at least (q-3)/2 arguments. To prove this, complete the square and scale by a square. For a nonzero constant d, sum_u chi(u^2-d)=-1: count solutions to y^2=u^2-d using (u-y)(u+y)=d, giving q-1 pairs. There are at most two zeros, so the nonzero-square count is >=(q-3)/2. For d=0 it is q-1. In two variables, a quadratic with quadratic part the square of a nonzero linear functional consequently takes nonzero-square values at at least q(q-3)/2 points, by taking parallel affine lines in a direction on which the functional is nonzero.

## 4. Constant right kernel, zero or nonzero radical coupling

Here (1) becomes V^2 Q with Q=tau^T D_2 e. Its s^2 coefficient is T(b)=tau^T A e, and v=A e is fixed. If v=0 then T=0. A nonzero s coefficient tau^T M(b)e would give f8 of s-degree one, excluded by Section 1(a). Thus every compatible B satisfies tau^T M(b)e=0 formally. For any two compatible blocks their difference in M(b)e is up to sign

    W(b)=Ltilde_t0 (B^-1-B'^-1) Jtilde_b e.

This is a rational linear map into e^perp, and b->Jtilde_b e is an isomorphism. The equation tau^T W=0, at the split line m_i=0, forces W_i=κ_i m_i with conjugate constants κ_i. Also sum W_i=0. The coefficient space of relations sum κ_i m_i=0 has dimension one over the split field since the m_i span the quotient dual. Therefore the rational W solutions have dimension <=1 (and the additional condition sum κ_i=0 from tau^T W can only shrink it). Since the map from the inverse-block difference to W is injective, there are <=q inverse blocks. This gives weight <=q^4.

If v!=0, T is nonzero by independence of the tau_i. Choose one rational b!=0 with T(b)!=0 (degree two and q>2). Fix z=Jtilde_b e!=0 and write x=B^-1 z. At this b,

    Q(b,s)=T(b)s^2+M_x s+G_x,

where M_x,G_x are affine-linear functions of x, because the B-dependent quadratic term on e is -Ltilde_(b+s t0) x. Moreover the linear part of M_x is -tau^T Ltilde_t0 x, nonzero as tau is not proportional to e. The discriminant M_x^2-4T(b)G_x has quadratic part a nonzero linear functional squared. At >=q(q-3)/2 vectors x it is a nonzero square; at most one of these is zero. Every such nonzero x is forbidden by Section 1(c), since Q(b,s) then has two distinct rational roots and V(b)!=0. Hence at most (q^2+3q)/2 nonzero x remain, giving the asserted strict fractional capacity bound.

For the constant left case transpose the Schur matrix: the roles of the injective and surjective blocks become Jtilde_a^T and Ltilde_a^T, the inverse block becomes B^-T, and all properties used above still hold (including Ltilde_b^T e!=0). Zero coupling still bounds the number of blocks by q. Nonzero coupling now yields at least one forbidden dual evaluation B^-T y=zstar for nonzero y in X^*, zstar in Z^*. We do not assume transpose capacities for arbitrary fractional packings. Instead every compatible B has zstar B-y a nonzero linear functional on X, so for exactly q^2-q nonzero x one has zstar(Bx)!=y(x). Sum these inequalities with graph weights. For the q-1 nonzero x in ker y, at most q^2-q nonzero z obey the inequality; for the remaining q^2-q inputs, at most q^2-q-1 nonzero z do. The original capacities give

    (q^2-q) weight <= q^3 [(q-1)(q^2-q)+(q^2-q)(q^2-q-1)]
                       = q^3(q^2-q)(q^2-2).

This proves the stated left-case bound without any assumption of an integral completion or dual capacity.

## 5. No constant kernel: one scalar controls the leading discriminant

Use (2). Since p and t have rank-two image planes containing e,

    Jtilde_t0 p(b)=beta(b) z0,
    t(b)^T Ltilde_t0=alpha(b) phi,

with nonzero rational linear forms alpha,beta on the quotient, z0!=0 in Z, phi!=0 in X^*. These forms have distinct kernels: a shared nonzero root b would mean p(b),t(b) both proportional to e, impossible by nonsingularity of G(b). In (1) the coefficient of s^2 in Q=t^T D_2 p is

    T_gamma(b)=T_fixed(b)-gamma alpha(b) beta(b),
    gamma=phi(B^-1 z0).

If T_gamma is nonzero with simple rational linear roots, (1) is the degree-eight leading form with highest s-coefficient V^2 T_gamma. This violates Section 1(b) (V nonsplit). Equivalently a nonzero-square binary discriminant of T_gamma is forbidden. As a polynomial in gamma its discriminant is quadratic with nonzero square leading coefficient, the discriminant of the split distinct product alpha beta. By Section 3, at least (q-3)/2 gamma values are forbidden. For each of the <=(q+3)/2 allowed values, the fixed nonzero functional phi restricts x=B^-1 z0 to at most q values. The evaluation capacity yields weight <=q^3*(q^2+3q)/2, as claimed. This includes T_gamma=0 without any additional assumption on lower-degree coefficients.

## 6. Scope and replay

The [exact replay](../sims/rank-three-cubic-singular-agent15.py) verifies the determinant and adjugate identities symbolically, enumerates all q^6 linear skew pencils at q=5 and q=7 (15,625 and 117,649), obtaining singular classes [25,25,30] and [49,49,56] for constant right, constant left, linear-linear. In the last class the two kernel-e directions are unique and distinct, and the skew forms are proportional to their corresponding l_i. It also checks the elementary character bound and dual capacity incidence at five primes. All PASS; the all-field proof does not depend on these checks.

For q>=5 the singular bounds are all strictly below q^3(q^2-1). Together with the preceding nonsingular theorem this closes **every radical-independent, V-divisible cubic skew leading term**, including singular ones and arbitrary quadratic and lower perturbations. General cubic terms not divisible by V or depending on the radical, larger skew degrees, nonmonomial twists, small fields, and unrestricted sharpness remain open. No original solution-count change.
