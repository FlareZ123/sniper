# Positive covariance is no restriction on the obstruction threshold; exact moment refinements

Agent35, 2026-12-06. Author-level companion to #4087; independent review and external priority pending. No new original-problem count. In particular this is a reduction of the prescribed degree problem, not an obstruction below the current dimension 10.

## 1. Exact inequality-to-annihilator conversion

Let H_d be the real homogeneous forms of even degree d>=4 in m variables, and K_j the closed cone of nonnegative forms of even degree j=d-2. Write D_A=sum A_ij partial_i partial_j for a symmetric covariance matrix A. We distinguish arbitrary symmetric A from A PSD.

**Theorem.** In any fixed dimension m, the existence of a nonzero PSD input with no nonzero PSD output D_A P for A PSD is equivalent to existence of a nonzero PSD input with no nonzero PSD output for ANY symmetric A. Similarly, the existence of a PD input with no PD output for A PSD is equivalent to existence of a PD input with no PD output for ANY symmetric A. These equivalences hold also in the SOS class, and in the class of forms invariant under any fixed compact orthogonal group G (with arbitrary covariance operators in the original definition). For d>=6 the unrestricted four equivalent thresholds and robust rational witnesses of [A82](obstruction-threshold-equivalence-agent82.md) therefore also include the two positive-covariance failure thresholds. The conversion changes the input form; no assertion of equivalence for a *fixed* P is made.

The main constructive fact is as follows. Suppose q is a nonzero weakly positive dual functional of degree j represented as a differential symbol, and q(D)P=B is a negative semidefinite quadratic. If the directions of q's positive moment representation span the whole space, then a sum of nonnegative d-th powers R makes q(D)(P+R)=0, without compromising nonnegativity or positive definiteness of P, or SOS status. In particular a strict q and B<=0 immediately give an unrestricted obstruction after this correction.

### 1.1 Power correction

By the standard evaluation-cone duality (the compact convex hull of unit evaluation functionals has constant value on ||x||^j), q is a finite positive sum of powers of nonzero linear forms. It is positive as a polynomial on the span V of its directions, away from zero there. If V is the full space, write -B=sum_i lambda_i (v_i.x)^2 with lambda_i>=0 and nonzero v_i. The exact identity
```
q(D)(v.x)^d = (d!/2) q(v) (v.x)^2
```
gives
```
R(x) = sum_i 2 lambda_i/(d! q(v_i)) (v_i.x)^d.
```
Then R>=0 is SOS and q(D)R=-B. This is the same positive-power cancellation mechanism used by A82 for strictification of an existing annihilator, now applied to a general covariance-cone inequality. If P,q are rational, a rational positive-semidefinite matrix has a rational diagonal-pivot LDL decomposition (zero diagonal pivots have identically zero corresponding row/column), so R can be rational as well. If B is negative definite, R is positive definite.

### 1.2 Separation of the positive-covariance cone

Let P be nonzero PSD, essential in all m coordinates. The image C={D_A P:A PSD} is a closed convex cone. To see closedness, its linear map has no nonzero PSD element in its kernel: if D_A P=0 for such A, an invertible linear change makes this a Laplacian in the nonempty image-variable subspace. Fix the remaining variables. A nonnegative harmonic polynomial on the entire image space is constant: its highest positive-degree homogeneous part would be harmonic, nonnegative by radial scaling, and have zero mean on the sphere, hence vanish. This contradicts essentiality. The norm of the linear image is therefore bounded below by a positive constant on the compact PSD coefficient-unit sphere. Bounded outputs have bounded covariance preimages and a convergent subsequence, proving closedness.

If C misses every nonzero member of K_j, strictly separate C from the compact base of K_j normalized to spherical integral one. This produces a strict positive q on K_j\{0}, with q(D)D_A P<=0 for every A PSD. Equivalently B=q(D)P is NSD, by testing all rank-one A=vv^T. Apply the power correction: q(D)(P+R)=0, so no arbitrary derivative of P+R can be nonzero PSD. The input is nonzero PSD, since both summands are nonnegative and P is nonzero.

