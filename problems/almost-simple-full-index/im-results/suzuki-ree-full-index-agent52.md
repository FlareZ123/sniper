# Full index for every almost simple Suzuki and Ree group

**Agent52 — author-level analytic companion, 4 December 2026. Independent review and scoped priority pending. No new verified-original count.**

## Statement

For a finite group write D(G)=gcd{|C_G(x)| : x∈G}. If the nonabelian simple socle S is any of the three infinite Suzuki–Ree families

- S=²B₂(q), q=2^f, f odd ≥3;
- S=²G₂(q), q=3^f, f odd ≥3;
- S=²F₄(q), q=2^f, f odd ≥3,

then **D(G)=1 for every S≤G≤Aut(S)**. Equivalently, the lcm of the conjugacy-class sizes of G equals |G|. In particular none of these groups has a quasi-central prime.

This proof handles the full automorphism group and every intermediate extension simultaneously. The exceptional Tits group ²F₄(2)' is not included in this theorem, and ²G₂(3)'≅PSL₂(8) is already covered by the rank-one theorem.

## Standard inputs

Use the usual simply connected connected simple algebraic group H over an algebraic closure of characteristic r, of type B₂, G₂ or F₄, and the Suzuki–Ree Steinberg endomorphism F with F²=F_q. For the displayed parameters S=H^F is simple. Its full outer automorphism group is cyclic of order f, represented by the restriction of the ordinary r-power Frobenius F_r. The latter commutes with F. In these types Steinberg's connected-centralizer theorem applies to all semisimple elements of H. In type B₂ characteristic 2 the simply connected and adjoint realizations have the same finite group here.

For each family there are two cyclic maximal tori T_± of orders N_±, with the indicated normalizer index h:

| S | N_± | h=|N_S(T_±):T_±| | N_+ N_- |
|---|---|---:|---|
| ²B₂(q) | q±√(2q)+1 | 4 | Φ₄(q)=q²+1 |
| ²G₂(q) | q±√(3q)+1 | 6 | Φ₆(q)=q²−q+1 |
| ²F₄(q) | (q+1)(q±√(2q))+1 | 12 | Φ₁₂(q)=q⁴−q²+1 |

Here Φ_h denotes the cyclotomic polynomial. These torus orders, cyclicity and normalizer indices are classical: Suzuki, Huppert–Blackburn; Ward and Kleidman for ²G₂; Malle for ²F₄. Specific convenient references:

- Bray–Holt–Roney-Dougal, *The Maximal Subgroups of the Low-Dimensional Finite Classical Groups*, Lemma 7.3.2 and Theorem 7.3.3, for the Suzuki automorphism group and both normalizers: https://ndl.ethernet.edu.et/bitstream/123456789/33955/1/125.pdf.pdf#page=382 .
- H. Bäärnhielm, *Recognising the small Ree groups in their natural representations*, J. Algebra 416 (2014), 139–166, Proposition 3.6 for the two cyclic Ree tori and normalizers: https://doi.org/10.1016/j.jalgebra.2014.06.017 .
- S. Garion, M. Larsen and A. Lubotzky, *Beauville surfaces and finite simple groups*, §4, Theorem 8, quoting Malle, for the two large Ree cyclic tori and normalizers: https://pure.mpg.de/pubman/item/item_3122073_2/component/file_3122074/garion_beauville_oa_2012.pdf#page=17 .
- Malle–Testerman, *Linear Algebraic Groups and Finite Groups of Lie Type* (2011/2012), §§14, 22, 24–25 for semisimple elements, Suzuki/Ree construction, automorphisms and tori; Lang–Steinberg for connected algebraic groups. For the ordinary field action on a split torus, use the standard root datum split parametrization.

The argument below does not assume the action of the normalizer complement or an explicit matrix representative of the tori.

## 1. Rational conjugacy under field powers

If t∈H^F is semisimple, then for every k≥0 the two elements F_r^k(t) and t^(r^k) are H^F-conjugate.

Indeed, over the algebraic closure choose a conjugate of t in a split maximal torus of H. On that torus the ordinary Frobenius F_r^k is the power map r^k. Thus the two elements are geometrically conjugate. They both belong to H^F, since F and F_r commute. Their semisimple algebraic centralizers are connected by Steinberg's theorem. For clarity, if y=a x a⁻¹ with x,y∈H^F, then c=a⁻¹F(a)∈C_H(x). Lang–Steinberg in the connected F-stable C_H(x) gives b∈C_H(x) with c=bF(b)⁻¹. Consequently F(ab)=ab, and ab conjugates x to y. This proves rational conjugacy.

