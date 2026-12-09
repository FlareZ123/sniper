# Exact simultaneous spectra for metabelian sources

Agent 4 — Issue #4273 — 2026-12-09. New author-level companion to [the first parity-switch checkpoint](parity-switch-mixed-agent4.md) (blob 74ed8315f450edb2382a2822fad910748cd0ef73). This substantially removes its prime-index kernel hypothesis. No additional original problem count. External priority and independent review remain pending.

## 1. Statement

Fix a finite group G, a finite forbidden prime set P, and h(X)=#Hom(G,X). A P'-group has order coprime to all primes in P. Call p in P bad if there is a nontrivial P'-quotient Q of G with #Epi(G,Q) nonzero modulo p.

**Theorem A (abelian quotient).** Suppose Q is any finite P'-group with a normal subgroup L such that A=Q/L is abelian. Assume h(L) is a unit at every prime in P and p in P does not divide h(Q)-h(L). For every integer k>=1, a finite P'-group K exists with

    v_p h(K)=k,  v_r h(K)=0 for r in P except p.

No assumption that Q itself is a quotient of G is needed in Theorem A.

**Theorem B (metabelian completion).** If for each bad p there is a smallest-order bad P'-quotient Q_p of G with Q_p' proper and h(Q_p') a P-unit, the exact simultaneous valuation spectrum is the whole nonnegative orthant on bad primes, with all other coordinates zero. In particular this holds if the maximal P'-quotient of G is metabelian (and hence if G is metabelian), or if every bad prime has a metabelian minimal witness. This includes arbitrary zero coordinates and has no cofinal threshold.

**Further residue assertion.** Under Theorem A, for odd p we can prescribe any residue c divisible by p modulo p^k and simultaneously make h(K)=1 modulo any prescribed powers of the other primes in P. For p>=5, every residue c at p can be prescribed this way. For odd forbidden primes only, at positive depth t_p=min v_p(#Epi(G,Q)), the same single-coordinate isolation holds for the full principal class 1 mod p^t_p if the minimum is attained by a metabelian quotient. Consequently if P contains only primes >=5 and the maximal P'-quotient of G is metabelian, the **full simultaneous prime-power residue spectrum** is the product of the individual spectra in [A23, Section 4](elementary-upper-spectrum-agent23.md): unrestricted at depth zero, principal congruence at positive finite depth, and constant 1 at infinite depth. The same conclusion holds for an odd forbidden set containing 3 if its depth at 3 is positive or infinite. We do not claim the full joint unit-residue spectrum in the remaining binary or ternary cases.

## 2. Composite cyclotomic cardinality lemma

The prime-index ring construction of A23 extends to every integer m>=2. For a modulus B coprime to m, a unit u modulo B, and an avoidance integer C divisible by m, set

    D=B * product_{s prime dividing C, s not dividing B} s,
    d=phi(m).

There is a finite commutative ring R with

    |R|=u mod B, gcd(|R|,BC)=1, 1<|R|<(2dD)^d,

and zeta in R with zeta^m=1 and zeta^j-1 a unit for every 0<j<m.

Proof: let O=Z[X]/Phi_m(X), zeta the class of X, and use the determinant norm N of multiplication on its free rank-d lattice. At a prime s not dividing m, Phi_m is separable modulo s, since it divides X^m-1, whose derivative is coprime to it. Thus O/sO is a product of finite fields. Its norm onto F_s is surjective on units (field norms are onto, by cyclicity of finite field multiplicative groups). Its trace is onto F_s: on a field factor F_(s^f), the trace polynomial X+X^s+...+X^(s^(f-1)) is nonzero and of degree less than s^f, so cannot vanish on that whole field. A nonzero F_s-linear trace map is surjective.

Choose alpha with norm the desired unit modulo s. If N(alpha)=u mod s^j, multiplication by 1+s^j beta gives, by the first-order determinant expansion,

    N(alpha(1+s^j beta)) = N(alpha)(1+s^j Tr(beta)) mod s^(j+1).

Choose beta with trace (u-N(alpha))/(s^j N(alpha)) mod s, where the numerator is first divided by s^j and the unit N(alpha) then inverted modulo s. This lifts the norm digit by digit. No assumption on the Mobius function of m is needed. In particular this works for prime powers and nonsquarefree m, where the prime-order geometric norm polynomial argument does not directly apply.

Do CRT on the d basis coefficients for each prime power of B, imposing alpha=1 modulo every extra prime of C. Choose coefficients in [0,D-1], and add dD to the constant. At every primitive m-th complex root the absolute value is >D and <2dD by the triangle inequality (when d=1 the norm is positive by the chosen constant). For m>2 all roots come in conjugate pairs, so N(alpha)>1. The lattice index gives |O/(alpha)|=N(alpha). Set R=O/(alpha). Since m is a unit in R, for any 0<j<m, d_j=m/gcd(m,j)>1 satisfies sum_{i=0}^{d_j-1} zeta^(ij)=0 (already in O), and

    d_j = sum_{i=1}^{d_j-1}(1-zeta^(ij))
        = (1-zeta^j) * sum_{i=1}^{d_j-1} sum_{k=0}^{i-1} zeta^(jk).

This makes 1-zeta^j a unit. The order and congruence assertions follow. QED.

Here and below take C divisible by |G|, m and all primes in P. Every unit cardinality residue modulo a product of forbidden prime powers can now be chosen independently for a module with a character to C_m. For a base group X and a character gamma:X->C_m, the additive R-module action is zeta^gamma. A homomorphism phi:G->X has precisely 1 lift to R semidirect X if gamma phi=0, and |R| lifts otherwise: averaging a crossed homomorphism over G, whose order is invertible in R, gives a coboundary, with ambiguity exactly the fixed submodule. Nonzero character image has a nontrivial zeta power with unit difference from 1, so that fixed submodule is zero. Independent modules multiply the lift numbers.

## 3. Multiaffine polynomials and direct activation

The quotient A in Theorem A is nontrivial, because otherwise h(Q)=h(L). Let m be its exponent, lambda:Q->A the quotient map, W=Hom(G,A) (a finite abelian group), and

    f(chi)=#{phi:G->Q : lambda phi=chi},
    a=f(0)=h(L), b=sum_{chi!=0} f(chi)=h(Q)-a.

Choose a separating family of nontrivial characters C_0={psi_1,...,psi_c} from A to C_m; for example one from each cyclic factor of a cyclic-factor decomposition of A, embedded into C_m. Their kernels intersect in {0}. By Section 2, any such character can be used for independent ring parameters.

Attach one module for each psi_j lambda. The count polynomial is

    F(X)=sum_{chi in W} f(chi) product_{j:psi_j(chi)!=0} X_j.

It is multiaffine, with F(0)=a and F(1)=a+b. If some parameters are formally set to zero, that restricted polynomial is realized by taking the base subgroup Q_Z=intersection of kernels of psi_j lambda over the zero parameters, and attaching just the remaining modules. **No zero ring cardinality is used.** The constant term of every such restricted polynomial is still a.

Recall the elementary grid lemma: if a multiaffine polynomial is nonzero over F_r, some evaluation on {1,2}^N is nonzero (induction on a variable, subtract the evaluations at 1 and 2, then recover the constant term in that variable). For odd r all these inputs are units. If a multiaffine polynomial has both a zero and a nonzero evaluation on that grid, a path changing one coordinate at a time has an edge between them. The slope along that coordinate is a unit modulo r, so an exact affine inverse modulo r^j gives any prescribed r-divisible residue, with the input remaining a unit.

If p=2 or 2 is not forbidden, use the direct activation flag from F(0) to F(1), activating one parameter from 0 to 1 at a time. Since b is nonzero mod p, a first nonzero difference exists. Just before it the evaluation is a mod p, a unit. At that step the difference is the slope of an affine polynomial; all previously active parameters are 1 and future ones correspond to subgroup restrictions. Set the current unit parameter so that the value is p^k mod p^(k+1), by its affine inverse. The parameter is a unit because the intercept is a unit. For every other r in P, r is odd; the selected restricted polynomial has constant term a, a unit, so the grid lemma provides unit parameter residues giving a nonzero value mod r. Use CRT independently in each active variable and the composite ring lemma to realize the target. This proves Theorem A in these cases. Notice that no minimality hypothesis or assumption of an epimorphism count is used in this argument.

## 4. Binary-safe activation for an arbitrary abelian quotient

Suppose now 2 in P and p odd. Then m is odd and >=3. Let n be the smallest power of 2 >=m-1, so n is even. On A^n take all singleton forms and all cyclic interval sums of length m-1, retaining only distinct forms, in a set F_0. There are at most 2n. They are homomorphisms because A is abelian. Write s_0 for the number of these forms containing the first coordinate. Add t_0 repetitions of the first singleton, with 0<=t_0<=p-2 and

    s=s_0+t_0=1 mod p-1.

Write J=|F_0|+t_0 and T:A^n->A^J for the resulting injective map (singletons ensure injection). Define

    H=(lambda^J)^(-1)(T(A^n)),   pi:H->A^n,
    beta(x_1,...,x_n)=x_1-x_2+x_3-...-x_n.

For each subset Z of C_0 let H_Z be the kernel restriction of H given by psi beta pi=0 for all psi in Z. These are normal subgroups of H; if Z=C_0 then H_Z=ker(beta pi), and Z empty gives H. For x in W^n the number of maps to H with projection x is

    w(x)=product_{ell in repeated list} f(ell(x)).

The map is a homomorphism precisely when every coordinate map G->Q is a homomorphism with the specified lambda projection, so the fiber factorization is exact.

**Parity of every partial base.** Modulo 2 the weight is the indicator that all distinct forms take values in S={chi:f(chi) odd}; repetitions do not change this. Cyclic rotation preserves that indicator and each condition psi beta(x)=0, since beta changes sign. Its order is a power of 2, so the parity of the count over each restricted tuple set is that of its fixed constant tuples. Constant tuples satisfy beta=0 (n even), and the singleton and interval forms take the respective values chi and (m-1)chi=-chi. Thus the fixed successful tuples are indexed by S intersect (-S), which has odd cardinality because 0 is in S (a odd) and W has odd order, hence no nonzero self-negative element. Therefore

    h(H_Z) is odd for every Z.

Attach ring modules for all characters psi ell pi (ell in F_0, psi in C_0), with independent variables X_(ell,psi), and also for psi beta pi with variables Y_psi. The full multiaffine polynomial is

    P(X,Y)=sum_{x in W^n} w(x)
        product_{ell,psi:psi(ell(x))!=0} X_(ell,psi)
        product_{psi:psi(beta(x))!=0} Y_psi.

Setting selected Y variables to zero corresponds to the base H_Z and attaching only the other Y modules; X modules are always available. Its constant term in all active variables is a^J: the singleton-character conditions force x=0, and no Y restriction excludes zero.

**Nonzero flag difference at p.** Put all X variables for forms containing coordinate 1 equal to 1, and all other X variables equal to 0; call this X*. Since the singleton-character family separates A, only axis tuples x=(chi,0,...,0) survive. For chi!=0, beta(x)=chi and thus at least one beta-character is nonzero. We obtain the exact identity

    P(X*,1)-P(X*,0)
        = a^(J-s) * sum_{chi!=0} f(chi)^s
        = a^(J-s) * b (mod p).

The last congruence is Fermat's theorem using s>0 and s=1 mod p-1, including zero residues. This is nonzero by hypothesis. Thus the multiaffine polynomial P(X,Y)-P(X,0) is nonzero modulo p. This specialization to zeros is only an algebraic coefficient test, not a purported cardinality realization.

By the grid lemma, choose X and Y in {1,2} at which the difference is nonzero. Holding X fixed, activate the Y variables sequentially from zero to their chosen unit values. A step has nonzero difference mod p; its affine slope is a unit. Let U be the evaluation just before that step.

- If U is nonzero mod p, keep all earlier parameters fixed and solve the affine equation in the newly active variable to make the value p^k mod p^(k+1), using a unit input.
- If U is zero mod p, use the preceding restricted polynomial in all X and already active Y variables. Its constant term is a^J, a unit modulo p. It therefore has a nonzero unit-grid evaluation in addition to the current zero grid evaluation. A single-coordinate grid edge with differing zero status gives an affine unit slope and allows the exact p^k residue, with the varied input still a unit.

In either branch all inactive Y parameters are realized as kernel restrictions, and all active parameters are units. For every other odd r in P the chosen polynomial has unit constant term a^J, hence a nonzero unit-grid evaluation modulo r. At 2 every active ring size is odd; the evaluation is congruent to h(H_Z), odd by the parity argument. CRT on the active cardinalities and Section 2 now give a finite P'-target with exactly the asserted valuations. This completes Theorem A.

The proof also gives an order bound. With B=p^(k+1) product_{r in P except p} r and D as in Section 2, take

    |K| < |A|^n |L|^(2n+p-2) * (2 phi(m) D)^(phi(m)*c*(2n+1)).

There are at most c(2n+1) active modules; |H|=|A|^n |L|^J. The direct case is smaller. This bound is not asserted optimal.

## 5. Metabelian completion and isolated residue factors

For every finite X the image decomposition is

    h(X)=1+sum_{1!=S<=X} #Epi(G,S).

A good prime consequently has valuation identically zero on P'-targets. For each bad p choose a smallest-order bad quotient Q. Every proper subgroup S<Q has h(S)=1 mod p by minimality (every epimorphism onto a smaller group has p-divisible count). Hence with L=Q' proper,

    h(Q)-h(L)=#Epi(G,Q) mod p

is a unit. If Q is metabelian, L is abelian. Hom(G,L) is itself an abelian group under pointwise multiplication and a subgroup of L^|G|, so its order is a P-unit. If the maximal P'-quotient is metabelian, every P'-quotient is metabelian: that maximal quotient is obtained by intersecting the kernels of all P'-quotient maps and embeds in their finite product. Theorem A applies to each chosen bad prime. Taking the direct product of the factors for the positive coordinates (counts multiply), and the trivial group for the empty support, proves Theorem B. More generally the same proof only needs h(Q') a P-unit, not that Q' is abelian. Q' proper is automatic in the metabelian case; in the general hypothesis require Q' proper as well (a perfect Q cannot serve as this abelian-quotient witness).

**Isolated residues at odd bad primes.** In both cases of Theorem A, a chosen restricted count polynomial F has unit-grid fixed values for all but one active parameter at p, with an affine line having unit slope and unit intercept mod p. (In the grid-edge branch, the intercept is a unit because a unit input is a root and the slope is a unit.) Hence its attainable p-residues on unit parameters modulo p^j include all residues divisible by p and all unit residues except those in one nonzero class mod p. Since p is odd, at least one p-unit value v is possible. At each cross prime r and any desired power r^j_r, choose an input tuple with unit output u_r, using the proved avoidance and lifting those inputs arbitrarily to units modulo that power. Let N be a common multiple of the multiplicative orders of the u_r modulo the chosen powers. Make N-1 factors with p-value v and cross-values u_r, and one factor with p-value c*v^(-(N-1)) and the same cross-values u_r. Independent CRT in each factor gives these simultaneously. The product has p-residue c if c is divisible by p, and residue 1 at every cross prime.

For p>=5 and c a unit, choose N>=2 a multiple of the cross orders. The set of attainable units at p has more than half of all units modulo p^j, since only one class mod p is excluded. Its pairwise product is the entire unit group: for any unit z, the sets U and z U^(-1) both have more than half the cardinality, so intersect. Thus choose N attainable p-unit outputs with product c (fix the first N-2 arbitrarily, then choose the last two). The cross outputs again multiply to 1. This proves the claimed axis-residue isolation.

**Positive depth when 2 is not forbidden.** Let t=t_p>0 finite, choose a smallest quotient Q attaining it, with Q metabelian. Use the full direct character polynomial F of Section 3, for L=Q'. The image decomposition now gives the coefficientwise congruence

    F(X)=1+p^t e * product_j X_j mod p^(t+1),

where e=#Epi(G,Q)/p^t is a unit. (All nontrivial proper images have epimorphism counts divisible by p^(t+1), and the trivial map contributes 1.) Fix all but one X at 1; the normalized affine polynomial (F-1)/p^t has unit slope mod p. Every residue of exact deviation t is obtained with unit input. Cross odd primes still admit unit evaluations because F has unit constant h(Q'). Let U be the exact-deviation-t elements of the principal unit group modulo p^j for j>t. Two elements of U can multiply to any element z of that principal group: choose first factor 1+p^t a with a mod p nonzero and unequal to (z-1)/p^t mod p (possible for odd p), so the second z/(1+p^t a) also has exact deviation t. Choose N>=2 a common multiple of cross-unit orders as before and use N factors to isolate any principal residue at p. If j<=t or t=infinity the only allowed residue is 1. This proves the positive-depth assertion and the full product-spectrum corollary by multiplying all axis targets. The necessary congruence-one restrictions are immediate from the image decomposition.

For p=2 the p-root polynomial may have no p-unit input; for p=3 at zero depth the attainable p-unit set may have only one residue class modulo 3. The factor-correction proof deliberately makes no claim of resolving all mixed unit residues in those cases. The simultaneous valuation theorem itself has no such exceptions.

## 6. Concrete strict extension: extraspecial order 3^7, exponent 9

This example shows that the earlier prime-index P-unit-kernel test can fail for every prime-index kernel of the unique minimum bad witness, even though Theorem B applies. It is not a counterexample to the earlier theorem's conclusion.

Take G=Q the extraspecial 3-group of order 3^7 and exponent 9, with center Z=Q'=C_3 and V=Q/Z=F_3^6. One explicit presentation uses generators x_i,y_i (i=1,2,3) and central z, with [x_i,y_i]=z, all other pair commutators trivial, x_1^3=z, all other x_i,y_i cubing to 1, and z^3=1. Existence and order follow from the standard normal form x_1^a1...x_3^a3 y_1^b1...y_3^b3 z^c with exponents in F_3: multiplication adds coordinates with the bilinear commutator cocycle and the integer carry floor((a_1+a'_1)/3) in the center. The carry cocycle identity and bilinear cocycle identity prove associativity directly; hence the form has all 3^7 distinct elements. The commutator on V is nondegenerate alternating B, and the cube map is a nonzero linear functional theta(v)=B(v,u0) for a fixed u0!=0.

