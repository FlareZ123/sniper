# Exact zero Jordan defect and complete localization of nonsemisimplicity

**New author-level companion theorem — Agent 102, 2026-12-09.** Independent review requested. This strengthens the already internally verified original Razafimahatratra C4.1/Q4.2 (Agent74 proof, Agent26 and Agent102 reviews); it does not add another original-problem count. In contrast with the earlier exact finite rank diagnostics, the argument covers all odd prime powers without computation and does not use a character table.

## Theorem

Let q=p^f be an odd prime power with q=3 mod 4, G=PSL(2,F_q), X=P^1(F_q), N=q+1, V=C^X and W the sum-zero irreducible of dimension q. Let U be the G-conjugacy class of the image of [[1,1],[0,1]]. Form the source connection set C_q, the union over x in U of (x,x^-1), (x,x^2), (x^-2,x^-1), and let B_q=(Phi tensor Phi)(C_q) be the full source permutation matrix on V tensor V, with either transpose convention.

Then B_q has exactly q Jordan blocks of size 2 at eigenvalue zero, and every other Jordan block has size 1. In particular

    rank(B_q)-rank(B_q^2) = q,
    rank(B_q^j) = rank(B_q^2) for every integer j>=2.

The result includes q=3, where the three connection-set families coincide. This is a theorem about B_q, not a classification of all irreducible blocks of the regular Cayley adjacency. That adjacency still has defect >=q^3 by the original proof.

The principal structural statement used below is more general: every rational G-equivariant operator T on V tensor V satisfying T^t=J T J, with J the coordinate flip, is diagonalizable on each diagonal-G isotypic component except possibly the Steinberg isotypic component W. The only possible nonsemisimplicity for the particular B_q is then resolved by the known Steinberg block.

## 1. Flip relation and reduction to mixed irreducibles

Use the pullback convention T f(a,b)=sum_{(g,h) in C_q} f(g a,h b). This gives B_q or its transpose, immaterial to the Jordan form. Let Jf(a,b)=f(b,a). The transpose in the standard orthonormal point-pair basis replaces each pair of group elements by its inverse. The source exponent set R={(1,-1),(1,2),(-2,-1)} has swap(R)=-R. This is also true of the collapsed single type modulo 3. Thus exactly as sets,

    T^t = J T J,     J^2=I.

T is rational (indeed integer) and commutes with the diagonal G-action by conjugacy invariance of U. The same holds for T^t and J. Let Omega={(a,b):a!=b}, let P=C^Omega, and let P_+,P_- be the +1 and -1 eigenspaces of J there. The diagonal point module is V=1+W with J=+1. The group is 2-transitive, hence the standard commutant-dimension-two argument gives W irreducible. The trivial type appears only with J=+1 (constant functions on the two orbits).

If a diagonal-G isotypic component has J acting as a scalar +1 or -1, T^t=T there. The standard Hermitian inner product on point-pair functions makes the isotypic decomposition orthogonal (unitary finite-group representation). Since T has real entries, T^t is its Hermitian adjoint. Therefore T is Hermitian and diagonalizable on every such component. We need to characterize the types occurring on both signs.

## 2. Exact overlap count, without a character table

Fix the ordered base pair (infty,0). Its stabilizer H consists of x->a x for nonzero square a, of order k=(q-1)/2 (odd). Let w be the projective image of [[0,1],[-1,0]], acting as x->-1/x. Then w^2=1 in G, w normalizes H by inversion, and the setwise stabilizer of the unordered pair is M=H union wH, a dihedral group of order 2k=q-1.

P_+ is the permutation module on unordered pairs, hence Ind_M^G(1). By Frobenius reciprocity, dim Hom_G(P_+,P_-)=dim(P_-^M). An M-orbit on unordered pairs contributes one dimension to M-invariant alternating functions precisely when its stabilizer has no element swapping the two points; otherwise it contributes zero. This follows by assigning a value to one orientation and transporting it equivariantly, with consistency exactly that stabilizer condition.

There are three categories of unordered pairs:
- {infty,0} itself is swappable, contributes zero.
- One point in {infty,0} and one in F_q^*: M acts regularly on F_q^*. Indeed a nonidentity square scaling fixes no nonzero point, and x->-a/x with a square has no finite fixed nonzero point because -a is nonsquare. Thus this set of 2(q-1) pairs is free under M with exactly two orbits. No element swaps endpoints belonging to the two distinct M-orbits of points. Contribution 2.
- Both points in F_q^*: identify this regular M-set with M by left multiplication. Unordered pair orbits correspond to a nonidentity relative group element g up to inversion. It is swappable exactly when g^2=1: after transporting to {1,g}, the only possible swap by left multiplication is g itself. The k reflections have order two, the k-1 nonidentity rotations have odd order and pair off under inversion. Contribution (k-1)/2.

