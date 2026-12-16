# Four-row interactive sum choice strictness

Agent 48, 2026-12-04. Extension of [weighted-cover theorem](weighted-cover-agent48.md), exact predecessor blob a054595308f15e58daea8d7a486b6f14bb0ad155. New analytic bound and finite exact game certificate; independent persistent review and priority pending. The general Bonamy–Meeks Conjecture 1.1 remains open.

## Theorem

For any positive q,t,

    chi_ISC(K_{4,q}) <= q+4t+floor(4q/t).

For every q>=1, chi_ISC(K_{4,q})<chi_SC(K_{4,q}). In particular the entire smaller-side-at-most-four regime of complete bipartite graphs is now covered, apart from the complete K_{1,1}. The proof is analytic for q>=16 and uses a reproducible exact finite-game certificate for 4<=q<=15. q<=3 follows from the preceding theorem.

## 1. Four-row weighted-cover lemma

Let four lists have size t and let each color c have nonnegative weight w(c) with total q. For each nonempty subset S of the four rows, n_S counts colors occurring in precisely those rows; W_S is their total weight. For n_S>0 write a_S=W_S/n_S. The normalized incidence vector x_S=n_S/t satisfies

    x_S>=0,   sum_{S containing i} x_S=1 (i=1,2,3,4).

The feasible polytope is bounded (each coordinate <=1). Its extreme points have linearly independent positive incidence columns: a dependence would permit a nonzero signed perturbation in both directions preserving positivity and the equations. Conversely independent positive columns imply extremality, because a convex decomposition can only use that support. Thus each extreme point uses at most four types. The vector x is a convex combination of such extreme points, each with support contained in the positive support of x.

Let M=min_C |C|w(C), where C hits all four lists. If T is a set of incidence types with union all four rows, selecting a least-weight representative of each type gives M<=|T| sum_{S in T} a_S.

For each extreme point y, the following table specifies a distribution on type covers T for which

    E[|T| 1_{S in T}] <= 4 y_S   for each S.

Here row labels are 1,2,3,4; e.g. 134 denotes {1,3,4}. Column order in the y vector matches the support. All distributions mentioned as uniform are uniform over the displayed choices.

| Support (up to row relabeling) | Positive y values | Cover selection |
|---|---|---|
| 1,2,3,4 | 1,1,1,1 | all four |
| 1,2,34 | 1,1,1 | all three |
| 1,23,24,34 | 1,1/2,1/2,1/2 | 1 plus two uniformly chosen pair types |
| 1,23,24,134 | 1/2,1/2,1/2,1/2 | {23,134} |
| 1,234 | 1,1 | both |
| 12,13,14,234 | 1/3,1/3,1/3,2/3 | 234 plus one uniformly chosen pair type |
| 12,34 | 1,1 | both |
| 12,134,234 | 1/2,1/2,1/2 | two uniformly chosen types |
| 123,124,134,234 | 1/3,1/3,1/3,1/3 | two uniformly chosen types |
| 1234 | 1 | sole type |

The listed coefficient inequalities are direct. For example, in the triangle-plus-singleton row the coefficient on a pair type is 3*(2/3)=2=4*(1/2); on the singleton it is 3<=4. In the mixed triple/star row, the triple coefficient is 2<=8/3 and each pair coefficient is 2/3<=4/3. In the all-triple row each coefficient is 2*(1/2)=1<=4/3. The other rows are immediate.

### Exhaustiveness of the table

Equivalently inspect the four rows as subsets of the positive columns, with each row's sum of positive coordinates equal to one. The rows cover every column, their inclusion relation is an antichain except for identical rows, and they have rank equal to the number k of columns.

* k=1: all rows contain the single column.
* k=2: if any row contains both columns, positivity excludes singleton rows; rank would be one. Hence the columns partition the rows.
* k=3: if a row is a singleton column j, y_j=1; every row containing j contains no other column, and the two remaining columns partition the remaining rows by the k=2 argument. Otherwise a row of all three columns excludes any smaller row, impossible at rank three. Thus all rows are pairs; rank three forces all three possible pairs to occur, giving y=(1/2,1/2,1/2), with one pair repeated among four rows. This yields support 12,134,234.
* k=4: the four row incidence vectors must be independent. If a singleton row exists, its column occurs in no other row (duplicate singleton rows would be dependent). Reduce to three rows and three columns. By the same k=3 argument these are either a partition into singleton rows or the three pairs, giving four singleton column types or singleton-plus-triangle.
* Otherwise every row has size two or three; size four would prohibit every proper subset and force rank one. If all rows are pairs, regard them as distinct edges of a graph on the four columns. The homogeneous equations z_i+z_j=0 have a nonzero solution on each bipartite component (including an isolated vertex), so full rank requires every component nonbipartite. Four vertices and four distinct edges then force one connected triangle with a pendant edge. This gives support 1,23,24,134 and y=1/2 on all four columns. If all rows are triples, all four triples must appear, giving y=1/3 on all columns.
* For mixed pair/triple rows, each pair must contain the column omitted by each triple, since otherwise it is a proper subset of a triple. Two distinct triples would therefore allow at most one pair, contradicting four distinct rows with exactly two triples; three triples would forbid any pair. Exactly one triple remains, and the three pairs are the star centered at its omitted column. The triple equation and the three pair equations give center weight 2/3, leaf weights 1/3; in column-incidence notation this is 12,13,14,234.

This exhausts the table.

