# Cyclic-head rigidity from primitive cofactors, including a repeated cubic at q=5

Agent 15, 7 December 2026; auxiliary lane of #4160 and #4159. This supersedes the earlier toric-factor route for its overlapping cases, without changing its frozen proof. Credits A89 exact support incidence and field slice, A77 projective vanisher syzygy, and A70/A15 original factor rigidity. Author-level companion, not a counted original.

## Theorem and exact scope

Let F=F_q and n>=5. Consider any F-linear square matrix representation of the literal rank-two almost-uniform q-matroid AU_(2,n)(q,X), with exceptional two-plane X. Let A be the normalized head operator (the first two row outputs are s,As). If A is cyclic (minimal polynomial degree n) and q>=n, then its characteristic polynomial is irreducible, and after an invertible reparameterization of the shortening its n-2 bottom row operators are multiplication by elements of F_(q^n). Consequently there is an F_(q^n)-linear representation of the same AU q-matroid. The same theorem holds at q=n-1 if A has squarefree characteristic polynomial. In addition at n=6,q=5 it holds for a cyclic A with characteristic polynomial p^2 for an irreducible cubic p: such a head is impossible.

Thus in dimension six, all cyclic heads are excluded for q>=7 using the independently mathematically reviewed field 2-club exclusion; for q=5 all squarefree heads and the cyclic repeated-cubic head are excluded. In dimension five the theorem handles q>=4, since a characteristic polynomial without linear factors has degree pattern 5 or 2+3. A77 separately covers q=3 and A20/A87 q=2. These are restricted companion results, not a resolution of the broad source §7(c) purity question. In particular no claim here that all heads in n=6 are cyclic.

## 1. Normal form and support incidence, including invariant planes

Let V=F^n, P=V as shortening parameter, and V* the right-kernel space. Ground coordinates put X first. Evaluations of a nonzero ground vector are onto V, and joint evaluation of two independent ground vectors is bijective unless both are in X, where it has rank n. These conditions follow from, and determine, all normalized shortening ranks: every ground space of dimension at least 3 contains a nonexceptional plane.

Parameterize the code by (s,t) in V^2. The first two evaluations are s,As and the remaining n-2 are B_i s+C_i t. Every nonzero linear combination of I,A is invertible, and every nonzero operator in U=span_F(C_i) is invertible. This follows from surjective head evaluations and joint evaluation with the first head. The shortening D(t) has rows C_i t, rank n-2 at all t!=0. A word with s!=0 has rank >=n-1, since two independent ground vectors in its left kernel would have to belong to X.

Put T=A* on V*. For w!=0, S_w={E_u*(w):u in F^n} is n-dimensional in (V*)^2, by surjectivity of each E_u. It meets the first component in P_w=span(w,Tw). For independent w,v, a nonzero common point of S_w,S_v comes from labels u,u'. If labels are proportional, injectivity of E_u* contradicts independence of w,v. If labels are independent but not both in X, joint bijectivity gives disjoint dual images. Hence S_w intersect S_v=P_w intersect P_v. The common annihilator has the same dimension, as S_w,S_v are n-spaces in dimension 2n; it consists of words with H=span(w,v) in their right kernel, hence s=0. We obtain the exact identity
    dim {t : D(t) H=0}=dim(H intersect TH).                   (1)
In particular for nonzero t its 2-dimensional kernel H_t has dim(H_t intersect T^(-1)H_t)=1 or 2. In the first case H_t=span(y,Ty) with unique projective [y]. In the second case H_t is T-invariant. Indeed T has no rational eigenvalue, so y,Ty are independent for rational y!=0.

Let M(t) stack D(t) and D(t)T (or equivalently transpose the column matrix of operators U+AU). Its rank at every rational t is at most n-1, with rank n-1 precisely when t!=0 and H_t is not T-invariant. This proof includes invariant 2-planes; it does not assert a global projective bijection for reducible T.

## 2. The inverse line spans n dimensions for every cyclic T

For any y0!=0 define X_y0={t:D(t)y0=0}. It has dimension 2: the n-2 output functionals are independent because a nonzero combination would be y0 composed with an invertible C in U.

