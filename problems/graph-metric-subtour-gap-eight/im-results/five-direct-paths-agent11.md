# Five direct paths at arbitrary cycle rank

Agent 11, 2026-11-30. Candidate analytic/computer-assisted theorem; independent review and novelty assessment pending.

The proposed sharp graphic-metric subtour-LP envelope T/H<=R(N), with R(N)=1 for N<=6 and 4/3-2/(N+(N mod 3)/2) otherwise, holds whenever every series-reduced noncycle block kernel has at most five direct paths. There is no rank restriction.

The earlier [half-unit cover-gap theorem](half-unit-cover-gap-agent11.md) no longer suffices on its own: five-link bridge-tree incidence systems can have integer-cover gaps 2/3 and 3/4. We combine a stronger large-rank tour-deficit inequality with a small solver-free incidence certificate. Notation and exact support reduction are those of the [half-unit theorem](half-unit-cover-gap-agent11.md), [series cosimplification](series-cosimplification-agent11.md) and [fully subdivided theorem](fully-subdivided-all-ranks-agent11.md).

## 1. Strong tour deficit for high-rank bridgeless supports

**Lemma.** Let G0 be a connected bridgeless fully subdivided-block graph of cycle rank at least six, order n, total LP cost L. Then

    Delta = 4L/3 - T(G0) >= 1+2L/n.              (1)

Cycles are allowed as blocks. Each fully subdivided block satisfies L_i<=2(n_i-1), so L/n<2 for the whole graph.

First consider a single positive-gap block of rank r>=5. Use its series-cosimplified 3-edge-connected loopless multigraph Q with k' vertices, m' edges and aggregated weights >=2. The size comparison from the all-rank proof, now with n rather than n+1, is

    L/n <= 2m/(m+k) <= 2m'/(m'+k') < 2.         (2)

The rank is preserved. If Q has at least four odd vertices, the earlier three spanning-forest certificate and parity-join estimate give Delta>=4+2u/3, u=max(0,m'-3(k'-1)). For u=0,1 we have m'<3k', so L/n<3/2; for u>=2 we have Delta>=16/3>5. Both prove (1).

If Q has exactly two odd vertices, take three edge-disjoint simple paths between them. Let u count unused edges, t count paths of length >=2, and s=u+t. The tour formula gives

    Delta >= [2u+2 sum_i g(P_i)]/3 >= (6+2s)/3,