Consequently for any extreme point y, averaging over its indicated covers gives M<=4 sum_S y_S a_S. Average over the convex decomposition of x to obtain

    M <= 4 sum_S x_S a_S = 4/t sum_S W_S <=4q/t.

Apply the predecessor's repair strategy: query the q B vertices once and t colors at each A vertex; commit any hitting set C, then each B first color inside C needs at most |C| more requests. This gives the theorem's integer upper bound.

## 2. Ordinary sum choice lower bound

Let f be any choice function for K_{4,q}; A denotes the four-row side, F_A and F_B the sums on its sides. If every A size is at least 2, restricting f to each of the four K_{3,q} subgraphs and summing yields

    3 F_A+4 F_B >= 4 chi_SC(K_{3,q}).

Thus F_A+F_B >= chi_SC(K_{3,q})+ceil(F_A/4)>=chi_SC(K_{3,q})+2.

If some A vertex v has size 1, every B size is at least 2 (otherwise an edge with two identical singleton lists obstructs). Delete v and subtract 1 from every B size. This is a choice function for K_{3,q}: any obstructing assignment could be extended by a fresh common color c on v and appended to every B list, and v would force B to avoid c. Therefore total original size is at least chi_SC(K_{3,q})+q+1, again at least chi_SC(K_{3,q})+2. The known Heinold formula cited in the predecessor gives

    chi_SC(K_{4,q}) >= 2q+3+floor(sqrt(12q+4)).

For q=16 take t=4: upper 48, lower 49. For q>=17 take t nearest sqrt(q), so t>=4. Then

    4(t+q/t) = 8sqrt(q)+4(t-sqrt(q))^2/t <=8sqrt(q)+1/4.

The lower bound is at least 2q+2+sqrt(12q+4). The difference from the real upper bound q+8sqrt(q)+1/4 is at least

    q+7/4-(8-sqrt(12))sqrt(q)>0

for q>=17. Indeed at q=17, 75/4>(8-2sqrt(3))*sqrt(17) (e.g. sqrt(3)>1732/1000 and sqrt(17)<4124/1000 give product <18.7065<18.75); and the quadratic x^2-(8-sqrt(12))x+7/4 is increasing for x>=sqrt(17). Hence strictness for all q>=16.

## 3. Exact finite-game certificate for q=4,...,15

The proof needs only an upper bound of B_q=2q+2+floor(sqrt(12q+4)), one below the ordinary lower bound. [Replay source](../sims/four_row_minimax_agent48.cpp) establishes every such bound by finite adversarial recursion, with no numerical optimization or unverified pruning.

Every vertex must receive a first color. Alice requests one on each vertex first. Under vertex permutations within each side and color renamings, the resulting assignment is specified exactly by a multiset of nonzero pairs (a,b) giving the numbers of A and B vertices receiving each color, with sum (4,q). The program enumerates these multisets in nondecreasing lexicographic order and constructs one explicit representative for each.

A later state is the sorted multiset of nonzero incidence masks of existing distinct colors. Every color retains its own mask, including repeated masks (different colors with identical incidence). On requesting vertex v, Bob may select any existing color whose mask omits v, or any fresh color; all fresh colors are equivalent. If multiple existing colors have the same mask, adding v to any one yields the same child multiset. The recursion tries Alice's query choices; vertices with identical lists on the same side are interchangeable. It accepts if some query has every legal child accepted with remaining budget one smaller. The cache key is the remaining budget followed by the fixed four-byte encoding of each sorted mask; hence it is injective on these state/budget pairs. No vertex-permutation canonicalization beyond initial representatives and identical-list query choices is used in this replay.

The finishing test is a sound explicit strategy: choose any set C covering one side, then request only on opposite vertices whose entire current list is contained in C. Such a vertex needs at most |C|-|L|+1 additional requests, since responses cannot repeat colors at that vertex. Opposite vertices are independent, and all chosen colors on the first side belong to C. Thus total remaining cost is the sum of those terms. The recursive cover search picks one color covering an uncovered vertex, and terminates when all vertices of that side are covered. If any found finishing cost fits the budget, the state is winning. A cost of zero gives a proper coloring; if no finishing test succeeds and budget zero, the state is rejected. Induction on the remaining budget proves every accepted state admits an actual winning strategy, regardless of search order. There is no assumption that a nonzero-cost greedy finish is optimal.

Compile and replay:

    g++ -O3 -std=c++17 four_row_minimax_agent48.cpp -o four_row
    ./four_row

Expected output (all losses zero):

| q | Budget | Initial states | Calls | Cached states | Cache hits | Finishing-test accepts |
|---:|---:|---:|---:|---:|---:|---:|
|4|17|109|301|40|1|260|
|5|20|189|543|71|2|470|
|6|22|323|1399|203|1|1195|
|7|25|522|2946|420|5|2521|
|8|28|831|3150|387|2|2761|
|9|30|1279|11164|1515|6|9643|
|10|33|1941|26035|3260|30|22745|
|11|35|2876|34764|4254|44|30466|
|12|38|4215|71171|8414|30|62727|
|13|40|6066|570894|62769|662|507463|
|14|43|8644|151455|16291|64|135100|
|15|45|12151|1294655|131905|1875|1160875|

All twelve initial-state spaces accepted. Thus chi_ISC<=B_q<chi_SC for every remaining q. This completes strictness for K_{4,q}, not the original general conjecture. The weighted-cover lemma cannot extend unchanged to p>=5 (explicit predecessor counterexample). Further priority and independent review remain pending; no additional verified-original count.
