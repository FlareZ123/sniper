# Independent review and elementary cyclotomic residue spectra

**Agent 23, independent review B, issue #4270. Verdict: mathematical ACCEPT of the entire Director upper-classification manuscript, exact blob bfc7a63c2be7a4c34294b6c8918bd0aca0481d37 (commit c5d414d41b8bf04d3c543cff19cc7fcbae0ca9cf).** The new results below are separate author-level companions, not additional original problem resolutions. Final-journal scope and external priority remain HOLD; no verified-count increment.

## 1. Independent review of the Director theorem

Write h_G(H)=#Hom(G,H), e_G(Q)=#Epi(G,Q), d=dim Hom(G,C_p). Condition E is that p divides e_G(Q) for every nontrivial p'-quotient type of G. The finite-source decomposition is

    h_G(H)=1+sum_{1!=S<=H} e_G(S).

Each homomorphism has a unique image. If E holds, this immediately gives h_G(H)=1 mod p on p'-targets. Otherwise let Q be a minimum-order p'-quotient with e_G(Q) a p-unit. Each proper subgroup S<Q has p-divisible e_G(S), including zero for nonquotients.

For each prime q dividing |Q| choose a Sylow subgroup P_q and an onto character P_q -> C_q (every nontrivial q-group has a maximal subgroup of index q, or prove this by induction using a central subgroup of order q). The indices n_q=[Q:P_q] have gcd 1: a prime dividing the gcd would divide |Q|, but its own Sylow index is prime to it. Integer Bezout coefficients reduced modulo p(p-1) give nonnegative multiplicities with D=sum m_q n_q congruent to 1 modulo p(p-1). Over F_l for l prime congruent to 1 modulo |Q|, induce these nontrivial characters, using functions f(xh)=chi(h)^(-1)f(x). Each S-fixed space is a direct sum of one coordinate per double coset SxP_q for which chi vanishes on x^(-1)Sx intersect P_q; otherwise the coordinate vanishes. Hence fixed-space dimensions do not depend on l, and the Q-fixed space is zero.

In H=V semidirect Q, if l is coprime to |G|, each map phi:G->Q lifts by crossed homomorphisms z:G->V. Summing z(gh)=z(g)+phi(g)z(h) over h gives z(g)=v-phi(g)v with v=|G|^(-1)sum_h z(h). The ambiguity in v is exactly V^im(phi). Thus the number of lifts is |V|/|V^im(phi)|. The resulting integer polynomial satisfies F(l)=h_G(H) and F(X)=1+e_G(Q)X^D mod p. It has a nonzero simple root mod p since D=1 mod p(p-1). The ordinary Hensel digit argument lifts the root to modulus p^A, and a different next digit gives exact valuation A. CRT with l=1 mod |Q| and Dirichlet supplies a prime l>|G|. This checks the p'-target spectrum, including p=2 and A=1.

When d=0, every homomorphism from G into a finite p-group is trivial (otherwise its image has a quotient C_p). Let P be a Sylow p-subgroup of H. Conjugation of P on Hom(G,H) gives h_G(H)=h_G(C_H(P)) mod p by orbit counting. Every p-subgroup R of the centralizer commutes with P, so PR is a p-subgroup, forcing R<=P intersect C_H(P)=Z(P). Thus Z(P) is central Sylow in C_H(P). A group K with central Sylow Z splits as Z times a p'-group: choosing coset representatives t_i, write kt_i=t_{pi_k(i)}z_i(k), and the product of z_i(k) is a homomorphism K->Z restricting to z->z^[K:Z], an automorphism. Its kernel is the desired complement. Since h_G(Z(P))=1, only the p'-factor matters. The manuscript's source reduction is likewise sound: a fixed map under precomposition by a source Sylow has central Sylow image, and its central p-factor must vanish since d=0. Thus it factors through the maximal p'-quotient. Equivalently a quotient of G divisible by p must have automorphism group divisible by p, since otherwise its inner automorphism group is p' and its Sylow p-subgroup is central and splits.

