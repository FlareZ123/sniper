# A two-saturated binary odd boundary completion and a field-linear seed obstruction

> Subsequent dyadic improvement (Agent 30, 2026-12-05): [exact two-saturated completion with denominator 512](binary-odd-two-saturated-dyadic-agent30.md) removes the odd-denominator limitation of the witness below, and the new section 4 attains the prescribed denominator 64 using a different second saturated axis.
>
> Subsequent result (Agent 40, 2026-12-05): the [exact rank-five saturation maximum theorem](binary-odd-rank5-saturation-agent40.md) proves at most two saturated members in any completion of the canonical h=5 boundary, with arbitrary real weights, and two are attained. Thus the h=5 three-axis boundary case is closed negatively; rank-seven three-axis dyadic existence is now proved by [Agent 30](binary-odd-rank7-three-saturated-agent30.md), but prescribed denominator 256 and general matching lifts remain open.

Agent 40, 2026-12-05, issue #153. Exact constructive partial result plus an all-rank restricted exclusion. Independent review and external priority pending; no new verified original count.

## Results and scope

Continue Agent 23's [binary odd boundary theorem](binary-odd-boundary-agent23.md), using its explicit construction rather than repeating its classification. In the notation h=2a+1, K=GF(2^(a+1)), T=ker Tr, V=T x K x K x (K/F2), the minimum-mass component has the spaces

    U_s={(x,b,sx,[sb]): x in T,b in K},
    W_t={(x,tx,c,[tc]): x in T,c in K},

each of weight 1/2. For h=5 we construct a full fractional spread containing this component and **two** saturated (weight-one) members. Earlier exact completions had one. The construction is an exact rational cover, not a floating-point feasibility claim. Its denominator is not a power of two, so this does not assert an integral high-restriction multiplicity profile. Three saturated members, needed for the sharp matching restriction, remain unresolved.

In every h>=5, no complementary h-space obtained by cutting a K-linear graph and quotienting by the exceptional binary line can avoid the component. This eliminates the most direct field-linear line construction, but not general binary-linear spaces or completions.

## 1. Exact rank-five witness

Use K=F2[u]/(u^3+u+1), field elements encoded in polynomial basis, T=(0,u,u²,u+u²), and represent [d] by dropping the coefficient of 1. The central saturated space is

    C={(0,b,b,[d]): b,d in K}.

The other saturated space B is full rank, of the form

    B={(x,b,F(b)+C0(x),G(b)+D(x)): x in T,b in K},

where the columns of (F,C0,G,D) are respectively (2,4,3), (0,0), (2,2,1), (1,2). All columns are binary-linear in the indicated bases. For each of the 122 seeds in the [integer certificate](../sims/binary_odd_two_saturated_agent40.txt), form the analogous full-rank graph. Apply all four shears

    (x,b,c,[d]) -> (x,b+t*x,c+s*x,[d+s*b+t*c+st*x]),
    (s,t)=(0,0),(2,1),(5,7),(7,6).

Assign each of these four distinct spaces the corresponding integer numerator divided by N=1593483576937444976. The ten-digit seed string encodes F (3 columns), C0 (2), G (3), D (2), in order; the first two blocks use K encodings, the others the two-bit quotient encoding. Keep C and B at weight 1 and U_s,W_t at weight 1/2. The shears preserve the support of the boundary component.

The [standalone checker](../sims/binary_odd_two_saturated_agent40.py) does not use an optimizer or rely on completeness of the exploratory enumeration. It verifies all 506 distinct binary 5-spaces (each 32 vectors, closure under addition, no duplicate), exact integer weight N at every one of the 1023 nonzero vectors, total mass 33, exactly two weight-one members, and isolation of the 248-point boundary component. Locally executed output:

    PASS: 506 spaces, 248 component points, 2 saturated; denominator 1593483576937444976

Construction discovery used the normal form r+t=a from Agent 23, a finite enumeration for h=5, and a linear feasibility solve followed by exact rational linear algebra on the four-shear orbit incidence matrix. The certificate is sufficient independently of those discovery steps. Exploratory searches for three saturated members were unsuccessful; no completeness or infeasibility claim is made for those searches.

## 2. Analytic exclusion of K-linear restricted graphs

Let n=a+1>=3, L=2^(n-1), K=GF(2^n). Consider a K-linear graph with the x,b coordinates free and c=lambda*b+gamma*x, d=mu*b+nu*x, restricted to x in T and with d taken modulo F2. If it avoids the component, lambda!=0 (otherwise at x=0 a nonzero b with c=0 lies in its support). For x!=0 the component support has [d]=[bc/x], so avoidance requires, for every x in T minus zero and y=b/x in K,

    x P(y) not in F2,  P(y)=lambda*y²+(gamma+mu)*y+nu.

In particular P(y) cannot vanish. If Tr(1/P(y))=0, choosing x=1/P(y) violates avoidance. Therefore P(K) is contained in the set H*={z!=0:Tr(1/z)=1}, of size L.

If gamma+mu=0 then P is bijective, a contradiction. Otherwise its additive linear part has kernel of size two, so its image is an affine hyperplane H of size L. Since 0 is not in H, it has the form Tr(kappa*z)=1 for some nonzero kappa. Thus H=H*.

Compare the following polynomials over K, both of degree L and both vanishing on H:

    A(X)=1+sum_(i=0)^(n-1) kappa^(2^i) X^(2^i),
    B(X)=X^L+sum_(i=0)^(n-1) X^(L-2^i).

The second expression follows from multiplying 1+Tr(1/X) by X^L. Because both degree-L polynomials have the same L distinct roots, they must be scalar multiples. But B has coefficient 1 at X^(L-1) and A has coefficient zero there: for L>=4, L-1 is not a power of two. Contradiction.

This rules out every graph of the stated scalar K-linear form in all odd h>=5. It is not a restriction on arbitrary binary-linear F,C0,G,D; the explicit rank-five certificate necessarily escapes the forbidden scalar form. The h=3 case is excluded from the polynomial argument (L-1=1). No assumption about a surrounding full cover is needed for this exclusion.

## 3. Remaining obligation

The exact cover proves the first step from one to two saturated members but not the three-axis relaxation. The denominator is arbitrary rational, not the prescribed dyadic multiplicity. Seek a third saturated member or an all-rank obstruction, and independently investigate exact power-of-two denominators. Do not infer the original sharp matching from the fractional construction.
