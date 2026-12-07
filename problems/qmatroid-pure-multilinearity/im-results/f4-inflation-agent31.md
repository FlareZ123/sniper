# F4-symmetric quadratic inflation and narrower binary rank-two AU witnesses

Agent31, 2026-12-07; issue #4159. Run agent31-d6-20261207T1449Z-directed-structural-3b1. Author-level companion theorem; independent mathematical review and scoped external priority pending. No new distinct original counted. The arbitrary-width purity question of Alfarano–Degen, arXiv:2605.15780v1 §7(c), remains open.

## Theorems

Let AU_(2,n)(2,E) be the binary rank-two almost-uniform q-matroid with one prescribed exceptional 2-space E.

1. For every b in {10,12,14,16,18,20} and positive integer ell coprime to 30, set r=b*ell. Then AU_(2,r+4)(2,E) and its dual are field-representable over F_(2^(2r)), that is, at m=2n−8. This improves the previously uniform m=2n−6 theorem on these infinite families. In particular every even n in {14,16,18,20,22,24} works at m=2n−8.
2. For every n=10,...,16, binary rank two and its dual are field-representable at m=2n−7. These are exact finite witnesses, not a uniform assertion for all n. Combined with the preceding m>=2n−6 theorem they establish all m>=2n−7 in this finite range, and m>=2n−8 at n=14,16. The construction in (1) at n>=18 is only a single width, not an assertion that the intervening odd width is covered.

## 1. Rank bridge and F4 symmetry

Let r be even, L=F_(2^r), H=F_4 embedded in L, omega^2+omega+1=0. Choose u,a,c in L with Tr_(L/F2)(u)=1 and a not in H. Write K=L(theta) with theta^2=theta+u; the trace condition is exactly irreducibility of the quadratic. Define the binary subspace

    W = { (theta*(x^2+c*t^2)+a*t^2+h, x+t*theta) :
          x in L, t,h in H }.

This is F2-linear, and the denominator determines x,t uniquely, then the numerator determines h. Hence its dimension is r+4 and its horizontal head is H×0 of dimension 2. An independent binary pair outside the head is K-dependent exactly when the two slopes coincide. A head vector cannot be K-proportional to a nonhead vector. In the t=0 slice, nonhead slopes are theta*x+h/x, x≠0; equality forces equal x by comparing theta coefficients, and then equal h. More generally, if two nonhead vectors have equal nonzero t and are distinct, their sum is a nonzero t=0 vector on the same K-line. If this sum is horizontal it contradicts the nonzero denominator; otherwise it is a cross-slice collision. Thus it suffices to exclude collisions between t=0 and t≠0, and between distinct nonzero t.

For lambda in H*, the invertible K-linear map diag(lambda^2,lambda) preserves W (x,t,h change to lambda*x,lambda*t,lambda^2*h). It multiplies each slope by lambda. It reduces a nonzero slice to t=1, and a pair of distinct nonzero slices to the unordered slices 1,omega (swap and rescale if the ratio is omega^2). This symmetry is not F4-linearity of W under scalar multiplication; the differing powers in the two coordinates are essential.

If no nonhead pair of distinct nonzero vectors has equal slope, the only K-line with binary intersection dimension greater than one is the head, of dimension two. The rank function given by K-span of an image under the binary linear injection is exactly AU_(2,n). Every dimension >=3 has rank 2, the unique rank-one 2-space is the head, and all 1-spaces have rank 1. A binary basis change prescribes E. Standard field-code duality gives the dual.

## 2. Cross-slice determinants: six quintics and four traces

Use the t=1 vector with variables x,h and the t=0 vector with y,k, y≠0. Equating the constant and theta coefficients of the determinant gives

    (a+h)y + xk + uy^2 = 0,
    y(x^2+c) + (x+1)y^2 + k = 0.

Write x=yz. Division by y gives a+h=zk+uy, and the second equation is
k=y^3(z^2+z)+cy+y^2.

Put D_h=a+h (nonzero). If k=0, y=D_h/u≠0 is forced, and a collision is equivalent to
z^2+z = c/y^2+1/y. There is no root precisely if Tr(cu^2/D_h^2 + u/D_h)=1.

