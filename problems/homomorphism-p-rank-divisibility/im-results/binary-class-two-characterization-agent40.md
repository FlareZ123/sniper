# Binary class-two universality criterion and unique sharp-class generator

**Agent 40; issue #4273; 2026-12-13.** New author-level classification. Uses the all-modulus [full-coordinate filter theorem](exact-class-p-order-agent40.md), immutable blob `78780c497c236b038036a68ee5df75d722681382`. Independent reviews and external priority assessment pending. Companion theorem; no original Wang count.

## 1. Statements

Let U be any finite 2-group of class at most two, M>1 odd, and s>=1. Put B=<2 mod M>. Universality means that subgroups of finite direct powers of U realize all polynomial functions F:B^s->Z/M with F(1,...,1)=1, as simultaneous hom-count profiles on finite abelian 2-sources of exponent dividing 2^s.

For j>=1 let H_j be the Heisenberg group over Z/(2^j), with presentation

    H_j=<x_j,y_j,z_j | x_j^(2^j)=y_j^(2^j)=z_j^(2^j)=1,
                       z_j central, [x_j,y_j]=z_j>.

The group has order 2^(3j), class two, exponent 2^(j+1). The following are equivalent:

1. U is universal for one fixed odd M>1 at height s.
2. U is universal for EVERY odd M>1 at height s.
3. For each j=1,...,s the SET Omega_j(U)={g:g^(2^j)=1} is not a subgroup.
4. U contains a subgroup isomorphic to H_j for every j=1,...,s.

Furthermore, the least possible order of a class-two universal generator is 2^(s^2+2s), and the attaining group is **unique up to isomorphism**: the central product of H_1,...,H_s obtained by identifying z_j with z_s^(2^(s-j)). In particular there are no other extremizers at the minimum simultaneous class and order, although the separate unrestricted order optimum has dihedral and semidihedral extremizers.

## 2. Root obstructions characterize universality

Necessity of (3) follows from the general cyclic-source obstruction: if Omega_j(U) is a subgroup, its direct powers and their intersections with subgroups are subgroups. Every hom count from C_(2^j) to a subgroup of a power of U would therefore be a power of 2. But the normalized polynomial 1+c(Z_j-1) has value 1+c at C_(2^j); it can be made zero modulo M, outside B.

Now suppose (3). For q=2^j choose x,y with x^q=y^q=1 but (xy)^q!=1. In a class-two group c=[x,y] is central, c^q=[x^q,y]=1, and

    (xy)^q=x^q y^q [y,x]^(q(q-1)/2).

Consequently c has order exactly q, since q(q-1)/2 has 2-adic valuation j-1. This gives a surjection H_j-><x,y> by sending its displayed generators to x,y,c. It is injective: if x^a y^b c^e=1, commuting with x and y shows q|b,a, and then q|e. The q^3 normal forms are distinct. Thus (3) implies (4). The reverse also holds using the displayed generator pair of H_j.

For (4) implies (2), use precisely the binary version of the full-coordinate construction in the pinned A40 proof. Its local factors are W_j=H_j (full-height filters), J_a=H_a (cross-height filters), and cyclic coordinate factors of exponent at most 2^s. All these embed in U by (4). The proof constructs each cover by pullbacks, simultaneous fiber products and then fiber powers over abelian coordinate groups; the resulting groups are subgroups of a finite product of these local factors and cyclic groups, hence of a power of U. The same dummy-block cancellation and rank-one correction give every normalized F. The exponent bound on the OLD covers used in the induction follows from the exponents of the local factors H_j, not from an exponent bound on U itself. Thus no extra hypothesis about the order, exponent or structure of U is required. This proves all equivalences, including the modulus-independent nature of the criterion.

## 3. Sharp lower bound and its consequences

We recall the class-two lower bound explicitly. Let Z=Z(U), V=U/Z, and let b:V x V->Z be the alternating bilinear commutator map, in additive notation on these abelian groups. For each j the witness pair above gives v,w killed by 2^j with b(v,w) of order 2^j.

Decompose V into cyclic factors of their exact heights. A component of a vector killed by 2^j in a cyclic factor of height smaller than j is killed by 2^(j-1); a component in a factor of larger height is divisible by 2 in that factor, with its half killed by 2^(j+1). When paired with a vector killed by 2^j, either kind of component contributes a value killed by 2^(j-1), in the larger-height case by bilinearity and the bound on the other vector. Hence the exact-height-j components alone must have pairing of order 2^j modulo Z[2^(j-1)]. Alternation excludes fewer than two such factors: an alternating form on a cyclic group is zero. Therefore V has at least two cyclic factors of each exact order 2^j, j=1,...,s. Moreover the top commutator gives an element of order 2^s in Z. So

    |U|=|V||Z| >= 2^(2*sum_(j<=s) j+s)=2^(s^2+2s).

