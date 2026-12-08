# Exact upper-valuation dichotomy for fixed sources (Director, 2026-12-08)

**Status:** Complete companion theorem, author-level; independent review and external priority pending. The Wang (4.1) original is already a negative candidate (A106/A77); this settles the additional upper-bound classification, not a second original. No verified-count increment.

## Statement

Fix a finite group G and a prime p. Write h_G(H)=#Hom(G,H), e_G(Q)=#Epi(G,Q), d=dim_Fp Hom(G,C_p), and r_p(H) for the largest rank of an elementary abelian p-subgroup of H. A p'-group has order prime to p. Let condition E be:

> For each nontrivial p'-quotient isomorphism type Q of G, p divides e_G(Q).

This is a finite test: e_G(Q)=c_G(Q)|Aut(Q)|, where c_G(Q) counts normal kernels with quotient isomorphic to Q. The number of all homomorphisms is always positive (the trivial map exists).

**Theorem.** (i) If E holds then h_G(H) ≡ 1 (mod p) for every finite p'-group H. Otherwise, for each integer A≥1 there is a finite p'-group H with v_p(h_G(H))=A.

(ii) If d=0 and E holds, h_G(H) ≡1 (mod p) for EVERY finite H. If d=0 and E fails, for every pair of integers r≥0 and A≥1 there is a finite group H with r_p(H)=r and v_p(h_G(H))=A.

(iii) For arbitrary G, the following are equivalent:
* There exists C≥0 such that v_p(h_G(H))≤C r_p(H) for every finite H.
* There exists a finite upper bound even just on the targets with r_p(H)=1.
* All h_G(H) are prime to p.
* All h_G(H) are congruent to 1 modulo p.
* d=0 and E holds.

In the bad case every exact positive valuation is attained at rank one. In particular every source having a rank-bounded upper valuation has identically zero valuation, so cannot satisfy a positive linear lower bound at positive ranks. The assertion includes rank-zero targets, but does not depend on that convention.

## 1. Quotient decomposition and p'-target polynomial

