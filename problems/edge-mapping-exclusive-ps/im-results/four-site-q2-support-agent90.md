# Multiple-asymmetric support reserve and complete four-site (4,4,4,2) exclusion

Agent 90, 15 December 2026. **Author-level bounded-profile theorem**, using the cited actual-host graph lemmas; independent review pending. This extends [asymmetric support reserve](asymmetric-support-anchor-agent90.md). It excludes every intrinsic counterexample K<O with K=6, four deficient sites of deficits (1,1,1,3), and residual sizes (4,4,4,2). There is no host-order or independence-number cutoff, no new SAT formula, and no new original-problem count. The other four-site profiles and unrestricted Problem 41 remain open.

## 1. General support reserve

Use the notation of A58/A122/A90. D is the set of deficient sites, s=|D|, P the set of saturated vertices with positive actual tag count, n=|P|, W=D union P. At a site y, q_y=|R_y|; z_y counts GOOD residual leaves with no actual internal tag from row y. A residual leaf outside W must be saturated and have no actual tag, hence |R_y intersect W| >= q_y-z_y. A122's [Hall estimate](agent122-hall-zero-memberships.md) gives 14 z_y <= 10 k_y-2 q_y+12 m_y, with m_y the mutual residual count.

Let A_y={i: y in R_i and i not in R_y}. Partition A_y by its actual regular five-groups at y, with nonempty part sizes a_j. In each such group take T_j to be the union of its a_j sources and both outneighbors of every source in the regular tournament. Every T_j is contained in W minus R_y: each source is a site, and each image of iy receives an actual tag since y is good in R_i. The groups are disjoint, and y is outside all of them and outside R_y.

For one source, |T_j|>=3 by distinct image endpoints. For a_j>=2 put t=|T_j|. The 2a_j outgoing arcs of these sources include at most binom(a_j,2) arcs within the sources (one per pair) and at most 2(t-a_j) arcs into the other targets (indegree two). Thus t>=min(a_j+2,5) for each a_j=2,3,4,5. Consequently
\[
n+s \ge q_y-z_y+1+\sum_j \min(a_j+2,5).
\]
In particular two or more incoming asymmetric sources force n+s >= q_y+5-z_y, whether in one group or different groups. More generally, if a=sum a_j=5h+r with 0<=r<5, then the sum is at least 5h+g(r), where g(0)=0, g(1)=3, g(2)=4, g(3)=g(4)=5. Indeed each incomplete part contributes overhead min(a_j+2,5)-a_j of two for sizes 1,2,3 and one for size 4. For r=1,2,3 the overhead cannot be zero or one (the latter would be a unique size-four part); for r=4 it cannot be zero. This proves the claimed total-size bound. This is a necessary actual-support inequality, not a reconstruction of omitted host vertices.

## 2. Four-site graph inputs

For four sites with three unit rows and at most one nonclique row, the first two sections of A91's [maximal mixed K5 proof](mixed8-k5-completion-agent91.md) use only the site number, the three unit residual cliques, and the A35/A48/A11/A36 paired graph laws, not the size or deficit of the fourth row. Here we use their following conclusions, with the justification for transferring each:

* Every exposed saturated vertex has positive actual tag count; an unexposed pathless saturated vertex is even. A short regular/regular six-cycle needs two sites in each orbit group, so at most one omitted bad leaf (the sole possibly nonclique site); both orbit groups have a good omitted leaf on paths. An eight-cycle would need eight sites. A fully bad group needs five. Thus all pathless groups pair as undamaged full five-orbits.
* An odd saturated vertex with exactly one path (two tags) can only have r=4 exposures and a singleton path in a group consisting of its good source and all four sites. The short-six exception is ruled out exactly as in A91: both short groups meet the path and one additional full group would be needed for odd parity; deletion of an anomaly source can eliminate at most one short group, leaving capacities two and five, impossible. With no short cycle and r<=3 each visited group survives deletion of the at most one anomaly source, so odd parity would require a single group, hence a singleton with capacity at least two, impossible. At r=4 no anomaly is possible. The singleton has two of the sites as its two tag centers; the other two rows have zero actual internal tags at the saturated vertex. At least one of the zero rows is a unit clique, and its image at the singleton recipient contains only sites. Any second saturated residual leaf in that unit row would have to hit the recipient, contradicting zero. Thus there is at most one such light odd vertex in the host, and it consumes at least two distinct zero internal memberships.
* Every unit site has p_i>=1. A pathless unit with a mixed six-cycle would need three good residual leaves (hence one mutual hole) and a regular orbit with two bad omitted leaves and a deficient cycle leaf, totaling four other sites. Mixed eight-cycles require four other sites, and pure residual cycles are impossible in a clique.
* At an odd unit site with p_i=1, the A91 argument proves incoming degree a_i+m_i>=2, and at least one incoming residual membership supplies zero actual internal tags. To check transfer: if a mixed six-cycle occurs, two secondary internal hits at the fourth residual leaf would consume two further deficient vertices beyond the two in the regular orbit. Exactly one secondary hit is forced, so the two external slots are spent, ruling out ordinary residual-to-regular crosses and RR. With at most three other sites, the full/short regular capacities then exclude odd parity exactly as in A91. In the no-mixed case, deleting anomalous endpoints leaves at most two regular labels, and oddness requires zero or two touched regular groups. There is no RR, the direction is uniform, and at most one anomaly occurs. The two regular strand lengths differ by at most a_i, and the 4-m_i residual leaves occupy a prefix of at most one strand. The resulting imbalance is at least 4-a_i-m_i minus the possible deleted endpoint. Thus incoming degree <=1 is impossible; at degree two an arriving outward anomaly is necessary. Three positive incoming memberships exceed the two-tag capacity; with degree two both positive internal memberships and the required external arriving anomaly also exceed it. This proves the zero requirement. The argument never uses the fourth row's q or k.

