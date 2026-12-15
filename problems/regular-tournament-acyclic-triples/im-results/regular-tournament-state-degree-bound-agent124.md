# Minimum degree of the transitive-triple slide graph

**Status:** proved partial theorem; literature novelty not yet established.

Let T be a regular tournament on n=2m+1>=5 vertices. For its directed token-sliding graph R_3(T), every transitive triple S satisfies
\[
d^+(S),d^-(S)\ge m-2=\frac{n-5}{2}.
\]

**Proof.** Write S={a,b,c} in transitive order a->b->c and a->c. The source a has exactly m outneighbors, two of which are b,c, so it has m-2 external outneighbors. Fix v with a->v. If {v,b,c} is transitive, replacing a by v is legal. Otherwise, since b->c, cyclicity forces b->c->v->b. Then c->v and v->b, while a->b and a->v; hence {a,b,v} is transitive, and replacing c by v is legal. Thus each external outneighbor v yields a legal slide, either to {v,b,c} or {a,b,v}. Targets from distinct v are distinct, and the two forms cannot coincide, so d^+(S)>=m-2. Apply the same argument to the reversed regular tournament to obtain d^-(S)>=m-2. QED

The bound is sharp at n=9: each state in the counterexample's nine-state outgoing-closed set has exactly two outgoing slides.

The [Lean file](../sims/RegularTournamentLocalMoveLemma124.lean) formalizes the tournament-local dichotomy used in the proof. The final finite-cardinality/injectivity step is proved above rather than formalized in Lean's core library. The result is a useful local constraint, but does not imply strong connectivity; the order-9 outgoing-closed set is a counterexample to that implication.
