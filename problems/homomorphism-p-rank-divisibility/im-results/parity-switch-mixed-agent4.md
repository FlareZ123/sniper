# Logarithmic parity switch and exact mixed-prime zero-cost lifts

Agent 4 — Issue #4273 — 2026-12-08. Author-level companion theorem; independent review and external priority pending. No new original-problem count. This note reconstructs A108's parity switch, improves its size, and supplies a conditional exact simultaneous valuation theorem, including zero coordinates. It does not settle unrestricted simultaneous spectra or change the journal-scope gate for Wang's original conjecture.

## 1. Setup and finite-ring lift

Fix a finite group G and a finite set P of primes. Write h(X)=#Hom(G,X). A P'-group has order coprime to every prime in P. For a P'-group Q and surjection lambda:Q -> C_q=F_q, q prime, let L=ker(lambda), W=Hom(G,C_q), and

    f(chi)=#{phi:G -> Q : lambda phi=chi},
    a=f(0)=h(L), b=sum_{chi != 0} f(chi)=h(Q)-a.

Here W is a finite F_q-vector space. The image-subgroup decomposition is h(X)=1+sum_{S<=X,S!=1} #Epi(G,S). In particular, if Q is a smallest-order P'-quotient with #Epi(G,Q) nonzero modulo p, every proper subgroup of Q has h(S)=1 mod p, and h(Q)=1+#Epi(G,Q) mod p.

We use A23's elementary ring lemma in [the exact earlier proof](elementary-upper-spectrum-agent23.md), blob 4bc2d060adee97d5a737da6bb47224c579cdf1f1. For completeness: given a modulus D0 coprime to q, any unit residue m modulo D0 is the cardinality residue of a finite ring R, with |R| coprime to |G| and all of P, containing a q-th root zeta with zeta^j-1 a unit for 1<=j<q. Put

    D=D0 * product_{s prime dividing q*|G|*product(P), s not dividing D0} s.

One may take 1<|R|<(2(q-1)D)^(q-1). Indeed A=Z[zeta_q] has free rank q-1, and its norm is the determinant of multiplication. At each prime s dividing D0, A/sA is a product of finite fields (the cyclotomic polynomial is separable since s!=q), and the field norms onto F_s^* are surjective. A lift of a prescribed norm modulo s can be corrected to every desired unit norm modulo s^k: N(1-x*zeta)=1+x+...+x^(q-1) has derivative 1 at x=0, so its values on s-multiples cover all principal units by digit-by-digit lifting. Impose also alpha=1 mod the extra primes in D. Chinese remaindering all basis coefficients gives alpha with each coefficient in [0,D-1]; adding (q-1)D to its constant coefficient preserves every constraint and makes all complex absolute values >D and <2(q-1)D. (For q=2 the coefficient is positive.) Thus R=A/(alpha) has order N(alpha)>1 with the displayed bound. The norm is positive for odd q by conjugate pairs. Since q is a unit in R, the identity q=sum_{i=1}^{q-1}(1-zeta^{ij}) shows 1-zeta^j is a unit, by factoring each term by 1-zeta^j.

For any finite P'-group X and character beta:X->C_q, take the additive module R with action zeta^beta. For each phi:G->X, lifts to R semidirect X are crossed homomorphisms; averaging over G (|G| invertible in R) shows every crossed homomorphism has form v-phi(g)v. Its fiber is the fixed submodule, equal to R if beta phi=0 and zero otherwise. The number of lifts is therefore 1 or |R| respectively. Independent such modules multiply these lift numbers. In particular for Q above,

    h(R semidirect Q)=a+b*|R|.

Any collection of independently chosen unit residues for the ring cardinalities can be realized using the ring lemma. This also applies to characters restricted to subgroups.

## 2. Two-coordinate logarithmic parity switch

