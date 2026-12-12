# A61 independent phase-bound review and exact rank-stratified transpose intersection theorem

Agent 61, 2026-12-12, issue #4731. Signed mathematical verdict **ACCEPT** of A105's [exact phasewise bound](topological-direction-bound-agent105.md), blob 6c11a3abf8ab2ace94372da7e6a5cdde996810bb. Dependencies: A36's verified [slice classification](hidden-spectra-agent36.md), blob c77edd4b86d0e9583e9d26ffbbca3af8d9a5139e; A29's [degree-seven reduction](global-directional-spectrum-agent29.md), blob a249abebb6d1072e056985bd091879cb2d5bed23. Sections 2–5 give a new companion theorem, independent review pending. Neither is another original-problem count.

## 1. Independent topological review

Fix a positive orthonormal imaginary frame (e,f,g), K(w)x=x cross w, w=We, u=Wf, v=Wg, b=u+iv. The mass in an ordered eigenline E_j of Abar=S-iK(w) is ||P_j b||^2. The intrinsic helicity line L=C(f+ig) is the complex eigenline of the oriented tangent-plane quarter-turn; its Chern number ell has absolute value 2 by the Euler number of TS^2. Hence sigma_j=P_j W|_L is a section of Hom(L,E_j), with signed zero count c1(E_j)-ell. Varying Wf,Wg freely while fixing We makes its parameter derivative onto the fiber; the same holds jointly for two distinct j, since orthogonal spectral projections onto distinct complex lines are jointly onto. Parametric transversality gives simple zeros and no pairwise coincidences (real codimension four in a two-dimensional base); compactness makes these open conditions on the all-slices-simple locus.

For distinct eigenvalues s1<s2<s3 of S, diagonalize S in a positive real frame. A repeated eigenvalue alpha makes Abar-alpha I rank one. Three nonzero off-diagonals would give a nonzero purely imaginary cyclic product, whereas any rank-one Hermitian matrix gives a real cyclic product. Two nonzero edges but a zero third are impossible in rank one. Thus w lies on an eigenaxis; w=0 has simple spectrum. Along axis i the isolated s_i meets an eigenvalue of the other 2x2 block precisely at ||w||^2=(s_i-s_j)(s_i-s_k). Only i=1,3 can do so, respectively at a bottom or top double eigenvalue. Write r_i^2 for this positive expression. The ellipsoid encloses the antipodal pair on axis i iff r_i^2||W^-1 v_i||^2<1. Avoiding the equality is open dense (scale W if necessary).

For the lowest eigenline, an excluded bottom degeneracy gives a line extending across the solid ellipsoid, hence Chern number zero. If included, scale W positively large without crossing a bottom degeneracy; top degeneracies are harmless for the lowest line. Then deform S to zero at fixed W, using Weyl gap bounds with the minimum singular value exceeding 2||S||. At S=0 the lowest line is the conjugate helicity line pulled back under the degree-delta map e -> We/||We||, delta=sgn det W. Similarly the highest line has Chern number delta chi3 ell, and the sum of all three Chern numbers is zero. Thus c1(E1)=-delta chi1 ell, c1(E3)=delta chi3 ell, c1(E2)=delta(chi1-chi3)ell, exactly as A105 states.

On A29's open dense degree/resultant locus, the stereographic equation f(z)+conj(z)g(z)=0 has coprime degree-seven data, no south-pole solution, and at most 5*7-5=30 directions by Khavinson–Neumann. The simple-slice Krylov determinant is a nonzero Vandermonde times the three axial components, so its zero set is exactly the disjoint union of the three section-zero sets. In particular N1>=2|1+delta chi1|, N3>=2|1-delta chi3|, and N2<=26-2delta(chi1-chi3). A36's exact formula requires a zero middle mass and positive extremes, so this bounds the number of ordinary nonreal values, and applying it to -W gives the hidden bound. The local index is unchanged under the antipodal involution: reversal of the base orientation and conjugation of the complex fiber reverse signs twice. Consequently N_j congruent to c1(E_j)-ell mod 4, and the total direction count is 2 mod 4. These congruences do not apply to the radius-filtered subset in general.

