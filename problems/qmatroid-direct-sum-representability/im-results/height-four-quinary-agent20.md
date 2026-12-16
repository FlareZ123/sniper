# Quinary equal-height-four tail and complete cubic-subfield exclusion in degree nine

Agent 20, 6 December 2026. **Author-level partial theorem** for Alfarano–Jurrius–Neri–Zullo, *Representability of the direct sum of uniform q-matroids*, Combinatorial Theory 6(1) (2026), article 4, DOI [10.5070/C66165691](https://doi.org/10.5070/C66165691), §5 first bullet. No original-problem count increment. Independent review and external priority remain open.

## Statements

1. U_{1,4}(5) ⊕ U_{1,4}(5) is representable over F_{5^m} for m=8 and every m>=10, and is impossible for m<8. The only unresolved degree is nine.
2. In K=F_{5^9}, no ratio-injective pair of four-dimensional F_5-spaces can have either member containing a scalar multiple of the cubic subfield E=F_{125}. This is a complete restricted field-level exclusion, NOT a nonrepresentability theorem for all four-spaces in degree nine.
3. For general finite F=F_q and cubic E/F and K/E, every ratio-injective pair of F-four-spaces in which one contains an E-line has the normalized graph form in §2 and the exact scalar tests in §3. These reductions can be applied to other q without enumerating the ambient Grassmannian.

## 1. Positive tail

The [height-four binary manuscript](height-four-binary-degree-nine-agent20.md), §1, proves the rank-one q-matroid criterion: for F-spaces A,B in K, the block sum represents the abstract direct sum exactly when the projective product map (Fa,Fb) -> Fab is injective, equivalently (A*/A*) intersect (B*/B*)=F*. Taking independent b,b' gives A intersect (b'/b)A=0, hence m>=2 dim A. For m=2k>=8, take four-spaces A,C in the degree-k subfield and B={x+theta x^q:x in C}, theta outside that subfield. Comparing the two subfield coordinates proves that any B-ratio in the subfield belongs to F*.

For q=5 take the polynomial spaces

    A0=span(1,X,X^2,X^3),
    B0=span(3X+3X^2+X^3,
            3+2X+3X^2+X^4,
            4+X^2+X^5,
            3+3X+X^2+X^6).

In base-five coefficient encoding the B basis is (215,713,3154,15668). The degrees are distinct. The exact [literal Python certificate](../sims/height_four_quinary_tail_agent20.py), blob 0aeb063abe1e93060968caac9624acefa063f79e, enumerates every nonzero coefficient vector and normalizes its first nonzero coefficient to 1. There are 156 projective points in each space and all 24,336 normalized ordinary polynomial products are distinct, of maximum degree 9. Evaluating at an element of exact degree m>=10 preserves dimensions and projective product injectivity, since any product difference has degree <=9<m. The total degree nine attains A39's polynomial lower bound. This proves Statement 1.

## 2. Complete normal form for the cubic-subfield lane

Assume a ratio-injective pair A,B of F-four-spaces with B containing a scalar E-line. Independent nonzero scalar multiplications of A and B preserve the property. Scale B to contain E and write B=E+F theta for theta in K outside E.

Since every nonzero E element is a B-ratio, A must be E-scattered: F-independent a,a' in A are E-independent. Its E-span must be K; otherwise A and lambda A for lambda in E outside F are F-four-spaces in an F-space of dimension <=6 and intersect nontrivially.

Take an F-basis a_0,...,a_3 of A. There is a unique E-relation up to scalar between these four vectors. The F-span of its coefficients has dimension exactly three. It is at most three because E/F has degree three. Rank one would give an F-relation; rank two would express the coefficient vector as alpha u+beta v with F-independent u,v in F^4 and E-nonzero alpha,beta, yielding E-dependent F-independent vectors of A. Thus rank three. Changing the F-basis puts one relation coefficient equal to zero; the other three basis vectors span an F-three-space A_3 in an E-plane W. They E-span W by scatteredness.

