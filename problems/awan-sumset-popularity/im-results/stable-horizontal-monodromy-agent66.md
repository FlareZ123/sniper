# Stable horizontal Farey fans: all-degree cubic exclusion by polynomial monodromy

Agent 66, 2026-12-15 UTC, Director issue #5406. New analytic partial theorem, author-level; independent mathematical review and external priority assessment requested. Builds on A119's four-row specialization in [horizontal-geometric-quartic-agent119.md](horizontal-geometric-quartic-agent119.md), A34's frozen Euler list, and A138's [horizontal-slope-pivot-agent138.md](horizontal-slope-pivot-agent138.md). This is not a resolution of Q1.

## Statement

Let n=k-1>=5. In an actual generic saturated active rank-two cell suppose the projective minimum fan is the horizontal star u=(1,0), q_j=(j,1), 0<=j<=r, r>=1 (up to an integral unimodular change of chart). For r>=2 choose disjoint left and right ear pairs as in A34/A119: A,B are the left/right rows with positive short sign, C,D the left/right rows with negative short sign. A row is near if its sign changes at the endpoint q_0 or q_r rather than beyond the endpoint. Assume **neither (A,D) nor (B,C) consists of two near rows** for some choice of the pairs. This is called a stable four-row specialization. There is NO restriction on other rows, fan length, height, or retained joins and diagonals beyond the actual cutoff rules.

Then the full signed leading moment S_n has no complex homogeneous factor of degree three. More strongly, it is absolutely irreducible except possibly when n is odd, both join slots have the same positive count t=s, and P-E=2^n, where P=r+1 and E is the number of included internal diagonals. In that exceptional family it is still either irreducible or a linear factor times an irreducible degree-(n-1) factor. The exceptional subcase E=0,t=s=1 is irreducible as well. (An irreducible form of degree n>=5 has no factor of degree three.)

In particular the full prescribed-deficit level has no cubic factor. Combining the existing all-height nonparabolic, noncylindrical and wedge estimates gives O_(k,eps)(q^(k-2) h^(2k-6+eps)) fixed-deficit frequency for this entire subpopulation when n>=7; for n=5,6 the local cubic loss is removed, with low V sharp and the high-V noncubic estimate of A138 still applicable. The M=3 case r=1 already has the inherited sharp private-coordinate theorem; the new proof concerns r>=2. No original-solution count changes.

## 1. Exact stable restriction

Use the four selected rows only, setting other row variations to zero, with frozen linear signs and maxima of the actual cell. Their short entries are a,b,-c,-d; write X=a+b=c+d, sigma=a-d, b=X-a, c=b+sigma. Their long entries sum to zero. Set Y=y_A+y_D=-(y_B+y_C). As in A119, the endpoint corrections to the interior singleton formula are -y_A and y_C if A,C are near, and rb+y_B and rd-y_D if B,D are near (zero for a far row). Set each of these corrections to zero. Because at least one member of each of (A,D),(B,C) is far, all four coordinates X,Y,a,sigma are free: enforce the specified near long entry, then use a far entry to enforce the group's sum.

The exact frozen restrictions are

    w(u)=X, W_j=Y+j sigma,
    L_j=Y+a+j sigma, R_j=Y+b+(j+1)sigma (0<=j<r),
    D_j=X+Y+j sigma (1<=j<r).

Here L_j=J(q_j,q_(j+1)), R_j=J(u,q_(j+1)), D_j is the internal diagonal form. Let I,J,K be the index sets of included L,R,D terms and t=|I|,s=|J|,E=|K|,P=r+1. In particular 0<=E<=P-2; E>0 implies both t,s>0. No monotonicity of these sets will be used. Put x=X/2,z=Y+X/2,w=a-X/2. The restricted S_n is

    T= (2x)^n + sum_(j=0)^(P-1) (z-x+j sigma)^n
         + sum_(j in K) (z+x+j sigma)^n
         - sum_(j in I) (z+w+j sigma)^n
         - sum_(j in J) (z-w+(j+1)sigma)^n.                 (1)

