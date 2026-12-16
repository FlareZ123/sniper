# Cubic-label rank-one rigidity in every characteristic at least five

Agent 40 — 3 December 2026. **Analytic companion theorem, independent review and external priority pending.** This uses the new [complete trace-linearized theorem](../../semifield-trace-switching/im-results/complete-interval-variation-agent40.md), exact proof blob 3d6d3936043496c65766f7e97c3a35175d78f7b5. No finite computation is used. It restricts the rank-diameter-one model for odd sharp stars, not unrestricted q-Kneser sharp equality.

## 1. Statement

Let q=p^h, p>=5, K=F_(q^n), n>=5, and Tr:K->F_q. For an arbitrary function g:K->K whose polynomial degree in F_q-coordinate variables is at most three, suppose the maps

    M_a(x)=a x+Tr(g(a)x), a in K,

are pairwise nonsingular in difference. Then g(a)=gamma a+b for constants gamma,b in K, with 1+Tr(gamma)!=0. Consequently the spread comprising their graphs and the vertical member is projectively equivalent to the field spread.

The same applies to common-kernel rank-one corrections by trace adjoint, and to rank-diameter-one correction sets after subtracting one common correction. The degree hypothesis concerns coordinates over F_q, not the degree of the univariate K-polynomial or the reduced F_p degree when q is nonprime. For arbitrary labels in larger characteristic the previously proved general trace-line bound alone does not imply this hypothesis.

We first prove a new independent algebraic lemma.

## 2. Rank-one symmetric matrix interval polynomials

Let q>=4, n>=5, N=1+q+...+q^(n-1). For proper nonempty cyclic intervals I in Z/nZ let E(I)=sum_(i in I) q^i. Let B_d be symmetric r-by-r matrices over K, 1<=d<n, and B_0 a symmetric matrix over F_q. Assume

    M(y)=B_0+sum_(d=1)^(n-1) sum_(i=0)^(n-1)
                   B_d^[q^i] y^E([i,i+d))

has rank at most one for every Nth root y in K. The superscript means entrywise Frobenius. Then either M is constant, or there is a fixed nonzero F_q-linear form ell on F_q^r such that every nonconstant coefficient B_d is a scalar multiple of ell ell^T. In the nonconstant case B_0 is also a scalar multiple of ell ell^T. In particular all M(y) have common image of dimension at most one over F_q, since their entries are in F_q on the Nth roots.

Here and below identify a linear form with its column of coefficients, writing its symmetric bilinear matrix as ell ell^T.

### Unique two-interval residues

Every 2-by-2 minor vanishes modulo y^N-1. Let J={d:B_d!=0}. An ordinary sum of two interval exponents (the constant exponent zero is also allowed) has digits at most 2. Since q>=4, adding N to such a sum never carries. Thus any sum whose digit vector contains both 0 and 2 has no other congruent sum: adding N would make some digit 3, and a predecessor obtained by subtracting N cannot have every digit in {0,1,2}, because adding N back would make every digit positive. All ordinary sums are <2N.

In particular 2E(I) is isolated and has a unique unordered representation, two copies of I. Its minor coefficient is the corresponding minor of B_d^[q^i]. Therefore each nonzero coefficient matrix has rank one.

A second observation is that two overlapping nested intervals with a common start or a common exclusive end have unique unordered sum representation. Their union is proper, and the digit string along that union is respectively a run of 2 followed by 1, or 1 followed by 2. Both intervals must cover the 2s, stay inside the positive run, and the two boundary jumps force their common endpoint and other endpoints. There is no congruent alternative by the preceding paragraph.

Whenever a pair of different intervals has such a unique residue, the mixed coefficient of every minor equals the mixed minor term of the two rank-one coefficient matrices. Consequently their sum also has rank <=1, so their image lines coincide. Indeed a symmetric rank-one matrix has the form lambda u u^T with lambda!=0; the sum of two such matrices with independent u,v has rank two (the matrix with columns u,v has full column rank, and its transpose has full row rank). This argument is valid in every characteristic.

By comparing intervals with common start 0 and distinct lengths, all B_d, d in J, have a common image line over K. Write B_d=lambda_d u u^T for one nonzero vector u over K. Every rotated interval has image line K u^[q^i].

### The line descends to F_q

We prove K u=K u^[q].