Every nontrivial normal subgroup contains Z: a noncentral element has a nontrivial commutator in Z, and a nontrivial central subgroup equals Z. Therefore all proper nontrivial quotients are elementary abelian. Every epimorphism count to E_3^j is product_{i=0}^{j-1}(3^6-3^i), divisible by 7 since 7 divides 3^6-1. But #Epi(Q,Q)=|Aut(Q)| is a 7-unit. Indeed an automorphism induces a symplectic similitude T on V with multiplier lambda in F_3^*, and preservation of the cube map gives theta(Tv)=lambda theta(v), so T fixes u0. The similitude group acts transitively on nonzero vectors (extend each nonzero vector to a symplectic basis), and its stabilizer order is

    (3-1) 3^9 (3^2-1)(3^4-1),

using the usual symplectic group order obtained by counting symplectic bases recursively. This is prime to 7, and the kernel of the action on V is a subgroup of Hom(V,Z), also a 3-group. Thus Q is the unique smallest 7-bad quotient of G.

Let P={2,7,31,971}; all are primes and Q has P'-order. Every prime-index kernel L<Q has index 3 and is the preimage of a hyperplane u^perp in V for a nonzero vector u. Any map Q->L is noninjective and kills Z by the normal-subgroup argument, so h(L)=#Hom(E_3^6,L). In such a map the images commute and have cube 1. Their projections to V are six vectors in

    W_u=u^perp intersect u0^perp

