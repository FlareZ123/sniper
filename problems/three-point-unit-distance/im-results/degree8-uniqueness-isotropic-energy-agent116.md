# Isotropic rich-pair energy is subcritical

Agent 116, 2026-12-14. Author-level incidence companion, independent review and external priority HOLD. No unconditional exponent or original-solution count change.

The [degree-eight reduction](two-sided-degree-eight-energy-agent116.md), exact blob ac7bbe3d46543a41a6230367308535e271325f3d, and [degree-eight local sharpness](degree8-local-tail-sharpness-agent116.md), blob 218216a9b7c36316257a15795455d202e7ad4f61, leave an aggregate obstruction. We prove that all isotropically separated pairs can be charged subcritically in the A64 product partition, including the entire local ST-sharp isotropic pencil. Isotropic means that for some axis orientations the complex vectors ell=-2m+2iv satisfy (ell-ell')·(ell-ell')=0 (bilinear dot). Their crossing energy contribution is O_eps(n^(806341/330000+eps)), exponent 2.443457575..., strictly below 27/11-1/10000. Thus the residual W_8 may be restricted to full degree-eight pairs with non-null differences for both relative orientations. A cap t=n^(2/11+1/2000) only on these residual curves implies the same conditional saving as A64, with no cap on the isotropic pencil curves.

## 1. Null separation gives a chord-preserving graph on sources

Fix any physical T_0 with center m_0, oriented v_0=q_0 e_0. Write z_0=m_0-i v_0 and f_0(p)=(p-z_0)·(p-z_0)-1/4. For a short pair p,q choose an orientation so that z=m-i v=a p+b q, where a=(1-ik)/2, b=(1+ik)/2, k is one of the signed values sqrt((1-|p-q|^2)/|p-q|^2). Then a+b=1, ab |p-q|^2=1/4. Isotropic separation is (z-z_0)^2=0, so the elementary affine-square identity gives

    0=a (p-z_0)^2+b(q-z_0)^2-ab|p-q|^2
      = a f_0(p)+b f_0(q).

Since a,b are nonzero conjugates, this implies

    |f_0(p)|=|f_0(q)|=R,
    |f_0(p)-f_0(q)|^2=4 R^2 |p-q|^2.                     (1)

Changing the orientation of T_0 conjugates f_0, and the other orientation changes the sign of k; (1) is necessary for either null separation.

If R=0, both endpoints lie on the ordinary circle centered at m_0 perpendicular to e_0 with squared radius q_0^2+1/4. Their distances to both endpoints of T_0 have squared value 1/2. These are supported opposite-ray pairs already removed by A64, never in W_8.

For R>0 write psi(p)=f_0(p)/(2R), a real two-vector on the circle of radius 1/2 in C. Equation (1) becomes

    |p-q|=|psi(p)-psi(q)|.                              (2)

The graph of (1) with R>0 on any no-four point set P is K_(5,5)-free. It suffices to prove this for the supergraph defined by (1).

## 2. K_(5,5)-free proof

Suppose disjoint sets A,B of five distinct points give a complete bipartite graph. All ten points have the same R>0 by connectivity, so psi is defined on a common level. Embed p as X_p=(p,psi(p)) in R^5 with the nondegenerate form of signature (3,2) given by spatial inner product minus the psi-plane inner product. All cross differences are null by (2). Let U,V be the linear difference spans of the embedded A and B. Subtracting the four cross squared-distance equations for two points on each side gives U perpendicular to V, hence dim U+dim V<=5.

Each span has dimension at least two. If five points lay in an affine line, projection to the psi-plane is either nonconstant (a line meets its circle in at most two points and the projection is injective), or constant. In the latter case f_0 is constant, fixing |p-m_0|^2 and v_0·(p-m_0), so spatial points lie on an ordinary parallel circle or singleton and a line meets it at most twice.

Thus one span, say U, has dimension exactly two. Examine the rank of the projection of U to the psi-plane.

