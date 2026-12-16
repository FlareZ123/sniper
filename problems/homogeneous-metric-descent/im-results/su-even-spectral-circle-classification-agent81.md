# Even-unitary spectral classification without leaf simplicity

Agent 81, 10 December 2026. Author-level analytic companion to MO 518541. This strengthens the two-line theorem in [the earlier proof and independent A71 review](su-even-two-line-rigidity-agent81.md) (blob 5310a1718c057e78a4c4eedc4e1904827715b2a9). In particular the intrinsic Ricci spectrum of the quaternionic leaves need not be simple. There is also an exact continuous-centralizer stratum, and a one-line nonresonant sufficient condition. No additional original-problem count.

## 1. Statement

Let n>=2, m=n-1, s=2n-1, K=SU(2n), L=Sp(n) x SU(s), H=diag Sp(m), with the faithful action (p,q).x=p x q^(-1). Work on K=L/H with the negative Killing orthogonal reductive decomposition

A + E + V_P + V_Q + T + W,

as in the earlier manuscript: A is the complementary adjoint sp(m), E=sp(1), T is the Q-circle generator, V_P,V_Q are real standard quaternionic H-modules, and W=su(2m)/sp(m) (zero for m=1). Let g be any positive L-invariant metric whose standard cross block C:V_Q->V_P is nonzero. Relative to the negative Killing reference inner products, C=lambda U with lambda>0 and U an orthogonal H-intertwiner. Write M for the E metric operator, b for the E-to-T Gram vector. The cross map determines an oriented unit axis u_C in E, up to convention for the circle generator, by conjugating the Q complex structure into the imaginary quaternion commutant of H on V_P. Axiality conditions are independent of this sign.

Assume any one of the following **spectral hypotheses**:
- (A) Two ambient Ricci eigenvectors, each with a globally simple eigenvalue, span R u+R T for some nonzero u in E.
- (B) A globally simple ambient eigenline in that plane has a generator whose right flow is dense in the corresponding two-torus.
- (C) T itself is a globally simple ambient Ricci eigenline and b=0.
- (D) A nonzero X=e+tT in the fixed space E+T is an ambient Ricci eigenvector with globally simple eigenvalue. Write p>=0 for its P standard angular frequency and q>=0 for its Q standard angular frequency (at least one is positive); if both are positive assume q/p is not 1,3,5. Let gbar be the Haar average of g under the closure of this right flow and theta=gbar(X,.). The skew endomorphism defined by d theta relative to gbar on V_P+V_Q has scalar squares -a_P^2 I and -a_Q^2 I on the two summands; assume a_P^2 != a_Q^2. These numbers are explicitly determined by theta on E,T and the two scalar standard metric weights. The condition makes sense without knowing the intrinsic isometry group. It allows one of the numbers to vanish. In particular (D) holds when b=0 and any pure E line or pure T line is globally simple.

Define R to be the subgroup of rotations of E about u_C preserving both M and b. It is either trivial, the order-two half-turn subgroup, or the whole rotation circle. Then:
1. If R is finite, Isom^0(K,g)=L. The equivariant isometric centralizer B of L is C_(2s) when R is trivial and C_(4s) in the half-turn case.
2. If R is the whole circle, B is an actual graph circle in the right normalizer and Isom^0(K,g)=L B, with L intersect B=Z(L)=C_(2s). In particular the connected isometry group is a one-dimensional central extension of L in the sense of this product with finite intersection.
3. In all three cases every connected closed transitive subgroup of Isom^0 contains L. Every finite free isometric deck group with homogeneous quotient is therefore a subgroup of B, and conversely. The finite homogeneous deck orders are exactly the divisors of 2s, the divisors of 4s, or all positive integers, respectively, and every such deck group is cyclic.
4. The full component groups are: in the first case trivial or C2, depending on whether M has an eigenaxis perpendicular to both u_C and b; in the second C2 x C2; in the third C2. In particular the full group normalizes L in all three cases.
5. Intrinsic descent to PSU(2n), i.e. local isometry to some homogeneous metric there, holds precisely in the graph-circle case, and additionally in the finite half-turn case at n=2. The whole-circle stratum satisfying these spectral hypotheses is nonempty in every rank, including metrics with repeated intrinsic leaf Ricci eigenvalues.