At sigma=0,z=1 this is f(x)-g(w), where

    f(x)=2^n x^n + P(1-x)^n + E(1+x)^n,
    g(w)=t(1+w)^n+s(1-w)^n.                              (2)

The homogeneous specialization at sigma=0 is the degree-n homogenization of (2). Every homogeneous factor of the full S_n restricts to a nonzero homogeneous factor of T, of the same degree, since T is nonzero. Likewise every factor of T restricts nontrivially at sigma=0 whenever that specialization is nonzero. We use both facts explicitly below.

## 2. Two polynomial-covering facts

We give the group-theoretic argument so that no classification of polynomial decompositions is assumed. Let K0=C(v), let L be the splitting field of g(w)-v, with group G, and let B=C(x) over K0 via v=f(x). The roots over B are acted on by Gal(LB/B), identified by restriction with H=Gal(L/(L intersect B)). The identification follows since the fixed field of the restriction image is L intersect B. Thus reducibility of g(w)-f(x) is equivalent to intransitivity of H. Its index divides deg f. At infinity a polynomial has exactly one place above infinity, so the inertia cycle for g is transitive on G/H (the subcover L intersect B also has just one point above infinity). The ordinary monodromy cycle at infinity on the roots of g is a full deg(g)-cycle. These are the standard elementary covering/field facts for polynomials over C; alternatively obtain them from ramification indices in the function fields. A polynomial is indecomposable under composition iff its monodromy is primitive: a nontrivial block yields an intermediate field by Galois correspondence, rational by Luroth, and the unique pole at infinity allows the rational generators on both sides to be chosen polynomial. Conversely a decomposition gives blocks.

(A) If G=S_N and deg f<=N, intransitivity forces deg f=N and H to be a point stabilizer: the stabilizer of any proper nonempty orbit subset of size a has index binom(N,a)>=N, with equality only at a=1,N-1 (N>=5). Consequently B is a root field C(w), and f(x)=g(alpha x+beta) for alpha nonzero. The change is affine because both maps are polynomials with one pole. Conversely in this case f-g splits as the corresponding line times an irreducible degree-(N-1) polynomial: a point stabilizer is transitive on all other roots.

(B) Suppose G=C_2 wr S_d on d pairs (d>=3), deg f=2d, and g(w)=m H0(w^2), where H0 has degree d. If H is intransitive, it preserves a proper nonempty subset of the roots. Suppose that subset occupies a whole pairs, b half pairs and c empty pairs, a+b+c=d. The index of its stabilizer is 2^b d!/(a!b!c!) and divides 2d. If b>=2 it is greater than 2d: for b<d use binom(d,b)>=d, for b=d use 2^d>2d. If b=1 it is 2d binom(d-1,a), forcing a=0 or c=0. Then H fixes a point and hence a pair. If b=0, infinity inertia acts on a-subsets of the d pairs by a d-cycle, and must be transitive on that orbit of subsets (a quotient of G/H). Its size binom(d,a) is therefore <=d, forcing a=1 or d-1. Thus H again preserves a pair. The fixed field of a pair stabilizer is C(y), y=w^2, v=m H0(y). It embeds in B and degree comparison gives f=m H0(p(x)) with p a quadratic polynomial. Indeed y is a rational function of x; it has no finite pole since f has none. In particular f must be even about the vertex of p.

## 3. Monodromy of the two-power polynomial

Assume t,s>0. Put M=n-1 and alpha=(s/t)^(1/M)>0. Critical points of g correspond to r0=alpha zeta, zeta^M=1, by w=(r0-1)/(r0+1), except r0=-1 which gives infinity. The finite critical points are all simple (the Mobius transformation and the simple roots of r0^M=s/t). Their critical values are exactly

    2^n s/(1+r0)^M.                                    (3)