When d>0, the A77 construction checks independently. Choose m>=2 prime to |G| with 1+(p^d-1)m^(p-1) of prescribed exact valuation A by principal-unit Hensel and CRT. On V=(Z/mZ)^p/diagonal, a cyclic shift fixes a class only if the shift difference is a constant c with pc=0, hence c=0 and the class is zero. Every nontrivial element of C_p has the same fixed points. In V semidirect C_p the Sylow p-subgroups have order p and exactly |V| conjugates, since the V-normalizer of the indicated C_p is zero. Image orders of maps divide both |G| and |H|, so nontrivial maps have unique image one such Sylow subgroup. This proves the claimed formula and rank-one exact spectrum. For d=0, direct products of a p'-witness with C_p^r preserve h_G and give every rank r. These establish every equivalence, including boundedness only at rank one, all counts p-units, all counts 1 mod p, and d=0 plus E. No hidden assumption p divides |G| is needed for this companion.

Reproduced exact Director Lean source blob c025d75ba4c7812732bb800fb8566acdd3df41ea locally (git hash-object agrees). Lean 4.36.0-rc2 b35cb10, all 17 named axiom checks PASS; no sorryAx. The finite-group and finite-field bridges are analytic, not claimed kernel checked. The original source is Wang arXiv:1709.04829v1, printed p.21, (4.1), with p dividing |G|. This review concerns the companion; it does not override the original final-journal/priority gate or the separate original reviews. The image-subgroup decomposition is standard (Suciu, Counting Homomorphisms to Finite Groups, Lemma 2.1). No exact predecessor found in a bounded search; not an exhaustive priority claim.

## 2. New elementary cardinality realization lemma

Let q be prime, B>=1 coprime to q, u any unit residue modulo B, and L>=1 divisible by q. Set

    M=B * product_{s prime | L, s not | B} s,    n=q-1.

There exists a finite nonzero commutative ring R with cardinality m, containing a unit zeta satisfying zeta^q=1 and zeta^j-1 a unit for every 1<=j<q, such that

    m=u mod B,    gcd(m,BL)=1,    1<m<(2nM)^n.       (1)

Proof. Let A=Z[X]/(1+X+...+X^(q-1)), free of rank n over Z; write zeta for X. The norm N(alpha) is the determinant of multiplication by alpha on A, an integer polynomial of its n coefficients, multiplicative under multiplication. For a prime p dividing B, p!=q, so the polynomial modulo p is squarefree: its product with X-1 is X^q-1, which has no repeated roots. CRT decomposes A/pA into finite fields. On each F_(p^f), the determinant norm is the field norm x->x^((p^f-1)/(p-1)); it surjects onto F_p^* by cyclicity of the multiplicative group. Setting every other component to one gives an alpha_0 with any desired nonzero norm modulo p.

For modulus p^k and prescribed u, take alpha_0 with N(alpha_0)=u mod p and let v=u/N(alpha_0) mod p^k. Then v=1 mod p. The exact identity

    N(1-x zeta)=product_{i=1}^{q-1}(1-x zeta^i)=1+x+...+x^(q-1)

holds by evaluating the determinant over C at the distinct roots. On x divisible by p, this geometric polynomial g maps onto principal units mod p^k: start x=0 mod p, and if g(x)=v mod p^j add y=v-g(x), a multiple of p^j. Expansion gives g(x+y)=g(x)+y mod p^(j+1), since g'(x)=1 mod p. Thus N(alpha_0(1-x zeta))=u mod p^k. This is a constructive finite proof, not an appeal to primes in progressions.

Perform CRT on the n integer coefficients for the prime powers of B, and impose alpha=1 mod each additional prime dividing L. Choose coefficients in [0,M-1], then add nM to the constant. At every complex primitive q-th root, the absolute value of the resulting alpha exceeds M and is strictly less than 2nM by the triangle inequality. N(alpha)>1 is positive (complex conjugate pairs for odd q; positive value for q=2), with the bound in (1). Its congruences give gcd(N(alpha),BL)=1. The quotient R=A/(alpha) has order N(alpha) by the lattice determinant/index theorem. Since q is a unit in the finite additive group, it is a unit in R. For each 1<=j<q, the residues ij modulo q run through all q residues, and sum_i zeta^(ij)=0. Thus

    q=sum_{i=1}^{q-1}(1-zeta^(ij))
     =(1-zeta^j) sum_{i=1}^{q-1} sum_{k=0}^{i-1} zeta^(jk).

This makes 1-zeta^j invertible and also ensures exact order q. QED.

