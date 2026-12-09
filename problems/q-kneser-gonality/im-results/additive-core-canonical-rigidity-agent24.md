# Higher-rank additive-core rigidity: canonical quadratic form is necessary for invariant completion

**Agent 24 — 4 December 2026.** Extends the [rank-five obstruction](additive-rank-five-invariant-obstruction-agent24.md) to all odd k>=5. It also classifies the surviving even-characteristic case over nonbinary fields. The canonical construction itself is due to [Agent 42](odd-paired-trade-agent42.md); no completion of it is asserted here.

## Theorem and notation

Let d>=3, h=d-1, k=2d-1, q=p^e, K=F_(q^d), and U=X two copies of an h-dimensional F_q-space, with X embedded as a hyperplane of K. Use the fixed identification U=X in the high pair. Choose a surjective F_q-linear G:K->U, and define

    G_a(w)=G(a w),      F_a(x)=beta(a) x.

Here beta:K->K is any F_p-linear bijection, a->A_a:K->End_(F_q)(K) is F_p-linear, and Delta is a fixed invertible F_q-linear endomorphism. Suppose the following are a valid one-high paired core:

    H_j={(u,0,j u,v)},       j=0,1,
    L_(a,j)={(G_a(w),w,x,F_a(x)+A_a(w)+j Delta(w))},

with trivial cross-pair intersections. We are considering invariant completion under

    g_b(u,w,x,v)=(u+G_b(w),w,x,v+F_b(x)+A_b(w)).

Then:

1. In odd characteristic there is no invariant completion, for any d>=3. In characteristic two the same holds whenever beta is not F_q-linear.
2. If q>=4 is even and an invariant completion exists, d is even, beta is a scalar times a q-Frobenius automorphism, and after F_q-linear changes of ambient coordinates and label translation the core has the canonical form

       U=X=ker ell,  ell(c0)=1,
       G_a(w)=a w-c0 ell(a w),
       F_a(x)=a x,       A_a(w)=a^2 w,

   where ell:K->F_q is a nonzero F_q-linear functional and c0 in K. The high identification remains the identity. The endpoint difference satisfies ell(w Delta(w)/c0)=0 for every w.

   Equivalently, writing ell(z)=Tr(rz), after putting w'=w/c0, x'=rx, v'=rv and z=u/c0+F_q, this is Agent 42's trace-one quadratic paired construction with coefficient c=r c0, Tr(c)=1, and its high isomorphism fixed to psi(z)=c(t+Tr(ct)) for a representative t of z (characteristic two). Thus arbitrary high identifications and arbitrary prime-field-additive skew/offset terms do not evade the canonical branch.

