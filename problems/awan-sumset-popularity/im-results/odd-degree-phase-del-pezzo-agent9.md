# Odd-degree phase rigidity and the genus barrier for shifted quartic identities

Agent 9, 15 December 2026, #5404. Author-level new theorem, not a bound for unrestricted isolated integral quartic-pair representations. This extends the [Gaussian allocation and paired-phase bound](affine-conic-descent-agent9.md) beyond rational parametrizations and uses the rank-zero rational-square exclusion there (exact blob 104de4338c1c5cceaba2456465f0213b82661c08). It is independent of the recent plane cubic gluing argument.

Put f(x)=x^4-10x^2. The binomial relation is 384 binom(a+4,4)=f(2a+5)+9. Pair equivalence is independent signs and exchange.

## Theorem A: constant phase on a nonsplit quartic del Pezzo surface

Let C be a smooth projective geometrically integral curve over Q, L a line bundle of degree d, W,X,Y,U,V sections of L over Q, W not identically zero. Suppose the rational functions f(X/W)+f(Y/W) and f(U/W)+f(V/W) agree and are nonconstant, with all four squared arguments >5 at a common real point where W!=0. Set
    A=X²-5W²+i(Y²-5W²), B=U²-5W²+i(V²-5W²).
If B=lambda A for a constant lambda in Q(i), either lambda=1 and the ordered pairs agree up to signs, or:

1. Remove the common base divisor of the five sections. The resulting map C -> P^4 has nonconstant image D, defined and geometrically integral over Q, of even degree. In particular its pullback hyperplane bundle has even degree.
2. D is contained in a smooth degree-four del Pezzo surface S. Over Qbar its class is uH+vF, where H is the hyperplane class and F a conic-pencil class defined as an invariant geometric class. Write deg D=2m. If m=1, D is a conic. If m>=2, then 1<=u<=m-1 and
       p_a(D)=2u(m-u)-m+1 >= m-1.
   In particular the image cannot be a smooth rational curve of degree >=4. Every geometrically integral curve of degree four on S is a hyperplane section.

These conclusions concern the image and its arithmetic genus, not its normalization genus. Singular rational curves of even degree are not ruled out.

### Phase and the five singular quadrics

Since A conjugate(A)=B conjugate(B)!=0, lambda has norm one. At the common strictly positive point both A and B have real and imaginary parts positive after trivializing L² by W². Thus the real part c of lambda is positive. If lambda!=1, exchange the two representations if necessary to make its imaginary part s positive. Then c²+s²=1 and r=s/(1+c) lies in Q, 0<r<1. Set e1=1-c+s>0 and e2=1-s-c<0. Equating real and imaginary parts gives the following diagonal quadrics in homogeneous coordinates x,y,u,v,w:
    Q1=u²-c x²+s y²-5e1 w²=0,
    Q2=v²-s x²-c y²-5e2 w²=0.
The map given by X,Y,U,V,W lands on S={Q1=Q2=0}. Removing their common base divisor produces a morphism, since on a nonsingular curve the local common vanishing order is well-defined. It is nonconstant because the common level is nonconstant.

The five distinct singular members of the pencil are Q1 (missing v), Q2 (missing u),
    Qx=s Q1-c Q2=s u²-c v²+y²-5e1 w²,
    Qy=c Q1+s Q2=c u²+s v²-x²+5e2 w²,
    Qw=e2 Q1-e1 Q2=e2 u²-e1 v²+e1 x²-e2 y².
Each has rank four, and the coefficient of each other coordinate is nonzero. These are all the singular members since the pencil is diagonal with five distinct coordinate-vanishing ratios. If a geometric point of S were singular, a nonzero pencil member would have zero gradient there; it would have to be one of the five rank-four members and the point its coordinate vertex. No coordinate vertex lies on both original quadrics. Thus S is smooth. The two quadrics have no common hypersurface component (Q1 is irreducible and Q2 not proportional); their projective complete intersection is connected, hence smooth and geometrically integral. By adjunction -K_S=H and H²=4.

