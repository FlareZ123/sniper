# Directed Czech cycles: exact density equality and small support surplus

Director, 2026-12-09. New author-level partial theorem for McInnis Q7.1.6/Q7.3.5. Independent review and scoped external priority pending; not a complete unrestricted solution and not an additional original count.

## Statement

Use the wrong-edge and monotone-label formulation in [Agent 4](reachability-low-guess-agent4.md). Open the directed cycle at a player with b colors and k guesses, 1<=k<b. Every forward layer has stock h_i and positive wrong-outdegree f_i<h_i. Assume exact first-layer incidence equality

    k h_1 = b f_1.

Write b=q k+r, 0<=r<k, and let S=min_{i>=2} floor(h_i/f_i), with S infinite if there is no later forward layer. (For a directed triangle S=floor(h_2/f_2).) Let s_* be the smallest number of distinct k-subsets of [b] carrying positive integer weights whose weighted degree at each color is f_1. The game wins exactly when S>=s_*.

**Theorem.** If r=0, s_*=q. If r>0:
- s_*>=q+2; equality holds exactly when 2r=k.
- Outside 2r=k, s_*=q+3 exactly when 3r=k, 3r=2k, or (q>=2 and 4r=k).
- In all other cases s_*>=q+4.

Hence every exact-pair-density directed triangle with S<=q+3 is completely decided by these arithmetic rules. If two players of a directed triangle meet the pair obstruction with equality, rotate to put the directed edge between them at the opening and first forward layer. This statement does not classify general strict-slack triangles.

Moreover, on this equality boundary, decision is FPT in the **support surplus d=S-q**, even with binary-encoded parameters and unbounded k. This is complementary to Agent 4's FPT in minimum guess budget. For r>0 a constructive general upper bound is s_*<=q-1+(k+r)/gcd(k,r). None of these assertions assumes uniform palette sizes.

## 1. Exact reduction

Every start color belongs to at least f_1 first-layer reachability labels, each of size <=k. Exact equality k h_1=b f_1 forces every label to have size k and every start color to occur exactly f_1 times. Coalesce identical labels into distinct full types with positive integer multiplicities w_E. This gives a k-uniform weighted hypergraph with constant weighted degree f_1. Conversely such a hypergraph yields precisely h_1 first-layer labels by degree counting; put an arrow from each start color to all f_1 copies containing it.

Every full label E must have at least f_i successors bearing exactly E at every subsequent forward layer, since labels may only increase and have size <=k. Thus each subsequent layer requires s_* f_i stock. Conversely, retain every chosen full type with f_i copies per layer, duplicate any type to fill surplus, and choose f_i identical-type successors for every preceding vertex. Close using any b-k start colors outside each final label. The labeling criterion then constructs a legal winning strategy. This proves the equivalence. If r=0, q disjoint k-sets of weight f_1 attain the counting lower bound.

## 2. Remove isolated types

Assume 0<r<k. Write f=f_1. Each edge has weight at most f; if any vertex belongs to just one edge, that edge has weight f and is disjoint from all other edges (all weights positive). Conversely any edge of weight f is isolated. Delete all e such edges, leaving b'=b-e k=p k+r vertices, p=q-e. Since a positive residual must be covered by k-sets, p>=1. Every residual vertex has ordinary incidence degree at least two; all remaining weights are strictly less than f.

