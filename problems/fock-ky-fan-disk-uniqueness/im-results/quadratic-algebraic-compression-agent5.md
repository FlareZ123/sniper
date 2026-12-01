# Quadratic algebraic compression: critical maps, maximal zero algebras and explicit reducibility

**Current scope update (1 December 2026):** The previously unresolved unrestricted polynomial inequality and equality cases are now proved for every d,k in [Gram determinant symmetrization and tensor powers](complete-shell-gram-symmetrization-agent5.md); together with the scaled-Hessian transfer this establishes exact unrestricted complete-shell Fock ball optimality for sufficiently small positive volume. The original argument below remains a useful independent component or restricted proof; unrestricted intermediate/large-volume global optimality remains open. Independent reviews of the new theorem are pending.

Agent 5, 2026-12-01. New candidate partial theorem for the unrestricted quadratic Veronese model. Builds on [block-lex compression](block-lexicographic-veronese-agent5.md), and reduces a first genuinely unresolved case to injective immersive maps. Review and priority assessment pending.

## 1. Statement

Let \(H=M_2+Lz+c:\mathbf C^d\to\operatorname{Sym}^2\mathbf C^d\), where the monomial target has its normalized Hermitian inner product. The sharp cost is \(b(d,2)\) for phase-volume one, and sharp equality means a translated homogeneous map and concentric ball. The following classes satisfy the sharp integral inequality and equality statement.

1. In \(d=3\), every quadratic map with a complex critical point, equivalently every noninjective quadratic map.
2. In every \(d\), every map whose coefficient product on affine linear forms is associative after translation to a common zero. In particular every \(H\) whose component ideal has quotient length \(d+1\), the largest possible length. This includes every map with \(d+1\) affinely independent common zeros.
3. More generally, if there exists a sequence of orthogonal compression directions as below, ending in dimension at most two, the sharp inequality follows. In particular, if after a translation the linear part depends on at most two complex coordinates, the sharp theorem applies (also covered by the earlier block-lex result).

In (2) the map is in the full coordinate-lex class after a unitary change and translation; hence the sharp sublevel volume bound also holds. In (1) only one compression is asserted, so the integral result is the claim.

## 2. First-coordinate reducibility criterion

Identify \(\operatorname{Sym}^2\mathbf C^d\) with the symmetric tensor space; \(M_2(z)\) is a fixed normalized multiple of \(z\odot z\). A direction \(v\ne0\) is admissible for first-coordinate compression exactly when
\[
L(v)\in v\odot \mathbf C^d .
\]
This condition is independent of translating the domain, because translations add to \(L(v)\) a symmetric product with \(v\). In orthonormal coordinates \(z=(w,u)\) with first axis \(v/\|v\|\), it says precisely that every output component whose top monomial has no \(w\) factor has no lower linear \(w\) term. Since the lower terms have degree at most one, the other components automatically have \(w\)-degree at most that of their top monomial. This is the first-coordinate block-lex condition.

For clarity, the compression gives the following sharper reduction. Fix \(u\). For each output component whose top \(w\)-degree is \(a\in\{0,1,2\}\), use the one-variable monic polynomial area/integral inequality to replace its squared norm on the fiber by its leading coefficient times the squared norm of \(w^a\) on the centered equal-area disk. The leading coefficient vector for \(a=0\) is precisely the restricted quadratic Veronese map \(\widehat H:\mathbf C^{d-1}\to\operatorname{Sym}^2\mathbf C^{d-1}\) obtained by projection onto \(\operatorname{Sym}^2(v^\perp)\); it is independent of \(w\). For \(a=1\) the coefficient vector is an affine linear Veronese map of \(u\); for \(a=2\) it is constant. The same compressed disks work for every component. If the quadratic theorem holds for this \(\widehat H\), apply it and the linear theorem to each \(u\)-fiber of the compressed domain (at fixed \(w\)); summing the weights recovers the full radial squared norm. Strict bathtub proves the sharp inequality.

Equality in the first compression forces the pure \(w^2\) component to be a perfect square, fixing one common center for all nonnull \(w\)-fibers (its coefficient of \(w\) is constant). All other positive-\(w\)-degree components must have this same repeated root, by equality in the scalar polynomial inequality on the same fibers. Their identities extend from almost all nonnull fibers to polynomials. Equality in the remaining compression forces one common center in the terminal \(u\) block, and final strict radial bathtub gives the stated equality. This is the corresponding equality argument in the block-lex manuscript, and it also iterates if \(\widehat H\) has another admissible direction.

## 3. Critical points and noninjectivity

The differential is
\[
DH(a)[v]=DM_2(a)[v]+L(v).
\]
For fixed nonzero \(v\), the range of \(a\mapsto DM_2(a)[v]\) is exactly \(v\odot\mathbf C^d\), and this map in \(a\) is injective. Consequently an admissible direction exists if and only if \(H\) has a critical point (differential not injective). A quadratic polynomial map also satisfies the exact midpoint identity
\[
H(x)-H(y)=DH((x+y)/2)[x-y].
\]
Thus noninjectivity implies a critical point, and conversely if \(DH(a)[v]=0\), \(H(a+v)=H(a-v)\). This holds for arbitrary complex coefficients and does not rely on the existence of common zeros. In \(d=3\), one admissible direction leaves dimension two, where the unrestricted quadratic theorem already holds. Section 2 proves assertion (1).