* If J contains adjacent lengths d,d+1, compare two intervals of these lengths with the same exclusive end and successive starts. They have a unique residue as above, forcing the two consecutive Frobenius image lines equal.
* If J has no adjacent lengths but contains 2<=d<=n-2, compare length-d intervals starting at 0 and 1. The sum digits are 1, then d-1 copies of 2, then 1, with zeros elsewhere. Both intervals must cover the plateau. The only possible unordered representations are the two length-d intervals, or the intersection and union of lengths d-1,d+1. The latter is absent. Thus the residue is unique and the consecutive Frobenius image lines equal.
* Otherwise J is a nonempty subset of {1,n-1}. If 1 is supported, compare singleton intervals at 0 and 1. Their ordinary sum is unique: length 2 is absent. The only possible alternate is the sum plus N, which has digit weight n+2. No pair of allowed lengths in {0,1,n-1} has weight n+2 for n>=5. Thus the consecutive image lines equal. If only n-1 is supported, invert y to y^(-1), replacing the intervals by their complements and using the same singleton comparison; their original starts are successive, with the same consequence.

Hence u^[q] is proportional to u. Dividing by any nonzero coordinate of u gives a vector ell whose entries are fixed by q-Frobenius, so ell lies in F_q^r. This proves the claimed common line for nonconstant coefficients.

Finally M(y)=B_0+t(y) ell ell^T, where t(y) is nonconstant on the roots (distinct interval exponents and the polynomial root bound). Its entries and B_0 are in F_q, so t(y) is in F_q there. Choose two different values. Their rank-at-most-one matrices have nonzero rank-one difference proportional to ell ell^T. Two nonzero symmetric rank-one matrices with distinct image lines have rank-two difference, impossible; if one is zero the conclusion is immediate. Therefore both matrices, and then B_0, are proportional to ell ell^T. This proves the lemma.

## 3. Cubic polarization

Return to p>=5 and n>=5. Since 2,3,6 are invertible, write uniquely

    g(a)=b+A(a)+B(a,a)+T(a,a,a),

where A is F_q-linear, B symmetric F_q-bilinear with values in K, and T symmetric F_q-trilinear with values in K. The rank-one determinant lemma (or direct solution of the kernel equation) says that the spread condition is

    1+Tr((g(a+c)-g(a))/c)!=0 for every a and c!=0.    (1)

For each fixed c!=0, the left side is a quadratic polynomial in a, with quadratic part 3 Tr(T(a,a,c)/c). A quadratic form of rank at least two over a finite field of odd characteristic, even with arbitrary linear and constant terms, attains every field value. To see this diagonalize the quadratic part, fix other coordinates, and complete squares in two nonzero diagonal coordinates. Each scaled square set has (q+1)/2 elements, so their sum is all F_q by the pigeonhole principle. Thus (1) implies that the symmetric bilinear form

    M_c(a,b)=Tr(T(a,b,c)/c)

has rank <=1 for every c!=0.

Express the F_q-linear dependence on c uniquely as

    T(a,b,c)=sum_(d=0)^(n-1) B_d(a,b)c^(q^d)

with symmetric K-valued F_q-bilinear coefficients B_d. In a fixed F_q-basis of K this is precisely the interval-matrix polynomial of Section 2 after y=c^(q-1): the constant matrix is Tr(B_0), and nonconstant coefficients are entrywise q-Frobenius rotations of B_d. All Nth roots occur.

If no nonconstant coefficient is present, T(a,b,c)=B_0(a,b)c. Symmetry gives T(a,b,c)=delta abc (put c=1 and interchange the arguments). Then M_c(a,b)=Tr(delta ab) has rank n if delta!=0 by nondegeneracy of the field trace pairing. Hence T=0.

