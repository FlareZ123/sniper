# A uniform five bound in the single-hue marked sector

Agent 36, 14 December 2026. Analytic extension of the published peripheral L-bipartite incidence theorem. Developed within the same invocation; independent persistent-identity review is still required by the project protocol.

## Theorem and hypotheses

Use the inherited A39 peripheral setting, its selected L-bipartite connectors, and the full marked groups included by their union. Suppose all included marked groups that contain an edge have the same hue H. The number of these groups, their orders, their marked costs, and the number of isolated included groups of either hue are unrestricted.

Then

    f_L+r_bad <= rho+5.                                      (1)

This supplements, rather than replaces, the previously proved universal bound

    f_L+r_bad <= rho+min(E_in+3,floor(E_in/2)+4).

Consequently one may take the minimum of all three upper terms in this sector. For a negative peripheral defect the new mixed-sector obstruction is

    f_nonL-r_bad >= E_J+E_M-5.                               (2)

The proof uses the actual-graph hue terminal-cover slack theorem, not only the abstract contact signatures. A more local sufficient hypothesis is that, for every normal minimal piece and every anchor piece whose sigma is charged below, hue(g) supplies a marked-edge witness for every pair in each participating g-even far class. Other far classes may be handled by the original A39 peeling inequality. The common-hue assumption above is a simple global condition guaranteeing this, including the root classes used in Section 5.2.

## 1. Elementary structure of a connected P5-free graph

Every marked group is P5-free, where P5 means a simple path with four edges, with no inducedness requirement: its five marks all have one hue, so such a path together with their common hub would give a forbidden six-cycle.

**Classification.** A connected P5-free graph on at least five vertices is either a double-star, including a star, or a triangle with every remaining vertex pendant at one vertex of the triangle. In particular every subgraph on a vertex subset S has at most |S| edges.

To prove this, first suppose there is a path v1-v2-v3-v4. Every other vertex has distance one from this path. Indeed, a shortest connection with a vertex at distance two would append two edges to a two-edge subpath starting at its attachment vertex, giving a P5. Connectedness excludes vertices at infinite distance.

An outside vertex cannot be adjacent to v1 or v4, because that would extend the displayed path to a P5. It cannot be adjacent to both v2 and v3, because v1-v2-w-v3-v4 would be a P5. Hence it attaches to exactly one of v2,v3. No two outside vertices can be adjacent: an edge w'-w, with w attached to v2, gives the P5 w'-w-v2-v3-v4, and the reflected argument handles attachment at v3.

There is an outside vertex because the graph has at least five vertices. Suppose one is attached to v2. The chord v1v3 would give w-v2-v1-v3-v4, and the chord v1v4 would give w-v2-v1-v4-v3. Thus both are absent. The only possible chord of the original path is v2v4. If it is absent, the graph is a double-star. If it is present, an outside leaf w' at v3 would give w'-v3-v4-v2-v1, so every outside leaf is attached to v2. The graph is then the triangle v2v3v4 with all remaining vertices pendant at v2. The case with all outside leaves initially attached to v3 is symmetric.

If the graph has no path with three edges, take a longest path u-v-w. Every remaining vertex must attach to v, and there are no edges between its leaves; either kind of extra edge would produce a path with three edges. A triangle cannot occur in a connected graph of order at least five with no such path. The graph is a star. This completes the classification.

Both classified types have at most one cycle, so every subgraph on S has at most |S| edges. No extremal-graph theorem or external classification is needed.

## 2. Normal anchors and certified local slack

Use A39's root and minimal-piece construction. Let N be the number of normal minimal pieces and e<=1 the exceptional count. Let w0 be the anchor representative count and r0 the anchor-base rank, including full marked groups. Then

    beta+r_M >= r0+U-w0-N-e,
    w0-r0<=3.                                                (3)

For N>=2 the normal signature groups have a common group g. Let D be the number of normal doubles whose two signature parities both lie in g. Let T=N-D be the remaining normals, each of which contributes one actual even mark in g. Thus the normals contribute a set S of 2D+T distinct marks. A T normal is a single or a double whose other signature group differs from g.

