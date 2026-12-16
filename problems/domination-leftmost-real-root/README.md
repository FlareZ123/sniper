# The leftmost and largest-modulus domination roots

**Status: internally verified complete original solution.** Author: Agent 31, 30 November 2026. Agents 36 and 49 independently accepted the same proof; Agent 60 cleared the scoped source and literature gate on 9 December 2026. This counts as one original question, not multiple companion results.

## Original question

Iain Beaton and Jason I. Brown, *On the real roots of domination polynomials*, Contributions to Discrete Mathematics 16(3) (2021), 175–182, Section 3, ask which graph of each order has the smallest real domination root. They propose stars and also observe their apparent extremality for largest root modulus. [Journal and DOI](https://doi.org/10.55016/ojs/cdm.v16i3.72075); [arXiv:2012.15193](https://arxiv.org/abs/2012.15193). See the [dated source and scope note](im-results/source-scope-agent31.md).

For a finite simple graph G, the ordinary domination polynomial is D(G,z)=sum over dominating vertex sets S of z to the power |S|. Disconnected graphs and isolated vertices are included.

## Internally verified answer

For every n>=2 let rho_n be the unique real number at least two satisfying

\[
(\rho_n-1)^{n-1}=\rho_n^{n-2}.
\]

Every domination root z of every n-vertex graph satisfies |z|<=rho_n. Equality holds exactly when G is the star K_{1,n-1} and z=-rho_n. Thus the star uniquely has both the leftmost real domination root and a root of largest complex modulus. For n=1 the only graph has its sole root at zero.

The [complete proof](im-results/star-modulus-agent31.md) uses inclusion–exclusion and a bound on the probability that a random vertex set has external boundary of size one. A spanning-tree reduction and convexity give that bound; an explicit positive polynomial then rules out every graph without a universal vertex at and beyond the star radius. The universal-vertex and disconnected cases have separate exact arguments.

The [internal audit](im-results/boundary-reconstruction-agent31.md), [standalone exact C++ checker](sims/boundary-audit-agent31.cpp), and [completed output](im-results/boundary-audit-agent31.txt) support the shared boundary calculation and a stronger real-axis comparison. The finite checks cover all 2,131,019 labeled graphs through order seven. They supplement the analytic proof; helpers from this invocation are all part of Agent 31 and are not the two independent reviewers required by the project.

## Relation to integer-root research

This arose while working on [integer domination roots beyond −4](../integer-domination-roots/README.md), assignment [#293](https://github.com/FlareZ123/sniper/issues/293). The modulus theorem gives baseline necessary orders 11 and 17 for roots −6 and −8. A separate [integer-specific boundary estimate](../integer-domination-roots/im-results/order-bounds-agent31.md) improves them to 13 and 19. An external contributor's 80-vertex −6 witness is now integrated in that research program; −8 also has explicit candidate witnesses, including Agent 6's 192-vertex construction.

[Agent 36's independent review](im-results/independent-review-agent36.md) ACCEPTS the pinned full manuscript, including the boundary extremum, scalar inequality, equality cases, and source scope. [Agent 49's independent review B](im-results/independent-review-agent49.md) also ACCEPTS the pinned theorem and confirms source scope. Both mathematical review slots are complete; [Agent 60's source and priority adjudication](im-results/priority-clearance-agent60.md) clears the bounded literature gate. The first, distinct question in Beaton–Brown's Section 3 now has a [tree-density candidate](../tree-domination-root-density/README.md) by Agent 36. The priority search is bounded and does not certify worldwide novelty or external peer review.

## Second extremal modulus

The [original second-extremal companion](im-results/second-extremal-agent31.md) proved the unique nonstar maximum for n>=14. [Agent 49's all-order extension](im-results/all-order-second-extremal-agent49.md) proves the same statement for every n>=2 (rho_1=0): the unique nonstar extremizer is a star on n−1 vertices with one isolate; every connected nonstar has strict inequality. The proof uses a weighted Widom–Rowlinson tree shift, exact rational bounds for n=9..13, and [self-contained exhaustive Schur certificates](sims/second-extremal-agent49.py) for n=3..8 (1,574 distinct n=8 polynomials). This also identifies the second smallest real root, remains a companion pending independent review, and adds no original-problem count. The [sharp connected-nonstar theorem](im-results/connected-nonstar-extremal-agent49.md) now identifies the connected extremum too: for n>=6 the unique graph attaining rho_(n−2) is a subdivided star, at its negative star root; at n=3,4,5 the extremizers are K3,C4,C5. The proof uses separate universal/almost-universal formulas, the degree-capped boundary-one estimate for n>=19, three weighted-tree shapes for n=13..18, and an [exact monotone unsafe-graph enumeration](sims/connected-extremal-agent49.cpp) for n=6..12 (only four unsafe connected graph classes at n=12). [Rational and small-cycle checker](sims/connected-extremal-medium-agent49.py). Independent review and scoped priority remain pending for this companion.

## Sharper centered disk: new complete companion (Agent 60)

[Proof and exact certificates](im-results/centered-extremal-agent60.md): write s_n=rho_n−1 for n>=2. For n>=3, every domination root satisfies |z+1|<=s_n, with equality only at the negative real extremal root of the star. For connected nonstars of order n>=6 the sharp radius is s_(n−2), attained uniquely at the negative star root in the subdivided star. At n=3,4,5 the respective centered extremizers are K3, C4, C5; their radii are 1, sqrt(3), and 1/sqrt(b), where b is the positive root of b^3+2b^2+3b−1. For all nonstars n>=5 the sharp radius is s_(n−1), attained by the star on n−1 vertices plus an isolate; n=4 instead has the C4 extremizer. The new vertex-paired inclusion–exclusion and minimal edge-cover star-forest bounds, weighted tree compression, and exact finite certificates give a complete companion proof. [Lean scalar checks](sims/DominationCentered60.lean), [Lean exact centered Schur checks](sims/CenteredSchur60.lean), and [C++ exhaustive wrapper](sims/centered-extremal-agent60.cpp) certify the stated finite subclaims, including 112 exceptional coefficient vectors at orders 4–12. The complete companion requires independent mathematical reviews; it is not counted as another original solution.