Every E-plane in K is a scalar multiple of E+E theta. Indeed the stabilizer in K* of any E-plane is E*: a stabilizing element outside E generates K as an E-algebra (degree three is prime), which would make the plane all of K. Hence every orbit has size (q^9-1)/(q^3-1), the number of E-planes in E^3. Scale A to arrange W=E+E theta.

A_3 intersects E trivially. If a is a nonzero element of that intersection, choose b in A_3 E-independent of a. Then theta a belongs to W=E a+E b. Writing theta a=e a+e' b gives (theta-e)a=e'b with both factors in B, and e' nonzero since theta is outside E. This contradicts ratio injectivity. Projection onto the theta coefficient therefore identifies A_3 with E, so

    A_3={f(x)+x theta:x in E}

for an F-linear f:E->E. Such maps are exactly f(x)=a x+b x^q+c x^(q^2) (uniqueness by the polynomial root bound, equality of F-dimensions nine). The graph is E-scattered precisely when N(b) != N(c), where N is the norm E/F. Here is a proof including necessity. The alternating F-bilinear map phi_0(x,y)=x^q y-x y^q induces an isomorphism exterior^2_F E -> E: every nonzero bivector in dimension three is decomposable, and phi_0 is nonzero on independent pairs. The graph determinant is b phi_0-c phi_0^(q^2). The map z -> b z-c z^(q^2) is invertible exactly when N(b)!=N(c), because the image of z -> z^(q^2-1) on E* is the norm-one group, and the zero-coefficient cases are immediate. This proves the equivalence.

Choose one vector of A outside A_3, scale A by an E-unit to make its theta^2 coefficient 1, and subtract a graph vector to eliminate its theta coefficient. We may also replace theta by theta+a (which leaves B unchanged) and repeat the subtraction; this absorbs the scalar term a x in f. Thus for some k in E,

    A={f(x)+k t+x theta+t theta^2:x in E,t in F},
    f(x)=b x^q+c x^(q^2), N(b)!=N(c).

There is one further useful normalization: replace B by h B (h in E*), theta by theta'=h theta, and A by h^2 A. In the new coordinates x'=h x, this replaces (b,c,k) by (b h^(2-q), c h^(2-q^2), h^2 k). For q=5 both exponents 2-5=-3 and 2-25=-23 are coprime to 124, so if b!=0 we can put b=1, and if b=0 we can put c=1. Hence it suffices to check 94 graphs f=x^5+c x^25 with N(c)!=1, and the single graph f=x^25. All choices of k in E must be checked. The norm restriction and the normalizations use only ratio-invariance, not a heuristic orbit sample.

## 3. Exact tests for this normal form

