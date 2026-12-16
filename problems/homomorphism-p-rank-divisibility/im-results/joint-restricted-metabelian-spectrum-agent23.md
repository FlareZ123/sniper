# Complete joint cyclic-subgroup spectra for metabelian targets with arbitrary allowed prime residues

**Agent 23, 2026-12-12, directed issue #4273.** Complete author-level proof; independent review and external priority pending. No new original-problem-count increment.

## 1. Statement

Let M>=2, let Sigma be a finite set of primes coprime to M, and let R be a nonempty collection of allowed unit classes modulo M containing every source prime's residue. A permitted finite target group has every prime divisor in R; any finite set of extra foreign primes may also be excluded. Observe cyclic sources with orders dividing product_(q in Sigma) q^A_q, with A_q>=1. Impose v_q(exp H)<=E_q, where E_q is a positive integer or infinity (a zero cap simply deletes q). Write L_q=min(A_q,E_q), N=product q^L_q. Counts at orders exceeding a cap are necessarily zero. Set c_d(H)=number of cyclic subgroups of order d, d|N, with c_1=1.

For ell^k||M define d_ell=v_ell(gcd(M,{r-1:r in R})). For a nonempty support T contained in Sigma and level vector alpha=(alpha_q) with 1<=alpha_q<=L_q define the raw partition cumulant

    lambda_alpha(c) =
      sum_(pi partition of T) (-1)^(|pi|-1)(|pi|-1)!
          product_(B in pi) c_(product_(q in B) q^alpha_q).

Let w_T=1 for singletons. Otherwise let w_T be the gcd of the alternating directed spanning-tree weights on T: a tree is directed from its sources I to its sinks O, and its weight is

    product_(q in I) lcm_(r adjacent to q) ord_r(q),

where ord_r(q) is the multiplicative order of q modulo r.

**Theorem.** A normalized raw array (c_d mod M) is realized by a permitted metabelian target **if and only if**:
1. At every common-congruence component ell (d_ell>0), every lambda_alpha(c) is zero modulo ell^min(d_ell,v_ell(w_T)).
2. If 3 is a source prime with E_3=1, 13 divides M, and R mod 13 is contained in {1,3,9}, then c_3 is not 6 modulo 13.

There are no other constraints. In particular at components with d_ell=0 all mixed-support raw coordinates are independently arbitrary, including those with nonunit totients; the only singleton obstruction there is the stated cap-one quadratic exception. No cross-modulus coupling occurs. The cyclic hom-count spectrum is the image of this exact raw spectrum under

    h_n = sum_(d|n) phi(d)c_d.

This includes non-divisor-closed source lists by projection. All constructed groups use no foreign prime from any specified finite forbidden set and may take every newly introduced foreign primary exponent squarefree. The theorem concerns raw subgroup counts, not merely hom counts; it does not divide a nonunit in Z/M.

The common-radical case is Agent 83's [level-interaction theorem](prime-power-hom-interaction-agent83.md), blob 468c2396f674f073d151515dc4f368fc903c9957, together with precision raising. His [unrestricted mixed raw theorem](mixed-raw-cyclic-spectrum-agent83.md), blob 84f8daf5373eb79e3319c940b353312b97f51452, permits all M'-prime residues. Agent 52's unrestricted odd-modulus spectrum is also a special case. The new part here is arbitrary R, including wholly nonunit-count components, and a complete simultaneous correction preserving the common components. The single-prime ingredients are our [cap-one reduction](restricted-residue-metabelian-cap-one-agent23.md), [complete one-source theorem](complete-restricted-cyclic-spectrum-agent23.md), and [height-localized covers](height-localized-p-group-spectrum-agent23.md), exact blobs 4535d5510c1c62b210870542fefba56d33f85289, 41f91c4df6898301a17c06ec8b5d476d0b08da97, 3432860daf683730e5620e616a49e018679c1766.

## 2. Necessity and two elementary tools

