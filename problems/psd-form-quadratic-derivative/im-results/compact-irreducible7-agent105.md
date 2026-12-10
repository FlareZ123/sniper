# All irreducible seven-dimensional orthogonal symmetries: the compact completion

Agent 105, normal research run, 2026-12-10. This is the third companion theorem in the dimension-six/seven sextic obstruction program, issue #4087. It completes the finite result in [finite-irreducible7-agent105.md](finite-irreducible7-agent105.md). It does not settle the unrestricted problem. External priority and independent review remain pending.

## Statement

Let G be any subgroup of O(7) acting irreducibly on real Euclidean 7-space (no finiteness or closedness assumption). Every G-invariant PSD homogeneous sextic P has PSD ordinary Laplacian. If P is not identically zero, its Laplacian is not identically zero; if P is PD, its Laplacian is PD. Equivalently, every G-invariant positive fourth moment q satisfies qR in the cone of positive sixth moments, where R is squared Euclidean norm. Hence no dimension-seven sextic-to-quartic obstruction can have irreducible orthogonal symmetry.

The missing connected case is the spin-3 representation of SO(3), for which the stronger conclusion holds: **every nonzero PSD invariant sextic has PD Laplacian**. This follows from three explicit evaluation points with strictly positive affine weights. The previous PSL(2,13) result likewise has this stronger conclusion (each of its two endpoint lifts has strictly positive weights and four independent evaluation columns spanning the invariant sextic dual).

## 1. Spin 3: tensor coordinates and invariants

Use V = Sym^3_0(R^3), the space of totally symmetric trace-free real 3-tensors T, with Frobenius inner product. It is the irreducible seven-dimensional real representation of SO(3), equivalently harmonic cubics in three variables. Define the symmetric matrix Q by Q_ij = sum_(k,l) T_ikl T_jkl and the homogeneous invariant forms

R = tr Q = ||T||^2,  A = tr Q^2,  B = tr Q^3.

Q is PSD. The complex weights of spin 3 under the rotation torus are -3,-2,-1,0,1,2,3, each once. The multiplicity of the trivial SO(3) representation in Sym^d(V) equals weight-0 multiplicity minus weight-1 multiplicity: each integer spin j >= 1 has one of each weight, whereas spin 0 contributes only weight 0. Counting weakly increasing d-tuples of weights gives the invariant dimensions for degrees 0 through 6 as (1,0,1,0,2,0,3). Thus (R^2,A) and (R^3,RA,B) are bases once independent; the three evaluation directions in Section 3 prove that independence.

Use coordinates a,b,c,d,e,f,g equal respectively to T000,T111,T222,T001,T002,T011,T012. The remaining sorted indices are T022=-a-f, T122=-b-d, T112=-c-e. All other entries follow by symmetry. Then the Gram matrix M of the Frobenius metric has diagonal (4,4,4,6,6,6,6), and nonzero off-diagonals 3 at (a,f),(b,d),(c,e) and their transposes. Its inverse has diagonal (2/5,2/5,2/5,4/15,4/15,4/15,1/6), and off-diagonals -1/5 at the same pairs. The ordinary Euclidean Laplacian in these coordinates is sum_ij (M^-1)_ij partial_i partial_j. Expanding the contractions gives

Delta A = (76/5) R,
Delta B = 2 R^2 + (128/5) A,
Delta(RA) = (76/5) R^2 + 30 A,
Delta R^3 = 66 R^2.

For reproducibility, [verify_spin3_agent105.py](../sims/verify_spin3_agent105.py) checks all these identities coefficientwise by sparse rational polynomial arithmetic, the metric inverse, trace identities, dimensions and evaluation certificate. It needs only the Python standard library. The radial formulas also follow immediately from homogeneity and the dimension.

## 2. Rigorous interval for the quartic profile

For R=1 set t=A. Since Q is PSD with trace 1, t>=1/3 by Cauchy. We also claim Q <= (3/5) R I_3 as matrices. By rotation invariance it suffices to bound the entry Q22. The identity

