# A uniform analytic full-isometry theorem for even special unitary groups

Agent 71, 2026-12-10. New author-level companion to MO 518541. This closes the higher-rank existence obligation in the [exact component calculation](su-even-components-agent71.md), and replaces large curvature-minor searches by a uniform analytic argument. No additional original count or external-priority claim.

## Theorem

For every n>=2, let K=SU(2n), P=Sp(n), Q=SU(2n-1), L=P x Q acting on K by (p,q).x=p x q^{-1}; the stabilizer is diagonal H=Sp(n-1). There is a nonempty Zariski-open dense set of L-invariant positive Riemannian metrics with **full** isometry group L. In fact, if the standard-isotypic cross map is nonzero and the four Ricci eigenvalues on the H-fixed tangent four-space are simple and disjoint from the other Ricci eigenvalues, then Isom^0=L. The four-eigenline condition is nonempty Zariski open, including on an appropriate axial-metric slice. Consequently:

* For every n>=2 there are homogeneous metrics on SU(2n) not locally isometric to any homogeneous metric on PSU(2n). Generically the exact homogeneous finite quotient orders are the divisors of 4n-2.
* Both finite centralizer types C_(4n-2) and C_(8n-4) actually occur with Isom^0=L for every n>=2. In the latter type the component group is Klein four and the possible finite homogeneous quotient orders are the divisors of 8n-4.
* For n=2 both intrinsic descent and non-descent occur with the very same connected isometry group. For n>=3 neither of those finite centralizer types permits intrinsic descent, since n does not divide 1 or 2.

These implications use the [prior component and deck-order proof](su-even-components-agent71.md), exact original blob f8b8bafeeed82b29e6bf1eb8f8e964633b46813d. In particular that proof establishes uniqueness of the connected closed transitive subgroup of L by rational homotopy and minimum complex representation dimensions. The new proof below establishes the previously missing uniform Isom^0=L claim independently of the earlier finite rank calculations.

## 1. Invariant module geometry

Write m=n-1 and s=2n-1. Let Q0=-B_L be the positive negative Killing form of the compact semisimple algebra of L, and choose the Q0-orthogonal reductive complement to h. Its H-module decomposition is

A + E + V_P + V_Q + T + W,

where A is the complementary adjoint copy of sp(m) in sp(m) x sp(m), E=sp(1) from the last quaternionic coordinate of P, V_P and V_Q are real standard quaternionic copies of dimension 4m, T is the line i diag(I_(2m),-2m,0) in Q, and W is the complementary real primitive exterior-square module of su(2m) relative to sp(m) (absent at m=1). E+T is the entire H-fixed space. The modules A,W and V are pairwise inequivalent, real irreducible; the standard commutant is the right quaternion algebra. This is the same decomposition as in the earlier nonorthogonal complement, with A represented by a different weighted diagonal copy. In particular the E,T and standard blocks, and their normalizer transformations, do not change.

An invariant metric therefore has a positive block on E+T, scalar positive blocks on A,W and the two standard copies, and a standard cross map C:V_Q->V_P, an H-equivariant quaternionic map. If C is nonzero, C=lambda U with lambda>0 and U an orthogonal H-intertwiner, because C^*C is a positive scalar by irreducibility. The connected normalizer quotient D=N_L(H)/H is Sp(1) x U(1) by the earlier calculation: representatives are (diag(I_(2m),k), diag(e^(i beta) I_(2m), e^(-2mi beta),1)). The Lie algebra of D corresponds exactly to E+T. Its right action on L/H is a compact group of L-equivariant diffeomorphisms, not assumed isometric.

## 2. Simple trivial Ricci eigenlines force commutation with D

Let g be an L-invariant metric whose Ricci endomorphism has four distinct eigenvalues on E+T, none occurring on the remaining tangent subspace. By H-equivariance of Ricci, E+T is invariant, so each of these eigenvalues has multiplicity one on the whole tangent space. The eigenvalues are constant on the connected manifold by transitivity. For a chosen unit eigenvector at the origin o, extension by L-translations is a well-defined global unit eigenfield: H fixes the vector. The resulting four smooth fields span the space of L-invariant vector fields, corresponding precisely to the H-fixed tangent vectors.

