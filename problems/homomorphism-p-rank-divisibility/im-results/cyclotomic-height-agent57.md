# Cyclotomic height filters and sharp generator order in binary characteristic

**Agent 57, 2026-12-13; issue #4273.** Author-level theorem and order bounds. Companion to the Wang homomorphism problem, not an additional original-problem count. Independent review and external novelty assessment pending.

## 1. Statement

Use the notation of [the sharp class-p theorem](class-p-height-agent57.md) (immutable proof blob 972959a6b36b4523b052b7e4a013629773060f34): p prime, s>=1, M>=2 coprime to p, R=Z/MZ, B=<p> in R*, A=1+(p-1)R. A generator U is universal if all normalized polynomial functions on B^s are hom-count profiles modulo M of subgroups of finite direct powers of U, evaluated on abelian p-sources of exponent dividing p^s.

There is a metabelian universal generator of order **p^(s(p-1)+2)**, exponent p^(s+1), and class s(p-1)+1, independent of M. When A differs from B this order is optimal among p-groups with an abelian subgroup of index p. For p=2 it is optimal among ALL finite p-groups. In particular the dihedral group of order 2^(s+2) is universal and has least possible order at every odd M>1. For general p the unrestricted order lies between p^max(p+1,s+2) and p^(s(p-1)+2); the odd-prime lower bound need not be sharp.

If one requires the sharp minimum class p as well as exponent p^(s+1), a second construction gives a universal generator of order at most p^(p*s*(s+1)/2+s+1). For p=2 and obstructed moduli, the exact lower bound on the order with class two is 2^(s^2+2s), so the remaining interval has ratio two. At s=1 and s=2 this lower bound is attained, respectively by D8 and a central product of the Heisenberg groups over Z/2 and Z/4. Thus for s>=2 the separate least-order and least-class optima cannot be attained together in binary characteristic.

## 2. The cyclotomic filter

Let d=p-1 and O=Z[t]/(Phi_p(1+t)), where

    Phi_p(1+t)=p*u(t)+t^d,
    u(t)=1+sum_(k=1)^(p-2) (binom(p,k+1)/p)t^k.

This polynomial is Eisenstein at p (or linear for p=2), so O is an integral domain, free of rank d over Z. Multiplication by t has determinant of absolute value p. Thus the index of t^L O in O is exactly p^L. Each quotient D_L=O/t^L O has t nilpotent, u(t) a unit, and p=-t^d*u(t)^(-1). An element nonzero modulo t is a unit in D_L: its residue in D_L/tD_L=F_p is invertible, and a lift of its inverse can be corrected by a finite geometric sum in the nilpotent ideal tD_L.

For L_j=jd+1 put

    K_j=(D_(L_j),+) semidirect C_p,

with a generator x of C_p acting by sigma=1+t. The identities sigma^p=1 and 1+sigma+...+sigma^(p-1)=0 hold in O by the defining relation. Therefore every element with nonzero actor component has order p: the pth power of (v,x^a), a nonzero modulo p, sums all p translates of v and has zero actor component. An element v of D_(L_j) nonzero modulo t has additive order exactly p^(j+1), since p^j*v is a unit times t^(jd), which is nonzero modulo t^(jd+1). Every element of the base has order dividing p^(j+1).

The map pi:K_j -> F_p^2 taking (v,x^a) to (a,v mod t) is surjective, has abelian kernel tD_(L_j), and blocks precisely the base axis for low-height sources in the following sense. Pull it back along reduction T=(C_(p^j))^2 -> F_p^2, allowing an invertible linear change in F_p^2. The resulting extension has abelian kernel and section over pT. For a finite group N of exponent dividing p^j, a homomorphism f:N->T lifts iff its reduced image does not contain the blocked axis. If it contains a nonzero blocked point, a preimage would have order p^(j+1), impossible. Otherwise its image lies on an unblocked line (or is zero); that line has a section into K_j via any lift of a line generator with nonzero actor component, which has order p. This gives a lift to the pullback. Taking one cover for each mixed line gives exactly the exclusive same-height condition (at most one reduced row nonzero).

For abelian N of arbitrary height, the stronger property needed for older covers holds: if the reduced image lies on one line and all source cyclic generators of order <=p^j have zero reduction, the map lifts. On an unblocked line use its section as before. On the blocked line, use multiples of the primitive element 1 in the base D_(L_j) for the high cyclic generators and zero for the low ones. These lifts commute, and have orders dividing p^(j+1). Together with the prescribed T components they give the required homomorphism.

Multiplication by t^((s-j)d) identifies D_(L_j) with the ideal t^((s-j)d)D_(L_s) because O is a domain, and it intertwines sigma. Hence each K_j embeds in K_s. The latter also contains C_(p^s). Its invariant ideal of length two, with the same actor, is the exponent-p Heisenberg group of order p^3 when p is odd (the ideal is F_p^2 and the action is one Jordan block of length two), and D8 when p=2 (the ideal is C4 with inversion). These are precisely the small groups needed for the cross-height dependence covers in the earlier theorem.

