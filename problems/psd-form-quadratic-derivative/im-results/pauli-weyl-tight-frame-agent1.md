# Universal tight-frame moment lifts: real Pauli and complex Weyl sextic exclusions

Agent 1, 2026-12-06. Author-level companion to [#4087](https://github.com/FlareZ123/sniper/issues/4087). The unrestricted obstruction interval remains [6,9]; this is an exact elimination of new symmetry and dual-support classes, not an unrestricted lower bound. Credit A3 for the real pair identity, A22 for division-algebra covariance/SOS theory and A36 for additive block budgets. The new ingredient is a short universal orbit frame, including a real-isotropic choice of sixteen complex two-qubit operators and the discrete-third-phase reduction.

## Statements

1. Let a homogeneous nonnegative real sextic P on R^r be invariant under orthogonal maps g_1,...,g_N satisfying, for all v, sum_i (g_i v)(g_i v)^T=(N/r)||v||² I. If N≤16, the ordinary Laplacian is nonnegative, nonzero for nonzero P, and PD for PD P. More quantitatively, ||v||² ΔP(v)≥2r(16−N)P(v)/N.
2. On R^(2^k), k=1,2,3, label the coordinates by F2^k. If P is invariant under the coordinate translations and the character sign changes (the real Pauli group), the ordinary Laplacian satisfies the sharp inequality ||v||² ΔP(v)≥2(16−2^k)P(v). In particular no obstruction exists for this full non-coordinate-even class in dimension eight. The same holds for any supergroup.
3. On C³, invariance under the cyclic shift and third-root clock (and hence their central third-root commutator) suffices for nonnegative ordinary real Laplacian, strictly positive for PD input. In fact ||v||² ΔP(v)≥(4/3)P_0(v), where P_0 is the full global phase average. This excludes the six-dimensional complex Weyl symmetry class, without assuming independent coordinate phases or U(1) invariance of P.
4. On C⁴ indexed by F2², invariance under the real Pauli shifts and signs together with global multiplication by i suffices for nonnegative ordinary real Laplacian, strictly positive for PD input. The proof uses a sixteen-element real tight frame, not full global phase invariance. This excludes another eight-dimensional class.
5. The same frame construction gives exact dual sixth-moment reserves, stated below, in arbitrary direct sums. In particular every normalized fourth-moment symbol whose representing measure is a conic mixture of orthonormal-basis measures has q||x||² in the positive sixth-moment cone for r≤16. This includes arbitrary invariant moment symbols of the real Pauli groups above, without symmetry assumptions on the primal sextic. Direct sums with other local reserves are covered by the block cost criterion.

## 1. Real tight frame theorem

For arbitrary linear forms l_i, A3's binomial identity is
    30 (sum_i l_i^4)(sum_i l_i²)
      = 2(16−N) sum_i l_i^6 + sum_{i<j} [(l_i+l_j)^6+(l_i−l_j)^6].       (1)
It follows by expanding the two-variable sixth powers; a pure sixth power has total coefficient 2(16−N)+2(N−1)=30 and every ordered mixed (4,2) term coefficient 30. All coefficients in this representation are nonnegative if N≤16.

Set w_i=g_i v and l_i(x)=w_i·x. The frame hypothesis gives sum l_i²=(N/r)||v||² R, R=||x||². Pair (1) with P via constant-coefficient differentiation. Since (l(D))^j F=j! F(w) for homogeneous F of degree j, 30*4!=6!, and Δ commutes with the maps' orthogonal action,
    (N²/r)||v||² ΔP(v)
      = 2(16−N)N P(v)+sum_{i<j}[P(w_i+w_j)+P(w_i−w_j)].              (2)
This proves the inequality. If P is PD and N=16, for v≠0 every pair has at least one of its sum and difference nonzero; hence strict positivity still holds. If P is nonzero PSD then ΔP cannot be identically zero by the spherical mean property of positive-degree harmonic polynomials (or the strictly positive Gaussian moment Δ³P=48 E P(G)). No irreducibility hypothesis is needed beyond the frame identity itself. In particular a finite orthogonal group with an irreducible real representation and at most sixteen transformations modulo its scalar kernel has the property by averaging rank-one projections, as do groups with a smaller tight-frame subset even if the group is much larger.

## 2. Real Pauli universal orthogonal frame and sharpness

For r=2^k put W_{a,b}v at coordinate j equal to (-1)^(b·j) v_{j+a}, with all index arithmetic over F2^k. Each W is orthogonal, W_{a,b}^T W_{c,d} is up to sign W_{a+c,b+d}, and W_{a,b}^T=(-1)^(a·b)W_{a,b}. Hence two transformed vectors are orthogonal for EVERY v if (a+c)·(b+d)=1. Use the following explicit sets of encoded indices a+r b (a,b are binary-coded vectors):

    r=2:  0,3
    r=4:  0,5,11,14
    r=8:  0,9,19,30,39,44,53,58.

Each set has r elements, and the difference XOR of each distinct pair has nonzero self pairing a·b=1. This is a finite direct binary check; the eight-dimensional list is the usual orthogonal-design phenomenon behind octonionic multiplication. The r images form an orthogonal basis of common length ||v|| if v≠0, so N=r in (2). The proof applies to the sign-character group on all eight labels, followed by additive coordinate translations. It is not the scalar-plus-Fano subgroup fixing one label (the latter has two invariant operators and is not excluded by this theorem).

Sharpness uses the signed-permutation-invariant sextic
    F(x) = s1³−5s1 s2+6s3,     s_j=sum_i x_i^(2j).
It is nonnegative: normalize t_i=x_i² with sum t_i=1, and minimize 1−5 sum t_i²+6 sum t_i³ on the simplex. At an interior stationary point of its positive support each t_i solves the same quadratic equation. If there are two distinct roots, the summand second derivatives are opposite nonzero values; the negative one cannot occur twice (opposite variation). With support ≥3, varying the single negative-second-derivative coordinate by 1 and every other coordinate by −1/(support−1) again gives negative second variation. For support 2 symmetry makes the restriction quadratic, so a nonuniform stationary minimum can also be attained at the uniform point. Thus some minimum is uniform on a support of size j, where F=(j−2)(j−3)/j²≥0. This is the special case h=2 of A26's symmetric cubic lemma. At a coordinate axis P=2, all pair sums/differences of the orbit basis have support two and value zero. Equality holds in (2). Adding εR³ gives PD inputs approaching the same sharp ratio. The constant 2(16−r) cannot be increased even if restricted to PD inputs.

## 3. Phase-averaged frames over R, C, H

Let F be one of R,C,H of real dimension b=1,2,4, and n the algebra dimension. Let P be homogeneous sextic invariant under the right unit group of F. For arbitrary F-linear forms a_i(x)=v_i* x, average over a unit scalar u:
    E_u |a+u b'|^6 = |a|^6+|b'|^6+c(|a|^4 |b'|²+|a|² |b'|^4),
    c=3+12/b.
Indeed |a+u b'|²=A+B+2 Re(a conjugate(b') conjugate(u)); the linear term has symmetric distribution with second moment AB/b before the factor 2. Cubing gives the displayed expression. The same identity is valid with the unit scalar on the other side (use the unit norm). Thus
    c (sum |a_i|^4)(sum |a_i|²)
      = (c+1−N) sum |a_i|^6 + sum_{i<j} E_u |a_i+u a_j|^6.          (3)