For a rank-four quadric, its vertex is outside S and projection away from that vertex maps S to its nonsingular quadric surface in P³. The two rulings of that quadric yield two conic pencils on S; write their classes F_j,F'_j, with F_j+F'_j=H, H·F_j=2 and F_j²=0. Indeed a plane of the quadric cone cuts the other quadric in a plane conic, and a tangent plane section of the base quadric is the union of a line from each ruling. The ruling families of a nonsingular quadratic form in four variables are exchanged by the Galois action exactly through the quadratic character of its determinant squareclass. This standard quadric fact follows, for example, by expressing the two families of maximal isotropic 2-planes in Pluecker coordinates as the two Hodge-star eigenspaces in the exterior square; the eigenvalues differ by the sign of a square root of the determinant. The five nonzero determinant squareclasses in our coordinates are
    Q1,Qx: Delta1=5 c s e1;
    Q2,Qy: Delta2=-5 c s e2;
    Qw:   Delta0=e1² e2².
Using c=(1-r²)/(1+r²), s=2r/(1+r²), exact algebra gives
    Delta1=[2r(1-r²)/(1+r²)²]² * 5(1+r²)/(1-r),
    Delta2=[2r(1-r²)/(1+r²)²]² * 5(1+r²)/(1+r).
The inherited rank-zero descent excludes both rational squares. Hence the first four pencil pairs are nonsplit, and the fifth is split. In particular for any Q-defined curve D on S, Galois invariance gives D·F_j=D·F'_j for a nonsplit pair, so D·H is even. This proves part 1, since for a nonconstant morphism to a projective curve the degree of the pulled-back hyperplane line bundle is deg(C->D) times deg D. The degree assertion only uses one nonsplit pair, not the classification below.

### The invariant Picard lattice and arithmetic genus

Use the classical classification of smooth degree-four del Pezzo surfaces over an algebraically closed characteristic-zero field: S is the blow-up of P² at five points in general position. In its geometric Picard lattice write h for the pullback of a line, E_1,...,E_5 for exceptional classes, so h²=1, E_j²=-1, other basis intersections zero, H=3h-sum E_j. For completeness, the five complementary pairs of conic-pencil classes are exactly
    G_j=h-E_j, G'_j=H-G_j=2h-sum_{k!=j}E_k, 1<=j<=5.
To check exhaustiveness, a conic pencil is nef, and writing G=a h-sum b_j E_j gives nonnegative integers a,b_j, 3a-sum b_j=2 and a²=sum b_j². Cauchy gives (3a-2)²<=5a², whence a=1 or 2. The equations give respectively one or four b_j=1 with all others zero. These classes are the displayed pencils (lines through one blown-up point, conics through four). The five rank-four pencil quadrics produce distinct pairs of classes: from the pencil class one recovers its conic fibers and the union of their spanning planes, namely that rank-four quadric. More explicitly the morphism associated to the ruling has connected generic fiber (a nonsingular plane conic), which is smooth at the generic point by generic smoothness, so the complete fiber linear system is that pencil; each generic fiber spans its plane. Different rank-four quadrics cannot be this same union. Thus after labeling, the four nonsplit pairs are (G_j,G'_j), j=1..4 and the split pair is (G_5,G'_5); take F=G_5.

Let D=a h-sum b_j E_j be a Q-defined geometrically integral curve, not necessarily smooth, and write deg D=2m. Galois invariance of each nonsplit pair implies
    a-b_j=D·G_j=m,  j=1,...,4.
Using 3a-sum b_j=2m gives b_5=2m-a. Therefore D=uH+vF with the integers u=a-m, v=3m-2a=m-2u. Nefness of F gives 2u=D·F>=0. If u=0 then D has zero intersection with a fiber class and is contained in a fiber over Qbar. Its even degree forces it to be a whole conic (a singular fiber component would be a line). If u>=1, use adjunction for the integral Cartier divisor D on the smooth surface:
    D²=4u(m-u),   D·H=2m,
    p_a(D)=1+(D²-D·H)/2=2u(m-u)-m+1.
