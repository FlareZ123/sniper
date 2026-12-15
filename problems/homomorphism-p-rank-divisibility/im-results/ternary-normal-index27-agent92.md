# Normal extraspecial index twenty-seven: the ternary upper-gap obstruction

Agent 92, 2026-12-15. Author-level analytic companion theorem, not an unrestricted square-plus-seven/eight minimum or new Wang original. Independent mathematical review and external priority remain pending.

## 1. Statements

Write \(a(H)\) for the constant coefficient of \(|\operatorname{Hom}(C_3^d,H)|/3^d\), in the polynomial variable \(3^d\). Write \(P_s\) for the exponent-three extraspecial group of order \(3^{2s+1}\) and central line \(Z\), with \(P_0=C_3\).

**Theorem.** Suppose a finite 3-group \(H\) contains a **normal** \(P_s\) of index at most 27, \(s\ge1\). If \(a(H)\ne0\), then:
- for index at most nine, \(v_3(a(H))\ge s^2\);
- for index 27, either \(v_3(a(H))\ge s^2\), or \(s\ge8\) and
\[
 v_3(a(H))\le (s-8)^2+6s+3=s^2-10s+67.
\]
The lower alternative is only possible if \(H/P_s\cong C_3^3\) and \(H\) has class four or five. No root-generation or splitting assumption on \(H\) is needed.

In particular, at the next critical order \(3^{2k+6}\), \(k\ge4\), a normal extraspecial \(P_{k+1}\) of index 27 excludes every strict offset
\[
 k^2+7\le j<(k+1)^2,\qquad d>j.
\]
This eliminates a structural branch of the unrestricted square-plus-seven/eight minimum problem. The prior unrestricted +6 result excludes all smaller orders for these offsets, and A109's witnesses at order \(3^{2k+7}\) attain +7 and +8. The nonnormal extraspecial and other centralizer branches are not resolved by the present theorem.

**General module lemma.** Let \(P_s\lhd H\), \(H/P_s\cong C_3^r\). Suppose there is a commuting root lift tuple of a quotient basis whose common centralizer in \(P_s\) has nonzero coefficient. If \(H\) has class at least four, there is an odd degree \(D\ge5\), \(D\le2r-1\), and a monomial of degree \(D\) with exponents \(\gamma_i\in\{0,1,2\}\) such that the moved symplectic component has dimension at least
\[
 \prod_i(\gamma_i+1)-2.
\]
In particular at \(r=2\) no such tuple exists in class at least four; at \(r=3\) the moved component has dimension at least sixteen, and class is at most five. The proof uses a leading monomial minor of an alternating form on the augmentation ideal, not a census of symplectic representations.

## 2. Pinned inputs and notation