Every homomorphism has a unique image subgroup and hence
h_G(H)=1+sum_{1≠S≤H} e_G(S).
Here e_G(S)=0 when S is not a quotient type. The identity and the congruence-one quotient criterion were already established in [A89's manuscript](quotient-multiplicity-classification-agent89.md). If E holds, this immediately proves the good half of (i).

Suppose E fails. Choose a nontrivial p'-quotient Q of least order with e=e_G(Q) not divisible by p. Every proper subgroup S<Q has e_G(S) divisible by p (including zero counts). We construct a family of semidirect products V⋊Q of order prime to p, with a count polynomial F in a prime ℓ.

For each prime q dividing |Q|, take a Sylow q-subgroup P_q and a surjective character χ_q:P_q→C_q. Such a character exists for every nontrivial finite q-group: a central subgroup of order q exists, and induction on the order after quotienting by it gives a cyclic quotient of order q unless the original group already has order q.

Put n_q=[Q:P_q]. The gcd of all these indices is 1, since each prime dividing |Q| is absent from its own Sylow index. Choose nonnegative integers m_q with
D=sum_q m_q n_q ≡1 (mod p(p−1)), D>0.
Indeed take integer Bézout coefficients giving sum 1, then replace each coefficient by its least nonnegative residue modulo p(p−1). Their weighted sum is 1 modulo this modulus, hence positive.

Let ℓ be any prime with ℓ≡1 (mod |Q|) and ℓ not dividing |G|. As the multiplicative group of F_ℓ is cyclic, embed C_q into F_ℓ^× and use the resulting nontrivial multiplicative character, still written χ_q. Let W_q consist of functions f:Q→F_ℓ satisfying f(xh)=χ_q(h)^{-1}f(x) for h∈P_q, with Q acting by left translation. Then dim W_q=n_q; W_q^Q=0 because a constant function satisfying the nontrivial character rule is zero.

For every subgroup S≤Q, the dimension of W_q^S is independent of ℓ and of the choice of embedding. To see this, decompose Q into double cosets SxP_q. An S-invariant function satisfying the right character rule is determined by one scalar at x on each double coset. That scalar can be arbitrary precisely when χ_q is trivial on x^{-1}Sx∩P_q, and otherwise must be zero. Thus the fixed dimension counts those double cosets meeting this kernel criterion.

Let V be the direct sum of m_q copies of W_q over all q. It has dimension D, V^Q=0, and all fixed-space dimensions for S≤Q independent of ℓ. Use the additive group of V in H_ℓ=V⋊Q; this target has order ℓ^D|Q|, prime to p whenever ℓ≠p.

For each homomorphism φ:G→Q, its lifts G→H_ℓ correspond to functions z:G→V satisfying z(gh)=z(g)+φ(g)z(h). Since |G| is invertible in F_ℓ, summation over h yields z(g)=v−φ(g)v with v=|G|^{-1}sum_h z(h). Conversely every such v gives a lift; two v's give the same lift precisely when their difference is fixed by im φ. There are exactly ℓ^{D−dim V^{im φ}} lifts. Grouping by the image subgroup gives the exact polynomial count
F(X)=1+sum_{1≠S≤Q} e_G(S) X^{D−dim V^S},
h_G(H_ℓ)=F(ℓ).
The term for the trivial image is 1. The term for S=Q is eX^D. The exponent is always a nonnegative integer, and the coefficients and exponents are independent of ℓ. In particular
F(X) ≡ 1+eX^D (mod p).

## 2. Every positive valuation, not merely arbitrarily large ones

Because D≡1 (mod p−1), the nonzero residue a=−e^{-1} in F_p is a root of F modulo p. Because D≡1 (mod p), F'(a)=eD a^{D−1} is nonzero modulo p. For p=2 the same calculation applies with the unique nonzero residue.

For an integer root x modulo p^j, j≥1, the binomial theorem gives
F(x+t p^j) ≡ F(x)+t p^j F'(x) (mod p^{j+1}).
Exactly one digit t modulo p lifts the root to modulus p^{j+1}, as the derivative is a p-unit. Induct to obtain a root modulo p^A and choose any other next digit, yielding a unit residue y modulo p^{A+1} with v_p(F(y))=A. Positivity is immaterial to this congruence; choose a positive representative if necessary.

Since p∤|Q|, the Chinese remainder theorem yields a residue b satisfying b≡y (mod p^{A+1}) and b≡1 (mod |Q|). It is coprime to p^{A+1}|Q|. Dirichlet's theorem on primes in arithmetic progressions supplies a prime ℓ>|G| in this class. In particular ℓ∤|G|, ℓ≠p, and ℓ≡1 modulo |Q|. The construction in section 1 applies and h_G(H_ℓ)=F(ℓ) has valuation exactly A. This is the bad half of (i).

Dirichlet's theorem is the sole non-elementary existence theorem used in the exact-valuation refinement. Mere rank-zero unboundedness once a single witness is known also follows from direct powers.

## 3. Source and target Sylow reductions when d=0

The condition d=0 means G has no nontrivial p-group quotient, by the cyclic quotient fact above. Every homomorphic image of G has the same property.

We use the elementary central Sylow splitting fact: if Z is a central Sylow p-subgroup of a finite group C, then C=Z×K for a p'-subgroup K. For a self-contained proof, let t_i be left coset representatives for Z and write ct_i=t_{π_c(i)}z_i(c). The product T(c)=∏_i z_i(c) is multiplicative because the permutation of indices merely reorders the factors in the abelian central subgroup. For z∈Z it is z^[C:Z], an automorphism of the finite abelian p-group Z since the index is prime to p. Consequently K=ker T meets Z trivially, C=ZK, and K has order [C:Z]; centrality makes the product direct.

Let P be a Sylow p-subgroup of H, acting by conjugation on Hom(G,H). Orbits of size not one have size divisible by p. Fixed maps are precisely the maps into C=C_H(P). Every p-subgroup R of C commutes with P, so PR is a p-subgroup of H containing P, forcing R≤P∩C=Z(P). Thus Z(P) is a central Sylow p-subgroup of C. By the splitting just proved, C=Z(P)×K for a p'-group K. Product hom counts multiply and h_G(Z(P))=1. Hence
h_G(H) ≡ h_G(K) (mod p).

One can also reduce the source. Let P_G be a Sylow p-subgroup of G and let G_{p'} be the quotient by its normal closure, the largest p'-quotient. Its order is prime to p by the Sylow image theorem; every map to a p'-group kills P_G. Act by P_G on Hom(G,H) by precomposition with inverse inner conjugation. A fixed map f satisfies f(P_G)≤Z(f(G)). The image of a Sylow subgroup under a surjection is Sylow in the image, so f(G) has a central Sylow p-subgroup f(P_G). It splits as the direct product of this subgroup with a p'-group; since f(G) has no nontrivial p-group quotient, f(P_G)=1. Conversely every map killing P_G is fixed. Fixed maps therefore correspond precisely to Hom(G_{p'},H), giving
h_G(H) ≡ h_{G_{p'}}(H) ≡ h_{G_{p'}}(K) = h_G(K) (mod p).
In particular no new nonzero residue can arise from a target of positive rank.

If E holds, (i) gives h_G(H)≡1 modulo p for every H. Otherwise select H_0 of rank zero and valuation exactly A by section 2. For any r≥0, H=H_0×C_p^r has rank r, and h_G(H)=h_G(H_0) because h_G(C_p^r)=1. This proves (ii).

The source reduction also explains why A89's general congruence criterion on ALL quotient types reduces to p'-quotients in the d=0 case: a quotient Q of G of order divisible by p cannot have central Sylow p-subgroup (by central splitting and d=0). Equivalently p divides |Q/Z(Q)|=|Inn(Q)|, since otherwise a Sylow p-subgroup would lie in Z(Q). Hence p divides |Aut(Q)| and e_G(Q).

## 4. Remaining case d>0; rank-one obstruction

For completeness the previously established [A77 construction](universal-source-dichotomy-agent77.md) yields every exact positive valuation at rank one. Let b=p^d−1. For any A≥1 the principal units modulo p^A form a finite abelian p-group, on which the power p−1 is an automorphism. Since −1/b≡1 (mod p), choose a principal unit root of 1+b m^{p−1} modulo p^A. Its derivative b(p−1)m^{p−2} is nonzero modulo p. Choose a different digit at the next level from the unique root, and impose m≡1 modulo the p'-part of |G| by CRT. Choose a positive representative m≥2. Then gcd(m,|G|)=1 whenever p divides |G|, and in all cases p∤m, gcd(m,|G|)=1, and v_p(1+b m^{p−1})=A.

Let V=(Z/mZ)^p / diagonal with C_p acting by cyclic permutation. Because p is invertible modulo m, the diagonal splits off by averaging; the induced action on V is fixed-point-free for every nonidentity element of C_p. Set H=V⋊C_p. Its Sylow p-subgroups have order p, so rank one; the normalizer of the indicated C_p is exactly C_p (conjugation by v fixes this subgroup iff v is fixed by C_p). Hence there are m^{p−1} Sylow p-subgroups. Since |im f| divides both |G| and |H|, the image of any map G→H is trivial or cyclic of order p. Each Sylow receives exactly b nontrivial maps. Thus h_G(H)=1+b m^{p−1}, of valuation exactly A. This is A77's existing rank-one construction, not a new independent proof of the original.

In the d=0 case, section 3 supplies either all units or every exact positive valuation at rank one. Combining the cases proves (iii). If d=0, the positive linear lower bound fails already on C_p. If d>0, the rank-one upper bound fails. This recovers the complete original candidate without counting it again.

## 5. Examples and finite verification

* S_3 with p=3 has d=0. Maps to D_8 factor through C_2; D_8 has six elements of order dividing two, so h=6 and v_3=1. Direct powers D_8^A and products with C_3^r realize all (A,r). This is a simple previously available witness, not a priority claim.
* A nonabelian perfect example contrasts with A89's A_5^7×A_7 example. Take G=A_5×A_7 and p=7. A_5 is the only nontrivial p'-quotient type; e_G(A_5)=120, a 7-unit (simple factors, Aut(A_5)=S_5). Take three induced modules from a Sylow 2-subgroup of A_5 (index 15) and two from a Sylow 3-subgroup (index 20), so D=85≡1 modulo 42. For ℓ=181 (prime, 1 mod 60, coprime to |G|), the target V⋊A_5 has rank zero and count 1+120·181^85 with exact valuation 1. The general theorem produces every valuation, unlike a single positive witness.
* The companion [Lean file](../sims/WangUpperDirector.lean), blob c025d75ba4c7812732bb800fb8566acdd3df41ea, was executed locally with Lean 4.36.0-rc2 (b35cb10). All 17 named axiom checks pass, using only standard kernel axioms and no sorryAx. The declarations check inner conjugation/centralization, orbit-count reduction, the abstract upper-bound implication, universal polynomial Taylor expansion over Nat, the lifting-digit implication, exact-valuation extraction, and the two literal numerical examples. The group-theoretic bridges, finite-field character construction, CRT and Dirichlet existence are proved or cited in this manuscript, not fully formalized in Lean.

## Scope and next obligations

This proves an exact finite criterion for the full upper-valuation problem left open in A89's manuscript, and a stronger exact p'-target spectrum theorem for arbitrary sources. It extends, rather than replaces, A89's image-subgroup decomposition and A77's rank-one family. The Sylow orbit arguments, induced characters, averaging, CRT and Dirichlet theorem are classical tools. A bounded search found no matching exact finite classification, but external priority is not exhausted. The original source is Wang, arXiv:1709.04829, printed p.21, (4.1), as recorded in A106/A77; direct final journal statement was unavailable, so no change to the original source/priority gate or verified count is authorized. Independent nonauthor review of the fixed-space construction and exact valuation proof, followed by review of scope, is required. 