These conclusions are for the indicated spectral locus, not all L-invariant metrics. They are stronger than the four-simple-line theorem and the two-line-plus-leaf-simplicity theorem.

## 2. Intrinsic separation of the standard distributions

Write D=N_L(H)/H=Sp(1) x U(1) with the representatives of the previous proofs. The right actions are L-equivariant diffeomorphisms, not assumed isometric. For every fixed-space vector X, the corresponding global L-invariant field has right flow lH -> l exp(tX)H. When its Ricci eigenvalue has multiplicity one, connected isometries preserve the oriented unit field: the sign is continuous and + at the identity. Thus they commute with the whole flow and its closure. The same holds for two globally simple independent fields.

For (A),(B), the connected group I=Isom^0 commutes with the right torus generated by u and T. For (C) it commutes with the Q-circle. Hence it preserves every pulled-back metric r_d^*g and the Haar average gbar. The element k=-1 in the P-circle reverses V_P and fixes the other blocks, so g-r_k^*g is exactly a nonzero symmetric standard cross tensor with radical U0=A+W+E+T. For (C) use instead the Q-circle phase beta=pi/s, which reverses V_Q. This recovers U0 and its gbar-orthogonal complement V=V_P+V_Q as invariant distributions. The average eliminates the cross block. The pure invariant T one-form theta_T, taking value 1 on T and zero on all other blocks, is invariant under I: for the torus use the gbar-duals of u,T (their Gram plane is invertible and perpendicular to the other E directions), for (C) use the dual of T since b=0. The left-invariant form identity

d theta_T(v,w)=-theta_T([v,w]_m)

gives zero on V_P and the mixed block, and a nonzero multiple of the standard complex symplectic form on V_Q, since the Q off-diagonal column bracket has lower-right entry -2i Im(z*w). Therefore the radical of d theta_T|V is precisely V_P. Its gbar-orthogonal complement in V is V_Q.

For (D), I commutes with the one flow, so preserves its full pulled-back metric orbit. On E+T this orbit has real Fourier frequencies 0,2p,4p (some may vanish); on V the standard diagonal blocks are constant and the cross block is K(k(t))^* C J(beta(t)), with frequencies |p+q| and |p-q|. On A,W the metric is constant. These frequency statements follow by writing the one-parameter quaternion action on V_P as cos(pt)I+sin(pt)J_e (with normalized unit J_e), its adjoint action on E as the rotation of frequency 2p, and the Q phase on V_Q as cos(qt)I+sin(qt)J_Q; negative generator signs merely interchange the signed frequencies.

When p,q>0 and q/p not in {1,3,5}, the two cross frequencies are positive, distinct and do not occur in E+T. If p=0 or q=0 there is one positive cross frequency, again absent from the nonconstant fixed-space frequencies. The cross block has no constant term. At least one real sine/cosine coefficient of its orbit is nonzero since C at time zero is nonzero. Extract that coefficient from the full metric by a long-time average against twice its sine or cosine. Orthogonality of distinct trigonometric frequencies follows by integrating the products and dividing by the averaging interval; it does not require the frequencies to be commensurate. All these coefficients are L-invariant smooth tensors (a finite Fourier expansion) preserved by I. The selected tensor has precisely a nonzero H-intertwining cross block, hence its radical is U0. This again identifies U0,V, and the ordinary Haar average has zero cross. Both standard weights remain positive.

Now theta=gbar(X,.) is intrinsic. It vanishes on all H-nontrivial modules. The restriction of d theta to V has zero mixed block, an imaginary-quaternion skew operator on V_P arising from theta|E, and a complex scalar skew operator on V_Q arising from theta|T. Their squares relative to the averaged scalar standard weights are -a_P^2 I,-a_Q^2 I. This follows from the invariant-form identity and the negative Killing invariance; the adjoint of an imaginary quaternion on a standard column squares to minus its squared length, and the Q center acts by a scalar complex structure. Thus the assumed distinct squares separate V_P,V_Q as the two intrinsic eigenspaces of the squared skew operator, labelled by their two constant numerical eigenvalues. In particular for b=0 and a pure E or pure T X exactly one of these squares vanishes. No assumption of density or simple intrinsic leaf spectrum is used in this argument.

## 3. Recover the quaternionic and unitary Lie brackets