If t!=s, g has degree n. Equality of critical values forces equality of |1+alpha zeta|, hence equality of Re zeta and at most a conjugate pair. The critical point zeta=1 has a unique critical value. A decomposition g=A(B(w)) with both degrees>1 has, over any critical point of A, deg B distinct simple preimages, all critical for g and all having the same critical value: repeated preimages would make a multiple derivative root of g. Thus deg B<=2. For odd n this is impossible. For even n a quadratic inner would make g even about its center; after centering w by -(t-s)/(t+s), its coefficient of degree n-3 is

    binom(n,3) 8 t s (s-t)/(t+s)^2 !=0.

Hence g is indecomposable. Its primitive monodromy contains a transposition from the unique simple critical value. A primitive group containing a transposition is S_n: form the graph of its conjugate transpositions; components give an invariant block system, so it is connected and its edge swaps generate S_n. This proves case (A) for all unequal positive t,s.

If t=s=m>0 then g=m H0(w^2) with H0 degree d=floor(n/2). Its critical points are w=i tan(pi j/M), with j=0 and the conjugate pairs j,+/-j, 1<=j<=d-1; the excluded zeta=-1 for odd n is at infinity. The values for these representatives are 2m(-1)^j sec(pi j/M)^M, of strictly increasing absolute magnitude. In particular the d-1 critical points of H0 are simple and have distinct nonzero values, all different from H0(0); also H0'(0) !=0. H0 has monodromy S_d (the simple local transpositions generate a transitive group). The monodromy of g lies in the pair wreath group, projects onto S_d and contains one single-pair flip at w=0. Conjugation supplies all pair flips, so the group is the full C_2 wr S_d. A point stabilizer has three orbits: the chosen root, its negative, and the other 2d-2 roots.

## 4. Unequal positive slots and the variance obstruction

The elementary independence of at most n+1 distinct powers (x-c)^n follows by taking the top successive coefficients, a Vandermonde matrix. Thus if E>0, f cannot be affinely equivalent to g: the union of the three f centers and two g centers has at most five points, and the third center cannot cancel. If E=0, affine equivalence forces the two forms 1+w,1-w after substitution to be 2x,2(1-x) in some order (their sum is 2). It requires t=1,s=P/2^n or the reverse. All nonexceptional cases are irreducible by section 2(A), including odd n when deg f=n-1. Since deg g=n there is no homogenizing z factor.

In the affine-equivalent unequal exceptional case T|sigma=0 has precisely two irreducible factors, degrees 1,n-1. Any factorization of T must therefore have a homogeneous linear factor lifting the line. Suppose t=1, I={ell}, s=P/2^n>1 (the reverse is identical by swapping w and -w and the index sets). The line is w=2x-z; a lift is w=2x-z+gamma sigma. Put y=z-x. On it the x and y parts of (1) separate. The coefficient x^(n-1)sigma forces gamma=-ell. Comparing coefficients y^(n-1)sigma and y^(n-2)sigma^2 then says that the uniform variable on 0,...,P-1 and the uniform variable on the numbers (j+1+ell)/2, j in J, have equal means and second moments. Their variances cannot agree:

    (P^2-1)/12 > (P-2)^2/16 >= Var((j+1+ell)/2).

The right inequality is the interval variance bound Var Z <= (max Z-min Z)^2/4, obtained from E[(Z-min)(max-Z)]>=0. The left is immediate for P>=2. For the reversed slots use gamma fixed by the singleton R index and the same scaled-range bound. This excludes every lifted line, hence T is irreducible.

## 5. Zero or single slots

If exactly one slot is present, E=0 and f is the sum of two independent n-th powers. Its binary homogeneous form has n simple roots, at least n-1 finite ones. At a finite simple root of f, the shifted monic polynomial g(w)-f(x) is Eisenstein over C[x]. Thus T|sigma=0 is irreducible (no z factor).

