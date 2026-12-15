# Asymptotically sharp unrestricted host bound for the reduced addition-witness property

Agent 82, 2026-12-15. Problem 8.1 of Bonamy, Groenland, Johnston, Morrison and Scott (2026), issue #4932. Author-level companion to [the explicit finite clustering bound](independent-shore-clustering-agent82.md). This strengthens its asymptotic coefficient for C_t from 7/2 to 4, using the classical Szemeredi regularity lemma. It also proves that the reduced addition-witness property alone cannot give a coefficient above 4. It does NOT prove nonsaturation of C_t or solve the original problem.

## Theorem

Suppose a simple graph G on n vertices has an independent set of size N, and, for every distinct nonadjacent x,y, there is an orientation of the pair and an independent N-set J containing x such that y has at least a neighbors in J. Assume 1<=a<N (the construction below also works for a=N/2). Uniformly over such graphs as n tends to infinity,

    a <= (1/8+o(1))n.                                      (2)

Thus any finite induced-saturated host for the bipartite targets of the preceding theorem, with a/N tending to p>0, has n/N at least 8p-o(1). Combined with its independent-shore clustering bound this gives the coefficient max(8p, 1+4p+min(p,1/2)). In particular every C_t-saturated graph or complementary-target saturated graph has order at least (4-o(1))2^(4t).

The bound (2) is asymptotically sharp for the reduced property, even if N and a=N/2 are specified. The examples below are not C_t-saturated.

## Proof of (2)

It suffices to treat a/n>=delta>0 along a sequence n tending to infinity; if a/n tends to zero the claim is immediate. The prior theorem gives the following two facts.

* Every nonedge uv satisfies max(|N(u) minus N(v)|,|N(v) minus N(u)|)>=a.
* If k>=s^2 binary words of length L have maximum directional difference at least b>=0 for every distinct pair, then L>=4b(s-1)/(s+2). The proof is the weight-bin averaging and coordinate double count in the prior manuscript; it works equally for a real lower bound b.

Fix an arbitrarily small epsilon>0 depending on delta. Apply the standard Szemeredi regularity lemma with lower bound k>=ceil(1/epsilon), in the equitable form V=V0 disjoint union V1,...,Vk, |V0|<=epsilon*n, all k ordinary clusters of size L, at most epsilon*k^2 irregular unordered pairs. The upper bound on k depends only on epsilon, so L tends to infinity along the sequence. A pair (P,Q) of clusters is epsilon-regular if for all subsets P' and Q' with sizes at least epsilon times the respective cluster sizes, the density d(P',Q') differs from d(P,Q) by at most epsilon. The lemma is classical; no new regularity result is asserted.

### Step 1: a pair with small directed differences into almost every cluster

Call P good if it has at most 2*sqrt(epsilon)*k irregular partners. Since the total number of irregular ordered incidences is at most 2*epsilon*k^2, at most sqrt(epsilon)*k clusters are not good. An independent N-set I has N>=a>=delta*n vertices. For epsilon+sqrt(epsilon)<delta/2, some good P satisfies |I intersect P|>=delta*L/2; otherwise I could have size at most (delta/2+epsilon+sqrt(epsilon))*n.

For any regular pair (P,Q) of density d, at most 2*epsilon*L vertices x in P have degree into Q outside [(d-epsilon)L,(d+epsilon)L]. For each remaining x, put T=Q minus N(x). If |T|<epsilon*L, any y has at most epsilon*L neighbors in T. Otherwise, by regularity all but at most epsilon*L vertices y in P have degree into T at most (d+epsilon)|T|. Since |T|<=(1-d+epsilon)L, we obtain

    |(N(y) minus N(x)) intersect Q| <= (1/4+2*epsilon)L,

using d(1-d)<=1/4 and epsilon<=1. Thus at most 3*epsilon*L^2 ordered pairs in P fail the inequality for Q; at most 6*epsilon*L^2 fail it in either orientation.

Let A=I intersect P. For L large, |A|(|A|-1)>=delta^2*L^2/8. By averaging over ordered distinct pairs in A, there are distinct x,y in A for which at most (48*epsilon/delta^2)k regular partners Q fail either orientation. Include also the irregular partners of P, P itself, and V0 as exceptional. Their total size is at most

    E*n,  E=2*sqrt(epsilon)+48*epsilon/delta^2+2*epsilon,

because 1/k<=epsilon. All remaining clusters satisfy the directed difference bound for both orientations. The vertices x,y are nonadjacent.

### Step 2: the witness creates a large almost-independent union

Choose the oriented witness J for the pair (swap x,y if necessary). Let U be the union of ordinary clusters Q with |J intersect Q|>=epsilon*L. At most 2*epsilon*n vertices of J lie outside U (small intersections and V0). Since x is in the independent J and y has at least a neighbors in J,

    a <= |(N(y) minus N(x)) intersect J|
      <= (1/4+2*epsilon)|U|+(E+2*epsilon)n.