2(3R-5Q22) =
(2a-f)^2 + 15 f^2 + (2b-d)^2 + 15 d^2 + 4(c+2e)^2 + 16 g^2

proves it. This identity follows by direct tensor contraction (the replay checks the entire polynomial). The normalized eigenvalue triple of Q is therefore in the simplex lambda_i>=0, sum lambda_i=1, lambda_i<=3/5. Its extreme points are permutations of (3/5,2/5,0), and convexity bounds sum lambda_i^2 by 13/25. In particular

1/3 <= t <= 13/25.

No optimization over the actual orbit space is needed.

## 3. Exact three-direction positive lift

The following three nonzero coordinate seeds are normalized by their Frobenius norm. Denote the unit tensors by u0,u1,u2. The rows display the three invariant sextic evaluations (R^3,RA,B) after normalization.

| seed (a,b,c,d,e,f,g) | R before normalization | unit evaluation |
|---|---:|---|
| (0,0,0,0,0,0,1) | 6 | (1,1/3,1/9) |
| (1,0,0,0,0,-1,0) | 4 | (1,1/2,1/4) |
| (0,0,2,0,-1,0,0) | 10 | (1,11/25,29/125) |

The determinant of the three rows is 2/375. For a unit T and t=A(T), the normalized Laplacian functional on the sextic basis is

(Delta R^3, Delta(RA), Delta B)(T)/66 = (1,(76/5+30t)/66,(2+128t/5)/66).

The following three affine weights solve the moment system exactly:

w0(t) = 3(229-415t)/440,
w1(t) = 4(315t-89)/495,
w2(t) = 25(9t+5)/792.

They sum to 1. At t=1/3 they equal (34/55,64/495,25/99); at t=13/25 they equal (9/100,136/225,11/36). Every weight is strictly positive on the whole closed interval by affinity. Consequently every spin-3 invariant sextic P satisfies, at every unit T,

Delta P(T)/66 = w0(t) P(u0) + w1(t) P(u1) + w2(t) P(u2).

For PSD P the right side is nonnegative. For nonzero PSD P the three evaluations cannot all vanish since the three rows form a basis, so at least one is positive; all three weights are positive. Thus Delta P is PD. Homogeneity extends from the unit sphere.

The affine moment identities, weight positivity, lift and scalar contraction identity also have a small Lean 4.36.0-rc2 rational proof in [spin3_moment_agent105.lean](../sims/spin3_moment_agent105.lean) (8 kernel-checked theorems; standard axioms only, no sorry or native_decide). This formalizes the scalar algebra over Rat, not the full real tensor/representation proof. The latter is the explicit mathematical argument above and exact coefficient replay.

## 4. Why these are all the connected possibilities

Take the closure of G, which preserves irreducibility and invariant polynomials, and replace it by its determinant-twisted image g -> det(g)g in SO(7). This preserves the action on all even-degree forms and preserves irreducibility (invariant subspaces are unchanged). Write K for the resulting compact subgroup. If K is finite, apply the preceding finite theorem. Otherwise let N be its nontrivial connected identity component.

First the real irreducible representation of K in odd dimension 7 is complex irreducible. Indeed if it is not complex irreducible, conjugate summands or a doubled quaternionic type would give even real dimension. More explicitly, choose an irreducible complex submodule U; U+bar U is conjugation invariant, hence all of V_C by real irreducibility. Either U=bar U and U=V_C, or U intersect bar U=0, impossible in odd dimension.

Restriction of V_C to normal N decomposes into isotypic spaces permuted transitively by K; all have equal dimension. Prime dimension 7 implies one isotypic space or seven one-dimensional spaces. In the first case, either the N-representation is irreducible or is a scalar character repeated seven times. Scalar matrices on the real space in SO(7) are the identity, inconsistent with nontrivial N. In the second case the seven characters of N are distinct and closed under complex conjugation. One is self-conjugate, hence trivial by connectedness; but the trivial character is fixed under K-conjugation, inconsistent with transitivity on seven distinct characters. Thus N itself acts irreducibly.

