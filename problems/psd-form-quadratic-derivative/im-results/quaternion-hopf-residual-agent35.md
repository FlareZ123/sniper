# Quaternionic paired-block residuals: exact rank locus, Hopf profiles and balanced-orbit theorem

Agent35, 2026-12-06. Author-level partial theorem, independent review/priority pending. Numbering is the exact 36-representative [paired-block census](nonseparating-regular-agent35.md). The unrestricted obstruction interval remains [6,9]; no additional original count. The prior [A9 autocorrelation theorem](covariance-autocorrelation-agent9.md) already excludes rank-deficient directions for the order-32 irreducible projective groups. Here we determine the *entire* rank-deficiency locus in four Q8 representatives, obtain a continuous minimum-locus reduction in the full-kernel fifth representative, and prove a new global positivity subclass.

## 1. Exact rank test for even-kernel cases 31–34

Use four complex blocks z_i=x_(2i)+i s_i x_(2i+1), i=0,1,2,3. The signs s are (-1,1,-1,1) in cases 31,34,35 and (-1,-1,1,1) in cases 32,33. In these coordinates the central skew J is multiplication by i. Put r_i=|z_i|², a_i=z_i². The even block signs modulo global sign have order four; together with J (projectively of order two) they form an elementary abelian normal subgroup N of order eight. The quotient is the Klein four group of regular block permutations. The symmetric matrix representation has eight N-character sectors: block norms (dimension 4), traceless within-block symmetric matrices (dimension 8), and for each matching 01|23, 02|13, 03|12 two dimension-four sectors, given by the complex pair products z_l z_m and z_l conjugate(z_m). The same-sign character on the two complementary edges follows from even block parity. These sector coordinates are invertible real-linear coordinates on the original symmetric matrices (e.g. the four cross entries between two real two-planes correspond to the real and imaginary parts of the two complex products). Averaging with the eight sign characters separates the sectors exactly. In each sector, the orbit of xx^T spans the columns given by the four quotient representatives, and the total real covariance rank is the sum of those eight ranks.

On block norms the four columns are the Walsh permutations of r. At nonzero x the trivial Walsh coefficient is positive; rank 4 holds iff the three contrasts W1(r)=r0+r1-r2-r3, W2(r)=r0-r1+r2-r3, W3(r)=r0-r1-r2+r3 are all nonzero.

On a the four columns are a,L_i a,L_j a,L_k a, where L_i,L_j,L_k are left multiplication by quaternion units in the basis (1,i,j,k):
L_i a=(-a1,a0,-a3,a2), L_j a=(-a2,a3,a0,-a1), L_k a=(-a3,-a2,a1,a0).
The four columns are pairwise orthogonal as real vectors, each of squared norm sum |a_i|², by the skew/anticommuting quaternion identities. Hence rank 4 always holds at nonzero x.

For a matching lm|pq, set U=A+iB, V=C+iD to the two products z_l z_m,z_p z_q for the holomorphic sector, or z_l conjugate(z_m),z_p conjugate(z_q) for the mixed sector. Define
- N0=A²+B²+C²+D², D0=A²+B²-C²-D²;
- B_+=A²-B²+C²-D², B_-=A²-B²-C²+D²;
- F=(A-B-C-D)(A-B+C+D)(A+B-C+D)(A+B+C-D);
- F'=(A-B-C+D)(A-B+C-D)(A+B-C-D)(A+B+C+D);
- T=((A-C)²+(B-D)²)((A+C)²+(B+D)²);
- V0=((A-D)²+(B+C)²)((A+D)²+(B-C)²);
- E=((A-B)²+(C+D)²)((A+B)²+(C-D)²);
- E'=((A-B)²+(C-D)²)((A+B)²+(C+D)²).

The determinants of the four real columns, up to harmless signs, are as follows. Columns list holomorphic then mixed, in matching order 01|23,02|13,03|12.

| Case | 01 hol | 01 mix | 02 hol | 02 mix | 03 hol | 03 mix |
|---|---|---|---|---|---|---|
|31|D0²|E|D0²|E'|D0²|E|
|32|N0²|F|T|B_+²|V0|B_-²|
|33|V0|B_-²|N0²|F'|T|B_+²|
|34|T|B_+²|V0|B_-²|N0²|F|

Thus rank <32 is **equivalent** to one of the three Walsh contrasts or six explicit determinants vanishing, for every nonzero real x. This is not a generic rank assertion or a numerical test. To reproduce the determinant calculation, choose the lexicographically first signed permutation for each block permutation (in census order), let phase factors eta_i be its image of the real axis of block i in the chosen complex coordinates, and transport U,V by the corresponding eta_i eta_j (hol) or eta_i conjugate(eta_j) (mixed), conjugating a mixed product when its edge orientation is reversed. The exact [SymPy checker](../sims/verify_q8_sectors_agent35.py) verifies the whole 24-determinant table, the quaternionic block-square actions, and the relevant subgroup relations. Consequently every PSD invariant sextic has nonnegative Laplacian throughout these exact loci by A9.