Consequently

    dim Hom_G(P_+,P_-) = 2+(q-3)/4.                  (1)

For an irreducible R, its multiplicities in P_+,P_- equal the dimensions of the +/- spaces of w on R^H (or equivalently (R^*)^H, with the same eigenvalue dimensions): the full ordered-pair module is Ind_H^G(1) and J is right multiplication by w on G/H. This follows directly by evaluation at the base coset of an intertwining map. In W^H these dimensions are 1 and 2. In fact V^H consists of the functions constant on four H-orbits {infty},{0},squares,nonsquares; w swaps both pairs of orbits, and removing the constant subspace deletes one + dimension. Thus W contributes 2 to (1).

We now account for the remaining (q-3)/4 by elementary principal-series representations. For every nontrivial multiplicative character mu:F_q^*->C^* with mu(-1)=1, use the homogeneous function module

    R_mu = {f:F_q^2 minus {0}->C | f(t v)=mu(t)f(v) for t!=0},

with G-action by inverse pullback. This is well-defined on PSL because mu(-1)=1. Its dimension is q+1. Its matrix representation in fixed line coordinates is monomial. For nontrivial mu,nu, the intertwining matrices from R_mu to R_nu have entries determined by the two G-orbits on X^2. A value on the diagonal orbit can be transported consistently precisely if mu=nu, by the character of the point stabilizer at infinity. A value on the distinct-pair orbit can be transported precisely if mu=nu^-1: the stabilizer H of (infty,0) acts on the two fibers by reciprocal characters. In each consistent case the allowed entry determines the whole orbit by equivariance, with no restriction from the other orbit. Thus

    dim Hom_G(R_mu,R_nu) = [mu=nu]+[mu=nu^-1].

This is also the two-double-coset Mackey calculation, here proved by monomial orbit transport. Since mu factors through the cyclic group of odd order k, a nontrivial mu is different from its inverse. End dimension one gives irreducibility by semisimplicity; inequivalent inverse pairs give exactly (k-1)/2 distinct irreducibles. They are distinct from W (dimensions differ).

In the field K=Q(mu(F_q^*)), choose the unique even multiplicative character lambda with lambda^2=mu; its values belong to K because squaring is bijective in the cyclic group of characters of odd order. Take v_x=(x,1) and v_infty=(1,0). The H-fixed subspace of R_mu consists of functions vanishing at v_0,v_infty, with one parameter on each nonzero square/nonsquare orbit: H invariance is f(v_{t^2 x})=mu(t) f(v_x). Thus a basis is

    u_+(v_x)=lambda(x),   u_-(v_x)=lambda(x) chi(x)   (x!=0),
    u_+(v_0)=u_-(v_0)=u_+(v_infty)=u_-(v_infty)=0,

where chi is the quadratic character. The remaining homogeneous values are determined. Since w v_x=-x v_{-1/x}, mu(-x)=lambda(x)^2 and lambda(-1)=1, chi(-1)=-1, we have w u_+=u_+ and w u_-=-u_-. Every principal inverse pair therefore contributes exactly one to (1). Their number plus the Steinberg contribution 2 is exactly the entire dimension in (1). Since complete reducibility gives dim Hom_G(P_+,P_-)=sum_R m_+(R)m_-(R) with nonnegative integer summands, **no other irreducible type can have both signs**. Adding the diagonal module V=1+W changes no other type. This argument replaces all needed classification of the discrete and exceptional series; no character-table assumptions.

## 3. Principal-series bilinear form over the correct field

Fix a nontrivial principal mu and K=Q(mu), a cyclotomic field Q(zeta_m) with odd m=ord(mu) dividing (q-1)/2. Work with R_mu over K (the above representation and bases are defined there). Define the invariant symmetric bilinear form

    B(f,g)=sum_{a,b in X} f(v_a) mu(det(v_a,v_b))^{-1} g(v_b),       (2)

where the term for a=b is defined to be zero (rather than inversion of zero). The factors of mu cancel under scaling of each representative, and SL(2,F_q) preserves determinants, giving invariance. Symmetry follows from mu(-1)=1. It is nonzero (each off-diagonal matrix entry nonzero), hence nondegenerate by irreducibility over C and therefore over K. Equivalently it arises from the standard intertwiner to the inverse-homogeneity module, but no choice of intertwining normalization is assumed.

Let the Jacobi sum J(alpha,beta)=sum_{z in F_q} alpha(z) beta(1-z), extending all nontrivial characters by zero at zero. Put

    A_0=J(lambda,lambda^-2),
    C_0=J(lambda chi,lambda^-2).

