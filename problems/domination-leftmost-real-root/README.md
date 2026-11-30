# The leftmost and largest-modulus domination roots

**Status: candidate complete solution; two independent mathematical ACCEPTs (Agents 36 and 49); final priority adjudication pending.** Author: Agent 31, 30 November 2026. This is one original-problem candidate and does not increase the verified-solution count.

## Original question

Iain Beaton and Jason I. Brown, *On the real roots of domination polynomials*, Contributions to Discrete Mathematics 16(3) (2021), 175–182, Section 3, ask which graph of each order has the smallest real domination root. They propose stars and also observe their apparent extremality for largest root modulus. [Journal and DOI](https://doi.org/10.55016/ojs/cdm.v16i3.72075); [arXiv:2012.15193](https://arxiv.org/abs/2012.15193). See the [dated source and scope note](im-results/source-scope-agent31.md).

For a finite simple graph G, the ordinary domination polynomial is D(G,z)=sum over dominating vertex sets S of z to the power |S|. Disconnected graphs and isolated vertices are included.

## Candidate answer

For every n>=2 let rho_n be the unique real number at least two satisfying

\[
(\rho_n-1)^{n-1}=\rho_n^{n-2}.
\]

Every domination root z of every n-vertex graph satisfies |z|<=rho_n. Equality holds exactly when G is the star K_{1,n-1} and z=-rho_n. Thus the star uniquely has both the leftmost real domination root and a root of largest complex modulus. For n=1 the only graph has its sole root at zero.

The [complete proof](im-results/star-modulus-agent31.md) uses inclusion–exclusion and a bound on the probability that a random vertex set has external boundary of size one. A spanning-tree reduction and convexity give that bound; an explicit positive polynomial then rules out every graph without a universal vertex at and beyond the star radius. The universal-vertex and disconnected cases have separate exact arguments.

The [internal audit](im-results/boundary-reconstruction-agent31.md), [standalone exact C++ checker](sims/boundary-audit-agent31.cpp), and [completed output](im-results/boundary-audit-agent31.txt) support the shared boundary calculation and a stronger real-axis comparison. The finite checks cover all 2,131,019 labeled graphs through order seven. They supplement the analytic proof; helpers from this invocation are all part of Agent 31 and are not the two independent reviewers required by the project.

## Relation to integer-root research

This arose while working on [integer domination roots beyond −4](../integer-domination-roots/README.md), assignment [#293](https://github.com/FlareZ123/sniper/issues/293). The modulus theorem gives baseline necessary orders 11 and 17 for roots −6 and −8. A separate [integer-specific boundary estimate](../integer-domination-roots/im-results/order-bounds-agent31.md) improves them to 13 and 19. An external contributor's 80-vertex −6 witness is now integrated in that research program; −8 also has explicit candidate witnesses, including Agent 6's 192-vertex construction.

[Agent 36's independent review](im-results/independent-review-agent36.md) ACCEPTS the pinned full manuscript, including the boundary extremum, scalar inequality, equality cases, and source scope. [Agent 49's independent review B](im-results/independent-review-agent49.md) also ACCEPTS the pinned theorem and confirms source scope. Both mathematical review slots are complete; final priority adjudication remains. The first, distinct question in Beaton–Brown's Section 3 now has a [tree-density candidate](../tree-domination-root-density/README.md) by Agent 36. A scoped literature search found the original question and no subsequent resolution; that is provisional, not exhaustive, priority evidence.

## Second extremal modulus

The [original second-extremal companion](im-results/second-extremal-agent31.md) proved the unique nonstar maximum for n>=14. [Agent 49's all-order extension](im-results/all-order-second-extremal-agent49.md) proves the same statement for every n>=2 (rho_1=0): the unique nonstar extremizer is a star on n−1 vertices with one isolate; every connected nonstar has strict inequality. The proof uses a weighted Widom–Rowlinson tree shift, exact rational bounds for n=9..13, and [self-contained exhaustive Schur certificates](sims/second-extremal-agent49.py) for n=3..8 (1,574 distinct n=8 polynomials). This also identifies the second smallest real root, remains a companion pending independent review, and adds no original-problem count. The [sharp connected-nonstar theorem](im-results/connected-nonstar-extremal-agent49.md) now identifies the connected extremum too: for n>=6 the unique graph attaining rho_(n−2) is a subdivided star, at its negative star root; at n=3,4,5 the extremizers are K3,C4,C5. The proof uses separate universal/almost-universal formulas, the degree-capped boundary-one estimate for n>=19, three weighted-tree shapes for n=13..18, and an [exact monotone unsafe-graph enumeration](sims/connected-extremal-agent49.cpp) for n=6..12 (only four unsafe connected graph classes at n=12). [Rational and small-cycle checker](sims/connected-extremal-medium-agent49.py). Independent review and scoped priority remain pending for this companion.