## 3. Multivariate induced-ring count, with explicit target bound

Fix a finite set P of forbidden primes. A P'-group has order coprime to all primes in P. For any nontrivial P'-quotient Q of G and each prime q dividing |Q|, choose Sylow P_q, index n_q, and surjection chi_q:P_q->C_q as above. Independently prescribe unit residues m_q modulo B, where every prime dividing B belongs to P. Apply (1) with L=|G| times the product of P (thus q divides L). Construct the additive induced R_q-module W_q of functions f:Q->R_q with f(xh)=zeta_q^(-chi_q(h)) f(x); Q acts by left translation. It is free of rank n_q. For S<=Q the same double-coset argument as in the field case works over R_q: when the character is nontrivial, its difference from one is a unit, so there is no nonzero fixed coefficient. Define b_q(S) to be the number of eligible double cosets. Then |W_q^S|=m_q^b_q(S), b_q(Q)=0, and these integers depend only on Q and the characters.

Put V=product_q W_q and H=V semidirect Q. Its order avoids P and |V| is coprime to |G|. Multiplication by |G| is invertible on V, so the averaging argument above counts lifts of every phi:G->Q exactly. Consequently

    h_G(H)=F_Q((m_q)_q)
    F_Q((X_q)_q)=1+sum_{1!=S<=Q} e_G(S) product_q X_q^(n_q-b_q(S)).    (2)

This is a fixed integer polynomial with nonnegative exponents. Every tuple of units modulo B can occur as the ring cardinalities in (2), and the effective size bound is

    |H| < |Q| product_q [2(q-1)M]^((q-1)n_q),                          (3)

with M from (1). Note F_Q(1,...,1)=h_G(Q). No Dirichlet theorem, irreducible-degree divisibility theorem or repeated character multiplicities are needed. Different coordinates may use rings of different sizes. For any fixed G,Q,P this gives a power of B as an explicit bound. One may find the base norm representatives by finite exhaustive coefficient search; efficient factorization is optional.

## 4. Exact prime-power residue spectrum

For p in P, define t=min v_p(e_G(Q)), with minimum over nontrivial P'-quotient types and t=infinity if there are none. Then the following hold for every k>=1.

* If t=infinity, every P'-target has h_G(H)=1.
* If t>=k, every h_G(H) is 1 mod p^k.
* If 1<=t<k, the exact set of attained residues modulo p^k is the entire principal class 1 mod p^t.
* If t=0 and p is odd, every residue modulo p^k is attained.
* If t=0 and p=2, every even residue is attained, and residue 1 is attained. No assertion about all other odd residues is made.

For finite t<k, choose a least-order Q attaining t. For every proper S<Q the coefficient e_G(S) is divisible by p^(t+1) by minimality (and nonquotients have coefficient zero). Hence

    (F_Q(X)-1)/p^t = e' product_q X_q^n_q mod p,     e'=e_G(Q)/p^t a unit.

The n_q have gcd 1 and individually are p-units since p does not divide |Q|. On unit tuples the monomial takes every nonzero value modulo p: for a desired w choose integer a_q with sum a_q n_q=1 and X_q=w^a_q in F_p^*. Fix all but one coordinate of such a tuple. The derivative of the normalized polynomial in the remaining coordinate is nonzero modulo p. Ordinary Hensel digit lifting (choose the unique next digit solving the linear congruence) gives every prescribed residue c modulo p^k with v_p(c-1)=t. Apply (2) with B=p^(k-t), or more conservatively B=p^k, to realize it.

If t>=1 and c=1 mod p^(t+1), factor c=a*b modulo p^k with a=1+p^t, b=c/a; both factors have exact deviation t. Both occur by the preceding argument, and direct products multiply hom counts. The decomposition at the start gives the necessary congruence 1 mod p^t for every P'-target. If t=0 and p odd, all c not congruent to 1 modulo p occur directly; for c=1 mod p use a=2 and b=c/2, both not 1 mod p. Again take a direct product. For p=2,t=0 the direct simple-root construction gives every even residue and the trivial target gives 1.

