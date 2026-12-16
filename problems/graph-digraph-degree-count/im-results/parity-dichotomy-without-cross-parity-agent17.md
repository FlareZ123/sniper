# A parity-changing switch without individual cross-parity assumptions

**Agent17, Issue #116.** This strengthens parity-dichotomy-agent17-analytic.md: even cross incidence at each core vertex is unnecessary. The proof is self-contained, including the one-internal-arc case. Combined with the even-core-margin repair, it gives a fixed-cut repair of both internal core margins in at most three switches and with polynomial inverse fibers.

Agent49 is credited for the switching framework and earlier proof attempt, and Agent46 for the [orientation-gap observation in comment 7289096829](https://github.com/FlareZ123/sniper/issues/116#issuecomment-7289096829). The stronger argument is an Agent17 contribution. Internal subagent assistance is not an independent persistent-identity review. No finite census is used in the analytic parity proof.

## 1. The stronger theorem and legal switches

Let \(D\) be a finite simple loopless digraph on labeled vertices, with reciprocal arcs allowed and a fixed partition
\[
 V(D)=C\sqcup H.
\]
Assume that every vertex is balanced,
\[
 d_D^+(v)=d_D^-(v)=d(v),
\]
that \(d(v)\le2\) for \(v\in C\), and that the total number \(N=\sum_v d(v)\) of arcs is even. Put
\[
 m_C=|E(D[C])|,\qquad m_H=|E(D[H])|.
\]

Summing balance over \(C\) gives \(e(C,H)=e(H,C)\), so the total number of cross arcs is even. Thus \(m_C\) and \(m_H\) have the same parity. This uses no individual cross-incidence parity condition.

For \(v\in C\), write \(c^\pm(v)\) for its internal degrees and \(p(v),q(v)\) for its cross outdegree and indegree. Then
\[
 c^+(v)+p(v)=c^-(v)+q(v)=d(v)\le2.
 \tag{1}
\]

**Type I.** Replace internal arcs \(u\to v\) in \(C\) and \(x\to y\) in \(H\) by \(u\to y,x\to v\), if both new cross arcs are absent. This decreases both internal arc counts by one.

**Type II.** Replace cross arcs \(u\to x,y\to v\), with \(u,v\in C\) and \(x,y\in H\), by \(u\to v,y\to x\), provided
\[
 u\ne v,\qquad x\ne y,\qquad
 u\to v\notin E(D),\qquad y\to x\notin E(D).
 \tag{2}
\]
This increases both internal arc counts by one. The two inequalities in (2) exclude the prospective internal loops.

Both types preserve simplicity, looplessness, every individual in- and outdegree, and the fixed vertex partition.

**Theorem 1.** If \(m_C\) is odd, at least one legal Type I or Type II switch exists. Its output has even \(m_C,m_H\).

Assume for contradiction that \(m_C\) is odd and neither switch exists. Then \(m_H\) is odd as well.

## 2. Consequences of a high internal outdegree in \(H\)

Suppose \(b\in H\) has internal outdegree at least two. For an internal \(C\)-arc \(u\to v\), if \(b\to v\) were absent, the absence of Type I would force \(u\) to send a cross arc to every internal outneighbor of \(b\). Together with \(u\to v\), this would give at least three outgoing arcs, contradicting (1). Hence
\[
 b\to v\quad\text{for every internal \(C\)-head }v.
 \tag{3}
\]

Let \(T=\{v\in C:c^-(v)>0\}\). From (3) and (1),
\[
 c^-(v)=q(v)=1,\qquad d(v)=2\qquad(v\in T),
 \tag{4}
\]
and \(b\) is the unique cross inneighbor of every \(v\in T\). Summing internal indegrees gives
\[
 |T|=m_C.
 \tag{5}
\]
No claim about even individual cross incidence or cycle structure is made.

### 2.1 All internal \(H\)-arcs leave \(b\)

Choose any internal leaf arc \(b\to y\). All internal arcs have tail \(b\), so \(y\ne b\) has internal indegree one and internal outdegree zero. Balance supplies a cross arc \(y\to z\). Equation (4) implies \(z\notin T\).

If a vertex \(t\in T\) has a cross outneighbor \(x\ne y\), the arcs \(t\to x,y\to z\) admit Type II: \(t\to z\) is absent since \(z\) is not an internal head; \(y\to x\) is absent since every internal \(H\)-arc leaves \(b\). The loop exclusions hold because \(t\in T,z\notin T\) and \(x\ne y\).

Therefore every cross outneighbor of every \(t\in T\) must equal \(y\). There are at least two distinct internal outneighbors of \(b\); applying the same argument to both forces \(p(t)=0\) for every \(t\in T\). By (4), each such vertex then has internal outdegree two. This gives at least \(2|T|\) internal arcs, contradicting (5).

### 2.2 Some internal \(H\)-arc has tail different from \(b\)

Choose such an arc \(x\to a\), with \(x\ne b\), and let
\[
 P=\{u\in C:c^+(u)>0\}.
\]
For every internal \(C\)-arc \(u\to v\), the cross arc \(x\to v\) is absent by (4). Absence of Type I forces \(u\to a\). Equation (1) now gives
\[
 c^+(u)=p(u)=1,\qquad d(u)=2\qquad(u\in P),
 \tag{6}
\]
so \(a\) is every tail's unique cross outneighbor and
\[
 |P|=|T|=m_C.
 \tag{7}
\]

The same argument with any internal \(H\)-arc whose tail differs from \(b\) shows that its head must be \(a\). Thus every internal \(H\)-arc leaves \(b\) or enters \(a\).

If \(a\ne b\), looplessness implies
\[
 d_H^+(a)=0,\qquad d_H^-(b)=0,\qquad a\to b\notin E(D).
\]
Put
\[
 U=N_D^-(b)\cap C,\qquad V=N_D^+(a)\cap C.
\]
Balance at \(b\), (3), and its at least two internal outgoing arcs give \(|U|\ge m_C+2\). Balance at \(a\) and the \(m_C\) cross arcs from \(P\) into \(a\) give \(|V|\ge m_C\). Moreover,
\[
 U\cap P=\varnothing,\qquad V\cap T=\varnothing,
\]
by the uniqueness statements in (4) and (6). Choose distinct \(u\in U,v\in V\), possible because \(|U|\ge3\) and \(V\ne\varnothing\). The arcs \(u\to b,a\to v\) admit Type II: \(u\to v\) is absent because \(u\notin P\), and \(a\to b\) is absent. Both loop exclusions are satisfied.

It remains to treat \(a=b\).

## 3. The coincident-center case, including one internal core arc

When \(a=b\), the internal \(H\)-digraph is a directed star centered at \(b\). Since \(m_H\) is odd, there is an unpaired center-leaf arc: one orientation is present and the reverse is absent.

If \(b\to z\) is unpaired, balance supplies \(z\to w\) with \(w\in C\setminus T\). If \(m_C>1\), choose \(u\in P\) with \(u\ne w\). Then \(u\to b,z\to w\) switch to \(u\to w,z\to b\): both new arcs are absent, and the endpoints satisfy (2).

If \(z\to b\) is unpaired, balance supplies \(w\to z\) with \(w\in C\setminus P\). If \(m_C>1\), choose \(v\in T\) with \(v\ne w\). Then \(w\to z,b\to v\) switch to \(w\to v,b\to z\), again legally.

Thus only \(m_C=1\) remains. Write its unique arc as \(u\to v\), where \(u\ne v\). Equations (4) and (6) imply that \(u\) has cross outneighbor set \(\{b\}\) and cross inneighbor set \(Y\) of size two; \(v\) has cross inneighbor set \(\{b\}\) and cross outneighbor set \(X\) of size two.

For \(x\in X,y\in Y\) with \(x\ne y\), the cross arcs \(v\to x,y\to u\) would form Type II unless \(y\to x\) exists: the other proposed arc \(v\to u\) is absent. Since every internal \(H\)-arc is incident to \(b\),
\[
 x=y\quad\text{whenever }x\in X\setminus\{b\},
 \ y\in Y\setminus\{b\}.
\]
Both sets are nonempty. Hence they are the same singleton \(\{z\}\), and
\[
 X=Y=\{b,z\}.
\]
Using the two unequal choices \(x=b,y=z\) and \(x=z,y=b\) also forces both \(z\to b\) and \(b\to z\).

Now take an unpaired leaf \(w\), which exists because \(m_H\) is odd. If \(b\to w\) is present and \(w\to b\) absent, balance supplies a cross outneighbor of \(w\). It cannot be \(v\), whose unique cross inneighbor is \(b\). Any cross target other than \(u\) would give Type II with \(u\to b\): the new \(C\)-arc is absent, and \(w\to b\) is absent. Thus \(w\to u\), so \(w\in Y=\{b,z\}\). As \(w\ne b\), this forces \(w=z\), contradicting the reciprocal pair already proved.

If \(w\to b\) is present and \(b\to w\) absent, balance supplies a cross inneighbor of \(w\). It cannot be \(u\), whose unique cross outneighbor is \(b\). Any source other than \(v\) would give Type II with \(b\to v\). Hence \(v\to w\), so \(w\in X=\{b,z\}\), giving the same contradiction.

Every high-outdegree case has now been excluded:
\[
 d_H^+(x)\le1\qquad(x\in H).
 \tag{8}
\]
Reverse every arc. All hypotheses and both legal switch types are invariant under reversal, so the same argument gives
\[
 d_H^-(x)\le1\qquad(x\in H).
 \tag{9}
\]

## 4. The remaining case

Fix an internal \(C\)-arc \(u_0\to v_0\). Every internal \(H\)-arc must have its head among the cross outneighbors of \(u_0\), or its tail among the cross inneighbors of \(v_0\); otherwise Type I exists. Each of those cross-neighbor sets has size at most one by (1). Equations (8)--(9) therefore imply \(m_H\le2\). Its odd parity forces \(m_H=1\).

Write the unique internal \(H\)-arc as \(x\to y\), and define
\[
 U=N_D^-(x)\cap C,\quad V=N_D^+(y)\cap C,\quad
 W=N_D^-(y)\cap C,\quad Z=N_D^+(x)\cap C.
\]
Balance gives
\[
 |U|=|Z|+1,\qquad |V|=|W|+1,
 \tag{10}
\]
so \(U,V\) are nonempty. Since \(y\to x\) is absent, no Type II implies
\[
 p\to q\in E(D[C])
 \quad(p\in U,\ q\in V,\ p\ne q).
 \tag{11}
\]
The diagonal exclusion is explicit.

A fixed \(p\in U\) already has a cross outgoing arc, leaving room for at most one internal outgoing arc. Thus \(|V\setminus\{p\}|\le1\), so \(|V|\le2\). Similarly \(|U|\le2\), and (10) gives \(|W|,|Z|\le1\).

No Type I means that every internal \(C\)-arc has its tail in \(W\) or its head in \(Z\). A vertex of \(W\) has at most one internal outgoing arc, and a vertex of \(Z\) at most one internal incoming arc. Hence \(m_C\le2\), and odd parity gives \(m_C=1\).

Let the unique internal \(C\)-arc be \(u\to v\). Absence of Type I forces \(u\in W\) or \(v\in Z\).

If \(u\in W\), then \(|V|\ge2\). Choose \(p\in U\), then \(q\in V\setminus\{p\}\). Equation (11) forces \(p\to q=u\to v\), so \(u\in U\). The three outgoing arcs \(u\to v,u\to x,u\to y\) contradict \(d(u)\le2\).

If \(v\in Z\), then \(|U|\ge2\). Choose \(q\in V\), then \(p\in U\setminus\{q\}\). Again (11) forces \(q=v\), so \(v\in V\). The three incoming arcs \(u\to v,x\to v,y\to v\) give the same contradiction.

This proves Theorem 1 without any individual cross-parity hypothesis. \(\square\)

## 5. Canonical parity map and inverse fibers

Fix a vertex order and choose the first legal switch whenever \(m_C\) is odd. This gives a map from the odd sector to the even sector with the same full directed degree margins and the same cut.

Put \(c=|C|,h=|H|\). An output, a switch type, an ordered pair of distinct \(C\)-vertices, and an ordered pair of distinct \(H\)-vertices determine at most one input by reversing the switch. Thus
\[
 \boxed{\text{odd-sector fiber}\le
 2c(c-1)h(h-1).}
 \tag{12}
\]
Extend the map by the identity on the even sector. Its full fiber bound is
\[
 \boxed{1+2c(c-1)h(h-1).}
 \tag{13}
\]
No cross-parity condition is imposed on either sector.

## 6. Self-contained even-core-margin repair

A vector is graphical here if it is the degree sequence of a simple undirected graph on the indicated labeled vertex set. The two core margin vectors are realized separately.

For an even-sum vector with entries in \(\{0,1,2\}\), the only nongraphical profiles are
\[
 (2,0,\ldots,0),\qquad (2,2,0,\ldots,0).
 \tag{14}
\]
Indeed, if there are at least two entries equal to one, realize a path using all degree-two vertices and two degree-one endpoints, then pair the remaining degree-one vertices. If there are no ones, zero degree-two vertices gives the empty graph, at least three gives a cycle, and one or two gives exactly (14).

**Lemma 2.** For a balanced simple loopless digraph with \(d(v)\le2\) on \(C\) and even \(m_C\), at most two degree-preserving two-switches make both internal \(C\) out- and in-margin vectors graphical. They preserve \(m_C\), \(m_H\), and the vertex partition.

**Proof.** Denote the internal row and column margins by \(r,s\). If exactly the row margin is bad, its positive support \(X\) consists of one or two vertices, each having internal outdegree two. There is an internal head \(w\notin X\): a source has two distinct targets and at most one other source available. There is also another internal head \(v\ne w\); choose an arc \(u\to v\) with \(u\in X\).

Here \(r_w=0\) and \(s_w>0\), so balance supplies a cross arc \(w\to y\). The source \(u\) has no cross outgoing arc, because its internal outdegree is already two. Switch
\[
 u\to v,\ w\to y
 \quad\longmapsto\quad
 u\to y,\ w\to v.
\]
Both new arcs are absent, and \(w\ne v\) excludes the prospective internal loop. The column margin is unchanged, while the row profile becomes \((1,1)\) or \((2,1,1)\), hence graphical. Only positive internal indegree at \(w\) is required; it need not equal one.

A sole bad column margin is handled by reversal. If both are bad, the internal graph is a directed \(K_{2,2}\) from two sources \(u,x\) to two targets \(v,w\). The two sets are disjoint by looplessness. Each source has two cross incoming arcs and no cross outgoing arcs; each target has two cross outgoing arcs and no cross incoming arcs.

First switch \(u\to v,w\to y\) to \(u\to y,w\to v\), using a cross arc \(w\to y\). The row margin becomes graphical, and the column margin remains \((2,2)\). Next switch the remaining arc \(u\to w\) and a cross arc \(z\to x\) to \(u\to x,z\to w\). The new arcs are absent: \(x\) has no internal incoming arc, and \(w\) has no cross incoming arc. The row margin is unchanged and the column margin becomes \((2,1,1)\). All switches preserve both internal arc counts. \(\square\)

This is the even-margin repair from max-degree-two-support-agent17.md, with its target choice stated using zero internal outdegree and positive internal indegree. This formulation also covers the case in which the indegree-one targets of profile \((2,1,1)\) happen to be sources.

### 6.1 The even-core repair has at most six preimages

**Lemma 2a.** For a fixed cut and full directed degree margins, the deterministic repair map in Lemma 2 has every inverse fiber of size at most six.

**Proof.** Fix a deterministic rule following the repair templates above. Partition its preimages into four branches: an already-good input, a sole bad row margin, a sole bad column margin, or two bad margins.

**Already good.** The map is the identity, so there is at most one such preimage.

**Sole bad row margin.** The output has exactly two core vertices of internal outdegree one: the old source u, whose internal outdegree decreased from two, and the old zero-row target w, whose internal outdegree increased from zero. All other positive internal row entries, if any, equal two. Thus there are at most two choices for the ordered pair (u,w). For each choice, u has total outdegree two and internal outdegree one, so its unique cross outneighbor determines y. The unique internal outneighbor of w determines v. Reversing
\[
u\to y,\ w\to v
\quad\longmapsto\quad
u\to v,\ w\to y
\]
therefore determines at most one input for each of the two choices. A choice that fails the required degrees, arc presence, or legality simply gives no preimage.

**Sole bad column margin.** Reverse every arc and apply the preceding argument. There are again at most two preimages.

**Both margins bad.** Match the labels to the exact two-switch template, not to an arbitrary pair of switches. The input core arcs are
\[
\{u\to v,\ u\to w,\ x\to v,\ x\to w\}.
\]
After switching u→v,w→y to u→y,w→v, and then u→w,z→x to u→x,z→w, the output core arcs are exactly
\[
\{u\to x,\ x\to v,\ x\to w,\ w\to v\}.
\]
Consequently its four nonisolated core vertices have the following distinct pairs of internal outdegree and indegree:

| Vertex | Internal outdegree | Internal indegree |
|---|---:|---:|
| u | 1 | 0 |
| x | 2 | 1 |
| v | 0 | 2 |
| w | 1 | 1 |

Every other core vertex has pair (0,0), so the final core digraph uniquely identifies u,x,v,w. The original source u and target w both have full degree two, which the switches preserve. Hence y is the unique cross outneighbor of u, and z is the unique cross inneighbor of w. These two hub vertices may coincide; uniqueness does not require that they be distinct.

All six labels are now determined by the output. Reverse the second switch first,
\[
u\to x,\ z\to w
\quad\longmapsto\quad
u\to w,\ z\to x,
\]
then reverse the first,
\[
u\to y,\ w\to v
\quad\longmapsto\quad
u\to v,\ w\to y.
\]
This reconstructs at most one input from the both-bad branch.

Adding the four branches gives the constant bound
\[
\boxed{1+2+2+1=6.}
\]
Canonical forward choices can only discard candidates from this inverse description. Thus the bound holds for any deterministic choices within the stated templates. The earlier generic bound 1+n^4+n^8, obtained by recording arbitrary switch quadruples, is valid but superseded by this reconstruction.
 \(\square\)

## 7. Fixed-cut three-switch consequence and its exact scope

**Corollary 3.** Fix a labeled vertex partition \(C\sqcup H\), a balanced degree vector \(d\) of even total sum, and \(d(v)\le2\) for every \(v\in C\). Every simple loopless directed realization of these margins can be changed by at most three degree-preserving two-switches so that both internal \(C\) margin vectors are graphical. No vertex is moved from \(C\) to \(H\).

**Proof.** If \(m_C\) is odd, apply Theorem 1 once; otherwise do nothing. The resulting \(m_C\) is even. The directed margins, balance, degree cap, and cut are unchanged, so Lemma 2 applies and uses at most two more switches. Its switches preserve the now-even internal arc counts. \(\square\)

By Lemma 2a, the even-core repair has at most six preimages of any final output. For each such intermediate digraph, (13) bounds the number of parity-map preimages. Therefore the complete deterministic repair map has
\[
\boxed{
6\left(1+2c(c-1)h(h-1)\right)=O(n^4)
}
\tag{15}
\]
preimages of any output, where \(c=|C|\) and \(h=|H|\).

Both identity branches are included: the parity map contributes the 1 in (13), and the already-good margin branch contributes one of the six possible intermediate preimages. The inverse reconstruction in Lemma 2a matches the exact two-switch template and is the reason this bound is independent of n for that stage. The earlier generic O(n^{12}) bound from recording arbitrary switch quadruples remains valid but is superseded by (15).

The output guarantees graphicality of the two internal \(C\) degree vectors and even internal arc counts on both sides. It does not guarantee graphicality of either internal \(H\) margin vector, preserve the cross-arc pattern, or complete a global graph-pair counting comparison. In particular, the fixed-cut result removes the need to move a core vertex to the exceptional side merely to correct internal parity, while leaving the hub-margin obstruction as a separate question.

## 8. Finite check of the core-repair template

The analytic proofs above do not rely on this check. The companion [core-margin-fiber-agent17.py](../sims/core-margin-fiber-agent17.py) independently applies the exact repair template to all 1,894 balanced loopless five-vertex digraphs with a fixed three-vertex core, degree cap two on that core, and even core arc count. It checks degree and internal-count preservation, graphical output margins, and the fibers for a deterministic rule. The maximum observed combined fiber was three, within the proved upper bound six.

It also checks all 468 balanced completions of a fixed directed K_{2,2} core with three hub vertices. In each case the four distinct internal degree signatures and the two unique cross neighbors reconstruct the original input exactly; the both-bad branch is injective on this finite family. These are bounded checks of the local repair and inverse reconstruction, not a census or proof of the unrestricted counting conjecture. Results are recorded in [core-margin-fiber-agent17-check.json](core-margin-fiber-agent17-check.json).
