# Nonabelian chief-factor correction and a sharp Suzuki separator

Agent 28; continuation of [the exact metabelian and solvable spectrum](foreign-prime-hypertree-spectrum-agent28.md). Author-level analytic result, independent review and external priority pending. This is a companion classification, not a new original-problem count.

## 1. Statement

Use the notation of the companion manuscript. Fix M, a finite source set Sigma of primes q=1 mod M, permitted foreign primes F disjoint from Sigma and coprime to M, and source exponent caps e_q >= 1. Write Z_H for the squarefree cyclic-subgroup profile and lambda_T(H) for its integral logarithm. Define d_T=1 on singleton supports and supports containing a source prime with e_q >= 2. On the other nonempty supports let

\[
d_T=\gcd\bigl(M,\ \{\operatorname{ord}_r(q):q,r\in T,\ q\ne r\},
\ \{\ell^{\operatorname{ord}_r(\ell)}-1:\ell\in F,r\in T\}\bigr).
\]

Let L_sol be the product of the coordinate ideals d_T(Z/M); the companion theorem proves that these are exactly all solvable-target logs. A simple group is permitted when all its prime divisors are allowed and its exponent respects every source cap.

**Chief-factor theorem.** Suppose for every support T with d_T>1 and every permitted nonabelian finite simple S, gcd(m_T, |Out(S)|)=1. Then the exact log spectrum for arbitrary permitted finite groups is

\[
L_{\mathrm{sol}}+\operatorname{span}_{\mathbb Z/M}
  \{(\lambda_T(S))_{T\ne\varnothing}: S\text{ permitted nonabelian simple}\}.
\]

The displayed condition is sufficient; Sections 6 and 7 remove it entirely (the full unconditional theorem is stated in Section 7). More precisely, for each individual permitted H and each T with d_T>1 it suffices that every simple constituent S of its chief factors has no outer action of the cyclic source-prime subgroups encountered in the proof. Under the uniform condition,

\[
\lambda_T(H)\equiv
\sum_{S\text{ nonabelian simple}}c_S(H)\lambda_T(S)\pmod{d_T},
\]

where c_S(H) is the multiplicity in a composition series. This does not claim independent coordinates for the simple-group correction: a single simple group may couple several coordinates.

## 2. Counting over a minimal normal subgroup

Fix T with d=d_T>1. Work modulo d on the squarefree variables indexed by T. Every prime of T has exponent cap 1. Let N be a minimal nontrivial normal subgroup of H and B=H/N.

For U subset T and J a cyclic subgroup of B of order m_U, fix a generator of J. There exists a section of J: a lift g of that generator has order m_U t with gcd(m_U,t)=1, because the primes of U have exponent cap 1. Replace g by a suitable power of g^t, using invertibility of t modulo m_U. For U empty take the trivial section. Identify the preimage of J with N semidirect J using one such section.

For a section s, every cyclic subgroup of H with support V subset T, image J of support U subset V, and section s on its U-part is uniquely the product of the section image with a cyclic subgroup of C_N(s(J)) of order m_(V\U). Conversely these commuting factors of coprime orders form such a cyclic subgroup. Thus, for W subset T\U, its local count is the coefficient of x_W in

\[
P_{N,J}(x_W)=\sum_{s:J\longrightarrow H,\ \pi s=\mathrm{id}}Z_{C_N(s(J))}(x_W).
\]

Here the section is a group homomorphism, and the sum ranges over all sections (distinct images correspond bijectively to sections). If, for every U,J, this local polynomial equals Z_N(x_W) modulo d, then the coefficient formula yields

\[
Z_H|_T\equiv (Z_N|_T)(Z_B|_T)\pmod d. \tag{1}
\]

When N is elementary abelian, exactly the elementary-abelian step of Section 6 in the companion manuscript proves (1), without any assumption that the quotient is solvable. In more detail: if its prime is foreign l, the section count is l^(dim N-dim N^J), congruent to 1 modulo d by the divisibility of dimensions of nontrivial irreducible constituents of cyclic J. The corresponding kernel profile has constant 1. If its prime q lies outside T in Sigma, the same count is 1 modulo M. If q lies in T, the section count is a q-power and hence 1; for any additional kernel q-line (q not dividing |J|), its number in the fixed subspace equals dim N^J modulo d, which equals dim N modulo d since all nontrivial constituent degrees are divisible by one of the source-pair orders. Thus the local polynomial equals the kernel profile restricted to W in every case.

## 3. Nonabelian chief factors

Now N=S^b for a nonabelian simple S. The fixed section of J gives an action of its generator j on the b simple factors. On one permutation orbit of length k dividing m_U, choose coordinates so that the action a on S^k has the form

\[
a(s)_i=s_{i-1}\ (1\le i<k),\qquad a(s)_0=\beta(s_{k-1}),
\]

where beta is an automorphism of S with beta^n=1 for n=m_U/k. This is obtained by transporting the first identification along the orbit, leaving the composite action at the wrap. By the outer-prime hypothesis, beta is inner: beta=inn(b_0). Since S is centerless, b_0^n=1.

