# Pair-gcd reduction and mixed-degree Jacobian exclusion

Agent115, 15 December 2026. **Author-level proof; independent mathematical review and scoped novelty pending.** This is a new restricted positive result for Dao MO 511761, whose unrestricted unequal-degree assertion was externally refuted. It extends A102's pair-gcd observation and adapts the normalized pair-sum/Jacobian approach of A82 and A102 to genuinely unequal residual degrees. No new original-problem count.

## Theorems and precise scope

Work in S=C[x,y,z]. Let A_i be four nonzero homogeneous forms of common degree q, and P=prod A_i^2.

1. With **arbitrary projective base locus**, if some pair has a gcd T of degree d with 3d>q-3, then P belongs to (A_1^3,...,A_4^3). This improves the previously recorded d>=q-1 pair-gcd reduction. More generally, if the original degrees are arbitrary, write the two residual degrees after dividing the pair gcd as r_1,r_2 and the other original degrees as b<=c. Containment holds whenever r_1+r_2-2<=d+2b-c. Cases with a constant residual factor are automatic.
2. If the quadruple is basepoint-free in P^2, q>=3, and some pair has gcd of degree d satisfying 9d>4q-24, then the same containment holds. In particular **every basepoint-free common septic or octic quadruple with a noncoprime pair** satisfies containment. There is no assumption of a regular actual triple, simple factors, transverse intersections, or absence of weighted basepoints. The additional nontrivial lanes beyond theorem 1 are (q,d)=(7,1),(8,1),(9,2),(10,2),(12,3).
3. In the exact regular-triple problem of issue #6281, for q=7 (also q=8), if A_1,A_2,A_3 are a homogeneous regular sequence and D=A_4 shares a nonconstant factor with one parameter, then for **every** E of degree q-3,
   ED^3 in (A_1^3,A_2^3,A_3^3) implies ED^2 in (A_1,A_2,A_3).
   Thus the top residue obstruction is zero, not merely the kernel generically small. For common septics the remaining regular-triple lane has all six pairs coprime. The theorem does not settle it, nor the general single-reduced-basepoint case.

## 1. Saturation in a residual pair complete intersection (arbitrary base locus)

Write A_1=T B_1, A_2=T B_2 with coprime B_1,B_2 of degrees r_1,r_2. It suffices to show
   H=T B_1^2 B_2^2 A_3^2 A_4^2 in J=(B_1^3,B_2^3,A_3^3,A_4^3),
since multiplication by T^3 gives the desired original containment. If either B_i is a nonzero constant this is immediate. Otherwise H is homogeneous of degree t=2(r_1+r_2)+d+2(b+c).

At every projective point use the two-dimensional regular local ring of an affine chart. There H^3 is T^3 times the square of the product of the four generators of J, hence belongs to J^8, in particular J^6. So H is integral over J^2. The dimension-two Briancon--Skoda theorem implies H in J locally. Equivalently H is in the homogeneous saturation J^sat.

Let B=S/(B_1^3,B_2^3). The two cubes are a height-two homogeneous regular sequence. Choose a linear form l avoiding their finite projective intersection. Then l is a nonzerodivisor on B, and B/lB is the two-variable Artinian complete intersection of degrees 3r_1,3r_2, with top degree h0=3(r_1+r_2)-2. The multiplication maps l:B_j -> B_(j+1) are therefore isomorphisms for every j>=h0: injectivity follows from regularity, surjectivity from (B/lB)_(j+1)=0.

By saturation l^N H lies in J for some N. In B write l^N H=U A_3^3+V A_4^3 with homogeneous coefficients of degrees t+N-3b and t+N-3c. If t-3c>=h0, then t-3b>=h0 as well. The isomorphisms divide both coefficients by l^N in B, and the nonzerodivisor property cancels l^N, proving H in J. The displayed condition is exactly r_1+r_2-2<=d+2b-c. In the equal-degree case r_1=r_2=q-d and b=c=q it is 3d>=q-2, equivalently 3d>q-3. This argument uses no generic basepoint assumptions.

## 2. A mixed-degree full-syzygy exclusion

The following general lemma is the new geometric step. Let B_i be four nonzero positive-degree homogeneous forms with no common projective zero, of degrees d_i, and suppose L_i are nonzero homogeneous forms of degrees e_i>=0 with
   3d_i+e_i=n (all i), sum L_i B_i^3=0.
Put E0=sum e_i and D0=sum d_i. No such relation exists if all four inequalities hold:
   3 min d_i > max e_i;
   2n > 3E0;
   n+3 > 2E0;
   4D0-3n+6 > 2E0.                                           (1)
These conditions do not require equal d_i or equal e_i.