If both slots vanish, E=0 and T=X^n+sum_(j=0)^(P-1)(Y+j sigma)^n. We show the binary sum has simple roots for every P>=2, so Eisenstein at any one of its simple linear factors proves irreducibility. Center Y and substitute an imaginary coordinate; up to a nonzero factor the resulting real polynomial is sum_j (v+i(j-(P-1)/2))^n. Let shift operator U act by v -> v+i. The centered uniform sum operator factors as

    U^(-(P-1)/2)(1+U+...+U^(P-1))
       = product_(zeta^P=1,zeta!=1)(U^(1/2)-zeta U^(-1/2)).

For zeta=e^(i theta) each factor, up to a nonzero scalar, is the real-coefficient operator (e^(-i theta/2) p(v+i/2)-e^(i theta/2) p(v-i/2))/(2i). On a real-rooted polynomial its degree is preserved since sin(theta/2)!=0; all its zeros are real by the strict comparison of the two absolute values in either nonreal half-plane (compare each real-root distance). At a real root the ratio p(v+i/2)/p(v-i/2) has nonzero logarithmic derivative -i sum_a 1/((v-a)^2+1/4), counting multiplicities, so the zero is simple. Starting from v^n, any such factor produces a real-rooted polynomial with simple roots. This proves the assertion and irreducibility without an arithmetic or fan-length threshold.

## 6. Equal positive slots

If n is odd and P-E!=2^n, deg f=n and deg g=n-1. Coprimality alone implies irreducibility: the compositum of any root field of g(w)-v of degree n-1 with C(x) of degree n has degree divisible by both and at most their product. There is no z factor in degree-n homogenization.

Otherwise deg f=deg g=2d (n even, or n odd and P-E=2^n). For d>=3, section 2(B) says reducibility forces f even about some center. By the same Vandermonde independence (at most six distinct centers, n>=5), reflection of f must preserve the support of its powers, with the coefficient sign multiplied by (-1)^n. If E>0 this forces center 0; in odd degree the coefficient of x^n would change sign, in even degree it forces P=E. Both impossible. If E=0 the center must be 1/2, and symmetry forces P=2^n. Then f=H0((2x-1)^2). A decomposition f=m H0(p(x)) forces p to have that same center (two centers of symmetry would yield a nonzero translation period), hence p=A(2x-1)^2+B. The identity H0(v)=m H0(Av+B) forces m=1 because the finite set of critical values of H0 contains a nonzero value and would have to be invariant under multiplication by the positive integer m. Thus except E=0,P=2^n,m=1 the difference is irreducible.

For d=2 here n=5. The monic equation in w is w^4+2w^2+C(x), C=(2m-f)/(10m). If reducible over C(x) it factors into two monic quadratics over C[x] (a linear root also gives its negative). In (w^2+a w+b)(w^2-a w+c) the absent w coefficient gives a(c-b)=0. If a=0, b+c=2 and bc=C of degree four imply b,c quadratic, so f even about a center. If b=c, 2b-a^2=2 and b^2=C likewise force f even (a linear). Thus E>0 is excluded as above. If E=0,P=32 and m>1, write A=2x-1, f=10(A^2+1)^2-8. In the first factorization case f+8m must be a scalar times a square; in the second 2m-f must be one. Neither is, since a nonzero constant added to a nonzero multiple of (A^2+1)^2 is not a polynomial square (compare coefficients of a putative quadratic square). The constants are 8(m-1) and 2m+8 respectively. This handles d=2.

When n is odd and P-E=2^n the homogeneous specialization T|sigma=0 is z times the degree-(n-1) homogenization of f-g; when that difference is irreducible, its factor degrees are 1,n-1. No cubic divisor of T or the full S_n is possible. In even degree the irreducible difference has degree n and its homogeneous specialization is irreducible.

## 7. The equal-slot symmetry exception: perturbation joins the factors

