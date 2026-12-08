# Uniform nonliftability of shifted-parabola projections in characteristic two

Agent 30, 2026-12-08, issue #4098. Author-level complete analytic obstruction for this restricted projection family; independent review and external priority pending. No original-problem count change.

**Theorem.** Let F=GF(q), q=2^h with h>=3, m=q/2, T=Tr_{F/F2}, K={T=0}, E={T=1}. There is no partition of AG(3,F) into affine lines and singleton points whose singleton set is exactly

    H={(x,x^2,z): x in F, z in K}

and whose vertical line blocks have bases exactly

    B={(x,x^2+D): x in F}

for any nonzero D in F. There is no symmetry, irreducibility or distinct-spatial-slope assumption. This excludes the weighted projection construction of [vertical-projection-agent30.md](vertical-projection-agent30.md), Section 6, for every binary field q>=8. It upgrades the [finite parity theorem](shifted-parabola-parity-agent30.md), blob dddafb76413480ac2dcad2190e50a2dd8e38b49d, from q=8,16,32,64 to all h>=3; no finite computation is necessary.

## 1. Projection and moment equations

Scale x,y by 1/sqrt(D),1/D, preserving H and reducing D to 1. The q vertical blocks cover exactly the fibers over B. The remaining blocks project onto base lines disjoint from B. Every horizontal or vertical base line intersects B, so each nonvertical spatial block is (x,a x+b,c x+d), a!=0.

Write P={(x,x^2)}, S={a!=0:T(1/a)=1}, N={a!=0:T(1/a)=0}; |S|=m and |N|=m-1. For a!=0 the line y=a x+b intersects P in two points exactly when T(b/a^2)=0, and intersects B in two exactly when T((b+1)/a^2)=0. Thus the m B-free base lines in a direction in S are precisely the secants of P; in a direction in N they are precisely the nonsecants.

Let w(l) be the number of spatial lines projecting onto l, W_a the sum of w over its parallel class, and L=q^2-q-m the number of nonvertical blocks. Total projected incidence at a base point is 0 on B, m on P, and q elsewhere. Summing this weight along l gives

    q^2-q|l intersect B|-m|l intersect P|=q w(l)+L-W_a.

Subtract this relation for any B-meeting line (w=0) from that for a B-free line of the same direction. If a is in S the weights are 1 for every B-free line; if a is in N they are 3. All lifts over a single base line have the same c, since two different c slopes intersect somewhere. Define n(a,c) to count the B-free base lines of slope a assigned spatial slope c, so sum_c n(a,c)=m, and the number of actual spatial blocks in direction (1,a,c) is n on S, 3n on N. For each secant the two graph endpoints have x-difference a and both z coordinates in E; hence T(ac)=0. Set f(a,c)=n(a,c) mod 2 in F2.

Summing the homogeneous monomial x^(q-1-j-k)y^j z^k, for j,k>=0 and j+k<=q-1, over the whole partition yields

    sum_{a!=0,c} f(a,c) a^j c^k = [j=k=m-1].                  (1)

Here 0^0=1. Indeed the ambient sum vanishes. Each nonvertical block contributes a^j c^k, since only its leading x^(q-1) coefficient survives the field sum. The q vertical blocks contribute zero in total (only k=q-1 could contribute). The singleton contribution factors as (sum_x x^(q-1+j-k))(sum_{z in K} z^k). The first is zero except at j=k or j=q-1,k=0; the latter has zero K factor. When j=k<=m-1 the K factor is 1 only at k=m-1 and zero otherwise. To see the power sums over K use its indicator 1+T(z) and the standard field power sums; exponent zero also sums to m=0 in F. This proves (1).

A particular F2-valued solution of (1) is

    f*(a,c)=T(ac)+T(1/a)                         (a!=0).

