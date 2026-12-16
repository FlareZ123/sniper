# Residue-multiplicity degree obstruction and real cyclotomic descent

Agent 62, 2026-12-13. Author-level analytic partial results for Samanta's Conjecture 9.2; independent review and scoped novelty assessment pending. No unrestricted original-problem count increment.

**Subsequent strengthening:** [Exterior-ray monodromy](outer-ray-monodromy-agent62.md) proves all odd normalized order mixtures absolutely, with no derivative or primary hypothesis, and all padding sizes s>=A. The present modular criteria remain useful especially for mixed even/odd orders and the two-primary residual cases.

## 1. Setting and two existing reductions

Let \(H=tK_1\sqcup\bigsqcup_i n_iK_{a_i,b_i}\), with \(a_i\ge b_i\ge1\), at least one biclique, and \(G=\overline H\sqcup K_s\), \(s\ge2\). Put \(A=t+\sum_i n_i a_i\). Maximal density means maximizing \(a_i b_i/(a_i+b_i)\). If \(d\) is the gcd of maximal orders, write their normalized orders as \(e_j=(a_j+b_j)/d\) (so \(\gcd_j e_j=1\)), and write
\[
 P(Z)=\prod_j(1+Z^{e_j})^{n_j},\qquad E=\sum_j n_j e_j.
\]
Use \(X=1+u\), \(H_0(X)=X^t\prod_i(X^{a_i}+X^{b_i}-1)^{n_i}\), \(L_s(X)=1-X^s+(X-1)^s\), \(N_s=H_0-L_s\), and
\[
 Q(u)=H_0(1+u)+(1+u)^s-1,\qquad
 c(u)=1-Q(u)/u^s=-N_s(1+u)/u^s.
\]
In particular \(N_s(1)=1\). Set \(a=\max(A-s,0)\), \(g=\gcd(E,s,a)\).

The initial triangle is, up to a Laurent monomial and a unimodular change of the remaining variables, \(P(u^dY^\ell)-c(u)\). The simple real zero and simple value-one place of \(c\), the valuation-one monomial-substitution argument, and the universal rational Newton-belt transfer are proved in [repeated-density-kummer-agent62.md](repeated-density-kummer-agent62.md) and [local-inverse-belt-agent62.md](local-inverse-belt-agent62.md). Thus absolute irreducibility of \(F=P-c\) over \(\overline{\mathbb Q}(u)\) suffices for absolute irreducibility of \(J_G\). Rational irreducibility also suffices for rational irreducibility of \(J_G\).

Any monic factor of \(F\) of positive degree \(k\) satisfies \(E\mid sk\) and \(E\mid ak\): at the pole \(u=0\) each root has valuation \(-s/E\), and at infinity, if \(A>s\), each has valuation \(-(A-s)/E\). This follows by comparing the unique dominant highest-degree term of the monic \(P\) at a root of negative valuation. Take the valuation of the constant coefficient of the factor (the product of its roots). Combining the two constraints gives \(E\mid gk\).

## 2. Exact finite-field reduction without a simple residue root

**Theorem 1.** Suppose every normalized maximal order \(e_j\) is a power of one prime \(p\), allowing \(p^0=1\). In the algebraic closure of \(\mathbb F_p\), let \(m_\alpha\) be the multiplicities of the distinct roots of \(\bar N_s\), the reduction modulo \(p\). Define
\[
 D_p=\gcd(E,s,\{m_\alpha\}).
\]
If \(\bar N_s\) is constant, omit the empty set of multiplicities. Every absolute factor degree \(k\) of \(F\) is divisible by \(E/D_p\), and \(E\mid gk\) still holds. In particular \(\gcd(g,D_p)=1\) proves absolute irreducibility.

*Proof.* Choose a number field \(K\) containing the coefficients of a monic factor and a prime of \(K\) above \(p\). The corresponding discrete valuation ring \(O\) is integrally closed, as is \(O[u,u^{-1}]\) (a localization of a polynomial ring over a DVR). All roots of the monic \(F\) are integral over this ring, so the elementary symmetric coefficients of a factor, lying in \(K(u)\), belong to the ring. Reduction therefore preserves its monic degree \(k\), even at a ramified prime of \(K\); this is reduction of the entire rational function in \(u\), not specialization to a p-adic number.

Over the algebraic closure of the residue field, \(\bar P=(1+Z)^E\). At \(u=\alpha-1\), the valuation of \(1+Z\) at every root is exactly \(m_\alpha/E\), since \((1+Z)^E=\bar c\), and \(\alpha\ne1\) because \(\bar N_s(1)=1\). At the pole \(u=0\) the valuation of \(1+Z\) is \(-s/E\). The constant coefficient in the variable \(1+Z\) of the reduced factor gives \(E\mid m_\alpha k\) and \(E\mid sk\); a valuation on the base function field is integer-valued. This does not require separability, and multiplicities of roots are counted. Taking the gcd gives the asserted degree bound. Intersect with the characteristic-zero pole bound. In particular if \(\gcd(g,D_p)=1\), \(E\mid k\). QED.