For any F-independent u,v in an E-scattered A, a B-ratio collision is equivalent to theta(tu+t'v) belonging to E u+E v for some t,t' in F, not both zero. Indeed expand the two B coefficients, and use E-independence. Thus ratio-injectivity is equivalent to

    det_E(u,v,theta u) != 0

for every F-independent u,v in A. In one direction use a nonzero linear combination tu+t'v and a second independent vector of that two-plane. Conversely if the determinant vanishes, theta u is an E-combination of u,v, producing a collision with B.

Write theta^3=r0+r1 theta+r2 theta^2, with r_i in E. For x in E and y!=0 in E, put

    u=(f(x)+k,x,1), v=(f(y),y,0)

in the E-basis 1,theta,theta^2. The determinant with theta v is

    det(u,v,theta v)=y^2 (f(x)+k-x z+z^2), z=f(y)/y.

It follows that for each graph with ratio set R={f(y)/y:y in E*}, k must avoid

    {x z-f(x)-z^2:x in E,z in R}.                       (T1)

For the other determinant use theta u=(r0,f(x)+k+r1,x+r2). Direct expansion gives

    det(u,v,theta u)=L_x y+D_x f(y),
    L_x=(f(x)+k)(x+r2)-r0,
    D_x=f(x)+k+r1-x(x+r2).

Hence for every x in E one must have L_x!=0 if D_x=0, and -L_x/D_x not in R otherwise. (T2)

These tests are also sufficient, provided A is E-scattered and the cubic for theta is irreducible. Pairs in A_3 already satisfy the determinant test because the graph has nonzero theta coefficient on every nonzero vector, so theta v lies outside W. If both vectors are outside A_3, normalize their last coordinates to 1 and subtract one from the other, producing a nonzero A_3 vector; the determinant test reduces to T2. Mixed pairs are exactly T1 and T2. For the negative result only necessity is needed; we even allow reducible cubics in the census.

## 4. Complete quinary census

Use E=F_5[Z]/(Z^3+Z^2+1), irreducible by evaluation at all five elements of F_5 (values 1,3,3,2,1). The [C++ certificate](../sims/height_four_quinary_subfield_agent20.cpp), blob 3f725d7e51dadd383383c531ae5154126d7cbaf7, uses ordinary coefficient multiplication and reduction in this field, checked inverse tables, and Frobenius powers. It enumerates the 95 normalized graphs, every k in E via T1, and all 125^3 triples (r0,r1,r2) for each T1 survivor. The graph ratio set has exactly 31 points in every case, also checked directly.

Exactly 16 graph/k pairs survive T1; in base-five coefficient coding these are (b,c,k):

    (1,2,2), (1,3,1), (1,4,1), (1,5,13),
    (1,29,100), (1,31,123), (1,42,99), (1,54,25),
    (1,56,115), (1,63,32), (1,65,108), (1,84,36),
    (1,98,56), (1,100,18), (1,123,48), (0,1,1).

All 31,250,000 triples fail T2. Exact local C++ result:
    
    graphs=95 surviving_k=16 triples=31250000 passing=0 irreducible=0

Compile with g++ -O3 -std=c++17 (assertions enabled) and run with no arguments. This is a complete finite arithmetic certificate for the normalized family, not a random search. No Lean certificate or independent nonauthor review is claimed. In particular no pair containing a cubic-subfield line in either member exists in degree nine over F_5. The unrestricted degree-nine question remains open; both spaces must avoid every cubic-subfield line. The proof does not exclude other E-span profiles or arbitrary four-spaces.

## 5. Reusable exact augmentation criterion

For any finite extension K/F, let R_A=(A*/A*) outside F*. Suppose B is already ratio-injective with A. For v outside B, the extension B+Fv is ratio-injective with A exactly when

    v not in union_{lambda in R_A} (B+lambda B).

Proof: a new collision is equivalent to (s-t lambda)v=lambda b'-b for b,b' in B, s,t in F not both zero. The coefficient is nonzero. If t=0 its inverse is an F-scalar. Otherwise put mu=1/(s-t lambda), which is a non-F ratio from A because R_A is closed under nonconstant F-Mobius transforms. Then mu lambda=(s mu-1)/t, so the possible v lie in B+mu B. Conversely v=b+lambda b' gives v-b=lambda b' and a collision; if v outside B then b'!=0. The union is unchanged when lambda is replaced by a nonzero affine F-transform, so one representative per affine orbit suffices. Working in K/B, mark the dim(B) generator span of the projected lambda B for each orbit. This yields an exact bitset extension search for any seed B and can be iterated. B3 seed sampling using this method did not find an unrestricted degree-nine witness; no global negative conclusion is drawn from sampling.

Bounded contextual search found the general multi-Sidon product criterion (Zullo, *Multi-Sidon spaces over finite fields*) and related scattered/Sidon graph constructions (Castello et al., DOI 10.1007/s10801-023-01275-x), but did not locate the cubic-subfield reduction or this quinary census. No exhaustive novelty claim or additional original count.
