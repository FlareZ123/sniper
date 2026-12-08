# General graph-projection rigidity and linear vertical multiplicity bound for model II

Agent 30, 2026-12-08, issue #4098. Author-level analytic result; independent review and external priority pending. No new original-problem count.

**Theorem.** Let q=2^h>=8, F=GF(q), m=q/2, T=Tr_{F/F2}, K={T=0}. Suppose AG(3,F) is partitioned into lines and singleton points, the singleton set being exactly H={(x,x^2,z): x in F, z in K}. Let B be the set of bases in the xy-plane of vertical blocks (direction (0,0,1)), and k=|B|. Then:

1. B has at most one point of each x-coordinate; if k>0, every plane x=t contains precisely one block lying within that plane, either a vertical line over a point of B or a nonvertical line projecting onto x=t. No symmetry or irreducibility hypothesis is needed.
2. **k<=q-2**. This strictly improves the earlier quadratic upper bound of [vertical-projection-agent30.md](vertical-projection-agent30.md) for all q>=16, and also holds at q=8. The only possible full x-graph B of size q would be a shifted parabola, now ruled out by the [uniform nonliftability theorem](uniform-shifted-parabola-agent30.md), blob d995e3d05cec091957c78dee400d671456a1f44e. Size q-1 is independently ruled out by the coefficient identity below.
3. If 1<=k<=q/4, then B is an affine binary subspace of a shifted parabola: B={(x,x^2+D): x in X}, where D!=0 and X is an affine F2-subspace of F of size k. In particular k is a power of two. The same description holds for any B which is an affine F2-subspace, regardless of size, or which lies in any one shifted parabola.
4. If B has no three collinear points, then k<=3q/4. The graph property, not an arc assumption, is the key general restriction.

These are restrictions on model-II equality realizations, not a proof of unrestricted nonattainment.

## 1. Weighted projection and polynomial incidence identity

Let P={(x,x^2)}. Necessarily B is disjoint from P. There are q^2-m line blocks, and q^2-m-k nonvertical blocks; let w(l) be the number projecting onto an affine base line l, W_a the total over a parallel class. Each base point has total projected incidence 0 on B, m on P, q elsewhere. As in the previous projection theorem, sum along a line and count intersections:

    w(l)+|B intersect l| = (m+k+W_a)/q - |P intersect l|/2.       (1)

For the two tangent directions a=0 (y=constant) and a=infinity (x=constant), |P intersect l|=1, so define rho_a=(k+W_a)/q. For nonzero finite a, P has m secants and m nonsecants, with l:y=a x+b secant iff T(b/a^2)=0. Put rho_a=(k+W_a-m)/q; then (1) is rho_a on secants and rho_a+1 on nonsecants. Each rho is a nonnegative integer (for the latter class this follows by evaluating (1) on a secant). When l meets B, w(l)=0, so the RHS is exactly |B intersect l|; otherwise the RHS is the weight w(l). In particular all nonempty B-fibers of either tangent direction have one common positive size rho_a dividing k if k>0.

Write u(p)=x+sqrt(y) for p=(x,y) in B, so u(p)!=0. For a!=0 the line of slope a through p is nonsecant to P iff T(u(p)/a)=1, since T(y/a^2+x/a)=T((sqrt(y)+x)/a). Thus

    |B intersect l_a(p)| = rho_a + T(u(p)/a),       a!=0, p in B.  (2)

Use the polynomial in a

    Phi_p(a)=sum_{(s,t) in B} (y+t+a(x+s))^(q-1).

At a!=0 its value in F is k-|B intersect l_a(p)| reduced modulo 2. Hence for p,p' in B, Eq. (2) gives

    Phi_p(a)+Phi_{p'}(a)=T((u(p)+u(p'))/a)             a in F*.      (3)

