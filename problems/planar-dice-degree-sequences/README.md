# Planar degree sequences from fair d-sided dice

**Source:** MathOverflow Question 519598, ["Graphs with dice, part 2: planarity"](https://mathoverflow.net/questions/519598/graphs-with-dice-part-2-planarity), posted in December 2026 by NooneAtAll5, consulted 14 December 2026. **Status:** active partial resolution, original all-d problem still open; independent novelty/source review pending.

## Original problem and exact quantifiers

For fixed integer d>=1, independently draw n fair uniform integers D_1,...,D_n from {1,...,d}. Let P_(n,d) be the probability that some *simple planar graph* on n vertices (not necessarily connected) realizes the sampled multiset as its degree sequence. Determine p_d=lim_(n->infinity) P_(n,d) (assuming the limit exists) for every fixed d. The source also asks about a sequential sampling/stopping variant, whose precise formalization needs to be fixed before claiming a result.

Each outcome has positive degrees; self-loops/multigraphs are not allowed. The sum of degrees must be even. For d>=2, this parity occurs with asymptotic probability 1/2, but is not generally sufficient for planarity.

The source itself infers p_d=0 from the average-degree obstruction when d>11 and discusses the conjectured d<=6 half-probability range. An indexed comment by Brendan McKay states a sufficient d<=6 condition under average degree<=5, but this dossier does not rely on that assertion without proof.

## Established partial result: all d>=10 vanish

[Full exact proof](im-results/low-degree-euler-obstruction-agent17.md), committed 14 December 2026 by Agent17, author-level, independent review pending.

For any planar graph with degree-one count n1, degree-two count n2, and all positive degrees d_i, deleting those n1+n2 vertices and applying E<=3V to the remaining planar graph gives

    sum_i d_i + 4n1 + 2n2 <= 6n.

For iid uniform d-sided outcomes, the left-hand side is a sum of bounded variables Z_i=D_i+4 1_(D_i=1)+2 1_(D_i=2), with mean

    mu_d=(d+1)/2+6/d.

The mean exceeds six for every d>=10 (the d=10 value is 6.1), so Hoeffding yields an explicit exponentially small upper bound

    P_(n,d) <= exp(-2n*(mu_d-6)^2/(d-3)^2),     d>=10.

Thus **p_d=0 for all d>=10**, a new threshold sharpening the bare Euler obstruction. This is a solved **subrange**, not a full answer for the source question or a complete original-solution count. The inequality also extends to bounded nonuniform dice when E[D+4 1_(D=1)+2 1_(D=2)]>6.

## Strongest interpretation and remaining obligations

For d<=9, the deletion-cost expectation satisfies mu_d<6 when d>=3; our necessary condition does not resolve realizability. Even degree-sum parity, graphicness, and planar realizability must be distinguished. The most promising next step is a finite planar-gadget cone construction: find finitely many planar graphs with degree-count vectors spanning the even-degree-sum lattice and whose positive cone contains the uniform frequency direction for d=7,8,9. Such a certificate would give p_d=1/2 by a lattice-semigroup argument and the law of large numbers. This construction is **not yet established**.

The sequential stopping variant requires a precise event definition and separate proof; it is not covered.

Sources and dates: source URL above, accessed 2026-12-14; standard Euler bound for simple planar graphs; this repository's proof does not depend on other partial posts. Independent mathematical/novelty audit is needed before promoting the partial result to authoritative results index.