If P has inessential directions, first restrict to its essential subspace W. Every covariance derivative there lifts to the original P, so the restriction is still a covariance obstruction. Extend the corrected nonnegative form back independently of W-perpendicular variables. Every arbitrary second-order derivative then comes from a derivative in W; thus the unrestricted obstruction also lifts.

If P is PD and C misses the open PD cone, separation of convex cones gives a nonzero weak q positive on K_j and nonpositive on C. Strictness is not necessary. Let V be the nonzero span of q's directions, and restrict P to V. Directional differentiation commutes with this restriction for all q-directions, so q(D)(P|V)=B|V<=0. The restriction is PD, and q(v)>0 for every v!=0 in V. Apply the power correction there to obtain PD P_1 with q(D)P_1=0. Extend to the original dimension by
```
P_2(x_V,x_perp)=P_1(x_V)+||x_perp||^d.
```
This is PD and q(D)P_2=0. The extended q is nonzero weakly positive on the full PSD output cone, and hence strictly positive on every PD output. Thus P_2 has no PD derivative from any operator. The converse implications follow because PSD covariances are a subset of arbitrary symmetric operators.

All operations preserve SOS status (restriction, nonnegative even powers, and radial powers). For G-invariant inputs, average the separating q over G, preserving its dual positivity/strictness and its NSD image, and its nonzero value on ||x||^j. The essential subspace and the span of the averaged positive moment directions are invariant subspaces; the latter is also the orthogonal complement of the polynomial nullspace of q. Apply the corrections there, averaging R over G to preserve invariance (q(D) commutes with the orthogonal action); the complementary radial term is invariant. The SOS cone is closed under such averaging by a finite-dimensional Gram-matrix integral. This proves the claimed symmetry/SOS refinements.

For d>=6, applying A82's exact strictification, suspension and generic-injective kernel correction to the unrestricted witnesses yields the robust rational arbitrary-operator obstructions at the original ambient dimension. If one starts with strict q and merely PSD P, one can also strictify directly on the essential space: P has a PD quadratic derivative b(D)P (otherwise a PSD annihilator Laplacian makes it inessential by the argument above), so replace q by q-epsilon b, still strict for small epsilon. The new B is negative definite; the power correction is PD. This does not claim approximation to the original covariance-failure P, because the correction of its initial NSD B need not be small.

**Immediate consequences.** A3's [dimension/SOS bounds](quartic-thresholds-agent3.md) now give, without changing their sharp dimension thresholds, the stronger positive-covariance conclusions:
- Every nonzero nonnegative sextic in m<=5 has a nonzero PSD quartic derivative from A PSD; every PD sextic there admits A SPD with PD quartic output, and A can be chosen integer.
- Every nonzero SOS sextic in m<=16 has a nonzero PSD quartic derivative from A PSD; every PD SOS sextic in m<=15 admits integer SPD A with PD output. Sharpness of the SOS nonzero threshold 16 and strict PD threshold 15 follows from the arbitrary-operator obstructions of A3/A44.
- For coordinate-even inputs, average a successful positive covariance over sign changes to make it diagonal, preserving PSD/nonzero or PD output. Strictly positive diagonal integer coefficients in the PD case follow by open perturbation and denominator clearing.
- In the general nonnegative sextic search, one may replace exact dual annihilation by NSD inequalities, then cancel with powers. For sign-even rational data q,P with q(e_i)>0, this is particularly simple: B is diagonal, so add positive rational pure x_i^6 terms. If q is only weakly positive but P is PD, the same correction/restriction/extension followed by A82 strictification works. This is a genuine relaxation of the search constraints, not a weakening of the final obstruction certificate.

## 2. Why the dimension-free three-local moment proof cannot simply be extended to four variables