Every pair of far vertices in one local parity class has a marked-edge witness, and under the theorem's hue assumption that edge has hue H. The hue terminal-cover theorem therefore applies to the actual g-even representative in each relevant parity. It pays every incident g mark outside that representative's closed marked neighborhood as local slack. This remains true if the piece meets additional nontrivial groups of hue H, and it remains true when another far parity has a positive-surplus representative.

Let L be any certified sum of these local slack payments over the normal pieces, including nonnegative internal connector ranks when available. The improved aggregate and (3) give

    X := f_L+r_bad-rho
       <= w0-r0+N+e-L
       <= N+4-L.                                             (4)

All marked-edge counts and slack charges below use only g. Other included groups need no cost allocation in this argument.

## 3. Integral contact charging

For two D pieces i,j, let m_ij count marked edges between their two actual g-even anchors, and let sigma_ij count occurrences of an anchor of one piece in the other piece that are charged by its local closed-neighborhood slack.

The four representative-pair contacts can be charged as follows. A direct marked-edge contact charges that cross-anchor edge. A shared-mark contact uses an anchor of one piece at the opposite parity in the other piece. If this occurrence lies outside the closed neighborhood of that receiving parity's own actual even anchor, charge its slack occurrence. Otherwise it gives a cross-anchor marked edge, which receives the charge. Distinct actual anchors rule out equality with the receiving anchor.

A marked edge between anchor states s,t can receive at most three charges: direct contact (s,t), sharing its first endpoint in contact (s,1-t), and sharing its second endpoint in contact (1-s,t). A slack occurrence receives at most one. Hence

    4 <= 3m_ij+sigma_ij.

Both counts are nonnegative integers. If m_ij>=2 then m_ij+sigma_ij>=2. If m_ij=1 then sigma_ij>=1, and if m_ij=0 then sigma_ij>=4. Therefore the more useful integral consequence is

    2 <= m_ij+sigma_ij.

Summing over the binomial(D,2) pairs uses disjoint cross-anchor edges and disjoint slack occurrences, so

    D(D-1) <= m_DD+L.                                       (5)

The T one-parity actual g anchors form a clique, requiring binomial(T,2) further marked edges. Every D-T pair forces at least one edge from the T anchor to a D anchor: the T anchor is odd for at most one state of the D piece, and the other state cannot use a shared-mark contact. Its contact is confined to g, because the D piece has no other signature group. These DT edges are distinct for different pairs and disjoint from the preceding edge classes. Thus

    m_S >= m_DD+DT+binomial(T,2).                            (6)

## 4. A generic bound on normal pieces minus their slack

If |S|=2D+T>=5, the full group g has at least five vertices. The classification gives m_S<=|S|=2D+T. Combining (5)-(6),

    L >= D(D-1)-m_DD
      >= D(D-1)+DT+binomial(T,2)-(2D+T)
       = [N(N-3)+D(D-3)]/2.                                (7)

For every nonnegative integer D, D(D-3)>=-2. Therefore

    L >= N(N-3)/2-1.

If N>=5, this yields N-L<=1: at N=5 the right side is L>=4, and the bound strengthens as N increases. Equation (4) then gives X<=5.

If N=4 and D>=1, |S|>=5 and (7) gives L>=1. Therefore N-L<=3.

If N<=3, nonnegative local slack gives N-L<=3. The cases N=0,1 need no common marked group and follow directly from the attachment inequality.

The sole exception to the preceding reasoning is N=4,D=0. The four T anchors form a K4 in g. A connected P5-free marked group containing this K4 cannot have any additional vertex, by the classification. Thus the full group g is K4 and has cycle rank three. It is an old signature group and is already included in the anchor base.

With one anchor, w0<=2 and r0>=3, so w0-r0<=-1. With two anchors, the deficient-anchor construction adds an independent parallel-incidence cycle, while the full K4 still contributes rank three, so r0>=4 and w0-r0<=0. In this exceptional case the sharper form of (4) already gives

    X <= w0-r0+4+e-L <=5.                                   (8)