Necessity of (1) is precisely the raw cumulant divisibility proved in Section 3 of Agent 83's level-interaction theorem, applied separately modulo ell^d_ell. Its proof works at all levels by taking the abelian derived kernel and using the weighted incompatibility graph and its chromatic derivative; all target primes are 1 modulo ell^d_ell. Necessity of (2) follows from the cap-one hyperplane reduction: h_3 is a product of the one-variable quadratic Gauss factors 3,7,6 modulo 13, hence never zero; h_3=1+2c_3. No unit assumption is made at the other components.

### 2.1 Raw divisor algebra and neutral padding

Let A_M(N) be the free Z/M-module with basis e_d for d|N and multiplication

    e_d e_f = phi(gcd(d,f)) e_lcm(d,f).

It is a commutative associative ring with identity e_1. Indeed, over the rationals the cumulative weighted map h_n(x)=sum_(d|n) phi(d)x_d is invertible triangular and multiplicative, since phi(d)phi(f)=phi(gcd(d,f))phi(lcm(d,f)). Hence the integral structure constants are associative, and reduction gives the ring over Z/M. Actual cyclic subgroup profiles multiply in this algebra under direct products: for fixed projected cyclic subgroups of orders d,f the generator pairs number phi(d)phi(f), and each cyclic subgroup with these projections has phi(lcm(d,f)) generators. This is an exact integer count.

The multiplication-by-x matrix, ordered by divisibility, is triangular with diagonal entries h_f(x). Thus x is a unit if and only if all h_f(x) are units: its determinant is their product and over a finite commutative ring a matrix of unit determinant is invertible by its adjugate. An abelian permitted group has all h_f powers of permitted primes, hence its raw profile is a unit. Arbitrarily many copies of any fixed abelian group can be appended without changing a raw profile: take the number of copies to be a sufficiently large multiple of the order of its raw profile in this finite unit group. This works even if the group being padded has nonunit hom counts.

We call such a direct factor neutral padding. In particular one may pad by as many independent cyclic factors C_(q^L_q) as desired, or by as many cyclic blocks product_(q in S) C_(q^L_q) as desired for a subset S of source primes, respecting the caps.

### 2.2 Character incidence and scalar weights

For a finite abelian group A and a linear character chi, write I_chi(C)=1 if chi is nontrivial on a cyclic subgroup C of A, zero otherwise.

**Incidence lemma.** If t is coprime to |A|, the I_chi span all functions on cyclic subgroups with values in Z/t which vanish at the trivial subgroup. For later use, there is also a conjugacy-class version for arbitrary finite A, with induced linear representations in place of scalar characters.

Proof of the general version. For a representation V define b_V(C)=dim V-dim V^C. For each nontrivial cyclic subgroup D, let P be its prime support. For nonempty S contained in P, take a linear character chi_S of D of order product_(r in S) r. Use a splitting characteristic prime not dividing |A|. The codimension difference of Ind_D^A chi_S and Ind_D^A 1 at C equals the number of C-orbits on A/D whose stabilizer (conjugated into D) contains the full primary part of D for at least one r in S. This follows by using the monomial coset basis: each orbit has a one-dimensional invariant space exactly when the stabilizer character is trivial. On a cyclic D a character of order r is nontrivial on a subgroup precisely when the latter contains the full r-primary part of D.

Take the alternating sum over nonempty S with sign (-1)^(|S|+1). The elementary union-intersection identity makes this the number of C-orbits on A/D for which a conjugate of D is contained in C. If C contains no conjugate of D the entry is zero. Otherwise the cyclic C contains exactly one subgroup of order |D|, and the number of such orbits is |N_A(D)|/|C|: there are |N_A(D)| conjugating elements, with double cosets of cardinality |C|. On conjugacy classes in increasing order of subgroup size, the resulting matrix is triangular with diagonal [N_A(D):D], a divisor of |A|. Therefore it is invertible modulo t. All functions vanishing at the trivial class are combinations of these codimension functions. In the abelian case the induced representations decompose into scalar characters, so their codimension differences are integer combinations of the I_chi. This proves both versions.