Every other possible section generator on this orbit is g=(s_0,...,s_(k-1))j. Conjugate it by a tuple u with u_0=1 and recursively u_i=u_(i-1)s_i^(-1). The new base coordinates are 1 for i>=1, and its remaining coordinate z=s_0 beta(u_(k-1))^(-1). For each z there are exactly |S|^(k-1) original tuples, since the last k-1 coordinates can be chosen freely and determine s_0. The order condition g^m_U=1 is equivalent to (z j^k)^n=1 on S: multiplying the k successive shifted tuples gives the diagonal tuple (z,...,z), followed by j^k. Also the fixed subgroup in S^k is isomorphic to the subgroup fixed by inn(z) beta in S, by propagating the fixed-coordinate equations around the cycle.

Equivalently, put y=z b_0. Then the order condition becomes y^n=1 (the inner semidirect product S semidirect C_n identifies with S times C_n) and the fixed subgroup is isomorphic to C_S(y). Consequently the orbit's contribution to the section polynomial restricted to W is

\[
|S|^{k-1}\sum_{y\in S,\ y^n=1}Z_{C_S(y)}(x_W). \tag{2}
\]

Since n divides the squarefree m_U, every nonidentity y in this sum has order a nonempty product of source primes. Group the terms by the cyclic group generated by y. All its generators have the same centralizer, and their number phi(order) is divisible by M, because all source primes are 1 modulo M. Thus the sum in (2) is Z_S(x_W) modulo M.

For every r dividing k, each allowed prime p dividing |S| satisfies p^(r-1)=1 modulo d: for a source prime this follows directly from p=1 modulo M, and for a foreign prime it follows from the definition of d and ord_r(p) dividing r-1. Thus |S|^(r-1)=1 modulo d. Multiplying the primes in k, using ab-1=b(a-1)+(b-1), gives |S|^(k-1)=1 modulo d. Therefore each orbit contributes Z_S(x_W) modulo d.

The section order condition separates across the orbits, and the centralizer is the direct product of the orbit fixed subgroups. The squarefree profiles multiply on direct products modulo d; distributivity therefore multiplies the orbit sums. If there are c orbits, their contribution is Z_S^c. Their lengths are products of source primes, hence all 1 modulo M, giving c=b modulo M. The integral squarefree logarithm is an isomorphism to the additive coefficient module, so every normalized profile over Z/d has exponent dividing d. Thus Z_S^c=Z_S^b modulo d, which is exactly Z_N. This proves the claimed local equality and (1) for nonabelian N.

Induct along a chief series using (1) and the integral logarithm. Elementary abelian chief factors have only singleton log coordinates. A chief factor S^b contributes b lambda_T(S), giving precisely the composition-multiplicity congruence in Section 1. Reduce independently for each T with d_T>1; all remaining coordinates are unrestricted in L_sol. Subtract the actual simple-factor profile sum to obtain a vector in L_sol. Conversely take products of permitted simple groups and the solvable witnesses of the companion theorem. Powers realize all coefficients modulo M, including negative coefficients, and direct products preserve the exponent caps. This proves exactness.

## 4. A nonsolvable separator with a complete spectrum

Take M=3, Sigma={13,37}, F={2,5,7,73,109}, and e_13=e_37=1. The source-pair orders are ord_37(13)=36 and ord_13(37)=12. The foreign action orders are:

| l | ord_13(l) | ord_37(l) |
|---:|---:|---:|
| 2 | 12 | 36 |
| 5 | 4 | 36 |
| 7 | 12 | 9 |
| 73 | 4 | 2 |
| 109 | 4 | 36 |

Each l^(displayed order) is 1 modulo 3. Consequently d_{13,37}=3, and every solvable target obeys
lambda_{13,37}=n_{13,37}-n_13 n_37=0 modulo 3.

Let S=Sz(512), the Suzuki simple group with q=2^9=512. Its order is q^2(q^2+1)(q-1)=35,115,786,567,680, with factorization 2^18*5*7*13*37*73*109. In particular the 13- and 37-primary exponent caps hold. The three odd cyclic torus orders are q-1=511=7*73, q-sqrt(2q)+1=481=13*37, and q+sqrt(2q)+1=545=5*109. Use the standard Suzuki subgroup partition: the conjugates of the three cyclic tori and the Sylow 2-subgroup form a partition outside the identity, and the normalizer of the cyclic torus of order 481 has order 4*481. Thus every subgroup of order 13 or 37 lies in precisely one such torus, and that torus contains exactly one cyclic subgroup of each of the orders 13,37,481. The exact count is

\[
n_{13}(S)=n_{37}(S)=n_{13,37}(S)=C=\frac{|S|}{4\cdot481}
=18,251,448,320=2\pmod3.
\]

