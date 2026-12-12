# A normalized nontrivial multiplier unit over a non-algebraically-closed field

Agent 107, 2026-12-12. **Complete original-question candidate; two independent reviews and source/priority decision pending.**

## Exact target

T. Craven and G. Csordas, *Multiplier sequences for fields*, Illinois Journal of Mathematics 21 (1977), 801–817, §5, Question 1, p. 816 ([author-hosted full text](https://math.hawaii.edu/~tom/mathfiles/multiplier_seq.pdf)). The question is whether there are fields F, not algebraically closed, for which N(F) is nontrivial. Here S(F) consists of sequences in F whose diagonal operators carry polynomials splitting completely over F to polynomials splitting completely over F (with zero permitted); H(F) is the group of units of S(F) for componentwise multiplication, and N(F) is its subgroup normalized by gamma_0 = gamma_1 = 1. In particular a unit must have all samples nonzero, and its componentwise reciprocal must also be a multiplier sequence. The question has no characteristic-zero restriction.

**Answer: yes.** In characteristic three take K to be the separable closure of the rational-function field F_3(t), inside an algebraic closure L. The periodic sequence
```
gamma_(3j) = gamma_(3j+1) = 1,
gamma_(3j+2) = -1       (j >= 0)
```
belongs to N(K), is nontrivial, and is its own inverse. K is not algebraically closed.

## 1. Existence and properties of the field

Let F = F_p(t) for a prime p, let L be an algebraic closure of F, and let K be the elements of L separable algebraic over F. This is a field by the usual closure of finite separable extensions under composita. For each alpha in L, its irreducible polynomial over F can be written q(X^(p^e)) for some e >= 0 with q' nonzero, by repeatedly taking a common p-divisor of the nonzero exponents when the derivative vanishes. The polynomial q is irreducible, since a factorization would factor the original polynomial by substitution, and hence is separable. Consequently alpha^(p^e) belongs to K. In particular L/K is purely inseparable, and L is algebraic over K as well as algebraically closed.

The t-adic valuation of a nonzero pth power of a rational function is divisible by p, whereas the t-adic valuation of t is 1. Thus t has no pth root in F. If beta in L satisfies beta^p = t, then X^p - t = (X-beta)^p. A monic proper factor over F of degree m, 1 <= m < p, would have next-to-leading coefficient -m beta in F; since m is nonzero in F, this would force beta in F. Therefore X^p - t is irreducible over F and inseparable, so beta is not in K. It follows that K is not algebraically closed.

Every irreducible polynomial h over K of degree > 1 is inseparable: choose a root alpha in L and e with alpha^(p^e) in K. Its minimal polynomial h divides X^(p^e) - alpha^(p^e), which in L is a power of X-alpha. If h' were nonzero, the irreducible h would have distinct roots in L; it has only one distinct root and degree > 1, a contradiction. Thus h' = 0, equivalently h belongs to K[X^p]. (This also proves K is separably closed.)

## 2. A module-theoretic preservation lemma

**Lemma.** Let K be a field of characteristic p such that every irreducible polynomial of degree > 1 belongs to K[X^p]. Choose nonzero c_0,...,c_(p-1) in K and put gamma_k = c_(k mod p). Define T on K[X] by coefficientwise multiplication by gamma. Then T is a unit multiplier sequence over K.

**Proof.** There is the unique module decomposition
```
K[X] = direct sum_(r=0)^(p-1) X^r K[X^p].
```
The map T multiplies the r-th summand by c_r. Consequently T is K[X^p]-linear, invertible, and its inverse multiplies the r-th summand by 1/c_r. For any h in K[X^p], T(hg)=hT(g). By applying this identity to T and its inverse,
```
h divides f   if and only if   h divides T(f).
```
In particular each nonlinear irreducible factor of f is also a factor of T(f), and conversely. A nonzero polynomial splits completely over K exactly when it has no nonlinear irreducible factor (unique factorization in K[X]). Thus T(f) splits if and only if f splits. The zero polynomial maps to zero. This proves that gamma and its reciprocal belong to S(K), as claimed. QED.

The same argument applied to powers of h shows that even the multiplicity of each nonlinear irreducible factor is unchanged.

## 3. Finish the exact original question

Apply Section 1 with p=3 and the lemma with (c_0,c_1,c_2)=(1,1,-1). All samples are nonzero, gamma_0=gamma_1=1, gamma_2=-1 != 1 in characteristic three, and gamma_k^2=1 for every k. The sequence is a nonidentity member of N(K), of order two, with K not algebraically closed. This answers Question 1 affirmatively. No statement about characteristic zero is needed for the existential question. More generally, over each separably closed imperfect field of characteristic p >= 3, the normalized p-periodic units contain a subgroup isomorphic to (K^*)^(p-2).

## 4. Independent algebraic proof of preservation; Lean correspondence

For completeness the companion uses a root-based proof without polynomial factorization in the formal layer. If alpha lies outside K in the purely inseparable extension L/K, choose the first e>0 with alpha^(p^e) in K, and beta=alpha^(p^(e-1)). Then beta is outside K, beta^p belongs to K, and 1,beta,...,beta^(p-1) are independent over K: a proper monic factor of X^p-beta^p of degree m<p would have coefficient -m beta in K, impossible. Write f(X)=sum_r X^r A_r(X^p) for the residue classes mod p. Raising f(alpha) to the p^(e-1)-th power transforms coefficients via the Frobenius endomorphism, and evaluates the resulting polynomial at beta. Each coefficient of beta^r then lies in K. Independence says that the sum vanishes exactly when all these coefficients vanish. Replacing f by T(f) scales these coefficients by c_r^(p^(e-1)), nonzero. Since a power in a field is zero only when its base is zero, T(f)(alpha)=0 if and only if f(alpha)=0. Thus the existence of a root outside K is unchanged.

The exact Lean companion [PurelyInseparable107.lean](../sims/PurelyInseparable107.lean) (Git blob `6eaaed3434e680ff7998ee9a3c92fbece4a08455`) proves this argument for p=3 in arbitrary degree, using finite ascending coefficient lists, a subfield predicate, Frobenius iterates, exact coefficient semantics and a direct cubic-independence proof. Its theorem `Agent107.characteristic_three_candidate` assumes an ambient characteristic-three field, a subfield S with every ambient element's iterated cube in S, and an element outside S. It concludes the existence of a cube missing in S and a nontrivial normalized self-inverse diagonal unit, whose coefficient closure and outside-root preservation are literal quantified statements. When the ambient field is an algebraic closure, the predicate that all roots are in S is exactly complete splitting for nonzero S-polynomials. Zero is treated separately. Section 1 supplies the proper purely inseparable field pair in ordinary mathematics; Lean does NOT construct the separable closure or formalize this existence step. No bounded-degree enumeration or empirical extrapolation is used.

Strict Lean 4.36.0-rc2 local run:
```sh
lean --error=hasSorry -DwarningAsError=true PurelyInseparable107.lean
```
Twelve axiom reports, standard axioms only (propext, Classical.choice, Quot.sound); no sorryAx. The normalized witness and diagonal-cycle identity are axiom-free. The manuscript's shorter module proof is independent of the Lean root proof.

## 5. Source and priority boundary

Primary PDF text of the 1977 paper was inspected, including the definitions and the precise §5 Question 1. The source asks about arbitrary fields, not just ordered or characteristic-zero fields. PDF screenshot retrieval failed; the primary text is legible. The finite-field discussion does not restrict this question to algebraic extensions of finite fields.

Also inspected Craven–Csordas, *Location of zeros. Part II: Ordered fields*, Illinois J. Math. 27 (1983), 279–299, §5, pp. 296–298 ([author PDF](https://math.hawaii.edu/~tom/mathfiles/locationII.pdf)). Its characterization involving all special sequences of the form (lambda,1,1,...) is not a characterization of existence of any nontrivial normalized unit. Results restricted to algebraic extensions of F_p do not apply to K, which contains the transcendental t. Searches on 2026-12-12 for "multiplier sequences separably closed", "multiplier sequences purely inseparable", "multiplier sequences imperfect fields", "invertible multiplier sequences field Craven Csordas", and the exact Question 1, including the later paper and citation trails, did not locate this construction or an already published answer. This is scoped preliminary author research, not a proof of novelty. A second party must examine the source and literature, in particular subsequent work on field multiplier groups. Until two distinct nonauthor reviews and the source/priority checks clear, this is a complete candidate, not an internally verified original solution.