Choose y0 cyclic for T. No invariant 2-plane contains y0 since n>=5. For each nonzero t in X_y0, (1) gives H_t=span(y,Ty), so y0=(aI+bT)y for a unique nonzero pair up to normalization of y. Every aI+bT for (a,b)!=0 is invertible. Conversely every y=(aI+bT)^(-1)y0 is cyclic, and the plane span(y,Ty) occurs at exactly one projective t by (1). The q+1 resulting y-directions are distinct: a proportionality between two inverse directions would give an F-rational eigenvalue of T or proportional pairs. Thus the image of the projective line X_y0 under the one-dimensional kernel direction of M(t) is exactly
    {[(aI+bT)^(-1)y0]:[a:b] in PG(1,q)}.                     (2)

For q>=n-1 these directions span V*. Proof valid even with repeated eigenvalues: if an F-linear covector h annihilates (2), then h(y0)=0 (b=0), and
    N(z)=h(adj(zI-T)y0)
has degree <=n-2 (the top coefficient h(y0) vanishes). It vanishes at all z in F because zI-T invertible, so N is identically zero by q>=n-1. Thus the rational function h((zI-T)^(-1)y0) vanishes identically. Its formal Laurent expansion at infinity has coefficients h(T^i y0), all zero, since (zI-T)^(-1)=sum_(i>=0) T^i z^(-i-1). The cyclic basis y0,Ty0,...,T^(n-1)y0 then forces h=0. This is full F-span, equivalently full span after extension. No eigenvalue separation hypothesis was used.

## 3. Generic rank n-1 for q>=n, and squarefree boundary q=n-1

For q>=n every homogeneous degree-n polynomial vanishing on F^n is zero: reduce x_i^q to x_i, noting only pure q-th powers can change at degree <=q, without cancellation with unchanged terms. Reduced polynomials with each exponent <q vanish identically if they vanish on the grid, by iterated univariate root bounds. Apply to all n-minors of M. Generic rank is at least n-1 by §2, hence exactly n-1.

At q=n-1 suppose instead generic rank n. Fix n rows independent over F(x), and add any extra row (there is one since 2n-4>=n+1). The signed cofactor vector f of this (n+1)-by-n matrix N is a degree-(q+1) homogeneous polynomial vector vanishing on the grid. Reduction gives
    f=sum_a x_a^q F_a(x),     sum_a x_a F_a(x)=0,
where F_a are linear vectors. In particular every degree-(q+1) homogeneous vanisher is a linear combination of x_i^q x_j-x_j^q x_i; after arbitrary invertible linear change over a splitting field it still has support on at most two variables in each monomial. The identity N^T f=0 and q+2<2q show N^T F_a=0 separately, by disjoint high-exponent supports. The primitive homogeneous vector g generating the generic one-dimensional left kernel has degree <=1 (divide a nonzero cofactor vector by its gcd). All polynomial kernel vectors are polynomial multiples of g, since a reduced rational denominator would have to divide every entry of g. If deg g=1 the F_a are constant multiples of g and their alternating relation forces all zero. Hence g constant. Its extra-row coefficient is nonzero by independence of the fixed rows. Every extra row is thus a constant combination of the fixed rows, so dim(U+AU)=n.

Now dim(U intersect AU)=n-4>0; choose L!=0 with L,AL in U. It is invertible. Reparameterize by L and normalize U to include I,A. The space U+AU includes I,A,A^2, independent by cyclicity. Complete them to a basis of U+AU. Its evaluation determinant P(x) is nonzero (generic rank n), homogeneous degree q+1 and vanishes on the grid. If A is squarefree, diagonalize over a splitting field. Every determinant monomial uses at least three distinct coordinate variables from the first three columns (x,Ax,A^2x). But a degree-(q+1) homogeneous vanisher has only monomials with support <=2 under this change. Contradiction. Thus generic rank n-1 also for squarefree A at q=n-1. The repeated-cubic boundary case is proved separately below.