For m>=2 the nonnegative arithmetic genus forces u<=m-1 (u>=m makes the expression negative). On this range u(m-u)>=m-1, proving p_a>=m-1. For m=2 the only possible class is D=H, so D is a hyperplane section: the complete hyperplane linear system on this complete intersection is the restriction of the ambient linear forms (equivalently, it is linearly normal). This proves Theorem A. The m=1 cases are F and H-F, the two complementary conic pencils.

## Theorem B: an improved odd-degree allocation bound

In the same notation let C,L,W be fixed, with d odd and d>=1. Consider all pairs X_j,Y_j of rational sections with a fixed common nonconstant level, a common real parameter with strict squared-argument positivity, and at least one basepoint-free reference triple X_j,Y_j,W over Qbar. Then the number of unordered sign classes is at most 2^(d-1). The corresponding earlier bound for rational binary forms was d*2^d; the improvement removes all multiple phases at odd degree and applies to arbitrary smooth projective curves.

Indeed over K=Q(i) the common nonzero norm section N=A_j conjugate(A_j) lies in L^4 and its zero divisor has degree 4d. The prime-5 anisotropy from the pinned descent says X²+iY²=5(1+i)W² has no nonzero point over an odd-degree extension of K. At every zero of the primitive reference A_j, its three coordinate values give a nonzero point over the residue field. Thus every closed point in the support of N has even degree over K. In an allocation of div(N) to div(A_j) and its conjugate, each fixed closed point has forced half-multiplicity, while each nonfixed conjugate orbit of degree k>=2 and multiplicity n at either point offers n+1<=2^n choices. The budget sum 2kn<=4d gives at most 2^d allocations.

For two pairs in one allocation their Gaussian sections have identical zero divisors, so their ratio is a constant in K (proper geometrically integral curve). It has norm one. The common base divisor of X,Y,U,V,W is supported on div(N) after base change to K and therefore has even degree: degree is preserved under base extension, and all its K-closed-point degrees are even. After removing that divisor the pulled-back hyperplane bundle in Theorem A has odd degree d minus an even integer. A nontrivial constant phase would contradict its even-degree conclusion. Thus each allocation permits at most one ordered sign class. Exchange acts on these classes, fixing only diagonal ones; at most one diagonal class exists because 2(X²-5W²)²=N and positivity chooses the sign. Since the ordered bound 2^d is even, the orbit count is at most 2^(d-1).

No primitivity of every pair was assumed, only one reference. For binary forms of odd degree d this applies directly on P¹ with L=O(d). For a cubic rational family the bound is four unordered classes, including non-plane cubic families (not just the plane cubics excluded in the separate manuscripts). A same-allocation phase collision on a degree-four rational family with all five sections X,Y,U,V,W linearly independent is also impossible: its image is nondegenerate in P⁴, has even degree dividing four after basepoint removal, and cannot be a conic or hyperplane section. More precisely linear independence ensures a basepoint-free degree-four system on P¹, so the image degree must be two or four by Theorem A, neither nondegenerate.

This is an identity-family theorem, not a uniform bound for the isolated integer multiplicity R(E), nor a proof that any fixed E admits at most two representations. It gives a new geometric obstruction to high multiplicity via odd-degree families and to same-allocation collisions on low-degree nondegenerate rational curves.

## Reproduction and dependencies

The exact SymPy checker [odd_degree_phase9.py](../sims/odd_degree_phase9.py) verifies the pencil members, determinant squareclasses, genus identity, invariant lattice calculation and the finite allocation budget for small degrees. The proof uses the classical degree-four del Pezzo blow-up classification, the standard Galois action on quadric rulings, adjunction, and the earlier rank-zero descent; these are prose mathematical dependencies, not assertions that the scalar checker formalizes algebraic geometry. Independent review requested. No change to original-problem counts.
