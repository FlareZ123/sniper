# Quadratic-head obstruction for balanced ternary rank-three width-six AU

Agent 54, 2026-12-08, #4159. Author-level computer-assisted partial theorem. No new original problem count. Independent review and external novelty adjudication pending.

**Theorem.** Conditional on the pinned A64 one-sided scalar-pencil exclusion below, an additive representation of the balanced ternary rank-three almost-uniform q-matroid on F3^6 with one exceptional three-space cannot have, in either shortened nonsingular three-dimensional pencil, two independent elements whose normalized quotient has irreducible quadratic minimal polynomial over F3. This includes arbitrary F3-linear lifts. Together with the preceding [reducible-pencil exclusion](ternary-nonsplit-complete-agent54.md), the remaining frontier consists of irreducible nonscalar pencils with no such quadratic head; this is not a solution of the original broader question.

Dependencies: the normal form and complementary support multiset equality used in [A64 invariant-quotient obstruction](ternary-invariant-quotient-agent64.md), blob 558c74418d387263f83981a325adec5fd2f7ddf5; [A64 one-sided scalar rigidity](ternary-one-sided-scalar-agent64.md), blob cd75c7f6da2178e28ad3a783577bd6b630d565c0 (a scalar-normalizable shortened pencil forces both common-scalar, already excluded). The latter proof chain is not independently reviewed here. The following quadratic alignment, four-support condition, exact census and unrestricted lift search are new.

## 1. Quadratic alignment by a determinant identity

Let V=F3^6. The shortened pencils U,W are rational three-dimensional subspaces of End(V), all nonzero elements invertible, normalized to contain I. The multisets of rational three-spaces Uz and (Ww)^perp, for nonzero z,w, agree. The two sides are dual, so it suffices to suppose U has the quadratic head after right-normalization by a nonzero pencil element. Such right-normalizations preserve support multisets, and correspond to independent changes of systematic coordinates in the two shortened codes (for the dual top code use the contragredient ground-basis change). The full lifts remain arbitrary additive maps.

Set K=F9, with conjugation x -> x^3. Via the quadratic scalar algebra identify V with K^3, and use dual K-coordinates for W so that the rational pairing is Tr_(K/F3)(z dot w). Then U=K I + F3 B. Every Uz contains Kz. Its annihilator is contained in the K-plane Kz^perp. Hence every Ww has K-span of dimension two: at most two by complement matching and at least two by rational dimension three.

Write W=span_F3(I,P,Q), P=M+N sigma, Q=R+S sigma, with K-linear M,N,R,S and coordinatewise conjugation sigma. This decomposition exists uniquely: each F3-linear map K->K has the unique form a x+b x^3 by the degree-three root bound and dimension. Thus

    det_K(x,Mx+N x^3,Rx+S x^3)=0    (x in K^3).

Every individual variable has degree at most seven, so vanishing on K^3 gives the zero polynomial by repeated one-variable root bounds. The homogeneous weighted degrees 3,5,7 separate the purely linear, mixed and purely semilinear parts. In each, substitution y=x^3 into the polynomial with independent x,y is injective on monomials (the x exponents are below three, as are the y exponents). Therefore as identities in independent variables:

    det(x,Mx,Rx)=0,
    det(x,Mx,Sy)+det(x,Ny,Rx)=0,
    det(x,Ny,Sy)=0.

We prove W lies in a two-dimensional K-space of additive operators containing I. First, if N or S is nonzero, interchange P,Q if necessary to take N nonzero. The last identity implies Ny,Sy are dependent for every y. If rank N>=2, this implies S=lambda N: choose two inputs with independent N images, compare each with their sum, then compare any other input with one of these; on ker N the S image belongs to both independent lines and is zero. Put T=R-lambda M. The mixed identity is det(x,Ny,Tx)=0. If rank N=3, Tx is proportional to x for all x. If rank N=2, this holds for every x outside im N (otherwise the plane span(x,Tx) would equal im N). It also holds with the same eigenvalue on im N: take x in im N and y outside, compare the eigenvectors y,x+y,x-y, whose linear relation forces the same eigenvalue, since characteristic is three and x,y independent. Repeating with any outside vector proves T=mu I. Hence Q=lambda P+mu I.