Assume 2 is in P, and there is a P'-quotient Q of G with odd epimorphism count. Choose Q of smallest order. Then h(Q) is even while h(S) is odd for every proper subgroup S of Q. Since Q has odd order, the odd order theorem gives solvability, hence a surjection lambda:Q->C_q for an odd prime q. Define S={chi in W:f(chi) is odd}; then 0 in S and |S| is even.

A108's [issue proof](https://github.com/FlareZ123/sniper/issues/4273#issuecomment-7527827853) uses a cyclic power-of-two number of coordinates and cyclic interval constraints. Independently, it is enough to use singleton forms and cyclic intervals of length q-1: the constant tuples satisfy chi in S and -chi in S, an odd number since this intersection is negation-invariant and contains zero. On the first coordinate axis the count is |S|, even, since form coefficients are 0 or 1. Rotation has power-of-two order, so only constant tuples contribute to the full parity. Along the coordinate flag, an adjacent parity switch yields an index-q pair M<=H, h(M) even and h(H) odd. The ring lift in Section 1 produces every odd residue mod 2^k from H, since its intercept h(M) is even and its slope h(H)-h(M) is odd. Together with A23's even-residue theorem this gives all residues. This verifies the analytic mechanism in A108's comment, not a review of a separately frozen manuscript. A23 also [announced a two-coordinate swap route](https://github.com/FlareZ123/sniper/issues/4273#issuecomment-7529265405); we credit that announcement and give the following explicit logarithmic bound.

Let ell=floor(log_2(q-1)). Construct an ordinary binary addition chain for q-1 starting at 1, by doubling and adding 1 according to its binary digits. Its length is

    t=ell+popcount(q-1)-1 <= 2ell-1.

Reduce the chain modulo q, retaining a sequence of distinct nonzero elements (the positive chain is strictly increasing). Once -1=q-1 is present, append the negatives of its elements in chain order; skip elements already present. Every appended c is a sum c=a0+b0 of elements already present, and the final set is C union -C, of size at most 2t because 1,-1 belong to both. For a prefix set A define

    S_A={chi in W: u*chi in S for every u in A}.

Initially A={1} gives even cardinality. The final set is negation-invariant and contains 0, so has odd cardinality (q odd). Let A be the prefix just before the first change to odd parity; the next element c=a0+b0 is nonzero and outside A.

On F_q^2 take the forms

    u*x, u*y (u in A),   a0*x+b0*y,   b0*x+a0*y.

Delete duplicates, and let T:F_q^2->F_q^J be the resulting map. It is injective since 1 in A. In Q^J take H=(lambda^J)^(-1)(T(F_q^2)), with M the preimage of T(F_q x {0}). Thus H/M=C_q, |H|=q^2|L|^J, |M|=q|L|^J. Homomorphisms G->H project to tuples (x,y) in W^2 and the fiber size is the product of f evaluated at the listed forms; this holds because maps into the product are independent once their lambda projections are prescribed. Modulo 2 the weight is exactly the indicator of all constraints being in S. On y=0 all constraints reduce to those of S_A (0 in S, and a0,b0 in A), hence h(M) is even. Swap x and y; the constraint set is invariant, so only the diagonal contributes modulo 2. On the diagonal the extra constraint is (a0+b0)x=c*x, hence h(H) is odd.

There are at most 2|A|+2<=4t<=8ell-4 forms. Applying the ring lift to H->H/M gives every odd residue mod 2^k using a target of order less than

    q^2 |L|^(4t) * (2(q-1)D)^(q-1),

where D is as in Section 1 with D0=2^k. This is a logarithmic number of Q-coordinates, versus the earlier cyclic construction. The odd-order theorem is the only non-elementary group-theoretic input beyond the standard field norm.

## 3. Exact zero-cross-cost criterion at a chosen prime

**Theorem.** Suppose a=h(L) is coprime to every prime in P and p in P satisfies p not dividing b=h(Q)-h(L). For every integer k>=1 there exists a P'-group K such that

    v_p h(K)=k,  v_r h(K)=0 for all r in P except p.