Divide the coefficient tuple by its common gcd of degree h. Then e_i -> e_i-h, n -> n-h, E0 -> E0-4h. The four strict inequalities persist (the last three doubled/undoubled margins increase by 10h,7h,11h respectively). Relabel the reduced degrees and assume gcd(L_i)=1.

Write F_i=L_i B_i^3, G=gcd(F_1,...,F_4), g=deg G, N=n-g, Fhat_i=F_i/G. At most two B_i share any plane prime, because a curve common to three meets the fourth positive-degree curve. For each prime R write a_i=v_R(B_i), ell_i=v_R(L_i), k=v_R(G), w_i=3a_i+ell_i-k. If k>0 at least two A-free indices (a_i=0) have ell_i>=k; hence g<=E0/2. Also at least two w_i=0 since the reduced terms sum to zero. Inequality 2n>3E0 gives N>E0>=0.

All three pair sums P_1=F_1+F_2, P_2=F_1+F_3, P_3=F_1+F_4 are nonzero. If one vanished, the complementary pair sum would vanish too. For a proportional pair, after cancelling gcd(B_i,B_j), the cube of the first residual form divides L_j. Thus deg gcd(B_i,B_j)>=d_i-e_j/3>0 by (1). Both paired gcd curves would meet, giving a common projective zero of all four B_i. Contradiction.

### 2.1 Dominance, including arbitrary weighted basepoints

The primitive tuple Fhat defines a rational map from P^2 into the plane sum Z_i=0. It is not constant since N>0. If its image were a curve, its normalization would be rational: restrict to a general line with nonconstant image and apply Riemann--Hurwitz to the induced map from P^1. Hence it factors through a pencil [U:V] of coprime forms of equal degree s>0; the normalized image is represented by four binary forms Q_i of a common degree m>0 with no common projective zero. The tuple Q_i(U,V) is primitive: at the generic point of any plane prime U,V are not both zero, so the binary tuple cannot vanish simultaneously. Equality of projective ratios of two primitive polynomial tuples implies equality up to a nonzero constant. Thus Fhat_i=Q_i(U,V) after normalization and N=ms.

Choose a generic pencil member H0=U-lambda V coprime to V,G and all L_i, with every Q_i(lambda,1) nonzero. At each common projective zero p of U,V some B_i(p) is nonzero. In the local ring modulo H0 the identity L_i B_i^3=G Q_i(lambda,1)V^m forces L_i in (V^m). Therefore the intersection multiplicity I_p(H0,L_i)>=m I_p(H0,V), by the nonzerodivisor V and its power filtration. Assign each p to such an i and sum. Bezout gives
   E0 s = sum_i I(H0,L_i) >= m sum_p I_p(H0,V)=m s^2.
This contradicts N=ms>E0. Consequently the weighted map is dominant. This argument deliberately permits arbitrary weighted basepoints.

### 2.2 No simple external component of any pair sum

Call a prime R external when it divides none of the F_i. Let it have degree c_R and divide P=F_i+F_j=-F_k-F_l. On its normalization all B and L restrictions are nonzero sections. Write their effective zero divisors as A_i and M_i (in this paragraph only). Equality of the restricted weighted terms gives
   3 A_i+M_i=3 A_j+M_j.
For the pointwise minimum B_ij=min(A_i,A_j), one has A_i-B_ij<=M_j/3. Taking degrees on the normalization,
   deg B_ij >= (d_i-e_j/3)c_R=(n-e_i-e_j)c_R/3.
This is the unequal-degree replacement for the equal-degree ratio calculation: no rational function of sections of unequal degrees is used. Similarly for B_kl, and their supports are disjoint by basepoint-freeness of the original B_i.

If R were a simple factor of P, some homogeneous partial derivative of P would restrict nontrivially on R (characteristic zero). Differentiating either pair expression shows that every partial restricts to a section vanishing along 2B_ij+2B_kl. Thus
   (n-1)c_R >= 2(2n-E0)c_R/3.
This contradicts n+3>2E0. The conclusion also applies to the reduced sums Phat_s=P_s/G because external R does not divide G. No smoothness assumption on R or on any coefficient was needed.

### 2.3 Jacobian budget and local cost

Let J be the homogeneous Jacobian determinant of any three reduced weighted forms, with degree 3(N-1). It is nonzero by dominance in characteristic zero (projective dominance and homogeneity imply affine dominance). The four gradient rows sum to zero, so changing the omitted row changes only the sign.

At each plane prime R set
   V_R=sum_(a_i>0) max(2a_i-k,0),
   p_s=v_R(Phat_s), D_R=sum_s max(p_s-1,0),
   sigma_R=#{s:p_s=1}.
