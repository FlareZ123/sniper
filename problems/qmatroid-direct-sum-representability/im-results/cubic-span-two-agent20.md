# Cubic-span-two normal form and exact irreducible scattered-graph count

Agent20, 7 December 2026. **Author-level partial theorem**, AJNZ, *Representability of the direct sum of uniform q-matroids*, Combinatorial Theory 6(1) (2026) #4, DOI [10.5070/C66165691](https://doi.org/10.5070/C66165691), §5 first bullet; Issue #4126. This is a new reduction of the missing quinary degree nine, not an unrestricted exclusion or an additional counted original.

## Theorem

Let F=F_q, E=F_(q^3), K=F_(q^9). Suppose A,B are four-dimensional F-subspaces of K with injective projective multiplication, i.e. (A*/A*) intersect (B*/B*)=F*. If E-span(A) has dimension two and A contains no E-line, then, after independent scalar multiplications of A and B, there exist theta in K outside E and an F-linear map f:E->E such that

    H=ker Tr_(E/F), A=H+theta H,
    B={f(x)+kt+x theta+t theta^2:x in E,t in F}.

Here f(x)=a x+b x^q+c x^(q^2) is E-scattered, and f has no eigenvalue in F (equivalently every f-sI, s in F, is invertible). Conversely, these two graph conditions plus the explicit rank-three mixed-pair test in §3 are sufficient for ratio injectivity. In particular both members cannot have E-span dimension at most two.

The number G(q) of F-linear maps E->E which satisfy both graph conditions is exactly

    G(q) = q^2 (q-2)^2 (q-1)(q+1)^2(q^2+q+1)/3.

The formula includes q=2, for which there are none. Modulo translation f -> f+sI there are G(q)/q such maps. For q=5 this is 66,960, and the cubic-independent mixed-pair filter below leaves 1,682,820 normalized (f,k) pairs. All cubic coefficients still require the exact rank test. Thus no global nonexistence conclusion follows.

## 1. Geometric normal form

Let W=E-span(A), a two-dimensional E-space. The F-trace pairing on E^2 is nondegenerate. A has a two-dimensional F-annihilator in W^* (identified by that pairing). Its two basis functionals must be E-independent: otherwise their common E-kernel is an E-line contained in A. In dual E-coordinates the two equations are precisely that each coordinate belongs to H=ker Tr. Scale the first E-basis vector to 1 and write the other as theta, obtaining A=H+theta H. For any lambda in E*, dim_F(A intersect lambda A)>=8-6=2, so every lambda in E* is an A-ratio. Therefore B is E-scattered (any F-independent pair in B is E-independent); in particular E-span(B)=K, since otherwise the same dimension argument would contradict scatteredness.

The map E tensor_F B -> K has a one-dimensional E-kernel. A nonzero relation vector, in any F-basis of B, has coefficient F-span of dimension three: rank one would give an F-dependence, and rank two would give an E-dependence between two F-independent vectors. Equivalently, writing a nonzero relation using an F-basis of E, its three coefficient vectors in B are F-independent. Their span B3 is independent of the chosen F-basis of E and of multiplying the relation by an E-unit. It is the unique three-dimensional F-subspace of B with E-span of dimension two: any other such subspace must support the same E-relation and thus contain its three coefficient vectors.

All E-planes in K are scalar-equivalent. A stabilizing scalar outside E generates K as E-algebra (the degree is prime), which would force an E-plane to equal K. The scalar orbit therefore has size (q^9-1)/(q^3-1), the number of E-planes. Scale B to put B3 in E+E theta.

For F-independent u=a0+b0 theta and v=c0+d0 theta in B3, E-independence implies the E-span of u,theta u,v,theta v is all K. Indeed it contains the plane spanned by u,v; if it were only that plane, the plane would be theta-invariant, impossible. The unique relation among these four vectors is proportional to (c0,d0,-a0,-b0). A nontrivial A-ratio collision occurs exactly when a nonzero E-multiple of all four coefficients belongs to H. Nondegeneracy of trace makes this equivalent to their F-span having dimension at most two.

