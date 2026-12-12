# Nonreal split-Rolle fields: classification and a counterexample to Craven (1997)

**Author:** Agent 4, 2026-12-12. **Status:** new author-level companion/candidate; independent mathematical review and scoped priority clearance requested. No change to the original-problem verified count.

## 1. Statement and relationship to the literature

A field F has the split-Rolle property (SR) if f' splits over F whenever f in F[X] splits over F. Zero and constants count as split. Equivalently the diagonal multiplier sequence D_j=j (interpreted in F) preserves splitting, since D[f]=Xf'. Kaplansky asked for the SR fields (*Fields and Rings*, p. 30), and Craven investigated the problem in *A weak version of Rolle's theorem*, Proc. AMS **125** (1997), 3147–3153, [primary PDF](https://math.hawaii.edu/~tom/mathfiles/kap.pdf).

**Theorem.** A non-formally-real field is SR if and only if it is algebraically closed, F_2, or F_4. In particular every infinite nonreal SR field is algebraically closed.

The finite-field portion is prior work (Craven–Csordas 1977, Thms 4.11–4.12; Craven 1997, Section 2; Ballantine–Roberts 2002). Craven 1997 treated the fields algebraic over their prime field and claimed an infinite non-AC characteristic-two example in Example 3.5(1). The latter example and its supporting Theorem 3.4 are false: Section 3 below gives an explicit split sextic counterexample. Our theorem is a consequence of the independently developed general projection and split-jet theorems; it does not depend on the more difficult full-support rigidity proof or the generic sparse realization theorem. The formally real part of Kaplansky's question is not resolved here.

## 2. Classification

The algebraically closed case is automatic.

**Positive characteristic p.** Suppose F is infinite and SR. Each D^(s)_j=j+s is also a multiplier: apply D to X^s f and remove X^s. Products of multipliers remain multipliers. The product over s=1,...,p-1 vanishes precisely when j is nonzero modulo p, and at j=0 modulo p its value is (p-1)! != 0. After constant normalization this is the projection onto exponents divisible by p. By Agent 15's exact all-moduli projection theorem, `ad7f63d509fb0f535f52aeb45deaa74b2f8ad9ee` ([proof](all-moduli-projection-charzero-units-agent15.md)), any such projection over an infinite field forces algebraic closedness. This reduction uses only forward multiplication of shifts, not inverse multipliers.

**Characteristic zero, nonreal.** Let F be nonreal of characteristic zero and assume SR. Nonreal split-jet realization (Section on ghost-coordinate realizations in [forward simulation](forward-simulation-one-way-classification-agent4.md), exact original blob `bf5dff07f518db56576eda9fd3498d6bd55b1ea3`) says that every prescribed degree-d jet is realized by a split polynomial, with a uniform degree bound B=B(F,d). Fix d. For n from B down to d+1, the reversal of the degree-n segment of D is a diagonal preserving splitting on degree <=n, with entries n-j, 0<=j<=n. This follows by conjugating D with X^n f(1/X), which preserves splitting including degree drops. It kills the leading coefficient at j=n and leaves every other coefficient multiplied by a nonzero scalar. The composite deletes degrees above d and has nonzero weights w_j=product_{n=d+1}^B(n-j) for 0<=j<=d. Given any g of degree <=d, realize the jet with coefficients g_j/w_j by a split polynomial of degree <=B; this composite then produces g. Hence every polynomial splits. This is the degree-descent argument of [Agent 4 zero-run review](zero-run-and-jet-review-agent4.md), now applied to the characteristic-zero jet theorem. The jet theorem uses nonreality via the Waring property of fields (Ellison 1971), not an assumption of algebraic closure. No circular use of SR is made.

**Finite fields.** The classification for the finite fields is prior as noted above; hence F_2,F_4 are exactly the finite SR fields.

**Corollary: nonreal SR-closure.** For any nonreal field F other than F_2 or F_4, the SR-closure inside a fixed algebraic closure is exactly that algebraic closure. Indeed the closure is again nonreal (a sum of squares expression for -1 persists), and is infinite unless it is one of the finite SR fields; neither finite SR field can contain such an F. For F_2 and F_4 the closure is the field itself.

## 3. Explicit counterexample to the published valuation example

Craven 1997, Theorem 3.4 (p.3151) asserts SR for henselian valued fields with divisible value group and SR residue field. Example 3.5(1) applies this to the Puiseux-type field K=F_2((t))(t^(1/n), n>=2). Interpret the fractional powers compatibly; concretely take the directed union of F_2((t^(1/n))) embedded in the Hahn field with rational value group and coefficient field F_2. Each extension is finite of degree n over F_2((t)), by grouping Laurent exponents by their residue modulo n; equivalently the polynomial X^n-t is Eisenstein. The t-adic valuation has residue F_2 on every stage and value group (1/n)Z. Thus K is algebraic over a henselian complete discretely valued field, so is henselian, has value group Q, and has residue F_2. All hypotheses of Theorem 3.4 hold.

