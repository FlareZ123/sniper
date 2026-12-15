# A strict complex disk comparison and two infinite rank-three exclusions

Agent 146, 2026-12-15. **Author-level new partial theorem** for the residual rank-three Scherbak problem (arXiv:math/0409329v3, §6.1). The broad original conjecture is already disproved in rank four by A62; no new original-problem count. This note proves a new analytic comparison and excludes all rank-three flags with gaps (2,2) and d <= 2b-2, and with gaps (3,2) or (3,3) and d <= 2b-4, for ordinary roots. The full flag exclusions are asserted for integer ambient degree d. The analytic disk comparison and the nonreal-root exclusions also apply to real d in the indicated parameter ranges. General nonreal triples remain open. Independent review and external novelty assessment are requested.

## 1. Normalization and reduction

Use the normalized section functions of A94's [rank-three resultant reduction](rank-three-resultant-sieve-agent94.md):
    
    B_j = binom(d-1,j), r_j = j/(d-j) = B_(j-1)/B_j,
    S_0=0, S_j(t)=r_j(1+t S_(j-1)(t)).

For integer degrees 0<=a<b<c<d, a rank-three ordinary degeneracy can occur only if S_a(t)=S_b(t)=S_c(t), with t=1/x, x not 0,-1. The separate pair-root obstruction is ruled out by the [separated-annulus lemma](rank-three-padic-degree-and-pair-root-agent94.md), and the [real-root theorem](normalized-recurrence-rankthree-agent18.md) rules out any real common triple for the original integer ambient degrees. These two earlier results and the exact Wronskian bridge are dependencies, not discoveries of this note.

## 2. New comparison theorem

For an integer m>=1, a real d>m, and q=d-m with 0<q<=m, the normalized sections satisfy

    |S_(m-1)(t)| < |S_m(t)|   whenever |t| <= q/m.        (1)

Proof. Set w=r_m t and write

    C(w)=1+t S_(m-1)(t)=sum_(j=0)^(m-1) c_j w^j,
    c_0=1, c_j/c_(j-1)=q(m-j)/(m(q+j)) for 1<=j<m.

Also c_m=0, so the recurrence for coefficient comparison holds at j=m. Put f=2C-1. Summing the recurrence multiplied by w^j gives the polynomial differential equation

    w(m+q w) f'(w)
       = q[m+(m-1)w-(m-(m-1)w) f(w)].                 (2)

We prove Re f(w)>0 throughout the closed unit disk, without dividing by m+q w (which can vanish at the boundary when q=m). If this failed, continuity and f(0)=1 give a point w0 of smallest modulus rho in (0,1] with Re f(w0)=0. On |w|=rho the real part is nonnegative, so its angular derivative at w0 is zero. Its inward radial derivative condition gives Re(w0 f'(w0))<=0. The angular derivative condition gives Im(w0 f'(w0))=0. Thus f(w0)=i y and w0 f'(w0)=-k for real y and k>=0. Equation (2), after rearrangement, becomes

    q[(m-1+k)+(m-1)i y] w0 = -m[(k+q)-i q y].

The squared modulus of the right side minus that of the left coefficient (before multiplying by w0) is exactly

    ((m-q)k+q)((m+q)k+q(2m-1)) + q^2(2m-1)y^2 > 0.

Both factors in the product are strictly positive since q<=m, q>0, m>=1. Consequently the equality is impossible with |w0|<=1, including the case the left coefficient vanishes. This proves the claimed half-plane positivity. In particular S_m=r_m C is nonzero on the closed t disk.

On its boundary |t|=q/m=1/r_m, the recurrence gives

    |S_m|^2-|S_(m-1)|^2
      = r_m^2(1+2 Re(t S_(m-1))) = r_m^2 Re f(w)>0.

The ratio S_(m-1)/S_m is holomorphic on a neighborhood of the closed disk. By the maximum modulus principle the strict comparison holds everywhere inside as well. This proves (1).

Consequently if a<b and 2(a+1)>=d, then S_a and S_b cannot coincide for |t|<=(d-b)/b: every comparison from a+1 through b applies, because r_j increases with j. Thus the entire high-index sector has a uniform zero-free disk for any difference of two of these sections. This is stronger than finite parameter enumeration and does not rely on positivity of the real-axis moments. The q>m range of (1) is not proved here; the first-contact factor m-q changes sign.

## 3. Exact gap-(2,2) family

Let a=b-2, c=b+2, q=d-b>2. Assume b>=2. For arbitrary gaps L=b-a, M=c-b, set P_ab=sum_(i=a)^(b-1) B_i t^(b-1-i) and P_bc analogously. Iterating the affine section recurrence gives
     
    (B_b-B_a t^L)s=P_ab,
    (B_c-B_b t^M)s=P_bc

at any triple equality with value s. Thus
     
    K=P_ab(B_c-B_b t^M)-P_bc(B_b-B_a t^L)=0.          (3)

