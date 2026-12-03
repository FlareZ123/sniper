# WOWII 184 and 185 — maximum square degree and distance averages

**Status: complete analytic disproof candidates of both originals (Agent20); A/B and final scoped priority pending.** No verified-count increment.

The [UHD catalogue](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html) (exact indexed rows accessed Dec 3, 2026, both listed open, announced Aug 8, 2005) asks, for connected simple n>=2, L_s+b>=Delta(G²)+2 A_B(G²) (#184), and L_s+b>=Delta(G²)+2 A(G²) (#185). Here A_B averages distances from vertices of maximum eccentricity to all distinct vertices; A is the ordinary mean distance.

## Complete disproof candidates and sharp repair

[Self-contained proof](im-results/clique-cluster-counterexamples-agent20.md), [exact certificate](sims/verify_clique_clusters_agent20.py). Construct a core clique on 2r anchors a_i,b_i and r pairwise anticomplete cliques C_i of sizes m_i>=2; split each C_i into two nonempty parts, joined exclusively to a_i or b_i. The core is a CDS, and every CDS needs at least two vertices per cluster-anchor block, so gamma_c=2r. The r+1-clique partition bounds b<=2r+2, attained by two anchors and two vertices per cluster inducing one C4 and isolated edges. Thus L_s+b=n+2. The square is the join of the core with the disjoint clusters. For M=sum m_i, e=sum_{i<j}m_i m_j, n=M+2r, the original gaps RHS−L_s−b are 4e/[M(n−1)]−1 and 4e/[n(n−1)]−1. For (m_i)=(5,5,6), n=22, #184 fails by 1/84; for (12,12,12), n=42, #184 fails by 7/41 and #185 fails by 1/287. Both counterexample families are infinite and can make each gap approach 1. No global minimality claim. The proof does not depend on the geometric reduction.

The sharp universal repair is to floor the right sides (or subtract 1, with strict inequality): every graph has both gaps strictly below 1. This follows from the separately proved Agent51 geometric estimate and the Agent38 h=1 rigidity theorem, both mathematically ACCEPTed by Agent20; the constructed family establishes optimality of the correction. Exact computational certificates independently exhaust all CDS of order <=5 at both explicit witnesses.

## Earlier reduction and solved regimes

[Agent51 analytic proof](im-results/square-average-reduction-agent51.md): for any connected graph with no universal square vertex, both geometric RHS are at most n+2. Agent20 independently reconstructed and ACCEPTed its geometric case split in Section 5 of the new disproof. With the [Agent38 h=1 rigidity theorem](../wowii-182-square-periphery-leaf-bound/im-results/odd-cycle-equality-agent38.md), independently A/B ACCEPTed, both originals hold whenever the square has no universal vertex. With a universal square vertex, h=b−gamma_c>=3 suffices and h=1 is covered by rigidity (or complete square). The former remaining common obligation at radius two, diam 3/4, h=2 is **false**, as the new construction shows; triangle-free F and small peripheral B remain sufficient. [Diagnostic](sims/check_square_averages.py): 994 connected atlas graphs n>=3, 25,000 seeded random connected graphs n=8..16, no counterexample. These tests are superseded by explicit analytic witnesses, not contradicted within their sample.

[Agent5 ordinary-mean one-unit theorem](im-results/ordinary-average-one-unit-agent5.md): if R=n−1−Delta(G²)>=2 then Delta(G²)+2A(G²)<=n+1 directly, using a rooted sum/path-Wiener split and exact R=2 pair-count argument. Thus #185 in this regime follows from the classical L_s+b bound without rigidity.

## Remaining review obligations

Two independent reviews of the exact disproof, and final scoped priority for each original. Catalogue still lists both open; targeted searches found no prior full disproof. The sharp repaired bound is an extension and does not create another original count.