If rank N=1, pointwise dependence implies im S lies in im N: compare any input in ker N with one having nonzero N image. Write N=n f, S=n g, where f,g are linear forms. If f,g independent, the mixed identity gives det(x,Mx,n)=det(x,Rx,n)=0. Such an identity for a linear operator T implies T preserves Kn and induces a scalar on V/Kn: project to the quotient, compare x and x+n to see that Tn projects to zero, then use that every nonzero projected vector is an eigenvector. Thus P,Q preserve the rational two-space Kn, impossible because evaluation of the rational three-dimensional nonsingular pencil at any nonzero vector is injective. If g=lambda f, the mixed identity instead gives T=R-lambda M=mu I+n l for some form l. The pure linear identity becomes l(x)det(x,Mx,n)=0 as a polynomial. If l is nonzero, the integral-domain property forces M to preserve Kn, again a common invariant rational two-space. Otherwise Q=lambda P+mu I.

If N=S=0, use the pure linear identity. When M is scalar the assertion is immediate. If its minimal polynomial has degree two, the odd dimension three rules out an irreducible quadratic; M differs from a scalar by a rank-one map n f (split distinct eigenvalues or square-zero nilpotent). Then f(x)det(x,n,Rx)=0 forces R to preserve Kn, impossible. If M has minimal polynomial of degree three, take a cyclic basis e1,e2,e3 with M e1=e2 and M e2=e3. The identity at e1,e2 gives R e1 in span(e1,e2), R e2 in span(e2,e3). Subtract aI+bM so R'e1=0. At x=e1+t e2 the determinant polynomial gives R'e2=0 by the t and t^2 coefficients. At e1+t e3 and e2+t e3 its t coefficient puts R'e3 in K e2. At e1+e2+t e3 its t coefficient makes that remaining component zero. Thus R=aI+bM.

In every case the K-span of W has dimension two (dimension one could not contain a rational three-space). A rational hyperplane in K^2 contains a unique K-line: express its defining rational form as Tr_(K/F3)(alpha x+beta y) and use nondegeneracy of trace. Every nonzero operator on that K-line is invertible. Right-normalize W by one of them; then W=K I+F3 Q in the same dual K-coordinates. This proves alignment without an enumeration.

## 2. Four-support condition inside each K-plane

For U=KI+F3 B and W=KI+F3 Q, nonsingularity is equivalent to Bx not in Kx, Qx not in Kx for every nonzero x. Each support Uz=Kz+F3 Bz has a unique K-line Kz. For the four rational projective z on Kz the supports are all distinct, since B modulo Kz is rational-injective on Kz. The same holds for W.

For each K-plane H in K^3, put E_H={z in H:Bz in H}. The four rational projective w on the K-line H^perp give exactly the four distinct U supports in H by complement matching. Therefore E_H has rational dimension two. Those four supports, as rational hyperplanes in H, contain a common rational two-space J_H: the orthogonal of the sum of the four W supports on H^perp. That sum is H^perp+Q(H^perp), of rational dimension four by injectivity. This is a new necessary condition on B alone.

If E_H is a K-line, its four supports automatically have the required intersection J_H=E_H; the remaining condition is that B restricted modulo E_H is rational-injective. If E_H is scattered, choose a rational basis x,y which is K-independent and write

    Bx=a x+b y,  By=c x+d y,  b,c nonzero.

The intersection of Ux and Uy is F3 c x + F3 b y. For this intersection to lie in U(x+y), its images under the K-linear quotient coordinate t-s must lie in the same rational line. Hence c/b is +1 or -1 and (d-a)/b is rational; the latter follows because the coefficient b-c+d-a for B(x+y) must belong to that line and be nonzero. The coefficient b-c-(d-a) for B(x-y) must likewise be nonzero. These conditions are also sufficient, giving precisely

    c=b and d-a=±b,   or   c=-b and d=a.

Then J_H=F3 c x+F3 b y. This elementary test is implemented literally in the executable.

## 3. Complete census of the nonscalar linear part

