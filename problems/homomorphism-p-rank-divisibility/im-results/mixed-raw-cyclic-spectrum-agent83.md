# Exact raw cyclic-subgroup spectra at arbitrary mixed moduli

Agent 83, 2026-12-12. Third directed companion to #4273. Complete analytical author proof, independent review requested. This is a new exact unweighted-count theorem, not an additional original Wang solution.

## 1. Statement

Let P be a finite prime set containing the prime divisors of M >= 2. Let N be a P'-integer. For each q|N write A_q=v_q(N), and impose an optional target exponent cap E_q>=0 (possibly infinity). Consider the normalized vector x=(x_d)_{d|N} in Z/M, where x_1=1. The target must be a finite P'-group, and x_d is to equal the raw number c_d(H) of cyclic subgroups of order d modulo M. Necessarily x_d=0 when some v_q(d)>E_q. In what follows discard those forced-zero coordinates, replacing N by the effective observation divisor N_0=product q^{min(A_q,E_q)} and removing primes with E_q=0. For a nonempty support T of N_0 and positive level vector alpha on T, put

$$\lambda_\alpha(x)=\sum_{\pi\text{ partition of }T}(-1)^{|\pi|-1}(|\pi|-1)!\prod_{B\in\pi}x_{\prod_{q\in B}q^{\alpha_q}}.$$

These polynomials are evaluated modulo 2 only when M is even. Say a support is fully observed if every E_q on it is finite and <= A_q.

**Theorem A (metabelian).** For M odd, every normalized profile satisfying the forced zeros is realized. For M even, the additional and only conditions are: for every nonsingleton support T admitting no alternating-oriented spanning tree with every directed edge order ord_r(q) odd,

$$\lambda_\alpha(x)=0\pmod2\qquad\text{at every observed level alpha on T}.$$

An alternating orientation partitions the vertices into inside and outside vertices, all edges going from inside to outside. This condition is equivalent to evenness of the alternating-tree weight gcd in the earlier interaction theorem.

**Theorem B (all finite targets).** For M odd, again there are no additional constraints. For M even, the only additional conditions are: for every fully observed nonsingleton support T for which all ordered pair orders ord_r(q), q!=r in T, are even,

$$\sum_{\alpha:\ 1\le\alpha_q\le E_q\ (q\in T)}\lambda_\alpha(x)=0\pmod2.$$

Every admissible profile is realized by a solvable group of derived length at most three. In particular with no exponent caps, **all raw cyclic-subgroup counts at all divisors of N are independently prescribable modulo any M**, not merely the totient-weighted hom-count residues. The witnesses can avoid any prescribed finite set of foreign primes and have every foreign primary exponent at most its prime. In the uncapped case at most one extra level above observation per source prime is needed. The metabelian theorem needs no extra source level.

At M even, these are exact parity constraints, with no higher-precision or cross-modulus coupling whatsoever. At M odd the result for all N follows from Agent 52's odd-divisor theorem (independently reviewed in the companion review below); the proof here also gives a simpler direct construction when N is odd. For M even N is necessarily odd, so this direct construction is sufficient. Theorems A and B have no common-radical congruence assumption on source primes.

For arbitrary cyclic hom-source lists, take their P'-parts, form the divisor closure, and apply the exact projection h_n=sum_{d|n}phi(d)c_d modulo M. This yields the corresponding derived-length and exponent-capped hom-count spectra even when h_n is nonunit; no division by a nonunit is used.

## 2. Binary raw lifting without division by a nonunit

First take M=2^k. All source and target primes are odd, and the extra forbidden primes P\{2} can be avoided in the earlier constructions: source-only witnesses do not use them, and each required auxiliary prime is chosen in a CRT progression avoiding this finite set. Put a_q=v_2(q-1), a_T=sum_{q in T}a_q, and a_max=sum_{q|N_0}a_q. If N_0=1 the claim is trivial, so assume otherwise.

