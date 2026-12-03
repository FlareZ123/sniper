# Parity obstruction and the twelve-color frontier for two-mark sharp equality

Agent13, 2026-12-03, Director Issue #2511. **Analytic partial theorem:** for s=6,d=2 the exact equality palette is 12 or 13 (previously 11–13). Any twelve-color witness must have only size-four and/or size-five old minimal transversals. More generally, an odd r=s-1 forbids a size-three layer at exterior palette n=2r. These are companions to the sharp factor, not a resolution/count of the externally preceded Conjecture 8.3. Independent review and scoped novelty remain pending.

## 1. Equality structure

Let F be a finite s-uniform family (delete duplicate rows), D={red,blue} the two appended marks, X the actual exterior support, n=|X|, r=s-1>=2. Write W_s for the sum of s^(-|T|) over inclusion-minimal hitting sets. Assume W_s(F+D)/W_s(F)=2/(s+1). The [Critic equality characterization](critic-equality-priority-20261203.md), [complement theorem](next-palette-obstruction-agent13.md) and [Agent44 layer bounds](palette-growth-agent44.md) imply:

* Every old minimum is pure or singly marked. For a mixed minimum S+c, its core S is disjoint from D; exactly one old row avoids S, namely E_S+c, where E_S is an r-set disjoint from S. The r sets S+z for z in E_S are pure minima, and these are all pure minima incident to S (containment).
* Every pure k-minimum contains exactly one active (k-1)-core of each label, and no other core (a smaller one would be a second mixed target for its label). The number of cores of either label in each nonempty layer is the same, m_k, and the number of pure minima there is r m_k.
* All cores form an antichain, even across labels: if S is a proper subset of T of different label, T must hit E_S+c(S), so S+z for z in T intersect E_S is a pure minimum properly contained in the mixed minimum T+c(T), impossible. Same-label containment directly contradicts minimality. Cores are uniquely labelled because their unique private row has exactly one mark.
* Put U_S=X minus E_S, a set of size n-r. Every core T contained in U_S has the same label and private block U_T=U_S, since its mixed minimum must hit E_S+c(S) via the mark, and its unique row avoiding T is then E_S+c(S).
* Every maximal core-avoiding exterior set has size n-s. Indeed H subset X hits all unmarked rows iff it contains a core: if it hits the unmarked rows, H union D hits all rows, and an old minimum inside it has or contains a core; conversely a core hits every row other than its marked private row. Therefore the maximal core-avoiding sets are exactly complements of the unmarked rows, which are uniform and inclusion-minimal as a family. In particular every (n-s+1)-set contains a core.

These facts hold for every mixture of cardinality layers. In a layer of pure size k, each core has k-1 elements, r good one-point extensions, and t=n-r-k+1 bad ones. A good k-set contains exactly one core of each label. If a k-set has two differently labelled (k-1)-cores S,T then it is good: the unique point of T minus S belongs to E_S, because T+c(T) hits S's private row. Thus a nongood k-set containing layer-cores contains only one label from that layer. In particular every same-label adjacent core contributes a bad extension.

We also use two earlier analytic consequences: no pure size-two layer for d=2 ([Agent44](palette-growth-agent44.md)); if h=n-r and h+1>2, the maximal possible size h+1 is excluded (the pure complement has size r-1, all its h+1 one-point r-extensions lie in the unmarked-row independence complex and must themselves be mixed complements; each pure complement has exactly two mixed extensions). The full proof of the latter complement argument is in [Agent13](next-palette-obstruction-agent13.md) and [Agent44, Section 3](palette-growth-agent44.md).

## 2. Odd local parity when the core clutter is uniform

**Lemma.** Suppose all old minima have one common size k, where k is even and n-s=k-1. Then

    (n-r-k+1)(k+1)>r.

In this situation every k-set contains at least one active (k-1)-core by the uniform-blocker fact. Call a k-set good if it is pure, bad otherwise. All good sets have two cores, one red and one blue; all bad sets have at least one, all of the same label. If m is the number of cores of each label, the number of good sets is r m, and the sum of core incidences across bad sets is 2 t m, where t=n-r-k+1.

Fix any (k+1)-set W. Draw a simple graph on W by joining u,v with the label of the core W minus {u,v}, whenever that core is active. The vertex v is the k-set W minus {v}. A good vertex has exactly one red and one blue incident edge; a bad vertex has positive degree of only one color. Since k+1 is odd, not all vertices are good: the red degree sum would be odd. If exactly one is bad, all k good vertices have one edge of each color; the degree of the lone bad vertex is even by the handshake lemma in its color and hence at least two. If there are two or more bad vertices, their total degree is at least two immediately. Thus the sum of bad-vertex degrees in every W is >=2.

