# At most one nine-position fiber

Agent31, 2026-12-09 UTC; issue #4309. Author-level partial theorem, not a proof of the Davenport conjecture. This combines the preceding single-fiber classification, saturation theorem, reflected exterior-pair filter, and a new joint two-fiber interpolation obstruction.

## Statement and dependencies

In a hypothetical support-minimal p=5 family B minimal zero-sum sequence of length 38 in F2^4 x F5^4, with twelve odd binary types 4,...,15 and pair budget 13, **at most one binary type has nine positions**.

By the preceding dossier reductions (in particular the rank/support theorem and [centered parity-grid obstruction](parity-grid-obstruction-agent31.md)), the only possible nine-position types have independent basis labels e1,e2,e3 and these multisets:

* A: multiplicities 4,3,2;
* B: multiplicities 3,3,3;
* C: multiplicities 3,3,2,1, the fourth label e1-e2+e3.

We use the good-top-selection identity: every good triple of extra types yields a degree-16 product in the truncated ring with fixed nonzero socle coefficient. Good triples include any three distinct types in one row and a cross triple summing to zero. Any two distinct types lie in some good triple. A disjoint affine virtual group replaces one selected position by an affine combination of that group's labels; the identity persists by multilinearity. These are established dependencies in the dossier, not re-proved here. We also use the [rectangle square/saturation theorem and A reflected pair list](reflected-block-and-saturation-agent31.md). That theorem already excludes C coexisting with another C or A.

## 1. Local power obstructions for the basis profiles

Fix a good triple containing the selected nine-position type g, with its span W and basis e1,e2,e3. Normalize the exterior socle functional f by its nonzero common value. Write X,Y,Z for the linear forms of the basis, L_u=u1 X+u2 Y+u3 Z, lambda(u)=u1+u2+u3. On every degree-five monomial with exponents bounded by the profile multiplicities, f is 1. In particular f equals E, the sum of coefficients, on their span. If exterior factors include k nonzero proportional W factors of direction u, f vanishes on any element of that span annihilated by L_u^k.

**A, square:** two proportional W factors require u3 nonzero. If u3=0 and lambda(u) is nonzero, the polynomial L_u^3 Z^2 is in the A monomial span and has E=lambda(u)^3 nonzero, but L_u^2 kills it. If lambda(u)=0, u1 and u2 are nonzero and L_u^3 X^2, reduced modulo X^5,Y^5,Z^5, lies in the span with E=-u1^3 nonzero.

**A, cube:** three proportional W factors require direction (0,1,-1). Indeed L_u^2 X^2 Y is in the span with E=lambda(u)^2; it is killed by L_u^3, so lambda(u)=0. L_u^2 X^3 in the same span has E=lambda(u)^2-u1^2, forcing u1=0. Thus u is a nonzero multiple of (0,1,-1).

**A, fourth power:** four proportional W factors are impossible. The cube test forces u proportional to Y-Z, and (Y-Z)(Y^4+Y^3 Z)=-Y^3 Z^2 in the truncated ring. This lies in the A span with E=-1 and is annihilated by (Y-Z)^4.

**B, cube:** three proportional W factors are impossible. For lambda(u) nonzero take L_u^2 XYZ, which lies in the B span with E=lambda(u)^2. If lambda(u)=0, choose i with u_i nonzero and write X_i for its variable. Set
```
Q = X_i^3 - 2 sum_{j != i} (u_j/u_i) X_i^2 X_j.
```
In L_u^2 Q all fourth-exponent terms cancel: the coefficient of X_i^4 X_j is -2 u_i u_j+2 u_i u_j=0, and other variables have exponent at most 3. The only possible fifth power removed by truncation is u_i^2 X_i^5. Thus the truncated polynomial belongs to the B span with E=-u_i^2 nonzero, and L_u^3 annihilates it. Contradiction.

For C the prior square theorem excludes even two proportional W factors.

## 2. Normal forms for two large fibers

Call h accessible relative to W_g if its affine hull meets W_g; otherwise its labels have one constant nonzero projection under a covector with kernel W_g. All accessible virtual factors below are legitimate: a combination of at most three independent labels needs at most three positions. Two copies of such a combination cost at most six positions; three copies of an edge point cost at most six. For a nine-position type with five slots, at most seven positions may be used for three groups, leaving two actual fillers. All stated multiplicities suffice.

**Mutually inaccessible.** Normalize g's basis to e1,e2,e3, take h's first basis label as e4 by an invertible linear change fixing W_g. Its other basis labels are e4+a,e4+b with independent a,b in W_g. Since g is inaccessible to W_h, W_g intersect W_h is the plane lambda=0 (all g basis vectors have identical nonzero projection). Thus a,b are independent ordered nonzero vectors in that two-dimensional plane. There are 24*20=480 possibilities for every ordered profile pair. This reduction also holds when a profile is C, since its fourth affine label has coefficients summing to one.

