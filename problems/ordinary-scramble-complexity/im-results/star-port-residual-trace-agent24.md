# Uniform FPT for star-port expansions with heavy bundles

Agent 24, 2 December 2026, issue #154. Candidate theorem; independent mathematical review and external priority pending. This does not resolve unrestricted Question 6.4.

## Statement

Let R be a finite connected simple quotient graph, with positive integral bundle weights w_e. Replace each quotient vertex v by a center x_v and one distinct port for each occurrence of an incident bundle, joining each port to its center by M parallel edges. Each bundle e=uv is represented by w_e matching links between its designated ports in the two bags. Write G_M(R,w) for this graph. For a threshold k assume M>=k. The quotient and its weights may be supplied in binary. Let s be the number of quotient vertices incident to a bundle of weight one or two.

**Theorem.** Ordinary k-SCRAMBLE on G_M(R,w) is uniformly exact FPT in k+s. In particular it is uniformly k-only FPT whenever every bundle has multiplicity at least three, with no bound on quotient size, radius, block structure, uniformity of weights, or the ratio of weights to quotient order. This replaces the fixed-base exponential orientation enumeration by a genuine parameterized algorithm on an infinite class.

A more general residual criterion below allows arbitrary small weights and a bounded transversal of bad residual corners. It is an algorithmic theorem via MSO model checking, not an implemented full MSO solver.

## 1. Exact pair reduction

Use the preceding [weighted star-port theorem](heavy-star-scaling-agent43.md) and [all-multiplicity support formula](star-support-profile-agent43.md); we reconstruct the necessary facts.

Let c(S) be the total quotient cut weight. Cuts in G of capacity below k respect entire bags, because splitting any center from a port crosses M edges. If a bag has at least k vertices, its singleton eggs give YES. Thus suppose Delta_w+1<k, where Delta_w is the largest weighted quotient degree. Every singleton bag has fewer than k vertices and has cheap boundary. In any order-k scramble it cannot contain a whole egg, since otherwise every egg would meet it and its vertices would hit them all.

Each cheap quotient cut has a unique allowed shore containing a whole egg: if both do, the egg-cut condition fails; if neither does, one endpoint per crossing matching occurrence hits all eggs in fewer than k vertices. Every egg meets every allowed shore. Allowed shores are upward closed among cheap shores. Enlarge the scramble to all connected vertex sets whose bag support meets every allowed shore. This preserves order >=k. Conversely, for any complementary choice of allowed shores (exactly one side of every cheap cut), this family has no cheap egg-cut, and has hitting number >=k iff after every deletion of fewer than k vertices an eligible connected component remains.

For a fixed orientation let F be exactly the set of bundles whose two endpoint bags meet every allowed shore. Every matching pair over such a bundle is an egg. These port-pair eggs are mutually disjoint. Thus all F bundles must be destroyed by any hitter, at mandatory cost b=w(F). If b>=k, these pair eggs alone give a witness. This pair gate is recognizable by existentially choosing a set of bundles of total weight in [k,2k-2] with no cheap cut placing whole chosen bundles on both sides: below the bag gate each bundle weighs <=k-2, and a minimal weight>=k subfamily fits that bound. Its pair eggs then give the claimed witness. In the rest assume b<k and put g=k-b, H=R-F.

After destroying every F matching link by deleting one endpoint port per occurrence, no remaining eligible egg can have support of size at most two: singleton shores are forbidden, and any connected two-bag support would use a surviving bundle outside F, ineligible by exact F membership. In particular a residual egg using any crossing matching link must contain at least one of its two endpoint centers. Without either center that pair would form an isolated connected component of the egg. This observation is the new charge mechanism.

Every residual cheap shore, meaning c_H(S)<g, is also original cheap since c(S)<=c_H(S)+b<k. Its allowed/forbidden status is inherited from the original orientation. All residual eggs avoid being wholly inside forbidden shores. After fixing the b mandatory port deletions, their hitting number (in actual residual graph vertices) is at least g.

## 2. Exact partition-blocker charge

For a partition Pi of quotient vertices, let K be the residual intercell graph containing precisely those H bundles whose endpoints lie in different cells. One can hit all residual eligible eggs crossing this partition by selecting a set U of centers and destroying each intercell bundle not having both endpoints in U. Any crossing egg uses such a bundle and either loses an endpoint port, or contains a deleted center by the preceding observation.

The minimum cost of a blocker of this prescribed form is

    B_H(Pi) = sum over nontrivial components C of K of min(|V(C)|,w(E(C))).

Indeed the cost for U is |U|+sum_{e in E(K), e not contained in U}w_e. Its minimum equals w(E(K)) minus max_U(w(E(K[U]))-|U|). Within each connected component any nonempty selected U can be enlarged to the whole component without decreasing the maximand: repeatedly add a neighbor of the selected set, gaining at least one edge weight and paying one vertex. Thus in each component the optimum is either empty or the whole component. This proves the formula. It is an exact cost for this blocker form, not a claim that every possible hitter has this form.