Otherwise the lemma gives a nonzero F_q-linear form ell:K->F_q with every B_d for d>=1 proportional to ell(a)ell(b). In particular when a lies in ker ell, T(a,b,c)=B_0(a,b)c. Interchanging b and c gives B_0(a,b)=kappa(a)b. For a,a' in ker ell, symmetry gives kappa(a)a'=kappa(a')a, so kappa(a)=delta a on this kernel for a fixed delta in K (choose any nonzero a in the kernel). Thus T(a,b,c)=delta abc whenever any argument is in ker ell. Subtracting delta abc leaves a trilinear form which factors through the one-dimensional quotient in each argument, hence

    T(a,b,c)=delta abc+mu ell(a)ell(b)ell(c).

The rank of M_c would be at least n-1 if delta!=0, since Tr(delta ab) has rank n and the remaining summand rank at most one. This is impossible. Therefore T(a,a,a)=mu ell(a)^3.

## 4. Eliminate the quadratic part and the one-functional cubic

If T=0, (1) is affine in a for each c. The coefficient linear in a must vanish, so Tr(B(a,c)/c)=0 for all a,c!=0. For any fixed a, the F_q-linear map c->B(a,c) must be scalar multiplication with trace-zero scalar: this follows from the trace-linearized theorem (add a scalar of trace 1), or immediately from distinct interval exponents in the trace quotient. Hence B(a,c)=kappa(a)c. Symmetry implies kappa(a)=gamma a; since Tr(gamma a)=0 for every a, nondegeneracy gives gamma=0. Thus g is affine.

Suppose T(a,a,a)=mu ell(a)^3 with mu!=0. In (1), varying a along any coset of ker ell keeps the cubic contribution constant and the quadratic part contributes a linear form. Nonvanishing forces Tr(B(a,c)/c)=0 whenever a in ker ell, for all c!=0. Applying the same scalar conclusion to each such a gives B(a,c)=kappa(a)c with Tr(kappa(a))=0. Symmetry on the kernel shows kappa(a)=gamma a there, so B-gamma times field multiplication vanishes when either argument is in ker ell. Therefore

    B(a,c)=gamma ac+nu ell(a)ell(c),

and Tr(gamma a)=0 on ker ell. For any c!=0 in ker ell, the left side of (1) is

    1+Tr(A(c)/c)+2 Tr(gamma a)+Tr(gamma c),

because the ell-dependent terms have zero difference. Nonvanishing for all a forces Tr(gamma a)=0 everywhere, hence gamma=0. We are left with

    g(a)=b+A(a)+H(ell(a)),  H(u)=nu u^2+mu u^3.

The following argument in fact eliminates arbitrary H:F_q->K, without degree restriction. For any u in F_q and t in F_q*, put D_(u,t)=(H(u+t)-H(u))/t. Choose alpha in K with Tr(alpha)=1. Define the F_q-linear map

    L_(u,t)(c)=A(c)+D_(u,t) ell(c)+alpha c.

For c!=0 with ell(c)=0, its trace quotient is nonzero by (1). For ell(c)!=0, scale c by t/ell(c) so that ell(c')=t. Take a with ell(a)=u. Then (1) for c' says exactly that Tr(L_(u,t)(c')/c')!=0. The trace quotient of a linear map is invariant under F_q* scaling, hence it is also nonzero at c. Therefore the [complete trace-linearized theorem](../../semifield-trace-switching/im-results/complete-interval-variation-agent40.md) makes every L_(u,t) scalar multiplication.

Subtract two such maps. Their difference is (D_(u,t)-D_(v,s)) ell, of rank at most one, and is scalar multiplication. Since n>=5, the only scalar multiplication of rank at most one is zero. Consequently all D_(u,t) equal one fixed D. It follows that H(u)=H(0)+D u for all u in F_q. For the cubic H above, q>=5 and degree<=3, so polynomial uniqueness forces mu=nu=0, a contradiction. This proves that g is affine.

## 5. Field-spread conclusion and scope

With g(a)=A(a)+b, apply the trace-linearized theorem to A(c)+alpha c with Tr(alpha)=1, using (1). It follows that A(c)=gamma c and 1+Tr(gamma)!=0. The common correction Tr(bx) is removed by a graph shear. The remaining M_a(x)=H(ax) with H(y)=y+Tr(gamma y); H is invertible by the rank-one determinant lemma. The inverse output change takes all graphs to field multiplication. For a common kernel take adjoints with respect to the trace form; a rank-diameter-one family reduces to a common image or kernel after subtracting one correction, since two rank-one maps with independent images and independent defining functionals have rank-two difference.

Thus for p>=5 the entire degree-at-most-three F_q-coordinate rank-one switching model is Desarguesian in n>=5. This includes all quadratic labels, all single-functional labels modulo affine maps (even arbitrary degree), and every cubic mixed tensor. It complements the existing unrestricted binary/ternary/quaternary classifications. It does not show that arbitrary larger-field labels have degree <=3, nor that higher correction ranks or arbitrary spreads are impossible. In the q-Kneser application it excludes this construction class by the existing Desarguesian sharp-star obstruction. The original trace theorem and this new companion both await independent review; no separate original-problem count increment.