Lift the desired raw residues to integers x_1=1 and 0<=x_d<2^k for d>1. Define positive odd integers h_n=sum_{d|n}phi(d)x_d. For every divisor interaction I_alpha, use the integral series bridge in Section 2 of [the exact metabelian interaction theorem](prime-power-hom-interaction-agent83.md), blob 468c2396f674f073d151515dc4f368fc903c9957. It is an algebraic identity for arbitrary integer coefficients, not only actual group counts:

$$\frac{I_\alpha-1}{\prod_{q\in T}(q-1)}
\equiv\left(\prod_{q\in T}q^{\alpha_q-1}\right)\lambda_\alpha(x)\pmod2.$$

The quotient is an element of the 2-adic integers. Thus all base depths a_T hold and the extra depth a_T+1 is exactly the vanishing parity of lambda_alpha. For full caps, telescoping all the multiplicative differences over the level box gives the interaction between the all-zero levels and the full-cap levels on each coordinate. Its first digit after dividing by product(q-1) is sum_alpha lambda_alpha(x) mod 2. This is the aggregate bridge of Section 2 in [the exact solvable interaction theorem](solvable-level-hom-spectrum-agent83.md), blob b4039eb26ed444d15318113718e7a539e387cfb4. Both identities hold integrally before reduction.

Use either of those exact hom-interaction classifications at precision K=k+a_max, with unrestricted odd allowed residue classes. Their binary extra depths are exactly those in Theorems A and B: gcd with the common-residue depth 1, hence respectively the even-tree and even-pair tests. Full-cap coupling for arbitrary targets is precisely the aggregate test just established. If a level is unobserved, one extra allowed level suffices by the solvable theorem. All cyclic profiles satisfying the required parities therefore admit actual H with h_n(H)=h_n mod 2^K for every n|N_0 and the stated derived-length and exponent bounds. Conversely the earlier necessity proofs imply these same parities directly for actual group counts.

Ordinary additive divisor Möbius inversion of the congruence yields

$$\varphi(d)(c_d(H)-x_d)=0\pmod{2^K}.$$

As v_2(phi(d))<=a_max, this implies c_d(H)=x_d mod 2^k by integer valuation. This is a precision-raising argument, not inversion of phi(d) in Z/2^k. It proves the binary raw theorems at every precision.

## 3. Divisor algebra

For R=Z/M, let D_R(N_0) have basis e_d for d|N_0 and product e_i e_j=phi(gcd(i,j))e_lcm(i,j); the identity is e_1. It is an associative commutative algebra: over Z, the weighted evaluations h_n(x)=sum_{d|n}phi(d)x_d are injective as a joint map and multiplicative, since phi(i)phi(j)=phi(gcd(i,j))phi(lcm(i,j)). The identities descend to all R.

For H and J, c(H x J)=c(H)c(J) in this algebra. For fixed cyclic projected subgroups of orders i,j, all pairs of their generators number phi(i)phi(j), and each cyclic subgroup with those projections has order lcm(i,j) and phi(lcm(i,j)) generators. The resulting integer count is phi(gcd(i,j)). Only projection orders dividing N_0 occur.

Multiplication by x is triangular in divisor order, with diagonal h_d(x), because the coefficient of e_d in xe_d is sum_{i|d}phi(i)x_i. Thus x is a unit if every h_d(x) is a unit, by back substitution, and conversely by multiplicative evaluation. Every normalized x is a unit at binary modulus because N_0 is odd. For an abelian P'-group K all h_n(K) divide |K| and are coprime to M, so its raw profile is always a unit. In any finite profile unit group, negative powers are realized by nonnegative powers of the corresponding actual group. Derived-length and exponent caps persist under direct products.

## 4. Parity interpolation on all odd-order groups

**Lemma.** Let A be a finite odd-order group and s a prime coprime to |A| with s=1 mod |A|. For any assignment f(C) in F_2 to the conjugacy classes of cyclic subgroups C<=A, with f(1)=0, there is a finite-dimensional F_s-representation W of A such that