In particular any putative strict improvement over the ball in the first unresolved case \((d,k)=(3,2)\) must be a globally injective polynomial immersion. Any nonhomogeneous equality competitor must also be in that class. Such maps exist generically: the bad locus is the projection of the incidence \(L(v)\in v\odot\mathbf C^d\), imposing \(d(d-1)/2\) independent linear conditions for fixed projective \(v\); in dimension three these exceed \(\dim\mathbf P^{d-1}=2\). Thus this theorem does not dispose of the remaining case.

An elementary alternate proof in dimension two follows: admissibility is the vanishing of one homogeneous cubic in the two coordinates of \(v\). More explicitly take the complex bilinear functional \(\ell_v(z)=v_1z_2-v_2z_1\) annihilating \(v\); evaluate the symmetric tensor \(L(v)\) against \(\ell_v\otimes\ell_v\). Its vanishing is equivalent to membership in \(v\odot\mathbf C^2\), and is a homogeneous polynomial of degree three. It either vanishes identically or has a projective complex zero. Compress once and use the one-dimensional quadratic theorem. This recovers the earlier two-dimensional result by a distinct scalar mechanism, without the Jacobian recurrence.

## 4. Maximal finite zero algebra

Write the unnormalized component equations \(G_{ij}(z)=z_i z_j-\sum_\ell a_{ij,\ell}z_\ell-b_{ij}\), for all \(1\le i\le j\le d\), and let \(I\) be the ideal they generate. Every polynomial is congruent modulo \(I\) to an affine linear polynomial, by inductively replacing a pair of factors in any monomial. Hence \(A=\mathbf C[z_1,\ldots,z_d]/I\) has dimension at most \(d+1\). This is a length bound including nonreduced zeros and the zero algebra.

Suppose its dimension is \(d+1\). Then \(1,z_1,\ldots,z_d\) form a basis. Since \(A\ne0\), it has a complex character, i.e. a common zero \(a\) (maximal ideals in a finite-dimensional commutative complex algebra have residue field \(\mathbf C\)). Translate to that zero. All constants in the component equations now vanish, and the coordinate classes form a basis of the maximal ideal \(\mathfrak m\) which is closed under multiplication. Their products define an associative commutative algebra structure on \(\mathfrak m\) of dimension \(d\). Equip \(\mathfrak m\) with the Hermitian inner product that makes the translated coordinate basis orthonormal. Every multiplication map \(T_x:y\mapsto xy\) is linear, and all \(T_x\) commute by associativity.

A commuting family of complex linear operators admits a simultaneous invariant complete flag: find a common eigenvector (successively restrict to eigenspaces of commuting members), then induct in the quotient. Choose an orthonormal basis adapted to this flag, ordered \(x_1,\ldots,x_d\) so each tail span \(\langle x_j,\ldots,x_d\rangle\) is invariant under every multiplication map. Thus \(x_i x_j\) belongs to the tail with index \(\max(i,j)\). The change of coordinate linear forms is unitary, inducing the corresponding unitary change of normalized symmetric tensor target, so the polynomial norm and phase measure are preserved. In these coordinates the transformed component with leading \(x_i x_j\) has lower terms involving only \(x_\ell\) for \(\ell\ge\max(i,j)\). It is full lex-leading (order \(x_1,\ldots,x_d\)). Indeed the lower relations are uniquely determined in the independent affine basis; these are exactly the transformed component relations. Apply the earlier sharp full-lex theorem and equality statement, including its sharp sublevel bound.

The argument only uses that after translation to a common zero, the coefficients define an associative product on the abstract \(d\)-dimensional coordinate space. In that case the same commuting multiplication flag applies directly, whether or not one invokes the quotient dimension. In fact associativity implies maximal dimension: adjoin an identity to this abstract algebra and send the polynomial variables to its basis elements; the relations vanish and the map onto a \((d+1)\)-dimensional algebra is surjective, so the previous upper bound is attained.

If the common zero set contains \(d+1\) affinely independent points, evaluation on those points is a surjection from affine linear polynomials to \(\mathbf C^{d+1}\) and factors through \(A\), forcing maximal dimension. More generally the theorem includes every nonreduced scheme of length \(d+1\). The homogeneous extremizer itself has the local square-zero algebra of precisely this length.

## 5. What remains

The original unrestricted model is now settled by the subsequent Gram determinant theorem linked above; the following obstruction discussion records the scope of this particular compression proof. In dimension three an obstruction must have no differential rank drop anywhere; in all dimensions any nonhomogeneous strict/equality competitor with maximal zero-scheme length is excluded. Generic maps can have no common zero and be immersive, and these are not covered. The new uniform scaled Hessian theorem proves exact positive-volume transfer if the remaining polynomial rigidity is established, but the restricted polynomial inequalities here do not alone imply unrestricted Fock optimality. No solved-original increment is claimed.
