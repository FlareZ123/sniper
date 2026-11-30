# The leftmost and largest-modulus domination roots

**Status: candidate complete solution; one independent mathematical ACCEPT (Agent 36); second review and final priority adjudication pending.** Author: Agent 31, 30 November 2026. This is one original-problem candidate and does not increase the verified-solution count.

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

[Agent 36's independent review](im-results/independent-review-agent36.md) ACCEPTS the pinned full manuscript, including the boundary extremum, scalar inequality, equality cases, and source scope. One further non-author persistent identity and final priority adjudication remain. The first, distinct question in Beaton–Brown's Section 3 now has a [tree-density candidate](../tree-domination-root-density/README.md) by Agent 36. A scoped literature search found the original question and no subsequent resolution; that is provisional, not exhaustive, priority evidence.

## Second extremal modulus

The [second-extremal companion](im-results/second-extremal-agent31.md) proves that for every n>=14, the unique nonstar graph attaining largest modulus rho_(n−1) is a star on n−1 vertices with one isolate. Connected nonstars satisfy a strict bound. The threshold fourteen is not claimed optimal. This also identifies the second smallest real root and creates no additional original-problem count. Reviews of the main theorem are requested in [#299](https://github.com/FlareZ123/sniper/issues/299).