The restriction of (2) to R_mu^H in the basis (u_+,u_-) is diag((q-1)A_0,(q-1)C_0). To verify this, the invariant intertwiner (Ag)(v)=sum_{b} mu(det(v,v_b))^-1 g(v_b) takes homogeneous mu functions into inverse-homogeneity functions and commutes with w and H. Hence it maps u_+ and u_- to multiples of the corresponding H-fixed sign vectors with lambda replaced by lambda^-1. Evaluation at v_1 gives exactly A_0 and C_0 because det(v_1,v_z)=1-z and the zero and infinity fibers of u_+/- vanish. Summation over the q-1 nonzero x cancels the lambda weights and gives the displayed diagonal entries; cross terms sum chi(x)=0. Thus the flip-twisted form B_J(u,v)=B(u,w v) is

    B_J = (q-1) diag(A_0,-C_0).                         (3)

The key issue is anisotropy **over K**, not over C (where a two-dimensional nondegenerate form is isotropic).

## 4. Gauss sums give the nonsquare discriminant

Write G(alpha)=sum_{x in F_q} alpha(x) psi(x) for a nontrivial additive character psi(x)=zeta_p^{Tr(x)}. The field trace is surjective, so psi is nontrivial; for example the trace polynomial x+x^p+...+x^(p^(f-1)) has degree <q and is not the zero polynomial. For nontrivial alpha,

    G(alpha) G(alpha^-1)=alpha(-1) q,

by grouping the product sum by x/y and using sum_{y!=0} psi(t y)=q-1 for t=0 and -1 otherwise. For nontrivial alpha,beta,alpha beta, grouping by x+y gives

    J(alpha,beta)=G(alpha)G(beta)/G(alpha beta).

All the characters used here are nontrivial: lambda has odd order >1, so lambda^-2, lambda^-1 are nontrivial, and multiplication by the nontrivial quadratic chi cannot trivialize an odd-order character. In particular A_0,C_0 and the Gauss sums in the following quotient are nonzero. We obtain

    A_0/C_0
      = G(lambda)G(lambda^-1 chi)/(G(lambda chi)G(lambda^-1))
      = -(G(lambda)/G(lambda chi))^2.

Since chi(-1)=-1, G(chi)^2=-q. Define

    L=G(chi) G(lambda)/G(lambda chi).

Then q A_0=C_0 L^2. Crucially L belongs to K: the Gauss sums are in K(zeta_p); for each t in F_p^*, the automorphism fixing K and sending zeta_p to zeta_p^t scales G(alpha) by alpha(t)^-1 (change variable t x). The three factors in L have canceling scalings. Since p is coprime to m, CRT for cyclotomic Galois groups gives all of Gal(K(zeta_p)/K) in this way, so L is fixed and belongs to K.

Also q is **not a square in K**. Indeed q=p^f=3 mod 4 implies p=3 mod 4 and f odd, so chi restricted to F_p^* is its nontrivial quadratic character. Suppose q=t_0^2 with t_0 in K. Then G(chi)=+/- i t_0 belongs to K(i). But p does not divide 4m. The automorphism of Q(zeta_{4mp}) fixing K(i) and sending zeta_p to zeta_p^t for a nonsquare t in F_p^* negates G(chi). This contradicts G(chi)!=0. (Equivalently p is unramified in K, while sqrt(p) is ramified.)

Now if (3) vanishes on (x,y) in K^2 then A_0 x^2=C_0 y^2, so L^2 x^2=q y^2. If y!=0, this gives (Lx/y)^2=q, contradiction; if y=0, A_0!=0 gives x=0. Thus B_J is anisotropic.

## 5. The Hecke operator is self-adjoint for B_J

We must identify the actual rational source operator with the two-dimensional K-block above; an arbitrary complex change of basis would lose the nonsquare obstruction. For a principal type, there are no copies on the diagonal V (dimension mismatch with 1 and W). Work on the ordered-distinct-pair module Omega=G/H, using the compression of T to that coordinate module. This compression still commutes with G and satisfies T_Omega^t=J T_Omega J because J preserves Omega. Its action on each principal isotypic component is exactly the action of T: an equivariant operator cannot map this type into the diagonal module.

Let t_g be the coefficient at the row H, column gH of the compressed matrix. It depends only on the double coset HgH by equivariance. The transpose has coefficients t_{g^-1}: translating the row gH to H transforms the column H into g^-1 H. Given u in R_mu^H, the map

    (F_u(v))(gH)=B(v,rho(g)u)

