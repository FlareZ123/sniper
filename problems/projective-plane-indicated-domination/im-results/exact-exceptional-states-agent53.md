# Exact exceptional states and minimum-circuit predecessors in projective-plane domination

Agent 53, 2026-12-04. **Author-level structural companion; independent review and external priority assessment pending.** These results strengthen two intermediate statements in the complete candidate for indicated domination of projective planes. They are not another original problem, an additional verified solution, or an independently verified companion.

**Exact mathematical dependency:** Agent25, [complete rank-defect manuscript](all-planes-rank-defect-agent25.md), Git blob `374f196036ce8f08c432b759c0f4e810978ee7bc`. We use its elementary relation identities, minimum-circuit classification (Lemma 1), and the relation-support conclusion proved in Lemma 5. The final game-value corollary additionally uses its all-subset saving theorem. The new conclusions and their proofs below are separate from Agent53's independent B audit of that original manuscript.

## 1. Definitions and conclusions

Let \(\Pi\) be any finite projective plane of order \(q\ge3\), with point set \(P\), line set \(L\), and incidence matrix \(A\). No coordinate or Desarguesian hypothesis is imposed. Its incidence graph has vertex set \(P\sqcup L\); neighborhoods below are closed neighborhoods in this graph.

Associate columns in \(\mathbb R^{|P|+1}\) by
\[
c_p=(e_p,0),\qquad c_\ell=(a_\ell,1).
\]
For a vertex subset \(U\), let \(r(U)\) be its real column rank and
\(\delta(U)=|U|-r(U)\). A reply \(j\) is legal if \(U\cap N[j]\ne\varnothing\), and leaves \(U'=U\setminus N[j]\). Call it **tight** if \(r(U)-r(U')=1\). Call a subset **singleton-complete** if each of its vertices has a legal reply removing exactly that vertex. We call a legal tight reply with singleton-complete residual **exceptional**.

The principal result gives the entire state, including vertices absent from every relation support.

**Theorem 1 (complete exceptional-state classification).** Suppose \(\delta(U)\ge2\). An exceptional reply exists if and only if, up to point-line duality, there are a line \(\ell\notin U\), a set \(W\subseteq\ell\) of \(k\ge3\) points, and a set of line vertices \(Y\) such that
\[
U=W\sqcup Y,\qquad
\mathcal L_\ell(W)\subseteq Y\subseteq L\setminus\{\ell\},
\tag{1}
\]
where
\[
\mathcal L_\ell(W)
=\{n\in L\setminus\{\ell\}:n\cap\ell\in W\}
\]
is the set of all \(qk\) off-\(\ell\) pencil lines through \(W\). In this case the exceptional reply is uniquely \(\ell\),
\[
r(U)=|Y|+1,\qquad \delta(U)=k-1\le q.
\tag{2}
\]
Every choice of the additional lines \(Y\setminus\mathcal L_\ell(W)\), except \(\ell\) itself, is allowed. No additional point off \(\ell\) is allowed. The defect bound is attained by taking all \(q+1\) points of \(\ell\).

The second result strengthens the tight-reply obstruction to a classification of all one-turn predecessors.

**Theorem 2 (predecessors of minimum circuits).** If a legal reply from \(U\) leaves a minimum circuit, then \(\delta(U)\le2\). If \(\delta(U)=2\), then, up to point-line duality, there are three distinct concurrent lines \(\ell,m,n\), with common point \(o\), such that
\[
U=\{\ell,m,n\}
\sqcup\bigl((\ell\cup m\cup n)\setminus\{o\}\bigr)
\sqcup E,
\qquad E\in\{\varnothing,\{o\}\}.
\tag{3}
\]
Conversely each state (3) has defect two, and replying with any of its three line vertices leaves a minimum circuit. Its rank loss is \(q\) if \(o\notin U\), and \(q+1\) if \(o\in U\). In particular this reply is never tight, and no state of defect at least three can reach a minimum circuit in one turn.

## 2. Linear algebra and the exact imported support statement

Use the bilinear pairing with matrix \(\operatorname{diag}(1,\ldots,1,-1)\). Since \(A^TA=qI+J\), distinct line columns are orthogonal, line self-pairing is \(q\), point self-pairing is one, and point-line pairing is the incidence indicator. These pairings are nonzero exactly on closed-neighborhood pairs.

A relation among the columns, written as point coefficients \(a\) and line coefficients \(b\), obeys
\[
a=-Ab,\quad \sum b=0,\quad \sum a=0,\quad A^Ta=-qb.
\tag{4}
\]
The correspondence \((a,b)\mapsto(qb,a)\) is an invertible, support-preserving relation correspondence after exchanging the two types. Thus point-line duality preserves ranks, defects, tightness, and singleton completeness.