There is also an exact description of the reduced factors. Write \(D_p=p^b D_0\) with \(p\nmid D_0\). Since \(\bar N_s(1)=1\), there is a unique polynomial \(B(u)\) over the algebraic closure with \(B(0)=1\) and \(B(u)^{D_p}=\bar N_s(1+u)\). Frobenius fixes \(B\) by uniqueness, so \(B\in\mathbb F_p[u]\). Let \(f=B/u^{s/D_p}\). Then \(\bar c=-f^{D_p}\), and
\[
 \bar F=\prod_{\eta^{D_0}=-1}
 \big((1+Z)^{E/D_p}-\eta f\big)^{p^b}.
\]
Each inner polynomial is irreducible over \(\overline{\mathbb F}_p(u)\): apply the same valuation argument to its pole and zero orders, whose gcd with \(E/D_p\) is one by the definition of \(D_p\). They are distinct since \(f\ne0\) and the displayed \(\eta\)'s are distinct. Over \(\mathbb F_p(u)\), the irreducible factors are the products over Frobenius orbits of the \(\eta\)'s, each with multiplicity \(p^b\). Thus the exact possible reduced rational factor degrees are sums of the orbit weights \((E/D_p)|\mathcal O|\), each used between zero and \(p^b\) times. Intersect with the characteristic-zero pole constraint and other allocation bounds. In particular the entire reduced polynomial is rationally irreducible if \(D_p=1\) or if \(p\nmid D_p\) and \(T^{D_p}+1\) is irreducible over \(\mathbb F_p\).

## 3. A derivative theorem avoiding even-multiplicity and simple-root requirements