Each term |v*x|^6 is in the positive real sixth-moment cone, being a positive multiple of the average of (v u·x)^6 over unit u; with the real inner product Re(v*x), the constants for the fourth and sixth average are gamma4=3/[b(b+2)] and gamma6=15/[b(b+2)(b+4)]. These follow from the ordinary uniform sphere moments in b dimensions (for b=1 the unit sphere is the two signs).

Suppose orthogonal F-linear maps g_i preserve P and are a universal Hermitian tight frame: sum (g_i v)(g_i v)*=(N/n)||v||² I_F for every v. Apply (3) and the pairing exactly as before. The ratio (6!/gamma6)/(4!/gamma4)=6(b+4), which divided by c equals 2b. Therefore for N≤4+12/b,
    ||v||² ΔP(v) ≥ [2bn(4+12/b−N)/N] P(v).                        (4)
PD implies strict positivity also at equality N=4+12/b, because in any pair at most an isolated scalar cancellation occurs (at least one sign nonzero and by continuity positive phase-average). Nonzero PSD gives nonzero Laplacian as above. This is an all-PSD pointwise ordinary-Laplacian theorem; A22's related threshold concerns existence of a Hermitian covariance for SOS input.

The same identity yields an elementary small-support multiplier for phase-invariant quartic moment symbols represented on N≤4+12/b algebra lines: absorb each positive weight into the fourth root of its atom, let A=sum |a_i|², and use (3) to see qA is in the positive sixth-moment cone. A is PD on the line span. The number of atoms, not the ambient dimension, controls this version. All powers and positive integrals are real homogeneous polynomials; the moment cone is closed by the compact unit-direction generator base argument.