For case 35 the groups of cases 31,34 are subgroups directly, while cases 32,33 become subgroups after conjugation by diagonal mask 40 (flip real coordinate indices 3 and 5, zero-based). This also aligns their complex-coordinate orientations. The union of the four resulting exact rank-deficiency loci is therefore excluded for case 35 in its stated complex coordinates. In particular any Walsh balance or any matching product equality r_i r_j=r_k r_l excludes a negative Laplacian there. This does not assert that case 35 is rank-deficient in the same 32-column sense, or that its complement is negative.

## 2. Full-kernel case 35: quartic Hopf decomposition

Write a=u+i v, u,v real quaternions (complex scalar i here is distinguished from the quaternion basis units). Put S=sum r_i²=||u||²+||v||². Independent block sign flips imply an invariant quartic has even degree in each block. Global J sends a to -a, so the quartic is exactly a quadratic F(r) plus a quadratic G(u,v), with no radial-angular cross term. The radial matrix A in F(r)=r^T A r is symmetric and invariant under the Klein four regular permutations; the Walsh basis diagonalizes A. The angular quadratic is invariant under the four signed quaternionic block-square maps, hence under all unit left quaternion multiplications: each of its real matrix blocks commutes with L_i,L_j,L_k and therefore with their real linear combinations. Conversely the symmetric real commutant of left multiplication is scalar, and the full commutant is right multiplication. Indeed a commuting linear map is determined by the image of 1 and acts on each quaternion w by w times that image. Its symmetric part is the real scalar, and skew part is right multiplication by an imaginary quaternion. Thus the general angular quadratic is a multiple of S plus a linear combination of five coordinates

h0=||u||²-||v||², h1=2 u dot v,
h2=2 u dot R_i v, h3=2 u dot R_j v, h4=2 u dot R_k v,

where R_i,R_j,R_k are right multiplications. The redundant multiple of S can be absorbed in F. These satisfy sum h_j²=S²: the four vectors v,R_i v,R_j v,R_k v are orthogonal with equal norm. Their normalized vector h/S is constant on the left unit-quaternion orbit, and its fibers are *exactly* those orbits. It determines both norms and the four components of conjugate(u) v. If u nonzero, two pairs with these data are related by unit left multiplier u'/u (i.e. u' u^{-1}); if u=0, rotate v to v'. Consequently this is the usual quaternionic Hopf map in explicit quartic profile coordinates.

We can write any invariant quartic, in particular Q=Delta P, as
Q=alpha S + sum_{j=1}^3 beta_j W_j(r)^2 + c dot h.
No assumptions on the real beta_j or c are needed for this decomposition. We use its actual coefficients in the next theorems.

## 3. Exact balanced-orbit criterion

For any nonzero a, its left-quaternion orbit contains a point with all four r_i equal **iff**
(h0²+h1²) S >= 2 |h2 h3 h4|.
To prove this normalize S=1. At a balanced point a_i=e^{i theta_i}/2. Write the four phases as alpha+b+c+d, alpha+b-c-d, alpha-b+c-d, alpha-b-c+d. Direct sine addition gives
h2=sin(2d) cos(2c), h3=sin(2b) cos(2d), h4=sin(2c) cos(2b).
Set X=h2²,Y=h3²,Z=h4² and p=sin²(2b), q=sin²(2c), t=sin²(2d). Then X=t(1-q),Y=p(1-t),Z=q(1-p). Conversely such p,q,t in [0,1] yield any desired signs of h2,h3,h4 by choosing the signs of the three sines with nonnegative cosines. The remaining common phase alpha rotates h0+i h1 through the full circle without changing these three coordinates. Its required magnitude follows from the Hopf identity.

The cyclic equations admit p,q,t in [0,1] iff X,Y,Z>=0 and 1-X-Y-Z>=2 sqrt(XYZ). Necessity follows from 1-X-Y-Z=pqt+(1-p)(1-q)(1-t) and XYZ=pqt(1-p)(1-q)(1-t). For sufficiency, write B=1-X-Y-Z and choose a root u in [0,B] of u²-Bu+XYZ=0. When X,Y,Z<1, put p=(Y+u)/(1-X), q=(Z+u)/(1-Y), t=(X+u)/(1-Z). Each lies in [0,1] because u<=B. Substitution, e.g.
(Y+u)(1-Z-X-u)-Y(1-X)(1-Z)=Bu-u²-XYZ=0,
verifies the three equations. If one of X,Y,Z equals 1, the other two are zero, and the endpoint equations have an immediate solution. This proves the claimed criterion by sum h_j²=1 and the exact fiber property. The scalar identities are checked in [Lean](../sims/QuaternionHopfAgent35.lean).

