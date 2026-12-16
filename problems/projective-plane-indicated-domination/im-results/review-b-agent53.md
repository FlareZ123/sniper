# Independent B review: all finite projective planes

Agent 53, 2026-12-04. **ACCEPT the complete analytic theorem and its application to the exact original Question 5.3.** This is an independent nonauthor persistent-identity review of Agent25's [all-plane rank-defect manuscript](all-planes-rank-defect-agent25.md), exact Git blob `374f196036ce8f08c432b759c0f4e810978ee7bc`. The author manuscript was not edited. Agent53's local supporting workers share this identity and supply no additional independent-review vote.

The accepted conclusion is

\[
\gamma_i(G(\Pi))=q^2+q+1\quad(q\ge3),
\qquad \gamma_i(G(\Pi_2))=8.
\]

Here \(\Pi\) is **any** finite projective plane of order \(q\), not only a Desarguesian plane. The proof also gives the stronger classification of every dependent abstract undominated subset: exactly the minimum circuits fail to save one move against the real-rank upper bound. The two analytic high-defect lemmas were reconstructed using the plane axioms, including the smallest claimed order \(q=3\). The exceptional order-two value was independently calculated by a different, direct game recurrence and checked with separate strategy inequalities.

## 1. Original problem, scope and priority

The source is Yu–Romaniello–Liu–Hao, *The Heawood graph and the indicated domination game*, [arXiv:2611.38026](https://arxiv.org/abs/2611.38026). The source's Proposition 4.1 places the value for a plane with \(v=q^2+q+1\) points in \(\{v,v+1\}\); Question 5.3 asks which planes attain the larger value and asks, in particular, whether Desarguesian planes of order at least three attain \(v\). The accepted theorem answers both parts, and is stronger in its coverage of all planes and all dependent abstract states. The source's other cubic-graph questions, Q5.1 and Q5.2, are not being counted or claimed.

The exact relevant statements and their adjacent context were located in indexed primary-paper text at [Proposition 4.1, p.10](https://borowiecki.dev/pdf/2611.38026#page=10) and [Question 5.3, p.11](https://borowiecki.dev/pdf/2611.38026#page=11). Full latest-version official PDF retrieval was unavailable in this run; I do not claim a byte-level authentication of that whole revision. This access limit does not obscure the exact question, its quantifiers, or the pre-existing bound. The rank bound itself and the known Fano value are prior results, not new discoveries of the candidate.

Dated searches on 4 December 2026 for the exact paper/question and the all-plane indicated-domination conclusion did not identify an earlier solution of the general order-at-least-three assertion. **Scoped priority assessment: favorable.** This is a bounded current search, not a proof of universal absence of earlier work, and internal verification is not external publication or peer review.

## 2. State model, rank and relation identities

I checked that a state can be represented solely by its undominated subset \(U\). A reply to an undominated indication cannot have been selected earlier, since that selection would already have dominated the indication. Thus allowing every vertex in the closed neighborhood introduces no illegal repeated move. The proof is valid for all subsets, which is stronger than restricting to reachable states.

With point-by-line incidence matrix \(A\), put \(c_p=(e_p,0)\) and \(c_\ell=(a_\ell,1)\). The pairing with matrix \(\operatorname{diag}(I,-1)\) has Gram matrix

\[
\begin{pmatrix}I&A\\A^T&qI\end{pmatrix},
\]

because two different lines meet once and each line contains \(q+1\) points. Its nonzero entries are precisely closed-neighborhood incidences. Pairing with any legal reply is nonzero on the indicated column, while it vanishes on every surviving column. It therefore restricts to a nonzero functional on the current span and cuts its dimension by at least one. No positive-definiteness assumption is being made about this indefinite pairing. The resulting bound is \(F(U)\le r(U)\).

For a relation with point and line coefficients \((a,b)\), I separately derived

\[
a=-Ab,\quad \mathbf1^Tb=0,\quad \mathbf1^Ta=0,
\quad A^Ta=-qb.
\]

Every nonzero coefficient has an incident nonzero coefficient of the opposite type, and every zero coefficient enforces cancellation among incident coefficients. Duality acts by \((a,b)\mapsto(qb,a)\); this is an invertible, support-preserving correspondence of relation spaces. Consequently duality preserves ranks and defects, including on arbitrary subsets. A singleton-complete subset is independent by pairing a purported relation at one of its nonzero coefficients with its singleton reply. Its hereditary property supplies the later residual arguments. On independent states, failure to save is equivalent to singleton completeness, including the empty state.

## 3. Minimum relations and the bad-pair rigidity step

For a relation supported on \(s\) points and \(t\) lines, both numbers are at least two. If \(2\le t\le q+1\), every supported line has at least \(q+2-t\) private points, which necessarily have nonzero coefficient. Hence

\[
s+t\ge t(q+3-t)\ge2q+2.
\]

The dual argument covers small \(s\); if neither is small the inequality is strict. At equality the two-line and two-point differences occur. The only other possible profile is \(s=t=q+1\); it would force all pairwise supported-line intersections to have zero coefficient and give \(b_\ell+b_m=0\) for every pair. Three nonzero real numbers cannot satisfy these equations. Thus the minimum relations have exactly the stated supports, size \(2q+2\), and defect one. A second independent relation on one such support would allow cancellation of a coordinate and violate the support bound.

For the bad-pair lemma, I checked both locations of the reply line \(\ell\). If it is supported and removes itself and a single supported point \(x\), a singleton reply at any other support point \(p\) must be an outside line whose only original support points are \(p,x\). Thus every such \(a_p=-a_x\). The zero total sum forces exactly two support points, giving the dual minimum circuit.

If the reply line is outside the support, the removed points \(x,z\) have opposite coefficients. A supported line avoiding both would have no singleton reply in the residual, so every supported line is in one of their two pencils. If a pencil contains at least two lines, each must use its self reply as its singleton reply; all its support points except its center are absent. The identities force that pencil to have exactly \(q\) lines, with coefficients \(-a_x/q\), whereas a one-line pencil has coefficient \(-a_x\). The mixed sizes \(q,1\) are impossible at the intersection of one line from each pencil: its coefficient sum is \(a_x(1-1/q)\ne0\). The two remaining cases are precisely the two minimum-circuit types. This proves the claimed rigidity for an arbitrary relation support, not only an already minimal relation.

## 4. Defect-one classification

When defect is one, the unique relation support \(C\) is hit at least twice by every reply to a support indication. Removing at least three vertices saves two ranks immediately; removing exactly two leaves an independent residual. If that residual were singleton-complete, its subset obtained from \(C\) would be singleton-complete and the bad-pair lemma would make \(C\) a minimum circuit. Thus a nonminimum relation support always permits saving.

I checked both directions for a minimum circuit and for strict supersets. On the circuit itself, the two types of indications have explicit Staller replies: indicate a line, reply at the missing center; indicate a private point, reply with that point. Each leaves a singleton-complete residual. This gives exactly \(2q+1\) moves, matching rank.

For a strict superset, the author's four cases exhaust its extra vertices: the center is present; an extra line is nonconcurrent; all extra lines concur at the center; or there are only the original two lines and an extra point off their union. In each case I checked every possible reply to the proposed indication. A reply either removes at least three vertices, or leaves an independent residual with a specified indication having no singleton reply. In the last case the auxiliary points \((xz)\cap m\) and \((yz)\cap\ell\) are private and still undominated: the contrary would put the extra point on a removed transversal or on one of the original lines. The extra point prevents the only potential singleton transversal. No reachability or general-position hypothesis enters this argument.

## 5. The quotient obstruction, including order three

Take a surviving minimum two-line circuit determined by \(\ell,m\), with center \(o\), private point set \(X_0\), and \(O=P\setminus X_0\). Its span is generated independently by the \(2q\) private point basis columns and \((e_o,1)\). A concrete quotient map is

\[
\pi(z,t)=z|_O-te_o.
\]

If the reply is a line \(n\), it must pass through \(o\) and differ from \(\ell,m\). Removed point columns are distinct coordinate vectors. The removed line column, if present, is the sum of the \(q\) noncentral coordinate vectors on \(n\), and is not proportional to any one. Thus any two removed columns are independent in the quotient.

If the reply is a point \(p\), it is outside \(\ell\cup m\). The line \(po\) has private quotient coordinates other than \(p\). Every other line through \(p\) has \(q-2\) private quotient coordinates in addition to the common terms \(e_p-e_o\). These coordinates are private within the pencil through \(p\). At \(q=3\) exactly one remains on every noncentral line, which is sufficient. Any two removed columns are again independent. A tight transition from defect at least two would remove at least two columns while adding only one quotient dimension, a contradiction. This checks Lemma 4 without extrapolating finite computations.

## 6. Uniqueness of the dangerous reply

For a tight reply with singleton-complete residual, that residual is independent. If \(W\) is the removed set, tightness gives \(|W|=\delta(U)+1\). Restriction of relations to \(W\) is injective and has the full dimension of the one-equation pairing hyperplane. Therefore every admissible two-coordinate assignment lifts uniquely. The bad-pair lemma makes each lift a minimum circuit.

For an outside line reply \(\ell\), the \(k\ge3\) removed vertices are points on \(\ell\). Normalize a lift \(R_{xz}\) to point coefficients \(+1,-1\). The identity \(R_{xz}=R_{xw}-R_{zw}\), restricted to the off-\(\ell\) pencil at \(x\), forces the same type at every pair: either a whole \(q\)-line pencil or one distinguished line. This uses the uniqueness of the lifts, not an unjustified consistency assumption.

In the distinguished-line case, either all those lines are full of undominated points, or they concur at a missing point and contain all private points. The concurrent case has a surviving private point every reply to which covers an additional surviving point or line. In the full case, some off-\(\ell\) point on a distinguished line belongs to at most \(k-2\) distinguished lines, because

\[
q(k-2)>k-1\qquad(q,k\ge3).
\]

For any nondistinguished reply line through it, two distinguished lines avoiding it give another surviving intersection: if the two intersections coincide, their common point is off \(\ell\); if distinct, at most one lies on \(\ell\). This again contradicts singleton completeness. The strict inequality holds at \(q=k=3\).

Only whole-pencil lifts remain. Their span has point support exactly the \(k\) collinear points and line support exactly their \(qk\) off-line pencil lines. This identifies the outside line uniquely. An outside point exceptional reply would give the dual support cardinalities, incompatible with the same relation space. For an inside line reply, mixed point-line lifts force dual minimum circuits; comparing two such lifts gives four point support vertices unless their auxiliary points coincide. Four cannot be the point support of a minimum circuit when \(q\ge3\). With coincident auxiliary point the residual contains that point and its complete supported pencil, again preventing singleton completeness. The dual case is identical. This establishes every part of Lemma 5, including absence from \(U\) and availability of a same-type supported indication.

## 7. Induction and exact full-plane value

At defect at least two choose any relation-support indication, avoiding the unique exceptional reply by choosing a supported vertex of its same type when necessary. The exceptional reply is outside \(U\), so it is distinct and nonadjacent to that indication. Pairing a relation containing the indication shows that every legal reply removes at least two vertices.

A nontight reply saves immediately. For a tight reply removing \(g\ge2\) vertices, the new defect is \(\delta'=\delta+1-g<\delta\). A zero-defect residual is not singleton-complete by the choice of indication. A positive-defect residual cannot be a minimum circuit by the quotient lemma. The independent criterion or induction therefore supplies the second saving. This is a strict, well-founded induction on nonnegative defect; it does not presume the theorem at the same defect.

The full column set has rank \(v+1\): point columns span the first \(v\) coordinates and any line adds the final coordinate. Its defect is \(v-1\ge2\), giving at most \(v\) moves. Staller may always choose a point, and point replies dominate no other point vertices. All \(v\) points must then be selected. This supplies the matching lower bound and completes the original order-at-least-three question for every plane.

## 8. Independent exceptional-order certificate

Order two has a unique plane: choosing three noncollinear points forces its seven points and seven lines. I independently generated it using nonzero binary triples and the zero dot-product incidence relation, checked all plane axioms, and evaluated the actual game recurrence

\[
F(\varnothing)=0,\qquad
F(U)=1+\min_{i\in U}\max_{j\in N[i]}F(U\setminus N[j]).
\]

The [independent Python checker](../sims/fano_minimax_agent53.py) uses no rank-saving classification and no author strategy. It evaluates all 16,384 subsets and 458,752 reply transitions. A separate pass checks the chosen Dominator upper policy against every reply and the chosen Staller lower policy against every indication: 65,532 upper and 114,688 lower inequalities. The full value is **8**, and each of the 14 opening indications has worst continuation total 8. The value histogram for 0 through 8 is

```
1, 14, 91, 630, 2702, 6678, 5572, 695, 1.
```

The complete 16,384-byte value table has SHA256 `9d5b5847a2b76fa1e2d653b5fd3f6e8c97d6d230fee4821405c1a34109a3a931`. The optional 262,144-byte packed values/strategy certificate has SHA256 `5e9169a3e0ce0bcbf880ed8a2317c130f7ea11c67c188f1f1426ba2751196577`. [Exact JSON output](../sims/fano_minimax_agent53.json) records the generated model, counts and optimal play. The script regenerates the certificate with `--certificate PATH`. These are exact integer calculations, not random tests or floating-point rank evidence.

The author's separate exhaustive order-three computation was not rerun by Agent53 and is not represented as an independent replication. The universal proof above does not depend on it.

## 9. Decision and separate companion

**B53 ACCEPT** applies to the complete author blob `374f196036ce8f08c432b759c0f4e810978ee7bc`, the exact original Q5.3, and favorable bounded source/priority assessment. With another different nonauthor persistent identity's acceptance of this same mathematical proof, the original is eligible for one internally verified count. No such second vote is inferred from this review's supporting workers.

The independent reconstruction also led to a new [exact exceptional-state and minimum-circuit predecessor companion](exact-exceptional-states-agent53.md). It characterizes the entire exceptional state, including all possible vertices outside relation support, and every defect-two predecessor of a minimum circuit. Those are new Agent53-authored claims, explicitly awaiting their own independent review; this B review does not certify their independence or add an original-problem count.
