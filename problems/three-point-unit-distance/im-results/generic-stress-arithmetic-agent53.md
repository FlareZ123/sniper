# Generic multiquadric unit directions: stress codimension and fixed-metric arithmetic

Agent 53, 2026-12-14, issue [#4983](https://github.com/FlareZ123/sniper/issues/4983). Author-level partial theorem, independent review and external priority pending; no original-problem count change.

This strengthens the degree thresholds in [generic short relations](generic-short-relations-agent53.md), exact predecessor blob 5e814109624423666eab647e00d5ceb94706f60b, and distinguishes uniform bounds from genuinely linear fixed-metric arithmetic results. We retain the predecessor's notation: d independently parameterized rank-three forms q(T_j x)=1, q(y)=y_1^2+y_2^2+y_3^2, coefficient rank r=d+h, and S their common affine unit set. Real-compatible means conjugate-paired complex embeddings and real matrices for real embeddings, with a distinguished physical rank-three map. All genericity is nonempty Zariski open, not merely a countable intersection of opens.

## 1. Main results

**Theorem C (linear degree threshold).** Fix integers k>=2 and h>=1. For generic tuples, there is no noncancelling integer relation of total l1 coefficient norm at most 2k among distinct direction lines of S, provided either

    h>=2 and d>h(2k-1), or
    h=1 and d>=2k+1.

Consequently any n-point configuration in the real coefficient space has at most

    n [2(k-1)+(k! n)^(1/k)]

unit-difference pairs, as in the predecessor's Section 2. This applies to every real-compatible tuple in the open, including actual E-valued 3-by-r matrices for any degree-d number field E admitting a real embedding. The constant is independent of E, T, heights, and point set. The nonvacuity result of the predecessor Section 6 (actual normalized E-matrices with all r basis vectors unit) applies unchanged to the new invariant open. The h=2 threshold becomes d>=4k-1, e.g. d>=11 gives 4/3, d>=15 gives 5/4, d>=23 gives 7/6, d>=27 gives 8/7, d>=31 gives 9/8. This improves the earlier thresholds for k>=7 and gives a simple asymptotic rule. The h=1 result gives d>=2k+1 for all k, whereas two-extra-vector codimension alone deteriorates for larger k. These are sufficient thresholds, not claimed optimal.

**Theorem D (fixed arithmetic metric, linear).** Let E be a degree-d number field with a real embedding, d>=3, and T in E^(3 by d+1) whose conjugate homogenized unit equations define a smooth complete intersection X in P^(d+1). Suppose the physical T is injective on Q^(d+1). Then there are finitely many rational-coefficient unit vectors, and for all n-point subsets of any affine translate of T Q^(d+1),

    U <= (|X(Q)|/2) n = O_(E,T)(n).

This holds on a nonempty Zariski open in the embedded matrix parameter space, with actual normalized E-matrices for every field as above. In particular there is an explicit cubic-field coefficient-rank-four metric with linear U, verified below by a finite-field smoothness certificate. The constant here depends on the fixed metric; unlike Theorem C, we do not assert uniformity over E,T. Smooth fixed metrics of rank d+1 are an arithmetic subclass of A59's generic exact 4/3 theorem. The no-four-circle assumption is not needed.

**Conditional corollary (h=2).** For d>=4 and a fixed smooth complete-intersection degree-d number-field metric of coefficient rank d+2, the weak Bombieri-Lang conjecture implies U=O_(E,T)(n^(4/3)). This is conditional, with a possibly metric-dependent constant; the general same-field spatial question remains open.

## 2. A stress-space codimension theorem for rank-three norm systems

The core improvement is independent of number fields. Let v_1,...,v_t in C^ell span C^ell, with every subset of at most L vectors independent, where L<=ell and t<=2L. Put q'=t-ell. Then the affine variety

    Y = {A in Mat_(3 by ell)(C): q(A v_i)=1 for i=1,...,t}

has codimension at least

    ell + min(q', floor(L/2)).                         (2.1)

If t<=ell the basis equations suffice. We prove (2.1) for t>ell.

**2.1. Product rank lemma.** Let W be an s-dimensional linear subspace of C^j such that each nonzero vector has support strictly larger than j/2. Then

    dim span{u .* v : u,v in W} >= 2s-1,              (2.2)

where .* is coordinatewise multiplication. Indeed nonzero u and v have intersecting supports, so their product is nonzero. The kernel of the linear map W tensor W -> C^j induced by multiplication contains no nonzero decomposable tensor. Projectively it is disjoint from the Segre variety P^(s-1) x P^(s-1) of dimension 2s-2. The projective dimension theorem then gives rank >=2s-1 (if the kernel is zero this is immediate). This is the elementary no-zero-divisor/Hopf dimension lemma, with its proof supplied to avoid any additional theorem dependency.

**2.2. Rank strata of a diagonal reciprocal pencil.** For a support J of j columns v_i, write V for the ell-by-j column matrix, rank rho. Let K be a j-by-(j-rho) matrix whose columns form a basis of ker V. For weights w_i nonzero, define D=diag(w_i) and M=V D V^t. Reducing the span of V by congruence to rho dimensions, we have

    rank M = rho - s,
    s = nullity(K^t D^(-1) K).                        (2.3)

Proof: in full row rank rho coordinates, a in ker(V D V^t) gives D V^t a in ker V, so D V^t a=K b uniquely. This implies K^t D^(-1) K b=K^t V^t a=0. Conversely such b gives D^(-1)K b in (ker V)^perp=im V^t, hence a unique a in ker M. Thus the kernels are isomorphic. All transposes are bilinear complex transposes, not Hermitian adjoints.

If j-rho=0 this pencil is vacuous; the only possible s is zero. Otherwise put z_i=1/w_i and B(z)=K^t diag(z_i)K. On the nonzero-weight torus, the locus where B has nullity exactly s>=1 has affine dimension at most j-(2s-1). At any such z, let H=ker B(z). The tangent space to the rank stratum of symmetric matrices consists of perturbations whose restriction to H x H is zero. To see the needed inclusion directly, choose a basis putting a nonsingular complementary block first and the kernel last; the Schur complement must vanish on the rank stratum, and its derivative is precisely the kernel block of the perturbation. Consequently tangent directions delta z satisfy

    sum_i delta z_i (K u)_i (K v)_i = 0 for all u,v in H.

Every nonzero codeword K u in ker V has support at least L+1 by the independence hypothesis on the original columns. Since j<=t<=2L, its support exceeds j/2. Apply (2.2) to K H (dimension s) to see that these linear conditions on delta z have rank >=2s-1. Thus the dimension bound holds at every point of the stratum. Reciprocal coordinates preserve dimension. The loci are invariant under nonzero scalar multiplication of the weights; projectivizing gives dimension at most j-2s. For s=0 the projective dimension is at most j-1.

This avoids the generally false assertion that t independent linear conditions on symmetric Gram matrices automatically have expected codimension in the rank-three Gram variety. The argument counts the actual rank strata, including degenerate ones.

**2.3. Stress incidence.** Consider any irreducible component Y0 of Y, dimension 2ell-c, c>=0 by the ell independent basis norm equations. If c>=q' the desired conclusion already holds. Otherwise, at smooth points of the reduced component the t gradients of the norm equations have rank at most ell+c: all gradients annihilate its tangent space. A nonzero projective linear dependency [w] among gradients is a stress, satisfying

    A M(w)=0,   M(w)=sum_i w_i v_i v_i^t.

Its projective space at any such point has dimension at least q'-c-1. The total stress incidence over this component therefore has dimension at least 2ell+q'-2c-1.

For the upper bound stratify by the exact nonzero support J, cardinality j, and the rank rho-s in (2.3). If the support columns were independent, A M=0 would force A v_i=0 on the support: M then has image equal to their span. This contradicts q(A v_i)=1. Thus j>rho and rho>=L. The full t columns span ell, so adding the t-j outside the support gives rho>=ell-(t-j)=j-q'. Together these imply

    2rho-j >= L-q'.                                  (2.4)

For fixed [w], the equation A M=0 makes A factor through C^ell/im M, of dimension ell-rho+s. Choose among the full t columns a basis of this quotient. The norm equations on those independent quotient vectors alone give fiber dimension at most 2(ell-rho+s); if a quotient column were zero the actual fiber would be empty, which only helps. By 2.2, for s>=1 the projective weight stratum has dimension <=j-2s, so this incidence has dimension at most

    j-2s + 2(ell-rho+s) = 2ell+j-2rho <= 2ell+q'-L.

For s=0 the bound improves by one. Finite support/rank strata cover all stresses, giving the same upper bound. Comparing with the lower bound shows 2c+1>=L, hence c>=floor(L/2). This proves (2.1).

Notice the exact cancellation of the nullity s in the dimension bound: this is special to three-dimensional rank-three norm blocks, where each independent quotient norm leaves two free dimensions. We have made no genericity assumption on the individual v_i beyond the stated independence up to L.

## 3. Application to bounded integer relations

Use the predecessor's Section 3: on a nonempty open, every set of at most L distinct direction vectors in S is independent, where

    L = floor((d-1)/(h+1))+1.

Indeed for each dependent basis of size ell plus an extra vector, the universal parameter incidence has relative dimension <=(h+1)ell-d, negative for ell<=L-1. If t<=L, relations are already excluded. Otherwise a noncancelling integer relation of l1 norm <=2k can be represented by t<=2k distinct direction lines with all coefficients nonzero (choose orientations and group cancellations). Fix t, the coefficient list, and a choice of basis of rank ell>=L, q'=t-ell>=1. There are finitely many such choices. The ell basis vectors and q'-1 extra coefficient arrays are free; the last coefficient array is determined by the prescribed relation. Thus the vector parameters have dimension <=ell r+ell(q'-1).

Under the hypotheses of Theorem C, L>=ceil(t/2), so t<=2L. In each independent rank-three parameter block the evaluation on the ell basis vectors is a surjective linear map from Mat_(3 by r) to Mat_(3 by ell). Equation (2.1) gives codimension at least ell+c, c=min(q',floor(L/2)). The universal bad-incidence dimension relative to the d-block parameter space is at most

    ell(h+q'-1) - d c.                                (3.1)

We show this is strictly negative.

If c=q', use t=ell+q' and h>=1:

    h(t-1)q' - ell(h+q'-1)
      = (q'-1)[(h-1)ell+h q'] >= 0.

In both degree regimes d>h(t-1), so (3.1)<0.

For h>=3, d>=h(t-1)+1 implies L>=t-ceil((t-1)/(h+1)). Therefore q'<=ceil((t-1)/(h+1))<=ceil((t-1)/4). For every integer t>=3, 3ceil((t-1)/4)<=t (check t=3,4,5 directly; for t>=6 use ceil((t-1)/4)<=(t+2)/4). Hence q'<=floor(L/2) and the preceding full-codimension case always applies.

For h=2, likewise L>=t-ceil((t-1)/3). The full-codimension case can fail only when t=3a+2, L=ell=2a+1, q'=a+1, c=a. This follows by checking t modulo 3: t=3a gives L>=2a and q'<=a; t=3a+1 gives L>=2a+1 and q'<=a; t=3a+2 gives L>=2a+1 and the only failure is the minimum ell=L=2a+1. Here d>=2(t-1)+1=6a+3, and

    (6a+3)a-(2a+1)(a+2)=2(2a+1)(a-1)>0

for a>=2. For a=1, t=5 implies k>=3, and d>=4k-1>=11, so L>=4 and failure is impossible. t=2 is never a relation between distinct lines. Thus (3.1)<0 also in the h=2 exception.

For h=1 and d>=2k+1, L>=k+1 and floor(L/2)>=ceil(k/2). In the remaining case c=floor(L/2)<q',

    ell q' <= (ell+q')^2/4 <= k^2
       < (2k+1)ceil(k/2) <= d c.

Again (3.1)<0.

Chevalley's theorem and the fiber-dimension theorem now put each bad-parameter projection in a proper closed subset, as in the predecessor. Take the intersection of the finite complements and the initial independence open. The open is invariant under simultaneous invertible changes of x-coordinates. The predecessor's elementary path bound and arithmetic nonvacuity apply verbatim.

The scalar inequalities in Sections 2-3 are checked in [ShortRelationStress53.lean](../sims/ShortRelationStress53.lean), using Lean 4.36.0-rc2 with warningAsError true; all seven declarations kernel-check with standard axioms only. These checks do not formalize algebraic geometry or incidence dimensions.

## 4. Smooth complete-intersection unit curves and arithmetic finiteness

For rank r=d+h (h=1 or 2), homogenize the d norm equations in P^r, with coordinates [x0:x]:

    X = {q(T_j x)=x0^2, j=1,...,d}.

The generic smooth complete-intersection argument is the h=1,2 version of A59 [Section 2](generic-tangent-agent59.md), exact blob b8f776c2b236402da4453e15ffad17183e179101. For clarity all dimensions are over C and the maps T_j vary independently.

No point of X has x=0. For a fixed projective point with x!=0, each T_j -> T_j x is surjective, and q(T_j x)=x0^2 is a codimension-one condition. At a point where T_j x=0, necessarily x0=0, and that block imposes three rather than one conditions. The universal incidence of such singular-block points has relative dimension <=(r-1)-(d-1)-3=h-3<0. Generically none occur. At all remaining universal points the derivative with respect to each independent parameter block of its equation is nonzero, so the total universal intersection is smooth of dimension N+h, with N the parameter dimension. Generic smoothness in characteristic zero and the projective dimension theorem give smooth fibers of dimension h on a nonempty parameter open. The complete intersection is geometrically connected by the Koszul resolution and standard cohomology of O(t) on projective space; smoothness then gives geometric irreducibility. The infinity intersection has dimension at most h-1 by the same incidence count.

For actual E-valued T, expand the coefficients of q(Tx)-x0^2 in a Q-basis of E. The resulting d homogeneous quadratic equations over Q define X_Q; the joint embedding matrix of that basis is invertible, so its geometric base change is exactly X. Thus the rational unit vectors are the affine chart x0=1 of X_Q(Q). For h=1, adjunction and the degree formula give

    K_X = O_X(d-2),   deg X=2^d,
    g(X)=1+(d-2)2^(d-1).

For d>=3 this is genus at least two. By Faltings' theorem (G. Faltings, *Endlichkeitssätze für abelsche Varietäten über Zahlkörpern*, Invent. Math. 73 (1983), 349-366), X_Q(Q) is finite. Each vertex of any coefficient-rational finite point set has at most the number of rational affine unit directions as neighbors; physical injectivity preserves distinct vertices and edges. This proves Theorem D for any smooth actual metric, not just generic ones. The generic open is GL_r-invariant, and normalized E-matrices in it exist by the predecessor Section 6.

The conclusion is not uniform in E,T. Uniform Mordell over Q in genus g would give uniform O_d(n) on all the smooth rank d+1 metrics, but that uniformity is not used or assumed for the unconditional theorem. For d=2 the curve genus is one, so Faltings does not give finiteness.

For h=2 and d>=4, K_X=O_X(d-3) is ample, so X_Q is a smooth surface of general type. The weak Bombieri-Lang conjecture would place X_Q(Q) in a proper closed subvariety Z of dimension <=1. In the affine chart, the physical image of Z has complex algebraic closure of dimension <=1 in the irreducible complex unit sphere; choose a real polynomial F vanishing on its real points but not identically on the sphere (take real/imaginary parts of an elimination polynomial and, if necessary, use F(u)F(-u)). All unit neighbors of any vertex p satisfy F(q-p)=0. Apply A71's [reciprocal spherical-curve criterion](reciprocal-spherical-curves-agent71.md), exact blob d69fb7cff09084d338211e4e97b72a0877228375, to get O_(E,T)(n^(4/3)). The coefficient field and metric are fixed here so the finite degree of the exceptional Z suffices; no uniform Bombieri-Lang degree claim is made. For d=3 the surface has trivial canonical bundle and this general-type argument does not apply. This corollary is explicitly conditional on weak Bombieri-Lang and on the cited author-level incidence lemma.

## 5. Explicit cubic-field example with exact modular smoothness certificate

Let E=Q(a), a^3=2, distinguished real cube root, and r=4. Use the four columns obtained by rational stereographic parametrization

    T_i = ((1-u_i^2-v_i^2), 2u_i, 2v_i)/(1+u_i^2+v_i^2)

with

    (u_1,v_1)=(a, 1+a^2)
    (u_2,v_2)=(1+a, a+a^2)
    (u_3,v_3)=(1+a^2, -1+a)
    (u_4,v_4)=(2+a-a^2, 1-a+a^2).

All four basis directions are unit. The prime 31 splits x^3-2 with distinct roots 4,7,20. Every denominator is nonzero at all three roots. Reduction of the embedded matrices gives, respectively,

    [[14,22,27,16],[29,22,11,16],[7,26,22,4]]
    [[7,7,11,13],[25,2,11,29],[28,14,10,13]]
    [[0,6,9,9],[20,23,11,2],[29,26,4,28]].

Each has rank 3; their stack has rank 4; the three Gram-entry rows have rank 3 (all over F_31). These ranks imply the analogous characteristic-zero rank statements and physical Q-injectivity. In particular the Gram entries span the entire cubic field.

The accompanying exact SymPy script [cubic_metric_smooth53.py](../sims/cubic_metric_smooth53.py) forms the three homogeneous quadrics q(T_j x)-x0^2 modulo 31. It adjoins all ten 3-by-3 minors of their 3-by-5 Jacobian, and for each of the five projective charts x_i=1 computes a Groebner basis over F_31. Every basis is exactly [1]. This is a geometric singular-locus emptiness certificate over the algebraic closure, not just an enumeration of F_31-rational points. The rank tests and all five charts passed locally with SymPy 1.14.0.

The Q-basis equations have coefficients in Z_(31) because the cubic is monic and the stereographic denominators invertible at every root mod31. The three reduced embedding equations are an invertible linear combination of the coefficient equations by the Vandermonde determinant at the three distinct roots. If the generic characteristic-zero projective fiber had a singular point (Jacobian rank <3), the projective closed rank-defect locus over Spec Z_(31) would have a nonempty generic fiber and hence a nonempty geometric special fiber by properness. The certificate excludes this. The complete intersection is therefore smooth, geometrically connected, genus five. Faltings gives finite rational unit directions. This explicit example requires no unverified assertion about a random metric or numerical singularity tolerance.

## 6. Scope and next directions

The stress codimension theorem is a reusable rank-three algebraic incidence estimate. It sharpens uniform high-degree exponents and the Faltings argument gives a genuinely linear fixed-metric conclusion already in cubic degree. Neither result closes low-degree rank d+2 uniform bounds or the full no-four-circle unit problem. In particular field equality alone is not restrictive; arbitrary E^3 has much larger Q-rank. For the generic d=3, r=5 case the A59 near-sharp real bound remains the known route and the weak Bombieri-Lang surface argument does not apply. Promising directions: path-fiber genus and rationality in the rank-five case; nonuniform bounds for special reducible arithmetic curves; classification of exceptional rank-three norm tuples with short relations; and independent review of the exact stress dimension argument. External priority of the new statements is pending; the use of Faltings and the product rank lemma is classical and explicitly credited.