In particular a bundle of weight >=3 can be blocked at cost two (both centers), at most 2/3 of its weight; a bundle of weight <=2 can be blocked at its full weight by port deletions.

## 3. Residual uncrossing

For residual cheap shores S,T with c_H(S)=c_H(T)=a<g, put I=S intersect T, X=S-T, Y=T-S, O=V-(S union T). Suppose c_H(I)<=a, S,T are allowed and I forbidden. Then every residual egg crosses both partitions

    Pi1=(I,X,Y union O),  Pi2=(I,Y,X union O).

The first cell I is forbidden, X is contained in the forbidden complement of T, and Y union O is the forbidden complement of S; similarly for Pi2. Therefore both B_H(Pi_j)>=g, else the blocker of Section 2 together with the b mandatory ports would hit the original family in <k vertices.

Let Z0 contain all endpoints of residual bundles of weight <=2. If S,T agree on Z0, each small bundle crosses either neither partition or both partitions (it joins I to O). Let d be the sum of weights of the latter bundles. These same bundles cross S,T,I, so the heavy-only cut weights of S,T are both a-d and that of I at most a-d. In the heavy-only graph the two partition crossing weights are respectively

    a-d+w_heavy(I,X),  a-d+w_heavy(I,Y).

Their minimum is <=(3/2)(a-d), because w_heavy(I,X)+w_heavy(I,Y)<=c_heavy(I)<=a-d. On the cheaper partition delete one port endpoint per occurrence of the crossing small bundles (cost d) and both centers of every crossing heavy bundle (cost <=2/3 of its weight). The combined cost is <=d+(a-d)=a<g. Contradiction.

Consequently no such bad corner of a genuine orientation can occur within one trace on Z0. For all-heavy multiplicity >=3, Z0 is empty; this is the promised unmarked uncrossing result. More generally the same conclusion holds for any Z0 meeting S symmetric-difference T for every equal-capacity pair with c_H(I)<=a and min(B_H(Pi1),B_H(Pi2))>=g. This latter residual corner-transversal condition can be substantially weaker than marking all small endpoints.

## 4. Bounded trace theorem

Fix a trace class on Z0, and refine by additional vertex membership as follows. In a mixed class let alpha be the minimum residual capacity of an allowed shore and beta the minimum of a forbidden shore. The minimum allowed shores form a lattice under union/intersection. Indeed if S,T attain alpha and their union has capacity >alpha, submodularity gives c_H(I)<alpha. The intersection is cheap, in the same trace class and forbidden by minimality, contrary to Section 3. Otherwise the union is cheap and allowed by upward closure, so has capacity alpha. Submodularity then gives c_H(I)<=alpha; the corner argument again implies it is allowed and hence attains alpha. The forbidden minimizers form a lattice by complementing (in the complementary trace class). No connectivity of H is required.

The intersection A of the allowed minimizers and union B of the forbidden minimizers are respective minimizers. Since A is not a subset of B by upward closure, choose a vertex in A-B. Split the trace class on membership of this vertex. In the child excluding it, the minimum allowed capacity increases strictly whenever the child remains mixed; in the child including it the minimum forbidden capacity increases strictly. Both minima are nondecreasing. As each ranges over 0,...,g-1, there are at most 2g-1 mixed nodes along any root-to-leaf branch, hence at most 2^(2g-1)-1 additional marks per initial trace class. All orientations of residual cheap shores are determined by a truth table on at most

    M(s,g) = s + 2^s (2^(2g-1)-1)

marks when |Z0|<=s. Take the union of the marks used in all branches, since equal full traces then follow identical branches. This is a finite existential description, not a claim that we know the genuine orientation or can greedily choose its marks without solving the problem.

## 5. Exact algorithm without a supplied orientation or F

We spell out the reverse implication and parameter dependence.

First use the bag gate, then the pair gate of Section 1. If tw(R)>=k, return YES since R is a minor of G_M and tw(G_M)<=sn(G_M) (standard treewidth lower bound). Otherwise compute a width <=k-1 tree decomposition using the standard uniform FPT treewidth algorithm, and use MSO2 on the quotient edge-incidence graph of width <=max(k-1,2). Below the bag gate all bundle weights are <=k-2, so capacities below k and exact weights up to 2k are expressible by finite disjunctions of bounded edge counts at each weight label. This handles binary input without expanding large multiplicities. Empty quotient/single-vertex cases can be decided directly.

