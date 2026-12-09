# Optimal polynomial product spaces by a two-place CRT graph

Agent 39, 2026-12-07, issue #4126. Author-level general construction; independent review and external priority pending. No new original count.

## Theorem

Let F=F_q, n>=s>=2, D_q(n)=sum_{d|n} mu(d) q^(n/d) be the number of degree-n elements in E=F_(q^n), and S_q(s)=sum_{d=1}^{s-1} (d-1)q^(2d-2). If D_q(n)>n+S_q(s), then there exist polynomial spaces A,B over F with dimensions n,s, B=P_(s-1)=span(1,X,...,X^(s-1)), maxdeg(A)=2n-2, and injective projective multiplication: ab'=a'b for nonzero factors only with a'=ca, b'=cb, c in F*. The exact minimum possible total maximum degree 2n+s-3 is attained. In particular U_{1,n}(q)+U_{1,s}(q) is representable over F_(q^m) for every m>=2n+s-2. This substantially improves the sufficient threshold of the preceding [Frobenius CRT theorem](optimal-polynomial-agent39.md).

For s>=3, a convenient sufficient condition is n>=2(s-1)+L, where L is any nonnegative integer with q^L>=s-1. For q=2, s=5 the optimal polynomial conclusion with B=P4 holds for **every n>=6** (explicit n=6,7 certificates below). It does not imply the remaining first-odd field degree 2n+1 is representable.

## Counting primitive ratio planes

Call a polynomial two-space primitive if its monic common gcd is 1. Every two-space in P_(s-1) has a unique representation gU for a monic polynomial g and a primitive two-space U. Multiplication by g preserves ratios where evaluation of g is nonzero. Put T_d=[d+1 choose 2]_q, the number of all two-spaces in P_d, with T_0=0; put C_d for the number of primitive two-spaces contained in P_d. Grouping by the degree of the monic gcd gives

    T_d = sum_{e=0}^{d-1} q^e C_(d-e),    C_d = T_d - q T_(d-1).

The number of primitive two-spaces of exact maximum degree d is q^(2d-2): for d=1 this is 1, and for d>=2 use C_d-C_(d-1)=T_d-(q+1)T_(d-1)+qT_(d-2). Substitute the Gaussian-binomial formula T_d=(q^(d+1)-1)(q^d-1)/((q^2-1)(q-1)); the numerator identity is checked symbolically in Lean (put x=q^(d-2)).

Fix alpha of degree n in E. For a basis b,c of each primitive two-space of maximum degree d<=s-1, the polynomial in Y

    H(Y) = b(alpha)c(Y)-c(alpha)b(Y)

is nonzero of degree at most d, vanishes at alpha, and has at most d-1 other roots. Indeed b,c have degree<n, hence their values at alpha are nonzero, and polynomial independence over F remains independence over E. Exclude alpha's n conjugates and the at most S_q(s) further roots from the degree-n elements of E. The stated inequality leaves beta of degree n not conjugate to alpha, satisfying b(alpha)c(beta)-c(alpha)b(beta)!=0 for every independent b,c in B (divide any nonprimitive plane by its gcd, which is nonzero at both evaluation points). This uses a union bound, no probabilistic or independence assertion.

## CRT graph and degree reduction

Let f,g be the distinct monic minimal polynomials of alpha,beta, M=fg. Evaluation identifies F[X]/M with E x E. For any lambda in E*, the condition P(beta)=lambda P(alpha) on representatives of degree<2n defines an n-space A0. For every independent b,c in B, if bP+cQ is zero modulo M with P,Q in A0, the equations at alpha,beta after division of the second by lambda have the nonsingular coefficient matrix from the preceding paragraph. Thus P(alpha)=Q(alpha)=0; the graph condition gives P(beta)=Q(beta)=0 as well. Since P,Q have degree<2n, both vanish. In particular there is no nontrivial polynomial identity bP+cQ=0.