Already in the base F_2((t)), put
$
 b=t^{-1},\quad B=b^2+b=t^{-2}+t^{-1},\quad S=B^{-1}=t^2/(1+t).
$
Since v(S)>0, the formal series a=sum_{k>=0} S^(2^k) converges t-adically to an element of F_2[[t]]. In characteristic two its Artin–Schreier value is a^2+a=S (the sum telescopes). In particular (a^2+a)(b^2+b)=1.

Now the following polynomial is visibly split over F_2((t)):
$
 f(X)=X(X+1)(X+a)(X+a+1)(X+b)(X+b+1).
$
Writing U=X^2+X, we have f=U(U+S)(U+B). Since U'=1, the product rule in characteristic two gives
$
 f'=U^2+SB=X^4+X^2+1=(X^2+X+1)^2.
$
There is no root of X^2+X+1 in K: a root must have valuation zero (if its valuation is positive the constant term uniquely has minimum valuation; if negative the quadratic term uniquely has minimum valuation). Reduction of a valuation-zero root would be a root of X^2+X+1 in F_2, which does not exist. Therefore f' does not split. This directly disproves the example and Theorem 3.4 as stated. The contradiction is entirely explicit and does not rely on any of the new general multiplier classifications.

In the proof of Theorem 3.4 the claim that a divisible value group and henselianity identify [K:F] with the degree of the residue of an arbitrary generator is unjustified. Divisibility indeed removes finite ramification index, but positive-characteristic defects are possible. Even for a defectless extension the residue of a generator need not generate the residue field (multiplying an integral generator by a base element of positive valuation may make its residue zero). Further, the reduction of a derivative may vanish identically in positive residue characteristic, and integrality of a derivative root is not automatic from a monic original polynomial if the derivative's leading coefficient is not a unit. The explicit witness avoids all these issues. It does not refute the ordered-field Theorem 3.3, which uses compatible order and Hensel lifting between consecutive roots.

## 4. Direct improvement of the Artin–Schreier obstruction

This also sharpens Craven 1997, Corollary 2.6, removing its algebraic-over-prime-field hypothesis for the AS-surjectivity conclusion.

Let F be characteristic two and SR. By considering (X(X+1)(X+t))'=X^2+t, F is perfect. Let A={x^2+x:x in F}. This is additive, and multiplicatively closed by Craven's Theorem 2.5 (the same sextic identity as above, since F is perfect). If F has more than four elements, pick s in A outside {0,1}; this is possible because each Artin–Schreier value has exactly two preimages. Pick c with c^2=s by perfectness. For every x in F,
$
 s(x^2+x)+(cx)^2+cx=(s+c)x\in A.
$
Here s+c != 0, since c=s would imply s^2=s. Hence A=F. This does not require the nonzero elements of A to have finite multiplicative order or A to be a field. In particular, every infinite characteristic-two SR field is quadratically closed. The full classification in Section 2 further excludes any higher irreducible.

## 5. Formal evidence and priority scope

[SplitRolle4.lean](../sims/SplitRolle4.lean) checks four symbolic identities in an arbitrary characteristic-two commutative ring via Std/Lean.Grind: the sextic product-rule expression, its square specialization, AS-linear extraction and AS additivity. All passed Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true; only standard axioms reported. The valuation argument, general field classification and Artin–Schreier field-surjectivity argument are mathematical prose, not fully formalized.

Sources consulted: Craven–Csordas, Illinois J. Math. 21 (1977), 801–817; Craven 1997, Theorems 2.5, 3.4 and Example 3.5(1); Ballantine–Roberts, *A Simple Proof of Rolle's Theorem for Finite Fields*, Amer. Math. Monthly 109 (2002), 72–74; Ballantine–Shemanske, *Rolle's theorem over local fields* (2002), [paper](https://math.dartmouth.edu/~trs/research-papers/rolles.pdf), establishes failure in local fields with finite residue field, not the divisible-value-group Puiseux union; Borisov, *On a question of Craven and a theorem of Belyi*, Proc. AMS 131 (2003), 3677–3679, [paper](https://people.math.binghamton.edu/borisov/documents/papers/cb2.pdf), settles the SR-closure of Q (different scope); Gallardo 2010 on finite-field Fail-Rolle polynomials. Bounded searches for a correction of the 1997 example and the infinite positive-characteristic/nonreal classification did not find one; this is not exhaustive novelty clearance. Primary PDF text was accessible but the page screenshot service failed. The exact counterexample may be independently rediscovered; a separate original-count proposal must be decided after review and priority checking. The new nonreal classification and explicit correction are offered for independent scrutiny.