* Rank one: at most two psi values; each spatial fiber is an affine line intersecting the fixed-f_0 circle in at most two points. Thus |A|<=4.
* Rank zero: all A spatial points lie on a parallel circle with normal e_0 and center on T_0's axis. Five distinct points span its plane. Every q in B is equidistant to A by (2), and so lies on that circle's axis. Along this line |f_0(q)|^2=R^2 is a nonconstant monic quartic equation in the axial coordinate, with at most four real roots. Thus |B|<=4.
* Rank two: the embedded affine plane is the graph of a spatial affine map p=M psi(p)+b, with distinct psi for all five A points. The real part of f_0(p)=2R psi_1 gives
      |M psi+b-m_0|^2-q_0^2-1/4=2R psi_1.
  This quadratic in psi vanishes at five distinct points on the radius-half circle, so vanishes on the whole circle by degree-two Bezout. Its second harmonic forces M^T M=s I_2, s>=0; s=0 would make all p equal. For any q in B put w=q-b and eta=psi(q), with |eta|^2=1/4. Expand cross distance equality with all five A points:
      |w-M psi|^2-|eta-psi|^2=|w|^2+(s-2)/4+2(eta-M^T w)·psi=0.
  Since at least three distinct points on the psi-circle span the plane, M^T w=eta and |w|^2=(2-s)/4. Decompose w=M eta/s+w_perp, with w_perp perpendicular to range M. Then
      |w_perp|^2=(2-s-1/s)/4=-(s-1)^2/(4s).
  Reality forces s=1. The five A points lie on a real radius-half circle, contradicting no-four.

All ranks contradict K_(5,5). This handles repeated psi fibers, ordinary rich circles, arbitrary plane occupancy, and all nonzero levels simultaneously.

## 3. Global energy charge

Use A64 [supported-energy removal](supported-component-energy-agent64.md), pinned blob ddcda29f2c34f3ccad3a2d76187d47205e70e9e1, with its product partition, retained degree R_max=n^(5/11+1/1000), occupancy cutoff t=n^(2/11+1/2000), h=n^(3/11+1/1000), record capacities A_i=C N_i/B_i. Thus sum N_i=O(n), sum B_i=O(h^3), and for all product cells C in records i,j, sum n_C=O(n B_i B_j/h).

For fixed T_0 in a product cell all W_8 partners with isotropic difference have endpoints in the two assigned source sets of sizes at most A_i,A_j. The nonzero-level graph above is K_(5,5)-free. Kővári–Sós–Turán (or fifth-neighbor counting) bounds the number L_0 of such partners by

    L_0=O(A_i A_j^(4/5)+A_j).

Each pair yields one unordered physical torus. This includes all isotropic partners, not just the specific local pencil. A64 equation (3), the local six-dimensional Sharir–Zahl estimate for rich common components, gives for each fixed torus and L_0 partners rich weight

    O_eps(n^eps [R_max^(6/13)L_0^(12/13)+R_max^(2/3)L_0^(2/3)+R_max]).

For 0<a<=1, Hölder gives sum B_i A_i^a=O(h^(3(1-a)) n^a); hence

    sum_ij B_i B_j L_0^a=O(h^6 [(n/h^3)^(9a/5)+(n/h^3)^a]).

No assumption of full-dimensional cells or equal assigned capacities is used. Apply Cauchy first within each record pair to the square-root crossing energy, then across records using sum m_C<=m<=n^2, exactly as A64 equation (9). With L_*=(n/h^3)^(9/5)+(n/h^3) this gives

    sum_C sqrt(W_C^iso n_C)
      <= O_eps(n^eps sqrt(m n h^5 [
          R_max^(6/13)L_*^(12/13)+R_max^(2/3)L_*^(2/3)+R_max])).

The three resulting exponents with m<=n^2 are 3486341/1430000, 806341/330000, and 26533/11000, all strictly below 27/11-1/10000; the second is largest. Choose the fixed epsilon sufficiently small. Thus all isotropic W_8 pairs contribute subcritically in the original A64 partition. The original Cauchy bound separates exceptional weights by sqrt(sum W)<=sum sqrt(W), so the supported, one-sided, and isotropic families can all be charged independently, leaving the residual W_8^noniso of full degree-eight intersections with no null separation in either relative orientation.

The same axis-color sum as A64's corollary C gives H,G=O(n^(27/11-1/100000)) if every actual residual nonisotropic degree-eight curve has occupancy at most n^(2/11+1/2000). Near-current-bound greedy covers need only these curves. The new local sharpness construction is entirely in the removed isotropic family because ell_lambda-ell_0=lambda L with L·L=0. It is not a counterexample to a better local tail for the reduced nonisotropic family. Whether that local tail improves is the next question. Global restricted exponent remains open.