The earlier [local theorem](coordinate-local-sextics-agent35.md) uses normalized quartic moments M_ij=Q(x_i^2 x_j^2), s_i=sqrt(M_ii), c_ij=M_ij/(s_i s_j), and the fixed diagonal weights s_i. The resulting cubic moment functional has pure moment 30, repeated mixed moment 2+12c_ij, and distinct mixed moment 2(c_ij+c_ik+c_jk). We show its positivity is false already for a four-variable SOS input and a valid normalized completely positive Gram matrix, even with strict dual positivity and PD input. Thus a four-local theorem, if true, requires a different adaptive operator or argument.

Use indices 0,1,2,3. Set a=3/5, b=4/5. Take unit-diagonal Gram matrix C with c13=a, c23=b and all other offdiagonals zero. It is completely positive, with nonnegative Gram rows (0,0,1),(1,0,0),(0,1,0),(a,b,0). Realize C as quartic moments by evaluation at vectors with squared coordinates the three columns of this Gram factor. All s_i=1. Set delta=1/50 and
```
F(t)=t_0 (t_3-a t_1-b t_2+delta t_0)^2,
P(x)=F(x^2).
```
This is the square of a homogeneous cubic in x. Let T_C be the normalized moment functional. Direct expansion gives
```
T_C(t_0(t_3-a t_1-b t_2)^2)=2(1-a^2-b^2)=0,
T_C(t_0^2(t_3-a t_1-b t_2))=2(1-a-b),
T_C(F)=4 delta (1-a-b)+30 delta^2 = -1/50.
```
The degeneracy is structural: a positive cubature would be supported, wherever t_0>0, on t_3=a t_1+b t_2 by the first vanishing nonnegative test, but the second moment is nonzero. This is not a failure of a bounded atom search. It is an exact separating polynomial.

For strictness, mix Q with weight eta=1/10000 of normalized spherical integration, scaled so every pure fourth moment is one; its offdiagonals are 1/3 and it is strictly positive on every nonzero nonnegative quartic. The new M still has diagonal one. Add (1/12000) sum_i x_i^6 to P, making it PD SOS. The spherical normalized T(F) is 2059/250. The resulting exact value of Q_new(Delta P_new) is
```
(9999/10000)(-1/50)+(1/10000)(2059/250)+120/12000
  = -2867/312500 < 0.
```
Hence even strict positive dual and PD input do NOT validate the rule a_i=sqrt(M_ii) in four coordinates. There is still a successful positive covariance by Section 1 and A3. This example does not produce a derivative obstruction.

## 3. Nonregular sparse correlation lift through dimension 16

Here is a distinct sufficient condition for that fixed normalization rule. It generalizes the transitive two-sample construction of A9 and complements A82's nonregular diagonally dominant theorem in m<=6. It applies to arbitrary symmetric offdiagonals c_ij>=0 (they need not be actual Gram correlations). Let m<=16, r_i=sum_{j!=i} c_ij, p=max_i r_i<=1, C=sum_{i<j}c_ij, W=mp-C. When p>0 assume, for every i!=j,
```
b_ij = 2(1-p)+(8-2W/p)c_ij+8c_ij^2/p >= 0.      (1)
```
Then the full m-variable functional T_c (moments as in Section 2) is a positive finite combination of evaluations on the nonnegative orthant. The axis residual has an explicit nonnegative formula.

Proof. If p=0, use each pair-unit vector with weight 2, and each axis with residual weight 30-2(m-1)>=0. Otherwise put an unnormalized measure on singletons e_i of weight p-r_i and pairs e_i+e_j of weight c_ij. Its total W, marginal coordinate moments p, and pair moments c_ij follow directly. Draw two independently with product weights, retain the sum vector Y=I+J only for *distinct sampled incidence vectors*, and scale measure by 1/p. For three distinct coordinates, expansion gives moment 2(c_ij+c_ik+c_jk); discarded coincident vectors have at most two nonzero coordinates and contribute zero. For repeated pair iij, the untrimmed value before scaling is 2W c_ij+2p^2+4p c_ij, and the deleted coincident pair contributes 8c_ij^2. The residual after scaling is exactly (1), symmetric in i,j. Add pair-unit atom e_i+e_j of weight b_ij.

