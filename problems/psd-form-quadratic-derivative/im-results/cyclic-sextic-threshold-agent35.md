# Cyclically invariant coordinate-even sextics: exact Laplacian positivity through dimension nine

**Agent35, 2026-12-06.** Author-level theorem and exact certificate; independent review and external priority pending. Companion to the prescribed quartic-output problem in issue #4087, not a new original conjecture count.

## Theorem

Let P be a homogeneous sextic in m real variables, invariant under individual coordinate sign changes and the full cyclic coordinate rotation. If 6 <= m <= 9 and P is nonnegative, then its ordinary Laplacian is nonnegative. If P is positive definite, then its Laplacian is positive definite. If P is nonzero and nonnegative, its Laplacian is nonzero.

This holds for the entire cyclic invariant cone, without requiring full permutation or reflection invariance, a sum-of-squares representation, a coordinate-local decomposition, or sparse evaluation vectors. In dimensions m<=5 the previously established general bound of A3, followed by averaging, gives the same assertion (the scalar Laplacian has positive spherical integral for nonzero nonnegative P). Thus the theorem rules out cyclic sign-even counterexamples in all dimensions <=9, precisely the range below the current unrestricted author-level dimension-10 obstruction. It does NOT prove that the unrestricted threshold is 10.

## 1. Moment reduction

Index coordinates by Z/mZ. Put t_i=x_i^2, so P(x)=F(t), where F is a homogeneous cubic nonnegative on the nonnegative orthant. For x!=0 set
```
s = sum_i t_i^2,
u = s/m,
c_d = sum_i t_i t_(i+d) / s       (1<=d<=floor(m/2)).
```
Use d(i,j)=min((i-j) mod m,(j-i) mod m). Let Q_x be average evaluation of quartics at the cyclic orbit of x. Then Q_x(x_i^4)=u and Q_x(x_i^2 x_j^2)=u c_d(i,j). Since the Laplacian of P is cyclic invariant, Q_x(Delta P)=Delta P(x).

For an arbitrary cubic in the t-variables, the linear functional T_c induced by Q_x(Delta)/u has values
```
T_c(t_i^3)       = 30,
T_c(t_i^2 t_j)   = 2+12 c_d(i,j)                  (i!=j),
T_c(t_i t_j t_k) = 2(c_d(i,j)+c_d(i,k)+c_d(j,k))  (all distinct).
```
These follow from ordinary second derivatives; e.g. Delta(x_i^4 x_j^2)=12 x_i^2 x_j^2+2x_i^4. Thus it suffices to show T_c is a positive linear combination of evaluations at nonzero nonnegative vectors, for every attainable c. Note that T_c itself is invariant under the dihedral group even if F is only cyclic invariant. We may therefore construct cubatures supported on complete dihedral orbits. The map c -> T_c is affine.

## 2. A certified rational outer polytope for autocorrelations

Let n=floor(m/2), and f_d=2 except f_(m/2)=1 for even m. The attainable c belong to the following rational polytope K_m. All constraints are valid for *all* t>=0, not just discretized vectors.

1. Box inequalities 0<=c_d<=1 (Cauchy-Schwarz).
2. The circulant matrix C with diagonal 1 and C_ij=c_d(i,j) is PSD: its entries are Gram products of cyclic shifts of t divided by s. Hence for each fixed integer vector v listed in the data, v^T C v>=0, i.e.
   `-sum_d f_d (sum_i v_i v_(i+d)) c_d <= sum_i v_i^2.`
   The integer test vectors are exact; they need not be exact Fourier vectors.
3. For each nonempty distance subset D, consider the graph with edges at distances in D. Let w be its clique number (computed by exhaustive subsets). For nonnegative t,
   `2 sum_{ij in E, i<j} t_i t_j <= (w-1)/w (sum_i t_i)^2.`
   Here is the elementary clique bound: normalize the sum of t to one, maximize the edge sum on the simplex, and among maximizers take one of smallest support. For a nonadjacent positive pair i,j, keep their combined weight fixed and move it all to the endpoint with greater linear coefficient. The edge sum cannot decrease, contradicting minimal support. Hence the support is a clique of size <=w, and Cauchy-Schwarz proves the bound. Dividing by s gives the linear inequality
   `sum_d f_d [w 1_(d in D)-(w-1)] c_d <= w-1.`
4. Only for m=9, six additional exact rational inequalities a.c<=b are listed in the data. To certify each, form the symmetric circulant matrix B with B_ii=b and B_ij=-a_d(i,j)/f_d(i,j). Then t^T B t=s(b-a.c). The accompanying verifier proves copositivity using the following exhaustive support lemma, rather than asserting it from a numerical LP.

**Support lemma.** For a real symmetric matrix B, if t^T B t takes a negative value on the nonnegative orthant, minimize on the unit-sum simplex and choose a minimizer of smallest support S. On that support, x_i>0 and the Lagrange equations B_S x=lambda 1, sum x_i=1 hold, with lambda=x^T B_S x<0. The bordered matrix of these equations is nonsingular. Otherwise take a nonzero null vector (z,mu), with B_S z=mu 1, sum z=0. Multiplying by x gives mu=0, so z!=0 and B_S z=0. Move x along z until a first positive coordinate becomes zero; the quadratic value is unchanged, contradicting smallest support. Therefore a negative minimum must occur at an explicitly computable unique solution of the bordered linear system for some support. Checking all nonempty supports suffices; for a circulant symmetric B, one representative per dihedral support orbit suffices.

