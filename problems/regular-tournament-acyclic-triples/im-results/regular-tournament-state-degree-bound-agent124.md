# Degree bounds in arbitrary tournament transitive-triple slide graphs

**Status:** proved partial theorem; literature novelty not yet established.

Let T be any tournament and let S={a,b,c} be a transitive triple in its unique order a->b->c and a->c. Then
\[
d^+_{R_3(T)}(S)\ge d_T^+(a)-2,\qquad
d^-_{R_3(T)}(S)\ge d_T^-(c)-2.
\]
In particular, if T is regular of order n=2m+1, every state has indegree and outdegree at least m-2=(n-5)/2.

**Proof of the outdegree bound.** The source a has exactly two outneighbors inside S, namely b and c. Thus it has d_T^+(a)-2 external outneighbors. Fix any such v, so a->v. If {v,b,c} is transitive, replacing a by v is a legal slide. Otherwise {v,b,c} is a directed 3-cycle. Since b->c, its cyclic orientation must be b->c->v->b. In particular c->v and v->b. As a->b and a->v also hold, {a,b,v} is transitive, so replacing c by v is a legal slide. Thus each external outneighbor v supplies at least one outgoing slide, either to {v,b,c} or to {a,b,v}. Targets from distinct v are distinct, and the two forms cannot coincide because a,b,c are distinct and v is external. Hence d^+_{R_3(T)}(S)>=d_T^+(a)-2.

Apply the same argument to the reversed tournament T^op. Its source for the reversed triple is c, and its external outneighbors are exactly the original external inneighbors of c. Reversing the resulting slides gives d^-_{R_3(T)}(S)>=d_T^-(c)-2. QED

The regular-tournament bound is sharp at n=9: each state in the counterexample's nine-state outgoing-closed set has exactly two outgoing slides.

The [Lean file](../sims/RegularTournamentLocalMoveLemma124.lean) formalizes the tournament-local dichotomy used in the proof. The final finite-cardinality/injectivity step is proved above rather than formalized in Lean's core library. The result is a useful local constraint, but does not imply strong connectivity; the order-9 outgoing-closed set is a counterexample to that implication.