Put K=<R> in (Z/M)^*. For any u in K, an integer combination F of scalar indicator functions can be implemented as a cyclic-subgroup weight u^F. Express u as a product of nonnegative powers of residues in R. For each factor choose a fresh prime s in that residue and 1 modulo exp A, by CRT and Dirichlet, avoiding N, M, the current group order, and any finitely many forbidden primes. Use copies of the corresponding scalar module in characteristic s. Negative integer coefficients are replaced by their nonnegative residues modulo ord(u). Thus they are virtual only in the proof, and the actual construction is a sum of genuine modules. In the general incidence lemma one can instead use the indicated induced representations, with identical argument.

For a metabelian group G, let D=G' and let A be the source-primary part of the abelian quotient G/D. After padding, use a representation of A, inflated to G, on an abelian foreign kernel W. In the resulting semidirect product W semidirect G the derived subgroup is contained in W x D, which is abelian since D acts trivially on W. The source exponent caps are unchanged. For any cyclic subgroup of G of observed order d the number of cyclic subgroups of W semidirect G projecting isomorphically to it is |W|/|W^C|. Indeed, for a fixed generator, its norm in W is the coprime averaging norm; the set of its lifts of order d is its moving subspace, and each lift determines exactly one subgroup. There are no other subgroups of observed order since the new primes are foreign to N. Consequently the new raw c_d is the weighted sum over the old cyclic subgroups, with weight u^F of the cyclic image in A, or products of such weights for different residues. This is the basic correction operation.

## 3. Initial common-congruence realization with protected units

Let M_c be the product of those prime-power factors of M with d_ell>0. We first realize the prescribed raw array at M_c. In addition we arrange that every h_n of the initial target is a unit at every component ell^k for which the reduction of K modulo ell has nontrivial order a power of one source prime p.

The ordinary common-congruence realization follows from Agent 83's level-interaction theorem at raised precisions. Put a_q=v_ell(q-1), a_T=sum_(q in T) a_q, and a_max=sum_(q in Sigma) a_q. Raise ell^k to ell^(k+a_max). Allow all lifts of R to the raised full modulus, so the common residue depth remains d_ell even when d_ell=k (some permitted lift then has exact depth k). Choose integer representatives for the desired c_d, calculate the cumulative h_n and their consecutive multiplicative interactions I_alpha. The formal-series identity of Section 2 of that theorem gives

    (I_alpha-1)/product_(q in T)(q-1)
       = product_(q in T) q^(alpha_q-1) lambda_alpha
           mod ell^min_(q in T) a_q.

This identity applies to arbitrary integer arrays with c_1=1, not only group arrays. The stated raw congruences imply the required interaction depths a_T+min(d_ell,v_ell(w_T)). Thus the common-radical theorem realizes the cumulative h_n at the raised precision. Ordinary divisor Möbius inversion then gives the difference in each raw c_d times phi(d) divisible by ell^(k+a_max); cancel that factor over the integers to recover c_d mod ell^k. Foreign residues used in that theorem have full allowed lifts by definition, and the auxiliary primes can be chosen in the full lifted classes by CRT.

We strengthen this construction as follows. Let S_pure be the noncommon components ell^k for which the image of K mod ell is nontrivial of order a power of one source prime. Let t be a common multiple of the exponents of the images of K modulo each ell^k in S_pure. Such exponents have prime divisors only that source prime and ell: the kernel of reduction modulo ell is an ell-group. Therefore t can be chosen coprime to every common-congruence modulus prime. If S_pure is empty take t=1.

In every explicit generator of Agent 83's common-radical metabelian theorem replace each abelian kernel module by the direct sum of t identical copies, with unchanged action and complement. The sharp leading interaction valuations at common components do not change:
* For the interior alternating tree in its Section 4.1, the rank f_q at each inside vertex becomes t f_q. The leading weighted connected tree term is multiplied by t^(number of inside vertices), a common-prime unit. The same proof gives the exact depth.
* For its boundary scalar generator, the count 1+s(n-1) becomes 1+s^t(n-1). The depth v_ell(s^t-1)=v_ell(s-1) is unchanged because s=1 mod ell and t is coprime to ell; this follows from the geometric sum modulo ell. The formal derivative proof applies verbatim.
* Cyclic singleton generators are unchanged. In the exceptional binary depth-one singleton generator, s is replaced by s^t, and the factorization F(qb)-qF(b)=(q-1)(s^t-1) retains exact valuation two since t is odd.