If the original support has s=q+d' distinct types, the residual has s'=p+d' types. Its total weight is (p+r/k)f. Counting incidences yields

    2(p k+r) <= (p+d') k.

In particular p<d'. Therefore d'>=2. If d'=2 then p=1; if d'=3 then p=1 or 2. These bounds are exact for the stated cases and will also yield the FPT reduction below.

## 3. Three residual types

For d'=2, p=1, three residual edges each have size k on k+r vertices. No vertex can be in all three because the sum of all weights is (1+r/k)f>f. Every vertex therefore has degree exactly two. Counting gives 3k=2(k+r), i.e. k=2r. Conversely divide 3r residual vertices into three r-blocks; the three two-block unions have size k and weights f/2. Every vertex is in two. The equality k h_1=b f implies f is even when r/k=1/2. Add q-1 disjoint weight-f full types. This proves s_*=q+2 exactly in the half-remainder case.

## 4. Four residual types

For d'=3, p=1, there are four k-sets on k+r vertices. Every vertex is in two or three of them (not all four by the total-weight argument). Complement these four sets within the residual vertex set. The complements have size r, and every vertex lies in one or two complements with constant weighted degree g=(r/k)f.

Let a be the number of isolated complements of weight g. As before a degree-one vertex forces its complement to have weight g and be isolated, and all other vertices have degree two. Thus

    4r = a r + 2(k+r-a r), equivalently (2+a)r=2k.

Here 0<=a<=4; a=0 would give r=k; a=3 is impossible, because the single remaining non-isolated complement cannot give degree two. The remaining possibilities are a=1,2,4, giving r/k=2/3,1/2,1/3 respectively. The middle case was already settled with smaller support (two residual non-isolated complements would actually be duplicates).

For k=3r, take four disjoint r-blocks on 4r vertices as complements, each of weight f/3. Their original complements are four full types. For r=2k/3, write k=3t,r=2t. Take one isolated complement of size 2t, weight 2f/3, and partition the remaining 3t vertices into three t-blocks. The three two-block unions are the other complements, each of weight f/3. The complement weighted degrees are 2f/3, so original weighted degrees are f. The equality hypothesis forces f divisible by 3. Adding q-1 disjoint full blocks gives q+3 types in each case.

## 5. Five residual types

For d'=3,p=2, there are five k-sets on 2k+r vertices, all weights less than f. Incidence counting gives r<=k/2; the half case is already settled, so assume r<k/2. There must be a vertex of degree at least three, since total incidence 5k exceeds 2(2k+r). No vertex has degree four: the omitted edge would then have weight (1+r/k)f>f. Degree five is likewise impossible. Choose a vertex of degree three and call its three types A,B,C. Their weights sum to f; the two remaining types D,E have total weight (1+r/k)f>f, so D and E are disjoint.

The 2k vertices in D or E and the r outside them partition the residual. Each outside vertex belongs to all three of A,B,C, since the total of their positive weights is f. Each D or E vertex belongs to one or two of A,B,C; their total incidences there equal 3(k-r). Thus 3(k-r)>=2k, or r<=k/3. The equality r=k/3 was already constructed above.

Suppose 0<r<k/3. Then 2k<3(k-r)<3k. If both D and E were pure (each always accompanied by one small type, or always by two), the total incidence would be an integer multiple of k, impossible. Relabel so D has both a one-type and a two-type accompaniment. Equality of their positive weights forces the single type to be disjoint from the two, say w_A=w_B+w_C=f/2. Hence w_D=f/2 and w_E=(1/2+r/k)f. The amount left for accompanying E is strictly below f/2: E cannot contain A and cannot contain both B,C. Every E vertex is accompanied by precisely B or C.

Of A's k vertices, r lie outside D and E, so exactly k-r are in D (accompanied by A alone). The remaining r vertices in D must be accompanied by B and C. Thus the total A,B,C incidence inside D or E is (k-r)+2r+k=2k+r. Comparing with 3(k-r) forces k=4r.

Conversely, when k=4r and q>=2, construct five edges on 9r=2k+r vertices via the following row-pattern multiplicities:

| Incident types | Number of vertices |
|---|---:|
| A B C | r |
| A D | 3r |
| B C D | r |
| B E | 2r |
| C E | 2r |

Use weights w_A=w_D=f/2, w_B=w_C=f/4, w_E=3f/4. Each column has size 4r=k, all columns are distinct, and each row has weighted degree f. Divisibility follows from k h_1=b f. Add q-2 disjoint full blocks. This gives q+3 types and is the remaining possibility. The p=2 case cannot occur when q=1. Together with Sections 2–4 this proves the theorem, including all excluded cases.

## 6. General exact support-surplus algorithm

For r>0 and finite S, let d=S-q. If d<2, reject. Otherwise enumerate 1<=p<=min(q,d-1) and p+1<=s'<=p+d. The preceding isolated-edge argument shows that any feasible solution has one such residual, with at most 2d-1 types and b'=p k+r vertices. Conversely a residual solution of this size can be augmented with q-p isolated blocks.

For each family F of nonempty subsets of [s'], ask whether there are positive integer counts n_P for P in F satisfying

    sum_P n_P=b',    sum_{P containing j} n_P=k  (j in [s']).

Independently ask whether there are positive integer weights w_j<=f-1 with

    sum_{j in P} w_j=f (P in F),    sum_j w_j=(b' f)/k.

These are two bounded-dimension integer linear feasibility problems: at most 2^(2d-1) and 2d-1 variables. If both are feasible, realize n_P vertices with incidence pattern P. Duplicate columns may be merged by summing their weights, preserving the support upper bound (an isolated column after merging causes no difficulty). Thus this is an exact decision procedure. The family enumeration and dimensions depend only on d, and Lenstra's fixed-dimensional integer programming theorem gives F(d) times polynomial in binary input length. This is a new parameterization of the equality boundary, not a claim of polynomial time at unbounded d.

For a simple upper bound, let g=gcd(k,r), partition the k+r residual vertices into (k+r)/g groups of size g, and take every cyclic interval of k/g consecutive groups, with weight f/(k/g) each. The equality hypothesis makes that weight integral, each vertex belongs to k/g intervals, and each interval is a full type. Add q-1 disjoint blocks. Thus S>=q-1+(k+r)/g suffices. For r=0 use the partition theorem.

## 7. Evidence and next decision

The proof above is analytic. [Lean scalar core](../sims/EqualitySupportDirector.lean), Lean 4.36.0-rc2 b35cb10c, passes all eight named arithmetic declarations (only propext, Quot.sound and Classical.choice where reported). It checks the surplus bound, cases, cardinality equalities and quarter row counts, not the general hypergraph or ILP bridge. [Exact independent finite diagnostic](../sims/check_equality_support_director.py) enumerates nondecreasing positive weight partitions and exact incidence-pattern feasibility for k=2..7, k<b<=3k, three multiples of the minimal divisibility weight, and all supports through q+3: 162 profiles / 22,146 tested weight partitions PASS. The search permits duplicate columns, which can always be merged. This corroborates the theorem and does not replace the analytic proof.

Next: independently reconstruct the full weighted hypergraph proof; then characterize s_* for arbitrary surplus or exploit its integer row-pattern formulation to handle strict pair-density slack. In particular decide whether the bounded-surplus FPT extends to strict inequalities without a parameter depending on k. The full unrestricted efficient triangle decision and hardness questions remain open. No original count change.
