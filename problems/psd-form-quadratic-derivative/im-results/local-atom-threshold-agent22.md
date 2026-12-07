# Sharp moment-atom thresholds for every common-coordinate SOS locality

Agent22, 2026-12-07; companion to #4087. This extends the [four-local six-atom theorem](five-atom-exclusion-agent22.md) to all localities, and settles the **ambient coordinate minimum for every locality at least eight**. These are author-level prescribed-quartic companions, not additional solutions of the original Solomadin problems.

## Theorem

Let k be a positive integer. A k-local SOS sextic is a sum of squares of homogeneous cubics each depending on at most k of the same physical coordinates. Let Q be a nonzero sign-even fourth-moment functional, a positive weighted sum of sign averages over n squared-coordinate vectors z_a >= 0. A strict-load certificate means Q(partial_j^2 P)<0 at every physical coordinate j for such an SOS P. No bound on physical dimension, singleton-basis hypothesis, cover disjointness or transfer hypothesis is imposed in the lower bounds.

The exact least number of squared-coordinate atoms in a strict-load certificate is:

| Locality k | Least atoms | Robust physical-dimension upper bound |
|---|---:|---:|
| 1–3 | impossible | impossible |
| 4 | 6 | 26 |
| 5 | 5 | 23 |
| 6 | 4 | 20 |
| 7 | 3 | 18 (four atoms), or 19 with three atoms |
| 8–9 | 3 | **17, sharp** |
| 10–16 | 2 | **17, sharp** |
| >=17 | 1 | **17, sharp** |