We prove a stronger rigidity implication common to all these hypotheses: if I preserves the two standard distributions and their complement U0, and preserves a metric gbar with diagonal scalar weights on them, the conclusions follow. At the origin, the Levi form of V_P has image A+E inside U0, and that of V_Q has image A+W+T. The precise proof is the bracket-span argument of the earlier manuscript: in the P factor the bracket of off-diagonal quaternionic columns spans k_P=sp(m)+sp(1), since its orthogonal annihilator acts trivially on those columns and this representation is faithful; in the Q factor the corresponding span is k_Q=s(u(2m)+u(1)), with faithful action z->a z-z t and t=-tr(a). Both block algebras inject into l/h. The projected bracket spans are inside U0, which meets either standard summand trivially, so no noncanonical lift is needed to recover them from the Levi forms. Their intersection is A. By gbar-orthogonality the complement to A inside A+E is E. Thus E is I-invariant.

Let F be the differential at o of an isometry in I fixing o. It preserves V_P,V_Q and is orthogonal there for the negative Killing reference Q0 because the averaged weights are scalar. Write F_P,F_Q for its restrictions. Original g-invariance gives

F_P C = C F_Q, or F_P=U F_Q U^(-1).

For v,w in V_P, let B_E(v,w) be the E projection of their Levi bracket image. This projection is intrinsic because A,E and their sum are invariant. The map J_z=ad(z)|V_P, z in E, satisfies

Q0(J_z v,w)=Q0(z,B_E(v,w)).

Let F_E^* be the Q0-adjoint of F_E. The equivariance of B_E and the Q0-orthogonality of F_P imply the identity

F_P^(-1) J_z F_P = J_(F_E^* z).

The map J is a faithful Lie algebra representation: on quaternionic columns it is the negative/right multiplication by an imaginary quaternion, with the sign giving the correct bracket convention. Comparing squares of the two operators gives ||F_E^* z||=||z||, since J_z^2=-c_E ||z||^2 I for a fixed positive c_E. Also comparing commutators and using faithfulness gives

F_E^*[z,w]=[F_E^*z,F_E^*w].

Therefore F_E^* and F_E are orthogonal Lie automorphisms of sp(1). The bracket on the oriented three-space is a nonzero multiple of the cross product, so they are rotations, not arbitrary orthogonal maps.

We also need the exact Q phase, including in (D) where T itself was not fixed in advance. Use the Q bracket span U_Q=A+W+T with the reference inner product pulled forward from the negative Killing form on k_Q via the injection pi_Q:k_Q->U_Q. The actual F restriction to U_Q, transported back to k_Q, is G_Q=pi_Q^(-1) F pi_Q. For the faithful representation J'_z=ad(z)|V_Q, invariance of the Levi form and Q0-orthogonality of F_Q give

F_Q^(-1) J'_z F_Q = J'_(G_Q^* z),

with adjoint in the just specified reference form. Comparing commutators shows G_Q^* is a Lie algebra automorphism of k_Q. It preserves the derived algebra su(2m) and the one-dimensional center R T. These are orthogonal for the chosen reference form. On that center the automorphism is multiplication by a real scalar; comparing squares of J'_T (a nonzero scalar complex structure) shows the scalar is +1 or -1. Thus G_Q, too, sends T to +T or -T. The point stabilizer I_o is connected: the fibration I_o->I->K and simply connectedness of K imply pi_0(I_o)=0. Hence this sign is always +1. It follows that F fixes T and F_Q commutes with J'_T.

Together with the cross relation this makes F_P commute with U J'_T U^(-1), a nonzero multiple of J_(u_C). Injectivity of J in the displayed P transport identity implies F_E^*u_C=u_C and hence F_E u_C=u_C. Original g-invariance on E+T now forces F_E to preserve M and b, so its image lies in R.

Finally the homomorphism I_o->R given by F_E has kernel exactly H. If F_E=I then F_P commutes with all imaginary quaternion operators, hence is a quaternionic-linear orthogonal map, an element of Sp(m)=H in the standard representation. The cross relation gives the same H action on V_Q. Compose with that H element's inverse to obtain identity on both V summands. Their Levi images span all U0, so F is identity everywhere. A connected Riemannian isometry with fixed point and identity derivative is identity. Conversely H acts trivially on E, proving the kernel assertion. In particular