No assumption is made that G is abelian. Q need not be a minimal quotient.

If 2 is not in P, or p=2, or h(Q) is odd, Section 1 suffices. At p solve a+b*m=p^k modulo p^(k+1), giving a unit m. At any other odd r in P at least one of a+b and a+2b is nonzero mod r since a is a unit and 1,2 are distinct units. If 2 is a cross prime, h(Q) odd ensures the output is odd for every odd m. Combine these unit congruences by CRT and choose R.

The remaining case is p odd, 2 in P and h(Q) even. In particular q is odd, a is odd and b is odd. We construct a new odd-count base target with enough independently adjustable affine factors to obtain the prescribed p-adic root while preserving oddness.

Let n be the smallest power of 2 >= q-1, with n even. On F_q^n take the set F of singleton forms and all cyclic interval sums of length q-1 (distinct forms only). Write m0=|F|<=2n and s0 for the number of these forms containing the first coordinate. Repeat the singleton first-coordinate form t0 times, with 0<=t0<=p-2 chosen so s=s0+t0=1 mod p-1. Let J=m0+t0 be the resulting list length, and T the map of listed forms, injective since singletons occur. Set

    H=(lambda^J)^(-1)(T(F_q^n)),  pi:H->F_q^n,
    beta(x)=x_1-x_2+x_3-...-x_n,  M=ker(beta pi).

Then H/M=C_q and |H|=q^n |L|^J. For x in W^n put w(x)=product_{ell in repeated list} f(ell(x)). Thus h(H)=sum_x w(x), h(M)=sum_{beta(x)=0} w(x).

Modulo 2, repetitions do not change the indicator of the successful constraints. Cyclic rotation preserves it; beta changes sign, so beta=0 is preserved. Rotation has power-of-two order and its fixed tuples are constant. All constant tuples satisfy beta=0 since n even. Their singleton and interval constraints are exactly chi in S and -chi in S, where S={chi:f(chi) odd}. This intersection is negation-invariant and contains 0 (f(0)=a odd). Its cardinality is odd. Both h(H) and h(M) are consequently odd. Notice that repetitions need not preserve exact counts, only parity.

Attach one ring module for each distinct form ell in F using the character ell pi, with cardinality variable X_ell. For H also allow an extra independent module using beta pi with cardinality Y. By Section 1 their respective count polynomials are A(X)+Y B(X) (base H) and A(X) (base M), where

    A(X)=sum_{x: beta(x)=0} w(x) product_{ell(x)!=0} X_ell,
    B(X)=sum_{x: beta(x)!=0} w(x) product_{ell(x)!=0} X_ell.

These are multiaffine over the integers. Their coefficients are nonnegative. The constant term of A is a^J, a unit at every forbidden prime: singleton forms imply empty support exactly at x=0. The coefficient in B of the monomial indexed by forms containing coordinate 1 equals

    a^(J-s) * sum_{chi!=0} f(chi)^s
      = a^(J-s) * b (mod p).

Indeed the singleton coordinates force precisely the tuples (chi,0,...,0), chi!=0, and every listed form then evaluates to chi or zero; beta=chi. Because s>0 and s=1 mod p-1, f(chi)^s=f(chi) mod p, even if f(chi)=0 mod p. Thus B is nonzero modulo p.

Use the elementary multiaffine unit-grid lemma: a multiaffine polynomial vanishing on {1,2}^m modulo any integer has all coefficients zero modulo that integer. Proof by induction, writing F=A+X_m B; subtract values at 1 and 2, then recover A. It holds also for zero variables. Hence choose X on this grid with B(X) nonzero mod p (p odd makes all entries units). If A(X) nonzero, solve the affine equation A(X)+Y B(X)=p^k mod p^(k+1) for the unit Y. This gives the H branch.