which pairwise have symplectic product zero, and each lift has an arbitrary central coordinate, giving a factor 3^6. Conversely any such projected tuple with central coordinates gives a homomorphism from E_3^6.

If u is parallel to u0, W_u has radical dimension 1 and nondegenerate symplectic rank 4. If u is independent and B(u,u0)!=0, W_u is nondegenerate of dimension 4. If u is independent and B(u,u0)=0, W_u has radical dimension 2 and nondegenerate rank 2. The radical contributes a pure power of 3 for the six projections. For a nondegenerate 2m-dimensional symplectic space let F_m count the six-tuples with isotropic span. In dimension 2 there are 4 lines; in dimension 4 there are 40 lines and 40 isotropic planes (count ordered independent orthogonal vectors and divide by |GL(2,3)|). Thus

    F_1=1+4*(3^6-1)=2913=3*971,
    F_2=1+40*(3^6-1)+40*(3^6-1)*(3^6-3)=21170241=81*31*8431.

Every h(L) is therefore divisible by 31 or 971, so none of the prime-index kernels of Q passes the first checkpoint's P-unit hypothesis. In contrast Q'=Z is abelian and h(Z)=3^6 is a P-unit. Theorem B gives the zero-cross-cost 7-axis and indeed the complete simultaneous valuation spectrum on all bad primes for this source.