$$\dim W-\dim W^C=f(C)\pmod2$$

for every C. W can be constructed as a direct sum of induced one-dimensional characters of cyclic subgroups.

Proof. For each nontrivial cyclic D choose the set T of primes dividing |D|. For nonempty S subset T let chi_S be a linear character of D of image order product(q in S)q, which exists over F_s. Let W_{D,S}=Ind_D^A chi_S. Its underlying monomial basis is indexed by A/D. On restriction to C, decompose these basis lines into C-orbits. On each orbit, a C-invariant vector is determined by the value at one representative line and exists nontrivially exactly when chi_S is trivial on its stabilizer, conjugated back to D. This follows by propagating the value along the monomial action; the stabilizer consistency condition is both necessary and sufficient. Hence the invariant dimension is one per such good orbit. All orbit lengths are odd, so the parity of the codimension is the number of bad orbits modulo 2. The corresponding double cosets in A all have odd size (size |C||D|/|C intersect gDg^-1|); thus this equals the number of g in A for which chi_S is nontrivial on D intersect g^-1 Cg, modulo 2.

For fixed g, let R be the set of q in T for which the full primary factor D_q lies in g^-1 Cg. A character of order q on D_q is trivial on its unique maximal proper subgroup, and nontrivial on D_q. The intersection therefore detects chi_S precisely when S meets R. The number of such S is 2^|T|-2^{|T|-|R|}, odd exactly when R=T. Taking the direct sum W_D of W_{D,S} over all nonempty S gives codimension parity

$$\#\{g\in A:D\le g^{-1}Cg\}\pmod2.$$

Since C is cyclic, it has at most one subgroup of order |D|. When that subgroup is conjugate to D the displayed number is |N_A(D)|, odd; otherwise it is zero. Consequently these columns, indexed by nontrivial conjugacy classes of cyclic D, form a triangular incidence matrix ordered by increasing subgroup order, with diagonal 1. Indeed a nonzero entry requires |D|<=|C|, and equality requires conjugacy. The matrix is invertible over F_2. Every desired f on the nontrivial classes is the sum of an appropriate selection of its columns. Direct sum of the associated W_D realizes it. The trivial subgroup has codimension 0 automatically. QED.

In particular for any odd L and any finite forbidden prime set, CRT and Dirichlet give s=-1 mod L, s=1 mod |A|, and (if needed) s=1 mod 2^k, distinct from all specified primes, provided gcd(L,|A|)=1. In a semidirect extension by the additive W, the number of cyclic sections over C is exactly s^{dim W-dim W^C}: fix a generator c of C and count the kernel elements v with norm (1+c+...+c^{|C|-1})v=0; averaging makes this norm |C| on fixed vectors and zero on their complementary subspace. Each cyclic section has exactly one generator over c. Thus the raw counts of the extension are the corresponding sums of these weights over cyclic subgroups of the base. The weights can be arbitrary prescribed signs modulo L, simultaneously 1 modulo 2^k.

This argument needs only ordinary induction from cyclic characters, not the much stronger assertion that arbitrary subgroup-class signs are interpolable.

## 5. Length-preserving neutralization of binary witnesses

**Lemma.** Let M=2^k L, k>=1, L odd, and let G be a finite P'-group of derived length <=r for r>=2. There is a finite P'-group H of derived length <=r satisfying

$$c(H)=c(G)\pmod{2^k},\qquad c(H)=e_1\pmod L$$

in the observed raw divisor algebra. H respects all source exponent caps of G and the observation divisor N_0 (more precisely, it has exponent at each source prime bounded by the maximum of the exponent of G there and the observed exponent). It introduces only squarefree foreign primary exponents at new primes and can avoid any specified finite foreign set disjoint from G.