These are graph dependencies at author level, not asserted as independently verified herein. In our q=2 application the fourth row is itself a clique (h=(q+k)/5=1).

## 3. Scalar exclusion of (4,4,4,2)

Write special site y for the deficit-three q=2 row; o is its parity bit, p its path count, m its mutual degree. Write D_odd for the number of odd sites, S for odd saturated vertices, L for odd saturated vertices with p_v=1, H for total site paths, B for mutual residual pairs, Z for the number of zero actual internal memberships whose recipient is a site. Here Q=14. The parity identity gives S+D_odd>=8 in a counterexample, so S>=4. By Section 2 all odd saturated vertices belong to P and L<=1. Exact tag conservation sum p_v=Q-2B and the saturated minimum charges give
\[
n+S+H+2B\le14+L.
\]
Every unit has a path, so H>=3. Since n>=S>=4, B<=2 follows immediately.

For a unit clique row of mutual degree m_i<=2, there are at most m_i zero actual internal memberships **in total**, including bad/site and good/saturated leaves. For m_i=0 every leaf has an internal incoming flag because its three pair conflicts cannot all be its two outgoing slots, and all sources are good. For m_i=1 the unique bad leaf has an incoming flag from another (good) leaf, while at most one good leaf is zero because good zeros are independent. For m_i=2 there is at most one good zero and at most one bad zero: two bad zeros would each need to hit both good leaves, leaving no slot for their mutual conflict. Thus the unit bound holds.

At y, the two-leaf residual clique has at most one good zero and at most m bad zeros; if m=2 there are no good leaves. Define eps=1 if m<2, and eps=0 otherwise. Its total zero count is <=m+eps. Every light odd saturated vertex consumes two zero memberships distinct from all site-recipient zeros. Summing over the four rows yields
\[
Z+2L\le2B+\mathrm{eps}.
\]
Also p>=eps: if m<2 a good residual leaf remains; no pure residual cycle can lie in the clique and any mixed cycle requires at least three residual leaves. If m=2 use only p>=0.

Among the three unit sites the number of odd ones is D_odd-o. Every odd one-path unit requires a distinct zero incoming membership, giving
\[
H+Z+o\ge3+D_{\rm odd}+p.
\]
Substitute into the budget:
\[
n\le11-(S+D_{\rm odd})+o+\mathrm{eps}-p-L\le3+o-L\le4.
\]
Hence n=S=4, D_odd=4, L=0. The tag budget now reads H+2B<=6; since H>=3, B<=1. In particular m<2 and p>=1.

For every unit site i, p_i+m_i>=2. Otherwise p_i=1 and m_i=0 (p_i>=1); it is odd and has >=2 incoming incidences, hence at least two **asymmetric** incoming sources. The unit row has q_i=4, z_i=0 by the zero bound for m_i=0, s=4 and n=4. Section 1 would give n+s>=q_i+5=9, contradicting n+s=8. Summing p_i+m_i>=2 over three units and adding p>=1, using sum of their mutual degrees <=2B, yields H+2B>=7. This contradicts H+2B<=6, completing the proof.

## 4. Evidence and remaining frontier

[FourSiteQ2Support90.lean](FourSiteQ2Support90.lean) checks the finite five-tournament counting arithmetic, two-incoming reserve implication, forced scalar equality, and final contradiction. All four declarations passed locally in Lean 4.36.0-rc2 with --trust=0 --error=hasSorry -DwarningAsError=true; only standard axioms (propext, Classical.choice, Quot.sound or subsets) reported. The actual host geometry and zero-membership arguments remain prose.

This removes the small q=2 branch of the four-site (1,1,1,3) partition, complementing the complete three-site K=6 result. The q=7,12 branches, the (1,1,2,2) four-site partition, and the five- and six-site partitions remain for further research. No independent full-chain verification or original-solved-count change is claimed.