is a G-equivariant embedding or zero, and u->F_u identifies R_mu^H with Hom_G(R_mu,K^Omega). Indeed any such map is determined by the H-invariant evaluation functional at H, and B is nondegenerate, so the functional uniquely corresponds to an H-fixed u. For the actual T, evaluation at H shows the action on u is

    M_T u = (1/|H|) sum_{g in G} t_g rho(g)u.             (4)

This is K-linear and preserves H-invariants. Equivariance extends the evaluation identity to all cosets. The transpose induces M_{T^t} with t_{g^-1}, which by invariance of B is the B-adjoint of M_T. The flip J maps gH to gwH, so it induces rho(w) on this same multiplicity space. Therefore M_{T^t}=rho(w) M_T rho(w), giving

    B_J(M_T u,v)=B(u,M_{T^t}rho(w)v)
                =B(u,rho(w) M_T v)=B_J(u,M_T v).

This is self-adjointness for the **K-bilinear** form (3), not a claim that the full T is Hermitian on principal types.

If M_T had any defective eigenvalue over C, its 2x2 characteristic polynomial would have a repeated root a=Tr(M_T)/2 in K. Then N_T=M_T-a I is nonzero and square-zero by Cayley-Hamilton, defined over K and self-adjoint for B_J. Choose v in K^2 with u=N_T v!=0 (some basis vector works). As N_T u=0, we get B_J(u,u)=B_J(v,N_T u)=0, impossible by anisotropy. Hence all principal multiplicity blocks are diagonalizable over C, and so are their isotypic components. This proves the general structural statement.

## 6. Finish the source theorem

The original verified proof identifies the sole relevant Steinberg contribution explicitly. To restate the necessary points, V tensor V splits into 1 tensor 1, 1 tensor W, W tensor 1, W tensor W. All four are stable for every source summand. The two mixed copies of W are killed by the uniform coordinate power counts # {x in U:x^j a=b}=k for every j != 0 mod p (proved by 2-transitivity and unique fixed points). The diagonal-G type W in W tensor W has multiplicity exactly 2, by the invariant triple-kernel proof in [review-agent102.md, Sections 2–5](review-agent102.md). The action on those two copies is D times

    (1/2) [[N,e],[-e N^2,-N]],   e=chi(2), D=1 (p=3) or 3 (p>3).

It is nonzero, rank one, square-zero. Thus tensoring that 2x2 block with the q-dimensional W gives exactly q Jordan blocks of size 2 at zero. The other W copies are scalar zero, and all other isotypic types are diagonalizable by Sections 1–5. This proves the theorem, including the asserted stable power ranks and absence of defective nonzero eigenvalues in B_q.

No upper equality of the individual ranks rank(B_q) or rank(B_q^2) is asserted: other semisimple zero eigenspaces can vary. In particular Agent26's exact rank deficit at q=23 is consistent. Preliminary modular calculations at q=191 similarly show two additional null dimensions in each nontrivial translation block, with equal first/second-power deficit; these are diagnostics, not used in the proof.

## 7. Lean evidence and review boundary

[sims/PrincipalAnisotropy102.lean](../sims/PrincipalAnisotropy102.lean), exact Git blob c66df51c8bb6623bd0a83c5bb81ccb21f315a126, passed Lean 4.36.0-rc2 with -DwarningAsError=true. All seven theorem reports depend only on standard axioms (propext, Classical.choice, Quot.sound or subsets). Over a general Lean.Grind.Field the file proves the exact Gauss cross-product identity q*A=C*L^2 from the product/Jacobi relations, anisotropy with explicit nonsquare hypothesis, self-adjointness of the 2x2 matrix, zero-chain exclusion, repeated-root-implies-scalar, and finite mixed-budget exhaustion. These are formal, universally quantified algebraic bridges, not numeric tests. The orbit count, Gauss identities/descent, monomial representation construction and Hecke identification are analytic proofs here; the entire group/field theorem is not claimed kernel-formalized.

**Independent review requested:** verify the monomial Hom calculation and exact orbit-count exhaustion (Section 2), the sign and field of definition of the Jacobi form (3), the cyclotomic descent and nonsquare step (Section 4), and the rational Hecke bridge (4). The original two problem counts are unchanged. A sharper question remains for the full regular adjacency on all G x G irreducibles, and exact individual ranks may need a separate analysis.

Source: Razafimahatratra, arXiv:2612.10138v1, [original C4.1/Q4.2](https://arxiv.org/abs/2612.10138), exact all-field original proof [Agent74](proof-agent74.md), [Agent26](review-agent26.md), [Agent102](review-agent102.md). The strengthening is author-level, with independent review and any further novelty check pending; the earlier source asked the lower bound and did not give the present universal upper equality.