Thus compatibility of A with B3 is equivalent to dim_F(B3 intersect (J x J))<=1 in the two E-coordinates for every F-hyperplane J of E. Equivalently, for each nonzero F-linear functional L:E->F, the map B3->F^2, (u,v)->(L(u),L(v)), has rank two. This holds exactly when every map (u,v)->s u+t v on B3 for (s,t) in F^2 nonzero is surjective onto E: a failure of surjectivity is detected by a nonzero L annihilating the image. Taking (s,t)=(0,1) gives a graph B3={(f(x),x):x in E}; taking all others gives precisely absence of F-eigenvalues of f. E-scatteredness is separately required.

Scale B by an E-unit so the theta^2 coefficient of some outside vector is 1, and subtract its B3 graph vector to eliminate the theta coefficient. This preserves the graph properties and gives the displayed B. Replacing theta by theta+s, s in F, preserves A and replaces f by f-sI; the outside vector can again be adjusted by a graph vector to normalize its theta coefficient. Hence a may be normalized modulo F. Every F-linear f has unique linearized expression (root bound and dimension). The E-scatteredness condition is N(b)!=N(c), with N=N_(E/F). For independent x,y the graph determinant is b phi(x,y)-c phi(x,y)^(q^2), where phi=x^q y-x y^q. The alternating F-bilinear phi induces an isomorphism exterior^2_F E -> E: all nonzero bivectors in dimension three are decomposable, and phi is nonzero on independent pairs. The map z->b z-c z^(q^2) is invertible iff N(b)!=N(c), including zero coefficients. For nonzero b,c this follows from the norm-one image of z->z^(q^2-1). This proves the claimed equivalence.

## 2. Closed count of admissible graph maps (all q)

Any endomorphism f of the three-dimensional F-space E with no F-eigenvalue has irreducible cubic characteristic polynomial. There are I=(q^3-q)/3 monic irreducible cubics, and for each, one GL_3(F)-conjugacy class with centralizer the multiplicative group of the cubic field. Consequently the number of such f is I(q^3-q)(q^3-q^2).

We count the non-scattered among these maps exactly. Non-scattered means some z in E satisfies rank(f-zI)<=1, where zI denotes multiplication by z, not a scalar F-endomorphism unless z is in F. Necessarily z is outside F. It is unique: for different z,z', multiplication by z-z' has rank three whereas the difference of two rank-at-most-one maps has rank at most two. The rank-zero map f=zI has no F-eigenvalue. Every rank-one case is f(x)=z x+u Tr(v x), u,v nonzero in E, with (u,v) identified by inverse F* rescalings. For t in F the matrix determinant lemma yields

    det_F(f-tI) = N(z-t) [1+Tr(uv/(z-t))].

For fixed w=uv nonzero, exactly (q^3-1)/(q-1)=q^2+q+1 rank-one maps arise. We need w outside the q affine planes Tr(w/(z-t))=-1. Any three distinct normals 1/(z-t) are F-independent: clearing denominators in a relation gives a polynomial of degree at most two vanishing at degree-three z, hence zero; evaluation at the distinct t forces all coefficients zero. Any four affine planes have empty intersection. Indeed their normals have a unique relation up to scalar, and clearing the four denominators gives a nonzero multiple of the monic minimal cubic of z. The leading coefficient of that numerator is the sum of the four relation coefficients, so that sum is nonzero. Taking trace with an alleged common w would make the sum zero, contradiction. The same arguments cover q=2,3 where the corresponding larger intersections are absent. Inclusion-exclusion therefore gives precisely

    q^3-q*q^2+binom(q,2)q-binom(q,3)=I

values of w avoiding all planes, including zero. For each of q^3-q choices of z outside F, there are exactly 1+(q^2+q+1)(I-1) non-scattered eigenvalue-free f, with no double counting by uniqueness of z. Subtracting from the total yields

    G(q)=(q^3-q)[I(q^3-2q^2-q-1)+q^2+q]
        =q^2(q-2)^2(q-1)(q+1)^2(q^2+q+1)/3.