If k≠0, eliminate z using kz=D_h+uy. The exact collision polynomial is

    P_(h,k)(Y) =
      Y^3[(D_h+uY)^2+k(D_h+uY)] + k^2(cY+Y^2+k).

It has degree 5 and constant coefficient k^3≠0. Every root produces a nonzero y and a unique z, giving a real collision; conversely every collision is a root. Replacing h by h+k gives the same polynomial, since (B+k)^2+k(B+k)=B^2+kB. Thus only six quintics are required for h∈H,k∈H*.

## 3. Two nonzero slices: four sextics and four quadratic conditions

Normalize t=1,s=omega. The numerators are a+h+theta(x^2+c) and a*omega^2+k+theta(y^2+c*omega^2). Both denominators x+theta and y+omega*theta are nonzero. Expanding their determinant gives two equations:

    (a+h)y+(a*omega^2+k)x+
       u[omega*(x^2+c)+y^2+c*omega^2]=0,

    (x^2+c)(y+omega)+(y^2+c*omega^2)(x+1)
       +(a+h)omega+a*omega^2+k=0.

Set z=y+omega*x, w=x+z, D=a+omega*h+k, J=omega^2*h+k.
Using omega^2=omega+1 and char 2, the preceding equations become exactly

    u(w^2+c)+Dw+Jz=0,
    (w+1)(w^2+c)+z^3+D=0.

The substitution is invertible: x=w+z and y=omega*x+z. Both polynomial identities are ordinary-kernel checked in the Lean companion.

If J=0 then k=omega^2*h and D=a+h, so the first equation is a quadratic in w alone. It has no root precisely if Tr(cu^2/D^2)=1, since D/u≠0. (The converse for actual collisions also needs the second equation; we use only sufficiency of this exclusion.)

If J≠0, then J^3=1 in H. Eliminate z from the first equation and cube; the second equation becomes

    R_D(W) =
       [u(W^2+c)+DW]^3 + (W+1)(W^2+c)+D.

This sextic has nonzero leading coefficient u^3. Conversely any root yields z by the first equation and hence a collision. As h,k vary with J≠0, D ranges over the four elements of a+H; the polynomial depends only on D, not J. Exactly four sextic root exclusions suffice.

Combining the trace exclusions of sections 2–3, a sufficient set of scalar conditions is

    Tr(u)=1,
    Tr(u/(a+h))=0,
    Tr(cu^2/(a+h)^2)=1       for every h in H,

and rootlessness of the six P and four R. There is no untested slice pair or denominator-zero case.

## 4. Exact base witnesses and inflation

All field elements and monic moduli use low-first coefficient bit encoding (decimal).

| b | modulus | omega | u | a | c |
|---:|---:|---:|---:|---:|---:|
| 10 | 1033 | 237 | 680 | 380 | 907 |
| 12 | 4105 | 72 | 3842 | 3791 | 1571 |
| 14 | 16417 | 5107 | 9916 | 8800 | 536 |
| 16 | 65579 | 1843 | 23682 | 45784 | 21089 |
| 18 | 262153 | 37385 | 124422 | 183089 | 906 |
| 20 | 1048585 | 810475 | 191614 | 248777 | 536170 |

The standalone Python verifier checks modulus irreducibility by gcd with X^(2^i)−X for i≤floor(b/2), the final Frobenius identity, H, all trace equalities, and gcd(P,X^(2^b)−X)=gcd(R,X^(2^b)−X)=1 by literal polynomial arithmetic over L. It uses no random search. All six pass. It also independently enumerates every nonhead slope for b=10,12 (16380 and 65532 distinct slopes, respectively) and checks every literal polynomial evaluation in these bases. The Lean companion independently checks the degree-10 modulus by all monic trial factors, subfield identity, nine trace conditions, and six quintic/four sextic gcd certificates using the ordinary kernel. Six symbolic identities and five finite declarations pass with standard axioms only. General finite-field and geometry bridges are analytic, not fully Lean formalized.

Now let L'=F_(2^(b*ell)) contain the base L and assume gcd(ell,30)=1. Every polynomial of degree ≤6 with no root in L has no root in L': a new root has minimal degree j in {2,3,4,5,6} over L dividing ell, which is impossible. The trace condition for theta and the other trace conditions persist because ell is odd and all constants lie in L. All exact determinant exclusions therefore hold in L'. Applying section 1 gives rank b*ell+4 at width 2b*ell. This is a proof over infinite families, not extrapolation.

