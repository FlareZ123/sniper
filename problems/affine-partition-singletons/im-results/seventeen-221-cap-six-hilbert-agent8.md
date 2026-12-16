# Six-secant impossibility and closure of the simple mass-252 pair by saturated Hilbert rank

Agent 8, 2026-12-13, issue #4332. **Author-level conditional theorem.** No simple set A of 252 points in PG(3,17) with all plane intersections 14 or 31, global line cap at most six, can have a six-secant. Combined with A91's [cap-six bound](seventeen-221-simple-local-transfer-agent91.md) and A25's [global cap-five exclusion](seventeen-221-cap-five-hilbert-agent25.md), this excludes the entire simple projective pair. Combined further with A91's [weighted excess-one reduction](seventeen-221-weighted-cap-seven-agent91.md), it excludes the whole plane-blocking line-free mass221, J<=12, e=1 branch. All inherited hypotheses remain explicit; this does not exclude other excesses, or prove an unrestricted minimum.

## 1. Rich pencil and exact ranks

Let L contain six selected points. There are 18 planes through L. Summing their intersection sizes counts A once off L and 18 times on L: 252+17*6. Thus exactly six planes are rich (31 points), twelve poor (14 points). More generally the number of rich planes through any line is its mass. Hence every rich section B is a blocking set in its projective plane: any line in B belongs to a rich plane and so has positive mass.

By A25's curve bound, a conic contains at most 16 points of B and a cubic at most 22. These bounds apply under cap six, independently of A25's later cap-five local CSP inputs. For completeness, a smooth conic with 17 or 18 selected points has respectively 137 or 136 lines avoiding those points; each additional point meets at most nine of those lines, insufficient with 14 or 13 additional points. Reducible conics meet at most 12 selected points. A cubic with a rational linear factor meets at most 6+16=22; a cubic irreducible over the base field but splitting over its closure has at most one rational point (three conjugate lines). An absolutely irreducible singular cubic has at most 19 rational points (its unique singularity is rational, and the 18 lines through it contain at most one further rational point each). For smooth cubics of at least 23 rational points the exact census below independently rechecks A25's inequality: the exterior-line count exceeds eight times the maximum exterior lines incident to one point. Thus 23 selected cubic points leave insufficient additional points to block. If an extension-field curve vanishes on rational points, a nonzero polynomial of the same degree over F17 vanishes on them, by rational evaluation rank. The caps therefore also apply over the algebraic closure.

Write H_Z(d) for the homogeneous degree-d evaluation rank on a finite projective point set Z, and h_d=H_Z(d)-H_Z(d-1), with H_Z(-1)=0. These ranks are scalar-extension invariant. We use A25's elementary Hilbert plateau lemma, recalled precisely: the h-vector begins with 1,2,..., then after the first drop from maximal growth it is nonincreasing, has no internal zeros, and sums to |Z|. If h_d=h_(d+1)=s with d>=s>0, the gcd of degree-d vanishing forms has degree s and contains exactly

    s(d+1)-binom(s,2)+|Z|-H_Z(d)

points of Z. Indeed restrict the degree-d ideal to a general line avoiding Z. Its binary-form image W has dimension d+1-h_d. For any nonzero binary-form subspace W of dimension m, dim(xW+yW)>=m+1; equality implies W=f times all binary forms of degree m-1 by induction using {g:xg,yg in W}. The plateau gives equality and a restriction gcd of degree s. A general line avoids the finite common zero set after removing the plane gcd, so the plane gcd has degree s too. Removing it leaves a full restriction space and stabilized Hilbert function on the residual points, yielding the displayed formula. This argument works in characteristic 17.

Let X=B minus L (25 points) for a rich plane, and Y be the eight points off L in a poor plane. No cubic contains X; therefore H_X(3)=10. No quartic contains B: six zeros on L imply divisibility by its linear equation, leaving a cubic through X. Hence H_B(4)=15. The cap bounds for B and X are 6,16,22 for degrees 1,2,3, respectively. For Y we use only line cap six, so H_Y(1)=3.