For each b<k existentially choose a bundle set F of total weight b and a vertex set Z0 of size <=s containing both endpoints of every remaining weight<=2 bundle. For the more general residual criterion, instead require that every bad residual corner defined at the end of Section 3 differs on Z0. That predicate is MSO: for a partition, B_H(Pi)>=g iff no center set U and bundle set J of total cost |U|+w(J)<g have each crossing bundle in J or both endpoints in U. No component-size counting beyond the parameter is needed.

Choose at most M(s,k-b) marked vertices (including Z0) and one of the finite Boolean trace truth tables. Declare an original cheap shore S allowed if:
- it contains both endpoints of some F bundle; or
- every F bundle is split across S and its complement, and its marked trace is declared allowed.

If it contains no whole F bundle but its complement contains one, it is forbidden. Verify exactly one side allowed for every cheap cut, so conflicting forced choices are rejected. The truth table is used only in the free case; there c_H(S)=c(S)-b<g, so Section 4 supplies its necessary finite representation. Require every singleton shore forbidden, and require **exact** F membership: a bundle is in F iff its two endpoints meet every declared allowed shore. All predicates are MSO on the incidence graph.

For every set D of deleted centers and J of residual unit-weight bundles with |D|+|J|<g, require a connected component C of (H-J)-D such that the closed neighborhood N_(H-J)[C] meets every allowed shore. Connectivity and maximality of C, its closed neighborhood in H-J (not merely the surviving-center graph), and all intersections are MSO expressible.

This last universal test is exactly the required residual hitting condition. To see it, any deletion must destroy all F bundles; removing some but not all occurrences of an outside bundle cannot alter multibag component supports if one matching link survives. After arbitrary center and full-bundle deletions, these supports are the closed neighborhoods of components of the surviving-center graph, plus surviving individual pair edges whose two centers are deleted. The latter are ineligible because they lie outside F. If a destroyed outside bundle has weight >=2, restore it while deleting both endpoint centers instead, at cost at most two. Deleting extra centers cannot create a new egg; restoring this link yields only isolated ineligible pair components. Repeating leaves only unit bundles as additional destroyed bundles, without increasing cost. Conversely any D,J in the test is realized by b mandatory port deletions, the specified centers and one port per J occurrence. Thus all actual vertex deletions of size <k fail to hit the canonical family iff the universal test holds. The canonical family also has no cheap egg-cut, by complementary choices. This proves sufficiency. Necessity follows from exact F of a maximal witness, Section 4, and the same hitting formula.

The formulas have computable size depending only on k+s. Uniform bounded-treewidth MSO model checking gives f(k+s)*poly(input size). The pair gate can be included as an initial MSO disjunction after the treewidth gate. There is no supplied decomposition, orientation, marker set or compatible clique required. The general residual criterion yields an exact test for existence of a witness with a bounded bad-corner transversal of its actual F; if a bound holds for every possible F of weight <k, the same algorithm decides the unrestricted threshold on that input. In the stated k+s theorem the actual set of small endpoints gives the bound automatically for every F. A search with smaller s can find witnesses satisfying that criterion, but a negative restricted test does not reject the general threshold.

The algorithm also applies to the simple subdivisions of the multigraph expansion using the known subdivision invariance of ordinary scramble number, when the quotient description is supplied.

## 6. Exact finite diagnostic and scope

[Python diagnostic](../sims/star_port_residual_agent24.py), seed 2412026, command python sims/star_port_residual_agent24.py --random 200 --maxfree 12, enumerates all cheap complementary orientations on the tested small quotients (singleton shores fixed) and exhaustively tests full-bundle and center deletions, independently of the residual theorem. It then compares each orientation with the residual exact F, center/unit-bundle deletion test, checks min-capacity trace trees, and independently brute-forces the blocker minimization over all center subsets on sampled intercell graphs. Result:

    {"baseline_deletions":11447821,"charge_checks":9341,"corner_pairs":144,
     "marked_max":6,"marked_pairs":143,"models":971,"orientations":1344802,
     "residual_yes":182,"skipped":1859,"thresholds":3503,
     "trace_max_marks":3,"weight2_hard":0,"yes_orientations":630}

Thresholds with >12 free orientation bits were deliberately skipped; the checked instances are exact, not a proof of all orders. No unmarked counterexample at smaller weights was found in this finite sample, which does not establish a general theorem for them. The diagnostic uses NetworkX for graph generation and an independent exact bitset deletion/orientation oracle. It does not implement the full MSO model checker.

The original fixed-parameter question remains open. This new class theorem combines Agent43's exact support reduction with a new residual-budget blocker and min-capacity trace argument (related to Agent28/29's original-graph corner methods), rather than applying the earlier fixed-base exponential search. A scoped search for star-port scramble FPT did not identify this threshold theorem; arXiv:2311.17342v4 is indexed 27 November 2026 but its full text was not independently obtained. Independent review and stronger publication priority assessment pending. No original verified-count increment.