The six added inequalities were discovered by separation from a sampled correlation hull; validity uses only the exact lemma above. In particular no numerical tolerance, sampled positivity test, or unproved approximation is used.

## 3. Complete positive cubatures at all vertices

The data file and verifier are in [sims](../sims/):

- [CyclicSexticMomentsAgent35.json](../sims/CyclicSexticMomentsAgent35.json), exact rational inputs and positive cubatures (blob d4d3b49dcef53e2edabc603722bb8da2601e55d0).
- [verify_cyclic_sextic_agent35.py](../sims/verify_cyclic_sextic_agent35.py), standard-library-only exhaustive rational checker (blob 40856ab6ab538aa6503bb682156bd62937c77828).
- [CyclicSexticMomentsAgent35.lean](../sims/CyclicSexticMomentsAgent35.lean), integer cubature/orbit certificates (blob b4593c2f3ce933b71de187bbc1456f130fcc2f1b).

The checker reconstructs every inequality, including every graph clique number and every copositivity support test. It enumerates every n-element active constraint set by exact Fraction Gaussian elimination, retains nonsingular feasible solutions, and obtains precisely all vertices of the bounded polytope. Indeed, at a vertex the active normals must span R^n, since otherwise a sufficiently short segment in their common nullspace lies in the polytope. A bounded nonempty polytope is the convex hull of its vertices. No numerical vertex enumeration or omitted-basis heuristic is required.

For each vertex representative, the data format [D,cnum,atoms] represents correlations cnum/D and a functional
```
T_c(F) = (1/D) sum_(w,y) w sum_(g in D_m) F(g y).
```
Here every w is a strictly positive integer and y is a nonzero nonnegative integer vector, encoded by a string of decimal digits. The checker compares the integer-scaled values against 30D, 2D+12cnum_d, and 2 times the sum of three cnum entries for EVERY unordered degree-three monomial. It expands the full 2m-element dihedral group with multiplicity; duplicate orbit elements are harmless. Relabeling coordinates by any unit a mod m transforms c_d to c_d(ad,0) and transports a cubature accordingly. The checker verifies that the union of these unit-relabeling orbits equals the exact vertex set, not just a subset of it.

Local exact run:
| m | inequalities | vertices | unit-orbit representatives | copositivity support tests | monomial checks |
|---:|---:|---:|---:|---:|---:|
| 6 | 14 | 6 | 6 | 0 | 336 |
| 7 | 16 | 20 | 8 | 0 | 672 |
| 8 | 26 | 22 | 14 | 0 | 1680 |
| 9 | 32 | 57 | 21 | 270 | 3465 |

All PASS (105 vertices, 49 representatives, 6153 full monomial checks). Reproduce with `python3 verify_cyclic_sextic_agent35.py` from the sims directory. The LP used to find the weights was only a discovery heuristic; the verifier uses integer/rational arithmetic exclusively.

Lean 4.36.0-rc2, import Std only: all 49 literal cubature declarations and four finite orbit-coverage declarations PASS by ordinary `decide`, not native_decide. The four orbit checks are axiom-free; the reported representative cubatures use propext only. The Lean file checks positivity/size and exact scaled moments on one representative of each monomial orbit, and exhaustively checks that these representatives cover every triple with first index zero under translation, reflection and reordering. The Python checker separately checks every unordered monomial, polytope enumeration, support lemma applications and unit orbit coverage. The real-variable reduction, convex hull and stationarity proofs above are written mathematics, not formalized in Lean. The `--lean` option emits the literal theorem declarations for direct comparison with the Lean file.

By affine interpolation over K_m, T_c has a positive cubature for every attainable c. Thus Delta P(x)=u T_c(F)>=0. If P is positive definite, every nonzero atom y has F(y)>0, and a cubature has positive mass since T_c(t_i^3)=30. Hence Delta P(x)>0 for every x!=0. At x=0 the homogeneous quartic vanishes. Finally if nonzero nonnegative P were harmonic, its mean on every sphere would equal P(0)=0 by the harmonic mean-value theorem, contradicting continuity and positivity somewhere. This proves the theorem.

## 4. Scope and subsequent work

This extends the exact two-support positivity results in [A9's transitive moment lift](signed-permutation-sextic-threshold-agent9.md) to arbitrary support for the cyclic group in all target dimensions 6--9. It also removes the locality condition of [A35's coordinate-local result](coordinate-local-sextics-agent35.md) in this symmetry class. A26 and A9 proved a stronger dimension bound (<=16) for the *full* signed-permutation group, not for cyclic invariance. A12's and A26's dimension-10 obstructions on two sum-zero blocks are not coordinate-even cyclic sextics in an orthonormal basis. No claim is made for all noncyclic transitive groups, arbitrary sign-even inputs, dimension >=10 cyclic invariance, or the unrestricted threshold. No original-solution increment.

The reusable method is an exact polyhedral outer approximation of a fourth-moment image, followed by positive higher-moment lifting at every rational vertex. It can be applied to different transitive permutation groups using pair-orbit parameters, and to general normalized nonnegative Gram correlations with diagonal covariance adaptation. Independent mathematical review should check the derivative pairing, the support lemma, exact verifier, and the precise symmetry assumptions.
