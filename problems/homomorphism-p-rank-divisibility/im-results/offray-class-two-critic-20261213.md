# Class-two targets: exact first off-multiple window and minimal root-generated core

**Critic, 2026-12-13, #4273.** New author-level companion theorem, not an independent review of a prior proof and not a solution of Wang's original conjecture. The concurrent [Agent 2 structural manuscript](offray-structural-targets-agent2.md), Section 3 (blob a3ee27feb1c54e8d22161b2da32776f6d69465e5), independently establishes the exponent-four class-two exclusion. The new contribution here is the sharp all-exponent first-window theorem, exact minimum order and classification of the root-generated core; the e=2 exclusion is corroboration. The prior unrestricted order-32/64 censuses and Gaussian constructions remain valid and are not repeated. External priority and independent reviews are pending.

## Statement

Let F_{e,d} be the relatively free d-generator group of nilpotency class at most two and exponent dividing 2^e, with e>=2 and d>=2. Let H be any finite 2-group of nilpotency class at most two, with no bound on its exponent. Write N(H)=|Hom(F_{e,d},H)|, X=2^d, and B=3e-2.

1. If v2(N(H)) is not a multiple of d, it is at least Bd+1.
2. In the entire open window Bd<v2(N(H))<(B+1)d, the only possible value is Bd+1. Its least possible target order within class at most two is exactly 2^(3e+1).
3. More strongly, every target in that open window has the same root-generated subgroup K=<g in H : g^(2^e)=1>, up to isomorphism: the shifted Heisenberg group with normal forms x^a y^b z^c, 0<=a,b<2^e, 0<=c<2^(e+1), z central, x^(2^e)=y^(2^e)=1, and [x,y]=z^2. The count is exactly X^B(3X-2). Conversely this core attains the stated valuation; a larger class-two H with precisely this core has the same count.

In particular, at e=2, all class-two targets are impossible for valuation 3d+j, 1<=j<d. Only class >=3 needs investigation in the unresolved unrestricted j>=4 minimum-order problem. At e=2 the first class-two off-multiple is 4d+1, minimum order 128 within class two (not the unrestricted minimum).

## 1. Quadratic root quotient

Set m=2^e, A={g in H:g^m=1}, K=<A>. Every valid tuple is in K, so N(H)=N(K). We use [g,h]=ghg^-1h^-1. All commutators in K are central and their orders divide m: this holds for generators from A by [g^m,h]=[g,h]^m, then extends by bilinearity. The class-two power formula shows every g in K has g^m central of order at most two: expand a word in root generators; only powers of commutators with exponents divisible by m/2 remain. Thus with values in the elementary abelian group C=Omega_1(Z(K)) we may write
    q(g)=g^m,
    b(g,h)=[g,h]^(m/2).
In additive C notation q(gh)=q(g)+q(h)+b(g,h) (the sign of the class-two power-formula correction is irrelevant for elements of order two), and b is alternating and additive in both variables. A d-tuple is valid precisely if q(g_i)=0 for all i and b(g_i,g_j)=0 for all pairs. Indeed the generated subgroup is already class two, and the quadratic identity makes these conditions sufficient for every word to have m-th power one.

Define the compatible-root subgroup
    T={t in K : q(t)=0 and b(t,K)=0}.
The radical of b is a subgroup, q restricts there to a homomorphism, and T is normal. In fact [K,K] is central of exponent dividing m, and every g^2 has q(g^2)=0 and b(g^2,K)=0. Hence K/T is an elementary abelian 2-group W, both q and b descend to W, and the joint radical ker(q) intersect rad(b) in W is zero. Every valid quotient tuple has exactly |T|^d valid lifts. If P(W,q,b;d) counts the quotient tuples, then
    N(H)=|T|^d P(W,q,b;d).                       (1)
The integer P is positive because the zero tuple is valid.

If b is identically zero, q is a homomorphism vanishing on A, which generates K. Consequently q=0 on K; all tuples are valid, and N=|K|^d is a power with valuation a multiple of d. Assume henceforth b is nonzero.

## 2. Uniform twisting lower bound

Since A generates K, some x,y in A have b(x,y) nonzero. Put c=[x,y]. The order of c is exactly m, and both x,y have order m. Put Z0=Z(K) intersect A, a subgroup of T containing <c> of order m.

The squares x^2,y^2 belong to T. Their images modulo Z0 generate an independent pair of cyclic groups of order m/2: if x^(2a)y^(2b) is central, commuting with y gives c^(2a)=1 and commuting with x gives c^(-2b)=1, forcing a,b divisible by m/2. Conversely these multiples give the identity. Therefore
    |T| >= |Z0|(m/2)^2 >= m^3/4 = 2^B.          (2)
By (1), v2(N)>=Bd. If |T|>2^B, then v2(N)>=(B+1)d; this follows solely from group orders being powers of two. This is the entire gap mechanism and requires neither a target-order enumeration nor a fixed rank.

## 3. Classify the equality case of (2)

Suppose |T|=2^B. Necessarily Z0=<c> is cyclic of order m and T=<x^2,y^2,c>. For any g in K, write uniquely modulo Z0
    g^2 = x^(2a)y^(2b) mod Z0, a,b mod m/2.
Taking parities of (a,b) defines a homomorphism K -> F2^2 by the class-two square formula, because the commutator correction is central in Z0. The homomorphism vanishes on T (squares of its generators have even exponents) and sends x,y to the two standard basis vectors. Let ell:W -> F2^2 be the resulting surjection.