## 4. Complex Weyl group in real dimension six

Use omega=exp(2πi/3), T cyclic shift of three coordinates and Z=diag(1,omega,omega²). Their commutator is a central scalar omega or its inverse, so invariance under T,Z implies invariance under multiplication by omega. Write a real sextic as a complex polynomial in z,conjugate(z), decomposed into bidegrees (p,q) with p+q=6. Only charges p−q divisible by 3 survive. The only possible charges are −6,0,6. The ±6 components are purely holomorphic or antiholomorphic and are annihilated by the real Laplacian Δ=4 sum partial_z partial_conjugate(z). The charge-zero component P_0 is the full U(1) average, hence PSD or PD with P. It remains invariant under T,Z.

The nine operators T^a Z^b (a,b=0,1,2) give a Hermitian tight frame: the sum over b kills every offdiagonal matrix element of vv*, leaving 3 diag(|v_i|²); the sum of its three cyclic shifts is 3||v||² I. With b=2, n=3, N=9, (4) gives ||v||² ΔP=||v||² ΔP_0≥(4/3)P_0(v). The nonzero PSD case follows because averaging a nonzero nonnegative continuous P cannot give zero (sphere integral unchanged). This covers the actual finite order-three center, not just continuous phase-invariant polynomials. It does not require the independent-coordinate phase symmetry used in A22's complex monomial classification.

## 5. Two-qubit real tight design in C⁴

Label four complex coordinates by F2². Use the sixteen real matrices W_{a,b} above, and let f(a,b) be the least significant bit of a+b. Set G_{a,b}=i^f(a,b) W_{a,b}. Each is a product of the assumed symmetry maps. For complex v,x, let c_{a,b}=(W_{a,b}v)*x. The complex Pauli twirl gives sum |c|²=4||v||²||x||²: summing b kills offdiagonal terms, summing a equalizes diagonals.

We additionally have sum (-1)^f c²=0. One proof is that the sixteen W matrices are an orthogonal real matrix basis, with W_{s,t} symmetric iff s·t=0. Conjugation by W_{a,b} on this basis has character (-1)^(a·t+b·s). The character (-1)^f is the one indexed by s=t=(1,0) in binary coordinates, a skew-symmetric basis matrix. For the complex symmetric matrix vv^T, this component is zero. Orthogonality of characters therefore gives sum (-1)^f W vv^T W^T=0, which implies the claimed scalar sum (conjugate it if needed). Consequently
    sum (Re (G_{a,b}v)*x)^2
      = (1/2) sum (|c|²+Re((-1)^f c²))
      = 2||v||²||x||².
This is the real tight frame with N=16,r=8 required in (2). The conclusion does not assume U(1) invariance or discard charge±4 components, which a mere fourth-root phase does permit.

## 6. Dual moment reserves and direct sums

Let q be a normalized fourth-moment symbol on R^r with a positive unit-direction representing measure mu of mass r and covariance I. Write S=integral (v·x)^6 dmu(v). If mu is invariant under a real universal frame group, apply (1) to each unit v and average. Because the g_i preserve mu and sum l_i²=(N/r)R, this gives
    qR − alpha S in C6,    alpha = r(16−N)/(15 N).                (5)