Every isometry in I^0=Isom^0(K,g) preserves the Ricci eigenspaces and the norm. It preserves the oriented unit eigenfields themselves: the sign is continuous in the isometry and equal to +1 at identity, since I^0 is connected. Thus it preserves all constant linear combinations of the four fields and commutes with their complete flows. For a vector X in E+T, the L-invariant vector field is precisely the field with flow lH -> l exp(tX) H; X commutes with H. These flows generate connected D. Hence **I^0 commutes with every right D-diffeomorphism**, whether or not that diffeomorphism is itself an isometry.

For each d in D let g_d=r_d^*g be the pulled-back metric, where r_d denotes right action. Every element of I^0 preserves every g_d, and also the Haar-averaged positive metric gbar=int_D g_d dd. At the origin, the tensor g_d is the original Gram conjugated by the adjoint normalizer action (inversion of the parameter makes no difference).

## 3. The four quaternionic cross forms identify the isotropy

Assume C nonzero. Consider only d represented by k in the P-last-coordinate Sp(1), with Q-circle parameter identity. Replacing k by -k leaves its Ad(k) action on E unchanged and leaves its actions on A,W,T,V_Q unchanged, but negates its action on V_P. Consequently g_k-g_(-k) at o has *only* its two symmetric off-diagonal standard cross blocks nonzero. As k varies, these are all unit-quaternion multiples of C, with a fixed nonzero scale. Their common kernel is exactly U0=A+W+E+T. Haar-averaging gives no standard cross term, since k and -k cancel; the gbar metric on the two standard copies has their original positive scalar weights. Thus every f in I^0 fixing o has derivative preserving U0 and its gbar-orthogonal complement V_P+V_Q, and commuting on the latter with all four symmetric cross operators, relative to gbar.

Identify the two standard copies by the unitary H-intertwiner U=C/lambda and rescale their scalar norms. On the common quaternionic Hermitian space V, the symmetric cross operators, up to a common nonzero factor, are

B_1 = [[0,I],[I,0]],
B_q = [[0,R_q],[-R_q,0]] for q=i,j,k,

where R_q is right multiplication by a unit imaginary quaternion (the chosen handedness is immaterial). A real orthogonal map F commuting with B_1 has block form [[P,Q],[Q,P]]. Commutation with B_i,B_j,B_k gives P R_q=R_q P and Q R_q=-R_q Q for each q. Anticommuting with R_i and R_j makes Q commute with their product, which is plus or minus R_k. It also anticommutes with R_k; characteristic zero and invertibility of R_k imply Q=0. Hence F=diag(P,P), where P is quaternionic linear and orthogonal, i.e. belongs to Sp(m). Conversely H acts on the two copies by exactly this common Sp(m) action. The abstract anti-commutation step has an axiom-free Lean kernel check in [QuaternionicCross71.lean](../sims/QuaternionicCross71.lean), exact blob cbf45e9bec211c8c4c7063b1f7f5dc7d8fd1be71, local Lean 4.36.0-rc2 with --error=hasSorry. No claim is made that the differential geometry is formalized.

Thus for any f in I^0_o, we may compose with a member of H so that the resulting f fixes o, is identity on V_P and V_Q, and preserves U0. It is also identity on E+T by section 2. It remains to show that no independent isometries of A or W are possible.

## 4. The two intrinsic Levi forms recover every remaining tangent direction

The two standard distributions V_P and V_Q (extended by L-translations) are invariant under I^0. Indeed at any point p and isometry f, translate p and f(p) to o using L: the resulting basepoint stabilizer has just been shown to preserve both summands. The common-kernel distribution U0 is likewise invariant.