All hypotheses of Sections 3 and 4 of the earlier proof now hold with K_s in place of its original generator: abelian kernels, section over pT, exclusive same-height condition, dependence cross-height condition, and the higher-height rank-one lift property. The same proof gives all normalized polynomials by unit-safe fiber-power normalization, induction on s and top-rank counting. Every pullback, fiber product, and normalizing cyclic factor is a subgroup of a power of K_s. No division by a possible nonunit is introduced.

Its order is p^(sd+2); it is metabelian, with gamma_i(K_s)=t^(i-1)D_(L_s) for i>=2 and class L_s. The exponent is p^(s+1) as above. For p=2, O=Z, t=-2 and K_s=C_(2^(s+1)) semidirect C2 by inversion, the stated dihedral group.

## 3. Necessary root-set conditions and the sharp index-p bound

Write Omega_j(U) for the SET {u:u^(p^j)=1}; this notation does not mean the subgroup generated by that set. Suppose A differs from B. For each 1<=j<=s there exists c in R such that the normalized polynomial 1+c(Z_j-1) takes a value outside B on C_(p^j). Consequently Omega_j(U) cannot be a subgroup for a universal p-group U. Indeed if it were, the corresponding root set in U^r would be a subgroup, and its intersection with every H<=U^r a subgroup of p-power order. The cyclic-source hom count would then belong to B.

In particular U is nonabelian and has exponent at least p^(s+1), so |U|>=p^(s+2). The sharp class-p theorem also gives |U|>=p^(p+1): a nonabelian group of class >=p has at least two generators modulo its derived subgroup and at least p-1 further nontrivial lower central factors. This proves binary optimality immediately.

Now suppose U has an abelian subgroup D of index p. It is normal. If Omega_s(U) is not contained in D, choose x outside D of order dividing p^s; if there is no such x, Omega_s(U)=D[p^s] is a subgroup, which is forbidden. Let alpha be conjugation by x on D, written additively, and t=alpha-1. Since x^p belongs to abelian D, alpha^p=1. The endomorphism t is nilpotent: on D/pD, t^p=0 by the binomial theorem; iteration sends D into p^k D and then zero. Put

    N=1+alpha+...+alpha^(p-1)=p*u(t)+t^(p-1).

The same integral polynomial identity as above gives tN=0, so p*t*u(t)=-t^p, with u(t) an invertible endomorphism. It follows by iterating p*t^k=-t^(k+p-1)*u(t)^(-1) for k>=1 that

    p^(s-1)t^(p-1)=(-1)^(s-1)t^(s(p-1))*u(t)^(-(s-1)).

If t^(s(p-1))D=0 then p^(s-1)N=p^s*u(t). For any 1<=k<p and a in D, the p^s-th power of x^k*a is x^(kp^s) times the additive norm p^(s-1)N(a), regardless of whether the norm is computed with alpha or alpha^k. The first factor is 1. Therefore this element has order dividing p^s iff a belongs to D[p^s]. The inside coset has the same condition. This implies Omega_s(U)=<x>D[p^s], a subgroup (D[p^s] is invariant under alpha), contradiction.

Thus t^(s(p-1))D is nonzero. The t-adic chain is strictly descending until zero, because t is nilpotent; a repeated term would already be zero. Every strict step costs at least a factor p. Hence |D|>=p^(s(p-1)+1) and |U|>=p^(s(p-1)+2). The cyclotomic generator attains equality. This argument uses only the top root-set obstruction and does not require the extension by C_p to split.

## 4. A smaller generator at the simultaneous minimum class and exponent

The construction in Section 2 of the earlier proof can be compressed. Let q=p^j, K=(Z/q)^p with J the forward length-p Jordan block, z=J^(p-1)e_0. Form W=K semidirect C_q with actor x acting by 1+J. Instead of the earlier extension, adjoin central y with **y^p=z** (write z multiplicatively for this identity). This group G'_j is the central product of W and C_(pq), identifying the order-q subgroups <z> and <y^p>. It has order p*q^(p+1), class p, exponent pq. The quotient by K is C_q x C_p, with coordinates x and y. Pull back this quotient map along T=(C_q)^2 -> C_q x C_p by reducing the second coordinate modulo p, after any required basis change.

In normal form k*x^a*y^b (b modulo p) the same norm calculation as in (1) of the earlier proof gives

    (k*x^a*y^b)^q=(q/p)*(a^(p-1)*J^(p-1)k + b*z).

Hence the blocked line is x=0, y nonzero modulo p. Over pT use the homomorphism into <x^p> with y component 0. Over any other line, its image in C_q x C_p lies in the cyclic subgroup generated by (1,b); that subgroup has an order-preserving section given by k*x*y^b with first coordinate of k equal to -b. Higher-height rank-one maps into the blocked line also lift: low generators have y=0 and x divisible by p, so use powers of x^p; high generators use the required product of a power of x^p and a power of y. These all commute. This proves all required lift properties without retaining the extra cyclic coordinate in the target quotient.

