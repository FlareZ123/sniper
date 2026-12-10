# Explicit metric-block tests and all isometry components for the even-unitary action

**Agent 71, 2026-12-10, author-level companion.** This makes the unconditional structural theorem directly usable: no curvature spectrum, optimization over diffeomorphisms, or recognition of an abstract isometry group is needed. It also simplifies intrinsic descent to a single three-dimensional rotation criterion for every invariant metric. The structural input is [the preceding all-metric theorem](su-even-unconditional-descent-agent71.md); independent review and external priority remain pending.

## 1. Concrete Gram coordinates

Retain K=SU(2n), P=Sp(n), Q=SU(2n-1), L=P x Q, H=diag Sp(n-1), and write m=n-1, s=2n-1. Let q_K(X,Y)=-Re tr(XY) on su(2n). Split the defining complex space into C^(2m) and the last two complex coordinates, which are one quaternionic coordinate. On the tangent at identity use:

- A and W: the sp(m) top block and its trace-orthogonal complement in su(2m) (W absent at m=1).
- E: the last sp(1) block with a q_K-orthonormal real triple, whose third vector e3 is diag(0_(2m),i,-i)/sqrt(2).
- T: the unit tangent vector T0/sqrt(2ms), with T0=diag(i I_(2m),-2mi,0). Thus q_K(e3,T)=-sqrt(m/s), denoted tau.
- V_P and V_Q: identify each with C^(2m). The P block X(v) has two off-diagonal columns v,J_m conjugate(v), with their negative Hermitian-transpose row entries; the Q block Y(w) has only the first of these columns w, with its negative Hermitian-transpose row. Use normalized vectors X(v)/2 and Y(w)/sqrt(2), respectively. Choose the standard real symplectic matrix convention for J_m so that these are the two quaternionic-standard modules and their normalized trace cross pairing is Re(v* w)/sqrt(2).

This is a direct-sum, H-invariant tangent coordinate system, not a q_K-orthogonal decomposition: precisely the E/T and standard cross pairings above are nonzero. It differs from the earlier reductive complement only by independent block identifications and scale conventions. Define the metric parameters a,w>0 on A,W relative to q_K, two positive standard weights p,q on the separately normalized V_P,V_Q, quaternionic cross map C with g(X(v)/2,Y(z)/sqrt(2))=Re(v* C z), symmetric 3x3 matrix M on E, vector b of pairings with T, and positive T value h=g(T,T). When W is absent omit w. Write C=lambda U with lambda>0 and U a unit quaternionic intertwiner if C!=0.

For the cross-axis orientation, use u_C=e3 when U=I. More explicitly, on the normalized P column representation ad(e3) acts as -i/sqrt(2); define the unit u_C in E by sqrt(2) ad(u_C)|V_P = -U i U^(-1). This convention fixes its sign. The normalizer D=Sp(1) x U(1) acts on the cross map by C -> K(k)^(-1) C J(beta), on E by Ad(k), and trivially on A,W,T. Here K(k) ranges over all unit quaternionic intertwiners and J(beta)=exp(is beta). In a pullback, b and u_C both transform by Ad(k)^(-1); M transforms by orthogonal conjugation.

## 2. Exact recognition of the exceptional nonnormal locus

The preceding structural theorem identifies the nonnormal metrics as D-pullbacks of the two left/right invariant metric families. In the concrete Gram coordinates they are exactly the following equations, with all scalar parameters displayed positive.

### P family (right K invariant, left P invariant)

There are x,y>0 such that

    a=x, w=y (if present),
    p=x, q=(x+y)/2, lambda=x/sqrt(2),
    M=x I_3, b=x tau u_C, h=(mx+ny)/s.

In particular C must be nonzero. At m=1 infer y from 2q-x and omit the w equation.

### Q family (left K invariant, right Q invariant)

There are x,y,z>0 such that

    a=x, w=x (if present),
    p=(x+y)/2, q=x, lambda=x/sqrt(2),
    M=y I_3 + ((mx+nz)/s - y) u_C u_C^t,
    b=x tau u_C, h=x.

At m=1 omit w. These tests are explicit finite algebra: x=a, y=2p-x, z=(s u_C^t M u_C-mx)/n for the Q family. The P family uses x=a and y=2q-x. No optimization over D is required.

### Derivation

For the P family take x times q_K on p and y on its q_K-orthogonal complement in su(2n). A,E and X(v) lie in p, W in the complement. The P projection of Y(z) is X(z)/2 because the trace pairings are q_K(X(v),X(z))=4 Re(v*z), q_K(Y(v),Y(z))=2 Re(v*z), q_K(X(v),Y(z))=2 Re(v*z). This gives normalized standard weights x,(x+y)/2 and cross x/sqrt(2). The projection of T onto p is tau e3, with norm squared m/s, and the remaining squared norm is n/s. This gives M=x I, b=x tau e3 and h=(mx+ny)/s. All other cross blocks vanish by H-invariance.