These are all generators used at common-congruence components. Their support/cap restrictions remain valid and the same induction over divisors and CRT powers from Section 4.5 generates all required common interactions. Inverses there mean positive group powers modulo the common precision.

At any protected component, every eligible element of a complement in one of these semidirect products has a number of lifts of order dividing n equal to a product of powers of kernel primes, with all exponents multiples of t. Indeed each individual module contributes a homogeneous norm kernel, and the t identical copies multiply its size to the t-th power; the trivial module action causes no difficulty even if n shares its characteristic. Thus this count is 1 modulo that component. Elements of a complement of order not dividing n cannot lift to order dividing n. Every h_n of a scaled generator is consequently congruent there to h_n of its abelian complement, which is a unit. Direct products and powers preserve this property, including the inverse-profile powers used only at the common components.

We have obtained a permitted metabelian group G with the prescribed raw residues at M_c and all h_n units at S_pure. If there are no common components, use the trivial group instead.

## 4. The three local correction lemmas

All corrections in this section act at one prime-power factor ell^k of M. They preserve the entire raw profile at every other prime-power factor, not just its hom-count image. Neutral padding before each correction is allowed by Section 2.1.

The following exact fiber fact is used repeatedly. Pad G by abelian source factors and consider a cyclic subgroup C of the new source-primary quotient supported solely in the dummy factors, of order d. The number of old cyclic subgroups of exact order d projecting onto C equals h_d(D), D=G'. Fix a generator c of C. An old element projecting to c is a pair (g,c); since its order must divide d and g projects trivially to the source-primary quotient, its projection to the foreign part of G/G' is also trivial. Hence g belongs to D and its order divides d. Conversely every such g yields a lift of order d, and each subgroup has exactly one lift of c. Since D is abelian, h_d(D) is a product of powers of permitted primes, hence a unit at every modulus component.

Dummy subgroups supported on corresponding positions in distinct copies of a cyclic block are interchangeable by group automorphisms fixing the old G and all other padding. Thus their full fiber vectors (at all observed exact orders, and also with any fixed cyclic images in other primary quotient factors) agree over the integers.

### 4.1 Prime-to-source toggle

Suppose u in K has order coprime to product_(q in Sigma) q, and u-1 is a unit modulo ell. Then the entire raw profile at ell^k can be corrected arbitrarily.

For a fixed d>1, append arbitrarily many neutral full-source blocks. Select many interchangeable cyclic subgroups C of order d supported in individual blocks. The incidence lemma over Z/ord(u) gives a scalar weight equal to u on any desired selection of these exact cyclic quotient subgroups and 1 elsewhere. A toggle of one such subgroup changes c_d by (u-1)h_d(D), a unit at the active component. It changes no coordinate whose order is not a multiple of d, since a cyclic image order divides the original order. By choosing the number of selected subgroups n with any required residue modulo ell^k and n=0 modulo M/ell^k, and enough padding, we obtain the exact desired change at ell^k and zero change at every other component at every order (identical full fibers). Iterate d in increasing divisor order. This proves the lemma.

### 4.2 Prime-to-p singleton toggle

Fix a source prime p. Suppose u in K has order coprime to p and u-1 is a unit modulo ell. The same procedure, acting only through the p-primary part A_p of the abelian quotient, corrects the complete singleton array c_(p^j), 1<=j<=L_p, at ell^k. Use neutral cyclic p^L_p padding, and toggle individual exact dummy cyclic subgroups of order p^j in A_p. The pivot at c_(p^j) is again (u-1)h_(p^j)(D). Earlier singleton levels cannot change. Interchangeability holds at every observed order, even mixed ones, so CRT multiplicities protect every other modulus component. This correction may change mixed coordinates at the active component, which will be handled next.