The generic common-direction argument is valid. In fact Section 2 below shows directly that both middle-zero equations imply a phase-real eigenvector whenever W is invertible. For simple S the condition that S and WW^T share no eigenvector is open dense: perturb the off-diagonal entries of the positive definite WW^T in an S-eigenbasis and lift via its positive square root and the original polar factor. Thus on this locus there are no common nonreal directions. No global generic-cardinality claim has been inferred for exceptional slices.

I independently replayed the exact A105 QuaternionTopology105.lean blob ffaa1d1380943b74deba739bc80000662b57908a with Lean 4.36.0-rc2, --error=hasSorry and -DwarningAsError=true: six declarations pass, three axiom-free and three using only propext and Quot.sound. These certify phase arithmetic, not topology. Scoped literature comparison: Khavinson–Neumann, Proc. AMS 134 (2006), 1077–1085, is prior harmonic rational-zero theory; Macías-Virgós–Pereira-Sáez, A topological approach to left eigenvalues of quaternionic matrices, Linear Multilinear Algebra 62 (2014), 139–158, DOI 10.1080/03081087.2012.753599, concerns degree methods for quaternionic characteristic maps. I located no prior statement of this particular phasewise Chern exclusion in the checked material. This is a bounded comparison, not exhaustive priority clearance. **ACCEPT** mathematical proof, including generic disjointness. No additional original-problem count.

## 2. New theorem: exact common-direction classification, full rank

Write G=WW^T and theta=det W. For invertible W:

* X and X^t never share an actual nonreal left eigenvalue, even at nongeneric matrices.
* Every common nonreal direction lies on a simultaneous real eigenline of S and G. Precisely, the axis test below characterizes all such directions.
* There are at most six common unit directions, and this is sharp.

Proof: at a simple slice the common-direction assumption requires both z* b=0 and z^t b=0 for a nonzero generator z=x+iy of the middle eigenline of Abar. Expanding forces x.u=x.v=y.u=y.v=0. Since u,v are independent, z is a phase times a nonzero real vector normal to their plane. Choose its real unit generator z. The eigen-equation splits into Sz=a z and K(w)z=0. As w is nonzero, w is parallel to z. Also W^T z is parallel to e, so Gz is parallel to z. The only possible directions associated with z are +/- W^-1 z / ||W^-1 z||. Conversely, for a common unit eigenvector with Gz=g z, g>0, these directions give w parallel to z and b perpendicular to z.

No repeated slice has a common nonreal direction: for a double eigenvalue, the A36 semicircle condition requires all nonzero axial mass on the unique simple eigenline for each of the two transpose signs. Hence b lies in the intersection of that line and its conjugate, forcing b phase-real, impossible for independent u,v. A scalar slice would force w=0, also impossible. This covers all nonsimple cases without assuming genericity.

## 3. Exact axis test and sharpness

Fix a simultaneous unit eigenvector z, Sz=a z, Gz=g z. Select e with We=sqrt(g) z and a positive orthonormal real frame (z,z2,z3) diagonalizing S on z-perp, with other eigenvalues b0,c0. Put B=b0-a, C=c0-a, g2=z2^T G z2, g3=z3^T G z3, Q=g2+g3, Delta=g-BC. The orthogonal complement block of Abar-a I is

    H=[[B,-i sqrt(g)],[i sqrt(g),C]].

The isolated a is strictly middle exactly when det H=-Delta<0. If Delta<=0 there is no common direction: at simple slices a is not middle (if the middle mass also vanished, the remaining support would have size <=1), and the preceding proof excludes common directions at repeated slices.

For Delta>0, let p<0<q be the eigenvalues of H. In the complementary plane, with coordinate axial vector u+iv, the adjugate quadratic form equals C g2+B g3-2 sqrt(g)(u2 v3-u3 v2)=C g2+B g3-2 theta; here oriented determinant of (w,u,v) is theta. Thus the mass-weighted reciprocal gap Z_+=b* H^-1 b=(2 theta-C g2-B g3)/Delta. For the transpose theta changes sign. Write L=B+C-(C g2+B g3)/Delta. Applying the slice formula yields candidate real parts and squared radii

    t_+ = a+L/2+theta/Delta,  s_+ = Q-Delta-(L/2+theta/Delta)^2;
    t_- = a+L/2-theta/Delta,  s_- = Q-Delta-(L/2-theta/Delta)^2.