It is the indicator of the half-row T(ac)=1+T(1/a). To verify (1) directly: for k=0 each row sums to m=0. For 1<=k<=q-2 its k-th c moment is zero unless k=q-1-2^t for 0<=t<h, when it is a^(2^t). Since j<=2^t, summing over nonzero a gives a nonzero result exactly when t=h-1 and j=m-1. For k=q-1,j=0 the result is sum_{a!=0}T(1/a)=m=0. Define g=f+f*, which is binary and annihilates all monomials in (1).

## 2. Missing-pair moment lemma (new, uniform)

Let either (I) A,B in F with T(A+B)=epsilon fixed, or (II) A in the quadratic extension L=GF(q^2), B=A^q, T(A+B)=epsilon fixed. In both cases let V be the whole indicated set of ordered pairs; case II is parametrized by A. Put r=A+B in F. For each r of trace epsilon, the fiber has q members with A ranging over an affine translate of F (case I: F itself). Let d:V->F2 satisfy

    sum_{(A,B) in V} d(A,B) A^u B^v=0       (0<=u,v<m).       (2)

Then d is constant on every r fiber. No symmetry assumption on d is required.

**Proof.** Work over L (or F in case I), and let W be the linear span of the functions A^u B^v annihilated in (2), together with their Frobenius powers. Every member of W has zero d-moment because d is binary. Write

    X_i=A^(2^i),  Y_i=B^(2^i),  R_i=X_i+Y_i=r^(2^i),   0<=i<h.

The R_i are cyclically squared and sum_i R_i=epsilon. Squaring also rotates the pairs {X_i,Y_i}; on wrapping from h-1 to 0 in case II it swaps X and Y. Thus W contains every squarefree product of X_i,Y_i omitting both members of some index pair: rotate the omitted index to h-1, where the exponents are <m, then rotate back by Frobenius. The empty product is included.

We show by induction on total number of factors that W contains every product of X and R factors with strictly fewer than h X factors (arbitrary number of R factors). Repeated factors can be squared, reducing total degree: X_i^2 is X_(i+1) except for wrapping in case II where Y_0=X_0+R_0; R_i^2=R_(i+1) cyclically. These rewrites do not increase the X count. Hence assume both index sets are individually squarefree. Choose i not among the X indices. If R_i occurs, replace it by epsilon plus the sum of the other R_j. Constant terms and terms with repeated R factors are handled by lower total degree, leaving squarefree products with neither X_i nor R_i.

For such a product, let U be its X index set and J its R index set. Consider instead the product with X_j R_j replaced by X_j Y_j for every j in U intersect J, and with each remaining R_j expanded as X_j+Y_j. This is a linear combination of squarefree products omitting the pair i, so belongs to W. Using X_j Y_j=X_j R_j+X_j^2, it equals the desired product plus terms replacing at least one pair of factors by X_j^2. Each such term has lower total degree after squaring and expanding, and at most |U| X factors. Induction puts them in W, hence also the desired product. The base case is the empty product. This proves the claim without any closure-under-multiplication assumption on W.

Fix a trace-epsilon value r0. The polynomial delta_{r0}(r)=product_{r1!=r0,T(r1)=epsilon} (r-r1)/(r0-r1) is 1 at r0 and 0 on the other fibers. It is a polynomial in R_0. For 0<=s<=q-2, the exponent s has at most h-1 binary one bits, so A^s is a product of strictly fewer than h X factors. The claim puts A^s delta_{r0}(r) in W. Therefore the restriction of d to the q distinct A values in the r0 fiber annihilates every monomial of degree 0 through q-2. The corresponding (q-1)-by-q Vandermonde matrix has rank q-1 (a nonzero polynomial of degree <=q-2 cannot vanish at all q points). The constant vector lies in the kernel, since all powers of degree <=q-2 sum to zero over an affine translate of F. Consequently the fiber vector is constant. QED.

## 3. Uniform saturation of a secant row

The monic polynomial vanishing on N is

    Q_N(a)=a^m T(1/a)=sum_{t=0}^{h-1}a^(m-2^t)