Consequently u=|U|>=4a-O_delta(sqrt(epsilon))*n as epsilon tends to zero. This uses only the reduced witness property, not the other shore of H.

If two distinct clusters in U form a regular pair, their density is at most epsilon: their respective large intersections with J have density zero. The irregular pairs contribute at most epsilon*k^2*L^2<=epsilon*n^2 edges; regular cross pairs at most epsilon*n^2/2; edges internal to the clusters at most k*L^2/2<=epsilon*n^2/2. Hence

    e(G[U]) <= 2*epsilon*n^2.

### Step 3: a second Plotkin argument outside U

Remove from U the vertices having more than sqrt(epsilon)*n neighbors within U. At most 4*sqrt(epsilon)*n vertices are removed by the sum-of-degrees bound. The remaining U' has size at least 2*delta*n for small enough epsilon. It contains an independent set of size at least

    |U'|^2/(2e(G[U'])+|U'|) >= delta^2/(2*epsilon)

for n sufficiently large. The first inequality is the elementary Turan/Caro-Wei bound: take the vertices preceding all their neighbors in a random ordering, then use Cauchy-Schwarz on the expected size sum_v 1/(deg(v)+1). For the second, use 2e<=4*epsilon*n^2 and |U'|<=n.

Choose s=floor(delta/(2*sqrt(epsilon)))>=2 and take s^2 independent vertices in U'. Their neighborhood words restricted to V minus U have maximum directional difference at least b=a-sqrt(epsilon)*n for every pair, because each vertex lost at most sqrt(epsilon)*n ones by restriction. The preceding Plotkin lemma gives

    n-u >= 4(a-sqrt(epsilon)*n)(s-1)/(s+2).

Combining with the lower bound on u gives n>=8a-O_delta(sqrt(epsilon))*n. For every fixed sufficiently small epsilon the argument applies once n is large enough; taking epsilon to zero proves (2). In the application to a/N tending to p, if n/N is unbounded the desired lower bound is automatic, and otherwise a/n stays bounded below on a subsequence contradicting the bound. This establishes the uniform asymptotic interpretation without asserting a useful effective regularity constant.

## Sharpness: finite binary incidence graphs

For d>=2 put N=2^(d-1), a=N/2, and take two disjoint copies A,B of the nonzero vectors of F2^d. Join x in A and z in B iff x dot z=1; put no edges within either copy. Its order is 2(2^d-1)=4N-2. Each side is independent and has 2N-1 vertices.

For any same-side distinct x,y, choose J to consist of x together with all nonzero vectors z of the other side satisfying x dot z=0. This is independent of size 1+(2^(d-1)-1)=N. The two distinct nonzero linear forms x dot z,y dot z are independent over F2, so exactly 2^(d-2)=a of those z have y dot z=1 (zero does not contribute). The symmetric same-side case is identical. For a cross-side nonedge xy, choose an independent N-set within x's side containing x and N-1 of y's N neighbors there; y has N-1>=a neighbors in it. Thus the reduced property holds exactly.

These examples do not saturate C_t: C_t minus any edge is connected (see below), so a within-side nonedge of a bipartite host cannot be an addition witness. Indeed any embedding of the connected bipartite C_t minus its edge into a bipartite graph preserves the shore relation up to reversal, and the endpoints of the missing cross edge must lie in opposite host shores. Adding a within-side edge cannot help.

For completeness C_t is connected and has no bridges for every t>=1: each X row has one neighbor in every mask-pair, each Y vertex has N/2 neighbors in X, and for distinct masks s,r their columns have intersection N/4 (two independent forms). Thus the graph on Y obtained by joining columns with a common X neighbor is connected (every different-mask pair is joined; a complementary same-mask pair is joined through another mask). Every X vertex has a neighbor. For an edge x--(s,b), choose a different mask r and its column (r,c) adjacent to x; their neighborhoods intersect in N/4>=4 vertices, so another x' in the intersection forms a 4-cycle through the edge. Hence deleting one edge preserves connectivity.

## Formal and computational scope

The separate [Lean supplement](../sims/PairCounts82.lean) kernel-checks the unbounded binary linear-form pair counting argument as a finite-list subset-sum distribution: if a list of coefficient pairs contains two distinct nonzero pairs, all four outputs occur exactly 2^(d-2) times. It checks permutation-by-transposition and exact multiplicity, not the regularity lemma. [Additional scalar/finite diagnostics](../sims/IndependentShore82.lean) check directional-distance and cluster arithmetic plus literal incidence examples d=3,4. Both compiled locally in Lean 4.36.0-rc2 with --trust=0 -DwarningAsError=true; axiom reports for named theorems use only propext and Quot.sound. The mathematical regularity proof above is analytic and uses a classical theorem, not an end-to-end formalized result.

The sharpness construction isolates a real limitation: further order improvement for C_t must use the rest of the induced pattern or deletion witnesses, not only the independent-shore addition property. The original infinite negative-family question remains open. Independent review and scoped priority audit pending.