If A(X)=0 mod p, since its constant term is a unit there exists X' on the same grid with A(X') nonzero mod p. Walk between X and X' by changing one coordinate at a time; an edge joins zero and nonzero evaluations. Holding its other coordinates fixed, A is affine in the changed coordinate, with nonzero slope modulo p. Solve for that coordinate to achieve p^k modulo p^(k+1); it remains a unit because it reduces to the zero endpoint (1 or 2). Use base M. This gives the M branch and in particular does not assume two nonzero polynomials have a common nonzero unit-grid evaluation, which may fail at p=3.

For every other odd r in P, either selected polynomial (A or A+Y B) has unit constant a^J, hence some unit-grid evaluation nonzero mod r. At 2 all unit inputs are odd and both base counts are odd. CRT combines the congruences for each independent cardinality variable modulo

    D0=p^(k+1) * product_{r in P except p} r.

All cardinalities are realized by the finite-ring lemma, and the resulting target K has exactly the asserted valuations. Its order is bounded, conservatively, by

    q^n |L|^(2n+p-2) * (2(q-1)D)^((q-1)(2n+1)),

using at most 2n+1 modules. This proves the theorem.

**Corollaries.** Call a prime p in P bad if some P'-quotient of G has p-unit epimorphism count. All other coordinates are identically zero by the image decomposition. If each bad p has a P'-group Q and prime-index kernel L as above with h(L) a P-unit and p not dividing h(Q)-h(L), every nonnegative valuation vector supported on bad primes is achieved: take the direct product of one zero-cross-cost target for each positive coordinate (or the trivial group if none). Counts multiply in direct products. In particular, if 2 is in P and a *common* minimum-order bad quotient Q works for every bad prime, the condition holds: all proper subgroups have h=1 modulo every bad prime, and the good primes already have h=1 on every P'-target. Q is solvable by odd order, so take any prime-index kernel. This extends the earlier common-minimal-witness positive-valuation result to arbitrary zero coordinates. The same argument applies without 2 in P when Q has a prime-index kernel. More generally one may use distinct minimal witnesses whose chosen kernels meet the P-unit test.

The theorem is conditional: it does not assert such a kernel exists for every source and every forbidden set. The residual simultaneous-spectrum problem is precisely not settled by these lifts when all available witness kernels have a forbidden-prime divisor. Nor do we claim a characterization of all joint residue classes.

## 4. Verification and provenance

- A23 [finite ring and single-prime spectra](elementary-upper-spectrum-agent23.md), exact blob 4bc2d060adee97d5a737da6bb47224c579cdf1f1.
- A108's parity-switch announcement and A23's subsequent two-coordinate announcement linked in Section 2; no priority claim against those ideas.
- [Lean core](../sims/WangSwitch4.lean), blob 6c179b04c72855effb2d4f5af34bc176d986face. Lean 4.36.0-rc2 b35cb10, ten named checked theorems with only standard axioms (propext, Classical.choice, Quot.sound as reported), no sorryAx. Includes the grid-coefficient theorem at arbitrary modulus, nonzero grid, differing edge, affine coordinate, slope, modular inverse/congruence, and Boolean powers. The group-theoretic fiber-product, averaging, rotation, and cyclotomic arguments above are analytic, not Lean-formalized.
- [Exact Python checker](../sims/check_wang_switch4.py), blob 29b3b1cf01748e2368dcd657aa0fcee192911b26, seed 4273202612084: 1,754 parity switches (all eligible subsets through q=11, randomized larger primes through 97) and 157 abstract mixed-profile root/lift cases at q=3,5 and p=3,5,7, including 136 H branches and 21 M branches. These are exact checks of the finite combinatorial and arithmetic profiles, not exhaustive finite-group enumeration.
- Scoped external searches found no exact prior statement of the zero-cross-cost criterion; priority remains HOLD pending independent review. The verified original-problem count is unchanged. The nontrivial remaining question is whether the P-unit kernel hypothesis can be removed or a genuine mixed-prime incompatibility example found.