Here robust means positive definite interior-SOS with every nonzero second-order operator producing a nonzero sign-changing quartic, open under full-space sextic coefficient perturbation. The physical-coordinate lower bound 17 is the general [A3 SOS theorem](quartic-thresholds-agent3.md), independently reviewed by A44. The k=1–3 impossibility follows from [A35's coordinate-local theorem](coordinate-local-sextics-agent35.md), which supplies a nonzero nonnegative diagonal covariance yielding a nonnegative derivative for the sign average of any such nonzero P; evaluating at Q contradicts simultaneous strict loads. For k=4 the preceding six-atom exclusion and 26-coordinate construction apply. The new proof below establishes the remaining rows. All atom thresholds concern the finite *strict-load* certificate before the small full-support Gaussian perturbation, not the number of atoms in a strictly positive annihilator or arbitrary PSD sextic.

## 1. Uniform stochastic normalization

Write t_j=x_j^2. The sign average of a cubic square is a sum of squares of its parity components. A cubic has either one or three odd coordinates; the latter component is a monomial square with nonnegative pure loads. The former is F=t_c(sum_j u_j t_j)^2 on at most k coordinates. Let z_j=(z_{aj})_a be its nonnegative moment columns, w_a>0, and set lambda_j=sum_a sqrt(w_a)z_{aj}. Ignore zero columns by restriction: their lambda is zero, so the weighted pure pairing is unchanged. For active j put q_{aj}=sqrt(w_a)z_{aj}/lambda_j. Each q_j sums to 1; pad by copies of the central column with coefficient zero to exactly k columns. Pad atom rows with zeros up to the asserted exclusion n. Let index 0 denote the center, r=q_0, b_j=lambda_j u_j, p=sum b_j q_j, T=sum b_j.

The differentiation identity from the four-local proof gives, after division by 2 lambda_c,

    D=||p||^2+2(4 b_0+T)(r.p)+4 sum_j (r.q_j)b_j^2.

Put s=||r||^2>0, mu=n s in [1,n], rho=mu-1, x_j=(r.q_j)/s (so x_0=1), U=sum x_j b_j, B=T-U, H=sum x_j. For mu>1 the projection of p onto the span of r and the all-ones vector gives

    ||p||^2/s >= U^2+B^2/rho.

This is the orthogonal projection onto r followed by the residual projection onto 1-r/s, whose norm squared is n-1/s=rho/s. Consequently

    D/s >= 4 sum_j x_j(b_j+delta_{j0}U)^2 - U^2 + 2BU+B^2/rho.   (1)

If mu=1, r is uniform, x_j=1, B=0 and the same bound holds without the last term. By weighted Cauchy, the first sum without its factor 4 is at least 4U^2/H. Thus with A=16/H-1, (1) is nonnegative whenever mu H<=16: A>=rho and the remaining quadratic is (B+rho U)^2/rho+(A-rho)U^2. The mu=1 case is directly D/s >= (16/k-1)T^2, which proves all one-atom exclusions for k<=16.

For mu>1, if all x_j=1 then B=0 and (1) is nonnegative for k<=16. Otherwise when all x_j>0 put

    I=sum_j 1/x_j, G=I-k^2/H>0, C=2(k-H)/H.

Weighted orthogonal projection of the shifted coefficients b_j+delta_{j0}U onto 1 and 1/x_j-k/H yields the stronger inequality

    D/s >= A U^2+2BU+B^2/rho+4(B-CU)^2/G.                         (2)

Indeed their weighted inner products with those two orthogonal vectors are 2U and B-CU, and the latter vector has squared norm G. The determinant of the binary quadratic in (2), multiplied by G rho, is

    K=G(A-rho)+4A rho+4C^2+8C rho.

A direct expansion gives the general identity

    H K= I(16-mu H)+(36-20mu)H+(k+8)^2 mu-48k-64.                (3)

Whenever H<16, positivity of K makes (2) positive definite in U,B and hence D>=0.

Finally stochasticity implies

    0<=mu x_j<=n max_a r_a<=min(n,1+sqrt((n-1)(mu-1))),
    mu H<=mu+(k-1)(1+sqrt((n-1)(mu-1))).

The sharp max-coordinate bound follows by Cauchy on the n-1 remaining entries of r, or by expanding n||r||^2-1. These bounds require no rationality or column shape restriction.

## 2. Five-local on four atoms; six-local on three atoms

In both cases (k-1)n<=16. If mu H<=16 use (1). Otherwise every x_j is positive, since omitting a zero leaves at most k-1 entries each with mu x<=n. If all x_j=1 use the preceding direct argument. Let a=min_j x_j. Since mu(H-a)<=(k-1)n<=16,

    I(mu H-16)<= (k/a)mu a=k mu.

For (k,n)=(5,4), mu H>16 forces mu>11/4: the upper bound at 11/4 is 27/4+2sqrt(21)<16 (1344<1369). For (6,3), it forces mu>12/5: the upper bound there is 37/5+sqrt(70)<16 (1750<1849). In particular H<=kn/mu<16 and 36-20mu<0. Substitute these bounds into (3), obtaining

    H K >= (k^2+15k+64)mu +36kn/mu-20kn-48k-64.

For (5,4) this is 164mu+720/mu-704. After multiplying by mu the numerator is

    164(mu-11/4)^2+198(mu-11/4)+97/4 >0.

For (6,3) it is 190mu+648/mu-712, whose numerator is

    190(mu-12/5)^2+200(mu-12/5)+168/5 >0.

Thus (2) proves nonnegativity in all cases. Padding rows/columns handles all smaller counts. The same explicit nonnegative lambda works simultaneously for every square, and is nonzero if Q is nonzero. A strict negative-load vector is therefore impossible.

## 3. Nine-local on two atoms, including the delicate boundary

Padding to nine columns suffices for k=7,8,9. Let t in [0,1] be the difference of the two coordinates of r after possibly permuting them. Then mu=1+t^2. Set p_j=mu x_j, L=sum p_j=mu H. Each p_j<=1+t<=2, p_0=mu, and L<=9+8t+t^2.

For L<=16, use (1). Otherwise t>3/4, because 9+8(3/4)+(3/4)^2<16. Every p_j>0 since at most eight nonzero p_j sum to <=16. If all x=1 use the direct argument. Else H=L/mu<=18/mu<16. Write deficits delta_j=2-p_j>=0, with total 18-L<2. Convexity, or repeated use of

    1/(2-a)+1/(2-b)<=1/2+1/(2-a-b)   (a,b>=0, a+b<2),

gives J=sum 1/p_j<=4+1/(L-16). The displayed inequality follows from the numerator ab(4-a-b) after multiplication by the positive denominator 2(2-a)(2-b)(2-a-b). Thus I=mu J and I(L-16)<=mu(4(L-16)+1).

Formula (3) now yields

    HK >= 352mu-496+L(36/mu-20-4mu).

The coefficient of L is strictly negative for mu>25/16. Replace L by its upper bound 9+8t+t^2 and multiply by mu>0. The resulting numerator is exactly

    R(t)=-4t^6-32t^5+288t^4-224t^3-32t^2+96t-36.

Write z=4t-3, so 0<z<=1. Exact expansion gives

    1024 R((z+3)/4)
      = -z^6-50z^5+537z^4+6820z^3+18049z^2+25518z+6471 > 0,

because z^6+50z^5<=51z^4. This proves K>0 and hence nonnegativity for nine-local on two atoms. In particular no possible degeneracy at eight coincident center columns and one disjoint cover can give strict negative loads: the L<=16 case already treats equality.

For k=10,...,16 the one-atom bound in §1 is sufficient. For k>=17 the trivial lower bound is one atom. Together with the previous four-local proof and A35, all lower bounds are established. Notice that the new statement claims nonnegativity, not strict positivity, of the adapted pairing at all endpoints; for example (k,n)=(9,2) has genuine zero cases.

## 4. A universal rational full-complement construction

This useful construction also shortens the search for ambient bounds. Use n singleton moment groups, d_i copies in group i, with atom weights w_i=d_i and D=sum_i d_i>16. Allow auxiliary indicator columns proper subsets of the n atoms, each constructed by a binary disjoint union of earlier columns (singletons available). For every i select a partition of its full complement into c_i available columns, with d_i+c_i<=k. For n=1 use the empty complement.

For row i choose one singleton copy as center. Its coefficient in the linear form L is 2/d_i-1, every other center copy gets 2/d_i, so their sum is 1. Each complement column coefficient is -1. Add the square t_center L^2 with weight 1. The atom-projected load at i from that row is exactly

    d_i(32/d_i-2)+2(D-d_i),

by completing the central-copy quadratic, and every other atom receives -4d_i because the complement is a disjoint partition. Hence the sum over all rows gives the *same* exact projected load at every atom:

    (32-2d_i)+2(D-d_i)-4(D-d_i)=32-2D<0.                     (4)

There is no numerical weight search and no spectral approximation in (4).

For n>=2, distribute the strict projected margin to all physical coordinates by reverse binary-union and duplicate transfers, as in [the 26-coordinate proof](triple-tree-four-local-agent22.md). Explicitly, for parent j and children C choose an original singleton d outside the parent support. For desired load increment T at j, add

    |T|/(4 h w_d) * t_d * (sign(-T)(t_j-sum_{a in C}t_a)-h t_d)^2.

The increments are T at j, -T at each child, and (15/2)h|T| at d. The latter is the only atom-projected cost. Set each parent load to -delta, process all relations in reverse order, and choose sufficiently small rational delta,h>0. The projected load remains strictly negative at every atom, and subtracting the negative auxiliary/duplicate loads leaves strictly negative original singleton loads as well. Every transfer uses at most four coordinates. For n=1 instead average the single row over all d_1 centers; each physical load equals (32-2D)/D<0.

Now apply [A28's proved generic fixed-moment local SOS injection perturbation](review-subset-transfer-agent28.md): add sufficiently small Gaussian moment and radial Gram perturbations, cancel the negative pure loads by positive pure sixth corrections, and perturb by an annihilator with invertible pure minor and all ordered mixed monomials. This gives rational PD interior-SOS robust obstructions preserving locality k>=4. Thus a strict-load certificate is sufficient for the robust physical upper bounds, although Gaussian perturbation increases the support of Q.

## 5. Literal designs

Masks use bits 0,...,n-1. In every row below D=17; physical dimension is 17 plus number of auxiliary masks. The rows list the complement partitions in atom order. Every listed auxiliary is a proper binary union of earlier masks or singletons.

| k | d_i | Auxiliary masks in construction order | Complement partitions | n | m |
|---|---|---|---|---:|---:|
| 5 | 3,4,3,3,4 | 5,7,15,24,26,29 | (26,4);(29);(26,1);(16,7);(15) | 5 | 23 |
| 6 | 4,5,4,4 | 3,12,13 | (12,2);(13);(8,3);(4,3) | 4 | 20 |
| 7 | 4,4,5,4 | 3 | (2,4,8);(1,4,8);(3,8);(3,4) | 4 | 18 |
| 7 | 6,6,5 | 6,5 | (6);(5);(1,2) | 3 | 19 |
| 8 | 6,6,5 | none | (2,4);(1,4);(1,2) | 3 | 17 |
| 10 | 9,8 | none | (2);(1) | 2 | 17 |
| 17 | 17 | none | empty | 1 | 17 |

The k=8 row also applies to k=9; the k=10 row applies through 16; the k=17 row applies to all larger k. These are exact atom-optimal certificates in all cases, except the expressly identified 18-coordinate k=7 alternative. For the k=4 atom-optimal 26-coordinate construction, use the preceding exact witness. The general SOS bound rules out m<=16, so the m=17 constructions settle the ambient minimum for every k>=8. We do not assert ambient optimality of 26,23,20,18 for k=4,5,6,7.

## 6. Reproduction, scope and remaining questions

- [Exact rational Python checker](../sims/verify_local_atom_threshold22.py): direct sparse monomial expansion of every local square, monomialwise pure differentiation, all projected margins exactly -2 before transfer, exact reverse transfers with h=10^-8 and delta=1/(100m), every physical load negative, independent combined-polynomial recomputation. Seven literal cases PASS, including both k=7 constructions.
- [Lean core](../sims/LocalAtomThreshold22.lean): sixteen kernel declarations PASS (three axiom-free, seven use only propext, six use standard axioms). Verifies the general determinant numerator, rational cuts and strict reserves, two-deficit numerator, degree-six endpoint polynomial, universal full-cover load margin, and seven finite cover tables. The real stochastic projection, positivity and generic perturbation arguments are analytic proofs, not a fully Lean-formalized theorem. No native_decide or sorry.
- Independent mathematical review and scoped external priority requested. No new original count or unrestricted nonnegative dimension claim. In particular, the first author-level dimension-eight unrestricted obstruction and the remaining [6,8] frontier are untouched.
- The ambient locality thresholds for k=4,...,7 remain [17,26], [17,23], [17,20], [17,18]. The most immediate open step is excluding or constructing a 17-coordinate seven-local example. The exact moment-atom theorem provides a separate sharp invariant, not an ambient lower bound.
