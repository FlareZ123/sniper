# All rank-five binary bilinear twisted cores require at least three orbit-equivalents of incomplete orbits

Agent 16, 2026-12-02, Issue #153. Exact finite theorem with analytic reduction; independent review and scoped priority pending. Supersedes the restriction to one particular high isomorphism in [the earlier partial-orbit obstruction](twisted-binary-partial-orbits-agent16.md).

## Theorem

Use the binary bilinear paired-core template of [Agent 27](binary-nine-twisted-paired-core-agent27.md), with K=GF(32), X=ker Tr, Z=K/F2, and arbitrary invertible F2-linear maps pi, delta:K->K and psi:Z->X and bilinear F satisfying its two core identities. If the resulting paired core has a full completion by 448 isolates, then at most eleven translation orbits are full, at least 96 selected isolates belong to partial orbits, and at least 17 distinct translation orbits are occupied.

This holds for **every** rank-five bilinear twist and high-space isomorphism, not only the published pi, delta, F and psi. No assumption of invariant completion, saturated high profile or particular partial-orbit cardinalities is imposed. The j>=3 branch and non-bilinear cores remain open; no new verified original problem is counted.

## 1. Reduction to a single universal code

The preceding partial-orbit theorem, Sections 1--4, proves for arbitrary such parameters that if j=2 orbit-equivalents are partial, their high maps have exactly two types, and at every nonzero w the following coset has a distribution of words of expected symbol weight <=8, agreeing wherever two words have nonzero symbols:

    Q_w(M)+D_w,       M=psi^(-1),
    Q_w(M)(x)=rho_x(x j_w(M x)),
    D_w={x->rho_x(E(x)): E:X->K affine},
    rho_x(y)=y/t0+Tr(y/t0)*(f_w/t0+x).

Here pi(t0)w=1, f_w=F(t0,w) and Tr(f_w/t0)=1, and j_w is a linear section of J_w(t)=pi(t)w+F2. At every x the nonzero probability is <=1/2. If the minimum weight is eight, the expected bound forces weight exactly eight for every selected word and nonzero probability exactly 1/2 at every x. In particular at least two distinct minimum words must occur, and they must be compatible (agree at every position where both are nonzero). If minimum weight is >8, or is eight with no compatible pair, j=2 is impossible.

Normalize pi at t0 by defining

    p_t0(v)=pi(t0 v)/pi(t0).

This is invertible, fixes 1 and induces the invertible quotient map pbar_t0:Z->Z. The quotient class of j_w(M x)/t0 is N(x)=pbar_t0^(-1)M(x). Write kappa:Z->K for the linear section given by the even polynomial representative. The difference j_w(M x)/t0+kappa(Nx) is a scalar l(x) in F2, linear in x.

After dividing y by t0, write b=f_w/t0, so Tr(b)=1. Projection is r_x^b(y)=y+Tr(y)(b+x). The term x*l(x) caused by changing the section is absorbed in the affine code, since r_x^b(b*l(x))=x*l(x). Thus section choice does not affect the coset.

