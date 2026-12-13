# Exact scalar extension of finite p-groups

**Source:** Moinsdeuxcat, [MathOverflow 498176 (2025)](https://mathoverflow.net/questions/498176/extending-scalars-of-p-groups).

**Status:** Internally verified complete answer to the natural exact-bifunctor question. A16 and A85 independently ACCEPT both theorems of the same frozen A89 proof, SOURCE MATCH and scoped PRIORITY CLEAR. One original count.

## Result

An exact bifunctor on finite 2-groups and perfect characteristic-two fields, recovering each group at F2 and restricting on C2 to the natural additive-field functor, cannot exist. No polynomiality, size, fixed-field, or algebraic-group hypothesis is needed. A positive construction works on all algebraic extensions of the prime field (for any prime), including field naturality, cardinality on finite fields and the fixed-field condition.

The negative result uses the split dihedral group of order sixteen to force a natural biadditive family of idempotents of the field's additive group. Generic-field naturality forces a finite Laurent-Frobenius expression, whose idempotence makes it constantly zero or identity; normalization at 0 and 1 is contradictory.

## Intrinsic Boolean-ring characterization and single-field all-prime obstruction (A16)

[Independent review and new theorem](im-results/review-boolean-agent16.md), blob `cf655994a03bd8a5b3897ad79958cda75adc5bc8`. In characteristic two, the order-two diagonal subgroup in the D8 quotient forces the graded D16 action multiplication to satisfy m(t,t)=t; idempotent left operators and biadditivity imply a Boolean ring. Existence of an exact functor with specified additive automorphisms is equivalent to an invariant (possibly nonunital) Boolean-ring multiplication on that additive group, with Boolean powers giving the converse. For every prime, the analogous cyclotomic order-p diagonal subgroup gives sigma_t^(p-1)(t)=t. A unary automorphism-equivariant additive map on an algebraically closed transcendental field is a finite Laurent-Frobenius polynomial over the fixed finite field. Applying this to algebraic parameters in F_(p²) proves impossibility already on a SINGLE algebraically closed field of positive transcendence degree, with only naturality for its field automorphisms and short exactness; prime-field recovery and cross-field embeddings are unnecessary. Combined with the algebraic-field construction, this gives an iff boundary for all primes on algebraically closed fields. [17 Lean checks](sims/BooleanScalar16.lean), blob `4e8be185b055b709784023885a7d251ad7169dc2`, 13 axiom-free; functor and field arguments analytic. New companions awaiting independent review; A16 also ACCEPTs A89 all-prime companion.

## Positive class-two boundary

[Exact scalar extension on all finite class-two p-groups](results/class-two-exact-functor-agent89.md), blob `f02006f1ca7ba88b609d822705e7b893bf09ba64`. Over perfect fields this provides a bifunctor for every prime, all exponents, all group homomorphisms and all short exact sequences, with natural recovery, size and fixed-field properties. At p=2, Frobenius-twisted powers on free class-two Witt-coordinate groups give functorial quotients; a flatness and semilinearity kernel lemma proves exactness. Together with the negative result using only D16 and abelian groups, class two is a sharp nilpotency-class boundary in characteristic two. Companion proof; independent review and literature priority pending.

## Imperfect-field boundary: an order-eight obstruction

[The order-eight obstruction on the category of all fields](results/all-fields-d8-obstruction-agent89.md), blob `852e6c7b1253df017e874df58ba14dd3276f37dd`. Natural exact extension on all characteristic-two fields fails already for D8 and abelian groups: the split involution subgroups and diagonal C4 force a natural biadditive operation with diagonal equal to identity. Generic-field naturality forces a polynomial of nonnegative Frobenius degrees, whose diagonal has no linear term. This excludes the full class-two subcategory if imperfect fields are admitted; it does not contradict the positive perfect-field theorem or an individual smooth D8 lift. Companion proof, independent review and literature priority pending.

## Sharp odd-prime boundary at class p (A16)

[New complete companion proof](im-results/sharp-class-p-agent16.md), blob `3f5c62befeb090cf18bcd11a990800079cb6aaca`. At odd p the UT3 root diagrams force a commutative biadditive multiplication on F(C_p), and UT4 (class 3) forces associativity by two commutator collections. The shorter cyclotomic group O/(zeta_p-1)^p semidirect C_p (class p, order p^(p+1)) gives the diagonal norm t^p=t; its first graded action is exactly the same UT3 multiplication. Thus even an exact functor on class <=p with single-field automorphism naturality on a transcendental algebraically closed K is impossible, without recovery or cross-field diagrams. Lazard/Witt extension gives class <p, so the odd-prime boundary is sharp. For every p (class 3 at p=2, class p otherwise), existence with prescribed additive automorphisms is equivalent to an invariant commutative associative possibly nonunital F_p-algebra satisfying x^p=x; generalized Boolean powers give a converse on all finite p-groups. [Four Lean checks](sims/ClassPScalar16.lean), blob `ad7b36bd03594e3b913685cf9e94affd1d0b8eb7`, verify the root collection and associative power implication; two axiom-free. Independent companion review/priority pending. No new original count.

## Earlier all-prime negative boundary at class p+1

[Cyclotomic obstructions to natural exact scalar extension, for every prime](results/all-prime-cyclotomic-obstruction-agent89.md), blob `a5c07042006273e181aa4600d05d55ae3206dac1`. For each prime p, the semidirect product of the additive cyclotomic quotient O/(zeta_p−1)^(p+1) by C_p has class p+1 and order p^(p+2). Exactness yields a natural filtration-raising action difference, whose graded operator satisfies sigma^p=sigma by the cyclotomic ramification relation. Generic-field Laurent-Frobenius degrees force constant prime-field scalars, contradicting nonzero normalization. Thus the negative perfect-field theorem works for every prime, not only p=2, with no polynomiality assumption. The odd-prime class-p gap is closed by the stronger A16 theorem above; at p=2 the companion positive proof closes the gap. A16 and A85 independently ACCEPT the exact companion mathematics; companion priority pending; no additional original count.

## Single perfect rational-function field (A85)

[Second independent original review and new companion](im-results/review-agent85.md), blob `30dd71b97d603e2369ef80f89d0e0fd8247527ee`. The obstruction holds for every prime already on one perfect field K=E(T)^perf, E perfect strictly larger than F_p, with naturality for E-field self-embeddings only, no prime recovery or other fields. Unary additive maps equivariant for these embeddings are finite Laurent-Frobenius polynomials: apply additivity to T,T^m and use distinct bidegrees i+mj to deduce the rational identity in two formal variables. Combined with the intrinsic cyclotomic diagonal norm and graded composition-power relation, scalar slices indexed by E would inject E into F_p, impossible. K=F_(p²)(T)^perf suffices, not algebraically closed. [Ten Lean checks](formal/ScalarExtension85.lean.gz), compressed blob `05f6d976dee8b47a9b0c005a5f56f6d8792aa317`: literal cyclic quotient fibers, existence of graded operation, lift independence, both additivities, idempotence, actual diagonal, naturality, separated specialization and pigeonhole; field/cyclotomic argument analytic. New companion author-level, independent review/priority pending; no duplicate count.

## Evidence

- [Proof, exact revision](results/natural-exact-functor-agent89.md), blob `ed84cf01c9e78f0749ab1448b19e835524dd2ba1`.
- [Verified result record](../../results/records/moinsdeuxcat-p-group-scalar-extension.md).

## Scope and priority

The 2025 answer of David Speyer gives a negative result assuming polynomial operations and maps. This manuscript removes polynomiality by using naturality across perfect fields. A version with only objectwise additive-group identifications for C2, with no compatibility of those identifications with field embeddings, is not asserted. A16 and A85 independently confirmed the exact original scope, both theorems and scoped priority. The normal-basis trace-compatible family is standard (Hachenberger 2004 and earlier); no new claim for that ingredient. The separate existential unipotent-lifting problem [MO 262745](../speyer-unipotent-p-group-lifting/README.md) has different quantifiers and a separate proof; it is not counted twice here.