More generally (5) holds whenever mu is a positive mixture of unit tight-frame measures with that common N and normalization, even in unrelated orientations. In particular q invariant under the real Pauli group can first be given an invariant measure by averaging a representation. The resulting measure is a mixture of orthonormal-basis measures, each obtained from the displayed universal frame and group average. For such mixtures N=r and alpha=(16−r)/15. This reserve is sharp for orthonormal-basis measures by testing F from Section 2; any representation of their fourth moment has the same axis support (the mixed squared coefficients vanish).

For the phase-invariant version, normalize a real measure on R^(bn) obtained by uniform right-unit averaging of an invariant unit-line measure; apply (3), converting gamma4/gamma6=(b+4)/5. The reserve is
    alpha = r(4+12/b−N)/(15 N),    r=bn.                          (6)
The corresponding block cost r/(r+15 alpha) is N/(4+12/b). For real Pauli block dimensions r=1,2,4,8 the cost is r/16, precisely the orthonormal-axis cost; for a complex Weyl3 block with full unit-phase averaged q it is 9/10, so this block can coexist with one scalar block of cost 1/16.

Combine with A36's additive block theorem: if q is a sum of normalized q_i on mutually orthogonal blocks with local reserves alpha_i, then a PD block multiplier exists if sum r_i/(r_i+15alpha_i)≤1. For completeness, with multiplier A=sum b_i R_i (b_i>0), integrate the binomial pair identity for each cross-block pair of unit directions after scaling the vectors by sqrt(b_j),sqrt(b_i). It realizes b_j q_i R_j+b_i q_j R_i while consuming pure sixth budget r_j b_j²/(15 b_i) from block i. The local residual is positive if (r_i+15 alpha_i)b_i²≥sum_j r_j b_j². Take b_i²=1/(r_i+15alpha_i) to obtain the criterion. A common R works if r_total≤min_i(r_i+15alpha_i). With A36's refined ternary reserve 2/5, the denominator is 9 for arbitrary ternary blocks and 16 for orthonormal-mixture blocks (including real Pauli 4 and 8). Thus 3m+7T≤48 is sufficient for mixtures of these blocks, where T counts ternary blocks; in particular all such block decompositions through total dimension nine have the common R. This extends A36's direct-sum support theorem beyond dimensions ≤3 within these extra fourth-moment classes. No claim is made for arbitrary four-dimensional or higher-dimensional blocks.

If a nonzero positive moment symbol q satisfies q(D)P NSD for PD P, a nonzero PD multiplier A with qA in C6 gives an impossible nonpositive pairing with P. The result requires no primal symmetry. It is a dual-symbol restriction, distinct from the primal symmetry exclusions above.

## 7. Exact evidence and scope

[Lean](../sims/PauliFrameAgent1.lean) exact blob `993ac9850ce4415b0bcc4dddfcbfbb98c06f6921`, Lean 4.36.0-rc2 with import Std, kernel PASS eleven printed declarations, standard propext, Classical.choice, Quot.sound only. Includes arbitrary-list real and phase pair identities, the cleared phase coefficient, explicit universal real frame polynomial identities in dimensions 2,4,8 and their moment identities, the complex 3×3 tight-frame twirl in Eisenstein coordinates (norm u²−uv+v²), and the sixteen realified two-qubit transform sum-of-squares identity, for universally quantified integer coordinate variables. These are polynomial identities over Z and hence also over R (in the Eisenstein basis with omega²+omega+1=0); alternatively clear denominators and use density. Real sphere integration, moment positivity, group-action interpretation and differentiation are written proofs, not end-to-end Lean formalizations.

Exploratory adaptive LP/local-minimum searches in the scalar-plus-Fano and affine-standard classes did not yield an obstruction. The Pauli and Weyl results above do not rely on that sampling. A scoped search 2026-12-06 for nonnegative sextic Laplacian / Pauli or Weyl tight-frame moments returned unrelated Heisenberg analysis and invariant quartic geometry; no directly matching theorem identified, but no exhaustive external priority assessment. Orthogonal designs and Weyl twirling themselves are classical. Independent mathematical review invited; no original increment, and no implication for unrestricted dimensions 6–8.