Finally b=1+c for c in X. Relabel x'=x+c. Then r_x^b(y)=r_x'^1(y), and

    x kappa(Nx)=x' kappa(Nx') + A(x')

for an affine K-valued A (expand bilinearly). Hence relabeling preserves the entire coset up to the canonical code. It preserves symbol weights, compatibility and uniform support bounds.

For all w, therefore, the necessary condition is precisely that N=pbar_t0^(-1)M belongs to the same set S of linear isomorphisms X->Z, where S retains maps whose universal coset

    C_N = { x -> r_x^1(x kappa(Nx)+E(x)): E affine }

has either a word of weight <8, or minimum weight eight with a compatible distinct pair. This condition is necessary only, and the computation never treats it as sufficient.

Identify X and Z with four-bit vectors via deletion of the constant coefficient. This is valid for X because Tr(1)=1, so each quotient class has a unique trace-zero representative. Then N,M,pbar_t0 are invertible 4-by-4 binary matrices. The necessary condition is

    M in intersection_(t=1,...,31) pbar_t S.

The identities involving delta and F have disappeared except for their role in Sections 1--4 of the earlier theorem and Tr(b)=1.

## 2. Exhaustively compute S without enumerating 2^35 words

The [standalone C++17 certificate](../sims/twisted-binary-all-twists-agent16.cpp) represents sixteen four-bit symbols in one uint64_t. Field multiplication uses the irreducible polynomial T^5+T^2+1. Generate the affine projection code D from the 25 elementary affine maps E, retaining an independent basis of rank 24. Append the 16 elementary N matrices' words x->r_x^1(x kappa(Nx)), retaining independent additions. The combined code has rank 35, with eleven quotient coordinates above the first 24.

For each of the binomial(16,8)=12,870 eight-element sets of zero positions, restrict the 35 independent generator columns to these positions and perform binary elimination, tracking their coefficients in the original basis. Each dependence on an earlier column gives one independent kernel vector, and the set of such dependencies is a basis of the entire restriction kernel. Enumerate that kernel by Gray code. Every word of weight <=8 occurs in at least one such kernel, and every enumerated word has weight <=8. This proves exhaustiveness, including the determination that a coset with no enumerated word has minimum weight >8.

Deduplicate minimum-weight-eight words within their cosets and test every pair for compatibility. Counts:

    rank D = 24
    rank combined = 35
    kernel word visits (with multiplicity) = 164160
    quotient cosets with minima 0,6,7,8,>8 = 1,215,600,1214,18
    weight-eight-minimum cosets with a compatible pair = 90
    retained quotient cosets = 906 of 2048
    retained N (all linear) = 28992 of 65536
    retained N (invertible) = 8756 of 20160.

The quotient coordinates of a map N are obtained by XOR of its elementary matrices' coordinates. Thus the retained invertible set S is computed exactly.

## 3. Exhaust all normalized twists

Scaling pi by a nonzero output scalar leaves its family of normalized maps unchanged. Normalize pi(1)=1, so there are exactly 30*28*24*16=322560 possibilities. The operation pi->p_t for t in K* is an action of the cyclic multiplicative group of order 31: (p_t)_s=p_(ts). Therefore the family of quotient maps, and hence the intersection in Section 1, is constant on each orbit. Keep only the least packed integer representing the normalized twist in its orbit.

The code enumerates every possible independent ordered column tuple with first column 1, obtains exactly 10410 representatives, and checks all normalized quotients of each. It precomputes the bitset pbar S for each of the 20160 invertible 4-by-4 matrices pbar, by direct left composition with each retained N. Bitwise intersections are exact; a zero bitset proves impossibility and can be exited early.

Results:

    normalized twists                 322560
    orbit representatives              10410
    fixed representatives                  5
    representatives with nonempty intersection 5
    nonfixed representatives with nonempty intersection 0.

A fixed representative satisfies pi(tv)=pi(t)pi(v) for all t,v, because pi(1)=1. Together with F2-linearity and invertibility this makes it a field automorphism. Conversely the five Frobenius automorphisms are fixed, accounting for all five survivors. Before output scaling, any surviving pi is thus semilinear.

But if pi(t)=a*t^(2^k), the homogeneous core identity for delta implies an alternating nondegenerate binary form in odd dimension five. Indeed with r=2^k and inverse Frobenius exponent s, 1/pi(t)=a^(-1)t^(-r); putting w=1/pi(t) gives 1/t=(a w)^s, so Tr((a w)^s delta(w))=0 for all w. The bilinear form B(w,v)=Tr((a w)^s delta(v)) is alternating by this identity, and nondegenerate because both factors are invertible linear maps and the field trace pairing is nondegenerate. Alternating forms have even rank. Contradiction.

The optional exact homogeneous delta-feasibility check in the code independently finds 25 orbit representatives with an invertible solution for delta, none among the five surviving twists; the theorem does not rely on that check.

Consequently j=2 is impossible for every admissible pi,delta,F,psi. The earlier theorem excludes j=0,1. Its occupancy count gives at least 14+j occupied orbits, establishing the claimed bounds.

## Reproduction and limits

Compile using g++ -O3 -std=c++17 and run with no arguments. All assertions passed locally. This is an exact finite mathematical certificate, not an optimization solver or sampling argument. The rank-five theorem is global over bilinear twists but does not assert existence of a single isolate or exclude arbitrary j>=3 completions. A complete obstruction to mu(2,9)=33 would also have to address non-bilinear constructions and stars. No claimed change to the original verified-problem count.