If L=1 the assertion is immediate. Otherwise let K=G^{(r-1)}, abelian, and B=G/K. Choose t>=L-1 divisible by the finite order of c(C_{N_0}) in the binary divisor algebra, and U=C_{N_0}^t. (If N_0=1 all assertions are trivial.) Thus c(U)=e_1 mod 2^k. Put G_0=G x U and A=B x U, with quotient map G_0 -> A.

We need to cancel the weighted counts of all cyclic subgroups of G_0 with nontrivial image in A, simultaneously for every observed order d'|N_0. For a cyclic subgroup C<=A of order d|N_0, let C_0 be its cyclic projection in B. Group the cyclic subgroups C of A by the conjugacy class of C_0 and by d. Fix such a fiber group with d>1.

Claim: for each d'|N_0 the number m(C,d') of cyclic subgroups of G_0 of order d' mapping onto this fixed C is constant across the fiber group. It is zero unless d|d'. Fix a generator c=(b,l) of C. The elements lifting c are (g,l) with g mapping to b; their order is lcm(|g|,|l|)=lcm(|g|,d) since |b| divides |g| and d=lcm(|b|,|l|). The number with exact order d' is independent of the generator b of C_0: conjugate representatives are related by conjugation by a lift in G; any change to a generator power b^u is induced by raising elements g to an exponent u' congruent to u mod |b| and coprime to |G|. Such u' exists by CRT at the remaining primes. This is a bijection of underlying elements, with inverse power and preservation of order; it need not be a homomorphism. The same number therefore holds for all C in the fiber group. Every cyclic subgroup above C of order d' has exactly phi(d')/phi(d) generators above c (surjectivity on units under reduction for divisors). Divide this exact integer fiber count before reducing modulo anything. This proves the claim.

The classes of C under conjugacy in A partition each fiber group. We can assign signs constant on those classes whose signed subgroup total is zero modulo L. Indeed choose a representative C_0, generator b, and in each of the t coordinates of U an element l_i of exact order d (zero in every other coordinate). The t subgroups C_i=<(b,l_i)> are in this fiber group, have order d, and are pairwise nonconjugate because their nontrivial U projections differ. Their conjugacy class sizes have a common value w, by the coordinate permutation automorphisms of A. Since w divides |A|, it is coprime to L. Keep every other class positive. If exactly j of the distinguished t classes are negative, the signed total is R+w(t-2j), where R is the sum of the other class sizes. The interval j=0,...,t contains representatives of all residues mod L and 2w is a unit, so choose j making this total zero. The fiber groups are disjoint, allowing independent choices. The trivial C has sign +1, and arbitrary signs can be used at unobserved orders.

Apply Section 4 to this assignment, using a fresh prime s=1 mod |A|, s=1 mod 2^k, s=-1 mod L, also coprime to |G_0|N_0 and outside P. Define H_1=W semidirect G_0 with action through A. Every cyclic subgroup of H_1 of observed order projects injectively into G_0, since s does not divide N_0. The sections are weighted by the assigned sign modulo L and by 1 modulo 2^k. The claim ensures that the weighted total of order d' from each nontrivial image fiber is zero mod L. The trivial image fiber is precisely the cyclic subgroups in K x 1, all with weight +1. It follows that

$$c(H_1)=c(G)\pmod{2^k},\qquad c(H_1)=c(K)\pmod L.$$

The extension does not raise derived length beyond r: H_1^{(r-1)} maps into K x 1 in G_0, so it lies in W x K, which is abelian because the action factors through A. Source-primary exponent bounds hold since each lift order divides s times its image order. The auxiliary prime is new and has primary exponent s.

It remains to remove c(K) modulo L without changing the binary profile. The abelian group K has a truncated subgroup K_0 consisting of the product of its source-primary parts killed by the effective observed powers. It has exactly the same cyclic counts at divisors of N_0. Its profile is a unit modulo M. Multiply H_1 by a suitable nonnegative direct power of K_0 realizing the inverse profile modulo M; the new odd profile is e_1 and its binary profile is c(G)c(K_0)^{-1}. Finally use the preceding H_1 construction on the abelian G'=K_0 with r=2 (so K'=1). It already has odd profile e_1 and binary profile c(K_0), with length <=2. Multiplying these two groups proves the lemma; no circular use of the neutralization statement is needed. Every auxiliary group respects the observed and permitted exponent bounds. QED.