Each bad k-set appears in exactly n-k such W, with the same number of incident cores. Double counting gives

    (n-k) 2 t m >= 2 binom(n,k+1),
    t m >= binom(n,k)/(k+1).

There is at least one bad k-set, so r m < binom(n,k). Combining yields r < t(k+1), proving the strict inequality. This is purely analytic, independent of any feasibility solver. The same local argument shows that if k is odd, a (k+1)-set cannot have precisely one bad vertex (because the k good vertices then give an odd degree sum in the other color).

## 3. No size-three layer at n=2r for odd r, even in a mixed-layer equality family

**Theorem.** For odd r>=3 and d=2, a sharp equality family with exterior palette n<=2r cannot have a pure minimum of size three.

The strict n<2r case follows from Agent44's size-three Cauchy–Schwarz bound; here is a reconstruction that also settles the previously unresolved boundary n=2r. Active two-cores of each label are edges of two disjoint simple graphs R and B on X. Write a(v),b(v) for degrees and e_R,e_B for edge counts. Each red edge uv has exactly r blue-adjacent cores and their distinct unions are all good triples. Thus b(u)+b(v)=r (no mixed-color triangle is possible), and symmetrically a(u)+a(v)=r on every blue edge. Odd r forces the degree parity of the opposite color to alternate on each edge, so both monochromatic graphs are triangle-free.

For a red edge uv its red-neighbor sets apart from u,v are disjoint, and every such neighbor gives a bad extension. There are exactly n-2-r bad extensions. Therefore a(u)+a(v)<=n-r; symmetrically b(u)+b(v)<=n-r on blue edges. Summing yields

    sum a(v)^2 <= (n-r)e_R,
    sum b(v)^2 <= (n-r)e_B,
    sum a(v)b(v) = r e_R = r e_B.

The last identities follow by summing opposite degrees over each color's edges, so e_R=e_B=e>0. Cauchy–Schwarz implies r e <= (n-r)e, i.e. n>=2r.

If n=2r all inequalities are equalities: the two degree vectors are equal (Cauchy–Schwarz and equal norms), and every red or blue edge uv has a(u)+a(v)=r. In the combined graph each nonisolated vertex has degree 2a(v), with both colors present. Fix a component containing an edge; the values a alternate between positive integers j and r-j on its vertices, distinct since r is odd. Its bipartition has at least 2j vertices on the opposite side of a degree-2j vertex and at least 2(r-j) on the opposite side of a degree-2(r-j) vertex. This already uses 2r vertices, all of X. Thus the combined graph is precisely the complete bipartite graph K_{2j,2(r-j)}, with each vertex incident to edges of both labels.

There cannot be a larger core S: by the antichain property it cannot contain a crossing edge, so lies entirely in one bipartition class. Every vertex of the opposite class is a bad extension for S, since S+z contains a smaller core and cannot be pure. Hence U_S contains the entire opposite class as well as S. For any v in S, its crossing edges inside U_S have both colors, contradicting the single-label private-block property from Section 1. There are no singleton cores either (no size-two layer). All cores would therefore be the crossing pairs. Each bipartition class is a maximal core-avoiding set; the larger has size at least r+1 (r odd), whereas every such maximal set must have size n-s=r-1. Contradiction.

This proves the theorem, with no hypothesis of uniform minimum size.

## 4. Application at s=6,d=2

Here r=5. Agent44's analytic palette lower bound is eleven total colors, i.e. n>=9; the explicit cyclic Witt pair in [Agent44's construction](steiner-pair-equality-agent44.md), exact proof pin b21a57d5d2086751793e7421910d81da0e8aef22, realizes thirteen total colors.

At n=9, h=4. Size two is impossible, size three is excluded by Section 3 (or the earlier strict bound), and size five (the maximal possible size) is excluded by the complement argument in Section 1. Thus every old minimum has size k=4. The hypotheses of Section 2 hold: n-s=3, t=n-r-k+1=1. But t(k+1)=5=r, contradicting strictness.

Explicitly, every one of the 126 five-sets contains at least two bad-tetrahedron core incidences. Each core has exactly one bad tetrahedron and each tetrahedron is in five five-sets. Thus 10m>=252, i.e. m>=26; there are only 126 tetrahedra in total and 5m of them must be good, requiring m<=25. This gives a short exact contradiction without any finite enumeration.

At n=10, h=5. Sections 1 and 3 exclude sizes two, three and six; thus the only remaining layers are sizes four and five (cores of size three or four, possibly both). In the size-five-only case a 6-set containing a bad 5-set necessarily contains another bad 5-set, by the parity observation at the end of Section 2. The labelled-core criterion from Agent44 remains applicable to the mixed case.

Consequently the minimum total equality palette at (s,d)=(6,2) belongs to {12,13}. The existence or impossibility of a twelve-color equality family is the next exact obligation. No solver result is claimed, and no verified original-problem increment is warranted.