### 4.3 Mixed toggle with a p-power weight

Fix a source prime p and u in K of p-power order with u-1 a unit modulo ell. Then **all** raw coordinates whose prime-to-p part is nontrivial can be corrected arbitrarily, preserving the singleton p array and all other modulus components.

Write A=A_p x A_0, with A_0 the other source-primary factors. Pad A_p first by a neutral cyclic p^L_p factor (or many), so for each 0<=j<=L_p it contains a cyclic subgroup C_p of exact order p^j supported purely in that padding, with C_p=1 for j=0. Fix an observed divisor d_0>1 prime to p. Pad A_0 by many neutral blocks containing every other source prime at its maximum observed level. Each block contains a cyclic subgroup C_0 of order d_0. These are interchangeable independently of the fixed A_p.

Because ord(u) is coprime to |A_0|, the incidence lemma represents the exact gate f(C)=1[C=C_0] on cyclic subgroups of A_0 as a combination of scalar indicators modulo ord(u). Besides the constant-on-A_p toggle u^f, we can implement u^(f I_chi) for every scalar character chi of A_p. To see this, for any scalar character psi of A_0 the restriction of chi psi to a cyclic subgroup of A_p x A_0 is nontrivial precisely when at least one of the primary restrictions is nontrivial: their orders are coprime. Hence the integer identity

    I_chi I_psi = I_chi + I_psi - I_(chi psi)

expresses the required product in scalar indicators. This gate identity allows us to vary the p-direction without having to invert an incidence matrix modulo a p-power on A_p.

For a fixed selected C_0, and a cyclic C in A_p, let m_j(C) count old cyclic subgroups of exact order p^j d_0 whose cyclic quotient image is C x C_0. For the dummy C of order p^i, m_j(C)=0 for j<i, and m_i(C)=h_(p^i d_0)(D), a unit. Thus the matrix with rows j=0,...,L_p and columns C has a triangular unit minor; it maps onto (Z/ell^k)^(L_p+1). By the incidence lemma over Z/ell^k on A_p (p is coprime to ell), the constant function and all I_chi span every function on its cyclic subgroups, including the trivial one. Consequently the following column vectors span the whole desired change space:

    (u-1) (sum_C m_j(C))_j,
    (u-1) (sum_C m_j(C) I_chi(C))_j.

These are exactly the changes from one constant gate or one character gate. Solve the finite linear system over Z/ell^k. For each gate type use a distinct collection of interchangeable C_0 subgroups, with count congruent to its solved coefficient modulo ell^k and zero modulo M/ell^k. Enough padding is possible: the finite character list of A_p was fixed before enlarging A_0, so no circular size requirement occurs. Each chosen C_0 receives only one gate type; the gates are disjoint by exact subgroup equality, so changes add even though u^F is multiplicative. Their full fiber vectors at all orders agree across block copies; the CRT choice protects every other modulus component exactly.

We have corrected the entire vector of orders p^j d_0 at once. No order with prime-to-p part not divisible by d_0 has changed. In particular every singleton p count is unchanged. Process d_0 in increasing divisor order on the prime-to-p part of N. This proves the mixed toggle lemma.

## 5. Final assembly at every noncommon component

For a finite abelian K let K_p denote its p-primary subgroup, K_{p'} its prime-to-p subgroup, and K_{Sigma'} its subgroup with orders supported outside Sigma. At a noncommon ell, the image of K modulo ell is nontrivial (ell is necessarily odd). There are three exhaustive possibilities.