Decompose B=M+N sigma. By K-similarity, adding a K scalar to B, independently right-normalizing U by a K scalar (M is multiplied by an arbitrary K scalar; N by its conjugate), and simultaneously conjugating K-coordinates by Frobenius, M reduces to the following complete rational/Jordan canonical types. The code constructs representatives rather than relying on an external table. The monic cubic irreducible polynomials over K are enumerated by the no-root test, and similarly for quadratics. Affine eigenvalue changes and field conjugation give two orbits of distinct split triples, three orbits of linear+quadratic (normalize the linear eigenvalue to zero), and three orbits of irreducible cubics. The repeated-eigenvalue cases give the four nontrivial Jordan/diagonal types. The scalar M is removed by subtracting a scalar and treated analytically in section 4.

For each of the 12 nonscalar M types, enumerate all 729^3 possibilities for the three K^3 columns of N. For efficiency prefilter each column pair by the exact four-support test on the corresponding coordinate K-plane. Then apply the test to every other K-plane (there are 91 in total). For each plane, the equation defining E_H is the kernel of an explicitly encoded rational-linear map K^2->K. Its 6561 coefficient quadruples are pretabulated by testing all 40 rational projective directions of K^2. Exactly four kernel directions are required. If the kernel is a K-line, the injectivity condition is Norm(alpha) != Norm(beta) for its projected restriction alpha t+beta t^3; if scattered, use the exact table in section 2. This tests nonsingularity everywhere, since any z with Bz in Kz belongs to E_H for every H containing Kz.

Exact counts (ID, M type, candidates surviving the three coordinate planes, final leaves):

    1  J2+1            18,176,064    0
    2  J3               1,658,568    0
    3  double+simple  132,368,640    0
    4  J2+simple       12,307,488    0
    5  split3          93,596,928    0
    6  split3          92,419,584    0
    7  linear+quad      1,133,888    0
    8  linear+quad      1,102,176    0
    9  linear+quad      1,100,224    0
    10 cubic              170,897   85
    11 cubic              215,817   85
    12 cubic              214,745    1

In each irreducible cubic case there is one N=0 leaf; these are scalar-normalizable over F729 and excluded by A64. For every one of the 168 nonzero leaves (84 each for IDs 10,11), identify L=K[t] with F729 using the cubic defining M. The executable verifies that the semilinear map N sigma equals a tau, where tau(x)=x^27 and a=N(1). In each of the two cubic types the 84 leaves comprise three norm classes a^28, of size 28 each. Conjugation by L* fixes M and acts on a by multiplication by h/tau(h), which ranges over the entire norm-one subgroup of order 28; hence each norm class is one orbit. This gives six mixed types B=m_t+a tau.

Field encoding is low-to-high base 9 in 1,t,t^2; K=F3[i]/(i^2+1) encoded a+3b for a+b i. The companion last columns for cubic types 10,11,12 are 24,163,168, respectively.

## 4. Scalar linear part and exact partner reconstruction

When M is scalar subtract it, so B=T=N sigma. Since T has no K-eigenvector, it is invertible. Its square is K-linear and its cubic characteristic polynomial has rational coefficients (semilinear conjugacy by T fixes T^2 and conjugates the characteristic coefficients). If reducible over F3, it has a rational eigenvalue lambda!=0. Its eigenspace is T-stable; rescale T there by an element of K of norm lambda^(-1) to obtain a semilinear involution. Such an involution has a nonzero fixed vector: for nonzero x, x+Tx is fixed if nonzero, and otherwise i x is fixed. This would give a K-eigenvector, contradiction. Thus T^2 has irreducible cubic characteristic polynomial over F3 and over K. The algebra L=K[T^2] is F729; T commutes with T^2 and conjugates K, hence induces the field automorphism tau=x^27 (fixing H0=F27) on L. In L coordinates, T=a tau.

Right-normalizing U by a K scalar changes the norm a tau(a) by ±1, so it can be made a square in H0*. Scalar conjugation in L moves a to the square root in H0. That root cannot be rational, otherwise T^2 is scalar. The 24 nonrational elements of H0 give four classes under sign and the three Frobenius automorphisms of H0, which extend to L. Use the fixed cubic t^3=t+2 for H0 (irreducible over F3, hence over K). The representatives are a=9,81,82,83 in the encoding above.