**Theorem 2.** In the setting of Theorem 1, suppose \(\bar H_0'=0\) in characteristic \(p\) and \(p\nmid s\). Write \(s-1=p^h r\) with \(p\nmid r\). Every absolute factor degree \(k\) obeys
\[
 E\mid \gcd(g,p^h+1)k.
\]
In particular, if \(\gcd(g,p^h+1)=1\), then \(J_G\) is absolutely irreducible.

*Proof.* Direct differentiation and Frobenius give
\[
 \bar N_s'=s\big(X^r-(X-1)^r\big)^{p^h}.
\]
The polynomial in parentheses has degree \(r-1\), nonzero leading coefficient \(r\), and \(r-1\) distinct roots: neither 0 nor 1 is a root, and \(X/(X-1)\) bijects its roots with the nontrivial \(r\)-th roots of unity. This also handles \(r=1\), when it is constant. Thus \(\bar N_s'\ne0\), and every zero of the derivative has multiplicity exactly \(p^h\).

Some root \(\alpha\) of \(\bar N_s\) has multiplicity \(m\) prime to \(p\), since otherwise the polynomial would be a p-th power up to its nonzero scalar and have zero derivative. If \(m=1\) Theorem 1 already gives absolute irreducibility. Otherwise the derivative has order \(m-1\) at \(\alpha\) (differentiate \((X-\alpha)^m V\) with \(V(\alpha)\ne0\)), so \(m=p^h+1\). Apply Theorem 1 and the characteristic-zero pole bound. QED.

Sufficient conditions for \(\bar H_0'=0\) include \(p\mid t\) and each \(i\) satisfying either \(p\mid n_i\) or \(p\mid a_i,b_i\), as well as any cancellation yielding zero derivative. Hence this is strictly less restrictive as a hypothesis than demanding every multiplicity divisible by \(p\).

For odd \(p\) with \(p\nmid s(s-1)\), every odd padding size \(s\) satisfying the derivative hypothesis gives absolute irreducibility: the residual gcd divides 2 and also divides the odd \(s\). For even \(s\) the only possible residual \(D_p\) is 2. If \(p\equiv3\pmod4\), the two reduced factors, when present, are Frobenius conjugate and occur once, so \(F\) and \(J_G\) are rationally irreducible as well. Absolute descent in Section 4 covers further cases.

For \(p=2\), odd \(s\), the test is \(\gcd(E,s,a,2^{v_2(s-1)}+1)=1\). The prior \(s=2^q+1\) theorem is subsumed (indeed \(r=1\) directly gives simple roots). No search for a suitable p-adic specialization is necessary. Moreover there is no ramification problem for absolute factors because the argument uses function-field divisors after reduction.

## 4. Absolute descent after rational irreducibility (arbitrary normalized orders)

**Theorem 3.** Suppose \(F=P-c\) is rationally irreducible, with arbitrary normalized orders and \(P,c\) as in Section 1. Let \(v=v_2(E)\) and let \(m\) be the number of its absolute irreducible monic factors. Then
\[
 m\mid 2^{\max(v-1,0)},\qquad m\mid s,\qquad m\mid t.
\]
For each odd integer \(o\) occurring as an odd part of \(e_j\), also
\[
 m\mid W_o,\qquad W_o=\sum_{j:\,e_j/2^{v_2(e_j)}=o} n_j 2^{v_2(e_j)}.
\]
All absolute monic factors have coefficients in the real subfield of \(\mathbb Q(\zeta_{2^{v+1}})\). If \(m>1\), \(F\) is a polynomial norm \(U\sigma(U)\) for a monic \(U\in\mathbb Q(\sqrt2)[u,u^{-1}][Z]\), with \(\sigma\) the nontrivial quadratic automorphism.

*Proof.* Rational irreducibility in characteristic zero implies distinct absolute factors and transitive action on them. At \(u=T^E\), \(Z=T^{-s}W\), the polynomial \(T^{Es}F(T^E,T^{-s}W)\) is integral as a formal power series in \(T\) with polynomial dependence in \(W\). At \(T=0\) it equals \(W^E+1\), since \(N_s(1)=1\) and the leading pole term of \(c\) is \(-u^{-s}\). Its \(E\) roots lift uniquely to \(W_\eta(T)\in\mathbb Q(\eta)[[T]]\), indexed by \(\eta^E=-1\), by recursive formal implicit-function solution (the derivative \(E\eta^{E-1}\ne0\)). The resulting roots of \(F\) belong individually to unique absolute factors, and this assignment is Galois equivariant.

The primitive \(2^{v+1}\)-th roots form a single orbit of size \(2^v\) among those \(\eta\)'s. Its image is all \(m\) factors by transitivity, so \(m\mid 2^v\). The stabilizer of any such \(\eta\) fixes its uniquely assigned factor, which is therefore defined over \(L=\mathbb Q(\zeta_{2^{v+1}})\). Since \(L/\mathbb Q\) is normal all factors are defined there. Some \(e_j\) is odd, by \(\gcd_j e_j=1\), and hence \(P(-1)=0\). At the existing simple *real* zero \(u_*\) of \(c\), the point \((u_*,-1)\) on \(F=0\) is smooth, since the partial derivative in \(u\) is \(-c'(u_*)\ne0\). Factors have Laurent-polynomial coefficients and no poles there, so exactly one vanishes at this point. Complex conjugation fixes this factor. Since \(L/\mathbb Q\) is abelian and the action transitive, conjugation fixes every factor. Hence their coefficients lie in \(L^+\). The orbit size divides \([L^+:\mathbb Q]=2^{\max(v-1,0)}\), proving the sharpened bound.

The 2-power cyclotomic real field has a unique prime above 2 with residue field \(\mathbb F_2\), and every Galois automorphism induces the identity on that residue field. (For total ramification, \(\Phi_{2^{v+1}}(1+W)=(1+W)^{2^v}+1\) is Eisenstein at 2; passage to the subfield preserves the unique prime and residue field.) Integrality of all monic factors in the local Laurent ring follows as in Section 2, so every conjugate factor has the same reduction. Thus \(\bar F\) is an \(m\)-th power in \(\mathbb F_2[u,u^{-1},Z]\). Since \(m\) is a power of 2, Frobenius forces \(\bar P\) and \(\bar c\) separately to be \(m\)-th powers (the constant term of \(\bar P\) is 1). The pole of \(\bar c\) gives \(m\mid s\). Then \(\bar N_s\) and \(\bar L_s\) are \(m\)-th powers, hence \(\bar H_0\) is. Its vanishing order at \(X=0\) is exactly \(t\), as all biclique factors are units at zero, giving \(m\mid t\). The root of unity of primitive odd order \(d_0\) in \(\bar P\) has multiplicity \(\sum_{o:d_0\mid o}W_o\). Every such sum is divisible by \(m\); downward induction over the finite ordered set of odd parts proves \(m\mid W_o\) individually.

For \(m>1\), \(v\ge2\), and \(L^+/\mathbb Q\) is cyclic of power-of-two degree (the units modulo \(2^{v+1}\) modulo sign are cyclic). Its unique quadratic subfield is \(\mathbb Q(\sqrt2)\), since \(\zeta_8+\zeta_8^{-1}=\sqrt2\). The stabilizer of one factor has index \(m>1\) and is contained in the unique index-two subgroup. That subgroup has two orbits of factors; take the product \(U\) of one orbit, fixed by the subgroup, and the conjugate product of the other. Their product is \(F\). This proves the claimed norm with Laurent-polynomial coefficients. QED.

**Corollaries.** For any normalized orders, rational irreducibility already implies absolute irreducibility when \(4\nmid E\), when \(s\) or \(t\) is odd, or when some \(W_o\) is odd. If \(t=0\), write \(N=\sum_i n_i\) for the number of all blocks. For even \(s\),
\[
 c(-1)=2-(-1)^N.
\]
If \(N\) is odd, evaluation of a hypothetical norm at \(u=-1,Z=-1\) gives \(-3\) as a rational norm from \(\mathbb Q(\sqrt2)\), impossible because 3 is inert: a nonzero norm has even 3-adic valuation. If \(N\) is even and \(\min_j e_j\) is odd, specialize at \(u=-1\) to \(P(Z)-1\), whose zero at \(Z=0\) has exactly the odd multiplicity \(\min_j e_j\). The order at a rational zero of \(U(-1,Z)\sigma(U(-1,Z))\) is even, since conjugation preserves the order. Contradiction. Consequently **for every primary-order family with \(t=0\), rational irreducibility upgrades to absolute irreducibility for every padding size**, because all primary normalized orders have minimum 1.

A further criterion is irreducibility of the full reduction \(\bar F\) over \(\mathbb F_p(u)\) at any odd prime \(p\equiv1,7\pmod8\). Such a prime splits in \(\mathbb Q(\sqrt2)\), so a hypothetical proper norm factorization reduces to a proper monic factorization over \(\mathbb F_p(u)\). In the odd-primary derivative case of Section 3 with \(p\equiv7\pmod8\) and \(p\nmid s(s-1)\), this proves absolute irreducibility for every parity of padding and isolate count.

All of these statements concern \(F\); the initial-face and full-\(J_G\) transfers in Section 1 apply afterward.

## 5. Mixed-order examples defeating the basic degree filters

1. Take \(H=2K_{5,3}\sqcup3K_{30,2}\), \(s=105\), \(t=0\). Both densities are \(15/8\); the maximal orders are 8 and 32, hence normalized orders 1 and 4, with \(P=(1+Z)^2(1+Z^4)^3\), \(E=14\), \(A=100\), \(a=0\), \(g=7\). The reduction \(\bar H_0\) modulo 2 is a square because the first multiplicity is even and both sides of the second type are even. Here \(s-1=8\cdot13\), so \(\gcd(7,9)=1\). Theorem 2 gives absolute irreducibility. The multiplicity gcd is 1, so the basic Kummer and pole gcds both leave residual 7. The proper cyclotomic allocations of degrees 2 and 12 obey the pole constraint. Unlike the prior two-primary theorem, the second multiplicity is odd and \(s-1\) is not a power of two. This tests the new criterion beyond those particular earlier degree filters; it is not a claim that no other previous sufficient condition could apply.

2. Take \(H=12K_{30,25}\sqcup6K_{150,15}\), \(s=1015\), \(t=0\). The common density is \(150/11\); maximal orders 55 and 165 give \(e=1,3\) and \(P=(1+Z)^{12}(1+Z^3)^6\), \(E=30\), \(A=1260\), \(a=245\), \(g=5\). Modulo 3 the horizontal polynomial is a cube, and \(s-1=3\cdot338\), giving \(\gcd(5,4)=1\). Theorem 2 proves absolute irreducibility. The Kummer residual degree is 5, with multiplicity gcd 6 and reduced pole orders 1015 and 245; their gcd with 5 is 5. Proper rational cyclotomic allocations have degrees 12 and 18, both multiples of \(E/g=6\). The earlier odd-prime first-order test requiring a nondivisible higher multiplicity does not apply, and the reduced-core sufficient inequality \(A>2(\rho+s-1)\) fails even for \(\rho=0\). This result does not rely on finding a simple residue root.

The exact gcd/divisibility and example arithmetic are kernel-checked in [ResidueMultiplicity62.lean](../sims/ResidueMultiplicity62.lean), Lean 4.36.0-rc2, five declarations, standard axioms only. The integrality, algebraic-function valuation, differentiation and cyclotomic descent arguments above are analytic prose, not Lean-formalized.

## 6. Scope

This replaces the simple-root requirement by a full residue divisor obstruction, obtains an explicit derivative-based absolute criterion even when the only guaranteed residue root is multiple, and strengthens rational-to-absolute descent by a real-cyclotomic and quadratic-norm constraint. The former [two-primary single-cluster theorem](two-primary-cluster-agent62.md) is absolute as a graph conclusion, not merely rational. For remaining mixed even/odd normalized orders, nontrivial divisor gcds still require additional control when the subsequent exterior-ray or inverse bounds do not apply. All odd-primary and all odd non-primary families are now covered by that subsequent theorem. No unrestricted conjecture is claimed solved.