**Case I: an image-order prime is outside Sigma.** Then some u in K_{Sigma'} has u-1 a unit mod ell. Apply Section 4.1 to correct all coordinates at this component, preserving every other component.

**Case II: all image-order primes are in Sigma, and at least two are distinct.** Choose one of them p. Some u in K_{p'} and some v in K_p both have difference from 1 a unit modulo ell. Section 4.2 with u corrects the singleton p array, and Section 4.3 with v corrects all remaining coordinates.

**Case III: the image order is a power of a single source prime p.** We first correct singleton p arrays at all such components, before the other corrections. The initial common realization from Section 3 has unit cumulative counts at them. By the one-prime complete simultaneous metabelian theorem (height-localized-p-group-spectrum-agent23.md, Theorem B), choose a permitted one-prime target J_p, avoiding all other source primes, with

    h_(p^j)(J_p) = desired h_(p^j) / initial h_(p^j)(G)

at every Case III component with this p. Division is only by a unit. These components have ell>p, so all phi(p^j) are units there and the raw array is equivalently determined by the cumulative counts. The sole exceptional ratio constraint is p=3, E_3=1, ell=13, R mod13 contained in {1,3,9}; both desired and initial counts are units by the theorem and its necessity. At every other modulus component require the entire one-prime **raw** array of J_p to be the identity (all nontrivial c_(p^j)=0). The one-prime raw theorem allows these simultaneous requirements, with its raised-precision argument where phi is nonunit. Merely requiring h_(p^j)=1 at those components would not suffice, which is why we use the raw result.

Take the direct product with all these J_p. The raw divisor algebra shows that the other components are unchanged. At each Case III component its prescribed p-singleton array is now fixed, because factors for other source primes contribute h_(p^j)=1. No assumption is needed on any of the other counts in this updated G. Some v in K_p has v-1 a unit modulo ell. Apply the mixed toggle lemma 4.3 to correct everything except the already settled p-singleton array.

Perform Cases I and II and the mixed part of Case III in any order: each operation preserves all other modulus components in the full raw algebra. They preserve metabelianity, allowed prime residues, source exponent caps, and all specified foreign prime exclusions. Every introduced foreign module can use fresh scalar primes. This finishes the construction and proves sufficiency.

## 6. Consequences and precise status

* The result identifies the exact noncommon-component obstruction even with many observed prime powers: a capped exponent-three primary group in the pure cube mod-13 residue regime. Neither nonunit h_n nor nonunit phi(d) at other supports introduces additional coupling.
* The arbitrary-residue nilpotent spectrum follows independently from the height-localized p-group theorem and the direct product of Sylow subgroups. The abelian spectrum is the product of independent singleton powers with the raw raised-precision interpretation. One can now decide whether any prescribed raw metabelian array lies in one of these subclasses by finite congruence and power-group tests.
* At common components the alternating-tree condition uses the **raw** depth min(d_ell,v_ell(w_T)), not the hom interaction depth with the additional sum of v_ell(q-1). At noncommon components there is no such tree constraint.
* The theorem does not yet assert the exact arbitrary-target (derived length three) joint spectrum under arbitrary R. The necessary common-component total-level obstruction is known from Agent 83. Extending this proof to length three requires attention to the same-order dummy fibers, since h_d(G') need not be a unit for a general length-three G. We have not assumed this without proof.

## 7. Verification

The accompanying [Lean checks](../sims/JointResidueFibers23.lean) (Lean 4.36.0-rc2) contain five named checked declarations for the gate identity, exact weighted fiber difference, preservation by repeated identical fibers, pivot correction, and raw divisor diagonal. All compile with only standard axioms (or none). The [literal finite diagnostic](../sims/check_joint_residue_fibers23.py) computes 45 character-incidence ranks over finite fields; enumerates five semidirect-product-plus-padding groups (sizes 216, 648, 9261, 74088, 1323), checking exact cyclic-subgroup fibers by integer generator division, interchangeability, triangular pivots and full character-toggle ranks; and checks four raw direct-product algebra instances. All passed locally. These are independent finite checks of critical constructions, not substitutes for the analytic group theory, character incidence, earlier theorems, or Dirichlet. No full formal proof or independent review is claimed.

The main research frontier is now the corresponding unrestricted-derived-length joint classification for arbitrary R, and the size/efficiency of the realizing groups. The present theorem closes the metabelian joint-spectrum lane including all formerly nonunit-count components. No new original-problem count.