For each of the ten remaining B types, reconstruct W=KI+F3 Q. For each of 91 K-lines Kw, take H=(Kw)^perp, and compute J_H from section 2. The condition

    Q(Kw) subset J_H^perp

is rational-linear in the 36 entries of Q, giving four equations from the two basis vectors of J_H and w,iw. Conversely if Q has no K eigenvector this inclusion implies equality of the four hyperplanes in H, since Kw+Q(Kw) then has dimension four. Subtract a K scalar from Q uniquely to fix the first K coordinate of Q(1) to zero. Exact ternary Gaussian elimination gives dimension two for this normalized solution space in all ten types. Every one of its four rational projective points passes nonsingularity on all 364 rational projective inputs. These four are equivalent by independent right-normalization of W by K*: the action on the four classes is free modulo F3*, since Q k=alpha Q+beta I for k not rational, alpha rational nonzero, beta in K would force Q scalar. Thus one partner suffices.

Convert the W coordinates from the rational trace pairing Tr_K(z dot w) to Tr_L(z w) using the nonsingular trace Gram matrix G for the basis (1,t,t^2): old w=G new w. Every reconstructed Q in these trace-dual coordinates is r x+s tau(x), as checked on all six rational basis vectors. All ten actual paired representatives U=KI+F3(m_t+a tau), W=KI+F3(m_r+s tau) are:

    ID   cubic last col   t   a    r    s
     0        24          9   81   27   486
     1        24          9   95   26   175
     2        24          9  110   43   608
     3       163          9   84   21    87
     4       163          9   95   17   184
     5       163          9  120   50   349
     6        11          0    9    0    54
     7        11          0   81    0   486
     8        11          0   82    3   492
     9        11          0   83    6   489

These are H0-linear pencils, but no H0-linearity of the unknown lifts is assumed below.

## 5. Exact rank-two constraints and arbitrary additive lift enumeration

Use the usual row-column normal form

    u, v, A u+B0 v, w, P w+C u+D v, Q w+E u+F v.

Here A=P=m_i, B0 is the trace adjoint of the third U operator, i.e. m_t+tau(a) tau, Q as above. The four lifts C,D,E,F are arbitrary rational-linear maps on V. For a rational top relation (r0,r1,r2) in PG(2,3), its kernel is parametrized by z in V: if r1 I+r2 B0 is zero set u=0,v=z, otherwise u=z, v=-(r1 I+r2 B0)^(-1)(r0 I+r2 A)z. For every nonzero z the top span S_z of the three rows has rational dimension two, by the shortened nonsingularity.