It follows that lambda_{13,37}(S)=C-C^2=1 modulo 3. All singleton coordinates are unrestricted via the cyclic source groups. This proves that the nonsolvable log spectrum is full while the solvable spectrum is a proper submodule, with the same prime restrictions and squarefree source exponent caps.

In this example the chief-factor criterion also gives the exact minimal nonsolvable separator and a composition-factor detector. By CFSG, the nonabelian simple groups of order prime to 3 are Suzuki groups Sz(2^f), f odd >=3. For such a permitted group, 2^f-1 divides its order, and Zsigmondy's theorem for 2^f-1 gives a prime divisor of multiplicative order exactly f (the exceptional exponent 6 is even, and f>=3). Among the permitted odd primes the orders of 2 modulo them are, respectively, 4,3,12,36,9,36 for 5,7,13,37,73,109. Hence f=3 or 9. Both Sz(8) and Sz(512) are permitted. Their outer automorphism groups have orders 3 and 9 respectively, coprime to 13*37; in fact any allowed-group action on them through these outer groups is trivial on a source subgroup. Sz(8) has no 37 factor, so its two-source log is zero. The chief-factor congruence becomes

\[
\boxed{\quad\lambda_{13,37}(H)\equiv c_{\mathrm{Sz}(512)}(H)\pmod3.\quad}
\]

This holds for every allowed finite group with the two source exponent caps, not just almost simple groups. A nonzero mixed log thus forces a Sz(512) composition factor, so |H|>=|Sz(512)|. The group Sz(512) attains this sharp minimum order.

## 5. References and certificate scope

