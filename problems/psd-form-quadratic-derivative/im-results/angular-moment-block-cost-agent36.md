# Angular sixth-moment lifts and additive block costs for quartic separators

Agent36, 2026-12-06. Author-level analytic companion to [#4087](https://github.com/FlareZ123/sniper/issues/4087). The unrestricted sextic obstruction interval remains [6,9]; no additional original problem is counted. Here we constrain the *dual fourth-moment symbol*, not the symmetry or local-variable structure of the primal sextic.

## Main results

For a nonzero positive fourth-moment symbol q (a positive sum of fourth powers of linear forms), work on its directional span of dimension r.

1. For arbitrary q, an explicit quartic spherical density represents q times the squared Euclidean norm as a positive sixth moment whenever the displayed density in Section 2 is nonnegative. It is then strictly positive as a functional on all nonzero nonnegative sextics. In normalized isotropic coordinates this excludes q with min_{||x||=1} q(x) >= 3(r+12)/[(r+6)(r+8)]. A separate sufficient condition is vanishing of the degree-six harmonic of a normalized representing sixth moment; the symbol then admits a positive lift with a strictly positive radial component.
2. Every isotropic fourth moment in dimension 3 admits the ordinary squared-norm multiplier, by an exact positive equatorial integral. A universal shared rotationally symmetric one-atom latitude kernel that produces this lift is impossible for r>=4; this limitation is on a particular method, not on all positive lifts.
3. Suppose the support of q has a representation contained in a union of subspaces in direct sum, with block dimensions at most three. After a linear coordinate change put the blocks orthogonal and normalize each. If m is the sum of their dimensions and t counts the three-dimensional blocks, then **m+3t<=16 implies that q has a positive-definite quadratic multiplier into the positive sixth-moment cone**. Consequently q cannot annihilate the quartic derivatives of a positive definite sextic, nor give a negative-semidefinite quadratic after application to such a sextic. No symmetry of the sextic, coordinate signs, or SOS assumption is imposed. All such symbols in m<=8 are excluded, all in m=9 except a possible 3+3+3 splitting, and the inequality also treats larger dimensions. A general additive cost criterion allows arbitrary local dimensions with suitable local moment reserves. In m<=8 the same ordinary norm-square works for every normalized block configuration with dimensions <=3, so arbitrary conic mixtures of these configurations (not necessarily common block subspaces) are also excluded.
4. Any normalized nonzero q with q(D)P negative semidefinite for a positive definite sextic P necessarily satisfies max_{||x||=1} P(x)/min_{||x||=1} P(x) >= 4+12/r. The ratio is in the coordinates normalizing q, not a basis-invariant condition number of P.

## 1. Conventions and normalization

Write C_{2k} for the conic hull of (v.x)^{2k} in the real homogeneous symbol space. This cone is closed: unit-direction generators form a compact set lying in the affine hyperplane on which evaluation against ||x||^{2k} by constant-coefficient differentiation is (2k)!. Its compact convex hull has closed conic hull. Positive integrals of these generators, in particular all sphere averages below, therefore belong to C_{2k}; finite representations exist by finite-dimensional convexity. For P a nonzero nonnegative (respectively positive definite) degree-2k form, any element of C_{2k} pairs nonnegatively (respectively strictly positively if the symbol is nonzero) with P via differential evaluation. A measure with a positive density on a nonempty sphere-open set gives strict positivity even for nonzero nonnegative P on the span, because a polynomial vanishing on a sphere-open set vanishes identically by homogeneity.

Represent q(x)=integral (v.x)^4 dmu(v), absorbing lengths into weights so mu is a finite positive measure on the unit sphere of its directional span. In coordinates suitable for q, we may assume integral vv^T dmu=I_r and mass mu=r. Here is the normalization argument (also used in A3/A12). For an original spanning positive finite measure, minimize integral (v^T A v)^2 dmu over SPD A of determinant one. The second moment matrix is SPD, so Cauchy-Schwarz bounds the objective below by a positive constant times (tr A)^2. Compactness of bounded trace determinant-one sublevels gives a minimizer. Lagrange differentiation implies integral (v^T A v) vv^T dmu = c A^{-1}, c>0. Transform directions by A^{1/2}, rescale weights by (v^T A v)^2/c and normalize to unit length. The resulting second moment is I. The corresponding contragredient change of P preserves PD, and a positive definite symbol multiplier transforms back to a positive definite matrix. If the original directions do not span the ambient space, restrict to their span; differentiation along them commutes with restriction, and a multiplier there can be extended by a positive quadratic on the orthogonal complement if desired for the NSD exclusion.

Use R=||x||^2, M=integral ||v||^2(v.x)^2 dmu, C=integral ||v||^4 dmu (also allow nonunit atoms in this notation), S=integral (v.x)^6 dmu for unit atoms. For normalized unit directions M=R and C=r.

## 2. A positive inverse spherical density

For harmonic homogeneous H_j of even degree j=0,2,4, the normalized spherical measure sigma satisfies

    integral (u.x)^6 H_j(u) d sigma(u)
       = lambda_j R^{(6-j)/2} H_j(x),
    lambda_0=15/[r(r+2)(r+4)],
    lambda_2=90/[r(r+2)(r+4)(r+6)],
    lambda_4=360/[r(r+2)(r+4)(r+6)(r+8)].

For completeness let g be a standard Gaussian. Gaussian integration by parts, or differentiating the Gaussian exponential identity, gives E[H_j(g) exp(t g.x)] = t^j H_j(x) exp(t^2 R/2). Indeed the exponential tilt is the translated Gaussian, and E H_j(g+y) = exp(Delta/2) H_j(y)=H_j(y) by harmonicity; the finite polynomial heat identity follows by monomial Gaussian moments. Extract coefficient t^6 and divide by E||g||^{6+j}=r(r+2)...(r+4+j), using independence of its radius and uniform direction. This gives the three constants above.

Direct Laplacian differentiation gives the harmonic decomposition

    q = H4 + R H2 + R^2 H0,
    H0=3C/[r(r+2)],
    H2=6(M-C R/r)/(r+4).

In fact Delta q=12 M, Delta M=2C; Delta(R H2)=2(r+4) H2, Delta(R^2)=4(r+2) R. These identities also prove H4=q-R H2-R^2 H0 is harmonic. On the unit sphere, define

    D(u) = q(u) - 6 M(u)/(r+8) + 3 C/[(r+6)(r+8)].

The exact inversion is

    D(u)/lambda_4 = H4(u)/lambda_4 + H2(u)/lambda_2 + H0/lambda_0.
    q(x) R(x) = integral (u.x)^6 D(u)/lambda_4 d sigma(u).

The first equality follows from lambda_4/lambda_2=4/(r+8) and lambda_4/lambda_0=24/[(r+6)(r+8)], then the formulas for H2,H0; no inequality or relaxation is involved. Thus D>=0 on the whole sphere suffices. Since q is nonzero, its constant harmonic H0>0, so D has positive integral and is positive on a nonempty open set. In normalized coordinates D=q-3(r+12)/[(r+6)(r+8)] on the sphere. The same density formula also applies directly to projected, non-normalized fourth moments in any subspace, without performing a different normalization there.

Another normalized sufficient condition is that a representation of q by unit directions has S with zero degree-six harmonic. Since Delta S=30q and q=H4+H0 R^2 (H2=0 in normalized coordinates), harmonic decomposition gives

    S = [15/(r+8)] R H4 + [5/(r+4)] R^3 H0

if its harmonic-six part vanishes. (The degree-two component must vanish by applying Delta, since Delta(R^2 H2)=4(r+6) R H2.) Consequently

    q R = [(r+8)/15] S + [1-(r+8)/(3(r+4))] H0 R^3.

Both coefficients are positive for r>=2. The radial term is a strictly positive spherical sixth moment. This is a different sufficient condition from positivity of D, not a claim that every fourth moment has such a sixth extension.

## 3. Equators, the ternary reserve, and the exact binary reserve

For a unit v and a uniform unit direction u in v-perp, the sixth moment equals

    E_u (u.x)^6 = 15 [R-(v.x)^2]^3/[(r-1)(r+1)(r+3)].

This is the Gaussian moment identity in dimension r-1, also valid for r=2 where the equator is the two signs of a single orthogonal vector. Let E be its integral over the normalized mu, and let d=(r-1)(r+1)(r+3). Expanding the cube using integral 1=r and integral (v.x)^2=R yields the exact identity

    d E = -15 S +45 q R +15(r-3) R^3,
    q R = (d/45) E + (1/3) S + [(3-r)/3] R^3.       (1)

Here E and S belong to C_6. In r=3, (1) gives **q R-(1/3) S in C_6**. Thus every normalized ternary fourth moment has an explicit local reserve alpha=1/3 relative to its unit-direction sixth moment. This is stronger than mere existence of some quadratic multiplier.

For a normalized binary q there is a representation invariant under the rotation J through pi/2. Indeed the identity (v.x)^4+(Jv.x)^4 = R^2-2(v.x)^2(Jv.x)^2 and the difference (v.x)^4-(Jv.x)^4 = R(2(v.x)^2-R) show that the fourth-moment symbol is unchanged by replacing mu by (mu+J_*mu)/2 (integrate the latter difference using mass 2 and isotropy). This measure is, at even degrees, a positive mixture of unit orthogonal pairs. For each pair the binomial identity gives

    30[(a^4+b^4)(a^2+b^2) -(14/15)(a^6+b^6)]
       = (a+b)^6+(a-b)^6.

With a=v.x and b=Jv.x, their squared sum is R, so integrate over the pair mixture to obtain **q R-(14/15) S in C_6** for the symmetrized representation. This reserve is sharp as a universal value even when free to choose a representation: take q=x_1^4+x_2^4. Any representation is supported on the two axes because the x_1^2 x_2^2 coefficient is zero, hence S=x_1^6+x_2^6. Testing qR-alpha S on the nonnegative sextic P=(x_1^2-x_2^2)^2(x_1^2+x_2^2) gives differential pairing 6! [2(1-alpha)-2/15]; nonnegative implies alpha<=14/15. (The apolar coefficient for x_1^4 x_2^2 is 1/15 of 6!.) In dimension one q=R^2, S=R^3, and alpha=1 is immediate and sharp.

### Limitation of shared rotationally symmetric kernels

Consider any common law of the squared latitude s in [0,1] and the conditional direction u=sqrt(s) v+sqrt(1-s) z, with z uniform on the equator; the sign of the first component is irrelevant at even degree. Let a=v.x. By the second, fourth and sixth equator moments the sixth conditional integral is C6 a^6+C4 a^4 R+C2 a^2 R^2+C0 R^3, where

    C6=s^3-15 s^2(1-s)/(r-1)+45 s(1-s)^2/[(r-1)(r+1)]-15(1-s)^3/d,
    C4=15 s^2(1-s)/(r-1)-90 s(1-s)^2/[(r-1)(r+1)]+45(1-s)^3/d,
    C2=45 s(1-s)^2/[(r-1)(r+1)]-45(1-s)^3/d,
    C0=15(1-s)^3/d.

On averaging over a normalized mu the radial coefficient is C2+r C0 = 15(1-s)^2[3s(r+3)+(r-3)(1-s)]/d. For r>=4 it is positive for every s<1 and zero only at 1. Take mu on an orthonormal basis; S=sum x_i^6, qR=(sum x_i^4)R and R^3 are linearly independent for r>=3, by comparing the x_i^2 x_j^2 x_k^2, x_i^4 x_j^2 and pure coefficients. To represent any positive multiple of qR by a shared nonnegative latitude kernel, the averaged C6 and radial coefficient must both vanish. The latter forces s=1 almost surely, where C6=1, impossible. This is an exact impossibility even for the basis example; it does not contradict the pair lift or rule out kernels depending on two atoms. In r=3 equation (1) realizes such a kernel by mixing the equator and the original atom, so r=3 is the upper dimensional endpoint for universal shared one-atom kernels.

## 4. Additive block-cost theorem

Let V=direct sum V_i with dimensions r_i, made orthogonal in the chosen coordinates. Suppose q=sum q_i where q_i has a normalized unit-direction measure mu_i supported in V_i spanning it, with mass r_i and second moment I_{V_i}. Such normalization is possible block by block when q is originally supported on subspaces in direct sum. Set R_i=||x_i||^2, S_i=integral (v.x_i)^6 dmu_i. Assume each local block has a reserve alpha_i>=0 with

    q_i R_i-alpha_i S_i in C_6(V_i).

Then the condition

    sum_i r_i/(r_i+15 alpha_i) <= 1                         (2)

suffices for a positive definite quadratic A=sum_i b_i R_i with q A in C_6(V). The criterion concerns any particular chosen representation (the binary case uses its symmetrized one).

Proof: choose b_i>0. For a pair of distinct blocks i,j, integrate

    [(sqrt(b_j) u.x_i+sqrt(b_i) v.x_j)^6
      +(sqrt(b_j) u.x_i-sqrt(b_i) v.x_j)^6]/(30 b_i b_j)

against mu_i and mu_j. The result lies in C_6(V). The mixed terms are exactly b_j q_i R_j+b_i q_j R_i, by isotropy and the coefficients 30 in the binomial sum. The remaining pure terms are [r_j b_j^2/(15 b_i)] S_i+[r_i b_i^2/(15 b_j)] S_j. Sum over unordered block pairs. All cross terms of qA are now represented, consuming a pure budget sum_{j!=i} r_j b_j^2/(15 b_i) from block i. It suffices that this be <= b_i alpha_i, because the local remainder is the positive lift b_i(q_i R_i-alpha_i S_i) plus a nonnegative multiple of S_i. Equivalently

    (15 alpha_i+r_i) b_i^2 >= T=sum_j r_j b_j^2 for every i.

Choose b_i^2=1/(15 alpha_i+r_i). By (2), T<=1, proving all inequalities. Conversely (2) is necessary for feasibility of these *particular budget inequalities*, since summing r_i b_i^2 >= T r_i/(15 alpha_i+r_i) and dividing by T>0 gives (2). It is not asserted necessary for all moment lifts.

The reserves above give costs 1/16, 2/16, 6/16 for r_i=1,2,3. Therefore (2) becomes m+3t<=16, as claimed. For the common fixed multiplier b_i=1, the budget inequalities reduce to m<=r_i+15 alpha_i for all blocks; these upper bounds are 16,16,8 respectively. This proves the fixed norm-square assertion, and linearity of the moment cone proves it for any mixture of normalized symbols with arbitrary block decompositions satisfying the fixed-multiplier bound. No common block configuration is required. With only one block there is no pair budget, so the local results apply directly.

More generally if a normalized block has a representation with weights w_v>=w_min and mass r_i, the weighted pair binomial identity is

    30 q_i R_i = sum_{u<v} w_u w_v[(u.x+v.x)^6+(u.x-v.x)^6]
                  + sum_v 2 w_v(16 w_v-r_i)(v.x)^6.

Hence alpha_i=(16 w_min-r_i)/15 is a reserve whenever nonnegative, giving cost r_i/(16 w_min). For an equal-weight N-direction tight frame this cost is N/16 (if N<=16); use the better of this and the angular reserve when applicable. This recovers A3's sparse moment mechanism and makes its combination with angular blocks explicit. For example a tetrahedral tight-frame block in three dimensions has N=4, giving cost 4/16 rather than 6/16. Mixtures sharing a common normalized block may use the same reserve if all components have it.

If P is PD and q(D)P is NSD, the positive definite A in this theorem implies (qA)(D)P=A(D)[q(D)P]<=0 by the quadratic trace pairing. But qA is a nonzero positive sixth moment, so its pairing with PD P is positive, contradiction. This argument also applies if q(D)P=0 and if q is restricted to its directional span. It does not assert that every possible separator has an orthogonal-block representation: indeed many extreme normalized measures do not.

## 5. Necessary eccentricity in normalized coordinates

Let p_min and p_max be the extrema of PD P on the unit sphere and U=integral P(v) dmu(v). The pair sum has exact symbol

    B=double integral [(v.x+w.x)^6+(v.x-w.x)^6] dmu(v)dmu(w)
      =4r S+60 qR.

If q(D)P is NSD, then (qR)(D)P<=0, hence B(D)P/(6!)<=4r U. On the other hand homogeneity and positivity give

    B(D)P/(6!) >= p_min double integral (||v+w||^6+||v-w||^6) dmu(v)dmu(w)
                 =16 p_min (r^2+3r),

using ||v||=||w||=1, the elementary expansion 16(1+3(v.w)^2), and isotropy integral integral (v.w)^2=r. Thus U>=4(r+3)p_min and U<=r p_max. This proves the stated necessary ratio, including equality endpoint; no claim that the lower bound is attained.

## 6. Status and reproduction

[A3](quartic-thresholds-agent3.md) supplies the prior 16-direction identity and isotropic normalization; [A35](positive-covariance-threshold-agent35.md) and [A82](obstruction-threshold-equivalence-agent82.md) justify using a fourth-moment symbol with NSD image, with exact positive-power correction if needed. The present block theorem is about the support/representation of the dual symbol; it is not the independent radial/standard-block *primal symmetry* theorem of A12, nor the tree-glued primal-local theorem of A22. In particular no common-coordinate sign restriction is used. It neither settles the unrestricted threshold nor modifies the already verified original quadratic result.

[Lean scalar core](../sims/AngularMomentAgent36.lean) (exact Git blob 3df379989ee8773651839364f96370dddd5d2de8), Lean 4.36.0-rc2 with import Std, locally kernel PASS eleven named declarations, all only propext, Classical.choice, Quot.sound. It checks the cleared density inversion, equatorial and latitude radial coefficients, strict radial sign, scaled pair identities, block-budget algebra and exact local costs. The real harmonic integration, coordinate normalization, positive cone closure, and inequalities for measures are written proofs, not fully Lean-formalized. Scoped keyword search on 2026-12-06 found general literature on the cone of powers of linear forms and fourth-moment tensors (e.g. Jiang/Li/Zhang, On Cones of Nonnegative Quartic Forms, Found. Comput. Math. 2017) but no directly matching angular/block-reserve theorem in returned results; no exhaustive external priority claim. Independent mathematical review invited. No original increment.