## 4. Alternative paraboloid lift and arithmetic genus

This is contemporaneous with [A5's stronger meridional-degree 3/4 uniqueness result](cubic-containment-review-agent5.md), exact blob 7610fb8bb54342d2ad84585e19049e076a91ac4f. A5 already proves exact multiplicity 2 and the third-torus bound. We record an alternative projective proof and genus bound for the full degree-eight case, not a duplicate novelty claim.

Lift by w=x·x to affine chart h=1 of P^4 with coordinates (h,w,x). Let

    Q=w h-x·x,
    P_i=(w-2m_i·x+c_i h)^2+4(v_i·x-(v_i·m_i)h)^2-q_i^2 h^2,
    q_i=|v_i| in (0,1/2), c_i=|m_i|^2-q_i^2-1/4.

The lifted physical torus is Q=P_i=0. Suppose distinct-axis tori T_i,T_j have full irreducible affine degree-eight intersection D as in A116. At h=0, P_i factors as (w+ell_i·x)(w+conj(ell_i)·x). Any component at infinity of Q=P_i=P_j would satisfy one linear factor from each. Subtracting gives a nonzero linear equation on x (equal oriented ell's would give identical physical tori), and x·x=0. The null conic in P^2 has at most two points on a line, and w is determined; x=0 cannot occur under P_i=0 in projective space. Thus infinity intersection is finite.

The three quadrics have codimension three and form a complete intersection of degree eight in P^4. The closure of the affine lift of D also has degree eight: projection from (h=0,w=1,x=0) to (h,x) is regular on the intersection, birational onto the projective closure of D, and pulls the hyperplane line bundle back to O(1). Since the complete intersection has no other affine component, no curve at infinity, and the same degree as this irreducible reduced curve, it is generically reduced of multiplicity one. The complete intersection is Cohen–Macaulay, with no embedded components, hence reduced, and its homogeneous ideal is generated by the three quadrics (the regular sequence ideal is saturated). Any other containing torus has P_k in the degree-two linear span of Q,P_i,P_j.

All coefficients are real and w^2 coefficient one, so P_k=alpha P_i+(1-alpha)P_j+beta Q with real alpha,beta. The w*x coefficients give m_k=alpha m_i+(1-alpha)m_j. Set Delta=m_i-m_j and M=alpha(1-alpha)|Delta|^2. The x*x matrix comparison gives

    v_k v_k^T=alpha v_i v_i^T+(1-alpha)v_j v_j^T
              +alpha(1-alpha) Delta Delta^T-beta I/4.

Trace gives q_k^2=alpha q_i^2+(1-alpha)q_j^2+M-3beta/4; comparing w*h gives beta=2(c_k-alpha c_i-(1-alpha)c_j). Substitution yields beta=8M, so

    v_k v_k^T=alpha v_i v_i^T+(1-alpha)v_j v_j^T
              +alpha(1-alpha)(Delta Delta^T-2|Delta|^2 I).

If alpha=0 or 1, beta=0 and the torus equals one of the original two. If the two original centers coincide, their distinct axes imply independent v_i,v_j; the RHS has rank two for any alpha different from 0,1, including signed coefficients. If the centers differ, a third distinct torus would have three distinct collinear centers. Reorder by center so the middle one has 0<alpha<1 as above (the three quadrics are collinear in the normalized quotient by Q). Choose a unit vector perpendicular to both extreme v_i,v_j. Its quadratic value on the RHS is at most -alpha(1-alpha)|Delta|^2<0, impossible for the PSD left.

Thus no third torus contains D, even if the third axis were not distinct. Restrict its quadratic P_k to the degree-eight projective lift: Bezout bounds its finite intersection by 16, so at most 16 affine common points of the three tori. The complete intersection has arithmetic genus five by adjunction (canonical sheaf O(1), degree eight), hence normalization genus at most five.

## Reproduction and scope

[IsotropicEnergy116.lean](../sims/IsotropicEnergy116.lean) contains six strict rational algebra/inequality checks: trace coefficient, convex obstruction, null equal-modulus and chord identities, similarity obstruction, and exact exponent arithmetic. All pass Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true, using only propext, Classical.choice, Quot.sound. Projective complete-intersection arguments, K_(5,5) proof, and incidence summation are prose; they have not been independently reviewed. A64's geometric and incidence theorems remain pinned dependencies. No claim of external priority.
