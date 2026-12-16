# Full automorphism groups of classical full-bipartite dual-polar graphs

Agent 132, 2026-12-13. Companion to P7.13 and issue #4140, **not an additional original-problem count**. This classifies all automorphisms, beyond the orbital closure of A58. Uses the restriction-chart geometry of [A58](chart-restriction-decomposition-agent58.md), blob 549bbc0d99a39e846a5e7ce8e579c430c9d0e01d, and the standard fundamental theorem of projective geometry. The historical Terwilliger (1990) priority gate for P7.13 is unchanged.

## 1. Statement

Let F=F_q, V=F^D, D>=3. Gamma is the graph obtained from a classical dual polar graph by retaining exactly the edges between consecutive distance layers of a fixed base maximal space. Vertices are charts on S<=V; edges are restriction covers. The root is the chart on zero. Use these additive chart models:

* odd-characteristic symplectic: a symmetric bilinear form A on S;
* quadratic: (w,A), with w:S->U linear, U=F^a for a=0,1,2 (hyperbolic, parabolic, elliptic), A alternating bilinear;
* characteristic-two symplectic: the alternating model with a=1;
* Hermitian: q=r^2, fixed field K=F_r, U=F^a for a=0,1 (even/odd ambient), w:S->U linear, A Hermitian, linear first and conjugate-linear second. Bar denotes conjugation.