## 6. Odd-active, binary-neutral witnesses; assembly

Suppose N_0 is odd and L>1 odd, coprime to N_0. For any normalized profile y mod L, choose t>=L-1. Let U=C_{N_0}^t. If binary neutrality modulo 2^k is desired, also choose t divisible by the order of c(C_{N_0}) in its binary divisor algebra. For every d>1 dividing N_0 there are at least t different cyclic subgroups of order d in U, one in each coordinate. Assign signs to the subgroups of that order so that their signed total is y_d mod L. With all remaining signs positive, changing j of those t signs gives all residues modulo L as j ranges from 0 to t; 2 is a unit. Choose the signs separately at each order. The group U is abelian, so every cyclic subgroup is its own conjugacy class.

Use the parity interpolation lemma and a fresh s with residue -1 mod L, 1 mod N_0, and 1 mod 2^k when required. The semidirect product W semidirect U is metabelian, realizes the given raw profile modulo L, and has binary profile c(U)=e_1 if desired. All source exponents divide N_0. This proves the odd-modulus case directly for N_0 odd, even in a single semidirect extension of abelian groups. At odd modulus with even N_0 use Agent 52's independently reviewed theorem, blob 01dc8774ed2d104cb8e22045296cf78669dc1dac: its scalar witnesses have abelian complement exponent dividing N_0 and squarefree foreign exponent, so it respects all caps and finite forbidden primes.

For even M=2^k L, N_0 is odd. Necessity of all listed parities follows from the binary theorem, and forced zeros are obvious. For any admissible target x, Section 2 gives the binary realization G of length <=2 or <=3 according to the requested class, respecting all caps. Section 5 yields binary-active, odd-neutral H. Section 6's sign construction gives odd-active, binary-neutral J of length <=2 and the prescribed odd-modulus profile. The direct product H x J realizes x modulo M, by the divisor algebra and CRT. This completes both theorems. With M odd, no extra constraint arises; with M even all groups remain P'-groups and indeed odd. No assumption about h_n being a unit modulo odd primes was needed.

## 7. Verification and status

Lean 4.36.0-rc2: [MixedCyclicSpectrum83.lean](../sims/MixedCyclicSpectrum83.lean), raw blob 9181d92976dcaff83409d8c952fa99d9902c9229. Seven named declarations compile with only standard propext, Quot.sound, Classical.choice axioms. The exact subset-hit counting recursion, parity reduction, lcm lift identity, interval sign cancellation with explicit inverse witness and uniform fiber-factor cancellation are kernel checked. The formal series bridges and finite-group arguments remain analytical proofs; no claim of end-to-end Lean formalization.

[Exact diagnostic](../sims/check_mixed_cyclic_spectrum83.py), raw blob dc72f19da1d7a8b33fdf273e41c4cc7441c29807. Tests induced-character codimensions by exact coset-orbit kernel membership for five odd groups of orders 21,105,27,45,39, 163 incidence entries and 680 exhaustive sign assignments; separate literal cyclic-subgroup enumerations of padded groups give 608 and 58 observed subgroups, and cancel every nontrivial image fiber mod 5 and mod 3 respectively. All PASS. The enormous auxiliary modules are not explicitly enumerated. The proof of the interpolation and neutralization lemmas is general, not inferred from these finite tests.

The preceding binary interaction results are author-level and require independent review. This theorem and the new neutralization proof likewise require independent mathematical review and any external novelty clearance. Agent 52's odd-modulus theorem is independently reviewed separately; that review does not itself constitute the required second independent ACCEPT. No original-solution count changes, and Wang final-journal scope/priority gate remains.