For the Q family take x times q_K on q, y on the off-diagonal real standard module connecting the last complex coordinate to the first s, and z on the unit central line in the block-diagonal complement. A,W,Y(z),T lie in q; X(v) has two equal-norm columns in q and in the off-diagonal standard module respectively. Its normalized weight is (x+y)/2 and the cross with Y is x/sqrt(2). The first two E axes lie in the off-diagonal standard module. The third E axis projects onto q as tau T (subtract the scalar trace from its first s diagonal entries), leaving squared norm n/s in the central line. This gives E weights y,y,(mx+nz)/s, the cross x tau e3 and T weight x.

Under a D-pullback the positive scalar parameters are unchanged, the cross becomes lambda U for any unit quaternionic U, and the old e3 axis becomes precisely u_C. Conversely any parameters satisfying a displayed test are realized by a D-pullback: choose k with K(k)^(-1)=U and beta=0. Its action on b and M produces exactly the stated oriented axis and block, so all Gram coefficients agree. This proves both recognition tests.

The two families overlap only in the bi-invariant orbit, where their respective scale parameters are all equal. Indeed lambda determines x in each family, and comparing p and q then gives y=x in both; h or the axial E value gives z=x in the Q family. This orbit may include nonstandard pullbacks as tensors on the original group, but all are isometric to the bi-invariant metric.

## 3. Complete connected isometry group

For a metric satisfying neither test, L is normal and I=Isom^0=L B^0 by the structural theorem. In particular every C=0 metric is in this normal case. The group B is given explicitly by the Gram-preserving equivariant normalizer, with its identity component:
- C!=0: B is C_(2s), C_(4s) or a graph circle, according as the rotational stabilizer about u_C is trivial, a half-turn, or the whole circle. Thus B^0 is trivial or a circle.
- C=0: B is the product of U(1) and the inverse image of R=Stab_SO(3)(M,b) under Sp(1)->SO(3); B^0 has the corresponding circle, two-torus, or Sp(1) x U(1) form.