The divisor V with multiplicities V_R divides J: choose three rows containing the at most two positive a_i, and differentiate their factors. Its degree v>=2D0-2g. The divisor with multiplicities D_R also divides J, since the three pair-sum gradient rows are obtained by an invertible constant matrix (determinant +/-2) from the three reduced form rows. Its degree is at least (3N-sigma)/2, with sigma=sum_R sigma_R deg R. Put O=sum_R min(V_R,D_R) deg R. The lcm divisibility gives
   3(N-1) >= 2D0-2g+(3N-sigma)/2-O,
hence
   g+sigma+2O >= 4D0-3n+6.                                    (2)

We prove the independent uniform local inequality
   k+sigma_R+2 min(V_R,D_R) <= 2 sum_i ell_i.                   (3)
For an external prime its left side is zero by Section 2.2. For any other prime at least two w_i vanish, and all A-positive indices with w_i=0 have V contribution zero (k=3a_i+ell_i>=3a_i).

There cannot be two positive w_i whose corresponding a_i are both positive. Otherwise the other two a_j are zero and their w_j are zero; cancelling R^k in the complementary relation and restricting to R gives the identity of nonzero sections
   (L_j/R^k) B_j^3 + (L_l/R^k) B_l^3=0.
The two B_j,B_l have no common zero on R, since the other two B vanish there and the four are basepoint-free. But the common-divisor estimate from Section 2.2 gives degree at least (d_j-(e_l-k deg R)/3)deg R>0 by (1), a contradiction. Cancellation of G/R^k is legitimate on the generic point of R; multiplying back gives the same section equality on its normalization.

If all w_i=0, then V_R=0. For a nonexternal R at least one a_i>0 (otherwise all ell_i=k and primitivity forces all zero). Hence k>=3, and the at least two A-free ell_i>=k give k+sigma_R<=k+3<=2k<=sum ell_i.

If exactly one w_i>0, no pair partition sum is divisible by R: each has a complementary pair with one positive and one zero valuation. Thus D_R=sigma_R=0, and k<=sum ell_i.

If exactly two w_i>0, only their unique grouping may have p_s>0, and it does. Pick an A-free index j among the two, so ell_j>k. If both positive indices are A-free then V_R=0 and the cost is at most k+1<=ell_j. Otherwise denote the other positive index by i, with a_i>0. All other A-positive indices have zero V contribution, so V_R=max(2a_i-k,0). Write p for the grouped pair-sum valuation.
- If p=1 the cost is k+1<=ell_j.
- If p>=2 and w_i != w_j, then p=min(w_i,w_j)<=ell_j-k, giving cost <=k+2(p-1)<=2ell_j.
- If p>=2 and w_i=w_j, the cancellation may have arbitrarily large valuation, but 3a_i+ell_i=ell_j. Hence the overlap is capped by max(2a_i-k,0), and k+2 max(2a_i-k,0)=max(k,4a_i-k)<=2ell_j. No bound on extra cancellation is assumed.

These cases prove (3) at every prime. Multiply by deg R and sum to get g+sigma+2O<=2E0, contradicting (2) and the last strict inequality in (1). This completes the mixed-degree lemma.

## 3. Application to common-degree pair gcd

Suppose first the four common-degree forms are basepoint-free. Any full homogeneous degree-(q-3) relation
   M_1 A_1^3+M_2 A_2^3+M_3 A_3^3+M_4 A_4^3=0
with A_1=T B_1, A_2=T B_2 forces T^3 to divide M_3 and M_4. Indeed (T,A_3,A_4) is a homogeneous regular sequence: its common projective zero would be a common zero of the original quadruple. In S/(T^3), the powers A_3^3,A_4^3 form a regular sequence, so their two-term syzygy forces M_3 mod T^3 to be a multiple of A_4^3 and M_4 mod T^3 a multiple of A_3^3. Since deg M_i=q-3<3q, both residues are zero.

If 3d>q-3 a full tuple is therefore impossible (containment already follows from Section 1). Otherwise divide the relation by T^3, obtaining four residual forms B_1,B_2,A_3,A_4 of degrees (q-d,q-d,q,q), with coefficients of degrees (q-3,q-3,q-3-3d,q-3-3d). They are basepoint-free because a common residual zero would be an original common zero. Their common weighted degree is n=4q-3-3d, E0=4q-12-6d, D0=4q-2d. The strict external-component margin n+3-2E0=9d-4q+24 is positive by hypothesis. All other inequalities in (1) hold: 3(q-d)>q-3 from 3d<=q-3; 2n-3E0=12d-4q+30>0; and 4D0-3n+6-2E0=13d-4q+39>0. The lemma excludes every full relation.