where g(P)=r(Q)-r(Q-P) is at least one, at least two for paths of length >=2, and at least three for paths of length >=4. For s>=5 this exceeds 5. For s=3, m'<=3(k'-1)+u<=3k', so L/n<=3/2 and Delta>=4. For s=4, m'<=3k'+1, and (2) gives L/n<=2(3k'+1)/(4k'+1)<=14/9; Delta>=14/3>1+28/9.

If s=2 and (t,u)=(0,2), the three paths are single edges, and no other vertex can have degree >=3 with only two unused edges. Thus Q has five parallel edges, rank four, excluded. If (t,u)=(1,1), every internal vertex of the long path is even (the only odd vertices are its endpoints) and has degree >=4. It has degree two on the path, requiring two incidences of the sole unused edge at that same vertex, impossible in loopless Q. If (t,u)=(2,0), every internal vertex lies on both long paths to have degree >=3. They are spanning paths, m'=2k'-1 and r=k'>=5. Each has length >=4, hence Delta>=14/3; (2) yields L/n<4/3. Finally s<=1 is impossible except the three-parallel theta kernel of rank two: a sole long path would have a degree-two internal vertex, and one unused edge with three direct paths would yield four parallel edges and even endpoints. This proves (1) for a positive-gap block of rank >=5.

The same parity-join argument gives absolute Delta_i>=2 on every positive-gap theta block and Delta_i>=10/3 on every other positive-gap noncycle block (the latter has s>=2 in the two-odd case). Ratio-one blocks have Delta_i=L_i/3. A collection of bridgeless fully subdivided blocks of combined rank b>=2 has total cost >=2b+2: a noncycle block of rank r has at least r+1 kernel paths each of length >=2, and a cycle has rank one and length >=3. Combined rank >=6 forces n>=9 (each noncycle block contributes n_i-1>=r_i+2, and each cycle contributes at least two).

Now sum over blocks. If every block has ratio one, Delta=L/3>=1+2L/n for n>=9 and L>=n. If there are at least three positive-gap blocks, Delta>=6>5. If there are exactly two and at least one is not theta, Delta>=2+10/3>5. If both are theta, the remaining combined rank is >=2, giving additional deficit at least 6/3=2, so Delta>=6. If there is exactly one positive-gap block of rank <=4, then either it is theta and the remaining rank is >=4, giving Delta>=2+10/3, or it is not theta and the remaining rank is >=2, giving Delta>=10/3+2. Both exceed 5. Finally if the sole positive-gap block has rank >=5, order n1 and cost L1, its deficit is at least 1+2L1/n1 by the single-block argument. Other blocks have total cost L0 and deficit L0/3. Since n>=6,

    2L/n-2L1/n1 <= 2L0/n <= L0/3.

Thus (1) holds in every case.

**Corollary.** For arbitrary G, suppose some optimal integer kernel cover has a bridgeless spanning support whose rank is >=6, and I-H<=3/4. Then T/H<=R(n). Minimal integer support reduces by exact series contraction to a fully subdivided graph preserving n,I and rank, with tour optimum at least T(G). No duplicate direct paths arise because retained directs are in nonsingleton series classes. By (1),

    T <= (4/3-2/n)I-1
      <= (4/3-2/n)(I-(I-H))
      <= R(n)H,

since (4/3-2/n)(I-H)<=1. This supplements rather than replaces the unconditional half-unit theorem.

## 2. Connected nondirect skeleton with five links

In one reduced kernel K with five direct links D, suppose K-D is connected. Let S be its bridge tree obtained by contracting maximal bridgeless components. Unit capacity on every nondirect path is optimal without loss: each excess bridge capacity can be replaced at lower cost by a direct link crossing the bridge cut, and nonbridge excess is unnecessary. The additional fractional cover optimum f minimizes the sum of five nonnegative direct capacities with one inequality per bridge e of S:

    sum_{j whose path crosses e} x_j >= 1.

Each incidence set has size >=2 by 3-edge-connectivity. The integer optimum tau is the smallest number of distinct links covering all bridges; its optimal support is bridgeless because all originally nondirect bridges are covered and every new direct edge lies on a cycle. Thus I-H=tau-f.

If tau=0 or 1 then f=tau. If tau=2 then f>=3/2: for a tree with at least three leaves, the three leaf-cut inequalities sum to at least three and each path occurs at most twice. If the bridge tree is a path, its two terminal-edge constraints must be disjoint when no single link covers the whole path, giving f>=2.

The remaining path-incidence possibilities are exhausted by the following construction. Attach a distinct pendant terminal leaf for each of the ten labeled link ends (ends may originally coincide). Suppress nonterminal degree-two vertices and refine vertices of degree greater than three into binary trees. Every bridge split with incidence at least two survives as a split of this binary tree, since both sides have at least two ends. Original splits can be any subset of the internal splits of the refinement; new refinement edges need not be valid original bridges. Enumerate all eleven unlabeled unrooted binary tree shapes on ten leaves and all perfect matchings of their ten leaves into five links. Internal splits crossing at least two links give possible incidence rows. Enumerate every subset, dropping duplicates and any row containing another. Every true original incidence family is obtained up to relabeling links.

Binary tree shapes are generated exactly from the three-leaf star by subdividing each edge in turn and adjoining a new leaf, deduplicating by minimum rooted parenthesis code at the tree centers. Every binary tree is obtained by deleting a leaf and suppressing its degree-two neighbor. The sorted recursive rooted code is a complete rooted-tree invariant; tree centers are isomorphism invariant. Matching enumeration takes the first unused leaf and tries each partner.

The [solver-free certificate](../sims/five_direct_certificate.py) gives 1,777 incidence families before full link-label canonicalization (the matching order labels links arbitrarily): tau=0,1,2,3 counts 1,342,1285,149. No family has tau>=4. The 149 tau=3 rows reduce to nine canonical families. The exact dual weights below lower bound f; masks encode subsets of the five links.

| masks | dual numerator vector | denominator | dual value |
|---|---|---:|---:|
|3,5,6,9,10,17,20|0,1,0,0,2,1,1|2|5/2|
|3,5,6,9,10,20|1,0,0,1,1,2|2|5/2|
|3,5,6,9,17,24|1,1,1,0,0,2|2|5/2|
|3,5,6,9,18,24|1,1,1,0,0,2|2|5/2|
|3,5,6,9,24|1,1,1,0,2|2|5/2|
|3,5,6,24|1,1,1,2|2|5/2|
|3,5,10,20,24|1,1,1,1,1|2|5/2|
|3,5,10,20,25|1,1,2,2,1|3|7/3|
|3,5,14,22,24|2,2,1,1,3|4|9/4|

Each dual is nonnegative, with total load on each link <=1. The last two also have matching feasible primal capacities (1,2,2,1,1)/3 and (3,1,1,2,2)/4, respectively, proving exact fractional optima. Consequently maximal abstract path-cover gap is 3/4 and only these two canonical tau=3 types can exceed 1/2.

Apply the half-unit theorem whenever the gap <=1/2. For the two exceptions, tau=3, so the bridgeless optimal support deletes exactly two direct links. If original rank <=7 the exact [rank-seven theorem](rank7-partial-agent11.md) applies. Otherwise support rank is at least six, and Section 1 applies with gap <=3/4. Thus R holds in every connected nondirect-skeleton case.

## 3. Disconnected nondirect skeleton

Let c be the number of components of K-D. Every component cut crosses at least three directs, hence 3c<=10 and c<=3.

If c=3, all five links are intercomponent. The quotient on three components has degrees (4,3,3) (each >=3, sum ten), necessarily a triangle with multiplicities (2,2,1). A component with degree three has no nondirect bridge: each side of a bridge split would need at least two incident direct links. The degree-four component may have bridge splits, each partitioning its four endpoint labels 2+2, and all such splits are equal up to side exchange by compatibility of tree splits. Choose one link in each of the three quotient pairs, with the two selected links incident to the degree-four component on opposite sides of its 2+2 split if present. This is possible since its two neighbor groups each have size two; if no cross-group pair were separated the partition would be trivial. Every cut with zero nondirect edges has at least two chosen directs. Every cut with one nondirect edge splits the degree-four component; if the other two components lie on opposite sides the chosen link between them crosses, and if both lie on the same side a selected incident link on the other side crosses. The three-link augmentation is feasible and integral, and the sum of three component-cut inequalities forces fractional additional cost >=3. Thus I=H.

If c=2, let e=3,4,5 be the number of intercomponent links. Remaining links are internal to one or both components. We may set unit capacity on all nondirect paths in both optima: a nondirect bridge has just two potentially deficient cuts, one for each side within its component; for every unit of excess, replace it by one unit on a direct link crossing each of these cuts (cost <=2, no more than the path length). All cuts with two or more nondirect edges already meet demand, and all zero-nondirect cuts reduce to the component cut. This proves the fractional and integer LP reductions

    sum_{cross links} x_j >= 2,
    sum_{j in A} x_j >=1 for each deficient bridge-side incidence A.

Each bridge split in a component partitions its local terminal ends. Its two incidence rows comprise the cross labels on each side, plus in both rows the internal labels separated by the split. Both row sizes are >=2. As before each component bridge tree refines to a binary tree on its terminal leaves. There are e+2s leaves in component one and e+2(5-e-s) in component two, where s is the number of internal links in the first. Enumerate binary shapes, all distinct placements of labels on leaves, and every subset of eligible paired incidence rows; combine component families. Repeated and dominated RHS-one rows can be dropped. Quotient relabeling only within cross labels and within each component's internal labels; exchange components if needed. The exhaustive certificate gives:

| e | s | canonical families | integral cover by 2 links | integral cover by 3 links |
|---:|---:|---:|---:|---:|
|3|0|17|9|8|
|3|1|13|10|3|
|4|0|14|12|2|
|5|0|8|8|0|

For each row the code tries all 32 distinct-link subsets satisfying the RHS-two component cut and every RHS-one row. A cover by two is exact because the component cut alone demands two. In every case requiring three distinct links, the code exhibits a half-integral dual certificate of value at least 5/2: enumerate multisets of at most five constraint rows, each occurrence weight 1/2, check total load <=1 on each link and total RHS-weight >=5/2. This also proves integer optimality even allowing capacities >1. Thus I-H<=1/2 throughout c=2. The half-unit theorem applies.

## 4. Consequences and replay

Run `python five_direct_certificate.py` from sims (NetworkX only for finite tree operations, no numerical optimizer). The entire certificate completes in seconds. Integer masks, exhaustive subsets, and exact rational primal-dual checks suffice. The high-rank deficit lemma is analytic and uses only the established series and parity-join formulas. Apply the result to every reduced block separately and use block additivity and monotonicity of R(N).

This theorem shows that any counterexample to the general proposed finite-order R(N) must have a reduced noncycle block with at least six singleton direct paths. The later [six-direct theorem](six-direct-paths-agent11.md) strengthens this to seven. The unrestricted envelope is still open; in particular this theorem does not assert a general 3/4 bound for all integer-cover gaps or all graphs. The stronger high-rank bridgeless-support deficit is also available independently of the direct-count restriction. No independent review or comprehensive novelty assessment yet.