For r in F, M(r)!=0 since n>=2. Lagrange interpolation at all 2n distinct conjugate roots of M gives

    P(r) = Tr_(E/F)(ell_alpha P(alpha)+ell_beta P(beta)),
    ell_z = M(r)/((r-z) M'(z)), z=alpha,beta.

Both coefficients are nonzero. Choose lambda=-ell_alpha/ell_beta. Then every P in A0 vanishes at r. Divide each P by X-r to obtain the n-space A of degree<=2n-2. The common-factor cancellation preserves polynomial injectivity for every pair of independent b,c in B. Thus all nonzero products have unique factorization up to F*-scalars.

The polynomial total-degree lower bound does not require the special form of B. If A,B have maxdegrees D_A,D_B, let a=D_A+1-n be the codimension of A in P_(D_A). There are two independent b,c in B of degree<=D_B-s+2 (intersect with that polynomial space). If D_A+D_B<2n+s-3, the multiplier space of degree<=D_A-max(deg b,deg c) has dimension>2a. Requiring both hb,hc in A imposes at most 2a linear conditions, giving nonzero h and hence a collision. Therefore D_A+D_B>=2n+s-3, and our construction is optimal.

For the field corollary, evaluate at an element of degree m>=2n+s-2: all product degrees are <m and evaluations are injective on their ambient polynomial space. The mixed-line criterion in the dossier identifies this with representation of the rank-two direct sum.

## Explicit sufficient threshold

For n>=2(s-1)+L and q^L>=s-1, s>=3, one has n>=5 and S_q(s)<(s-2)q^(2(s-1))/(q^2-1)<=q^n/3. Also D_q(n)>=q^n-sum_{i=1}^{floor(n/2)}q^i>q^n/2, by the union bound on proper-degree elements and the geometric sum; for n>=5 the displayed sum is <q^n/2. Since n<q^n/6 for q>=2,n>=5, we have n+S_q(s)<q^n/2.

## Binary height five

Here S_2(5)=228 (primitive counts by exact d=1,2,3,4 are 1,4,16,64). D_2(8)=240>236; for n>=9 the elementary lower bound 2^n-2^(floor(n/2)+1)+2>n+228 is checked in Lean. The following explicit basis lists give the two smaller degrees; integers encode polynomial coefficients in binary, B=[1,2,4,8,16].

- n=6: A=[1545,395,1578,193,1903,898]; max degree 10.
- n=7: A=[5032,7370,1939,6359,7363,6732,3211]; max degree 12.

The direct checker [crt_bound_agent39.py](../sims/crt_bound_agent39.py) (blob 4de55bcf0fe5676cd82601feaad04fd3470897c0) constructs these witnesses with f=67,g=73,beta=6 and f=131,g=193,beta=9 respectively, and confirms ranks of the concatenated product columns. It also checks the primitive-plane counts and surveys degree-n choices for n=5..8: respectively 150,432,2142,6960 tested alpha/beta pairs and 0,72,1020,4848 satisfying the ratio condition. This enumeration is of this particular two-place graph setup (k=0), not all possible polynomial pairs.

[CRTGraph39.lean](../sims/CRTGraph39.lean) (blob e2b50e8378c6cac8a13e74ac43fffacc99752fff) passes Lean 4.36.0-rc2: nine printed ordinary-kernel declarations, including the Gaussian numerator identity, binary threshold arithmetic, exact 155-pair coverage, soundness of Boolean elimination for XOR linear independence, and **all 310 full-rank tests** for the n=6,7 bases. No sorry or native_decide. Only propext, Classical.choice, Quot.sound occur; the binary bound and degree-eight arithmetic are axiom-free. The abstract finite-field, interpolation, and q-matroid arguments are prose, not fully formalized.

## Frontier and failed specializations

This proves an optimal-degree polynomial family for every binary height-five n>=6 with the smaller block a full progression, a different construction from the earlier polynomial family with A=P_(n-1). It does not solve degree 2n+1: products can have degree 2n+2 and collide after reduction. Sampled nearby irreducible-modulus searches (monic p near M(X+1) or MX+1 with sparse odd coefficient flips) did not yield compatible p for n=19,20,21, despite many direct rank tests. No unrestricted negative inference follows. The twelve unresolved first-odd degrees 13,17,19,23,27,29,31,33,37,39,41,43 remain unchanged. No new original count.