**B,B:** if either B is accessible relative to the other, it supplies three identical virtual copies in the other's span. If some actual label is in the span, take three literal copies. Otherwise two distinct projections provide three disjoint mixed pairs with the same affine intersection point. (If projections are constant nonzero it is inaccessible.) This contradicts B's cube test. Hence both inaccessible.

**C,B:** B must be inaccessible relative to C, since two disjoint copies of any affine intersection point can be formed from B's tripled basis labels. Conversely C can supply three copies in W_B if accessible. If an actual label is in W_B, e1 or e2 already has three copies; e3 has two literal copies plus an affine combination of e1,e2 and the fourth label; the fourth label has one literal copy plus two independent basis triples. These cost at most seven positions. If no actual label is in W_B and the projections of e1,e2 differ, take three disjoint e1/e2 pairs. If these projections are equal and that of e3 differs, take two e1/e3 pairs and one triple consisting of e1,e2 and the fourth label: that triple spans the entire affine plane, and contains the same intersection point in its affine hull. Total cost seven positions. If all three basis projections agree, the fourth agrees, so C is inaccessible. Thus C accessibility contradicts B's cube test. Both inaccessible.

**A,B:** Fix g=A. If B is accessible relative to W_A, every edge of its affine basis meeting W_A supplies three equal virtual factors (three literal copies at a vertex, three disjoint pairs at a non-vertex). A's cube test allows only one projective direction d=(0,1,-1). Two distinct affine intersection points of B cannot have the same projective direction, since B's independent basis defines a linear functional equal to 1 on its affine plane. Thus exactly one B basis label lies in W_A and the other two have equal nonzero projection. To see the necessity, two zero-projection labels already give distinct points; if no zero projection and two unequal projections occur, at least two edges have unequal endpoints and distinct intersection points; and if exactly one zero projection and the other two are unequal, their edge gives a second point. The sole in-span label is a nonzero multiple of d.

It follows that the projections of A's e2,e3 relative to W_B agree, since d belongs to W_B. This common projection cannot be zero (three e2 copies violate B's cube). The e1 projection cannot be zero either. If it differs from e2's projection, three mixed e1/e2 pairs violate B's cube. Hence A is inaccessible relative to B, and W_B intersect W_A=ker lambda. Permute B basis labels so its first is outside and its second is d times a nonzero scalar; normalize the first to e4. Its third is e4+a with a independent of d in ker lambda. Exactly 4*20=80 possibilities.

If B is inaccessible and A accessible, A's e1,e2 must have the same nonzero projection relative to W_B, by the same literal/mixed-pair cube obstruction. Normalize the covector on W_A to (1,1,c) with c!=1. The B basis is e4,e4+a,e4+b with independent a,b in the plane with that normal. This gives 4*480=1920 possibilities. The remaining case is mutual inaccessibility, already parameterized above.