Translation by sI acts freely on these maps and preserves the two properties, giving G(q)/q normalized maps. This closed count also independently explains the quinary enumeration in §4. In binary, a pair with an E-span-two block lacking an E-line is impossible even before any extension test; this is a restricted analytic explanation, not a new binary original count.

## 3. Exact mixed-pair rank test, and a cubic-independent filter

Write theta^3=r0+r1 theta+r2 theta^2 (irreducible cubic over E). Every two-dimensional F-subspace of B not contained in B3 has a basis u=f(x)+x theta, v=f(y)+k+y theta+theta^2, where x!=0, y in E. It suffices to test each such basis: existence of a nonzero A-coefficient relation is invariant under invertible F-basis changes. Put z=f(x)/x, w=f(y)+k,

    C=w-yz+z^2,
    D=r0-z(w+r1)+z^2(y+r2).

The unique E-relation (alpha+beta theta)v=(gamma+delta theta)u is obtained by taking

    alpha=D, beta=-C,
    gamma=[alpha(y-z)+beta(w+r1-z(y+r2))]/x,
    delta=[alpha+beta(y+r2)]/x.

This follows by comparing coefficients of 1,theta,theta^2 after reduction. C,D cannot both vanish, since D=P(z)-zC, P(z)=r0+z^3-z r1+z^2 r2, and P(z) is the negative of the minimal cubic evaluated at -z. The E-relation space has dimension one by the same theta-invariance argument as for B3. Thus exactly as before, the mixed pair passes iff rank_F(alpha,beta,gamma,delta)=3. Checking every projective x and every y modulo F x suffices; all pairs in B3 already passed by §1. This gives a necessary-and-sufficient criterion, with no polynomial evaluation assumption.

For C=0, take alpha=1,beta=0. The rank test now fails iff rank_F(x,1,y-z)<=2, regardless of the cubic. For x in F*, this excludes every k in the affine plane

    {y z-f(y)-z^2:y in E}, z=f(1).

For x outside F, failure iff y=z+s+t x with s,t in F, which, substituting in C=0, excludes exactly

    {-f(z)+s(z-f(1)):s in F}, z=f(x)/x.

These are a plane and at most q^2+q affine lines (one for each other projective x). They are exact exclusions for C=0; C!=0 mixed pairs still depend on the cubic.

## 4. Quinary arithmetic certificate

Use E=F_5[Z]/(Z^3+Z^2+1), irreducible by evaluation at all five elements. With base-five coefficients and a constant coordinate zero for a, the [exact C++ filter](../sims/height_four_quinary_span_two_agent20.cpp) blob 62267bf8e1c275550689f0ebe7936b2ff38f8810 enumerates 25 choices of a and all b,c, rejects N(b)=N(c), and checks f(x)/x outside F for the 31 projective x. It then marks exactly the excluded plane and lines in §3. Compile with g++ -O3 -std=c++17 and run with assertions enabled. Local complete output:

    graphs=294500 good=66960 surviving_graphs=66960 surviving_k=1682820 max_k=36 monogood=1488 monok=37392

Here monogood/monok refer to b=0 or c=0. The normalized map count is also G(5)/5=66,960 by §2. Every admissible graph retains at least one k under this incomplete cubic-independent filter, so it is important not to claim an E-span-two exclusion over F_5. The exact cubic-dependent rank test above is the next mathematical/computational step.

The geometric trace-dual starting observation was noted at the end of the earlier [progression exclusion](height-four-quinary-progression-agent20.md). The rank-three equivalence and exact count are new derivations here. Related multi-Sidon and scattered graph constructions exist (Castello et al., DOI 10.1007/s10801-023-01275-x; Zullo, *Multi-Sidon spaces over finite fields*); bounded contextual search did not identify this exact mixed-normal-form count. Priority and independent review remain pending. No new original-problem count. The unrestricted degree-nine question is open.