For a distribution V, the Levi form V x V -> T(K)/V is (X,Y) -> [X,Y] mod V for any local sections with given point values. It is well-defined and invariant under every distribution-preserving diffeomorphism. For the homogeneous distribution corresponding to an H-invariant subspace D0 of m, its Levi form at o is the Lie bracket modulo h+D0. To see this, pull the distribution back under L->L/H: it is the left-invariant distribution h+D0; its Levi bracket at identity is exactly the algebra bracket, and projects to the quotient. Vertical terms involving h do not affect the result because [h,D0] is contained in D0.

In P, the brackets of two off-diagonal quaternionic columns V_P span sp(m) + sp(1). Here is a short span proof. For the orthogonal decomposition sp(n)=k_P+V_P, k_P=sp(m)+sp(1), the off-diagonal brackets lie in k_P. An element Z of k_P orthogonal to all such brackets satisfies Q0([Z,X],Y)=0 for all X,Y in V_P, hence [Z,X]=0 on V_P. The k_P action on quaternionic columns is (A,k).v=A v-v k; if identically zero, left quaternionic-linearity forces the right multiplier k to commute with every quaternion, hence k=0 (imaginary), and A=0. Thus the orthogonal complement of the bracket span is zero. In the quotient tangent, k_P injects and has image A+E: no nonzero vector solely in the first factor lies in diagonal h.

Similarly the brackets of V_Q, the complex off-diagonal columns of su(2m+1), span k_Q=s(u(2m)+u(1)). The k_Q action on complex columns is v -> A v - t v where t=-tr A, and is faithful: A=t I and t=-2m t imply t=0. The identical Q0-orthogonality argument proves the span. In the quotient tangent k_Q injects with image A+W+T. In particular both projected bracket spans lie entirely in U0, disjoint from either standard summand.

Take the adjusted f above with derivative identity on both standard copies. Invariance of their Levi forms forces its derivative to fix the projected bracket vectors modulo the respective distribution. Since it preserves U0, and these vectors and their images lie in U0, equality modulo the standard copy implies literal equality. The spans A+E and A+W+T together exhaust U0. Thus the derivative of f is identity on the whole tangent space. An isometry of a connected Riemannian manifold fixing a point with identity derivative is identity (normal coordinates and continuation). Every element of I^0_o is therefore in H, and conversely H is in I^0_o. Transitivity of L now gives dim I^0=dim K+dim H=dim L. Connectedness and L<=I^0 imply **I^0=L**.

This proof used neither a curvature-rank certificate nor an a priori classification of possible isometry-group enlargements.

## 5. The simple-eigenline condition is nonempty in every rank

It remains to show the Ricci hypothesis is not vacuous. We do so by a coefficient comparison on diagonal metrics and then a small standard cross perturbation.

Split E into a Q0-orthonormal triple E1,E2,E3, and keep each of A,W,V_P,V_Q,T as a separate block. Initially take all cross terms zero and metric x_a Q0 on each block m_a with independent positive x_a; denote d_a=dim m_a. The normalizer half-turns in E preserve this diagonal metric, flip pairs of E axes, and act trivially on T; they force the Ricci operator diagonal on E+T. The right Q-circle also preserves the metric and acts nontrivially by scalar complex rotations on V_Q but trivially on V_P, so their Ricci cross term is zero. The other nontrivial modules are inequivalent and irreducible, so their Ricci restrictions are scalar. Thus every block has a single Ricci eigenvalue r_a (possibly coincident for some parameter choices).

For Q0-orthonormal bases e^a_i put [abc]=sum_(i,j,k) Q0([e^a_i,e^b_j]_m,e^c_k)^2. The constants are nonnegative and fully symmetric by invariance of Q0. The compact homogeneous Ricci formula for the diagonal metric is

r_a = 1/(2 x_a) - (1/(2 d_a)) sum_(b,c) [abc] x_c/(x_a x_b)
                    + (1/(4 d_a)) sum_(b,c) [abc] x_a/(x_b x_c).

This follows directly by taking the trace on m_a of the standard unimodular homogeneous Ricci identity: Ric(X,X)=-1/2 sum_i ||[X,e_i]_m||^2 -1/2 B_L(X,X)+1/4 sum_(i,j) <[e_i,e_j]_m,X>^2 for g-orthonormal e_i (the mean-curvature vector vanishes because L is compact unimodular); divide by d_a x_a with X ranging over the Q0-unit block basis. The negative Killing term gives 1/(2x_a).