Set T(z)=(C u+D v,E u+F v). Define subspaces in V^2

    G_S={(y-Px,z'-Qx): x,y,z' in S},
    F_b={((b1 I-b0 P)h,(b2 I-b0 Q)h): h in V}, b in PG(2,3).

For a top rank-two input, existence of a bottom parameter with total rank <=3 is exactly membership of T(z) in the union of G_S+F_b: the three bottom rows modulo S must be rational multiples of one vector h, and each lift of those rows differs from the multiple by an element of S. This also covers zero bottom rank modulo S. The map defining G_S is injective: if y=Px,z'=Qx with all in S then x=0, since every nonzero W evaluation has rank three. Thus G_S has dimension six. Exact row elimination gives a six-dimensional quotient, and Good_z is the complement of the union of the images of the thirteen F_b. The executable enumerates each F_b by all 729 h, with no approximations.

For any fixed top relation, adding to T the pair of shifts (Y-PX,Z-QX), where X,Y,Z are rational linear combinations of the two independent top-row maps, preserves every Good_z constraint. At a fixed nonzero input this gauge is bijective onto G_S. Hence choose the image at the first basis vector to be the canonical quotient representative. Also T->-T preserves the constraints, so choose one of the two signs of the nonzero first quotient image. No other restrictions on T are imposed.

Choose the rational basis (1,i,h,ih,h^2,ih^2) where h is the first nonrational H0 element in the field encoding. For each next basis vector e_j, the new projective input directions are exactly e_j plus the span of earlier vectors, 3^j directions, since every rational projective direction has unique last nonzero coordinate one. Enumerate all 729^2 candidate images of e_j. Precompute the pool satisfying the three directions e_j,e_j+e0,e_j-e0 for the fixed first image. For each earlier assignment, calculate the image of every earlier linear combination, translate the corresponding Good mask by its quotient image, and keep precisely candidates passing the remaining 3^j-3 tests. This is ordinary exhaustive depth-first search for all rational-linear T on V: the only pruning is the explicitly necessary rank-two condition. The precomputed tables simply accelerate its exact evaluations.

For mixed cases 0,2,3,4,5 take top relation index 0 (u=0); for case 1 take relation index 2 (u+v=0). Exact counts of sign- and gauge-normalized valid restrictions of dimensions 1,2,3,4:

    0: 77  368298  129134  0
    1: 79  394002  179800  0
    2: 76  313056  138668  0
    3: 77  422449  194293  0
    4: 78  435796  212824  0
    5: 72  377414  131066  0

Consequently every mixed case is impossible even without the other ground relations and even with arbitrary rational-linear lifts.

For each pure case 6--9, the complete search for relation 0 gives six sign-normalized D/F maps, and relation 1 (v=0) gives 116 sign-normalized C/E maps. These must be joined with relative shear freedom. The full row gauge uses three rational coefficients for each of X,Y,Z in the top triple (u,v,A u+B0 v). On u=0 only the v and third-row coefficients act; use these six parameters to put D/F in its enumerated gauge. On v=0, the u and third-row coefficients would independently gauge C/E. The three u coefficients remain freely available in the full code; the other three need not agree with the previously fixed third-row coefficients. Thus the exhaustive remaining relative gauge is

    (Y-PX,Z-QX), X=x A, Y=y A, Z=z A, x,y,z in F3,

on C/E. The common sign can be fixed, with both relative signs retained. Hence there are exactly 6*116*27*2=37,584 combinations to test per pure case. For each one, the code checks the other eleven top relations at the 28 representative H0-lines of their kernel (a subset of all rational input directions, sufficient for exclusion). In all four pure cases the intersection is empty. The surviving-prefix counts in the sorted mask order are

    6: 7349 1289 247 46 8 1 0
    7: 6979 1290 244 33 10 1 0
    8: 6904 1231 199 30 3 0
    9: 6597 1263 221 44 6 2 0

Thus all ten types fail the necessary rank-two conditions. Combined with the scalar-normalizable exclusion, this proves the stated theorem.

## 6. Reproduction, scope and next target

[Standalone exact C++17 certificate](../sims/AUTernaryQuadratic54.cpp), blob 16fefeac5c2c084f8b8dbfa2886c4a81af8eabfc, regenerates the canonical linear-part census, all norm classes, both-pencil reconstruction, and all additive lift exclusions without input files. Run with assertions enabled and GNU libstdc++ bitset iteration:

    g++ -O3 -march=native -std=c++17 sims/AUTernaryQuadratic54.cpp -o /tmp/quad54
    /tmp/quad54 all

Independent modes census, pairs, mixed ID (0..5), joint ID (6..9) are available. The constituent local runs passed every census and lift case; the integrated executable matches the staged source byte-for-byte. The [Lean arithmetic core](../sims/AUTernaryQuadratic54.lean), blob 2e942612713f32feffbc7ddd085aa38ac76c273f, passed six named standard-axiom declarations, including the base-three exponent injection, degree bound, scattered two-plane table and rational direction normalization. No sorry or native_decide. The large compiled census and geometric bridge are not kernel formalized.

This gives a rigorous author-level reduction of the irreducible frontier. Neither shortened pencil can contain a quadratic head after any right-normalization (conditional on the scalar-pencil prerequisite). This does not exclude heads of other rational canonical types or solve the broad source question. The four-support test and arbitrary additive lift DFS are reusable for subsequent irreducible classes. Independent reviewers should reconstruct the analytic alignment, verify the canonical-class enumeration and the gauge correspondence, and replay the compiled certificate. No new count.