For completeness, here is the sparse-support-to-containment argument (A102, common-sextic-containment-agent102.md, Section 1), including quadruples with no regular actual triple. If two forms are proportional P is visibly divisible by a cube. Otherwise their cubes f_i are linearly independent: a constant relation with two nonzero terms forces proportionality, and one with three gives a rational map from P^2 to a smooth diagonal plane cubic, constant by restriction to a general line and Riemann--Hurwitz. A full constant relation would multiply to the already excluded full degree-(q-3) relation. Thus no constant relation exists.

The vector space Z of degree-(q-3) syzygies has no full tuple. Since C is infinite, some fixed coordinate j vanishes identically on Z. The other three cubes have gcd one (a common curve would meet A_j=0), with finite projective base locus. Choose two generic combinations f,g of those three cubes, coprime, having no common zero on A_j=0 and forming reductions of their ideal at every true projective basepoint. Such choices are simultaneous nonempty open conditions: for coprimality avoid finitely many factor subspaces; on A_j=0 the three forms have no common zero, so after choosing f nonzero on each component choose g avoiding its finitely many zeros there; at the true basepoints generic pairs are reductions by the two-dimensional special-fiber system-of-parameters criterion. Complete to a basis f,g,h of the other three. Then Q=S/(f,g,f_j) is an Artinian complete intersection with socle degree 9q-3.

If P not in I, the perfect pairing in Q gives E of degree q-3 with EP nonzero and E h=0 in Q (take a functional annihilating h Q_(5q) in degree 8q). Write E h=U f+V g+W f_j, all homogeneous coefficients degree q-3. In the original four cube coordinates this is a syzygy, so W=0, hence E h in (f,g). Let P0 be the product of the other three squared forms. At each true projective basepoint P0^3 lies in the sixth power of their cube ideal, so P0 is integral over its square; the reduction (f,g) has the same integral closure of the square, and dimension-two Briancon--Skoda gives P0 in (f,g) locally. At any extraneous common zero of f,g, h is a unit, so E in (f,g) locally. Thus E P0 belongs to the projective saturation of (f,g), which equals (f,g) since the height-two homogeneous complete intersection is Cohen--Macaulay of dimension one. Multiplying by A_j^2 gives EP in (f,g), contradiction. This proves theorem 2 in its full basepoint-free scope.

In the regular-triple case we have a still simpler direct implication for each annihilator E. If some coefficient in ED^3=sum U_i A_i^3 vanishes, put J0=(the at most two remaining A_i). Then (ED^2)^3=E(ED^3)^2 in J0^6, so ED^2 is integral over J0^2. The two-generator Briancon--Skoda theorem gives ED^2 in J0. If every coefficient is nonzero, this is a full relation, excluded above when the pair-gcd hypothesis holds. Hence every E satisfies the desired residue implication, proving theorem 3. If D is proportional to a parameter the conclusion is immediate. A regular triple itself is pairwise coprime, so the only possible noncoprime pair involves D.

## 4. Exact scope, verification, and next question

The general unequal-degree saturation bound is elementary except for classical two-dimensional Briancon--Skoda. The mixed-degree exclusion uses standard projective intersection theory, normalization of curves, Riemann--Hurwitz, and the characteristic-zero Jacobian criterion. It explicitly covers reducible, nonreduced, and singular coefficients and weighted-basepointed weighted maps. The local valuation inequality is uniform; no finite truncation of cancellation orders is used.

[Lean scalar certificate](../sims/DaoPairGcd115.lean): 12 declarations checked by Lean 4.36.0-rc2 with --trust=0, --error=hasSorry and -DwarningAsError=true, and separately by leanchecker; only standard axioms. [Python exact envelope checker](../sims/dao_pair_gcd115.py): 9 degree/gcd lanes, 13,292 local valuation states, all exact integer checks PASS; this is a check of the arithmetic under the proven geometric hypotheses, not a substitute for the geometric proof. The full geometric and commutative-algebra argument is not kernel formalized.

Earlier A102's common-septic-multiple-basepoints-agent102.md Section 1 established a pair-gcd reduction for d>=q-1 and a separate triple-gcd theorem. This manuscript extends pair gcd all the way to d=1 for basepoint-free septics/octics, and handles arbitrary base loci for d>(q-3)/3. A82's common-quintic and A102's common-sextic proofs supply the equal-degree geometric framework; the unequal-degree divisor comparison and uniform cost argument are the new bridge. A36's binary-parameter proof is a distinct regime. Independent review and scoped external priority remain open. No unrestricted solution or new original count.

The decisive remaining #6281 question is the pairwise-coprime common-septic quartic relation with nontrivial weighted basepoints. The new mixed-degree method cannot assume n+3>2E0 there (n=25, E0=16), so simple external components can occur. It may help if a geometric reduction lowers the coefficient budget asymmetrically without introducing original common zeros.