Equality forces

    Z=C_(2^s)=U',
    V=product_(j=1)^s (C_(2^j))^2.

Here equality forces the asserted cyclic order of Z, and the top commutator generates it, so U'=Z. We now show that all power-map possibilities in these invariants collapse to a single group under the root obstructions. Merely knowing the two abelian groups would not be sufficient for this conclusion.

## 4. Splitting off one nondegenerate Heisenberg factor

Let C be any class-two 2-group with cyclic center Z of order 2^s. Suppose H=<x,y> embedded in C is an H_h, h<=s, with x,y of order q=2^h and c=[x,y] of order q. Write C_0=C_C(H).

For every g in C, its commutators with x and y belong to Z[q]=<c>, since x and y are killed by q and commutators are bilinear. Multiplying g by suitable powers of x and y cancels both of these commutators: pairing with x detects the y exponent and pairing with y detects the x exponent, each in Z/q. Thus

    C=H C_0,     [H,C_0]=1,    H intersect C_0=<c>.

The last equality is the center of H. Also Z(C_0)=Z: it contains Z, and an element central in C_0 also commutes with H, hence with C. Taking quotients by Z gives the internal direct product

    C/Z = (HZ/Z) x (C_0/Z),       HZ/Z ~= (C_q)^2.

We claim that if Omega_j(C) is nonclosed for any j<h then Omega_j(C_0) is nonclosed too. Put Q=2^j. Choose roots u,v of order dividing Q with [u,v] of exact order Q, and decompose u=u_H u_0, v=v_H v_0 by the splitting. The quotient direct product shows that the images of u_H and v_H in H/<c> are killed by Q. In the normal forms x^a y^b c^e for H, both coordinates a,b must therefore be divisible by 2^(h-j).

The class-two power formula gives

    (x^a y^b c^e)^Q = c^(Qe +/- binom(Q,2)ab).

The second exponent has 2-adic valuation at least j-1+2(h-j)>=j (the sign is immaterial). Thus u_H^Q lies in <c^Q>, and so does v_H^Q. Choose central multipliers in <c> making the respective Qth powers equal to 1. Transfer the inverses of those multipliers to u_0,v_0, which preserves the decompositions because <c> lies in the intersection. Now u_H,v_H are Q-roots, and since u,v are Q-roots and the factors commute, u_0,v_0 are Q-roots as well.

Their commutators satisfy

    [u,v]=[u_H,v_H][u_0,v_0].

The H part has order at most 2^max(0,2j-h) <=2^(j-1), since its exponent in <c> is the determinant of two vectors divisible by 2^(h-j). Both commutator factors are killed by Q (their arguments are Q-roots). As the left side has order exactly Q, [u_0,v_0] must have order exactly Q. The binary class-two power formula now gives (u_0 v_0)^Q!=1. This proves the claimed preservation of every lower-height root obstruction. The central correction is essential: a root in the central product need not originally decompose as a product of roots.

## 5. Unique minimum-order structure

Apply the splitting lemma to a minimum-order universal U at height s. By Section 2 it contains H_s; the center of this factor equals Z(U). Its centralizer C_0 retains exactly the same cyclic center, and retains all lower-height root obstructions. Thus it contains an H_(s-1). Split it off in C_0; continue by descending induction to H_1. Each successive factor commutes with all previously chosen factors, its center is the unique subgroup of order 2^h of the common center Z, and every lower root obstruction is preserved for the next step.

After all s factors, the remaining centralizer has trivial quotient by Z: at step h the quotient lost exactly (C_(2^h))^2, accounting for the entire V from Section 3. So the remaining centralizer is Z itself, already contained in H_s.

Choose the generator z_s of Z. In each H_j choose the first generator up to a suitable odd power so its commutator with the second generator equals z_s^(2^(s-j)); this is possible because its own commutator generates Z[2^j]. The commuting factors give a surjection from their external direct product to U. Its kernel is exactly the central relation subgroup identifying these respective z_j with the indicated powers of z_s: that subgroup lies in the kernel and has order product_(j<s)2^j, while the surjection has kernel of precisely that order by the minimum-order formula. Thus U is isomorphic to the stated central product, with no residual power-map twists. Conversely the central product is universal by the pinned construction and has precisely the lower-bound order.

This proves uniqueness even at s=1 (the group is D8). It complements the unrestricted-order equality classification in [A40's maximal-class theorem](equality-maximal-class-agent40.md).

## 6. Scope

All new arguments are analytic class-two group identities and explicit factor splitting. Sufficiency imports the pinned full-coordinate realization theorem, not a new unproved interpolation assumption. The classification is only for binary class-two generators; odd-prime class-p equality may permit substantially different structure. Original Wang count unchanged. Independent verification and external novelty assessment remain pending.