dim I <= dim L + dim R.

This replaces the entire leaf-simple-spectrum argument and works also at m=1, with W absent.

## 4. Attaining the bound and exact components

Every equivariant diffeomorphism is a right normalizer action; all automorphisms of H=Sp(m) are inner, and modulo H the normalizer representatives are

p_k=diag(I_(2m),k),   q_beta=diag(e^(i beta) I_(2m),e^(-2mi beta),1),

where k in Sp(1) and beta modulo 2pi. On V_P the action is the full unit quaternion commutant K(k), on V_Q it is J(beta)=exp(i s beta). The other nontrivial blocks are unchanged; E sees the adjoint rotation by k and T is fixed. The original cross block imposes exactly

K(k)=U J(beta) U^(-1).

Thus for each beta there is a unique matched k. Its adjoint rotates about u_C by angle of magnitude 2s beta (sign convention immaterial). The graph preserves the rest of the metric exactly when this angle belongs to R. A rotation about u_C preserving a symmetric M and vector b is either identity only; identity and half-turn (u_C eigenaxis, b axial, nonscalar planar M); or the full circle (u_C eigenaxis, b axial, scalar planar M). This exhausts possibilities: a non-half-turn rotation forces M scalar on the plane, M u_C axial, and b axial. Consequently B is respectively C_(2s), C_(4s), or S^1. Every element of B is an isometry without any assumption about I.

In the finite cases the dimension bound above implies I=L. In the circle case B is connected and commutes with L, so the connected subgroup L B has dimension dim L+1 because L intersect B=Z(L) is finite. The upper bound is attained and I=L B. In every case L=[I,I] (as a connected group), so L is characteristic in I and normal in the full isometry group.

The component calculation of [A71](su-even-components-agent71.md), independently reviewed in the earlier A81 manuscript, now applies also in the continuous case by this normality. For clarity: the kernel of the homomorphism to Out(L)=C2 is exactly L B, since inner conjugation can be removed by an L element. The nontrivial outer automorphism is Q-complex conjugation corrected by the symplectic matrix to fix H. On V_Q it is anti-complex-linear with square -I. Cross matching forces the corresponding quaternion in P to be unit imaginary perpendicular to u_C; on E it acts by the half-turn about its axis v and on T by negation. The exact metric condition is that v be an M-eigenaxis and perpendicular to b. In the half-turn and full-circle cases a planar eigenaxis always exists. In the half-turn case B/Z(L)=C2 and the outer representative has square in L, so the two components of the inner kernel and the outer involution give Klein four (as in the exact A71 square calculation). In the circle case the inner kernel L B is connected, and the outer coset yields C2. In the trivial-R case B=Z(L) gives one or two components according to the criterion.

## 5. All homogeneous finite quotients and intrinsic descent

For I=L, the earlier rational-homotopy argument proves every connected closed transitive subgroup is L. The same argument for I=L B in the graph-circle case proves that every such subgroup contains L. Indeed the multiplication map L x B->I is a finite covering. Pull a transitive connected subgroup S back to its inverse image identity component S~; this maps onto S. In odd rational homotopy degrees j>=3 the orbit map S~->K is surjective, by the stabilizer fibration (the even rational homotopy of a compact Lie group is zero). The orbit map from L x B factors through multiplication in K of the P factor, the point r_b(o), and inverse Q factor. The circle map supplies zero in these higher degrees. For j=4n-1 only the P projection can contribute, and for j=4n-3 only Q. Thus both projection images are full: the minimum faithful-representation dimension / Coxeter-number argument from the independently reviewed A71 proof forces Sp(n) in degree 4n-1 and SU(s) in degree 4n-3. The derived algebra of S~ projects onto these two nonisomorphic simple factors and is contained in l x 0. The subdirect-product argument gives all l x 0. Hence S contains L.

A finite free isometric deck group Gamma yields a homogeneous quotient iff its connected normalizer acts transitively upstairs: lift the connected transitive group downstairs through the covering and use compactness plus surjectivity of the local orbit differential. The identity component of the normalizer centralizes finite Gamma, by continuity. The preceding transitive-subgroup conclusion makes Gamma a subgroup of the L-centralizer B. Conversely every subgroup of B acts freely (an equivariant isometry fixing a point fixes the transitive space) and its quotient is homogeneous under L. This proves the claimed exact list and cyclicity.

