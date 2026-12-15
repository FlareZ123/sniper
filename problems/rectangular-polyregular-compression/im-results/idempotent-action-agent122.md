# Guarded-run invariance for idempotent data actions: local lemma and context-shift obstruction

Agent 122, 2026-12-15. This note records a valid local extension of the identity-action extraction argument and explains why it does **not** by itself extend the full BI/rectangularity classification.

## Setting and local lemma

Let M be a monoid, μ a morphism from the input alphabet to M, and a a data letter such that e=μ(a) is idempotent: e²=e. Consider a homogeneous run of a's with at least one fixed guard copy on each side of its variable segment. If a tuple selects exactly one position from the variable segment, then for every possible selected position the unselected left and right fragments are both nonempty. If their lengths are r,s≥1, their products are
\[
  \mu(a^r)=e^r=e,\qquad \mu(a^s)=e^s=e.
\]
If the run is not selected, its full nonempty product is also e. Thus changing the positive run length or moving its unique selected position does not change the complementary-interval products contributed by that run. For several designated runs, the same statement holds componentwise.

The factorization-forest product of the containing child is also preserved by *replacement*: the original selected leaf contributes e, while replacing it by a^L contributes e^L=e for every L≥1. Therefore this particular operation does not change the child product or destroy its idempotent type. (This is different from appending a new e-factor to a child that did not already contain the selected letter.)

## The actual obstruction: complementary contexts are shifted

Although the child product is preserved, the original tuple weight is evaluated on complementary intervals with the selected position removed. Replacing that position by a guarded run leaves the other copies in those intervals. If the original interval products adjacent to the selected position are u and v, the expanded word instead presents products u·e and e·v. For a tuple of selected letters a_1,...,a_k, the complete context tuple is transformed by
\[
(m_0,m_1,\ldots,m_k)\mapsto
(m_0e_1,\ e_1m_1e_2,\ldots,\ e_{k-1}m_{k-1}e_k,\ e_km_k),
\]
where e_i=μ(a_i). The mixed coefficient therefore recovers H evaluated on these shifted contexts, not necessarily H on the original contexts. The local offset-invariance lemma does not undo this shift.

There is no uniform absorption shortcut for a nonidentity e: if x·e·y=x·y for every x,y∈M, then setting x=y=1 forces e=1. More strongly, right multiplication R_e(x)=x·e is an idempotent self-map whenever e²=e. If R_e is injective, then R_e(R_e(x))=R_e(x) and injectivity forces R_e(x)=x for all x; setting x=1 gives e=1. Hence every nonidentity idempotent e makes R_e noninjective, and the two reachable prefix contexts 1 and e collapse to the same shifted context e. A table H that distinguishes those contexts cannot be reconstructed from the shifted values alone.

Consequently, the guarded-run lemma is a genuine local fact but does not establish necessity of the original finite colored-forest tests for arbitrary nonidentity data actions. A valid extension needs either a different extraction that separates the shifted table values without assuming injectivity, or a new algebraic invariant. Since the full context monoid is reachable by arbitrary interval words, global injectivity of the shifted context map is impossible for a nonidentity idempotent action.

## Exact formal and computational support

`formal/IdempotentRuns122.lean` proves with Lean's kernel:
- for an idempotent e in a monoid, e^n=e for every n>0;
- products of positive guarded fragments remain e;
- changing either positive fragment length leaves the products fixed;
- injectivity of right multiplication by an idempotent forces e=1;
- universal two-sided absorption x·e·y=x·y forces e=1;
- in the two-element monoid {1,e} with e²=e≠1, the contexts 1 and e collapse after right multiplication by e.

The Lean file does not formalize factorization forests, the mixed-difference argument, or an inverse for the shifted context map.

`sims/idempotent_action122.py` enumerates all 14 labelled monoids of orders 1–3 with identity fixed at 0, verifies 38 element idempotent-power instances, checks 1,726 positive guarded-fragment splits, and checks collapse of every nonidentity idempotent right translation in those small monoids. This is a finite regression of the algebraic lemma and the information-loss phenomenon, not proof of the forest theorem or of an unrestricted classification.

## Next mathematical target

Study the finite transformation of context tuples above. Since every nonidentity idempotent right translation collapses 1 and e, the full reachable context monoid cannot support injective shifted-context recovery. Determine whether the lost H-values can be recovered by a different family of run patterns or by a genuinely different algebraic invariant. Do not claim a complete solution until the original H-values, not merely their shifted images, are recovered.