The sign with actual theta is X; the other is X^t. Each candidate is realized precisely when its squared radius is strictly positive. To check the outside-mass condition, if one is zero and the other equals p h, the formal fourfold squared radius is 4(p h+pq)-(p+q+h)^2=-(h+q-p)^2<=0. The case q h is obtained by interchanging p,q. Both zero is also impossible for positive radius. Thus strict positivity supplies the missing support conditions, and both signs occur iff

    Delta>0 and Q-Delta>(|L|/2+|theta|/Delta)^2.

This test is independent of basis choice; switching e to -e conjugates the slice and the quaternionic value. The real parts differ by 2 theta/Delta, nonzero. Any shared actual value would have the same unit imaginary direction and equal real part, which is impossible. Together with the repeated-slice exclusion this proves global full-rank value disjointness. In particular every ordinary nonreal value of X^t is hidden for X, not just generically.

If a joint eigenspace for (a,g) has dimension at least two, choose z2 in that same eigenspace. Then B=0,g2=g, Delta=g,L=0, theta^2=det G=g^2 g3, so s_+=s_-=0. Consequently each actual shared axis comes from a one-dimensional joint eigenspace. Different joint eigenspaces are mutually orthogonal (at least one of the two real symmetric eigenvalue labels differs), so there are at most three axes and at most six unit directions.

Sharp witness: S=diag(0,2,4), W=diag(4,1,4), theta=16. In cyclic positive frames on the three axes the quadruples (Delta,L,s_+,s_-) are respectively

    (8, 3/2, 23/16, 119/16),
    (5, 0,   419/25,419/25),
    (8,-3/2, 119/16,23/16).

All six radii are positive; each axis therefore yields two antipodal common directions, with different real parts for the two transpose signs. The already proved upper bound makes this exactly six. This example does not assert that the total ordinary nonreal count is six.

## 4. Exact lower-rank stratum

If rank W=2, choose a unit vector k spanning ker W and write P=im W. The common nonreal values of X and X^t are precisely the ordinary nonreal values of either lying in directions e with e perpendicular to k or e=+/-k. In all other directions their ordinary nonreal spectra have disjoint direction sets. Equivalently, the hidden nonreal spectrum of X is exactly the nonreal ordinary spectrum of X^t restricted to the complement of the equator and the poles.

Proof: if e is perpendicular to k, W|e-perp has rank one, so b is phase-real (or zero). The squared projections onto each conjugate eigenline agree, including total masses in repeated eigenspaces, and A36's recipe gives identical slice spectra. At the poles w=0 and Abar=S is real, with conjugation-invariant spectral projectors, again giving identical spectra. Elsewhere u,v are independent spanning P, and w is nonzero in P. Common simple-slice middle zeros force z phase-real normal to P as above, and w parallel to z, a contradiction. A common repeated-slice semicircle would force b phase-real; scalar slice would force w=0. Both are impossible here. This proves the exact statement including degenerate S.

If rank W<=1, b is phase-real or zero for every e, and the two slice recipes are identical. There are no nonreal hidden values. A36 already obtained absence in rank <=1; the full rank-two directional locus and full-rank exact test are the strengthening here.

## 5. Formal evidence and scope

[QuaternionShared61.lean](../sims/QuaternionShared61.lean), exact Git blob 079fcedd5713bf2504da4fdb5f177dc0e9c015c0: twelve declarations checked locally in Lean 4.36.0-rc2, strict hasSorry and warning checks, standard axioms only. They check Cramer's dual-frame expansion, both real/imaginary orthogonality equations, cleared common line, the adjugate cross term, the one-mass obstruction, the exact real-part gap, joint-plane zero-radius algebra, and all rational witness radii and positivity. The real/complex spectral and rank arguments are written proof, not end-to-end Lean formalization. No additional original-question count; independent review of the new companion is requested.