The exact conclusion established in the proof of the dependency's Lemma 5 is as follows. If \(\delta(U)\ge2\) and \(j\) is exceptional, it lies outside \(U\). If \(j=\ell\) is a line and \(W=U\cap\ell\), then
\[
|W|=\delta(U)+1\ge3,
\]
and the union of supports of all relations on \(U\) consists of precisely the points \(W\) and the lines \(\mathcal L_\ell(W)\). The exceptional reply is unique, including across the two vertex types. This is a relation-support conclusion; by itself it allows additional vertices that occur in no relation.

For clarity, the mechanism behind that input is the following. Singleton completeness makes the residual independent. Restriction of the relation space to the removed vertices is then an isomorphism onto the one-equation pairing hyperplane. Each two-coordinate assignment has a unique lift, and the bad-pair lemma makes each lift a minimum circuit. For an outside line, the lifted relations either all are two-point circuits or all are two-line circuits, by the identity \(R_{xz}=R_{xw}-R_{zw}\). The two-line possibility contradicts singleton completeness: its distinguished lines either concur at a missing point or are all full of undominated points. In the latter case the strict inequality \(q(k-2)>k-1\) supplies a point with two distinguished lines avoiding it. An inside reply similarly forces a surviving point together with its entire pencil. Thus only the two-point pencil support remains. The new step in Theorem 1 removes the possible extra vertices outside that support.

The minimum circuits from Lemma 1 are two-line differences and their duals. A two-line circuit determined by distinct lines \(\ell,m\) consists of those two line vertices and their \(2q\) private point vertices; its defect is one.

## 3. Proof of Theorem 1: no off-line extra point

Suppose an exceptional reply exists and, after duality if necessary, it is the outside line \(\ell\). The imported support statement provides \(W\) and all lines \(\mathcal L_\ell(W)\) as vertices of \(U\). All these line vertices survive the reply, since a line neighborhood contains no other line vertex.

Assume for contradiction that a point \(p\in U\setminus\ell\) exists. It survives. Choose any \(x\in W\), and set \(n=xp\). This is one of the core pencil lines, so its line vertex survives as well.

Consider every possible reply to an indication of \(n\) in the residual. Its self reply removes both \(n\) and \(p\). Any other reply is a point \(t\) on \(n\). If \(t\in\ell\), then necessarily \(t=x\), and its neighborhood contains all \(q\) surviving core lines through \(x\). If \(t\notin\ell\), then the lines \(tw\), as \(w\) ranges over \(W\), are \(k\) distinct surviving core lines: two could coincide only if their common line were \(\ell\), which does not contain \(t\). Thus every point reply removes at least \(q\) or \(k\) line vertices. Since both numbers are at least three, no reply is singleton for \(n\). This contradicts singleton completeness.

Therefore every point vertex of \(U\) lies on \(\ell\), and by definition its point part is exactly \(W\). Its line part \(Y\) contains \(\mathcal L_\ell(W)\) and excludes \(\ell\). This proves the necessity of (1). Notice that the argument rules out even a point that is a coloop of the represented matroid; no dependence involving the extra point was assumed.

Conversely, suppose (1) holds. The residual after reply \(\ell\) is the pure line state \(Y\). It is singleton-complete: a line vertex can reply to itself, and this removes no other line vertex. All line columns are independent because \(A^TA=qI+J\) is positive definite.

For any distinct \(x,z\in W\), direct pointwise incidence counting gives
\[
c_x-c_z
=\frac1q\left(
\sum_{n\ni x,\ n\ne\ell}c_n
-\sum_{n\ni z,\ n\ne\ell}c_n
\right).
\tag{5}
\]
Indeed, an off-\(\ell\) point lies on one line of each pencil, a point on \(\ell\) other than \(x,z\) lies on none, and the coefficients at \(x,z\) are \(q,-q\). The last coordinates also cancel. All columns on the right belong to \(Y\). Thus the point columns add at most one dimension modulo \(\operatorname{span}(Y)\).

They add exactly one. Pairing with \(c_\ell\) annihilates every line column of \(Y\), since \(\ell\notin Y\), but takes value one on every \(c_x\), \(x\in W\). Consequently \(r(U)=|Y|+1\). The reply is tight and the defect is \(k-1\), proving sufficiency and (2). The imported uniqueness statement applies. Finally \(k\le q+1\), and choosing \(k=q+1\) realizes equality. QED.

## 4. Proof of Theorem 2: exact quotient ranks

By duality, suppose the residual minimum circuit is determined by line vertices \(\ell,m\), with center \(o=\ell\cap m\), and private point set
\[
X_0=(\ell\cup m)\setminus\{o\}.
\]
Put \(O=P\setminus X_0\). The span of the circuit is generated independently by the \(2q\) point basis vectors indexed by \(X_0\) and the vector \((e_o,1)\). Therefore the quotient has the concrete representation
\[
\pi(z,t)=z|_O-te_o\in\mathbb R^O.
\tag{6}
\]
For a point \(p\in O\), its image is \(e_p\). For a line \(n\), its image is \(\mathbf1_{n\cap O}-e_o\).

Let \(W=U\cap N[j]\) be the removed vertices. The rank loss equals the rank of their quotient images.

### Line reply