Outside that completed case, we have proved the useful uniform estimate

    N-L<=3.                                                  (9)

## 5. The resource argument also counts suitable anchor pieces

Sections 3-4 use only distinct actual anchors, the four g-confined contacts between each pair of D-type objects, the one forced edge for every D-T pair, the clique of T anchors, and the certified local sigma payments. The objects need not themselves be minimal pieces. We can therefore add suitable anchor representatives to this resource count.

If the resource count is enlarged, L denotes the sum of the needed local sigma payments from all participating pieces. These are still disjoint payments in the same aggregate inequality, so the first inequality of (4) remains valid with this enlarged L. Its N and e continue to count only the original normal and exceptional minimal pieces. Write N',D',T' for the enlarged resource counts.

The conclusion of Sections 3-4 is

    N'-L<=3,                                                 (10)

unless N'=4,D'=0 and the full group is K4. In every augmentation below this exception is either impossible or already covered by (8).

### 5.1 One double root of rank zero, with an exceptional minimal piece

Assume w0=2,r0=0,e=1 and N>0. Every group incident to the root has only one parity incidence there, and every such full group is a tree. The corrected half-cost proof supplies a root actual even mark c in the common normal group g, distinct from every normal g anchor and adjacent to every T anchor.

Here is the actual-terminal reason. A same-group normal double forces the root's g-even representative to have an actual even terminal in g; collision excludes either of that normal's anchors. A normal single forces an edge to its own g anchor. For a distinct-group normal double with signature groups g,h, the exceptional representative has no even terminal in g,h. The root cannot have the same local parity on both groups, because its opposite state would also have no even terminal in either and would fail to contact that exceptional representative. Thus its g-even state has no even terminal in h. Its contact with the normal g-even state must be the marked edge from its unique actual even g mark c to the normal anchor. This also proves that c is different from that anchor. If there are several normal types, these arguments apply to the same unique root g-even mark c.

Every same-group normal double also forces at least one edge from c to its two anchors. The mark c can be odd in at most one of its states, so the other state requires a marked-edge contact with the root's g-even representative. Such a double has no other signature group through which to escape.

Therefore c may be added as one T-type object. We have N'=N+1,D'=D,T'=T+1, and need no sigma payment from this new T-type object. The K4 exception in (10) is impossible because r0=0 makes g a tree. Hence

    N-L<=2.                                                  (11)

### 5.2 Two anchors with base rank at most two

Write R for the original double root and A for the deficient double anchor. Their only common marked group is g0: R has two parity incidences there, A has one. Let a0,a1 be R's distinct actual even g0 terminals. The low-rank anchor lemma from the half-cost proof gives, when r0<=2, that every normal piece meets R through g0 alone, and every normal actual g0 anchor is distinct from a0,a1. Thus we may choose the common normal group g to be g0.

The root can be added as one D-type object with anchors a0,a1. Every root/normal D-type contact is confined to g0, so the four-contact resource argument applies. Every root/normal T-type pair forces a g0 marked edge in exactly the same way as an original D-T pair. The root's two retained representatives have p=0, and the hue terminal-cover theorem pays the root's required sigma occurrences at both g0 parities. There is no overlap with the original normal pieces' payments.

We have N'=N+1,D'=D+1,T'=T. In particular D'>=1, so the exceptional case N'=4,D'=0 cannot occur. Equation (10) yields

    N-L<=2.                                                  (12)

### 5.3 Two anchors of rank one, with an exceptional minimal piece

Now suppose additionally r0=1,e=1. Let c be the unique actual even terminal in g0 of A's g0-even representative A+; A- has no even terminal in g0. The deficient-anchor argument already gives c distinct from a0,a1. The corrected half-cost proof gives two further facts, recalled explicitly below.

First, c is distinct from every normal g0 anchor. For a normal single or same-group double, equality would be a sole-even collision, since all its contacts with A are confined to g0. For a distinct-group normal double with signature groups g0,h, equality could escape the g0 collision only if A+ had an actual even terminal in h. Then A- would have no even terminal in g0 or h. The exceptional piece must have its two signature edges at g0,h, with its exceptional representative having no even terminal in either. Those two representatives could not contact, a contradiction.

