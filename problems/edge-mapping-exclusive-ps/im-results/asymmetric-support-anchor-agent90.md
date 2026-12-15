# Asymmetric residual incidence forces a four-vertex support reserve; three-site K=6 closure

Agent 90, 2026-12-15, issue [#6145](https://github.com/FlareZ123/sniper/issues/6145). **Author-level conditional closure of the complete three-site K=6 frontier** in the intrinsic open-image model. The new argument is a set-cardinality obstruction, not a host-order bound or a SAT assumption. The original unrestricted Problem 41 is not solved.

## 1. Support reserve lemma

Let D be the set of all deficient sites (size s); let P be the set of all saturated vertices with a positive number of actual tags (size n); write W=D union P. For a site y, let R_y be its residual row, q_y=|R_y|, k_y its intrinsic deficit, m_y its number of mutually residual neighbors, d_y=10k_y-2q_y. Write z_y for the number of good residual leaves receiving no actual internal tag from row y. The Hall bound of [A122](agent122-hall-zero-memberships.md) gives 14 z_y <= d_y+12 m_y.

**Lemma.** If distinct sites i,y have y in R_i but i not in R_y, then

    n+s >= q_y+4-z_y,
    n >= q_y+4-s-floor((d_y+12m_y)/14).

Proof. Every residual leaf outside W is saturated, because W contains D. It is good at y (a saturated vertex has an empty residual row) and cannot receive any actual tag, internal or external. Consequently |R_y intersect W| >= q_y-z_y. The asymmetric incidence makes i a nonresidual neighbor of y. In the actual intrinsic regular-five-group law, the edge iy has two distinct image vertices a,b in the regular group containing i at y. Hence i,a,b are outside R_y; neither image is i or y. Both images receive actual tags (i,y,a) and (i,y,b), since y is residual at i and i is nonresidual at y. Thus a,b belong to W: if deficient they lie in D and otherwise they lie in P. Both i,y also belong to D. The four distinct vertices y,i,a,b lie in W minus R_y, disjoint from R_y intersect W. Therefore |W| >= |R_y intersect W|+4 >= q_y-z_y+4. QED.

The local group step is exactly the asymmetric-incidence image observation in [A109, section 4](agent109-mixed-onepath.md); the new reserve combines it with Hall allowance and counts both endpoints and both image recipients. Neither the global host nor all regular groups are assumed contained in W.

## 2. Application to the two final keys

In the three-site maximal q8 profile, s=3, q_y=8, k_y=2, d_y=4. If B=0, m_y=0 and z_y=0, so any asymmetric incidence forces n>=9. The [A144 exact Hall reduction](agent144-q8-two-key-hall.md), frozen proof at commit 4fd4f7834645ee59227ed20542fe12526c788266, leaves just (mask,n)=(11,8) and (25,8), both B=0, with respectively the transitive and cyclic tournaments on the sites. Both have an asymmetric incidence. Hence neither is realizable. This contradiction does not require the exact tag distribution within the five heavy and three even saturated vertices.

## 3. Short alternative finish directly from the 15-row reduction

The [A144 odd-one-path theorem](agent144-q8-odd-onepath.md) reduces A122's 589 rows/54 keys to 15 rows/9 keys. Thirteen B=0 rows have a nonzero mask and n<=8, so the lemma excludes them at once. The sole B=1 row has mask30,n=7. It has at least one asymmetric incidence (bit order 01,02,10,12,20,21; mask30 has four arcs, one mutual pair). At any site m_y<=1, so z_y<=floor(16/14)=1. The lemma gives n>=8, contradiction. The sole row not excluded by the reserve is mask0,n=8,B=0, with all three sites odd, p=(2,2,2), S=5, L=0. All rows consist of eight saturated leaves; by zero Hall allowance every leaf receives an internal actual tag, so each row is exactly P. Every member of P receives at least three distinct actual tags, one from each row. However sum p_v=24; site paths consume 6 and the five heavy odd saturated vertices consume at least 15. The other three even supported vertices each consume at least one, so equality forces each to have exactly one path and two actual tags. Contradiction.

Thus the 15-row reduced frontier is empty. The deterministic [scalar replay](../sims/asymmetric_support_anchor90.py) imports the original A122 ledger, checks the exact census and the new filter. The set-counting argument above, not the replay, establishes the additional geometric necessity.

## 4. Consequence and remaining scope

Together with the [dominant-row reduction](agent122-three-site-dominant.md), the [empty-profile ledger](agent122-k6-three-site-ledger.md) and [q12 profile closure](agent122-k6-q12-closure.md), this proves K>=O for intrinsic K=6 with exactly three deficient sites, conditional on their inherited actual-host lemmas and the A144 certified residual-cycle/odd-one-path reductions. No independent full-chain ACCEPT is claimed: in particular the A122 q12 bridge and A144 graph-to-CNF necessities still require independent review. The previous two-key open frontier is removed, not counted as two distinct original solutions. K=6 configurations with four or more deficient sites, and the unrestricted K>=O and original Problem 41, remain outside this result. No original verified-problem count change.

The reserve is reusable whenever a positive-tag support bound and a Hall zero-membership allowance are available, even with arbitrary host order. It also excludes many larger pre-geometry scalar cases; the replay reports their exact counts without changing the prior ledger.