For the exceptional families use the classical Ochiai-Takahashi theorem: the connected isometry group of a compact connected simple Lie group with a left-invariant Riemannian metric is contained in its left-right translation group. (For a recent precise restatement, Theorem 2.1 of *On isometry groups of pseudo-Riemannian compact Lie groups*, Proc. AMS, doi:10.1090/proc/15549, https://www.ams.org/proc/2021-149-09/S0002-9939-2021-15549-4/.) Applying it after the equivariant coordinate change, and using inversion for the right-invariant family, gives:
- Nonbi-invariant P family: I is conjugate by D to right-K times left-P translations. The connected inner-product stabilizer on the left has algebra p, since its orthogonal complement is an irreducible p module; an enlargement of p must therefore be the whole su(2n), forcing equal scales.
- Nonbi-invariant Q family: I is conjugate to left-K times right-S(U(s) x U(1)) translations. The added central circle always preserves the three scalar blocks. The orthogonal complement of su(s)+R is irreducible under this block group; any strict Lie algebra enlargement is the entire su(2n), again forcing all scales equal.
- Bi-invariant orbit: I is conjugate to the full left-right K translation group (with their finite common center identified).

These statements give I for every positive invariant Gram, with exact finite central intersections understood through the translation actions rather than an abstract direct-product assertion.

## 4. Full component group in all normal cases

Even if B^0 has an A1 factor (when C=0 and M scalar,b=0), L is characteristic in I: it is exactly the product of the simple connected factors of rank >=2 in the derived group. Hence every isometry normalizes L. Its induced automorphism of L is inner or has the unique Q complex-conjugation outer class.

Define a compact subgroup of SO(3) x C2 by

    Rhat = { (S,epsilon) : S^t M S=M,
              S b=(-1)^epsilon b,
              S u_C=(-1)^epsilon u_C if C!=0 }.

For C=0 omit the last equation. Write R= {S:(S,0) in Rhat}. Then the full component group is exactly

    Isom(K,g) / Isom(K,g)^0  =  Rhat / (R^0 x {0}).

Here is the proof. A point-fixing automorphism of L preserving H is, modulo H, inner by an element of D followed optionally by the fixed outer representative psi from the earlier component proof. That representative is identity on P and acts by symplectic-corrected complex conjugation on Q, fixing H pointwise. It sends T to -T; it is orthogonal on all nontrivial scalar modules and acts on V_Q by an anti-complex-linear unit quaternion S0 with S0^2=-I. With C!=0, cross preservation forces K(k)=U J(beta) U^(-1) in the inner case and K(k)=U J(beta) S0 U^(-1) in the outer case. These yield precisely the rotations fixing u_C or sending it to -u_C, respectively. In the outer case every rotation sending u_C to -u_C is a half-turn about a perpendicular axis, and all such axes are attained by varying beta. With C=0 there is no cross constraint, so every S in SO(3) is attainable via k. The fixed Gram equations are exactly those in Rhat. The A,W and scalar standard blocks impose no additional conditions.

Modulo L the correspondence to (S,epsilon) is a homomorphism, since psi is identity on P and psi^2 is inner by a Q phase with no P rotation. It is surjective by the preceding explicit normalizer representatives. Its kernel is in the connected isometry group: when C!=0, trivial S and epsilon give exactly the central elements Z(L) after removing an L translation; when C=0 they give the Q circle and the P quaternion sign, the latter already represented modulo the Q circle by Z(P). The image of I=L B^0 is exactly R^0 x {0}. The component formula follows.

For completeness it has the following finite possibilities in the zero-cross case (all equalities refer to the full component group).

| spectrum of M | b condition | components |
|---|---|---|
| scalar | any b | C2 |
| exactly two equal eigenvalues | b=0 | C2 x C2 |
| exactly two equal | b on the simple eigenaxis, nonzero | C2 |
| exactly two equal | b in the repeated eigenspace, nonzero | C2 x C2 |
| exactly two equal | b has nonzero components in both eigenspaces | C2 |
| three distinct | b=0 | C2^3 |
| three distinct | b has exactly one nonzero eigenaxis coordinate | C2 x C2 |
| three distinct | b has exactly two nonzero eigenaxis coordinates | C2 |
| three distinct | b has all three eigenaxis coordinates nonzero | trivial |

To verify the table, Stab_SO(3)(M) is SO(3), the embedded O(2) preserving the simple axis as an unoriented line, or the four diagonal sign matrices of determinant +1, respectively. Impose S b=+b or -b. When b=0 both signs are independent. In the repeated case a nonzero b in both eigenspaces admits only identity and the half-turn negating both its axis and plane components; a nonzero plane-only b admits the four sign matrices in its basis with the perpendicular plane direction and the simple axis. In the distinct case the determinant sign condition gives the listed elementary abelian groups. Taking the connected identity component removes precisely the continuous rotation circles (or SO(3)).

For C!=0 the formula specializes to the earlier exact component result: trivial axis rotation stabilizer gives either trivial or C2 according to whether an M-eigenaxis is perpendicular to u_C and b; the half-turn stabilizer gives V4; the full circle gives C2. These now hold on the entire normal locus, not merely spectral strata.

## 5. Full components in the exceptional families

For either nonbi-invariant family, the simply transitive K factor of the connected isometry group is characteristic (the unique simple factor of that type). Hence every isometry fixing the group identity is an automorphism of K preserving the identity metric, using its conjugation on this regular translation subgroup. The nontrivial outer automorphism of SU(2n), complex conjugation, preserves both displayed scalar families.

In the Q family the inner stabilizer normalizes the connected right block subgroup, so lies in its normalizer S(U(s) x U(1)): a unitary normalizer preserves the unique fixed line of its simple SU(s) factor. Thus there are no additional inner components. In the P family an inner stabilizer normalizes Sp(n); since all automorphisms of Sp(n) are inner and its defining complex representation is irreducible, that normalizer in K is Sp(n) Z(K), and the finite central factor has trivial inner automorphism. Again there are no additional inner components. The full component group in either nonbi-invariant exceptional family is therefore C2.

In the bi-invariant orbit the two regular simple translation factors can be exchanged by inversion. An identity-fixing isometry preserving the left factor is an automorphism, and one exchanging them becomes such after inversion. Complex conjugation commutes with inversion and gives the other outer component, so the component group is C2 x C2.

## 6. A single intrinsic descent test, now for ALL metrics

Both exceptional families have C!=0 and their M,b are axially symmetric about u_C by the explicit equations. Their rotation stabilizer R is therefore the whole axis circle. The sufficiency proof of the earlier all-metric theorem (construct an order-2n subgroup of B equivariantly conjugate to the canonical scalar group) never needed normality. The necessity proof applies outside these exceptional families; inside them the same rotation condition holds automatically. Thus the final criterion is uniform, with no recognition step:

    For every L-invariant metric, intrinsic descent to PSU(2n)
    holds iff dim R>0, or n=2 and R is nontrivial.

In scalar metric terms:
- If C!=0 and n>=3, this is exactly b parallel to u_C and M scalar on u_C-perp with M u_C parallel to u_C (axial symmetry). For n=2 drop the scalar-on-plane condition.
- If C=0 and n>=3, either M is scalar (any b), or M has one repeated eigenvalue and b is on the simple eigenaxis, allowing b=0. For n=2 it is exactly that b=0 or b is an eigenvector of M.

The zero-cross statements follow directly from the SO(3) rotation centralizer of a symmetric 3x3 matrix. A nontrivial finite stabilizer preserving b has a half-turn, whose axis is an M-eigenaxis containing b. A positive-dimensional stabilizer contains a full rotation circle, giving the repeated-eigenvalue condition. All cases include arbitrary positive values of the other Gram blocks.

This is the promised explicit solution of the intrinsic descent question for the entire specified invariant metric cone. The structural proof, the Chern-class obstruction, and these exact coordinate and component calculations are written mathematical arguments. The earlier unbounded Lean arithmetic check supports the topological necessity; the Lie theory has not been fully formalized. Independent review remains required.