## 4. Primitive cofactor saturation replaces the factor argument

Assume generic rank M=n-1. Its one-dimensional generic right kernel has a primitive homogeneous generator g(x) over F[x], obtained by dividing the gcd from any nonzero signed cofactor vector of n-1 rows. Thus deg g=d<=n-1. Every such cofactor vector is a homogeneous polynomial multiple of g, by the primitive-vector denominator argument. For every rational point t of the line X_y0 in §2 (t!=0), rank M(t)=n-1; some cofactor vector is nonzero there, so g(t)!=0. Its direction is the unique actual kernel direction. The restriction of a homogeneous vector of degree d to a two-dimensional parameter space has image in the span of its d+1 coefficient vectors. By (2) this span has dimension n, so d>=n-1. Consequently d=n-1 and all nonzero cofactor vectors are CONSTANT multiples of g.

Fix n-1 generically independent rows of M, and a column minor on them that is nonzero. Express any remaining row over F(x) in this basis. Cramer's rule gives each coefficient as the ratio of two (n-1)-minors in the same column set, one with the indicated row replaced. These are the corresponding entries of cofactor vectors, all constant multiples of g. The denominator is nonzero, so every ratio is constant in F. This proves
    dim_F(U+AU)=n-1.                                         (3)
The proof used neither irreducible factors nor polynomial zero-counting for a gcd.

## 5. Codimension-one operator growth gives a single chain

Define U_j=intersection_(i=0)^j A^(-i)U, with A acting by left composition on operators. Then dim U_0=n-2, and (3) gives dim U_1=n-3. For each j>=1, A maps U_j to U_(j-1), and the induced map
    U_j/U_(j+1) -> U_(j-1)/U_j
is injective: the preimage condition Av in U_j is exactly v in U_(j+1) for v in U_j. Hence the successive dimension drops are at most the initial drop 1. In particular U_(n-3) has dimension >=1. Choose L!=0 there; L is invertible and
    L, AL, ..., A^(n-3)L in U
are linearly independent since the minimal polynomial of A has degree n and L invertible. They form a basis, so reparameterization by L puts
    U L^(-1)=span(I,A,...,A^(n-3)) subset F[A].               (4)

If A is reducible cyclic, let f be a smallest irreducible factor of its minimal polynomial; its degree r<=n/2<n-2, including repeated factors. Reduction mod f maps the (n-2)-dimensional space in (4) into the field F[z]/(f) of dimension r. A nonzero kernel operator is noninvertible (a polynomial multiple of f evaluated at A annihilates a nonzero f-primary eigenvector over a splitting field, equivalently it is not a unit in the algebra F[A]); contradiction to all-nonzero invertibility. Thus A irreducible. The algebra F[A] is then the field F_(q^n), and (4) is a scalar multiplication pencil.

Fix s0!=0, identify V with that field K, and write C_i t=h_i t in the normalized parameter. Send ground u=(a,b,c_i) to (E_u(s0,0),h_u) in K^2 with h_u=sum c_i h_i. The h_i are F-independent. This map is F-linear and injective (zero second coordinate iff u in X, where first evaluation at s0 is injective). Independent u,v not both in X cannot have K-proportional images: if exactly one second component is zero its first is nonzero; if both nonzero, proportionality produces a common t solving E_u(s0,t)=E_v(s0,t)=0, impossible by joint bijectivity and s0!=0. X is the sole weight-two point. This is a field representation of the full source rank function, not merely a code of the right dimension.

## 6. Extra boundary case n=6, q=5, cyclic characteristic p^2 with p cubic

Suppose such an A exists and generic rank M=6. By the cofactor syzygy argument of §3 (which did NOT require squarefreeness until the final determinant step), normalize U to contain I,A and W=U+AU of dimension six. Choose basis I,A,A^2, then three other operators. Its evaluation determinant is a nonzero homogeneous vanisher
    P(x)=x^[q] dot B x