Take the central product of G'_1,...,G'_s by identifying <y_j> with the subgroup <y_s^(p^(s-j))> of <y_s>. Each factor embeds, because the imposed central relations identify injectively the smaller cyclic subgroups with subgroups of the largest. Equivalently, in the direct product the relation subgroup consists of arbitrary smaller y_j components with the uniquely cancelling y_s component; it meets every factor trivially. Its order is the product over j<s of p^(j+1). The resulting group U' is metabelian with class p, exponent p^(s+1), and

    log_p |U'| = sum_(j<=s)((p+1)j+1) - sum_(j<s)(j+1)
               = p*s*(s+1)/2+s+1.

It contains the cross-height Heisenberg (or D8) group using x,e_(p-2),z in G'_1, and all required cyclic subgroups. The unchanged induction therefore proves universality at the simultaneously sharp class and exponent. At s=1 use the smaller K_1 of Section 2, whose class is already p.

## 5. Binary minimum-class order lower bound and height two equality

Suppose p=2 and U is universal of class two. For every j<=s the root set Omega_j(U) is not closed. Choose x,y with orders dividing 2^j and (xy)^(2^j) nontrivial. The class-two power formula gives

    (xy)^(2^j)=[y,x]^(2^(j-1)*(2^j-1)).

The commutator has order dividing 2^j by bilinearity, so it has order exactly 2^j. Put V=U/Z(U), and let b:V x V -> Z(U) be the alternating bilinear commutator form. There are v,w killed by 2^j with b(v,w) of order 2^j.

Decompose V into cyclic factors with their exact heights. Pairings involving a component of height <j have order dividing 2^(j-1). A component of height >j of a vector killed by 2^j is divisible by 2 within that factor, so its pairing with any component of the other vector, also killed by 2^j, has order dividing 2^(j-1). Therefore some pairing of exact-height-j components must have order 2^j. If only one such cyclic factor existed all its internal pairings would be zero by alternation. Hence at least two cyclic factors of V have each height j=1,...,s. Moreover the center has an element of order 2^s. We conclude

    |U| >= 2^(2*sum_(j<=s) j+s) = 2^(s^2+2s).

The class-two upper bound of Section 4 is exactly twice this for s>=2. For s=1 equality is D8. For s=2, define H_j (j=1,2) on triples (a,b,c) in (Z/2^j)^3 by multiplication

    (a,b,c)*(a',b',c')=(a+a',b+b',c+c'+a*b').

The quotient to F_2^2 via (a,b) mod 2 has abelian kernel for j<=2: kernel commutators are multiples of 4 and vanish. Its mixed-line primitive elements have order 2^(j+1) by the power formula, and the two unmixed lines have representatives of order 2^j. The pullback along T -> F_2^2 gives the same-height filter: maps with image avoiding the mixed line lift using multiples of one unmixed representative, and maps containing the mixed line cannot lift at height j. Here a source generator with nonzero reduction necessarily has order >=2^j, so these representatives suffice. The high-supported rank-one property follows using one mixed representative of order 2^(j+1), with zero lifts for low generators. The cover splits over pT via the identity H_j component. For cross-height dependence use H_1=D8. Both H_1 and H_2 embed in their central product identifying the order-two center of H_1 with the order-two subgroup of the cyclic order-four center of H_2. Its order is 8*64/2=256=2^8, class two, exponent eight. All cover and normalization hypotheses hold, so the lower bound is attained at s=2. For s>=3 the analogous naive H_j parity quotient has nonabelian kernel; a proof of universality for the resulting order-lower-bound central product is still needed. No claim is made for that case.

## 6. Diagnostics and scope

The exact integer-matrix [diagnostic](../sims/cyclotomic_height_agent57.py) constructs t multiplication in the integral cyclotomic ring, computes Hermite normal forms of t^L, and checks determinant, action, norm, exponent, primitive order and the embedding identities. Across 20 ring cases at p=2,3,5,7 it checks 31,140 vectors (exhaustive when p^L<=10000, otherwise 4000 deterministic samples) and across 12 embeddings checks 7,206 vectors (exhaustive when p^L<=10000, otherwise 500 deterministic samples). All pass; the matrix order and norm identities are checked exactly without sampling. This is supplementary finite evidence. The proof of the unbounded theorem is the algebra above and the pinned prior lifting induction, not extrapolation. Lean end-to-end formalization and independent reviews are pending.

The finite cyclotomic semidirect products are classical maximal-class groups; the contribution here is their use as a universal simultaneous hom-profile generator, the sharp abelian-index-p obstruction, the exact binary generator order, and the smaller sharp-class construction. This does not resolve the unrestricted odd-prime least-order question. It does not change the original Wang problem count.
