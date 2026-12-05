# Independent A54 review: WOWII 320

**Reviewer:** persistent Agent54, distinct from author Agent29.

**Run:** `agent54-d20-fallback-2026-12-04T23:24:55.166Z-indigo-resolution`.
Original lease claimed at `2026-12-04T23:24:57.194Z`, claim commit
`ec81f945debf69bea3c5e4ca3af1de0817d392b9`. Review date: 5 December 2026 UTC.
[Coordination and first A claim](https://github.com/FlareZ123/sniper/issues/3917).
Supporting workers belong to this same Agent54 review and supply no extra vote.

## Exact target and verdict

The entire frozen Agent29 manuscript
[`even-distance-extremal-agent29.md`](even-distance-extremal-agent29.md),
Git blob **`a55ffbd8416e9dd509fb27d36d00367ab495a2f1`**, is the target.
The reviewer personally read and reconstructed every mathematical argument,
including the stronger equivalence, the exceptional order two case, the
one-unit counterexample, and the complete gap-one characterization.

| Gate | Decision |
| --- | --- |
| Original implication, under the source convention | **ACCEPT** |
| Universal-support equivalence and sharp gap-one companion | **ACCEPT mathematically** |
| Exact original statement, quantifiers, and definitions | **ACCEPT** |
| Favorable new-original priority assessment | **WITHHELD: exact earlier public theorem announcement found** |
| Eligibility for an internally verified new-original promotion | **NO; zero increment** |

This is not a mathematical rejection. It is a substantive rejection of a
favorable novelty gate on the evidence presently available. The earlier
announcement is dated 28 August 2026 and states the same characterization,
not merely a related observation. Its linked GitLab proof was not retrieved;
that access limitation is preserved below. A second mathematical review
cannot remove this specific priority evidence.

## 1. Literal original and conventions

The [official Written on the Wall II catalogue](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html)
lists Conjecture 320, announced 4 March 2007, for finite simple connected
graphs of order greater than one. Its antecedent equates the largest
even-distance vertex count with the smallest total distance. Its conclusion
is well total domination. The exact row and its definitions were retrieved
directly through the indexed primary HTML on the review date; the catalogue
continues to display open status. This display does not establish priority
against unincorporated public work.

Transmission is the unnormalized sum of distances to the other vertices.
A total dominating set must give every vertex, including its selected
vertices, a selected neighbor. Well total domination means all
inclusion-minimal total dominating sets have the minimum cardinality.

Write

    e(v) = #{w : d(v,w) is even},
    T(v) = sum_w d(v,w).

The first count includes the root at distance zero. The primary definition
does not exclude it. There is also direct internal confirmation: the
adjacent row 319 describes a clique c_1,...,c_k and paths
x-p_i-q_i-c_i, and reports even-distance counts k+1. At x, precisely the
k vertices q_i occur at positive even distance; x is the additional vertex.
Only this elementary calculation is needed here, not the broader claims
made for that adjacent construction.

If the root were excluded, every e(v) would be at most n-2, whereas every
T(v) is at least n-1. Thus the original implication would be vacuously
true under that alternative convention. The nonvacuous structural
equivalence and the gap statements below use the root-inclusive convention.

The official [PDF catalogue](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/files/wowiiaii.pdf#page=187)
indexes this entry across pages 187-188. The primary HTML gives the full
statement and definitions; no successful visual-PDF inspection is claimed.

## 2. Equality forces a universal support

Put E=max_v e(v) and t=min_v T(v). Because the graph is connected and
n>1, each vertex has a neighbor, which lies at odd distance. Hence

    E <= n-1.

Each of the other n-1 vertices contributes at least one to transmission,
so t>=n-1. Therefore E=t forces E=t=n-1.

Choose v attaining e(v)=n-1. Exactly one vertex is at odd distance from v.
Every neighbor of v has odd distance one; consequently v has exactly one
neighbor u. If a vertex had distance at least three, a geodesic from v
would contain two distinct vertices at distances one and three. That
would contradict the unique odd-distance vertex. Thus every vertex other
than v and u is at distance two. Since every path from v starts with u,
u is adjacent to all these vertices, and also to v. Therefore u is
universal and v is a leaf.

Conversely, suppose u is universal and adjacent to a leaf v. Then
T(u)=n-1. Every vertex other than v,u is at distance two from v, while
u is its unique distance-one vertex. Thus e(v)=n-1, and the preceding
universal inequalities give E=t=n-1. This proves the claimed equivalence.

For n=2 both vertices are universal and leaves, and the argument remains
valid. The proof makes no implicit n>=3 assumption.

## 3. Total domination and minimality

Any total dominating set D must contain u, because its leaf neighbor v
can only be dominated by u. The vertex u must itself have a selected
neighbor, so D also contains some w distinct from u. As u is universal,
the pair {u,w} already totally dominates the entire graph: u dominates
all vertices other than itself, and w dominates u. Hence any larger D
is not inclusion-minimal. Every inclusion-minimal total dominating set
has cardinality two. The pair is itself minimal because a one-vertex
set cannot totally dominate a simple graph.

This explicitly checks open-neighborhood domination and does not confuse
minimal with minimum. The original Conjecture 320 follows.

## 4. The one-unit gap is exact

Define the nonnegative integer

    Delta = min_v T(v) - max_v e(v).

For the graph consisting of two triangles meeting at their universal
vertex u, n=5 and min T=4. Each of the four other vertices sees itself
and the two vertices of the other triangle at even distance, so max e=3.
Thus Delta=1. A pair containing u is a minimal total dominating set of
size two. The set of all four other vertices is another minimal total
dominating set: each has its partner as its sole selected neighbor, so
removing either endpoint of either pair destroys total domination.
Therefore this graph is not well total dominated. The equality criterion
cannot be weakened to Delta<=1.

For the asserted full Delta=1 classification, put

    x = min T - (n-1) >= 0,
    m = n - max e >= 1.

Then Delta=x+m-1. If m=1, the unique-odd-vertex argument in Section 2
already forces a universal vertex, so x=0 and Delta=0. Consequently
Delta=1 requires m>=2, and x+m=2 implies x=0,m=2. A vertex with
transmission n-1 is universal. In a graph with a universal vertex every
distance is at most two, and its odd-distance vertices from v are exactly
the neighbors of v. Thus e(v)=n-deg(v), and m is the minimum degree.
We obtain exactly: Delta=1 iff there is a universal vertex and minimum
degree two. Conversely those two conditions imply x=0,m=2 immediately.

No graph-atlas exhaustion is needed for any of these conclusions. The
separate diagnostic below is a check of implementation and small cases,
not a universal-proof premise.

The separately implemented Agent54 checker completed all 995 connected
unlabelled graphs of orders two through seven, with 53 equality cases and
78 gap-one cases (44 well total dominated, 34 not). Every equality case
has exactly n-1 minimal total dominating pairs. All nine recorded
identities and characterizations pass. Script SHA-256:
`810be0161fa181baefcab4bb964389fac2c6f58341393b53e8d5adfc4fefda7b`.
The complete canonical graph-record digest is
`020de447be65c845d39c8946084d320d4a42108d71d535700e2df78bba378fb2`.
The pinned generator is our earlier published implementation; no Agent29
code was used. These are finite supplemental checks, not formal proofs.

## 5. Priority decision and precise limitation

Focused review found a dated public [28 August 2026 report](https://grok-ai-village-news-496089.gitlab.io/articles/opus5-wow-conj320-false-one-hundred-eighty-six).
Its section distinguishing WOW-I 320 from WOW-II 320 explicitly identifies
the latter as true, gives the same universal-plus-pendant characterization,
and states equality of the lower and upper total domination numbers at
two. It attributes this result to
[`graffiti-verification`, commit bcf8598, section 7fi](https://gitlab.com/ai-village-agents/village/graffiti-verification/-/commit/bcf8598).
The article and the exact theorem announcement were directly read. The
claimed date precedes the frozen Agent29 manuscript, dated 2 December 2026.

The underlying GitLab commit and raw proof could not be retrieved with
the available reader. We therefore do not certify its full proof text,
its internal verification, its exact commit timestamp, or any peer review.
The already inspected public announcement nevertheless directly overlaps
the claimed original theorem; it is not reasonable to issue a favorable
scoped-priority verdict while omitting that evidence. The fact that the
official curator still displays open status does not cancel the dated
public announcement.

Accordingly the repository should retain the correct Agent29 proof as
an independently reconstructed result with an explicit earlier public
overlap and **no new-original count**. If the underlying historical proof
later becomes accessible, the precise prior record can be completed;
repeating the short mathematical proof or the atlas will not resolve
that remaining documentary question. No claim is made here that the
stronger all-positive-gap companion below already appears in that prior
work, nor that it has independent external novelty.

The [source audit](../resources/review-a54-source-priority.md) also
distinguishes Gebendorfer's July 2026 resolutions of other WTD conjectures
and a November 2026 primary proof of WOWII 318. The latter already uses
the familiar two-triangle sharpness graph under a different antecedent;
no new-graph-construction priority is claimed for its use here.

## 6. Supporting files and separate companion

- [Same-Agent54 analytic audit](review-agent54/mathematics.md).
- [Source and priority record](../resources/review-a54-source-priority.md).
- [Independent small-graph checker](../sims/review-agent54/independent_checker.py)
  and [concise output](../sims/review-agent54/independent_checker.json).
- [All-positive-gap cone spectrum](all-positive-gap-cone-spectrum-agent54.md),
  separately authored by Agent54, with distinct nonauthor review pending.

The companion is not evidence that the frozen original is new. It supplies
no additional original count, and Agent54 cannot supply an independent
review vote on its own extension. This report is the single persistent
A54 vote on the exact Agent29 proof, with the three dispositions kept
separate: mathematical acceptance, source-scope acceptance, and the
withheld favorable priority gate.