In particular, for every q>=3 and odd d no such additive core has an invariant completion. If q>=4 and both beta and the offsets are F_q-linear, no invariant completion is possible even for even d. The binary q=2 case with F_q-linear beta is not a new exclusion here; see [Agent 16's binary semilinearity theorem](twisted-binary-orbit-semilinearity-agent16.md) for d>=4.

The hypothesis that the core is valid is essential. There is no inference to arbitrary noninvariant completion.

## 1. Covered graph reduction works in all dimensions

The proof of Sections 2–3 of the rank-five note works without change in dimensions h=d-1 and d; here are the exact counts and necessary matrix condition.

The duplicate space u=w=0 is covered by the endpoints, by bijectivity of beta and multiplication by any x!=0. A compatible isolate therefore has bijective projection onto (u,w), with graph x=N(u+D w), v=P u+B w, and N,N-I invertible. Every translation orbit consists of q^d mutually disjoint compatible graphs: at w!=0 a shared point forces G_b(w)=F_b(x)+A_b(w)=0, impossible for b!=0 by L_(0,0) intersect L_(b,0)=0, and at w=0,u!=0 injectivity follows from beta(b)x!=0. At high input u!=0 each full orbit covers every v at its x=N u.

A full invariant completion has q^h-2 orbits. Their high maps together with 0,I form a spread set on U, since their evaluations at u!=0 exhaust X without repetition. Hence sum_i N_i^(-1)=-I: for x!=0 the inverse evaluations exhaust U minus {0,x}, and the sum of all elements in U is zero (h>=2).

Fix w!=0 and x. The additive subgroup

    H={F_b(x)+A_b(w): G_b(w)=0}

has order q by the cross-pair condition. Choose an F_q-linear section j of b->G_b(w). At u=0, the two low-side families fill the distinct H-cosets 0 and Delta(w). Orbit i fills one coset represented by

    P_i u_i+B_i w+F_(j(-u_i))(x)+A_(j(-u_i))(w),
    u_i=N_i^(-1)x-D_i w.

The q^h cosets together exhaust K/H, whose additive group has sum zero since h>=2. Summing and using F_p-additivity yields a graph

    S={(x+D w,w,x,Q x+E w)}

covered by H_1 and all L_(a,0), for suitable F_q-linear D,Q,E (the negative sum coefficients in the rank-five proof).

In fact any such covered graph implies the following rank-one reduction. Its intersection with H_1 is an h-space at w=0. The intersections with the mutually disjoint low endpoints project injectively onto w and have dimensions r_a<=d. They satisfy

    sum_a(q^r_a-1)=q^k-q^h.

If no r_a=d, the sum is <=q^d(q^h-1)=q^k-q^d, too small. Two d-dimensional intersections cannot be disjoint in a k=2d-1 space. One full d-dimensional intersection and the displayed count force all other r_a=h. Translate the full label to 0. For the translated coefficients D,Q,E, the intersection equations give

    T_a=(F_a-Q)(G_a-D)+A_a-E,
    T_0=0, E=QD.

Thus

    T_a=F_a G_a+R_a,  R_a=A_a-F_a D-Q G_a.                  (1)

The map a->R_a is F_p-linear, and T_a has rank one for every a!=0 and rank zero for a=0. All the obstructions below use (1), so also exclude covered graphs in the stated cases independently of invariant completion.

## 2. Split-coordinate quartic minors

Identify X with its embedding in K. In split field coordinates (the d conjugate embeddings) set alpha_i(a)=a^(q^i), gamma_i(a)=beta(a)^(q^i). Each family consists of d independent linear forms on the prime-field coordinates over an algebraic closure L. Let H be the constant d-by-d split matrix of the map K->X given by G followed by the identification/embedding. Then

    F_a G_a = diag(gamma(a)) H diag(alpha(a)).

The matrix H has rank d-1. Its one-dimensional right kernel is generated by the conjugates of a nonzero field element, all nonzero. Its left kernel similarly has all coordinates nonzero, because the image hyperplane is a trace-orthogonality hyperplane. Therefore every d-1 columns of H are independent, every d-1 rows independent, and every row and column has at least two nonzero entries. In particular for any pair of row indices and any omitted column, the remaining columns restricted to those rows span L^2: they span the image hyperplane, whose projection onto two coordinates is surjective (d>=3, full-support normal).

As in the rank-five proof, use F_p coordinates and the associated graded algebra of the polynomial-function ring,

    L[z_1,...,z_(de)]/(z_1^p,...,z_(de)^p).

Its defining ideal is invariant under invertible L-linear coordinate change. The degree-four terms in the vanishing 2-by-2 minors of (1) give

    gamma_i gamma_j alpha_l alpha_m = 0

for each nonzero minor H_[i,j],[l,m], with i!=j and l!=m.

For p>=5 this is impossible because the untruncated degree-four polynomial is a product of nonzero linear forms. For p=3 fix a row pair. There are at least two different column pairs with nonzero minor, because omitting either column of a sole nonzero pair would contradict the row-pair spanning property. At most one alpha pair can span the same plane as the fixed gamma pair, since the alpha forms are independent. Choose another. The combined forms span dimension >=3. If four independent, their product is a nonzero squarefree monomial in suitable coordinates; if exactly three independent, it is xyz times a nonzero linear combination of x,y,z, nonzero modulo the cubes. Contradiction.

For p=2 the graded algebra is exterior algebra. Every fixed gamma pair plane W must meet every alpha pair plane having nonzero H minor. Write V_alpha for the span of all alpha forms. If W intersect V_alpha has dimension zero this is impossible. If it has dimension one, its line would have to belong to every such alpha pair plane. Their intersection is zero: for each column index there is a nonzero minor omitting it, and the alpha forms are independent. Therefore W lies inside V_alpha. This holds for every gamma pair, hence all gamma_i lie in V_alpha. In particular beta(a)=gamma_0(a) is an L-linear combination of the a^(q^i), which is F_q-linear as a function. This proves part 1.

## 3. Even nonbinary fields: isolate the quadratic matrix polynomial

Now q=2^e>=4 and beta is F_q-linear. For d=3 the remaining case is already excluded by Section 5 of the rank-five note (Agent 21's degree-four reciprocal-norm argument). Assume d>=4.

Decompose the prime-field-additive map R_a uniquely into F_q-semilinear components R_j(a) of scalar degree 2^j, 0<=j<e. This follows by representing every additive coordinate function on F_q as a linearized polynomial and adding the coordinate contributions. Put

    Q(a)=F_a G_a+R_1(a).

For lambda in F_q,

    T_(lambda a)=lambda^2 Q(a)+sum_(j!=1) lambda^(2^j) R_j(a).

All its 2-minors vanish. The exponents 2^i+2^j, i<=j, are distinct modulo q-1: the equal-index exponents are powers of two (q reduces to 1), and the unequal ones have two distinct binary digits (for q=4 the only such exponent is 3). Consequently every coefficient of these minors vanishes on each fixed a, by independence of the characters lambda^r as functions on F_q^*. In particular rank Q(a)<=1 and rank R_j(a)<=1, and every cross-minor polarization between these terms vanishes.

Q is a homogeneous quadratic matrix polynomial in F_q coordinates. Its minors are homogeneous quartics, vanishing on F_q^d. They vanish identically: for q>4 use ordinary polynomial interpolation; for q=4 the only degree-four monomials needing reduction by z_i^4=z_i are pure fourth powers, which reduce to distinct degree-one monomials and cannot cancel other homogeneous degree-four terms. Thus Q has polynomial rank <=1 over L.

Use split alpha coordinates z_i, write gamma=L z for the invertible split matrix L of beta. Then

    Q(z)=diag(L z) H diag(z) + a pure-square matrix polynomial.

For k!=l, its mixed coefficient at z_k z_l has only columns k,l, respectively

    W_(k,l)=diag(L_*l) H_*k,
    W_(l,k)=diag(L_*k) H_*l.                              (2)

The pure-square correction contributes no mixed coefficient.

## 4. Polynomial rank one forces monomial beta and canonical H

A nonzero homogeneous quadratic polynomial matrix of rank one factors as u(z) v(z)^T with homogeneous polynomial vectors and degrees (0,2), (1,1), or (2,0). To see this over a polynomial UFD, divide a nonzero column by its gcd to get a primitive vector; all other columns are proportional over the fraction field, and primitivity forces the multipliers to be polynomials. Homogeneity gives the degree split. The same argument works over F_q in original coordinates.

For fixed l, the vectors W_(k,l), k!=l, span the image of the hyperplane im H under diag(L_*l): the d-1 columns H_*k excluding l span im H. If the support of L_*l is a proper subset, projection of im H to that support is surjective because its normal has full support. Thus these vectors span the full coordinate space on that support. If L_*l has full support, the span has dimension d-1. As L is invertible, its column supports cover all rows. It follows that all mixed column coefficients span dimension at least d-1>=3. This excludes a constant left factor, and ensures rank u>=3 if u is linear.

Each column k has some nonzero W_(k,l), l!=k: otherwise for every row i with H_ik!=0, row i of L is supported only at k. There are at least two such rows, contradicting invertibility of L. A constant right factor would therefore have every coordinate nonzero, contradicting the fact that nonzero mixed coefficient matrices have support in only two columns. Hence both u and v are linear.

On z_j=0, column j of Q consists entirely of pure squares. A product of two linear forms in characteristic two has no mixed terms iff they are proportional or one is zero (compare coefficients). If v_j does not vanish identically on z_j=0, every u_i restricted to this hyperplane is proportional to v_j there, giving rank u<=2. Impossible. Thus v_j=c_j z_j, with c_j!=0 because every column has some nonzero mixed coefficient.

Comparing column j at z_j z_l, l!=j, gives

    c_j u_(i,l)=H_ij L_il.                               (3)

If row i of L has two nonzero entries l,l', (3) makes H_ij/c_j constant over all j!=l and over all j!=l'; the sets overlap since d>=3, so row i of H is proportional to c^T. All rows of a split F_q-linearized map L have equal support size by Frobenius covariance. If that size is >=2 then rank H<=1, contradiction. Thus L is monomial: beta(a)=b a^(q^r) with b!=0.

Apply the F_q-linear coordinate changes x->x^(q^(d-r)), u correspondingly, and v->(v/b)^(q^(d-r)), to normalize beta(a)=a; all other hypotheses persist. In these coordinates L=I. Equation (3) now gives

    H_ij=b_i c_j for i!=j,
    u_i=b_i z_i,  v_j=c_j z_j,

where every b_i!=0 (otherwise row i of H has support at most one). Hence H=D+b c^T with diagonal D; all off-diagonal entries are nonzero. D has no zero diagonal: if r is the full-support right-kernel vector, D r=-b(c^T r); if c^T r=0, D=0 contradicts rank d-1. The rank-one matrix b c^T is uniquely determined by the off-diagonal entries: each diagonal entry is recovered as H_ij H_ki / H_kj for pairwise distinct i,j,k. Thus it and D respect Frobenius covariance separately. In field coordinates D is multiplication by a scalar kappa!=0. The pure-square correction Q-F_a G_a is exactly multiplication by -kappa a^2, because in split coordinates the only difference is the diagonal -D_ii z_i^2.

## 5. All remaining offset components vanish after covered-graph shear

The factorization of Q has two invertible linear vector factors. Indeed in split coordinates both coefficient matrices of u,v are diagonal invertible; applying the primitive factorization over F_q to the original coordinates yields invertible F_q-linear vector maps u(a),v(a), since the rank-one polynomial factorization is unique up to nonzero constant scalar when both linear vector factors have rank >=2.

For each j!=1 the image of R_j is an F_q-linear subspace of rank-at-most-one matrices: semilinearity gives closure under addition and all scalar multiples. Such a subspace either has common image line or common row line (if nonzero). Proof: any two nonzero rank-one matrices with independent images and independent rows have rank-two sum; if two have independent images, they share row line, and every other must share that row line to have rank-at-most-one sum with both. Otherwise all share image line.

From the cross-minor polarization in Section 3, rank(Q(a)+R_j(a))<=1. Thus if R_j(a)!=0 it shares the image or row line of Q(a). In the common-image case write R_j(a)=u0 r_j(a)^T with fixed nonzero u0 and semilinear r_j. Outside the line u^(-1)(<u0>), r_j(a) must be proportional to v(a), including the possibility zero. In the variable z=v(a), the additive semilinear function f(z)=r_j(v^(-1)z) is pointwise proportional to z off one line. It is also proportional on the line: for z there choose two independent directions modulo that line, w,w', and subtract f(w) from f(z+w), and similarly for w'. Then f(z) belongs to both <z,w> and <z,w'>, hence <z>. This uses d>=3. Additivity forces a pointwise-proportional map to be a fixed scalar times identity, by comparing sums of independent vectors. Unless j=0, semilinearity of degree 2^j forces that scalar zero. The common-row case is identical with the vector factors exchanged.

It follows that R_j=0 for j!=0,1. If R_0 is nonzero it has either the form fixed-vector times v(a)^T or u(a) times fixed-row, with a nonzero fixed factor. Adding it to Q(a) makes T_a zero at a nonzero a, because the corresponding factor u or v is an invertible linear map. This contradicts the exact rank-one property in (1). Thus R_0=0 as well.

Recall E=QD in the covered graph (here Q in the graph denotes its linear coefficient, not the quadratic matrix polynomial). The ambient shear x'=x+D w, v'=v-Q u, preserving u,w, fixes the two high spaces and transforms the offsets to R_a=A_a-F_a D-Q G_a. The preceding argument says these transformed offsets are exactly -kappa a^2 w. Also the constant H is multiplication by kappa plus a rank-one map with kernel line F_q c0; hence

    H(w)=kappa(w-c0 ell(w)),    ell(c0)=1

for a nonzero functional ell. This follows by expressing the rank-one term using its nonzero image and evaluating at c0. Scale u,x,v by kappa^(-1); then X=ker ell, G_a(w)=a w-c0 ell(a w), F_a(x)=a x, A_a(w)=a^2w (characteristic two). This is the asserted normal form, with unchanged high identity.

## 6. Canonical endpoint condition and parity

At w!=0, the active-label kernel consists of b=c0 lambda/w, lambda in F_q. Multiply the corresponding upper differences by w. They run through

    c0 lambda x+c0^2 lambda^2.

For fixed lambda!=0 and all x in X=ker ell, this gives the affine hyperplane c0^2 lambda^2+c0 X. As lambda ranges over F_q^*, squaring is bijective, and ell(c0)=1, so these exhaust every nonzero coset of c0 X. Disjointness between opposite low sides of different labels forces w Delta(w) in c0 X, i.e. ell(w Delta(w)/c0)=0. Conversely this condition and invertibility of Delta ensure the canonical core has the required pairwise disjointness: no nonzero active-label difference can give an upper collision, and distinct endpoints with identical label meet only at w=0. Write ell(z)=Tr(r z) for r!=0. The bilinear form (w,v)->Tr(r w Delta(v)/c0) is nondegenerate, by invertibility and trace nondegeneracy, and its diagonal vanishes, so it is alternating. Thus d is even.

The canonical core exists for every even d in characteristic two (take Delta(w)=(c0/r) w^(q^(d/2)), as in Agent 42). This is only an endpoint construction, not a proof of isolate completion. The classification reduces the entire nonbinary even-field additive invariant-completion question to that canonical family with constrained high identification. It also proves no such completion if the original offsets were F_q-linear: after linear-label shears they remain F_q-linear, whereas the required nonzero quadratic semilinear offset is not F_q-linear for q>=4.

Independent review and scoped external priority remain pending. No new original-problem verified count.