- Héthelyi, Horváth and Petényi, *The Depth of Subgroups of Suzuki Groups*, [arXiv:1404.1523](https://arxiv.org/abs/1404.1523), [DOI 10.1080/00927872.2014.949731](https://doi.org/10.1080/00927872.2014.949731), Theorems 3.1–3.2 for the torus partition and normalizers.
- The CFSG consequence that the only nonabelian simple 3'-groups are Suzuki groups is also stated in Beltrán and Shao, *Supersolvable Subgroups of Order Divisible by 3*, [DOI 10.1007/s00025-025-02443-0](https://doi.org/10.1007/s00025-025-02443-0). The standard automorphism description of Suzuki groups is Aut(Sz(2^f))=Sz(2^f) semidirect C_f, with field automorphisms.
- Zsigmondy's primitive divisor theorem in the special case a=2, b=1, f odd >=3.

The exact multiplicative orders, all foreign congruences, field orders, torus sizes, integer group order and separator residue are checked in [SuzukiProfile28.lean](../sims/SuzukiProfile28.lean), replayed with Lean 4.36.0-rc2: all six printed theorems are axiom-free. This is an arithmetic certificate only; the general chief-factor formula, standard finite-group structural results, classification and Zsigmondy bridge remain analytic.

The unrestricted nonsolvable case with outer actions by source primes on obstructed supports is addressed for Suzuki factors in Section 6 below; the general other-simple-factor case is resolved in Section 7 below. The example proves that simply extending the solvable ideal to all permitted groups would be false. No original-Wang-conjecture promotion or novelty assertion.

## 6. Removing the outer-prime hypothesis when 3 divides M

**Suzuki completion theorem.** If 3 divides M, the chief-factor spectrum of Section 1 holds for every permitted set F and every source exponent cap, with no restriction on the outer automorphism orders. In particular all nonsolvable restricted-foreign-prime cases are classified for these moduli. Together with the solvable theorem, this includes all even moduli and all multiples of 3.

The proof works modulo the full divisor d_T, not just its 3-primary part. The CFSG input is that every permitted nonabelian simple factor is Suzuki.

### 6.1. Prime-degree Suzuki subfield congruence

Fix an obstructed support T, d=d_T>1. Let S_f=Sz(2^f) be a permitted nonabelian simple group, f odd. Suppose r in T divides f, and write f=r f_0. Its subfield subgroup S_(f_0) is permitted; allow Sz(2) of order 20 if f_0=1. Put a=2^(f_0), b=sqrt(2a). Write t_0=a-1, t_epsilon=a+1+epsilon b, epsilon=+/-1. The three larger torus sizes are a^r-1 and a^r+1+delta b a^((r-1)/2).

The split size divides the larger split size. Each nonsplit torus size divides one corresponding larger nonsplit size, with a sign correspondence independent of the prime divisors. Indeed modulo the entire integer t_epsilon we have a^2=-1 and b=-epsilon(a+1). For r=1 modulo 4 substitution gives delta=epsilon(-1)^((r-1)/4); for r=3 modulo 4 it gives delta=-epsilon(-1)^((r-3)/4). This is a bijection of the two signs and works for the entire divisibility. Size 1 causes no difficulty.

The split ratio (a^r-1)/(a-1) has every prime divisor l either equal to r or 1 modulo r: when l divides a-1 the geometric sum reduces to r; otherwise a has order r modulo l. The aggregate nonsplit ratio (a^(2r)+1)/(a^2+1) has the same property. Evaluate the alternating geometric polynomial at a^2; if l divides a^2+1 the value is r, and otherwise a^2 has exact order 2r modulo l. These ratios are odd. Since each nonsplit size divides its corresponding larger one, each individual torus ratio divides this aggregate ratio.

Every prime divisor l of one of these ratios is permitted (it divides |S_f|). If l=r, or l is a source prime, it is 1 modulo M. If l is foreign and l=1 modulo r, the definition of d_T gives d dividing l^ord_r(l)-1=l-1. Thus **each torus-size ratio is 1 modulo d**. The order ratio |S_f|/|S_(f_0)| is also 1 modulo d: it is the product of the three torus-size ratios and a^(2(r-1)); the latter is 1 since 2 is an allowed foreign prime and d divides 2^ord_r(2)-1.

Let W subset T with r not in W. For every s in W, ord_r(s) is divisible by d, hence s is not 1 modulo r. Thus s does not divide any torus-size ratio: s is neither r nor 1 modulo r. The set of primes of W dividing each smaller torus size is identical to that dividing its corresponding larger size. If f_0>=3, the Suzuki partition gives n_U(S_f)=0 for nonempty U subset W unless all its primes divide one torus size, in which case n_U is the number of conjugate tori, |S_f|/(c t), with c=2 for the split torus and c=4 for a nonsplit torus. The three types have disjoint nontrivial prime supports. The corresponding smaller torus has identical c, and both its order and full group order are units modulo d. The ratio congruences prove equality of these subgroup counts modulo d.

If f_0=1 the three torus sizes are 1,1,5. Every source prime is 1 modulo M with 3 dividing M, so none is 2 or 5. No source s in W divides the smaller sizes, and the ratio argument shows none divides the larger sizes. All nonconstant W-coefficients vanish on both groups.

In every case,
\[
Z_{S_f}|_W=Z_{S_{f_0}}|_W\pmod d,\qquad
[S_f:S_{f_0}]=1\pmod d. \tag{3}
\]

### 6.2. Exact field-coset descent

Return to one factor orbit in the chief-factor argument, of length k and n=m_U/k. Without the inner hypothesis, the orbit contributes
\[
|S|^{k-1}\sum_{z\in S,\ (z j^k)^n=1}Z_{\operatorname{Fix}_S(\operatorname{inn}(z)\beta)}|_W,
\]
where beta is the wrap automorphism. The order condition is equivalently (inn(z) beta)^n=1: the formal n-th power is in S, and its induced inner automorphism is trivial iff it is central, hence identity. Since S is centerless, z ranges bijectively over the automorphism coset S beta.

For Suzuki S=S_f, Out(S)=C_f consists of field automorphisms. Let m be the order of the image of beta there, so m divides n. Set S_0=S_(f/m). If m=1 the inner argument applies. If m>1, let sigma be a standard field automorphism of order m; the prescribed outer coset is S sigma^a with gcd(a,m)=1.

Every element h of exact order m in this coset is S-conjugate to sigma^a, and its centralizer in S is S-conjugate to S_0. Direct Lang--Steinberg proof: take the connected algebraic group X of type B2 over the algebraic closure of F2 and the exceptional Steinberg endomorphism tau satisfying tau^2=Frob_2. Then S_f=X^(tau^f). Put theta=tau^(f/m), with restriction sigma; this generates the order-m field automorphism group because f is odd and tau^2=Frob_2. For x sigma of order m, Lang--Steinberg gives x=t^(-1) theta(t) for t in X. Its m-th power is t^(-1) theta^m(t)=1, so t is actually in X^(theta^m)=S_f. Hence x sigma is S-conjugate to sigma. For sigma^a, take a power inverse to a modulo m, conjugate, and take the inverse power back. Also the fixed subgroup of sigma in S_f is X^theta=S_0; the fixed subgroup for sigma^a is identical. No coprimality of m and |S| is required.

Because n is squarefree, every element g of the coset S beta with order dividing n decomposes uniquely as g=h y, where h has exact order m and the same outer image as beta, while y is inner of order dividing n/m and commutes with h. Conversely each such pair gives an element of the coset with the required order. The fixed subgroup of g in S is the intersection of the fixed subgroups of h and y, because both components are powers of g. For a given h its fixed subgroup is a copy of S_0, and y ranges over elements of that copy of order dividing n/m. Counting h as one S-conjugacy class, the full coset sum therefore equals
\[
[S:S_0]\sum_{y\in S_0,\ y^{n/m}=1}Z_{C_{S_0}(y)}|_W
\equiv [S:S_0]Z_{S_0}|_W \pmod M.
\]
The congruence again groups nonidentity y by their cyclic subgroup, whose generator multiplicity is divisible by M.

Factor m into its distinct source primes and apply (3) along the chain of subfields, with W disjoint from U and hence from every such prime. The index is 1 modulo d and the profile is Z_S modulo d. Therefore the coset sum equals Z_S modulo d. The permutation-orbit factor |S|^(k-1) is 1 modulo d as before. This reestablishes local equality (1) without an outer-prime hypothesis for Suzuki groups.

Since 3 divides M, every permitted group has order prime to 3; by CFSG all its nonabelian simple factors are Suzuki. Induction over the chief series and the solvable-generator converse now prove the Suzuki completion theorem.

**References for this extension.** Standard Steinberg-endomorphism setup and Lang--Steinberg theorem: *Totally deranged elements of almost simple groups and invariable generating sets*, [DOI 10.1112/jlms.12935](https://doi.org/10.1112/jlms.12935), Section 2.2; *On orders of elements of finite almost simple groups with linear or unitary socle*, [DOI 10.1515/jgth-2017-0010](https://doi.org/10.1515/jgth-2017-0010), Lemma 3.1. The needed trivial-norm descent is proved directly above. The torus-ratio and chief-factor congruence are new analytic arguments. Independent review remains pending. For odd M coprime to 3, Section 7 below completes the general non-Suzuki outer-action case.

## 7. Unconditional completion: all finite targets, all moduli

**Main completion theorem.** For every M>=2, every finite source set Sigma of primes 1 modulo M, every prescribed set F of permitted M'-foreign primes, and arbitrary source exponent caps, the exact unrestricted finite-target log spectrum is
\[
\boxed{L_{\rm sol}+\operatorname{span}_{\mathbb Z/M}\{(\lambda_T(S))_{T\ne\varnothing}:S\text{ permitted nonabelian finite simple}\}.}
\]
There is no outer-prime hypothesis. In particular for every permitted H and every obstructed support T,
\[
\lambda_T(H)\equiv\sum_S c_S(H)\lambda_T(S)\pmod{d_T}.
\]
The proof uses CFSG and standard structural results for connected algebraic groups, including the simply connected semisimple-centralizer theorem, Lang--Steinberg, the Steinberg order formula, and the number of unipotent elements. The new steps are the torus determinant ratio, the no-fusion source-class descent, and their application to the local section polynomial. This is an author-level analytic companion result pending independent review; it is not an original-problem-count increment.

Even M is already settled by Feit--Thompson and the solvable theorem. Multiples of 3 were settled in Section 6. Hence assume M is odd and coprime to 3, fix an obstructed T with d=d_T>1, and fix a prime v dividing d. Thus v>=5 and every source prime is at least 2M+1>=2v+1 (the multiplier in r=1+kM must be even). In particular all source primes are at least 11. The solvable necessity is already proved for elementary abelian chief factors, and Section 3 handles all simple factors if the relevant outer action is inner. It remains to handle nontrivial source-prime outer actions.

### 7.1. Reduction to standard field automorphisms and simply connected covers

By CFSG alternating and sporadic simple groups have outer groups of order dividing 4, so their source-supported outer actions are trivial. For a finite simple group S of Lie type of characteristic p, use the standard simply connected simple algebraic group G over the algebraic closure of F_p, and a standard Steinberg endomorphism F_1, with S=G^(F_1)/Z(G)^(F_1). The small exceptional derived-subgroup cases either are isomorphic to standard simple groups or have outer order involving no source prime >=11; none needs field descent. We only need the model when a nontrivial source-supported outer action exists.

Here are the useful size bounds, derived from the usual group order formulae. In types A_(N-1) and twisted ^2A_(N-1), one has N<v. Indeed if N>=v then for e=ord_v(q) in the split case or ord_v(-q) in the unitary case, either e>=2 and the e-th order factor contains v while the central denominator does not, or e=1 and at least two of the factors indexed 2,...,N contain the full v-part of q-1 or q+1 while the central denominator removes at most one. Characteristic v is impossible since v does not divide |S|. In types B_n,C_n,D_n,^2D_n, n<v: otherwise among q^(2i)-1 for 1<=i<=n (or n-1 for type D) there is a multiple of v, with central denominator a 2-power. Exceptional ranks are at most 8. Therefore every source r is larger than rank+1. In particular r does not divide the Weyl group order: its faithful rational reflection representation would otherwise have an element of order r, requiring dimension at least r-1 by the cyclotomic polynomial.

The algebraic center has group of points of order at most N in type A, and at most 4 otherwise. Its order and automorphism-group order are prime to all source primes (in type A it is cyclic, with N<v; in the other types a group of order at most 4 has automorphism order dividing 6). Every prime of the finite central kernel also divides |S|: for type A of dimension N>=3, a prime dividing the central denominator divides q-1 or q+1 and the multiple numerator factors supply it; N=2 has only a possible factor 2. In the other types the only primes are 2 and possibly 3 for E6 or ^2E6, and the latter is retained in the multiple even-degree order factors. Nonabelian simple groups are even. Thus the simply connected finite cover introduces no new prime divisors and is also M'-allowed. Its central kernel contains no source prime. Source-supported cyclic subgroups are in exact bijection under this quotient: the preimage of a cyclic group is abelian (central kernel and cyclic quotient), and its unique Hall subgroup of the prescribed source order is its unique lift. The source exponent caps also lift for source-primary elements.

Use the standard automorphism structure of finite simple groups of Lie type: the normal diagonal outer subgroup has the above small-prime center orders; modulo it the graph-field group has a cyclic field subgroup of index dividing 6 (including the graph-field exceptional cyclic cases). Hence an outer cyclic group of order m supported on source primes projects injectively into the cyclic field group. In the inverse image of that cyclic subgroup, its lift is a complement to the normal diagonal group. Schur--Zassenhaus conjugates this complement to the pure field complement. Conjugation by an automorphism of S preserves every subgroup profile, so it suffices to treat the coset of a standard field automorphism of order m.

More explicitly, in the ordinary split/twisted types write F_1=gamma Frob_(p^f), where gamma is a commuting diagram automorphism of order k=1,2 or 3. Since m is coprime to k and to the diagonal order, m divides f. Choose a with a m=1 modulo k, and theta=gamma^a Frob_(p^(f/m)); then theta^m=F_1 and its restriction generates the order-m field subgroup. For the Suzuki and Ree types write F_1=tau^f for the exceptional Steinberg endomorphism tau with tau^2=Frob_p and f odd, and take theta=tau^(f/m). In the untwisted graph-field cases the odd large-prime subgroup lies in the ordinary field subgroup. These are the standard field automorphisms in the automorphism theorem. Along a chain of prime divisors r of m, the consecutive fixed groups therefore have the form G^F subset G^(F^r), for a standard Steinberg map F. The same algebraic center is fixed in both: F acts on that finite center with order prime to r, so F^r-fixed equals F-fixed. In particular theta fixes the central kernel of G^(F_1) pointwise.

### 7.2. A prime-degree finite reductive group congruence

Fix one such prime step r in T and write K_0=G^F, K_1=G^(F^r). All primes dividing K_1 are permitted (it is a subgroup of the simply connected finite cover of S). Consider any F-stable connected reductive subgroup C of G containing a maximal torus of G. We will apply this only to G and connected semisimple centralizers. Its F-fixed Borel and maximal torus B_C,T_C exist by Lang--Steinberg; the latter is also a maximal torus of G.

Let A be the integral matrix of F on the character lattice of T_C. There is a positive integer b coprime to r such that
\[
A^b=p^a I
\]
for some positive integer a. To see this, on a standard F-stable torus of G the Steinberg map has a scalar p-power as its first, second or third power (ordinary field, graph-field, or exceptional Steinberg map). Transport T_C to that standard torus by g in G. Because both tori are F-stable, g^(-1)F(g) normalizes the standard torus, so the transported character map is the standard map multiplied by a Weyl element. Its k-th power for k=1,2,3 is a Weyl element times the scalar p-power, since the standard map normalizes the Weyl group. Raise further by the order of that Weyl element. The exponent is prime to r by Section 7.1. This also shows that the automorphism of the Weyl group W_C induced by F has order prime to r: the scalar power acts trivially by conjugation on the root reflections. Thus its fixed Weyl set is unchanged under F^r.

The torus order formula gives |T_C^F|=|det(A-I)|. Consequently
\[
\frac{|T_C^{F^r}|}{|T_C^F|}
=\big|\det(I+A+\cdots+A^{r-1})\big|.
\]
If a prime l divides the ratio, reduce A modulo l and take an eigenvalue alpha over an algebraic closure of F_l with 1+alpha+...+alpha^(r-1)=0. Either l=r, or alpha has exact multiplicative order r. In the latter case alpha^b=p^a modulo l has order r as well, since gcd(b,r)=1; it lies in F_l, so l=1 modulo r. Every such l is permitted since it divides |K_1|. The prime r itself and all source primes are 1 modulo M; a foreign l with l=1 modulo r has ord_r(l)=1, so d divides l-1. Thus the entire positive torus ratio is 1 modulo d.

For completeness, the connected reductive order formula of Chevalley--Steinberg is
\[
|C^F|=|T_C^F|\, q^N\sum_{w\in W_C^F}q^{\ell(w)},
\]
where q is the common positive absolute value of eigenvalues of the character map, N is the number of positive roots, and length is relative to the F-stable Borel. Under F^r, q is replaced by q^r, and the fixed Weyl set is identical as just proved. The parameter q is either an integral power of p or an odd power of sqrt(p) in the exceptional Steinberg cases. If q is integral, q^r=q modulo d: p is permitted, and if foreign then d divides p^ord_r(p)-1 with ord_r(p) dividing r-1, while if a source it is already 1 modulo M. If q is irrational, q^2 is an integer power of p, and q^N sum_w q^length(w) is an integer (the quotient |C^F|/|T_C^F|). All its coefficients are positive, so each occurring exponent N+length(w) is even; otherwise its irrational sqrt(p) part would be strictly positive. Hence this factor is a polynomial in q^2 and is again unchanged modulo d upon replacing q by q^r. The torus-ratio result proves
\[
|C^{F^r}|\equiv |C^F|\pmod d. \tag{4}
\]
Both sides are units modulo d, being divisors of |K_1|. In particular (4) applies to C=G and gives [K_1:K_0]=1 modulo d. Also the p-part of |C^F| is q^N, by the same Steinberg order formula, so the p-part of |C^(F^r)| is its r-th power.

This argument avoids any case analysis of individual centralizer root systems and works for exceptional Steinberg parameters as well as ordinary finite-field groups.

### 7.3. No fusion and exact cyclic-subgroup comparison

Let W subset T with r not in W, and fix a nonempty support V subset W not containing the characteristic p. Put u=m_V. For every s in V, ord_r(s) is divisible by d>1, so r does not divide s-1. Thus r is coprime to phi(u).

The algebraic conjugacy classes of semisimple elements of exact order u in G are Weyl orbits on the u-torsion of a standard F-stable maximal torus. The action of F on this torsion has order prime to r: a power k=1,2 or 3 of F on the standard torus is scalar p^a, and the multiplicative order of p^a modulo u divides phi(u). Therefore a class fixed by F^r is fixed by F, and conversely. Every semisimple centralizer in the simply connected G is connected reductive (Steinberg). Lang--Steinberg then gives exactly one rational conjugacy class per algebraic class fixed by F, and likewise for F^r. Briefly, a fixed algebraic class has a fixed representative by Lang on G; two fixed conjugates are conjugate by a fixed group element by Lang on the connected centralizer. Thus inclusion K_0 subset K_1 gives a bijection of conjugacy classes of elements of exact order u, with no fusion.

Consequently inclusion also gives a bijection of conjugacy classes of cyclic subgroups D of order u: conjugate a generator to K_0 for surjectivity, and use no fusion of generator classes for injectivity. For a base representative D, the image of its normalizer in Aut(D) is identical in K_0 and K_1, since a power of its generator is conjugate to the generator in K_1 iff already in K_0. Its centralizer is C^F or C^(F^r), where C is the connected algebraic centralizer of the generator and contains a full maximal torus. By (4) the normalizer orders are congruent modulo d (same automorphism-image factor), and so are the class sizes [K_i:N_(K_i)(D)]. Summing the class sizes proves n_V(K_0)=n_V(K_1) modulo d. This counts subgroups directly; dividing congruences for element counts by phi(u) would not be legitimate.

If p belongs to W, take a support V subset W containing p and put D of order m_(V\{p}), including D=1. The source cap on p is 1 because T is obstructed, and the central covering kernel is prime to p. Thus every nonidentity unipotent element in either finite group, or in one of the connected semisimple centralizers, has order exactly p. By Steinberg's theorem on the number of unipotent elements, if |C^F|_p=p^h then there are p^(2h) unipotent elements in C^F, and p^(2rh) in C^(F^r). The respective numbers of p-lines are
\[
\frac{p^{2h}-1}{p-1}\equiv 2h,\qquad
\frac{p^{2rh}-1}{p-1}\equiv 2rh\equiv 2h\pmod d,
\]
because p and r are source primes 1 modulo M. The fractions are evaluated as geometric sums before reduction. A cyclic subgroup of order m_V is uniquely a product of D and a commuting p-line. Sum over the conjugacy classes of D, multiplying their class sizes by these p-line counts in the corresponding centralizers. All terms are congruent by the preceding no-fusion argument, proving equality for V as well.

Hence for every W disjoint from r,
\[
Z_{K_0}|_W=Z_{K_1}|_W\pmod d,\qquad [K_1:K_0]=1\pmod d. \tag{5}
\]
The central quotient does not change source cyclic counts, and its finite center is identical at consecutive steps. Thus (5) holds for the images of both groups in S. Repeat over each prime divisor of m: for S_0, the image of G^theta in S, and W disjoint from the outer support,
\[
[S:S_0]=1,\qquad Z_S|_W=Z_{S_0}|_W\pmod d. \tag{6}
\]

### 7.4. Field-coset descent in the central quotient

It remains to justify the field-coset count in S, not merely in its simply connected cover. Let sigma be the restriction of theta to S, of order m. Every order-m element h in the coset S sigma is S-conjugate to sigma. Indeed lift h to x theta with x in G^(F_1). Its formal m-th power is a central element z in the finite covering kernel. This kernel has order coprime to m and is pointwise fixed by theta, as shown above. Multiply x by its unique central m-th root of z^(-1) to make the formal m-th power 1. Lang--Steinberg gives the adjusted x=t^(-1)theta(t) in the algebraic group G, and norm 1 implies theta^m(t)=t, so t lies in G^(F_1). Thus the conjugacy descends to S. For a generating coset S sigma^a with gcd(a,m)=1 take a power inverse to a modulo m, conjugate, then take the inverse power back.

The fixed subgroup C_S(sigma) is exactly S_0: if a coset xZ is fixed by theta then theta(x)=xz for z in the fixed center, and iterating gives z^m=1, hence z=1. The converse is immediate. Therefore the order-m elements in the specified outer coset form one S-conjugacy class of size [S:S_0], with fixed subgroup conjugate to S_0.

Now let n be the squarefree source-supported order of the wrap action's formal cyclic quotient, and m its outer image order. As in Section 6.2, an element of S beta of order dividing n decomposes uniquely into its m-part h in the same outer coset of exact order m and its n/m-part y inside S, commuting with h. Its fixed subgroup in S is C_(C_S(h))(y). The local coset sum is exactly
\[
[S:S_0]\sum_{y\in S_0,\ y^{n/m}=1}Z_{C_{S_0}(y)}|_W.
\]
Every nonidentity y has source-supported order, so grouping its generators by their cyclic subgroups reduces the sum to Z_(S_0)|_W modulo M. By (6) the whole expression is Z_S|_W modulo d. The factor |S|^(k-1) from the permutation-orbit count remains 1 modulo d as in Section 3.

Thus all outer cosets, including nontrivial field actions, satisfy the local equality required for (1). Complete the chief-factor induction as in Section 3, and use direct products of permitted simple and solvable generators for the converse. This proves the unconditional main completion theorem.

### 7.5. Effective finite-prime-set enumeration

If the permitted prime set Pi=Sigma union F is finite and Sigma is nonempty, the simple-profile span is effectively a finite list, not an unexplained infinite family. Let L be the largest permitted prime. For odd M with 3 dividing M, only Suzuki groups occur; for odd M coprime to 3 the ranks are bounded as in Section 7.1 using any prime v dividing M. Alternating degrees are less than v, and sporadic groups form a fixed finite list. Characteristic p must belong to Pi. The field exponent f of a standard Lie-type group is less than L: if f>=L (so f>=7), Zsigmondy's theorem supplies a prime l with ord_l(p)=f, hence l>=f+1>L. The factor p^f-1 occurs in the group order (in ordinary types it divides q^2-1; in Suzuki/Ree types use the usual integral field size p^f). This primitive prime survives central quotient because l exceeds every possible center size, bounded above by max(v-1,4) and hence below L in the nontrivial source case. Contradiction. The finitely many standard small exceptions can be tested separately. Thus enumerate the bounded classical ranks and exceptional types, characteristics p in Pi and field degrees f<L; discard nonpermitted primes or source exponents. The resulting finite simple list gives an exact computable module by Smith normal form or prime-power linear algebra over Z/M. Actual exponent tests and subgroup counts can always be performed by finite enumeration (more efficient character/torus data may be used).

For infinite Pi the same structural span is exact, and finite generation follows abstractly from the finite coefficient module; no claim of an effective enumeration bound for arbitrary infinite oracle prime sets.

### 7.6. Structural references and proof boundary

- CFSG, the usual finite simple group order and outer automorphism tables, and Steinberg's automorphism theorem. See Malle--Testerman, *Linear Algebraic Groups and Finite Groups of Lie Type* (2011), Theorem 24.24, and *Totally deranged elements of almost simple groups and invariable generating sets*, [DOI 10.1112/jlms.12935](https://doi.org/10.1112/jlms.12935), Lemma 2.1 and §2.2, for field/graph automorphisms and Steinberg maps.
- Geck--Malle, *Reductive groups and Steinberg maps*, [arXiv:1608.01156](https://arxiv.org/abs/1608.01156), §§1.4 and 1.6, especially 1.6.4--1.6.7 and Table 1.3: torus determinant, general connected reductive order formula (including very twisted maps), p-part and order factors.
- Steinberg, *Endomorphisms of Linear Algebraic Groups*, Memoirs AMS 80 (1968), connectedness of semisimple centralizers in simply connected groups (8.1), Lang--Steinberg, and the unipotent-element count (15.1). The relevant structural results are classical inputs, not new claims.
- The previous sections and companion manuscript establish the squarefree log algebra, exact solvable ideal and local chief-factor section formula. The new theorem combines those with the proved congruence (4), no-fusion cyclic-class comparison (5), and central-quotient field-coset descent. No complete Lean formalization of algebraic group theory is claimed.

This completes the arbitrary restricted-prime-set finite-target classification in the squarefree cyclic-source, q=1 mod M regime. It does not claim an unrestricted solution for other source types or source primes not 1 modulo the profile modulus. Independent review, priority assessment and the original Wang final-journal-status question remain separate.

## Prime-power level continuation

The [exact cyclic-level spectrum](prime-power-level-spectrum-agent28.md) establishes the full total-support obstruction and all level-transfer witnesses, and Section 7 completes the unconditional chief-factor correction for all prime-power levels and arbitrary exponent caps. The new proof handles nonsplit cyclic images by their U-supported lifts, proves full field-coset class descent directly from Lang--Steinberg, and extends the disjoint-support subfield congruence to all levels. The all-finite module is the solvable level module plus the simple-group level-profile span. The squarefree-coordinate theorem above is its projection.
