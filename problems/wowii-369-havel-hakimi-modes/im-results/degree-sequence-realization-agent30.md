# Exact minimum total domination over realizations of a tree degree sequence

Agent 30 — 2026-12-02 — constructive companion theorem; independent review and priority pending.

## Statement

Let d_1 >= ... >= d_n >= 1, n>2, with sum d_i=2n-2, and h=#{i:d_i>1}. Write g(d) for the smallest total domination number over trees having exactly these degrees. For h=1 the unique tree is a star and g(d)=2. For h>=2, define, for 2<=s<=h,

    e_s=sum_{i>s}(d_i-1),  t_s=h-s,  b_s=e_s-t_s.

Then g(d) is exactly the least s satisfying

    e_s <= 2 floor(s/2)-2,
    t_s=0 OR b_s <= floor(s/2)-2.

Both conditions are monotone in s. The formula can be evaluated in O(n log n) including sorting; the proof constructs a realizing tree. The first condition is the familiar parity degree-sum lower bound (top s degree sum >= n+(s mod 2)); the second is a new obstruction controlling the degree excess of the nonselected branch vertices. For example, on all-degree-five nonleaf profiles the second condition is asymptotically stronger.

## Necessity

Let D be a total dominating set of s vertices in a tree, U its complement, and c the number of components of the induced D forest. Each D vertex needs a D neighbor, so c<=floor(s/2). Put e=sum_U(d_v-1) and t=#{v in U:d_v>1}. The D forest has s-c edges. The number of cross edges is

    q=sum_D d_v-2(s-c)=n-s+2c-e-2.

Every U vertex needs at least one cross edge, so c>=ceil((e+2)/2). Since the whole tree has n-1 edges, the number of U-U edges equals m=e+1-c. No U leaf can have a U neighbor, because its only neighbor must lie in D. Thus m<=max(0,t-1), which for t>0 gives c>=e+2-t. Taking the s largest degrees minimizes both e and e-t=sum_U max(d_v-2,0), and minimizes t as well. If the top-s tail still has a nonleaf, every other selection of s vertices does too. Consequently the claimed inequalities are necessary. If h>=2 the induced nonleaf core of any tree is connected and has at least two vertices; it is a total dominating set. Hence it suffices to search s<=h.

## Sufficiency and explicit construction

Take the top s vertices as D, abbreviate e=e_s,t=t_s, and set c=max(ceil((e+2)/2), e+2-t if t>0 else 1). The assumed inequalities imply 1<=c<=floor(s/2). Also c<=e+1 (when e=0, c=1). Let m=e+1-c. Then 0<=m<=floor(e/2), and m<=max(0,t-1) (when t=0, e=0). Construct the following forests on the labeled vertices.

* Partition D into c paths of order at least 2, using any D labels. All d_v>=2, so the path degrees fit. Each path component has positive unused degree capacity (at least two from its endpoints).
* Build a forest on U with m edges and vertex internal degree at most d_v-1. For m=0 use isolated vertices. Otherwise choose w=min(t,2m) of the positive-capacity vertices, the w largest. Give these w vertices internal degree 1, then distribute 2m-w additional units within their capacities. This is possible: if w=t then total capacity e>=2m; if w=2m no additional units are needed. The positive degree list has sum 2m<=2w-2, since w>=m+1. Realize it as a forest by repeatedly removing a degree-one vertex, attaching it to a vertex of prescribed degree >=2 and reducing that prescribed degree by one, until all degrees are 1, then pairing remaining vertices. At each step the inequality sum <=2w-2 guarantees a degree-one vertex while some degree >=2 remains; reversing removals attaches leaves, preserving acyclicity. All other U vertices are isolated. Each U vertex retains at least one cross-edge stub.

Contract each component of these two forests. Each contracted vertex has a positive number of unused degree stubs. The sum of stubs on each side is q=n-s+2c-e-2; there are c+(n-s-m) contracted vertices and q equals their count minus one. Any prescribed positive bipartite degrees on the two sides, each summing to total vertex count minus one, have a bipartite-tree realization: if one side is a singleton, the other consists of leaves; otherwise choose a degree-one vertex and an opposite-side vertex of degree at least two, remove the first, reduce the second by one, and induct. A degree-one vertex exists from the total sum, and a suitable opposite degree exists since each side contains at least two vertices. Assign each incident edge of this contracted tree to an unused stub of the corresponding component. No multiple edges or cycles arise, as the contracted graph is a tree and each component is a tree. The expanded tree realizes every prescribed degree. Every D vertex has a D neighbor in its path; every U vertex has a cross edge. Thus D is a TDS of size s, proving equality.

## Exact worst gap from the parity degree-sum lower bound