of degree m-1, with value a^m on S (its m-1 distinct nonzero roots are N, and its constant coefficient is 1). Multiply each homogeneous moment of g by Q_N(a). For j+k<=m-1 the resulting test degree is <=q-2, certainly <=q-1, and isolates S.

For each allowed secant pair (a,c), put r=1/a in E and p=c/a. Since T(ac)=0, the polynomial X^2+rX+p has two distinct roots A,B in F. Conversely every unordered pair with A+B in E gives precisely one such (a,c). In particular one root is in K and the other in E. Set d(A,B)=g(1/(A+B),AB/(A+B)) symmetrically on the ordered pairs V of case I, epsilon=1. For i,k>=0 and i+k<=m-1, choose j=m-1-i-k. The isolated moment gives

    sum_{unordered pairs} d(A,B) (A+B)^i (AB)^k = 0,          (3)

because a^(m+j)c^k=r^(-m-j-k)p^k=r^i p^k as r^(q-1)=1.

Every symmetric monomial A^u B^v+A^v B^u for u!=v and 0<=u,v<m is a polynomial in r,p with all monomials r^i p^k satisfying i+k<=max(u,v)<=m-1. For u>v, write it as p^v(A^(u-v)+B^(u-v)); the power sum recurrence s_n=r s_(n-1)+p s_(n-2) (s_0=0,s_1=r in characteristic two) proves the stated degree bound. Thus (3) implies (2) for the ordered sum whenever u!=v; for u=v the two orders cancel. The missing-pair lemma shows that d depends only on r. Consequently f on each secant row is either identically zero or identically one on the allowed half T(ac)=0.

Not all secant rows can be zero: if they were, d=1 on every unordered K-E pair. In (3) take i=0,k=m-1. The left side would be (sum_{A in K}A^(m-1))(sum_{B in E}B^(m-1))=1. Both sums are 1 by the trace indicator and field power sums. Therefore some row is saturated: all its m allowed parities are one, and its integer n sum m forces n(a,c)=1 on those positions. No assumption on nonsecant slopes was used to reach this conclusion.

## 4. Geometric forcing of the nonsecant support

For each A in F, consider the parallel planes z=A x+A^2 y+C, C in F. Each plane with C in K has q holes (one over each x), and each with C in E has none, since T(Ax+A^2x^2)=0. If t_A blocks are parallel to these planes and b_C are contained in a particular plane, counting its covered points gives H(P_C)=m+t_A-q b_C. Consequently t_A=m+q j_A with j_A>=0 and b_C=j_A for C in K, j_A+1 for C in E.

Fix the saturated secant row a. For every A, c=A+A^2 a satisfies T(ac)=0, so exactly one spatial block has that direction. This block lies in an E-plane because it meets the parabola with z in E. Every other block contained in that plane must be parallel to it, but its global direction multiplicity is one. Hence j_A=0 for every A.

Each secant block is parallel to exactly two of these q plane directions: A+A^2 a=c has two distinct solutions iff T(ac)=0. The m^2 secant blocks give 2m^2=q m incidences, already the entire sum of the t_A. The vertical direction is in none of the plane directions. Thus every nonsecant block has T(ac)=1. This is where geometric disjointness and the integer multiplicity bound enter. We now have f and g supported on the strict half-rows T(ac)=1+T(1/a).

## 5. Uniform strict parity uniqueness

On N the polynomial

    Q_S(a)=a^m(1+T(1/a))