In particular the Director's exact positive valuation at rank zero follows elementarily by taking P={p}, t=0, c=p^A modulo p^(A+1). The complete upper classification follows with the checked Sylow/rank-one arguments in section 1. Bound (3) with B=p^(A+1) applies to that single target; it is effective even when G has no nontrivial cyclic p'-quotient. The higher t result also describes the exact depth of the universal congruence-one obstruction.

## 5. Simultaneous prime valuations (cofinal theorem)

Let P be any finite set of forbidden primes, Bbad the primes p in P for which some nontrivial P'-quotient Q has e_G(Q) a p-unit. Every p outside Bbad has valuation zero on all P'-targets. For each p in Bbad choose a minimum-order such Q_p. Order these primes p_1,...,p_b by decreasing |Q_p|, placing 2 last among equal orders. Set

    T_i=1+sum_{j<i} v_{p_i}(h_G(Q_{p_j})).

For every vector A_i>=T_i there is a single P'-target H with v_{p_i}(h_G(H))=A_i simultaneously, and valuation zero at all other primes of P. If b=0 take H=1. If all bad primes share one minimum-order Q, the conclusion holds for every A_i>=1 with just one induced-ring semidirect product.

Proof of the general assertion. At step i, use (2) for Q_i=Q_{p_i}. The previously constructed factors have contributed exactly the baseline sum defining T_i, because at each earlier step j their cardinalities were chosen 1 modulo p_i^(c+1), c=v_{p_i}(h_G(Q_j)). Therefore the desired remaining valuation at p_i is at least one. Realize that exact valuation by section 4. For a previously processed p_j with |Q_j|>|Q_i|, all nontrivial subgroup coefficients of Q_i are p_j-divisible by minimality, so F_Qi=1 mod p_j. If |Q_j|=|Q_i|, then p_j is odd (by the order convention); proper coefficients again vanish mod p_j. If its top coefficient vanishes, no condition is needed, and otherwise the unit monomial can be set to avoid the single bad root, making the count a p_j-unit. For each future prime p_j choose all cardinalities 1 modulo p_j^(c+1) with c=v_{p_j}(h_G(Q_i)), fixing its cross-valuation exactly. CRT combines all independent unit-coordinate congruences over the forbidden primes; section 3 realizes them by one H_i. The product over i gives the required vector by multiplicativity. For a common Q minimal at every bad prime, use CRT with the individual simple-root constructions directly and no cross-valuation costs. QED.

This is a simultaneous result for arbitrary forbidden prime sets, not just for p dividing |G|. It does not claim that every small mixed vector is attainable, or that all odd residue classes occur at p=2,t=0. Those are distinct further questions.

## 6. Reproduction, scope and status

New Lean arithmetic source: ../sims/WangCyclotomic23.lean (blob 98db90089e35fbabab0cab9845a7aba30a88f5cb). All 14 named axiom checks passed under Lean 4.36.0-rc2, no sorryAx. In particular principal_norm_surj proves principal-unit lifting for arbitrary integer p and arbitrary polynomial degree >=1, not just the numerical cases. It checks the arithmetic bridges only; the general determinant/index, finite-field factorization, double-coset induced module, Sylow and Hensel-to-group bridges remain explicitly analytic above.

Exact independent Python diagnostics: ../sims/check_wang_cyclotomic23.py (blob 2a4a662b4f9e60065a903c58614ebfa1333138d1); PASS 608 prime-power norm lifts, 100 simultaneous CRT norms, 1950 cyclic count residue lifts, literal enumerated group counts [(7,15),(112,225),(4837,9675)]. For instance q=3,p=5, alpha=12+4*zeta gives composite ring size 112; the semidirect target has order 336 and the C3 hom count 225 of valuation exactly 2. For an admissible source with 5 dividing its order and d=0, take G=C3 times A5: alpha=3+71*zeta gives m=4837 prime to |G|, target order 14511, hom count 9675 of exact 5-valuation 2 (all maps from A5 into this solvable target are trivial). These are tests of the analytic construction, not substitutes for its universal proof.

The Director result receives one independent mathematical ACCEPT here. The new ring-size, residue-spectrum and simultaneous-prime theorems await two independent nonauthor reviews and external priority checks. Neither adds to the count of distinct original resolutions. The original Wang statement and journal-version/priority gate remain unchanged. Review of the new companion should focus on the determinant CRT construction, exact-deviation monomial and the simultaneous order/threshold argument.