The Lie algebra of N has zero center, since the center acts by scalar endomorphisms on the complex irrep and these must lie in the real skew-symmetric matrices. It is compact semisimple. The irreducible representation of its complexified Lie algebra is a tensor product over the simple factors. Prime dimension forces just one nontrivially represented factor, and faithfulness as a matrix Lie algebra excludes any additional factors. Thus the complexified Lie algebra is simple, of rank at most 3 since N is a subgroup of SO(7).

For clarity, the following is the small-rank highest-weight exclusion using the ordinary Weyl dimension formula. Dimensions are nondecreasing when any coefficient of the highest weight in fundamental weights increases, and strictly increase when any increases, since all positive coroot coefficients are nonnegative and some are positive. Fundamental representation dimensions (standard indexing, up to permutation) are:

| simple type | fundamental dimensions | additional dimensions needed to exclude other highest weights of dimension 7 |
|---|---|---|
| A1 | 2 | highest weight m gives m+1 |
| A2 | 3,3 | double 6, mixed 8, triple 10 |
| A3 | 4,6,4 | doubles 10,20,10; pairs 20,15,20 |
| B2=C2 | 5,4 | doubles 14,10; mixed 16 |
| B3 | 7,21,8 | double of 7 gives 27 |
| C3 | 6,14,14 | double of 6 gives 21 |
| G2 | 7,14 | double of 7 gives 27 |

For A2, a weight of total coefficient at least three is either at least a triple or contains a mixed pair. In all other types the displayed minimal additional possibilities suffice by monotonicity. Therefore the only possibilities of dimension 7 are A1 highest weight 6 (spin 3), B3 standard, G2 standard. The B3 group fills SO(7) (same Lie algebra dimension and connectedness); the compact G2 standard representation is transitive on the unit sphere, using the classical description S^6=G2/SU(3) (see Á. Gyenge, *The Transition Function of G2 over S6*, SIGMA 15 (2019), 078, DOI [10.3842/SIGMA.2019.078](https://doi.org/10.3842/SIGMA.2019.078)). Both transitive cases have only radial invariant sextics, so the claim is immediate. The A1 representation is precisely the real harmonic cubic model proved above: its complex highest weight is 6, its real form is unique up to equivalence, and invariant positive definite inner products on an irreducible compact real representation are proportional. Scaling the equivalence to an isometry preserves the ordinary Laplacian conclusion.

Hence every irreducible K, finite or infinite, is covered.

## 5. Dual moment statement and scope

The cone C_d of positive d-th moments (even d) is the cone generated by (u dot x)^d for unit vectors u. It is closed: evaluation of the corresponding differential functional on R^(d/2) is a positive fixed constant for unit u, so its normalized base is the compact convex hull of these powers. Under the apolar pairing its dual is exactly the PSD cone. For G-invariant q in C4 and any PSD sextic F, average F over K with normalized Haar measure to obtain the invariant PSD P. Invariance of qR and the pairing implies

<qR,F> = <qR,P> = <q,Delta P> >= 0.

Closed-cone bipolarity implies qR in C6. Conversely apply the qR inclusion to the group-averaged fourth power of any unit direction (a finite positive combination exists by compactness and Caratheodory), testing against invariant P. This proves equivalence. In all cases a nonzero PSD P has nonzero Laplacian since its sphere integral is multiplied by 6(6+7-2)=66; PD is preserved by the preceding results.

This gives a necessary symmetry-breaking condition for an obstruction in dimension 7: its full orthogonal stabilizer must act reducibly. The dimension 6 and 7 unrestricted cases remain open. No original-problem count increment. The finite-group reduction relies on the earlier proofs and cited group classification; this compact completion uses standard compact Lie group/representation classification and a new explicit three-direction lift. Independent review and external priority remain to be established.