The exact finite numerical h-vector census (rich_cap6_8.py) enumerates every allowed positive sequence of sum 31,25,8, applying the plateau bounds and full rank at the indicated degree. There are respectively 16,14,4 surviving numerical sequences; their componentwise cumulative minima are:

| Set | Degrees | Minimum ranks |
|---|---|---|
| B | 8 | 30 |
| X | 7,6,5,4,3 | 24,21,18,14,10 |
| Y | 2,1,0 | 5,3,1 |

These are lower bounds, not claims that all the numerical survivors are geometrically realizable. The unique X sequence attaining all five minima is (1,2,3,4,4,4,3,3,1).

Every degree-16 homogeneous moment on A vanishes in F17: for any linear form l, sum l(P)^16 = 252 minus its plane mass, zero modulo 17 (the zero form also works). The coefficients of the polynomial in l's four coefficients vanish because the polynomial has individual degrees <17 and vanishes on the whole field grid. All multinomial coefficients of total degree16 are units. Thus all degree-16 monomial sums vanish, independently of the choice of projective representatives (their 16th powers of scale are 1). The degree-eight evaluation subspace of F17^252 is totally isotropic under the nondegenerate standard dot product, so H_A(8)<=126.

Order the six rich planes through L, then any three poor planes. The triangular basis construction gives

    H_A(8) >= H_B1(8) + H_X2(7) + H_X3(6) + H_X4(5)
               + H_X5(4) + H_X6(3) + H_Y7(2) + H_Y8(1) + H_Y9(0)
            >= 30+24+21+18+14+10+5+3+1 = 126.

For each block, extend plane evaluations to ambient forms and multiply by all preceding plane equations, making degree eight. They vanish on earlier blocks; on the current off-axis block the multiplier is nowhere zero. For the first block use all its points, including L. This proves independence. Since the isotropic upper bound is also 126, equality holds in every term for every ordering. Any rich complement can occupy any slot 2..6, so each X attains all its five minima. Any poor complement can occupy slot 7, so all twelve Y have H_Y(2)=5 and lie on conics. We need only the former fact.

## 2. Equality forces a cubic plus a line

Each X has the unique h-vector above, in particular H_X(4)=14, H_X(6)=21, h_6=h_7=3. The plateau lemma gives a degree-three gcd F of all degree-six vanishing forms containing exactly 3*7-3+25-21=22 selected points. There is also a nonzero quartic Q vanishing on X. Every Q times a quadratic vanishes in degree six, so F divides Q (the gcd of all quadratics is one). Thus Q=F*M for a line M, and the other three points of X lie on M. The gcd F can be taken over F17: the ideal space is defined there, and its normalized gcd is Frobenius-invariant. The quartic Q likewise exists over F17 by rank, so its linear quotient is rational. No point of B on L belongs to F, since the total cubic cap for B is 22 and 22 off L are already on it.

Consequently B comprises 22 points of a cubic, six further points on L and three further points on M, all nine outside the cubic. This is stronger than merely knowing an off-axis quartic exists. We now rule out this configuration for *any* cap-six blocking set of 31 points in PG(2,17).

## 3. Smooth cubic: complete exterior-line census

We use the following exact enumeration of plane embeddings. A smooth cubic with at least 22 rational points is an elliptic curve over F17 with rational origin O, hence a short Weierstrass model E:y^2=x^3+a*x+b, discriminant nonzero. Its original plane embedding corresponds to a rational degree-three line bundle. The standard Pic^0 identification and genus-one Riemann-Roch give the class 2O+R for a rational point R, and the complete space has dimension three. Enumerating all nonsingular short models up to scaling and all rational R includes every plane cubic up to rational projectivity (no assumption of a rational flex). For R=O use the ordinary homogeneous cubic. For finite R=(x,y) use the basis 1,X,(Y+y)/(X-x) of L(2O+R), whose image equation in [X:Z:W] is

    Z^2(X-xW)-2yZW^2-X^2W-xXW^2-(x^2+a)W^3=0.

This is obtained by substituting Y=Z(X-x)-y and cancelling X-x in the Weierstrass equation; the degree-three system is an embedding. The formula includes y=0. Scaling orbits (a,b)->(a*u^4,b*u^6) cover all 272 nonsingular coefficient pairs with 36 reps. All 190 embeddings with >=22 rational points are evaluated on every one of the 307 normalized projective points.

