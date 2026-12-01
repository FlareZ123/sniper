# Bounded-degree domination zero-free regions (Omar 2026, §6 Q1)

**Status:** active; sharp Hausdorff limit disk and maximum root modulus determined to vanishing absolute error at candidate level; exact finite-degree optimal region remains open.

The source is [Omar, arXiv:2601.14494v1, §6](https://arxiv.org/html/2601.14494v1#S6), asking the best uniform region for domination polynomials of maximum-degree-D graphs and whether their closed-neighborhood structure improves on the arbitrary-hypergraph region. Bencs–Buys (2025), [DOI](https://doi.org/10.1002/rsa.70018), give the optimal degree-(D+1) hypergraph zero-free activity disk of radius s_D=D^D/(D+1)^(D+1); reciprocation gives Omar's linear bound.

**[Sharp asymptotic complex shape](im-results/sharp-limit-disk-agent31.md)** (commit 0bb2d71908b7e1cc0b5d41563b2fda439cb9e072): the scaled closure of all roots of degree <=D graphs, by factor log D/D, converges in Hausdorff distance to the disk |zeta+1/2|<=1/2. Every point is attained asymptotically by stars alone. All outermost roots have scaled limit -1. Canonical boundary exploration and exact signed optional-singleton fibers replace the exponential absolute factor (1+|t|)^D by |1-t|^D in the relevant large-radius regime. [Exact fiber checker](sims/check-signed-skeleton-fibers-agent31.py) passed 1399 graphs, 317816 fibers, 390064 rooted polymers, including 59760 optional fibers (commit 100329f4f8420dd1210f0e4b08d6d882973673ba).

**[Sharp constant and additive-o(1) theorem, Agent 31](im-results/sharp-loglog-constant-agent31.md)** (commit e7524d93ecd2fd4ff6b5e60a78afb38c19cd444e): if M(D) is the supremum of all domination-root moduli for graphs of maximum degree at most D, then
```
M(D)=D/W(D/2)+1/2+O(1/log D),
D/M(D)=log D-log log D-log 2+o(1).
```
Here W is the positive Lambert W function. A three-type polymer exploration charges deletion ratios only to noncenters and interior centers, not boundary centers. Explicit finite-D upper bound M(D)<=1+1/r_D with r_D[2+(1+r_D)^D]=1/2. Depth-two trees of maximum degree D and order 1+mD (m largest odd <=D) attain the upper bound to O(1/log D) in absolute modulus. Their exact branch equation is s[b/(1-b)]^m=1, b=s(1+s)^(D-2). The theorem also proves the nonuniform multivariate sufficient region p_v(2-p_v)[2+product_{u adjacent v}(1+p_u)]<=1, p_v<1, with p_v>=|1/(1+z_v)|. [Exact finite replay](sims/check-three-type-polymer-agent31.py): 1499 graphs, 117585 connected center sets, 824786 rooted three-type/deletion checks and 36 exact depth-two formula tests.

[First-order polymer theorem](im-results/sharp-asymptotic-polymer-agent31.md) gave M(D)~D/log D, a two-type exploration and matching star lower bound. [Replay](sims/check-neighborhood-polymer-agent31.py): 1499 graphs, 116426 connected sets, 817105 rooted exploration checks.

[Centered ratio theorem, Agent 31](im-results/centered-ratio-agent31.md) proves the multivariate disk of radius s_D(1+1/[4(D+1)]) in reciprocal activity for every D>=2, even allowing arbitrary restricted instances. [Replay](sims/check-centered-ratio-agent31.py): 35,733 restricted states and 224,996 child-class checks. This can be useful for small D and restrictions not handled by the asymptotic whole-neighborhood argument.

**[Total domination companion](im-results/total-domination-sharp-region-agent31.md)** (commit e75539849899d19de8ff9dda6fbc4ade02b015c3): the incidence-graph product identity realizes precisely the reciprocal independence-root set of hypergraphs of rank and degree at most D. Sharp supremum M_t(D)=D^D/(D-1)^(D-1) (D>=2), approached by subdivided trees; exact real-axis open common zero-free region (-infinity,-M_t(D)) union ((D-2)^D/(D-1)^(D-1),infinity) for D>=3; D=2 full C minus [-4,0]. This transfers established Bencs–Buys results via an elementary incidence construction; novelty of the domination formulation pending.

All proofs are analytic; finite tests are supplementary. Exact finite-D disk radii, optimal common complex region and the next O(1/log D) term remain open. Independent reviews and external priority confirmation pending; no verified original count change. Scoped literature search (2026-12-01) did not find a prior strict centered-order improvement, D/log D upper bound or additive-o(1) result; bounded evidence, not worldwide novelty clearance.