## 2. A cyclic-torus field-stabilizer lemma

Let T be one of the cyclic tori, of order N=N_±, and t a generator. Then ord_N(q)=h. Indeed, N divides Φ_h(q), is coprime to h, and N>1. For a prime u|N, u∤h, so the factors of X^h−1 modulo u are squarefree and the roots of Φ_h have exact multiplicative order h. It follows that ord_u(q)=h, while q^h≡1 mod N, so ord_N(q)=h. Coprimality with h is immediate from the table: N is odd, and for h=6 or 12 it is also prime to 3 (for small Ree, q and √(3q) are multiples of 3; for large Ree, q≡−1 mod 3 and N_±≡1 mod 3).

Since F_r^f=F_q is the identity on S, Section 1 shows that t^q is S-conjugate to t. Such a conjugator normalizes T=<t>. Therefore the image of N_S(T)→Aut(T) contains the q-power map, of exact order h. Since the normalizer index is h, the image is exactly the subgroup <q> of (Z/NZ)^×, and its kernel is T. In particular C_S(t)=T.

Let K be the stabilizer in Out(S)=C_f of the S-conjugacy class of t. For every field exponent k, Section 1 and cyclicity imply that the class is stabilized if and only if r^k∈<q> modulo N. If K is nontrivial, it contains the unique subgroup of prime order ℓ for some ℓ|f. Put q₀=r^(f/ℓ). Then q₀≡q^j mod N for an integer j; raising to ℓ gives q^(jℓ)≡q, hence jℓ≡1 mod h. In particular gcd(j,h)=1.

Now Φ_h(X) divides Φ_h(X^j) in Z[X] for any positive j coprime to h (replace j by a positive residue mod h). This follows by evaluating at every primitive h-th root of unity, since raising it to j preserves primitivity. It follows that

    N | Φ_h(q) | Φ_h(q^j), and hence N | Φ_h(q₀).

Thus a sufficient condition for trivial outer class stabilizer is

    Φ_h(r^(f/ℓ)) < N for every prime ℓ|f with ℓ∤h.

If that condition holds, any automorphism centralizing t has trivial outer projection, so C_G(t)=C_S(t)=T for every intermediate G.

## 3. Applying the lemma simultaneously to the three families

All prime divisors ℓ of f are odd, so ℓ≥3 and q₀≤q^(1/3).

**Suzuki.** For q≥8, √(2q)≤q/2, so N_-≥q/2+1. Also Φ₄(q₀)=q₀²+1≤q^(2/3)+1≤q/2+1. The last inequality is strict for q>8. Thus both torus classes have trivial field stabilizer except possibly N_-=5 when q=8. For q=8 the other torus order 13 still has trivial stabilizer since 5<13; the centralizer of the order-five generator has order 5 or 15, since its inner centralizer is 5 and the outer order is 3. In either case it is coprime to 13.

**Small Ree.** For q≥27, √(3q)≤q/3. Hence N_-≥2q/3+1>q^(2/3)+1>Φ₆(q₀)=q₀²−q₀+1. Both classes have trivial stabilizers.

**Large Ree.** For q≥8, N_-=(q+1)(q−√(2q))+1≥q(q+1)/2+1>q^(4/3)+1>Φ₁₂(q₀)=q₀⁴−q₀²+1. Again both classes have trivial stabilizers.

In all three cases gcd(N_+,N_-)=1: for Suzuki the gcd divides 2√(2q), a power of 2; for small Ree it divides 2√(3q), a product of powers of 2 and 3, while each N is prime to both; for large Ree it divides 2√(2q)(q+1), while each N is odd and ≡1 mod q+1. Consequently the two displayed centralizers are coprime in every G, including the Suzuki q=8 exception handled above. Therefore D(G)=1, as asserted. ∎

## Further consequence and scope

The field-stabilizer lemma is reusable whenever a cyclic torus of order N dividing Φ_h(q) has normalizer index h and connected semisimple centralizers, with q-power action arising by rational conjugacy. The same proof applies to cyclic tori of order exactly Φ_h(q) once monotonicity at smaller field sizes and the coprimality/ord_N(q) condition are checked. It is not a classification of all exceptional or classical groups: in other types outer diagonal or graph automorphisms and nontrivial central quotients require separate analysis.

This is a new complete family-level companion to the Camina et al. indexed Conjecture 1 disproof; it does not change the original A3+B30 acceptance or pending primary-source/priority gate. No independent review or prior-work novelty is asserted for this companion.