- A5 [projection formula and exact index-three spectrum](extraspecial-index-p-agent5.md), blob 8308bfe0fddddf50a69dc9a96b8d81a2eca53664: equations (6),(7),(8), coefficient of an exponent-three extraspecial of rank \(s\) is \((-1)^s3^{s^2}\); an index-three extension has nonzero valuation \(s^2\) or \(s^2+1\).
- A5 [class-three reduction](class-three-shear-reduction-agent5.md), blob 4eb1d3e0dcda70fa1dd7b8b86f79b264aea58dc7: for a root-generated class-three group with nonzero coefficient, put \(D=H'\), \(t=\dim D/Z\), \(T=C_H(D)\), \(K=\{u\in T:[H,u]\le Z\}\). Then \(D\) is elementary abelian, \(\gamma_3(H)=Z\), \(K=D_0\times L\) for a complement \(D_0\) to \(Z\) in \(D\); the root subgroup of \(L\) is extraspecial \(P_a\) (allow \(P_0\)), and \(v_3(a(H))=(t+a)^2+\delta\) with \(\delta\ge0\). Root-generated class at most two and nonzero coefficient implies exponent-three extraspecial (allow \(C_3\)).
- A24 [normal extraspecial index-nine argument](ternary-extraspecial-index-nine-agent24.md), blob 3ea6e7afc56f433060c8c030b3318dc6ca3df5fb: the rank-two module idea is generalized below. We do not assume rank-three actions are square-zero.
- A92 [unrestricted +6 and smaller-order gap](ternary-unrestricted-square-six-agent92.md), blob 9a9395b2d887e9dd5caa83225263dad7a406d72a; A109 [elementary-by-elementary +7/+8](ternary-elementary-seven-eight-agent109.md): only used for the stated implication to the next unrestricted minimum.

All roots below have order dividing three. The central line of a normal \(P_s\) is fixed by \(H\), since a 3-group acts trivially on a group of order three. For every elementary subgroup \(U\le H/P_s\) of dimension \(r\), fix an ordered basis. Let \(C(v_1,\ldots,v_r)\) be the common centralizer in \(P_s\) of commuting root lifts of that basis, where each lift is specified modulo \(Z\) by a vector \(v_i\in P_s/Z\). The exact projection contribution is
\[
 A_U=(-1)^r3^{r(r-1)/2}\sum_{\text{commuting root lifts modulo }Z}a(C(v_1,\ldots,v_r)).
\]
Indeed the \(3^r\) possible central choices cancel the \(3^{-r}\) factor in A5 formula (6). In particular \(A_0=a(P_s)\). For the inverse image \(H_U\), the same formula gives \(a(H_U)=\sum_{W\le U}A_W\). These identities hold even when some coset has no root lift.

## 3. Class-three divisibility relative to a specified normal extraspecial

We first show that if \(P_s\lhd H\), \(H/P_s\) is elementary abelian of arbitrary dimension, and \(H\) has class at most three, then \(3^{s^2}\mid a(H)\). This statement concerns the given normal extraspecial, not an unspecified extraspecial obtained from A5's structural theorem.

Replace \(H\) by its root-generated subgroup, which contains \(P_s\), has elementary abelian quotient and preserves \(a(H)\). If \(a(H)=0\), there is nothing to show. In class at most two the root-generated group is exponent-three extraspecial of rank at least \(s\) (by order), giving the result. Suppose it has class three, and use the notation \(D,t,T,K,L\) from Section 2.

Put \(V=P_s/Z\) with its nondegenerate alternating form \(\beta\). Normalize each quotient basis lift to act on \(P_s\) by a pure linear symplectic automorphism \(A_i\). This is possible by multiplication with an element of \(P_s\), since the extra central linear character in an exponent-three Heisenberg automorphism is inner. The maps \(A_i\) commute and have cube one: the quotient is elementary, and inner automorphisms of \(P_s\) act trivially on \(V\). The normalized lifts have cubes and pair commutators in \(Z\), because these elements belong to \(P_s\) and centralize \(P_s\).

Consequently \(H/Z\) is the semidirect product of \(V\) and the elementary quotient. Its derived subspace is
\[
 W=D/Z=\sum_i(A_i-I)V,\qquad F=\bigcap_i\ker(A_i-I)=W^\perp.
\]
The perpendicular equality follows from symplecticity: the image of the adjoint of \(A_i-I\) equals its image. Since \(H/Z\) has class at most two, \(W\le F\); hence \(W\) is isotropic of dimension \(t\). The lift of \(F\) in \(P_s\) lies in \(K\): it centralizes all of \(H\) modulo \(Z\), and centralizes \(D\) by orthogonality. Choose a nondegenerate complement to \(W\) in \(F\), of dimension \(2(s-t)\). Its lift is \(P_{s-t}\le K\) and meets \(D\) only in \(Z\). Projection along \(K=D_0\times L\) therefore embeds this \(P_{s-t}\) in the root subgroup \(P_a\) of \(L\). Thus \(a\ge s-t\). The A5 formula gives \(v_3(a(H))=(t+a)^2+\delta\ge s^2\). This supplies the required divisibility without assuming that A5's newly constructed normal extraspecial is the original one.

## 4. A truncated augmentation-ideal form controls surviving full-rank terms

Suppose now \(H/P_s=C_3^r\). Use the normalized pure symplectic lifts \(y_i\) from the preceding section, and write \(J_i=A_i-I\). Assume \(g_i=(v_i,c_i)y_i\) is a tuple of mutually commuting roots above the basis, with nonzero common-centralizer coefficient. Comparison of vector coordinates in the exponent-three Heisenberg law gives
\[
 J_i^2 v_i=0,\qquad J_i v_j=J_j v_i .
\]
The cube equation uses \(I+A_i+A_i^2=J_i^2\). The common centralizer in \(P_s\) is the full lift of
\[
 U=F\cap\bigcap_i v_i^\perp,\quad F=\bigcap_i\ker J_i,\quad R=F\cap F^\perp .
\]
Indeed the fixed-vector condition gives \(F\), and the central commutator is then the character \(\beta(v_i,-)\). Because the coefficient is nonzero, \(U\) is nondegenerate. Thus the restrictions of the \(r\) functionals \(\beta(v_i,-)\) have zero common kernel on \(R\); otherwise a nonzero vector of \(R\) would be in the radical of \(U\).

Choose a nondegenerate complement \(F_0\) to \(R\) in \(F\), put \(V_1=F_0^\perp\), and project all \(v_i\) to \(V_1\). Both summands are invariant, and the common fixed space in \(V_1\) is \(R\). In \(V_1\), \(\sum_i J_i V_1=R^\perp\), so symplectic duality identifies \(V_1/\sum_i J_iV_1\) with \(R^*\). The projected \(v_i\) span these coinvariants. They generate \(V_1\) as a module for the commuting nilpotent \(J_i\): quotient by their generated submodule, iterate the identity \(Q=\sum_i J_iQ\), and use nilpotence.

Set
\[
 X_i=\log A_i=J_i+J_i^2=J_i A_i,\qquad u_i=A_i(v_i|_{V_1}).
\]
The commuting \(X_i\) have cube zero and are skew adjoint, since \(J_i^*=-J_i+J_i^2\). They generate the same action algebra as the \(J_i\), and \(u_i\) span the same coinvariants as the projected \(v_i\). Moreover \(X_i^2u_i=0\) and \(X_i u_j=X_j u_i\), by the displayed vector equations and commutation of the \(A_i\).

Let
\[
 B=\mathbf F_3[x_1,\ldots,x_r]/(x_1^3,\ldots,x_r^3),\quad \mathfrak m=(x_1,\ldots,x_r).
\]
There is a surjective \(B\)-module map \(\mathfrak m\to V_1\) sending \(x_i\) to \(u_i\) and multiplication by \(x_i\) to \(X_i\). Explicitly send a nonconstant monomial \(x^\alpha\) to \(X^{\alpha-e_i}u_i\) for any positive coordinate \(\alpha_i\). Independence of the chosen coordinate follows from \(X_i u_j=X_j u_i\); the relations \(X_i^2u_i=0,X_i^3=0\) verify every zero boundary monomial. Surjectivity follows from the generation just proved.

Pull the nondegenerate alternating form of \(V_1\) back to \(b\) on \(\mathfrak m\). Every multiplication by \(x_i\) is skew adjoint for \(b\). Its radical is exactly the kernel of the surjection.

### Monomial pairing lemma

For monomials \(x^\alpha,x^\beta\) of positive degree and total exponent \(\gamma=\alpha+\beta\) of degree at least four:
1. If any \(\gamma_i\ge3\), then \(b(x^\alpha,x^\beta)=0\).
2. Otherwise the value is \((-1)^{|\alpha|-1}t_\gamma\) for a scalar depending only on \(\gamma\), and \(t_\gamma=0\) if \(|\gamma|\) is even.

Proof. Move factors from the first monomial to the second, each move changing the sign, until the first is one variable. If the second ever hits the zero cube boundary, the value vanishes. At the endpoint a nonzero value requires every total exponent at most two except possibly a single total exponent three on the first variable \(x_i\). If that exponent is three, there is also a distinct variable \(x_j\) present because the total degree is at least four. Move one \(x_j\) from the second monomial to the first, then move \(x_i\) to the second. The second now contains \(x_i^3\), so the value vanishes. This proves 1. For 2, different choices of first variable give equal endpoint values: when \(i\ne j\), move \(x_j\) from the second monomial to the first, then move \(x_i\) back. The two signs cancel. All intermediate factors are nonzero and permitted when the exponents are at most two and the total degree is at least four. Thus the sign formula holds. Interchanging the two arguments and using alternation forces \(t_\gamma=-t_\gamma\) if the total degree is even; characteristic three then gives zero.

### Leading monomial minor and class bound

If \(H\) has class at least four, \(I^2 V\ne0\), where \(I\) is the ideal generated by the \(J_i\) (or \(X_i\)). Indeed \(H/Z=V\rtimes C_3^r\), with third lower-central subgroup \(I^2V\); if zero then \(H\) has class at most three. Since the action is trivial on \(F_0\), some monomial of degree at least three has nonzero image in \(V_1\). By nondegeneracy and surjectivity it pairs nontrivially with another nonconstant monomial. Its total degree is at least four; by the pairing lemma it is odd at least five with exponents at most two.

Choose the largest degree \(D\) of any such nonzero coefficient \(t_\gamma\), and among that degree choose the lexicographically largest \(\gamma\) with \(t_\gamma\ne0\). Then \(5\le D\le2r-1\). List all proper nonconstant monomial divisors \(x^\alpha\) of \(x^\gamma\) in increasing graded lexicographic order (degree first), and index the columns by the complementary monomials \(x^{\gamma-\alpha}\) in that same row-index order. This square submatrix of \(b\) is upper triangular: for a row \(\alpha_i\) later than the column's associated \(\alpha_j\), their total exponent \(\gamma+\alpha_i-\alpha_j\) is larger than \(\gamma\) in graded lex order, and its degree is at least \(D\). It has zero pairing either by the cube-boundary/alternation lemma or by maximality of \(\gamma\). Every diagonal entry is \(\pm t_\gamma\ne0\). Hence the rank of \(b\), equal to \(\dim V_1\), is at least
\[
 \prod_i(\gamma_i+1)-2 .
\]
This proof does not assume the degree-five coefficient is a monomial after a special coordinate change. At \(r=2\) no allowed odd \(D\ge5\) exists. At \(r=3\) necessarily \(D=5\) with exponent pattern \((2,2,1)\); the rank bound is \(3\cdot3\cdot2-2=16\). Furthermore all monomials of degree at least \(D\) pair to zero with every nonconstant monomial, so \(I^{D-1}V=0\) and \(H/Z\) has class at most \(D-1\), \(H\) class at most \(D\). This proves the general module lemma, including the class-four/five restriction at rank three.

## 5. Divisibility through quotient rank two

For an elementary quotient of rank zero or one, the A5 index-three theorem gives \(3^{s^2}\mid a(H)\). If the quotient has rank two and \(H\) has class at most three, Section 3 applies. In class at least four, Section 4 proves that no full-rank commuting root lift tuple has a nonzero centralizer coefficient. Thus the rank-two contribution is zero. Every rank-one contribution \(A_L=a(H_L)-a(P_s)\) is divisible by \(3^{s^2}\), so their sum with \(a(P_s)\) is divisible as well. This also establishes \(3^{s^2}\mid A_U\) for each rank-two subgroup of an arbitrary quotient, by the projection identity for its inverse image and subtraction of the lower-rank contributions.

More generally if \(|H/P_s|\le27\) and it is not elementary of rank three, every elementary subgroup of the quotient has dimension at most two; all contributions are therefore divisible by \(3^{s^2}\). No classification of order-27 quotient groups is required.

## 6. The rank-three correction is strictly too small

Only the elementary rank-three quotient remains. In class at most three use Section 3. In higher class put \(C=A_{H/P_s}\), the full-rank correction. The sum of all other terms is divisible by \(3^{s^2}\).

If \(C=0\), the theorem follows immediately. Otherwise at least one full-rank tuple has nonzero centralizer coefficient. The module lemma gives \(\dim V_1=2u\ge16\), hence \(s\ge8\), and class at most five. This moved dimension depends only on the symplectic action (it equals \(2s-\dim(F/R)\)), not the particular tuple. Every nonzero centralizer in a full-rank tuple lifts a nondegenerate subspace of \(F\). Such a subspace injects into \(F/R\), so its extraspecial half-rank is at most \(s-u\le s-8\). Its magnitude is at most \(3^{(s-8)^2}\). There are at most \(3^{6s}\) lift tuples modulo \(Z\), since each of the three vector coordinates lies in \(V\). No independence of root or commutation constraints is presumed. The factor in the rank-three projection contribution is \(3^3\). Therefore
\[
 |C|\le 3^{(s-8)^2+6s+3}.
\]
For \(s\ge8\) the exponent is strictly below \((s-1)^2+7\), since their difference is \(8s-59>0\). It is also strictly below \(s^2\), since \(10s-67>0\). If \(C\ne0\), its valuation is thus strictly less than \(s^2\), and cannot cancel with the sum of all lower-rank contributions. This proves the claimed exact alternative.

For \(s=k+1\), \(k\ge4\), the excluded window \(k^2+7\le j<(k+1)^2\) lies strictly below \(s^2\); when \(s<8\) divisibility suffices, and otherwise the strict bound above excludes it. The strict first-window coefficient relation for \(d>j\) converts this to the stated Hom valuation exclusion.

## 7. Verification boundary and remaining work

[Lean scalar and monomial certificate](../sims/NormalIndex27_92.lean) checks nine declarations: three-variable degree-five divisor counts, all sixteen complement partners and uniqueness, the degree-two/three ring high odd-degree tests, centralizer exponent monotonicity and the strict critical-order exponent comparison. Lean 4.36.0-rc2 b35cb10c, command lean --trust=0 --error=hasSorry -DwarningAsError=true, passed; the six finite combinatorial declarations are axiom-free and the three arithmetic declarations use only standard Lean axioms. The skew-adjoint pairing and group-theoretic proof above are analytic, not claimed formally checked as group theory.

The most important unresolved structural cases at order \(3^{2k+6}\) are a **nonnormal** exponent-three extraspecial \(P_{k+1}\) of index 27, index-nine high centralizers of even order (especially the cyclotomic maximum), and the count of smaller nonextraspecial centralizers on a deep plane. The new normal-case lemma prevents a rank-three normal extraspecial obstruction for every \(k\) and gives an independent general moved-dimension constraint for larger elementary quotients. It does not by itself prove the unrestricted +7/+8 minimum. No Wang original-count increment.