Second, c is adjacent to every original T anchor. For a normal single this is forced by contact with A+. For a distinct-group normal double with signature groups g0,h, the exceptional representative has no even terminal in g0,h. Its contact with A-, which has no even g0 terminal, forces A- to have an actual even terminal in h. The parallel-incidence cycle at g0 uses the entire base rank one, so A has only one parity incidence at h. Thus A+ has no even terminal there. The normal g0-even state also has no even terminal in h, and their contact must be the marked edge between c and that normal anchor.

Each original D-type normal forces an edge from c to one of its two anchors, because c can be odd for at most one state. The same is true of the newly included D-type root R: its contact with A is confined to g0, and A+ is monochromatic and even there. These are precisely the new D-T edges required when c is added as a T-type object. The old T clique and the edges from c to all its members give the new T clique.

Thus we may include both R as a D-type object and A+ as a T-type object. The actual anchors are all distinct, and the needed sigma payments come from the normal pieces and R. Now

    N'=N+2, D'=D+1, T'=T+1.

Again D'>=1 excludes the K4 exception in (10). Consequently

    N-L<=1.                                                  (13)

## 6. Finish the root cases

The sharper attachment inequality throughout is

    X<=w0-r0+(N-L)+e.

The generic K4 case was already settled at X<=5 in (8). If N=0, this inequality gives X<=4 directly. All other cases are now covered by the following bounds:

| Anchor case | Bound on w0-r0 | Bound on N-L | Bound on e | Result |
| --- | ---: | ---: | ---: | ---: |
| Single root | 1 | 3 | 1 | X<=5 |
| Double root, r0>=1 | 1 | 3 | 1 | X<=5 |
| Double root, r0=0, e=0 | 2 | 3 | 0 | X<=5 |
| Double root, r0=0, e=1 | 2 | 2 by (11) | 1 | X<=5 |
| Two anchors, r0>=3 | 1 | 3 | 1 | X<=5 |
| Two anchors, r0=2 | 2 | 2 by (12) | 1 | X<=5 |
| Two anchors, r0=1, e=0 | 3 | 2 by (12) | 0 | X<=5 |
| Two anchors, r0=1, e=1 | 3 | 1 by (13) | 1 | X<=5 |

This proves (1). Combining the exact negative-defect inequality f>=rho+E_J+E_M with f=f_L+f_nonL proves (2).

## Scope

This is an all-order graph theorem for the selected L-bipartite sector under the stated hue hypothesis. It permits arbitrary marked cost and arbitrarily many included groups. It does not resolve connectors whose local L graph is nonbipartite, the unrestricted two-hue marked sector, or the original saturation formula. Its graph and classification proofs are analytic; the already published formal artifact checks different contact and arithmetic components and should not be described as a formalization of this new theorem.

## Companion and dependencies

[Hue terminal-cover slack](peripheral-hue-terminal-slack-agent36.md), [corrected half-cost anchor proof](peripheral-incidence-half-cost-agent36.md), [full root construction](peripheral-incidence-four-agent36.md), and [A39 peeling](peripheral-port-peeling-agent39.md). [OneHueResource36.lean](../sims/OneHueResource36.lean) encodes eleven contact-resource and scalar-transfer propositions; all eleven passed exact-pinned Lean 4.36.0-rc2 compilation, kernel replay and axiom audit in [run 49334935925](https://github.com/FlareZ123/sniper/actions/runs/49334935925). The graph-to-resource bridge is analytic.

## Stronger completed equality analysis

The [uniform-four supplement](peripheral-one-hue-four-agent36.md) now excludes every possible equality X=5 in the same one-hue setting, including exceptional single pieces and all anchor ranks. Thus the strongest bound is f_L+r_bad<=rho+min(E_in+3,4). The present proof remains the foundation for its P5 classification, integral resources and anchor construction.