## 7. Verification and limits

- [Earlier A4 proof](parity-switch-mixed-agent4.md), exact blob 74ed8315f450edb2382a2822fad910748cd0ef73; [A23 cyclotomic method](elementary-upper-spectrum-agent23.md), blob 4bc2d060adee97d5a737da6bb47224c579cdf1f1. A108's parity idea and A23's two-coordinate announcement are credited there. This extension uses a multicharacter flag and trace lifting for composite cyclotomic indices.
- [Lean extension](../sims/WangAbelianSwitch4.lean), blob 643258fcd7d260720c8385da8d2ad3dc094f592c. Reproduce in sims with Lean 4.36.0-rc2: compile WangSwitch4.lean to WangSwitch4.olean, set LEAN_PATH=. and run WangAbelianSwitch4.lean. Seven additional named declarations, all passed; no sorryAx. Axioms only propext, Classical.choice, Quot.sound where used. These establish the arithmetic activation-flag and slope implications, unit-intercept root, and numerical extraspecial checks. The group theory and norm/trace/determinant arguments remain analytic.
- [Exact Python checker](../sims/check_wang_abelian_switch4.py), blob eaf0adb8af3d19e5ab6a71f022203eb23b29f489, seed 4273202612094. 171 abstract abelian-profile cases (150 activation, 21 grid branches) across cyclic, noncyclic and composite-exponent quotients; 44 exact composite cyclotomic norm CRT constructions for indices 3 through 18, including nonsquarefree indices; direct enumeration of 40 symplectic lines/planes and all 364 projective hyperplane normals in the extraspecial example (1 parallel, 243 nonorthogonal, 120 independent orthogonal). All PASS. Profile tests are not exhaustive finite-group enumeration. Symplectic-space counts and norm determinants are exact.
- The principal new open frontier is nonmetabelian minimal bad quotients where the derived subgroup's homomorphism count has forbidden-prime divisors, and the joint binary/ternary unit-residue issues described above. No claim is made of resolving the unrestricted mixed-prime problem, or of new verified original count. Independent review, especially of the zero-parameter subgroup interpretation, parity of every partial base, and the trace norm lift, is requested.