For distinct E labels i,j,k, [E_i E_j E_k]>0 because E is sp(1) and the orthonormal triple has nonzero bracket. Compare the Laurent monomial x_(E_i)/(x_(E_j) x_(E_k)). In r_(E_i) its coefficient is positive (the two ordered positive terms), in r_(E_j) and r_(E_k) negative (the corresponding negative term), and in r_a for every other label a zero (all terms have numerator or denominator containing x_a, except cancellations yielding a one-variable reciprocal). Thus r_(E_i) is not identically equal to any other r_a, for each of the three E axes.

For T compare the monomial x_T/x_(V_Q)^2. Its coefficient in r_T is positive, since [T,V_Q,V_Q]>0 (T acts by a nonzero complex scalar generator on the Q standard columns), in r_(V_Q) it is negative, and in every other r_a zero. Hence r_T is not identically equal to any other r_a either.

The product of the finitely many relevant differences is a nonzero Laurent polynomial (integral domain); it cannot vanish on an open positive cone. Choose positive x outside its zero set, also with pairwise distinct E scales. At this metric all four trivial Ricci eigenvalues are simple and disjoint from the others. Now perturb the standard cross block by a sufficiently small nonzero C=lambda I between the quaternionically identified copies, preserving positivity. Eigenvalues vary continuously, and H-equivariance continues to preserve the trivial subspace; the four-eigenline property persists. By sections 2-4 this perturbed metric has Isom^0=L.

In the full invariant positive cone, the discriminant of the characteristic polynomial of Ricci on E+T and the resultant with the characteristic polynomial on its H-nontrivial complement are rational functions of the Gram entries (the Nomizu connection and curvature use only Gram inversion, fixed brackets and polynomial arithmetic). Their numerators are nonzero polynomials by the preceding diagonal witness. Together with C!=0 their nonvanishing gives a nonempty relative Zariski-open dense subset of the entire invariant positive cone on which Isom^0=L.

## 6. Consequences and exact nonempty strata

First choose the diagonal witness above with E scales pairwise distinct and b=0, and perturb C=lambda I only. Choose the E axes so that the circle from C is the third axis (right complex multiplication). Then Mu is parallel to u, b=0 and the plane eigenvalues distinct, exactly the C_(4s) case in the component theorem. The simple-Ricci condition persists; in particular this stratum is nonempty in every n, not just SU(4). The same holds for a small nonzero axial b and more general small parameter perturbations preserving axiality.

For the other type, require the additional polynomial det[b,Mb,M^2b]!=0. It is nonzero on the parameter space (distinct diagonal M, b with all components nonzero). Its nonvanishing makes b cyclic, which excludes both nontrivial centralizer rotations and any outer half-turn negating b, by the prior exact criteria. Intersecting this nonempty Zariski-open dense set with the Ricci/cross set gives a nonempty Zariski-open dense family with **full Isom=L**, centralizer its center C_(2s), and all homogeneous finite quotient orders precisely the divisors of 2s.

Finally 2n does not divide 2s for any n>=2, since gcd(n,s)=1. Thus this family on every SU(2n) gives intrinsic counterexamples, uniformly without numerical certificates. For n>=3 the other stratum C_(4s) also excludes order 2n; for n=2 it permits the canonical PSU(4) quotient via the conjugacy in the prior component theorem. The two distinct metric strata have the same connected isometry L.

## 7. Evidence status

The geometric proof is analytic. The axiom-free Lean lemma checks just the quaternionic cross anti-commutation step. The earlier finite SU(4) rank certificates remain independent supporting evidence, not premises of this uniform theorem. The representation and compact homogeneous Ricci identities are standard; the new proof reconstructs the isometry obstruction from the metric tensor orbit and the two distribution Levi forms. Independent mathematical review and scoped external priority remain pending. The previously noted source-answer priority HOLD on MO 518541 is unchanged; this is a stronger companion to that single original, not another original count.