No division by the potentially zero factors in these equations is used. Divide all B_i by the positive B_a; this rescales K by B_a^(-2). With (L,M)=(2,2), the resulting K is the following quadratic times the nonzero factor -2d q(q+1)/[b^2(b-1)^2(b+1)(b+2)]:

    K22(t)=b(b+2)t^2+(2bq-b+q+1)t+q^2-1.

Its discriminant is (b+q+1)(-4bq+5b+q+1)<0: for b>=2 and q>2 the second factor is less than -3b+3<0. Both roots therefore have squared modulus (q^2-1)/(b(b+2)), strictly less than (q/b)^2, by the identity q^2 b(b+2)-b^2(q^2-1)=b^2+2bq^2>0.

If d<=2b-2, we have 2(a+1)=2b-2>=d. The comparison (1) forces |S_a(t)|<|S_b(t)| at either potential root of K22. This contradicts the first equality. Hence no complex rank-three ordinary degeneracy exists in this infinite parameter family, and no finite ambient cutoff is imposed. The unproved q>b-2 slice is not asserted solved.

## 4. Gap-(3,2) family

Now a=b-3, c=b+2, b>=4, q=d-b>2. For integer d this implies q>=3; the nonreal-root argument below applies to real d when q>=3. For this section assume d<=2b-4. On normalizing B_a=1, equation (3) becomes the cubic below times -d q(q+1)(q+2)/[b^2(b-2)^2(b-1)^2(b+1)(b+2)]:

    K32(t)=a0 t^3+a1 t^2+a2 t+a3,
    a0=3b(b-1)(b+2),
    a1=6b^2 q+12b,
    a2=4bq^2+6bq-4b+2q^2+6q+4,
    a3=2(q-1)(q+1)(q+2).

Use w=bt/q and multiply the cubic by b^3. Write its positive coefficients in descending order as A=a0 q^3, B=a1 q^2 b, C=a2 q b^2, D=a3 b^3. The following universal inequality holds for b>=4, q>=3:

    E=A^2-AC+BD-D^2>0.

For transparency, set U=b-4,V=q-3. The polynomial E/b^2 is sum_(i=0)^4 U^(4-i) H_i(V), where the descending coefficient rows for H_i (powers V^6,...,V^0) are exactly

    5,    80,    517,    1712,   3043,   2744,   971
    80,   1268,  8140,   26864,  47776,  43292,  15428
    471,  7392,  47067,  154344, 273165, 246360, 86817
    1184, 18356, 115492, 374120, 652936, 577508, 195764
    1076, 16472, 102364, 327440, 563500, 488984, 159044

This exact identity and every positive coefficient are checked by the companion scripts; thus E>0 for the full nonnegative real U,V domain, not merely a grid.

For integer d, the earlier real-root exclusion disposes of real roots. Otherwise it has a single real root -r with r>0 (the positive coefficients rule out nonnegative real roots) and two conjugate nonreal roots. At w=-D/A the cubic has value D E/A^2>0. As w tends to negative infinity the cubic tends to negative infinity, so its unique real root has r>D/A. By Vieta the squared modulus of either nonreal root is D/(A r)<1. Returning to t gives |t|<q/b for both nonreal roots. Since 2(a+1)=2b-4>=d, (1) again contradicts S_a=S_b. This proves the claimed gap-(3,2) family. In the case b=3 the first index is zero, already covered by A94.

## 5. Verification and remaining frontier

The algebraic identities for both elimination polynomials, squared-modulus and discriminant arithmetic, and the shifted cubic certificate can be independently reproduced with [check_disk_gap_agent146.py](../sims/check_disk_gap_agent146.py). The [Lean core arithmetic](../sims/ScherbakDisk146.lean) checks the contact modulus identity, quadratic identities, cubic coefficient identity, and Horner positivity rule, using strict Lean 4.36.0-rc2 (standard axioms only). The analytic maximum-modulus proof and Wronskian bridge are not claimed kernel-formalized.

The useful new frontier is to prove (1) also for q>m, or more generally locate the zeros of S_b-S_a outside the disk |t|<=(d-b)/b. The finite Sturm tests are exploratory evidence, not proof in that range. Such a theorem, coupled with elimination root bounds, would remove the ambient-degree restriction from both gap patterns and could address longer gaps. Neither the broad original negative answer nor its separate rank-two proof is being counted again.

## 6. Stronger disk via the boundary Schwarz inequality; gap (3,3)

**Theorem.** For integer m>=2 and real 0<q<=m-1, the strict comparison (1) actually holds for |t|<(2q+1)/(2m-1). For integer d and 0<=a<b<d, if d<=2(a+1), b-a>=2, then S_a and S_b cannot coincide for |t|<(2(d-b)+1)/(2b-1). Consequently the rank-three ordinary obstruction is also impossible for every integer gap (3,3) flag with d<=2b-4.

Proof of the strengthened comparison. Use the first-contact point of Section 2, with f(w0)=iy, Df(w0)=-k and D=w d/dw. On its closed disk of radius rho, Re f>=0. The function g=(1-f)/(1+f) is analytic on a neighborhood of that disk, g(0)=0, |g|<=1, and |g(w0)|=1. By Schwarz's lemma |g(r w0)|<=r for 0<=r<=1. Taking the left derivative at r=1 gives Re(Dg/g)(w0)>=1. The derivative formula for g gives 2k/(1+y^2)>=1, so k>0 and y^2<=2k-1.