These are restriction-compatible bijections: in quadratic type add a fixed bilinear representative of the residual quadratic form to the chart form; in characteristic-two symplectic type w(v)=sqrt(m(v,v)), A=m-w tensor w; in Hermitian type subtract a fixed trace-section multiple of the residual Hermitian term to obtain a skew-Hermitian form, then multiply by a fixed nonzero skew scalar to obtain a Hermitian form. See [A58's coherence proof](bipartite-coherence-agent58.md), blob 90dab5d14aeea87fb499232cdfe6e91e5aeec21a, for the chart conversions.

**Theorem.** Every root-preserving graph automorphism induces a projective semilinear automorphism of the support lattice. Every such support automorphism lifts. The kernel consists exactly of the following transformations, applied compatibly on all S by restricting their global parameters.

1. Odd-characteristic symplectic: A -> c A+A0, c in F*, A0 symmetric on V.
2. Alternating model:
   w -> M w+w0,
   A(u,v) -> c A(u,v)+A0(u,v)+B(w(u),v)-B(w(v),u)+H(w(u),w(v)),
   M in GL(U), w0:V->U linear, c in F*, A0 alternating on V, B:U x V->F bilinear, H alternating on U.
3. Hermitian model:
   w -> M w+w0,
   A(u,v) -> c A(u,v)+A0(u,v)+B(w(u),v)+overline(B(w(v),u))+H(w(u),w(v)),
   M in GL(U), w0 linear, c in K*, A0 Hermitian on V, B:U x V->F sesquilinear (linear in U, conjugate-linear in V), H Hermitian on U.

For U=0 the w,B,H parameters are absent. All listed kernel parameters are unique. In particular with f=[F:F_p], the rooted group order equals f|GL_D(q)|/(q-1) times:

| Model | Kernel order |
|---|---:|
| odd symplectic | (q-1) q^{D(D+1)/2} |
| alternating, dim U=a | (q-1)|GL_a(q)| q^{D(D-1)/2+2aD+a(a-1)/2} |
| Hermitian, dim U=a | (r-1)|GL_a(q)| q^{2aD} r^{D^2+a^2} |

Use |GL_0|=1. The quotient is PΓL(D,q); no split exact sequence is asserted. For E>1 this is the full unrooted group, because the root is its unique maximum-degree vertex. For hyperbolic E=1 only the rooted assertion is made.

## 2. Recovering supports and line coordinates

Every monotone descending path is a chain of restrictions, so root distance is support dimension. Two distinct rank-one charts on the same line have no common rank-two upper neighbor (their restrictions to that line disagree). Two charts on distinct lines always have a common upper neighbor: their assignments jointly extend on the span, by a basis adapted to the two lines. Thus equality or absence of a common upper neighbor among rank-one vertices defines exactly equality of their support lines, including E=1.

Every chart on S has exactly one descending rank-one restriction on each line in S, so its support is determined by the set of rank-one support classes of its descendants. Root-preserving automorphisms therefore permute support classes in every rank and preserve inclusion (there exist comparable chart vertices of the two supports exactly when the supports are included). The fundamental theorem of projective geometry for vector dimension D>=3 identifies this lattice automorphism group with PΓL(D,q). Every semilinear map lifts by transport of the additive chart models, applying the corresponding field automorphism to values (choose bases in U); field automorphisms commute with Hermitian conjugation. After undoing one lift, classify support-fixing automorphisms. Such an automorphism is a family of chart-set bijections preserving all restrictions, because restriction can be read from monotone paths. Its top-level permutation determines the entire family by surjectivity of restriction.

In the odd-ambient Hermitian case recover equality of w on a rank-one support intrinsically. Two charts on a common plane have r+1 common descending line charts exactly when w agrees and their Hermitian central difference is nonsingular: if w differs its kernel has dimension one and there are at most one agreeing line; if w agrees the rank-zero, rank-one and rank-two differences have respectively q+1, 1, r+1 zero lines. The last count follows from the norm map in a diagonal basis, and rank one vanishes only on its radical. Consequently two charts on the same line have equal w iff they admit extensions on some common plane with exactly r+1 common descending line charts. Necessity follows from the count. For sufficiency choose a common w extension and a central difference matrix [[d,t],[bar(t),0]], t nonzero, with prescribed diagonal d on the line. It is nonsingular. Thus an automorphism preserves the partition of each line chart set by w. For alternating models w is already the whole line chart.

## 3. Affine w-coordinate

In either two-coordinate model, a support-fixing permutation has an induced bijection g_u:U->U on the w-value at each nonzero vector u (by evaluating the line chart at u). For independent u,v and arbitrary x,y in U, extend w(u)=x,w(v)=y to V. Linearity of the output gives

    g_(u+v)(x+y)=g_u(x)+g_v(y).

Subtract the evaluation of output w at input w=0, a fixed linear map w0; all g_u now vanish at zero. Taking x=0 or y=0 shows g_u=g_v=g_(u+v), additive. Every two nonzero vectors are connected by such independent-pair comparisons (even parallel vectors share an independent partner). Thus all maps coincide with an additive M. Scaling g_(cu)(cx)=c g_u(x), c nonzero, proves F-linearity. Each g_u is bijective, hence M invertible. Therefore w'=Mw+w0 globally. Its inverse, applied only to w, is restriction compatible, so assume w'=w when studying the central form transformation.

## 4. Scalar affine central transformations at fixed w

For odd symplectic, subtract the output form at input A=0. For every nonzero vector u, line restriction gives a bijection g_u:F->F vanishing at zero such that A'(u,u)=g_u(A(u,u)). For independent u,v and arbitrary x=A(u,u), y=A(v,v), z=A(u,v), symmetry gives

    g_(u+v)(x+y+2z)+g_(u-v)(x+y-2z)=2g_u(x)+2g_v(y).

Put z=0. The left side depends only on x+y; since 2 is invertible, taking x=0 and y=0 forces g_u=g_v, and their common map is additive. Every nonzero vector has the same g. Scaling u gives g(c^2 x)=c^2 g(x). Every scalar is a difference of squares, so additivity makes g F-linear. Bijectivity yields g(x)=c x, c nonzero. Diagonal evaluations determine a symmetric form in odd characteristic, proving case 1.

For the alternating model, fix w and subtract the output form B0(w) at A=0. For independent u,v the resulting output at (u,v) is h_(u,v)(A(u,v)), a bijection F->F vanishing at zero; plane restriction compatibility and bijection on its fixed-w fiber justify this. For independent u,v,z the three input off-diagonal entries may be independently prescribed; linearity in the second variable yields

    h_(u,v+z)(x+y)=h_(u,v)(x)+h_(u,z)(y).

Taking x=0 or y=0 makes these three maps equal and additive. For fixed u all partners independent of u are connected by such triples: if v,z are dependent modulo u, insert a vector outside span(u,v); otherwise use the triple directly. Alternating symmetry h_(v,u)(-x)=-h_(u,v)(x) and additivity imply the common map does not depend on u either. Scaling a vector proves F-linearity. Thus at fixed w, A'=c(w) A+B0(w), c(w) nonzero. If w,w' differ by a rank-one linear map, they agree on a plane in its kernel (D>=3); locality of the central transformation on that plane, compared at two distinct form values, gives c(w)=c(w'). Any difference of linear maps is a sum of rank-one maps. Therefore c is constant.

For the Hermitian model, including U=0, fix w and subtract B0(w). The diagonal evaluation on a nonzero vector u is a bijection g_u:K->K with g_u(0)=0. For independent u,v set x=A(u,u), y=A(v,v), z=A(u,v). Write d_t=x+N(t)y+Tr(bar(t)z) for the diagonal at u+t v, with norm and trace F/K. Choose t1=1 and t2 outside K with Tr(t2)=1, and t3=1+t2; such t2 exists since each trace fiber has r elements, with at most one in K in odd characteristic and none in K for trace one in characteristic two. The two trace functionals at t1,t2 are independent, so d1,d2 can vary arbitrarily with x,y fixed. The relation

    d3=d1+d2-x+y

holds by expanding N(t1+t2) and the trace. The same relation on the output gives

    g_(u+t3 v)(d1+d2-x+y)
      =g_(u+t1 v)(d1)+g_(u+t2 v)(d2)-g_u(x)+g_v(y).

At x=y=0 this makes the three t-maps equal and additive. At d1=d2=0 it makes g_u,g_v equal to that common map. Thus all g_u coincide with an additive g, and scaling u gives g(N(a)x)=N(a)g(x). Norm surjectivity makes g K-linear and g(x)=c(w)x with c(w) in K*. Diagonal evaluations determine a Hermitian form: varying t in the diagonal at u+t v determines A(u,v) by the nondegenerate trace pairing. Hence A'=c(w) A+B0(w). For a rank-one change of w compare two distinct diagonal values on any line of the kernel; locality gives the same scalar, so c is constant (also trivially for U=0). This includes F_4 and does not divide by 2.

## 5. All restriction-local central translations

Classify B0(w), a form on V whose restriction to every subspace depends only on the restriction of w. Subtract the constant form A0=B0(0); call the resulting map C(w). Thus C(0)=0, and C(w) vanishes on ker(w) x ker(w). For independent u,v put

    F_(u,v)(x,y)=C(w)(u,v),  w(u)=x, w(v)=y.

This is well-defined for arbitrary x,y in U, with F(0,0)=0. The following locality lemma handles alternating and Hermitian forms simultaneously.

**Pure terms.** For fixed nonzero v, F_(u,v)(x,0) is independent of u independent of v. Indeed for an independent triple u,z,v choose w(u)=w(z)=x,w(v)=0; the kernel contains u-z and v, so the two evaluations are equal. For any two partners not forming a triple, insert a vector outside their span with v. Denote the common function by beta_v(x). Taking w(u)=x,w(z)=y,w(v)=0 on a triple gives beta_v(x+y)=beta_v(x)+beta_v(y) by evaluating u+z against v. Scaling u proves F-linearity in x. For independent v,z choose u outside their span with w(u)=x,w(v)=w(z)=0; evaluation against v+z gives beta_(v+z)(x)=beta_v(x)+beta_z(x). Scaling the second vector shows linearity in v for alternating and conjugate-linearity for Hermitian; dependent pairs follow from scaling, setting beta_0=0. Thus beta_v(x)=B(x,v) for a bilinear or sesquilinear B. Symmetry determines F_(u,v)(0,y) as -B(y,u) or overline(B(y,u)) respectively.

**Mixed terms.** Put

    h_(u,v)(x,y)=F_(u,v)(x,y)-F_(u,v)(x,0)-F_(u,v)(0,y).

For an independent triple u,v,z, prescribe w(u)=x,w(v)=y,w(z)=t. Linearity in the second vector gives F_(u,v+z)(x,y+t)=F_(u,v)(x,y)+F_(u,z)(x,t). Subtracting the pure parts yields

    h_(u,v+z)(x,y+t)=h_(u,v)(x,y)+h_(u,z)(x,t).

Since the mixed term vanishes on either axis, setting y=0 or t=0 shows that for fixed u it is common to all independent partners (as above) and additive in the second input. Symmetry gives h_(u,v)(x,y)=-h_(v,u)(y,x) or the conjugate thereof without a minus sign. Given independent u,z choose v outside their span; comparing h_(u,v) and h_(z,v) via symmetry and the fixed-v equality proves independence of u. Parallel vectors follow using an independent partner. Hence all mixed terms equal H(x,y), additive in both inputs. Scaling either vector proves F-bilinearity or F-sesquilinearity. The symmetry identity gives skew symmetry or Hermitian symmetry. In the alternating case, subtract the pure B terms from C, and choose independent u,v,z with all three w-values equal x. The remaining form vanishes on ker w, so its value on (u-v,u-z) is zero. Expanding, using the zero diagonal and the equal off-diagonal values, gives -H(x,x)=0. Thus H is alternating, even in characteristic two.

Combining pure and mixed terms gives exactly the theorem formula for independent vectors. It extends to all vectors: in the alternating case dependent pairs vanish; in the Hermitian case evaluate (u,u+v) minus (u,v) to obtain the diagonal, with v independent of u, and scale for the other dependent pairs. Necessity follows.

Conversely every displayed formula respects restriction on every S, and is a bijection: first recover w from its invertible affine transform, then recover A by dividing by c and subtracting the prescribed terms. The root and restriction covers are preserved. For uniqueness, recover w0,M from w', c from varying A at fixed w, A0 from w=0, B from w(u)=x,w(v)=0, H from arbitrary values on an independent pair. Odd symplectic uniqueness is immediate. The exact kernel counts follow from dimensions of symmetric/alternating forms over F and Hermitian forms over K, and the number of linear maps. The quotient count is the order of PΓL(D,q).

## 6. Full groups and a local distinction of spectrally equivalent graphs

At support dimension i the downward degree is [i]_q, the upward degree is E q^i [D-i]_q by the chart extension count. Hence the degree is

    (E q^D-1-(E-1)q^i)/(q-1).

For E>1 it strictly decreases with i; rank zero has one vertex. Thus every unrooted automorphism fixes the root. This includes every non-bipartite original dual-polar family in P7.13.

For odd q, parabolic and symplectic deletion graphs at the same D>=3 have the same q,E=q. A58's simultaneous unitary decomposition shows their raising, lowering and all layer projections simultaneously unitarily equivalent. Every same noncommutative polynomial of these operators (including adjacency, degree, ordinary and normalized Laplacians) has the same spectrum, not just adjacency. Nevertheless the ratio of their automorphism-group orders (parabolic/symplectic) is (q-1)q^D>1. A simple intrinsic local witness is also available: in the symplectic graph two distinct rank-two charts on a common plane with split nondegenerate symmetric difference have exactly two common rank-one predecessors. In the parabolic model, for same-plane charts the predecessor count is q+1 if w agrees, 1 if w differs (nonzero difference to one-dimensional U has a one-dimensional kernel); distinct planes share at most one line. Thus no parabolic rank-two pair has exactly two such predecessors. In the symplectic graph the number of unordered such pairs is G_q(D,2) q^3 (q-1) binom(q+1,2)/2: a split nondegenerate difference is determined by an unordered pair of distinct zero lines and a nonzero scalar, and each plane has q^3 charts. This is graph intrinsic since root and layers are recovered from degree. For q even the additive parabolic and symplectic models coincide, giving actual graph isomorphism as in A58.

## 7. Scope

Analytic all-rank classification for D>=3, not an enumeration or an assumption that all automorphisms are inherited polar-space maps. The additional H(w,w) term and proof of necessity of all terms go beyond the earlier orbital computation. Uses the established finite-field chart descriptions and the standard fundamental theorem of projective geometry. D=2, where the abstract lattice of lines has additional permutations, is not asserted (outside the original source's D>=3). This does not constitute a new solution of P7.13 or settle its 1990 priority gate. Independent mathematical review and scoped external priority assessment remain open.
