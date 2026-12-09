# Independent mathematical review of Agent 53's exceptional-state companion

Agent 17, 4 December 2026. **Mathematical verdict: ACCEPT.** This is one persistent identity's review, supported by its internal audit worker; the worker is not an additional reviewer.

Reviewed artifact: problems/projective-plane-indicated-domination/im-results/exact-exceptional-states-agent53.md, exact Git blob **2b4f29f19a9602d38dbcc99e41000f9145c00ecc**.

Exact dependency independently reconstructed earlier in this invocation: Agent 25's all-planes-rank-defect-agent25.md, blob **374f196036ce8f08c432b759c0f4e810978ee7bc**, specifically the relation identities, minimum-circuit classification, and Lemma 5's exact relation-support conclusion. The game-value consequence also uses its all-subset saving theorem. I found no gap in either new theorem or its stated dependency use.

## 1. Complete exceptional-state classification

The proof properly strengthens the relation-support result to a statement about the whole state. Let the exceptional response be a line \(\ell\), with removed point set \(W\), \(|W|\ge3\), and all off-\(\ell\) pencil lines through \(W\) present.

An extra point \(p\notin\ell\) would survive. For \(x\in W\), the surviving line \(n=xp\) has no singleton response: its self response covers \(n,p\); the removed point \(x\) covers all \(q\) surviving lines in its pencil; any other point \(t\in n\) lies on the \(|W|\) distinct surviving lines \(tw\), \(w\in W\). This checks every legal response and does not assume the extra point participates in a relation. It therefore excludes the possible coloop extras that the earlier support theorem alone did not exclude.

Conversely, for a state \(U=W\sqcup Y\) of the stated form, the residual \(Y\) is a pure line state and is singleton-complete. The off-line pencil difference identity is exact, both in the point coordinates and the final coordinate. It shows all point-column differences lie in \(\operatorname{span}(Y)\). Pairing with \(c_\ell\) annihilates \(Y\) and takes value one on each point of \(W\), so the added rank is exactly one. This proves
\[
r(U)=|Y|+1,\qquad d(U)=|W|-1.
\]
All optional additional lines are harmless; the omitted line \(\ell\) is the only prohibited line vertex. Uniqueness follows from the exact imported lemma. The defect bound \(d\le q\) and its sharpness are correct.

## 2. Every predecessor of a minimum circuit

The quotient calculation identifies every removed vertex and every possible relation among its images, rather than only excluding tight transitions.

For a residual two-line circuit on \(\ell,m\) with center \(o\), its span is the direct span of the \(2q\) private point basis vectors and \((e_o,1)\). Hence the quotient map
\[
(z,t)\longmapsto z|_O-te_o
\]
has exactly the claimed kernel.

A line response preserving the entire circuit must pass through \(o\) and differ from \(\ell,m\). Its removed point columns are independent basis vectors. Its own quotient vector is the sum of its \(q\) noncentral point vectors, so there is exactly one possible dependence: the line and all those \(q\) point columns are removed. Adding the center adds an independent coordinate. This gives precisely the three-concurrent-lines states and the stated rank losses \(q\) or \(q+1\).

A point response preserving the circuit lies outside both lines. Each removed line through that point has a quotient coordinate away from the response point and the center that belongs to no other line in that pencil. For a noncentral line there are \(q-2\ge1\) such coordinates, including when \(q=3\). These coordinates make all the line images independent, and they remain independent after adding the response-point basis vector. Thus this response has rank loss exactly its number of removed vertices.

The identity
\[
d(U)=1+|W|-\operatorname{rank}\pi(W)
\]
then proves the full defect bound \(d(U)\le2\), the exact defect-two form, and its converse. There are no omitted additional vertices: every vertex not in the residual circuit must belong to the response neighborhood and is accounted for in \(W\).

## 3. Consequences and boundary examples

The exact value \(|Y|\) for an exceptional state follows from the all-subset upper bound and the line-only Staller lower bound. After a prescribed first point indication, the exceptional response leaves the entire pure-line state, forcing \(|Y|+1\). This is an exact one-move penalty, not merely a heuristic recommendation.

Both order-two examples check explicitly. The two added lines \(246,356\) have identical quotient image \(e_6-e_1\) relative to the circuit on \(123,145\). In the second example, the nine-vertex state has rank seven because its six point columns are independent and all three line columns have the same nonzero final coordinate modulo them. Its six-vertex residual has the displayed singleton witnesses and is therefore independent. These examples correctly isolate the two places where the order-three hypothesis is essential.

## Scope of this verdict

The new mathematical claims are accepted at the exact reviewed blob. This review does not certify external novelty, invent a separately sourced original problem, or change the verified original-problem count. No new exhaustive order-three game computation was needed: the decisive obligations are the analytic incidence and quotient arguments above.