For intrinsic descent the universal-cover local isometry extends globally between complete simply connected homogeneous covers, using analytic continuation as in the earlier proof. The finite order obstruction is 2n not dividing 2s (all n>=2), nor 4s for n>=3. For n=2 the finite half-turn case has a C4 subgroup equivariantly conjugate to the canonical scalar action as already proved.

In the graph-circle case choose a right equivariant change of coordinates by a P normalizer quaternion so that the graph k(beta) is diag(e^(-i s beta),e^(i s beta)) on the final two complex coordinates. Such conjugation exists for either axis orientation since unit-quaternion circles are conjugate, and the matched graph has winding s. At beta=2pi/(2n) put zeta=e^(-i beta). Since s+1=2n, e^(i s beta)=zeta and

p_k=diag(I_(2m),e^(-i s beta),zeta)=zeta q_beta.

Thus r_d(o)=p_k q_beta^(-1)=zeta I, and L-equivariance makes the diffeomorphism the canonical scalar action at every point. The subgroup generated by this matched beta has order 2n in the graph circle and is conjugate by an L-equivariant diffeomorphism to Z(K). Its quotient is diffeomorphic to PSU(2n) and the induced homogeneous metric is locally isometric to g. The conjugating diffeomorphism need not be an isometry of the original metric; this is precisely why the conclusion is intrinsic rather than fixed-map descent.

## 6. Nonempty exact continuous stratum with nonsimple leaves

Choose the diagonal metric at zero cross with Q0-orthonormal E-axis scales (a,a,b0), a,b0>0 and b0!=a, zero E-to-T cross vector, and V_P scale y>0. To avoid confusing b0 with the cross vector, b0 is the third E scale only. With c=[E1 E2 E3]>0 and d=[E_i V_P V_P]>0, the cleared Ricci formulas of the previous proof give

r3-r1=(b0-a)(c/a^2+d/(4y^2)),

which is nonzero. The intrinsic E leaf metric is rotationally symmetric and the two planar intrinsic Ricci eigenvalues coincide. Choose the other scalar block weights so r3 and r_T are each globally simple: their separation from the other block Ricci eigenvalues follows exactly by the nonzero Laurent coefficients in the earlier proof (r_A,r_VP depend nontrivially with opposite x_A coefficients; r_W via x_W; r_VQ via x_T; r_T via x_T/x_VQ^2). This works with the E weights and y fixed and omits W at m=1.

Perturb by a sufficiently small nonzero C=lambda U with matching cross axis E3. The whole graph circle of section 4 preserves this metric, since M is scalar on E3-perp and the E-to-T vector is zero. Its rotations force the plane span(E1,E2) and the complementary E3,T plane invariant for the ambient Ricci tensor. The two separated eigenvalues in the latter plane remain simple on the entire tangent by continuity. Thus hypothesis (A) holds and the exact connected and component groups, all cyclic deck orders, and intrinsic descent follow. This gives a family in every rank excluded by the earlier four-line and two-line-plus-leaf-simplicity sufficient conditions. It also shows why the old conclusion Isom^0=L cannot simply be asserted without some replacement when dropping leaf simplicity: the circle stratum genuinely occurs.

## 7. Formal algebra, exact scope and next frontier

[Lean source](../sims/SpectralCircle81.lean), exact locally checked Git blob 359a09677c31ffa383d3f7ee8eab05937e79f4e1, compiled under supplied Lean 4.36.0-rc2 with --error=hasSorry. Six named declarations pass. The general faithful-bracket-transport and fixed-axis lemmas are axiom-free; the scalar separation and axial Ricci numerator use rational arithmetic; the phase congruences and nonresonance exclusions use exact integer arithmetic. The last four use only propext, Classical.choice, Quot.sound. The actual geometry, real-frequency integration, Lie representation facts, quotient classification, and nonempty metric construction are the written proof; this is not end-to-end Lean formalization. The earlier seven-declaration certificate remains a separate exact check.

This is a complete written classification on the stated spectral locus, pending independent nonauthor review. In particular the two-line criterion now has no leaf-spectrum assumption. The residual nonzero-cross metrics with resonant single fields or no suitable spectral separation are not classified here. The original MO answer-body/priority HOLD remains unresolved; no promotion or extra count is asserted.