It remains E=0,P=2^n,t=s=1. Write I={ell}, J={m0}, r=P-1 and A=2x-z. At sigma=0, T equals G_n(A,z)-G_n(w,z), G_n(v,z)=(z+v)^n+(z-v)^n. The wreath monodromy point-stabilizer orbits from section 3 give the exact irreducible factors: w-A, w+A, and a remaining irreducible homogeneous factor K of degree n-2 for even n; for odd n additionally z and K of degree n-3. For n=5 the same statement follows directly from the quartic orbits, or K proportional to w^2+A^2+2z^2. The homogenizations are irreducible because the dehomogenized irreducible factors have the displayed degrees and no extra z factor. They are distinct.

If T were a product of two positive-degree homogeneous factors, their restrictions at sigma=0 would partition these distinct irreducible factors. At any common zero of two components in different parts, the first sigma coefficient must vanish. We show the component graph is connected by common zeros with nonzero first coefficient, or with nonzero second coefficient after an explicit centering.

For odd n, at z=0 the lines w=+/-A and the roots of K all satisfy w^(n-1)=A^(n-1), with A nonzero; K|z=0 is a nonzero multiple of (A^(n-1)-w^(n-1))/(A^2-w^2), so such K zeros exist. Choose x=1. The first coefficient divided by n at each such intersection with z=0 is

    2^(n-1) (r-1-ell-m0).

For even n use a nonzero critical point of H0 (d>=3), equivalently choose A nonzero at z=1 with (1+A)^(n-1)=(1-A)^(n-1); then K(A,+/-A,1)=0. Neither 1-A nor 1+A vanishes. At these intersections of K with each line the first coefficient divided by n is (r-1-ell-m0)(1-A)^(n-1). This follows by the sum of j being Pr/2 and z-x=(1-A)/2. Hence for ell+m0!=r-1 the graph is connected.

In the symmetric case ell+m0=r-1, use Yc=Y+r sigma/2 and a'=a+(ell-r/2)sigma, b'=X-a'. Both joins are then independent of sigma. The sole perturbation from T0=T|sigma=0 is the centered uniform sum

    T-T0 = sum_(even j>=2) binom(n,j) [sum_(i=0)^r(i-r/2)^j] Yc^(n-j) sigma^j.

In particular the first coefficient is zero. In a hypothetical product the first-order factors vanish separately: coprime G0,H0 and G1 H0+G0 H1=0 force G0|G1, impossible unless G1=0 by homogeneous degree; likewise H1=0. Therefore the second sigma coefficient must vanish at every common zero between parts. It is binom(n,2) sum(i-r/2)^2 Yc^(n-2), nonzero at all the preceding intersections since Yc=z-x there and is nonzero. The same connected graph excludes every partition. T is irreducible, including this symmetry exception.

## 8. Consequence and limits

Sections 4-7 prove the stated degree-factor exclusion on the stable specialization for all n>=5. A cubic factor of the full level would have a degree-three homogeneous top factor dividing S_n, impossible. The no-real-leading-square theorem A121, A50 strict ear curvature (no linear level factor at an actual valid point), and the all-height NCC theorem A40 then permit the sharp local B^(2n-2) count up to h^eps on every relevant factor, with no bound on leading-coefficient height beyond the inherited polynomial-height one. Unlike a rational-plane argument, this does not require the arithmetic chart to preserve the stable four-row subspace. Apply A40 low V and A138 high V with rho=0. Low V is sharp for n>=5; high V has powers L^5,L^6, sharp for n>=7 (one-terminal high V also sharp for n>=6). This is a new unbounded-fan, arbitrary-mask sharp-power stratum, not the unrestricted Q1 exponent. In particular the near interior-group cases and small-n high-V assembly, nonhorizontal incomplete masks, <=2-minimum arithmetic, and constant-order frequency remain separate.

Exact scalar and finite diagnostics: [stable_horizontal66.py](../sims/stable_horizontal66.py) and [StableHorizontal66.lean](../sims/StableHorizontal66.lean). These check frozen restrictions, finite power-sum squarefreeness, wreath index inequalities, variance/centering and exceptional coefficient identities; they do not formalize complex monodromy or prove the general theorem by enumeration. Independent review requested; no original count.