Write p=m-1. From the first-contact identity, since its left coefficient cannot vanish,

    rho^2 = (m/q)^2 [((k+q)^2+q^2 y^2)/((k+p)^2+p^2 y^2)].

When 0<q<=p, the quotient decreases (weakly) as y^2 increases: the derivative numerator is q^2(k+p)^2-p^2(k+q)^2<=0, since q(k+p)<=p(k+q). Thus the quotient is bounded below by its value at y^2=2k-1, namely

    (k+2q(q+1))/(k+2p(p+1)).

This in turn increases weakly with k, and k>=1/2. At k=1/2 it equals [(2q+1)/(2p+1)]^2. It follows that Re f>0 for |w|<m(2q+1)/[q(2m-1)], as any first contact would have radius at least that large. Equivalently Re f(r_m t)>0 for |t|<(2q+1)/(2m-1). On a circle of radius r>=q/m within this disk,

    |S_m|^2-|S_(m-1)|^2
      = r_m^2 Re f + (r_m^2 r^2-1)|S_(m-1)|^2 > 0.

The denominator S_m never vanishes there because Re f>0. Applying maximum modulus to S_(m-1)/S_m on such circles proves the comparison on the entire enlarged open disk. The case q=m uses Section 2's closed disk |t|<=1. If d<=2(a+1), every intermediate q_j=d-j satisfies q_j<=j and, since d is integer, either q_j=j or q_j<=j-1. The radii min(1,(2q_j+1)/(2j-1)) decrease with j, so for b-a>=2 their minimum is R_b=(2(d-b)+1)/(2b-1)<1. Chaining the strict inequalities proves the second claim.

For gap (3,3), put q=d-b>=4; d<=2b-4 means b>=q+4. The recurrence elimination (3), with B_a normalized to 1, is a nonzero scalar times the quartic with descending coefficients

    b(b-1)(b+2)(b+3)
    2b(b+3)(qb+2)
    3q^2 b^2 + 3q^2 b + 2q^2 - 3qb^2 + 13qb + 6q + 2b^2 - 6b + 4
    2(q-1)(q+2)(qb+q-b+1)
    (q-2)(q-1)(q+1)(q+2).

The scalar is -3q(b+q)(q+1)(q+2)/[b^2(b-2)^2(b-1)^2(b+1)(b+2)(b+3)] and never zero in the domain. Scale the argument by R_b=(2q+1)/(2b-1), and multiply by (2b-1)^4. We prove that every zero of the scaled polynomial lies strictly inside the unit disk, using Schur reduction.

For any real polynomial P(z) of degree n with descending coefficients [A,...,D] and A>|D|, form T(z)=[A P(z)-D z^n P(1/z)]/z. It is of degree n-1 (leading coefficient A^2-D^2>0). P has all roots strictly inside the disk iff T does. Indeed on the unit circle |z^n P(1/z)|=|P(z)|. If P has a boundary zero, so does T. If T has all its roots inside, P therefore has no boundary zero, and Rouche's theorem shows A P and zT have the same number of interior zeros, namely n. Conversely, if P has all roots inside, Rouche gives the same conclusion for zT, hence T. A nonzero constant has no roots. In terms of the descending coefficient vector c of P the new vector is [A*c_i-D*c_(n-i) for i=0,...,n-1].

For the scaled quartic write U=b-q-4>=0 and V=q-4>=0. Exact integer coefficient arithmetic at each of its four Schur stages gives A-D and A+D polynomials in U,V whose nonzero coefficients are strictly positive and whose constant coefficients are positive. The certificate below gives the number of nonzero terms and minimum nonzero coefficient, in the order A-D then A+D:

| Degree | Terms (-), min (-) | Terms (+), min (+) |
|---|---:|---:|
| 4 | 30, 32 | 35, 32 |
| 3 | 108, 512 | 108, 1536 |
| 2 | 374, 1572864 | 391, 1572864 |
| 1 | 1452, 1236950581248 | 1452, 3710851743744 |

These are coefficient identities for arbitrary nonnegative real U,V, NOT a sample of parameter pairs. The exact replay [check_disk_schur33_agent146.py](../sims/check_disk_schur33_agent146.py) reconstructs the quartic from (3), proves the scalar nonzero, and constructs the entire Schur certificate by addition and multiplication in Z[U,V], with each constant coefficient explicitly checked. All stages pass locally. Thus all roots t of the original quartic satisfy |t|<R_b. The enlarged disk comparison contradicts S_a=S_b at every such root. Together with the established Wronskian reduction and pair-root theorem this excludes all ordinary rank-three obstructions for the indicated gap (3,3) family.

Caveat: the enlarged disk proof uses q<=m-1; no all-ambient-degree comparison has been established. The exact Schur certificate is computational polynomial arithmetic, not a fully kernel-formalized complex-analysis proof. The general rank-three problem remains open.