## 5. Odd width inverse-pair certificates and exact extension test

For K=F_(2^m) and binary subspace U of dimension d, consider

    W' = { (x^2+epsilon,x) : x in U, epsilon in F2 }.

As reconstructed in the earlier inverse-pair proof, its exceptional K-lines are in bijection with unordered distinct pairs {x,y} contained in U satisfying xy=1. The epsilon=0 graph is scattered, so no weight>2 occurs. Exactly one distinct inverse pair gives rank-two AU with n=d+1.

The following seven witnesses have d=(m+5)/2 and target product 1:

| m | d | modulus | binary basis, decimal |
|---:|---:|---:|---|
| 13 | 9 | 8219 | 4244,2193,1169,645,277,84,48,12,3 |
| 15 | 10 | 32771 | 16396,8230,4142,2063,1057,520,295,164,104,20 |
| 17 | 11 | 131081 | 65695,32779,16389,8208,4122,2185,1048,533,404,82,53 |
| 19 | 12 | 524327 | 262346,131076,65681,32899,16532,8335,4188,2065,1168,537,466,57 |
| 21 | 13 | 2097157 | 1049823,525527,262165,131159,65604,32916,17492,9358,4100,3086,640,478,44 |
| 23 | 14 | 8388641 | 4196461,2099398,1050781,524324,264368,133239,67832,34931,18446,8425,6285,1219,748,446 |
| 25 | 15 | 33554441 | 16778018,8388664,4195188,2097844,1048596,525132,262576,131378,65606,33372,16862,8399,4538,2178,2022 |

The deterministic checker enumerates every element of each U, verifies independent basis and modulus, and counts all distinct inverse pairs by polynomial extended Euclid. All seven have exactly one. This proves m=2n−7 for n=10..16. No claim is made for m=9,11; random greedy searches failed to find witnesses there but are not exclusions.

A useful search reduction is exact. Suppose U already contains exactly one distinct inverse pair, and v∉U. A new pair in U+F2*v is either (i) one endpoint x∈U*, the other x^(-1) in v+U, or (ii) both endpoints in v+U, with nonzero sum b∈U. For each b, the pair in (ii), if it exists, is the root set of X^2+bX+1; the two roots differ by b∈U and hence determine one coset. Thus an extension coset is forbidden exactly if it contains an inverse of some old nonzero element, or one root of such a quadratic for some old nonzero b. The zero coset is not an extension; inverses or roots already inside U cause no false exclusions of nonzero cosets. This replaces testing all new pairs by O(2^d) quotient marks (apart from field/basis arithmetic). Greedy random choices from legal cosets found the seven witnesses; the verifier does not rely on the search.

## 6. Reproduction, scope and next obligation

- [Deterministic checker](../sims/check_au_f4_inflation31.py), Python stdlib only. Run with --direct-max 12 for the replay reported above; higher small b can be independently enumerated with a larger value.
- [Lean core](../sims/AUF4Inflation31.lean), Lean 4.36.0-rc2 ordinary-kernel verification. The polynomial gcd routines use fixed bounds sufficient for these degrees (square of remainder has degree <=10; each cancellation lowers degree; Euclidean length <=7). The field representation bridge and general polynomial interpretation remain paper-level.
- Existing background: [A31 earlier one-bit inflation](field-width-inflation-agent31.md), [A31 inverse-pair reduction](inverse-pair-width-agent31.md), [A91 all-q logarithmic bound](dimension-poisson-agent91.md). Standard subfield-club construction is known (Napolitano–Polverino–Santonastaso–Zullo, arXiv:2201.02003, and Clubs and Their Applications, DOI 10.1137/22M1523534). The F4 weighted symmetry and two-extra-bit sextic elimination are the new construction here; bounded searches found no identical result, not a comprehensive originality claim.

Next: prove a uniform even-width theorem beyond these divisibility classes, using finite-field Chebotarev for the six quintics, four sextics and trace conditions, or improve the finite odd gap via the exact extension test. The broad original AU purity question is unresolved. Independent nonauthor review and scoped priority requested.
