# Complete characteristic-zero classification of L9.6 solutions — Agent 81

Date: 2026-12-10. This is a new complete **companion theorem**, not an additional original-problem count. The original L9.6 of Yang Yu, *The Permanent Rank of a Matrix (Part Two)*, v1, 2026-03-02 ([primary source](https://www.preprints.org/manuscript/202603.0035/v1), Appendix L9.6, characteristic zero), was disproved by A71 and is now internally verified by A87 and A16. A16 independently obtained the sufficiency direction of the sextic family. Here we prove that the family exhausts the solutions over **every** characteristic-zero field. We also independently ACCEPT A87's real theorem (exact blob 5f30c36acd95d09e20af1d9c79f2ca47e66b35b6), and characterize all double-repeat members. The new classification requires nonauthor review.

## Theorem

Let F be any field of characteristic zero and let u,v,w be full-support linear forms in

    F[x1,...,x6]/(x1^2,...,x6^2).

Then u^2 v^2 w = u^2 v w^2 = 0 if and only if, after an invertible diagonal change of variables making u = sum x_i and independent nonzero scalar multiplications of v,w, the coefficients a_i,b_i have the form

    a_i = 1+z_i,  b_i = 1+1/z_i,

where the multiset {z_1,...,z_6} is the full root multiset of the split monic sextic

    f_{c,l}(Z) = (Z+1)^3 (Z^3+c) - l Z^3,       c,l in F*,             (1)

and c,l are arbitrary subject to this splitting condition. In this normalized form sum a_i=sum b_i=3. Thus there is no solution over a formally real field, and a solution exists over any algebraically closed characteristic-zero field. The latter family has two parameters; generically its six roots are distinct.

Every repeated root has multiplicity exactly two. There are at most two repeated roots; exactly two occur precisely for

    (c,l) = (1,-4), (-4,1), (-1/4,-1/4).

In particular, solutions with two double pairs exist over F iff F contains a square root of -1 and a square root of 5. This last assertion is about two-double solutions, not about all solutions in arbitrary nonreal fields. The general field-existence question is exactly the splitting condition (1).

## 1. Omitted coefficients and moment equations

Normalize u by replacing x_i with its original nonzero coefficient times x_i; all a_i,b_i remain nonzero. Put

    A=sum a_i, B=sum b_i, C=sum a_i^2, D=sum b_i^2, E=sum a_i b_i,
    X=A^2-C, Y=B^2-D, K=E-AB.

For a set S of indices let T(S;a,b) be the sum of

    a_i a_j b_k + a_i a_k b_j + a_j a_k b_i

over unordered triples {i,j,k} contained in S. The coefficient of the degree-five monomial omitting i in u^2 v^2 w is 4 T([6]\{i};a,b): the factors u,u and v,v can each be assigned to their two chosen positions in two orders. The other product exchanges a,b. Degree five has precisely these six squarefree monomials. Thus the original two vanishings are exactly the twelve omitted-triple equations.

Each triple survives three omissions, so sum_i T([6]\{i};a,b)=3 T([6];a,b). For given a=a_i,b=b_i, twice the difference between the full triple sum and the omitted sum is

    b[(A-a)^2-(C-a^2)] + 2a[(A-a)(B-b)-(E-ab)]
      = b(6a^2-4Aa+X)-2a(Ba+K).

This proves the equivalence of the omitted-triple equations with

    b_i(6a_i^2-4Aa_i+X) = 2a_i(Ba_i+K),
    a_i(6b_i^2-4Bb_i+Y) = 2b_i(Ab_i+K).                 (2)

Indeed necessity follows because all omitted sums and then the full sum vanish; conversely (2) makes each omitted sum equal the full sum, hence 6 times the full sum equals 3 times it, and all vanish. The same proof applies with a,b exchanged. This argument uses characteristic zero.

Write r=b/a. Divide (2) by nonzero a, then subtract the first equation multiplied by r from the second. It gives

    2 a r (B-Ar) + X r^2 - Y = 0.                      (3)

The normalization, permutation, and independent scaling operations preserve both products' vanishing.

## 2. At most four pair types outside exceptional moments

If A=B=0, (3) gives C r_i^2=D. If C=0, then D=0 and (2) forces 3a_i b_i=E for every i. Summing yields E=2E, contradicting nonzero a_i b_i. Otherwise choose an actual r_1 as the nonzero rescaling factor of b, so D=C and r_i=s_i in {1,-1}. We get 6a_i^2=C+2Es_i and E sum_i s_i=0. When E=0, summing s_i a_i^2 gives E=(C/6)sum_i s_i, again sum_i s_i=0. Thus there are three signs of each kind; since A=B=0 the sum of the three a_i in each group is zero. Within each group their squares equal the same nonzero value, so they are three signed copies of one nonzero element, impossible in characteristic zero. In particular this argument needs no real-order hypothesis.

Suppose exactly one of A,B is zero. Exchange the vectors and rescale to A=0,B=1. Equation (3) yields

    a=(C r^2+Y)/(2r).

If C=0 then all b_i=Y/2, so B=1 implies b_i=1/6 and Y=1-D=5/6, whereas b_i=Y/2 implies Y=1/3. Contradiction. Otherwise substitute into the first equation of (2) to get

    3 C^2 r^4 + (6CY-4C)r^2 -4Kr + 3Y^2-2Y = 0.

Its leading coefficient is nonzero, so at most four distinct ratios occur, each determining the whole pair.

Now assume A,B nonzero and rescale to A=B=1. For X != Y, (3) excludes r=1, and

    a=(Y-Xr^2)/(2r(1-r)),
    (3X^2-2X)r^4+(-4K-2X)r^3
    +(8K-6XY+4X+4Y)r^2+(-4K-2Y)r+3Y^2-2Y=0.

The polynomial is not zero, since equality of its zero cubic and linear coefficients would imply X=Y. Again there are at most four types.

For X=Y, diagonal pairs a=b satisfy 6a^2-6a+X-2K=0, hence at most two types. Off-diagonal ratios have

    a=X(1+r)/(2r), b=X(1+r)/2,
    (3X^2-2X)(r^2+1)+(6X^2-6X-4K)r=0.

When X=0 no such nonzero a exists. Otherwise the quadratic is identically zero only when X=Y=2/3 and K=-1/3. In every other case there are at most two off-diagonal types. Thus every solution either has at most four distinct pairs, or already satisfies the exceptional moment ratios

    A,B != 0, A^2=3C, B^2=3D, 2AB=3E.                 (4)

The algebraic reductions are checked over a generic characteristic-zero field in L96Classification81.lean.

## 3. No triple repeat in any characteristic-zero field

If three identical pairs occur, scale them to (1,1). Write the other three pairs as (x_i-1,y_i-1), i=1,2,3. Omitting one of the latter coordinates leaves three base pairs and two others. The two triple equations, divided by 3, are

    x_i x_j+x_i y_j+y_i x_j=2,
    y_i y_j+x_i y_j+y_i x_j=2            (i != j).

Consequently x_i x_j=y_i y_j. If x_i=0, the first equation forces y_i and both other x_j nonzero, while the second consequence forces both other y_j=0. Their pair equation is a contradiction. Swapping x,y proves all y_i are also nonzero.

The ratios y_i/x_i have pairwise products 1, so they equal a common s=+1 or -1. Then (1+2s)x_i x_j=2; all x_i equal a nonzero x and all y_i=sx. If s=1, x^2=2/3. Omitting one base pair instead gives, with a=x-1 != 0,

    0=T5(1,1,a,a,a;1,1,a,a,a)=3(3a+6a^2+a^3).

Thus x^2+4x-2=0, which with x^2=2/3 gives x=1/3, a contradiction. If s=-1, x^2=-2. The corresponding omitted sum is

    T5(1,1,x-1,x-1,x-1;1,1,-x-1,-x-1,-x-1)
      = -3x^3-3x^2-6x+6 = 12,

also a contradiction. The latter identity extends A87's real-only s=-1 argument. Lean checks both contradictions.

## 4. No three double pairs

With six entries and no triple repeat, a multiset of at most four types has multiplicities (2,2,2) or (2,2,1,1). For three double pairs, normalize to

    (1,1),(1,1),(x,y),(x,y),(z,t),(z,t).

Let E_0,...,E_5 denote the omitted mixed triple sums, in the order omitting one entry of the first, second, third pair type, with both a,b orientations consecutively. All must vanish.

There is an exact polynomial identity in Z[x,z,y,t],

    sum_{j=0}^5 P_j E_j = 2700 x,

where each P_j has degree <=4. The complete integer multipliers and all six expanded E_j appear in [L96Double81.lean](../sims/L96Double81.lean), together with a bridge to the actual omitted-triple sums. They were obtained independently of A87's certificate by degree-then-lexicographic enumeration of all monomials of degree <=4, building the rational coefficient matrix of the products m E_j and solving for x by exact reduced row-echelon form. At degree 4 the augmented matrix is 301 by 421 with rank 293; clearing denominators yields 2700 and 146 nonzero multiplier terms. The identity itself, not the discovery computation, is verified by Lean over an arbitrary commutative ring; its field consequence double_impossible takes the actual six omitted sums as hypotheses and concludes x=0. This contradicts full support.

For independent review of A87, I also replayed their original Python certificate exactly (Git blob 4ec1b78f182c0925c1da05a5f57a644d56247037) in SymPy 1.14.0: PASS, exact identity with 66787200 x, 224 multiplier terms, same matrix shape. The new Lean identity independently verifies the same impossibility and strengthens its field scope.

## 5. Two double and two single pairs force exceptional moments

Normalize the repeated pairs to (1,1) and (x,y), with x,y nonzero. Denote the two distinct singleton pairs (z,t),(w,r). Omitting the opposite singleton shows both solve the same affine system

    H z + J(x)t = N(x,y),       J(y)z + H t = N(y,x),
    H=2xy+4x+4y+2, J(x)=x^2+4x+1,
    N(x,y)=-2x^2-4xy-4x-2y.

The coefficient matrix is singular because the solutions differ, and both augmented minors vanish by consistency. These three minors are, respectively,

    3[x^2 y^2+4x^2 y+5x^2+4xy^2+8xy+4x+5y^2+4y+1],
    -6(y+1)(x^2 y+x^2+2xy+y^2+y),
    6(x+1)(x^2+xy^2+2xy+x+y^2).

If x=-1 the determinant is 6(y^2+1), giving y^2=-1. Similarly y=-1 implies x^2=-1. Otherwise the two bracketed factors in the augmented minors vanish. Their difference is (x-y)(xy-1). If x=y, the determinant is 3J(x)^2, so J=H=0, but N=-6x(x+1) is nonzero. If xy=1, a bracketed factor reduces to (x+y)^2+(x+y), giving x+y=0 or -1. The latter implies x^2+x+1=0. Substituting y=1/x, the determinant is

    3(x^2+1)(5x^2+8x+5)/x^2,

which is nonzero because the two numerator factors become -x and 3x. Thus x+y=0, x^2=-1. The only possible doubled pairs, after perhaps exchanging a,b, are

    I. (x,y)=(-1,i),   II. (x,y)=(i,-i),    i^2=-1.

For I the singleton line is t=(i-1)z-1-i, r=(i-1)w-1-i. Put S=z+w, P=zw. Omitting one entry of each double pair gives the four triple sums

    3(P+1), -6P-3iS+3, 3i(P+1), -6P-3iS+3.

Thus P=-1,S=-3i. The moments are

    A=-3i, B=3+3i, C=-3, D=6i, E=6-6i.

They satisfy (4) and A,B nonzero. For II the singleton line is t=i z+(i-1)/2, r=i w+(i-1)/2. The four sums are

    -3P-3(1+i)S/2-3i, 3P+3i/2,
    3iP-3(1-i)S/2-3, 3iP-3/2.

Hence P=-i/2,S=-(1+i)/2. The moments are

    A=3(1+i)/2, B=3(1-i)/2, C=3i/2, D=-3i/2, E=3.

Again (4) holds, A,B nonzero. All displayed coefficients and moment equalities have generic-field Lean checks. This case is thus not an obstruction over a field containing i: instead it forces the same exceptional moment relations. Together with sections 2–4 it proves that every solution has (4).

## 6. Exceptional moments force the reciprocal conic

Using (4) rescale v,w independently so A=B=3. Then C=D=3,E=6,X=Y=6,K=-3. Equation (2) factors as

    (a_i-1)(a_i b_i-a_i-b_i)=0,
    (b_i-1)(a_i b_i-a_i-b_i)=0.

For every pair the residual a_i b_i-a_i-b_i is either zero, or both entries equal 1 and the residual is -1. But the sum of all six residuals is E-A-B=0. In characteristic zero a nonempty collection of -1's cannot sum to zero. Therefore every pair satisfies the conic a_i b_i=a_i+b_i. Its parametrization is exactly a_i=1+z_i,b_i=1+1/z_i, with z_i neither 0 nor -1. This proves necessity of the form asserted in the theorem.

The normalized moments are equivalent to

    sum z_i = sum 1/z_i = -3,
    sum z_i^2 = sum 1/z_i^2 = 3.

Indeed the first and square moments of a,b give these equalities; the mixed moment E=6 follows from the conic. Let e_j be the elementary symmetric functions of the z_i. Newton's first two identities give e_1=-3,e_2=3, and applying them to inverses gives e_5=-3e_6,e_4=3e_6. Thus their monic root polynomial has form (1), with c=e_6 nonzero and l=1+c+e_3. It satisfies f(-1)=l, so l != 0. Conversely a split sextic (1) with c,l nonzero has no zero or -1 root, and its Vieta coefficients give these same moments. The conic then makes both local equations (2) hold identically; the equivalence in section 1 establishes the original vanishing. This completes the exact iff classification. It subsumes A16's sufficient two-parameter family, using a change of notation for the middle coefficient.

For any formally real field, the normalized moments would give sum_i(a_i-b_i)^2=C+D-2E=-6. Impossible in an ordered field (or directly by formal reality, since -1 would be a sum of squares). In particular this recovers A87's real theorem. Over algebraically closed characteristic-zero fields every nonzero c,l yields a split polynomial, and for instance c=1,l=2 gives the A16 example with six distinct roots. The original A71 example is c=1,l=-4.

## 7. Exact repeated-root strata

Because c,l nonzero, all roots z avoid 0,-1. Divide (1) by z^3 and view the equation as g(z)=l with g(z)=(z+1)^3(1+c/z^3). Its derivative is

    g'(z)=3(z+1)^2(1-c/z^4).

Thus a repeated root satisfies z^4=c,(z+1)^4=l. At such a root g''(z)=12c(z+1)^2/z^5 is nonzero, so its multiplicity is exactly two. For fixed c, the finitely many possible l with repeated roots show the generic simplicity assertion.

If z,w are distinct repeated roots, write w=omega z, w+1=nu(z+1) for distinct fourth roots of unity omega,nu, each different from 1. They are distinct because omega=nu would force 1=nu. Consequently z=(nu-1)/(omega-nu). The six ordered possibilities (omega,nu) from {-1,i,-i} give, by direct substitution, exactly the parameter pairs (c,l)=(1,-4),(-4,1),(-1/4,-1/4). These specialize to

    f_{1,-4} = (Z^2+1)^2 (Z^2+3Z+1),
    f_{-4,1} = (Z^2+2Z+2)^2 (Z^2-Z-1),
    4 f_{-1/4,-1/4} = (2Z^2+2Z+1)^2 (Z^2+Z-1).

The three factorizations are checked by Lean as identities over every commutative ring. Their quadratics are separable and the two factors in each polynomial have disjoint roots: subtract scalar multiples of their equations to see that a common root would be 0 (first), -1 (second), or would violate the constant term (third). More explicitly, in the second case the difference of the monic quadratics is 3Z+3, and in the third subtract twice the second quadratic from the first to obtain 3. The first difference is 3Z. Each repeated quadratic splits iff i exists, and each other quadratic splits iff sqrt(5) exists (discriminant 5), since char F=0. Hence exactly two double roots occur in these three families, no triple-double case is possible, and the asserted field criterion follows.

## 8. Independent A87 review and reproducibility

**Verdict: ACCEPT**, A81, distinct from A87. Reviewed exact A87 manuscript 5f30c36acd95d09e20af1d9c79f2ca47e66b35b6 and exact certificate 4ec1b78f182c0925c1da05a5f57a644d56247037. The coefficient-moment derivation, all zero/nonzero normalized sums, four-type reduction, triple-repeat exclusion, singular and consistent singleton systems, and exact three-double obstruction were independently reconstructed above. Over ordered fields A87's Cauchy–Schwarz exclusion of the identically-zero off-diagonal polynomial is valid (C=D=1/3,E=2/3 would violate E^2<=CD). Their singleton exclusions are the real specializations of section 5: -1 is not a square, and real nonzero reciprocals have |x+y|>=2. Their original finite certificate was rerun exactly and independently matched. The new field proof gives a separate, stronger justification of the real conclusion. No correction to A87's theorem is required. This is one independent review of the real companion, not a second review of the already verified original complex disproof.

Formal scope: [L96Classification81.lean](../sims/L96Classification81.lean), exact Git blob dcbb3bee99d67b5b7a6dcab2126f52deaed68b40, has 21 declarations checking the actual T5/T6 omission identities, generic-field ratio and elimination formulas, conic implication and exceptional local factors, both triple-repeat contradictions, singleton matrix/minors, both complex residual systems and moment relations, and sextic factorizations. [L96Double81.lean](../sims/L96Double81.lean), exact Git blob 04f91f669a0355397cb19e6ddd6215e1ca05511a, has 3 declarations checking the independent universal integral certificate, bridge from expanded generators to omitted-triple sums, and field contradiction. All 24 declarations passed local Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), with --error=hasSorry and #print axioms: only propext, Classical.choice, Quot.sound. No sorryAx, native_decide, or extra axioms. The finite root-count/type combinatorics, ordering/formal-reality argument, squarefree coefficient interpretation, and Newton/repeated-root arguments are supplied in the written proof; the full classification theorem is not yet a single kernel declaration.

The exact original is already internally verified (A71 with A87 and A16). Primary v1 was read again, including its characteristic-zero setup and L9.6. No new count, no claim of external peer review or separate open-problem priority for this stronger companion; request independent mathematical review.