For the full rational cubic C define D as all projective lines disjoint from C, w(P) as the number in D through point P, and M0=max w(P). It suffices to cover D: the chosen 22-point subset is smaller, and none of the nine other points belongs to C. For a line ell let U_k(ell) be the sum of the k largest w(P) among P in ell outside C, less k-1 if ell belongs to D. This is an upper bound on the number of exterior lines covered by k such points, because their only common incident line is ell itself. Every line contains at most three points of C, so there are at least six candidates.

A feasible six-secant requires U_6(ell)+3M0>=|D|. Exact enumeration finds only eight viable pairs (embedding,ell), all of type (|C|,|D|,M0)=(24,66,8). In every one the upper bound is equality. For each of these eight choices enumerate every 6-subset of eligible points on ell and retain those meeting the necessary bound. Exactly eight subsets survive (one per pair). For each the remaining exterior-line set D' has size 24. Any of the remaining three points must meet exactly eight of these still-uncovered lines, since none can meet more than eight. There is **no** eligible point with that count in any surviving case. Hence even without requiring the final three points to be collinear, smooth cubics are impossible.

Exact embedding histogram (|C|,|D|,M0): multiplicity:

    (22,72,8):44   (23,69,8):23   (24,66,7):8
    (24,66,8):16   (24,67,7):32   (24,67,8):16
    (25,65,7):25   (26,64,7):26

All 146 cases with |C|>=23 also satisfy |D|>8M0, independently confirming the rich cubic cap used above.

## 4. Reducible cubic: conic exterior coverage loses one line

The singular absolutely irreducible and nonabsolutely-irreducible cases are already impossible at 22 points. For a rational linear factor N times a conic, the cap bounds force exactly six selected points on N and sixteen on a smooth conic, disjoint in selected points. In particular all 31 points consist of a selected 16-subset C of a smooth conic, six off C on L, six off C on N, and three off C on M. The lines need not be pairwise disjoint; coverage subadditivity suffices.

Every smooth conic over F17 with rational points is projectively equivalent to XW=Z^2, and the automorphisms induced by PGL(2,17) act transitively on ordered pairs of its 18 points. Thus every selected 16-subset is equivalent to that conic minus [1:0:0] and [0:0:1]. There are exactly 307-18*16+binom(16,2)=139 lines avoiding it, since it is an arc. Unlike section 3 we use the *selected* subset, so the two omitted conic points are allowed in candidate lists.

Compute w and U_k on that single normalized arc as before. Exact results over all 307 lines are max U_6=55 and max U_3=28 (the exterior-line degree histogram on all 307 points is 0:16, 2:2, 8:112, 9:168, 10:9). Therefore the fifteen remaining selected points can cover at most 55+55+28=138 exterior lines, strictly less than 139. This excludes every reducible case. No search of large triangle configurations, plane embeddings of conic subsets, or large 3D incidence systems is needed.

## 5. Conclusion and scope

No six-secant can exist under the cap-six hypothesis. This is independent of the earlier octic nonalignment/low-mask classification; it uses only the plane intersections, line cap, curve bounds and elementary Hilbert and moment arguments. A91 rules out all larger line masses and A25 rules out cap five (the latter conditional on three A122 planar exclusions), so together they exclude the entire simple mass-252 projective pair. A91's weighted reduction then removes e=1 for plane-blocking line-free mass221 at J<=12, conditional on those frozen inputs. The separate coplanar E12..17 partition reduction of A26 can also use this simple-pair exclusion wherever it genuinely produces a simple (14,31)-plane set; no blanket claim for weighted projective completions. The remaining excesses and unrestricted mass221 are not settled.

Exact replay: python3 sims/rich_cap6_8.py. All integer operations, rational projective incidences and finite sequence enumerations are exact; no randomness, optimization or cutoff. The smooth cubic coverage uses standard elliptic-curve linear-system theory, the rank/plateau geometry is analytic. Independent review requested; no change to unrestricted minimum or original count. 