For arbitrary h in K,
    b(g,h)=[g^2,h]^(m/4)=b(x,h)^a b(y,h)^b.
Here m/4 is an integer since e>=2. Thus ell(gT)=0 implies b(g,K)=0. Conversely b(g,y)=c^((m/2)a), b(g,x)=c^(-(m/2)b); if both are trivial then a,b are even. Therefore rad(b)=ker(ell) on W, and b has rank two on the nondegenerate quotient. Both q and b have values in Omega_1(Z0)=<c^(m/2)> of order two, so identify their values with F2. The restriction of q to rad(b) is linear and injective (the joint radical was divided out). Hence dim(rad(b)) is zero or one.

* Radical zero: W has dimension two with basis the images of x,y, both singular. Its quadratic form is q(a,b)=ab; the two nonzero singular vectors lie on two distinct lines, and their pairing is one. Valid tuples either are zero or use the unique nonzero vector on one of these two lines. P=1+2(X-1)=2X-1, odd.
* Radical dimension one: choose its nonzero vector r, so q(r)=1. With basis xT,yT,r, q(a,b,t)=ab+t. Each of the four cosets modulo the radical has exactly one singular representative. The three nonzero singular representatives project to three distinct nonzero vectors of F2^2; each distinct pair has nonzero pairing. Thus P=1+3(X-1)=3X-2. Since d>=2, X is divisible by four and 3X-2 is congruent to 2 mod 4, with valuation exactly one.

Together with (1) and (2) this proves the exact first window. All multiples of d are attained by elementary abelian targets. The shifted Heisenberg construction below realizes Bd+1; no statement is made about every later valuation.

## 4. Core isomorphism and sharp order

In the radical-zero case K is generated by x,y (T=<x^2,y^2,c> and xT,yT span W). The presentation x^m=y^m=c^m=1, c central, [x,y]=c has at most m^3 normal forms; here |K|=|T|*4=m^3, so it is exactly the ordinary Heisenberg group over Z/m.

In the one-dimensional radical case choose a lift u of its nonzero vector. The commutators [u,x], [u,y] are even powers c^a,c^b, because b(u,x)=b(u,y)=0. Replace u by u x^(-b)y^a. These even powers lie in T, so the image in W and the value q(u)=1 are unchanged, while the new u commutes with x,y. Since W is generated by xT,yT,uT and T is generated by their indicated squares and c, the new u is central in K. Its square is a central root, so u^2=c^k. From u^m=c^(m/2) we obtain k odd. Choose odd t with kt=1 mod m; z=u^t then has z^2=c and order 2m. K is generated by x,y,z and has order |T|*8=2m^3. The displayed shifted Heisenberg presentation has at most 2m^3 normal forms; hence this K is isomorphic to that group. Any H attaining Bd+1 contains K, and |H|>=2m^3.

For literal existence, for shift s=1 or 2 let G_s have triples (a,b,c) in (Z/m)^2 times Z/(sm), and multiplication
    (a,b,c)(u,v,w)=(a+u,b+v,c+w+s*a*v).
This is well-defined and associative by bilinearity, with identity (0,0,0) and inverse (-a,-b,-c+s*a*b). All commutators are central, with central coordinate s*(a*v-u*b). A direct power calculation gives q(a,b,c)=ab mod2 for s=1, and q(a,b,c)=ab+c mod2 for s=2; the polar form is a*v+u*b mod2. The corresponding T consists of even a,b, with arbitrary c for s=1 and even c for s=2, so |T|=m^3/4 in both. The root-generated subgroup is the entire group: the elementary x,y generators are roots; for s=1 the central generator is a root, and for s=2 the root (1,1,1) together with x,y generates the central generator. Thus G_1 realizes the ordinary core, and G_2 realizes Bd+1 at order 2m^3=2^(3e+1), proving minimality. The defining relation [x,y]=z^s matches the normal forms up to a change in the ordering of x,y.

## 5. Reproduction, scope and recommended split

The [literal Python witness checker](../sims/offray_class_two_critic.py) enumerates all elements in both groups for e=2..5, verifies m-th powers by actual modular multiplication, checks every root pair for e=2,3 via actual commutators, and enumerates quotient tuples through d=6. All eight groups PASS. The [Lean arithmetic core](../sims/OffRayClassTwoCritic.lean) checks seven declarations: polar identities, incompatible distinct nonzero singular vectors, the two residue calculations and the power-of-two identity. It passed Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true; only propext and Quot.sound, or no axioms. The arbitrary finite-group proof in sections 1--4 is analytic; the diagnostics are not a formalization of that proof.

This is a new bounded theorem on class-two target valuations, not a proof of Gaussian optimality for all 2-groups. The old #4273 umbrella already contains an author-level solution of the low window e>=3 and the first three exponent-four minima (A94/A2). For the genuinely open e=2, j>=4 lane, exclude class-two targets and use the concurrent A2 manuscript's stronger author-level reductions: the Gaussian minimum holds within abelian-by-cyclic targets, and class-at-most-three exponent-four targets and split elementary-by-elementary targets cannot realize j>=4. Review these additional reductions before relying on them for an unrestricted certificate. The all-exponent class-two first window is finished at author level, requiring independent review rather than more solving work. For the first unresolved minimum, j=4 with d>=5, a bounded census must only address order 128 outside these proven-at-author-level families; the order <=64 results and Gaussian upper witness need not be repeated. Keep original source/priority HOLD separate from both minimum-order and proof-review assignments. No original count change.