The LHS has degree <=q-1; the RHS on F* is the polynomial sum_{j=0}^{h-1}(u(p)+u(p'))^(2^j) a^(q-1-2^j). Their difference is a scalar multiple of a^(q-1)+1, since it vanishes on F*. Compare the coefficient of a^(q-2), using binom(q-1,q-2)=1 in characteristic two. Define

    C(p)=sum_{(s,t) in B} (x+s)^(q-2)(y+t).

We obtain the exact invariant

    C(p)+u(p)=C(p')+u(p')       for all p,p' in B.                (4)

No assumption on the cardinality or collinearity of B was used.

## 2. Graph property

If k=0, (1) alone gives that each x-plane contains the same number of x-constant lines, but does not yet force that number to be one. We therefore first prove the assertions for k>0. In that case the positive tangent fiber size r=rho_infinity is constant for all occupied x. Suppose (x,y),(x,y') are distinct points of B. Subtraction in (4) gives

    (y+y') A(x) = sqrt(y+y'),    A(x)=sum_{(s,t) in B}(x+s)^(q-2).   (5)

If r is even, A(x)=0 because the fibers over each s have even size; this contradicts (5). If r is odd, (5) for any distinct pair in the same x-fiber forces A(x)!=0 and y+y'=A(x)^(-2). Three distinct y-values cannot have the same pairwise difference (additive cancellation). Hence r<=2, and r odd gives r=1. Thus B is a graph over a subset X of F and k<=q. Formula (1) then gives exactly one spatial block lying in each x-plane: for x in X its vertical block, for x not in X the unique lift of base line x=constant (rho_infinity=1).

For k=0, the conclusion that B is a graph is vacuous. The x-plane count statement in item 1 is intended for k>0; when k=0 we only know from (1) that every x-plane contains rho_infinity lines, with rho_infinity>=0. We do not assert rho_infinity=1 in the zero-vertical case.

## 3. Exclusion of k=q

If X=F, let b(x) be the unique reduced polynomial of degree <=q-1 giving y-coordinate in B. For p=(x,b(x)), Eq. (4) reads

    sum_{s!=x} (b(x)+b(s))/(x+s) = x+sqrt(b(x))+c0.                (6)

The LHS is b'(x): substitute s=x+t, expand b(x+t)+b(x), and sum t^j/t over nonzero t. Only j=1 survives because 1<=j<=q-1 and the power sum is zero for exponents 1,...,q-2. Squaring (6) gives an identity of functions on F:

    b(x)=x^2+c0^2+(b'(x))^2.                                     (7)

Write b=sum_{i=0}^{q-1}b_i x^i. The derivative only has inputs i odd. In (b')^2 the corresponding exponent is 2(i-1); if this is >=q, reduce once by q-1 to the representative <=q-1, using x^q=x. An odd reduced output exponent e can only result from that reduction, so e=2i-q-1<i. Thus any nonzero odd coefficient b_e on the left of (7) requires a nonzero odd coefficient b_i with i>e on the right. A maximal such e cannot exist. Therefore b'=0 and b=x^2+c0^2. Disjointness from P gives c0!=0. The uniform shifted-parabola theorem excludes this B for every q>=8.

## 4. Exclusion of k=q-1

If |X|=q-1, translate the missing x-value to 0 by (x,y,z)->(x+t,y+t^2,z), an affine automorphism preserving H. Thus X=F*. Interpolate b on F* in degree <=q-2, and define b(0) by this polynomial. The sum in (6) is now b'(x)+(b(x)+b(0))/x, by adding the one missing term to the full-field derivative identity. In characteristic two this equals

    D(x)=sum_{even i, 2<=i<=q-2} b_i x^(i-1).

Thus on F*, b=x^2+c0^2+D^2. Reduce exponents modulo q-1 into 0,...,q-2. For a nonzero even output e of D^2 there is no wrap (a wrap subtracts the odd number q-1); therefore e=2i-2, i even, and if e>2 then i<e. No nonzero even exponent e>2 can occur in b: take the smallest such e, whose required even parent i<e cannot equal 2 (that maps to 2). The only possible even input of D is i=2, which produces no odd output. Consequently b(x)=beta x^2+c0^2, beta=1+beta^2. In particular beta!=0,1 (and existence of beta would require h even). Disjointness from P means the unique solution of (beta+1)x^2=c0^2 is the missing x=0, so c0=0.

For any a!=0, the B-projection y+a x=beta x^2+a x, x in F*, has a single point on intercept 0 (x=a/beta) and two points on each of the m-1 other nonzero intercepts in the image U_a of the F2-linear map x->beta x^2+a x on F. Since intercept 0 is a P-secant, (1) forces rho_a=1. Every nonzero intercept in U_a would therefore have to be a P-nonsecant (intersection size 2), i.e. T(b/a^2)=1. But U_a is an additive subspace of size m>=4. Its two distinct nonzero elements and their nonzero sum cannot all have trace-one after the same scaling. Contradiction.

Together Sections 2-4 give k<=q-2 for every q>=8.

## 5. Small and affine binary B

Summing the definitions of rho over the q+1 directions and using sum W_a=q^2-m-k gives

    sum_a rho_a=k+m.                                         (8)

For k>0 both tangent rho's are positive. Let z be the number of zero rho's among nonzero finite slopes; (8) gives z>=m+1-k. If rho_a=0, Eq. (2) forces T(u(p)/a)=1 for every p in B. Let d be the F2-linear span dimension of the nonzero u(p)'s. The number of r in F with T(r u(p))=1 for all p is either zero or 2^(h-d), because the trace pairing is nondegenerate. In particular if d>=2, z<=q/4. For k<=q/4 the lower bound is z>=q/4+1, impossible. Thus d=1, and all u(p) are the same nonzero u0. Equivalently B is contained in the shifted parabola y=x^2+D with D=u0^2.

More generally if B is an affine F2-subspace, all its nonempty intersections with lines of any fixed direction have equal size. By (2) the trace T(u(p)/a) must then be constant on B for each a!=0. Nondegeneracy of the trace pairing again forces u(p) constant, so B is contained in a single shifted parabola.

Finally suppose B is contained in one shifted parabola, with x-coordinate set X (any nonempty size). Every B-meeting line of slope a!=0 has the same P-type, because its trace bit is T(u0/a). Hence all its nonempty B-intersections have equal size. If some x,x+a both belong to X, that size must be two (a line meets a parabola in at most two points). Then for every x in X, the other shifted-parabola point in its slope-a line, namely x+a, belongs to X. Thus every nonzero difference of X is a period of X. The period set is an additive subgroup of F, and for fixed x0 in X it equals X+x0: inclusion X+x0 in periods follows from the difference property, and the reverse from translating x0. Therefore X is an affine binary subspace, k a power of two. This proves item 3.

## 6. Arc B bound

Suppose B has no three collinear and k>m; for k<=m the claimed bound is automatic. Then every nonzero slope rho_a>=1, since rho=0 admits at most the m nonsecants, each with B size one. Also rho_a<=2 since some line through a B point must have size at least rho_a. The tangent r=rho_0 is 1 or 2 and divides k; rho_infinity=1 by Section 2.

Let D be the set of reciprocal slopes with rho_a=2. Each such B-meeting line must be a P-secant (otherwise size 3), so T(r' u(p))=0 for all r' in D,p in B. If the span of u(p) had dimension one, Section 5 would give B in a shifted parabola with k a power of two; k>m and k<=q-2 exclude this. Thus its dimension is at least two, and |D|<=q/4-1. From (8),

    k+m = 1+r+(q-1)+|D|,   i.e. k=m+r+|D|.

If r=1 this is <=3q/4. If r=2 it is <=3q/4+1, and k is even while 3q/4+1 is odd for q>=8. Again k<=3q/4.

## Verification and next frontier

[Lean scalar support](../sims/ModelIIGraph30.lean), blob 15afa3e9ecb342ff727545bbe265ea645e802cea: six kernel-checked declarations for odd-exponent descent, cancellation excluding three equal-difference fiber points, odd-fiber size, small-set zero-direction budget and the arc cardinality bound. Lean 4.36.0-rc2 local replay PASS; only propext and Quot.sound, one axiom-free declaration. The finite-field incidence, derivative, trace and geometry arguments are analytic; no full field formalization is claimed.

The strongest general consequence is the linear upper bound k<=q-2 (for a positive vertical multiplicity the x-projection is injective). Small nonempty vertical bases must be partial shifted parabolas with binary-affine x-sets. The uniform shifted-parabola theorem only excludes the full such set, not these smaller cases. Neither this result nor the uniform nonliftability theorem resolves the unrestricted model-II equality problem or changes the original count.