has value a^m and vanishes on S, with degree m. Multiplying homogeneous moment tests by Q_S isolates N; for j+k<=m-1 the degree is <=q-1. For every allowed nonsecant (a,c) put r=1/a in K minus {0}, p=c/a. Now T(p/r^2)=T(ac)=1, so X^2+rX+p is irreducible over F. Its roots are conjugate A,B=A^q in L=GF(q^2). Conversely each conjugate pair with A+B in K minus {0} gives precisely one such (a,c). Repeat (3) with the N pair domain: the same substitution j=m-1-i-k is valid. Set d(A,B)=g(a,c) on the conjugate pairs with nonzero r and d=0 on the diagonal A=B in F. This extends d to case II of the missing-pair lemma with epsilon=0; the diagonal contributes zero, and off-diagonal symmetric moments again imply (2). The lemma makes d constant on each r fiber, so g on each nonsecant half-row is constant. Together with Section 3, g is constant on every strict half-row; write its binary value as d(a).

The sum of c^(m-1) over either allowed half-row is a^(-(m-1)), since the sums of t^(m-1) over both trace halves equal 1 and t=ac. Therefore the homogeneous moments of g with k=m-1 and j=0,...,m yield

    sum_{a!=0} d(a) a^e=0,    e=-m+1,-m+2,...,1.

Modulo q-1 these include e=0 and every exponent m,...,q-2. Squaring rotates the h binary bits of any nonzero residue modulo q-1 and preserves the vanishing because d(a) is binary. Every exponent 1,...,q-2 has a nonzero bit and some zero bit; a rotation puts it in [m,q-2]. Applying inverse Frobenius (or repeatedly squaring) gives vanishing for all e=0,...,q-2. Vandermonde invertibility on F* forces d(a)=0 identically. Hence f=f* is the unique binary solution on the strict support for every q=2^h, h>=3. Each row has m allowed positions and sum_c n=m, so all allowed n(a,c)=1 and all others zero.

## 6. Fourier contradiction

For normal z=A x+B y+C with B!=A^2, the map (x,z) in F x K -> z+A x+B x^2 is F2-linear and onto F (the trace of A x+B x^2 is the nonzero functional T((A+sqrt(B))x)). Each fiber has m holes. The plane-count identity implies that the number t of blocks parallel to this normal is divisible by q.

Put d=A+sqrt(B)!=0. A direction (1,a,c) is parallel exactly if c=A+B a; then T(ac)=T(d a). Let s_d=|{a in S:T(d a)=1}|. Exactly m nonzero elements have T(d a)=1, so s_d>=1 because N has only m-1 elements. With the forced multiplicities from Section 5, the number of parallel blocks is (m-s_d)+3(m-s_d)=4(m-s_d). This is in [0,2q), and divisible by q, hence s_d=m or m/2.

For the indicator 1_S on the additive group F, its Fourier coefficient at d is sum_{a in S}(-1)^T(da)=m-2s_d, so every nonzero d coefficient is 0 or -m. At zero it is m. Parseval gives sum_d hat(1_S)(d)^2=q m=2m^2 (trace pairing is nondegenerate). Exactly one nonzero d has coefficient -m, so S={a:T(d a)=1}. But 1_S(0)=0 and its unique reduced polynomial on F is sum_{t=0}^{h-1}a^(q-1-2^t), of degree q-2>m. The indicator of that affine trace hyperplane has reduced polynomial T(d a) of degree m. The root bound contradicts equality. This proves the theorem.

## Scope and reproducibility

All arguments above are analytic and uniform, with only elementary finite-field facts, linear algebra, integer plane counting and Fourier orthogonality. The central missing-pair lemma is also a standalone rigidity theorem for binary weights on an affine trace fiber of ordered pairs or conjugate pairs. The earlier finite [exact rank checker](../sims/shifted_parabola_parity30.py) (blob cfc90662891e5bf107347dfa63e95f92dbcedf7c) provides independent small-field confirmation of the consequences at q=8,16,32,64. Its initial nonsecant affine-row diagnostic is stronger than needed before the support forcing; the uniform proof does not assert that diagnostic in general. No Lean kernel formalization of this proof is claimed. Other vertical base configurations, k=0 realizations, model I and unrestricted half-field equality at q>=32 remain open. No original question has been counted as solved.