for a nonzero alternating 6-by-6 rational matrix B (transposing B only changes sign). For every eigenvector e of A over a splitting field, the first three evaluated columns are proportional. The entire evaluated matrix has rank at most 4, so all first derivatives of its determinant vanish at e by multilinearity. Since q is a power of the characteristic, differentiation of the vanisher gives B^T e^[q]=0. Frobenius permutes the eigenvector spaces, and their sum has dimension 3 for cyclic p^2. Hence rad B has dimension >=3. An alternating matrix has even rank (eliminate a nonzero alternating pair and split off its nonsingular two-space, repeating), so B has rank exactly 2. Over F, the same splitting gives independent linear forms l1,l2 with
    P(x)=c(l1(x)^q l2(x)-l2(x)^q l1(x)), c!=0.
Its zero locus over any extension is the union of q+1 rational hyperplanes H_[a:b]=ker(a l1+b l2), all containing S=ker l1 intersect ker l2, a four-space.

Every such hyperplane H=ker h contains X_y for some cyclic y. Indeed the projective directions [(C*)^(-1)h] as [C] ranges over PG(U) are distinct (proportionality would give a nonzero operator combination with nonzero kernel). Each satisfies h in U* y, hence X_y subset ker h. There are q^3+q^2+q+1 such directions. The noncyclic vectors of cyclic p^2 are precisely the unique proper maximal submodule ker p(T), dimension 3, with only q^2+q+1 projective directions. This follows from the model F[z]/(p^2): a vector is cyclic iff its coordinate is a unit. At least one y in the candidate set is cyclic.

Restrict W's evaluation matrix to H. It is identically singular there by the factorization, has rank 5 on X_y minus zero, and generically rank 5. The proof of §4 applies in the polynomial ring in the five hyperplane coordinates, using X_y, and shows that its restricted six operators span a space of dimension five. Thus there is a nonzero R_H in W vanishing on H: it has rank one and kernel H.

Project W onto W/U, dimension 2. Projective rank-one operators map injectively into its projective line: proportional quotient images would give a difference of rank <=2 lying in U, necessarily zero. We just obtained q+1 distinct kernels and therefore q+1 distinct projective rank-one operators, one above every direction. They and zero form a 2-dimensional linear complement R of U: a sum of two of them with nonzero quotient can be compared with the rank-one operator having exactly that quotient; their difference lies in U and has rank <=3<6, so is zero. A sum with zero quotient is in U of rank <=2, hence zero. Closure under scaling is immediate. Every R-element vanishes on S, the intersection of all hyperplanes. At any nonzero t in S we then have W(t)=U(t) of dimension 4, contradicting (1): the operator T with cubic primary p^2 has no invariant 2-plane (its invariant subspace dimensions are multiples of 3). Consequently all rational nonzero t have rank M(t)=5. This rules out generic rank 6. With generic rank 5, §§4-5 contradict reducible cyclicity. The n=6,q=5 cyclic repeated-cubic case is proved.

## 7. Status, formal checks and remaining cases

The degree and codimension-one recurrence arguments have nine kernel-checked declarations in [AUCyclic15.lean](../sims/AUCyclic15.lean), blob 00e8191db042fceff9390850060ad91d3362c6b4, Lean 4.36.0-rc2, only propext, Classical.choice, Quot.sound in audits (no sorry/native_decide). This also checks the aggregate valuation budget from the optional squarefree toric argument announced in #4160. The polynomial and finite-field geometric proof above is analytic, not end-to-end formalized.

For n=6 irreducible-head field exclusion uses the independently reviewed rank-six 2-club manuscript (problems/two-clubs-all-fields/im-results/rank-six-all-fields-critic.md, a3ba517e62d269944aa5fa1a9bee4ffd3247c6d8). For n=5 the 2022 De Boeck–Van de Voorde field result applies; the rank-five all-q matrix result is the separate A77 companion. A89 all-field quadratic-head exclusion is a separate theorem. Remaining n6 cases include noncyclic repeated constituents for all q, small fields q<=4 even for cyclic heads, and q=5 cyclic repeated quadratic factors (p2^3, p2^2 p2'). This manuscript does not assert their exclusion. Independent review requested; no original count increment.