**A,A:** Both first basis labels must be outside the opposite span (A's fourth-power obstruction). Normalize h's first to e4. Then h basis is
```
e4, a+q2 e4, b+q3 e4
```
where a,b are independent in W_g intersect W_h. Normalize the covector defining this intersection on W_g to (1,c1,c2), which is possible because g's first label is outside W_h. Enumerate c1,c2,q2,q3 in F5 and all 480 ordered independent a,b in the specified plane. Apply the following necessary filters:

1. If h is accessible (q2,q3 not both 1), its affine intersection with W_g is a line. Each point can supply two equal virtual factors using at most six actual positions, since each basis multiplicity is at least two. The square test forces the third coordinate nonzero at every point of the line, hence constant there (a nonconstant affine linear function on a full F5 line attains zero). On h's entire affine plane the third coordinate is therefore c times (1-eta_g), with c nonzero, because h's first label e4 has eta_g=1 and third coordinate zero. Thus a3=c(1-q2), b3=c(1-q3). If q2!=1, the intersection of the first/second edge supplies three equal virtual copies, forcing a proportional to (0,1,-1).
2. Conversely if g is accessible (c1,c2 not both 1), for each w in the common linear plane with lambda_g(w)=1 write w=s a+t b. Its h-basis coordinates are (-q2 s-q3 t,s,t); the square test forces t!=0. If c1!=1, the first/second g edge meets W_h in the direction e2-c1 e1. Its h-basis coordinates must be proportional to (0,1,-1).
3. Each actual same-type pair of either basis profile, whenever its sum belongs to the opposite span, must satisfy the prior reflected A pair list: 002,011,014,023,032,041,101,104,110,113,140,142,401,410,412,442 in that span's basis. Each label occurs at least twice, so every pair with repeated basis indices is allowed as a choice of actual positions.

All three tests are exact modular arithmetic. The enumeration gives 384 cases for each one-accessible orientation and 405 for both accessible. The latter have 268 direct proper zero sums (nonzero even subset sums of the two fibers cancel). Remaining 137 must pass interpolation. The mutual case gives 480 as above. These normal forms and tests are over-approximations of genuine candidates; no sufficiency of the local filters is assumed.

## 3. Joint two-fiber interpolation

Remove both nine-position fibers G,H, of distinct binary types g,h. Remaining E has 20 positions and ten odd binary types O, with baseline half-count sum 5. Its binary sum is g+h, and its odd sum is -(sigma_G+sigma_H). For any K subset O, choose S in E with the half-count in each type and one extra in types K. Then |S|=5+|K|. For a binary functional w, let U_w be all positions in E whose type has w-value 1. Define the four-variable centered polynomial
```
F_w(x)=(1/16) sum_{Z subset E} (-1)^|Z intersect (S symmetric-difference U_w)|
                  I(x+(sigma_G+sigma_H)/2 + y(Z)),
I(v)=product_{i=1}^4 (1-v_i^4).
```
As in the preceding block-character proof, each variable exponent is at most 4 and its total degree at most 11-dist(K,w|O), since |S symmetric-difference U_w|=5+dist(K,w|O). Complementing Z gives
```
F_w(-x)=(-1)^(5+|K|+w(g+h)) F_w(x).
```
Hence the degree bound rounds down to the indicated parity. Group the 16 F_w into four polynomials P_ab, with a=w(g), b=w(h). Each group has the maximum of the corresponding constituent degree bounds, and the same parity.

Let t,s range over the actual even subset sums of G,H, respectively. Put x_G=t-sigma_G/2, x_H=s-sigma_H/2. For p,q in {0,1}, using either an even subset or its odd complement in each fiber, character orthogonality and minimality give
```
sum_{a,b} (-1)^(pa+qb) P_ab((-1)^p x_G+(-1)^q x_H)
 = 1_{p=q=0,t=s=0} + (-1)^|S| 1_{p=q=1,t=s=0}.
```
Indeed the character filter on E imposes binary sum pg+qh, and only the empty or full original sequence has zero total sum. The two equations for p=0,q=0/1 suffice as necessary conditions; all others follow by complementation. A nonempty proper zero sum is already fatal; for actual candidates the origin in the even-even grid can arise only from the two empty subsets.

For any fixed K this is an affine linear system over F5 in the coefficients of the four P_ab, using only monomials with exponents 0..4 and the appropriate parity and total degree. Binary symmetries preserving the three rows act transitively on ordered pairs of types in the same row, and separately on ordered pairs in distinct rows: identify binary type with nonzero first two bits and arbitrary last two bits, use GL(2,2) on the first bits and add a linear function of them to the last bits. Thus normalize g,h to (4,5) and (4,8), respectively. The 1024 possible K yield 10 and 20 componentwise-minimal degree-bound vectors, respectively. Every chosen degree-bound vector comes from an actual K; discarding other masks only weakens the test.

## 4. Exact finite exclusion

[Replay](../sims/two_nine31.cpp) enumerates the relative geometries of section 2, the even subset grids, the degree-bound vectors from section 3, and runs exact elementary Gaussian row operations modulo 5. It rejects a system only upon obtaining a zero coefficient row with nonzero right side. This is a finite exhaustive arithmetic proof of the claimed interpolation incompatibilities, not a floating-point rank test.

Results (each nonzero-sum geometry tested under both binary row relations):

| Relative geometry | Enumerated | Direct proper zero | Joint survivors |
|---|---:|---:|---:|
| Mutual inaccessible A,A | 480 | 0 | 0 |
| Mutual inaccessible A,B | 480 | 0 | 0 |
| Mutual inaccessible B,B | 480 | 0 | 0 |
| Mutual inaccessible C,B | 480 | 0 | 0 |
| A inaccessible, B accessible | 80 | 0 | 0 |
| A accessible, B inaccessible | 1920 | 0 | 0 |
| A,A, first only accessible | 384 | 0 | 0 |
| A,A, second only accessible | 384 | 0 | 0 |
| A,A, both accessible | 405 | 268 | 0 |

The mutual inaccessible test also excludes A,C and C,C (480 cases each), independently of the earlier saturation obstruction in those subcases. The preceding saturation theorem handles their remaining accessibility cases. Thus all possible pairs of rank-three nine-position profiles are impossible in the support-minimal reduction. The relevant nine rows total 5093 relative geometries, including 268 immediate proper zero sums. The extra mutual A,C and C,C tests give 6053 in the full replay.

Run `g++ -O3 -std=c++17 two_nine31.cpp -o two_nine31 && ./two_nine31` in the sims directory, or run independent batches with arguments 0..6. No external solver. The local power and relative-geometry arguments are analytic; the finite replay is not Lean formalized. Independent mathematical review is requested. This is a major structural restriction but leaves the case of one nine-position fiber and the cases with all fibers of length at most seven. No original solution-count change.