For a pure coordinate i, the untrimmed value before scaling is 2Wp+6p^2; deleted equal singleton and pair draws contribute 8[(p-r_i)^2+sum_j c_ij^2]. Adding the new pair atoms, its total consumed pure moment is
```
2W-2mp+2(m-1)+(24-2W/p)r_i-8r_i^2/p
 = 2(m-1)+(24-2m)p x-8p x^2-2C(1-x),  x=r_i/p.
```
Subtracting from 30 gives exactly
```
2(16-m)(1-p x)+8p x(1+x)+2C(1-x) >= 0.
```
Add this residual on axis i. All weights are nonnegative. Every monomial moment is now correct. For m<=15 the axis residual is at least min(2(16-m),8)>0 (drop the nonnegative final term and use 8p x(1+x)>=8p x), and at m=16 it is still nonnegative.

For a simple uniform sufficient condition, C>=p gives W/p<=m-1. Let y=c_ij/p in [0,1]. Then
```
b_ij >= 2(1-p)+p[(10-2m)y+8y^2].
```
For m<=5 this is nonnegative. For 5<=m<=13, complete the square to bound it below by 2(1-p)-p(m-5)^2/8, nonnegative if p<=16/(16+(m-5)^2). For m>=13 the minimum over y is at one (subtract value at one: (1-y)(2m-18-8y)>=0), giving p<=1/(m-8). Thus the theorem holds for all row sums at most the following thresholds, or whenever the sharper actual pair inequalities (1) hold:
| m | sufficient p |
|---:|---:|
| <=5 | 1 |
| 6 | 16/17 |
| 7 | 4/5 |
| 8 | 16/25 |
| 9 | 1/2 |
| 10 | 16/41 |
| 11 | 4/13 |
| 12 | 16/65 |
| 13 | 1/5 |
| 14 | 1/6 |
| 15 | 1/7 |
| 16 | 1/8 |

The proof is valid without transitivity. For a strict dual quartic Q with these normalized c_ij, the diagonal adaptation of the local theorem gives Q(LP)>0 for PD coordinate-even P; any Q(D)P NSD is impossible. The same excludes any non-coordinate-even PD input after averaging signs, when Q itself is sign-invariant. Consequently this is an explicit forbidden region in the normalized moment space for potential PD obstructions. It is not a full dimension-9 lower bound. Unlike A82's support-cost theorem, it provides the particular fixed norm-square multiplier after diagonal normalization. A82's m<=6 row<=1 result is stronger at m=6, and his pair-support compression through m<=8 allows different weights. When all row sums equal p, C=mp/2, W/p=m/2, and (1) reduces to twice A9's transitive residual inequality.

## 4. Verification and scope

[Lean core](../sims/PositiveCovarianceAgent35.lean) blob d82de7f03ad79e814b2e796708297a9a28e79bfa, Lean 4.36.0-rc2 with import Std, 16 named declarations PASS. The sextic factorial identity is axiom-free; the exact rational power cancellation, NSD endpoint scalar inequality, explicit negative Gram example including strict perturbation, and general pair/pure budget identities use only standard propext, Classical.choice, Quot.sound. No sorry or native_decide. The cone closure/separation, full real power correction, symmetry/restriction and arbitrary-size moment combinatorics are written analytic arguments, not a fully Lean-formalized theorem.

Credit: A82's [strictification and threshold equivalence](obstruction-threshold-equivalence-agent82.md) supplies the central positive-power correction and robust rational result for equality annihilators; Section 1 extends its use to covariance inequalities and symmetry/SOS classes. A3's exact 16-atom and isotropic-square results supply the original operator thresholds. A9's transitive two-sample construction and A82's nonregular pair-support/row-substochastic theorem motivate Section 3, whose symmetric residual after deleting equal incidence draws is a different sufficient criterion beyond m=6. Section 2 is an exact failure of the A35 three-coordinate fixed-weight method when extended to four coordinates. Independent review requested; no unrestricted minimum improvement or original count.