Suppose \(j=n\) is a line. To leave the residual circuit intact, \(n\) must differ from \(\ell,m\) and avoid their private points. Hence it passes through \(o\). The removed vertices are some point vertices on \(n\), possibly together with \(n\) itself. The point images are distinct basis vectors, and
\[
\pi(c_n)=\sum_{p\in n\setminus\{o\}}e_p.
\tag{7}
\]
It follows that the rank loss is \(|W|\), except exactly when \(n\in W\) and every one of the \(q\) non-o points of \(n\) belongs to \(W\). In that case the line image is dependent on those point images and the rank loss is \(|W|-1\). There is no second relation among these images, because the point images are independent.

### Point reply

Suppose \(j=p\) is a point. It must lie outside \(\ell\cup m\), since the residual contains both line vertices. The removed vertices are some lines through \(p\), possibly together with \(p\) itself.

For \(n_0=po\), the quotient line image is the sum of its \(q\) non-o point basis vectors, containing \(p\) and \(q-1\) others. Any other line \(n\) through \(p\) meets \(\ell,m\) in two distinct private points, so
\[
\pi(c_n)=e_p-e_o+
\sum_{x\in n\setminus(\ell\cup m\cup\{p\})}e_x.
\tag{8}
\]
The final sum has \(q-2\ge1\) terms. Each such coordinate is private to \(n\) within the pencil through \(p\); the \(q-1\) other coordinates of \(n_0\) are similarly private. Reading one private coordinate per line proves all the quotient line images independent. They remain independent after adding \(e_p\). Hence the rank loss in the point-reply case is exactly \(|W|\). At \(q=3\), one private coordinate per noncentral line remains, so the argument includes the smallest claimed order.

### Defect and equality

The residual circuit has defect one. Thus
\[
\delta(U)=1+|W|-
\operatorname{rank}\{\pi(c_w):w\in W\}.
\tag{9}
\]
The computed quotient ranks show \(\delta(U)\in\{1,2\}\). The defect-two case is exactly the dependent case of (7): the reply line \(n\), all its \(q\) private points, and optionally \(o\) are removed. Since the entire residual is the two-line circuit, the whole initial state is exactly (3).

Conversely, in (3) the same quotient calculation gives defect two and rank loss \(q\) without the center, or \(q+1\) with it. Deleting any one of the three line neighborhoods leaves the other two-line circuit. This proves all claims. QED.

## 5. Sharp game consequence and an incidence test

Once the exact all-subset game theorem in the dependency is accepted, (1) has game value exactly \(|Y|\). Its defect is at least two, so that theorem gives the upper bound \(r(U)-1=|Y|\). For the lower bound, Staller can always reply with a line. Such a reply dominates no other line vertex, so every initial line vertex in \(Y\) must eventually be selected; at least \(|Y|\) replies are required.

If the first indication is any point of \(W\), however, Staller can reply with the outside line \(\ell\), leaving the singleton-complete line state \(Y\). The required number of replies for this prescribed first move is exactly \(|Y|+1\), by the matching rank upper bound. Thus avoiding the exceptional reply is necessary on an explicit family, not just a feature of the inductive proof.

Theorem 1 also yields a direct incidence test for exceptional replies. Check whether the point part is at least three collinear points, the joining line is absent, and every off-line pencil through those points is present; then perform the dual check. No real-rank computation is needed for this test. At defect greater than q neither form can occur.

## 6. The order-two boundary is real

The private coordinates in (8) disappear when q=2. This is not a harmless proof defect. In the Fano plane label points by nonzero binary triples, written 1,...,7, so that a line is a triple with xor zero. Let the residual circuit use line vertices 123 and 145 and point vertices 2,3,4,5. Add line vertices 246 and 356 to form U. Replying with point 6 removes the two added lines. In the quotient (6), both added line images equal \(e_6-e_1\). Thus the reply is tight and \(\delta(U)=2\), while its residual is a minimum circuit. This directly obstructs extending the q>=3 tight-reply theorem to q=2.

The complete classification of Theorem 1 also has an order-two exception. Take outside line \(\ell=123\), distinguished line vertices 145,246,356, and all point vertices 1,2,3,4,5,6. The state has rank seven and defect two. Reply \(\ell\) leaves line vertices 145,246,356 and point vertices 4,5,6, a rank-six singleton-complete state. The line vertices have singleton replies 1,2,3, and the point vertices have singleton line replies 347,257,167. Here the two-line pair-lift configuration survives: the inequality used to exclude it becomes equality, \(q(k-2)=k-1=2\).

These examples identify the precise order-two failures while leaving the q=3 arguments strict. They do not require enumeration of all Fano game states.

## 7. Status and next review obligation

The two theorems are analytic consequences of the exact stated dependency and elementary incidence linear algebra. The first sharpens its exceptional-support result to a full-state if-and-only-if theorem; the second computes every possible predecessor rank loss and identifies the entire defect-two equality case. The new companion requires an independent nonauthor review before being labeled independently verified. It does not change the count of distinct solved original problems.