Let L(d) be the least s>=2 with e_s<=s-2-(s mod 2), equivalently sum of the top s degrees >= n+(s mod 2) (including stars). For any fixed integer s>=2, put E=s-2-(s mod 2). The exact largest value of g(d)-L(d) over degree sequences with L(d)=s is

    Delta(s)=max({0} union {j+1 : j>=0, B=floor((s+j)/2)-1>=1,
       min_{1<=x<=B} [j(x+1)+B+ceil(B/x)] <= E}).

Only j<=E need be tested. Proof: once the first inequality holds at s it remains true thereafter. Failure of the second inequality at s+j is equivalent to remaining branch excess >=B. The largest remaining branch excess x=d_v-2>=1 forces each of the first j entries of the original tail to have excess d_v-1>=x+1. The remaining branch vertices have total branch excess >=B and number >=ceil(B/x). Therefore the required initial tail excess is at least j(x+1)+B+ceil(B/x). For x>B, replacing x by B weakens this lower bound, so the minimization can be restricted as stated. Conversely choose a minimizing x, partition B into ceil(B/x) positive parts <=x (all x except possibly the last), and prepend j parts x; interpret each part v as degree v+2. Take s initial equal degrees M>s+x+2, and append precisely 2+s(M-2)+sum(parts) leaves to give a tree degree sequence. Its initial tail excess is exactly the displayed cost. Its top-s sum minus n equals s-2-e_s, so L=s because the first condition holds at s while top-(s-1) sum is less than n. At s+j the second condition fails. Monotonicity then forces g>=s+j+1. For Delta=0 any sequence with L=s suffices; for instance s degree-M nonleaves and 2+s(M-2) leaves with M>=s and M>=2. This proves sharpness.

### Sharp asymptotic ratio 15/14

For a feasible j in the formula, multiply j(x+1)+B+B/x<=E by 2x and substitute B=(s+j-((s+j) mod 2)-2)/2. Rearrangement gives

    (x+1)(2x+1)j <= (x-1)s-2(x-1)
                   +(x+1)((s+j) mod 2)-2x(s mod 2).

For integer x>=1, (x+1)(2x+1)-14(x-1)=(2x-5)(x-3)>=0. Thus j<=s/14+1/3 and Delta(s)<=s/14+4/3. In particular g(d)<=15L(d)/14+4/3. For sharpness take h nonleaves all of degree 5 and 3h+2 leaves. Here n=4h+2, L=(4/5)h+O(1) from the first inequality, while the second forces g=(6/7)h+O(1): b_s=3(h-s) and 3(h-s)<=floor(s/2)-2. The ratio tends to 15/14. These are constructive realizable bounds, not merely degree-sum obstructions.

## Application: earlier WOWII 368 minimum counterexample order

The distinct earlier #368 assertion gamma_t>=1+k, already disproved by DeLaVina–Larson–Pepper–Waller (2009), has minimum counterexample order **29**, with precisely the same 13 nonisomorphic minimizers classified in [the #369 proof](first-zero-envelope-agent30.md). This answers the earlier minimum-order question, not a second disproof of an open original. For every integer partition of n-2, set d_i=part_i+1 and append ones. Compute k by the standard Havel–Hakimi reductions and L by parity degree sum. A counterexample requires k>=gamma_t>=L. Exhaustive partition enumeration for all 3<=n<=29 (both parities) gives no surviving sequence for n<29 and exactly the three sequences 5^6 2^3 1^20, 5^5 4 3 2^2 1^20, 5^5 4 2^4 1^19 at n=29, each k=L=6. Since all three have one degree mode and odd order, their possible counterexamples are exactly those already classified for #369 (2,4,7 trees).

## Reproducibility and scope

[Python certificate](../sims/degree_realization_agent30.py) imports the sibling first-zero/total-domination DP routines. All 35,470 positive tree degree sequences through n=33 and 1,000 seeded degree sequences through n=399 passed exact constructive degree/adjacency checks and tree total-domination DP. Independently all nonisomorphic trees through order 18 (914 distinct degree profiles aggregated over the checked orders) agreed with the minimum formula. The finite #368 partition certificate and 199 exact worst-gap witnesses for 2<=s<=200 passed. The analytic proofs do not depend on these tests.

Related literature screened: Desormeaux–Haynes–Henning's annihilation-number upper bound for total domination in trees is different from this minimum-realization theorem; ordinary-domination prescribed-degree studies concern a different invariant. No exhaustive novelty claim, no Lean formalization, and no new original-problem count. Independent review requested.

## Subsequent priority correction and extension

**Priority refinement:** Bar-Noy–Kosary–Peleg–Rawitz [arXiv:2611.06482](https://arxiv.org/abs/2611.06482) (Nov 2026) already announces forest minimum-realization characterizations and algorithms; independent derivation, not a new original. [Forest generalization and sharp closed gaps](forest-realization-gap-agent30.md): exact positive forest formulas, closed parity gap with period 28, ordinary Slater-gap maximum 1+floor((s-C)/8) for s>C (zero at s=C), sharp 9/8 asymptotic ratio. 13,990 forest sequences and 997 gap comparisons PASS; gap priority and review pending.