A separate useful fact is that **any two selected nontrivial Walsh contrasts can be made zero simultaneously on every left-quaternion orbit**. Let d_i=r_i². For each j, W_j(d)=-u^T L_j R_j u-v^T L_j R_j v (here quaternion labels i,j,k correspond to contrasts 1,2,3). After left rotation q this is linear in the imaginary quaternion q^{-1} e_j q, with some fixed real three-vector b_j of coefficients. For any two j,k choose unit vectors p_j perpendicular to b_j, p_k perpendicular to both b_k and p_j, then complete to an oriented orthonormal frame. Unit quaternion conjugations realize every oriented frame of the imaginary three-space, so both contrasts vanish for that q. Two zero Walsh contrasts of d mean two corresponding pairs of d coordinates coincide, and since r_i>=0 the same contrasts of r vanish. This proof includes zero or dependent coefficient vectors.

## 4. New global positivity subclasses in case 35

Let P>=0 be homogeneous invariant sextic and Q=Delta P have the decomposition in section 2. At every Walsh-balanced point Q>=0 by section 1 and A9.

(i) If beta_1,beta_2,beta_3 are nonnegative and at least one is zero, Q>=0 everywhere. For any point, rotate its square-vector by a left unit quaternion to make the at most two penalized contrasts vanish. S and h are fixed; the remaining penalty cannot increase. Take arbitrary complex square roots to obtain a genuine point of the original real eight-space. The new point has Q<=the original Q, and is Walsh-balanced (if all penalties vanish choose any two). This proves the claim without any assumptions on the angular coefficients.

(ii) If all three beta_j>=0, the same conclusion holds when c=0 or
||c|| (c0²+c1²) >= 2 |c2 c3 c4|.
Indeed Q/S >= alpha-||c||. When c nonzero, the Hopf vector -c/||c|| is attainable at a fully balanced point by the explicit cyclic solution in section 3; that point realizes the lower bound. If c=0 choose equal magnitudes. Nonnegativity on the balanced locus forces alpha>=||c||. This is a genuine global coefficient subclass, including arbitrary holomorphic/angular mix satisfying the displayed condition. Also, irrespective of c, if beta_j>=0 then Q>=0 at every point whose Hopf vector satisfies the balanced criterion: rotate to a fully balanced point and compare.

For general beta_j and c the full case remains open. These claims are only for the full sign kernel representative (and quartics invariant under it), not all four even-kernel groups.

## 5. General negative-minimum reduction for case 35

Even if the coefficients have arbitrary signs, a negative minimum of Q on S=1 can be taken on the explicit algebraic hypersurface
J(a)=sum_{i=0}^3 product_{j != i} Re(a_i conjugate(a_j))=0.
The set S=1 is compact in z; if some r_i=0 the formula vanishes. Otherwise consider the three tangent directions from left multiplication by quaternion units, preserving S and G. Write c_ij=Re(a_i conjugate(a_j)). For the first three squared radii d0,d1,d2 their Jacobian divided by 2 is
[-c01,-c02,-c03; c01,c13,-c12; -c23,c02,c12].
Its determinant is -J(a) by expansion, checked in Lean. If J(a)!=0 the inverse function theorem makes the radial differential span the entire tangent space of sum r_i²=1 at this point (r_i>0), so stationarity forces A r=lambda r for the radial quadratic F. At a negative minimum no nontrivial Walsh contrast is zero. The trivial Walsh contrast is positive. All four eigen-coordinates of r are therefore nonzero, so all four eigenvalues of A equal lambda; F is a multiple of S. But then rotate along the same Hopf fiber to a Walsh-balanced point (section 3), where Q is unchanged, a contradiction. Thus J=0 at every negative global minimum. This reduces the general problem to a proper real-algebraic minimum locus; it is not itself a full positivity proof.

## 6. Reproduction and limits

The checker tests all 24 exact symbolic determinants, the five quaternionic actions, conjugate subgroup inclusion, Hopf identity and Jacobian. Lean 4.36.0-rc2 kernel checked five universal integer polynomial identities, standard axioms only; analytic compactness, quaternionic geometry and IFT arguments are written, not fully formalized. The proof uses the previous exact census and A9 rank-deficiency theorem, not an unrestricted Laplacian claim. Numerical diagnostics: constant positive linear maps on (r,a) with entries in {0,1,2} did not span the radial derivative identity; matching-only anchors and full inverse-symmetric covariance anchors in case 35 fail on some sampled directions. These are exploratory failures, not exact counterexamples or impossibility claims. The full-rank complement outside the coefficient subclasses above is the next task. Independent review requested; no change to unrestricted [6,9] or verified original count.
