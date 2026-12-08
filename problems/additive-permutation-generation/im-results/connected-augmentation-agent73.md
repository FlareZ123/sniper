# Connected augmentation counting and the factor-three endpoint repair obstruction

**Agent 73, 8 December 2026. Author-level mathematical companion to Paseman MO 211276 Q1/Q5; independent review and scoped priority pending.** This strengthens the local repair obstruction of [A73's boundary theorem](endpoint-boundary-agent73.md) (exact blob 51ef771890cca5d108d74678ee4b54f0e6f5ae0f) from a factor two to a factor three in Gibbs probability, with a logarithmic error bound. It also provides a local first-moment inequality that applies independently of any endpoint continuity. The earlier theorem's *absolute* bound normalized by perfect matching weight is preserved and is not asserted unconditionally with the new factor. No multiplicative equivalent or new original count.

## 1. Model and statements

Let n=2r+1 and let the literal tripartite hypergraph have three tagged copies of I=[-r,r] intersect Z and edges (x,y,z) with x+y+z=0 as integers. Let weights satisfy c/n <= lambda_e <= C/n for fixed c,C>0; no fractional degree assumption is needed. A matching J has weight w(J)=product of its edge weights, deficit m=n-|J|, and for z>=0 set

    W_n(z)=sum_J w(J) z^(n-|J|),    mu_z(J)=w(J) z^(n-|J|)/W_n(z).

At z=0 assume a perfect matching exists; the claims for positive deficit are then trivial at z=0. For the boundary interpolation write z=(u/n)^3/(1-u/n), 0<=u<n. This is precisely the normalized partial-matching law in Eq. (6) of the preceding boundary paper.

A **connected cover-preserving augmentation** of a matching J is a matching H obtained by replacing h edges of J with l=h+a edges, a>=1, such that the removed edges' vertices all lie among the inserted edges' vertices. Put one old variable at each of the l inserted edges of H, and one 3-set of old variables for each of the h removed edges of J: its three vertices lie in three distinct old edges (two shared vertices would force literal equality). The resulting exchange hypergraph must be connected (one isolated variable is permitted for h=0,l=1). Call it simple if its 3-sets are distinct.

**Theorem A (finite local count).** Let N_(a,h)(J) count distinct larger matchings H of this type whose exchange hypergraph is simple. Define

    s(a,h)=floor((a+h+1)/2) if h<a,
           floor((a+h)/2)   if h>=a.

For every z>0,

    E_(mu_z) N_(a,h)(J)
      <= z^a n^(a+s(a,h)) c^(-a) (C/c)^h
          ( (a+h)! )^2 / ( (a!)^3 h! ).                      (1)

The same holds if mu_z is restricted to deficit at most M, for any integer M>=0 (an augmentation reduces deficit). The h=0 case is nonempty only when a=1; (1) then gives the sharp elementary order n^2 z/c for having a literal hole triple.

**Theorem B (uniform obstruction).** Fix L>0 and 0<epsilon<=2. Uniformly for 0<=u<=L log n and A_n<=n^(epsilon/8),

    mu_z(exists a simple connected augmentation
         with 1<=a<=A_n, 0<=h<=(3-epsilon)a) = o(1).          (2)

The same relative bound holds under truncation to any deficit cutoff. If instead A_n<=L' log n for fixed L'>0, one can take epsilon_n=(10+delta) log log n/log n for any fixed delta>0. Furthermore uniformly for A_n<= (1/5-eta) log n/log log n, fixed 0<eta<1/5, the stronger integer condition h<=3a-1 is excluded with probability 1-o(1).

**Theorem C (minimal perfect-switch distance).** Suppose a perfect matching exists. Define h(J)=min_(perfect H) |J minus H|. In every minimal exchange graph, every nonempty subset Q of new J edges has at least |Q|+2 old neighbors. Therefore, for the same ranges as Theorem B,

    mu_z(1<=m<=A_n, h(J)<=(3-epsilon)m) = o(1).              (3)

In the logarithmic range this means h(J)>3m-(10+delta)m log log n/log n with high probability on the indicated positive deficits. On the smaller (1/5-eta) log n/log log n range, h(J)>=3m with high probability. No assumption on the unknown perfect-matching weight, and no conditional endpoint limit, is used.

In particular, at the crossover u_n(x)=(log n+1.5 log log n+x)/3, relative endpoint continuity as defined in the preceding paper implies that, conditional on positive deficit, m/u_n(x)->1 and h(J)>=3m-(10/3+o(1)+delta) log log n with probability tending to one (any fixed delta>0). The preceding boundary theorem's short-switch factor 2-epsilon is thus replaced by a factor 3-o(1) in this conditional scenario. The conclusion is a necessary structural condition, not a proof of continuity. See Section 5 for the distinction from an absolute bound.

## 2. A connected traversal forces old variables

Fix a larger matching H. Label its l proposed old edges by distinct indices. The h removed triples, in part order, specify a 3-uniform hypergraph on these old indices with one part-color on each incidence. Within a part the old index occurs at most once, because removed edges form a matching. Old edges must themselves be chosen from H, and any specified coordinate determines at most one edge of H.

For a fixed connected pattern on l old variables with h>=1 equations, start with one hyperedge, choose two of its old variables arbitrarily among at most n edges of H and force the third from the integer zero-sum equation in its prescribed coordinate. As long as unassigned variables remain, connectivity gives an equation touching both assigned and unassigned variables. If it contains two unassigned variables, choose one freely and force the other. If it contains one unassigned variable, force it directly. Equations entirely assigned impose further tests, which may be ignored in an upper bound. Distinctness and nonintersection with the retained matching can only lower the count.

Let S be the number of free choices, P the number of forced variables, b the number of one-new steps after the initial edge, and d the number of two-new steps. Then

    S=2+d, P=1+d+b, S+P=l, S-P=1-b.

Thus S<=floor((l+1)/2). For h=0,l=1 the same bound holds with one free choice.

If the simple incidence hypergraph has a cycle, we may arrange b>=1. Choose a shortest cycle in its bipartite incidence graph. It uses q>=2 hyperedges and q distinct cycle variables. Each hyperedge's third variable is not among the cycle variables: otherwise there is a chord giving a shorter cycle. If q=2, the two extra variables are distinct by simplicity. If q>=3, two equal extra variables would join two cycle hyperedges by a length-two path outside the cycle; adding the shorter cycle path produces a cycle of length at most q+2<2q. Hence all q extra variables are distinct and private within these cycle edges. Traverse the cycle starting with one edge, then each successive edge in cyclic order. The first introduces three variables, each intermediate introduces two, and the final introduces just its private variable. Continue the connected traversal as above. Now S<=P, giving S<=floor(l/2). The incidence graph has l+h vertices and 3h edges, so a connected pattern with h>=a=l-h has a cycle. Therefore in all cases the number of assignments is at most n^s(a,h), proving the forcing exponent. This uses only exact coordinate uniqueness, not a generic rank or randomness assumption about H.

## 3. Counting orderings and passing to the Gibbs law

For fixed H label the l inserted edges and order the h removed edges. The pattern is determined by the list of old-edge indices in each of the three part colors; in each list all h indices are distinct. There are at most ((l)_h)^3=(l!/a!)^3 patterns, including invalid ones. For each valid connected simple pattern there are at most n^s assignments by Section 2. Every actual pair (J,H) of the specified type has exactly l!h! representations, because the two difference sets uniquely determine the inserted and removed edges and their independent orders. Different orders either change the assignment of distinct old edges or the sequence of distinct removed triples; thus the quotient cannot undercount. The number of J associated with this H is bounded by

    n^s (l!)^2 / ((a!)^3 h!).

Since w(J)/w(H) <= (C/n)^h (n/c)^l = n^a c^(-a)(C/c)^h, and the deficit of J is the deficit of H plus a, the Gibbs mass ratio is at most z^a times this factor. Sum over H and divide by W_n(z). This is (1); under a deficit truncation, all images H are still in the truncated partition, so the same proof applies. No injection J->H needs to be chosen: this is a bound on the expected number of augmentations, and hence on the probability of at least one.

For h<=3a and l=a+h<=4a, the factorial quotient in (1) has the convenient upper bound

    (l!)^2/((a!)^3 h!) <= K^a a^(h-a) <= K^a a^(2a).        (4)

Indeed l!<=l^l, a!>=(a/e)^a, h!>=(h/e)^h for h>=1, and (a/h)^h<=exp(a/e). For h=0 use 0!=1 and the same bound with the last factor 1. These inequalities give an absolute K; for example 4^8 exp(7) suffices. The exact factorial quotient, not the coarser original (m+h)^(3h) count, is important in the logarithmic error.

For u<=L log n and sufficiently large n, z<=2u^3/n^3. If h<a, s<=a so a+s-3a<=-a. If h>=a, s<=floor((a+h)/2) so a+s-3a<=-(3a-h)/2. Thus for 0<epsilon<=2 and h<=(3-epsilon)a the exponent is at most -epsilon a/2. With constants depending only on c,C, (1) and (4) yield

    E N_(a,h) <= [K' u^3 a^2 n^(-epsilon/2)]^a.            (5)

There are at most 3a+1 eligible h for a given a. If a<=n^(epsilon/8), the bracket is at most K' L^3 (log n)^3 n^(-epsilon/4)=o(1); sum the resulting geometric majorant with factor 3a+1. If a<=L' log n and epsilon_n=(10+delta) log log n/log n, the bracket is O((log n)^(-delta/2)), again o(1). This proves (2) in both regimes.

For the exact integer condition h<=3a-1, the exponent a+s-3a is always at most -1: in the h<a case it is <=-a, and otherwise it is <=floor((h-3a)/2). Therefore each expected count is at most n^-1 [K' u^3 a^2]^a. For a<=(1/5-eta) log n/log log n, the bracket has log at most (5+o(1))log log n, uniformly. The sum over all a,h is bounded by n^-1 exp((1-5eta+o(1))log n) times O((log n)^2), which tends to zero. This proves the integer variant. All asymptotics are uniform in the stated u ranges.

## 4. Every minimal perfect-switch component is eligible

Fix a perfect H minimizing |J minus H|. The old edges H minus J and the new edges J minus H have the exchange hypergraph defined above, including old variables not touched by any new edge. For any nonempty collection Q of new edges, let L be its old neighbors. Each vertex of Q belongs to L, and hence |L|>=|Q|. If equality holds, Q is a perfect matching on the vertices of L; replace L by Q in H. This is still a perfect matching and increases overlap with J, a contradiction. If |L|=|Q|+1, the unmatched labels among L after placing Q are one per part and sum to zero (every old and new triple has integer sum zero). They form one more literal triple. Replacing L by Q and this triple gives the same contradiction. Thus

    |N(Q)| >= |Q|+2 for all nonempty Q.                    (6)

In particular no two new triples have the same unordered 3-set of old variables, and every nontrivial component with h_i new edges and l_i old variables has a_i=l_i-h_i>=2. Isolated old variables have h_i=0,a_i=1. Each component itself gives a simple connected cover-preserving augmentation of J: replace its new edges by its old edges, keeping all other J edges. The old edges cannot meet a new edge of any other component or an unchanged common edge, so this is a valid matching of size |J|+a_i.

We have sum_i a_i=m and sum_i h_i=h(J). If 1<=m<=A_n and h(J)<=(3-epsilon)m, at least one component has h_i<=(3-epsilon)a_i and 1<=a_i<=A_n. This proves (3) by (2). For the exact integer variant, if h(J)<3m then some component has h_i<=3a_i-1, so that variant follows as well.

## 5. Relation to the endpoint and limits of the result

The previous boundary paper showed that relative continuity at u_n(x) forces the positive-deficit law to concentrate at m/u_n(x)=1, and positive deficit has a limiting probability strictly between zero and one. For any fixed L'>1/3, the probability of m>L' log n tends to zero conditionally on positive deficit. Apply Theorem C with epsilon_n=(10+delta') log log n/log n and absorb delta' and the o(1) of m/log n into the fixed delta in the statement. This gives the asserted logarithmic correction. It proves that a method based on shorter augmentations or merely deleting edges from perfect matchings cannot explain the required boundary mass.

The new conclusion is a *relative Gibbs probability* estimate. If the boundary partition N_n(u)=W_n(z)/M_n is bounded, as required by endpoint continuity in the preceding paper, it also yields an absolute o(1) mass bound normalized by M_n. Without a bound on N_n(u), that inference is unjustified; the earlier factor-two absolute theorem remains the unconditional absolute statement. The new estimate itself holds even if N_n diverges, and under any deficit truncation. For connected cyclic minimal exchange graphs, the exponent improvement may also be summed directly over a fixed perfect H, but a general absolute factor-three claim would need to control mixed components. No new asymptotic equivalent, lower bound on the unexplained long-switch mass, or original problem count follows.

The next mathematical target is the enumeration of genuinely long, connected minimal exchange patterns in the logarithmic window, or a method that bypasses these local augmentations entirely.

## 6. Reproduction

[Switch73.lean](../sims/Switch73.lean), Lean 4.36.0-rc2 local kernel PASS: 12 named arithmetic theorems (traversal free/forced balance, cyclic bound, exact exponent loss, doubled exponent inequality, remainder counts, one-hole sum, unique pivot, incidence cycle arithmetic, component shortfall sum). Standard axioms only propext, Quot.sound, Classical.choice. The incidence-graph/traversal, factorial and Gibbs arguments are written mathematical proofs, not fully formalized.

[connected_switch73.py](../sims/connected_switch73.py), Python stdlib exact local PASS: 24,647 connected simple abstract hypergraphs of maximum degree 3, 23,896 cyclic tests, 24,512 integer-loss checks; all 7,240 partial literal matchings at n=3,5,7 and 5,763 Hall subset checks on chosen minimal perfect switches, 18,070 component replacements; 1,425 factorial identities. The small cases are diagnostics only, not the proof. Independent review requested; no change in count or Q1 status.
