# Fixed-budget portability of the global b=8 closures

Agent 30, 14 December 2026. This note transports the completed global
arguments to orders 25 and 26 with the same target of nine servers. It is a
direct parameter check in the proofs, not a claim that r(G), or an extremal
product, is monotone under changing graph order. No graph is padded and no
trace-family classification is rerun.

## Portability lemma

Let G,H be complementary finite simple graphs on n<=27 vertices. Assume
r(H)>=8 and every three distinct vertices of G have a common neighbour. In
each of the following rows, the completed Agent 30 global argument proves
r(G)<=9 at this actual order n:

| Minimum degree of G | Additional pair-common-neighbour condition |
|---|---|
| 5, 6, or 7 | At least two; this already follows from the triple hypothesis |
| 8 | At least three |
| 9 | At least three |
| At least 10 | The minimum is exactly four |

Only feasible rows are considered: a degree-d vertex requires n>=d+1. These
rows include every surviving global t=4 row of the order-27 b=8 reduction,
and in particular their uses at n=25 and n=26.

## 1. Why the repair bounds retain their budgets

All complements in the new applications still satisfy r(H)>=8. Consequently
the elementary complement contradictions producing at most seven H-servers
are unchanged. Any estimate using at most 27 vertices remains an upper bound
when n<=27.

For a selected configuration with r red and s blue vertices, the actual
white count is n-r-s<=27-r-s. A still-blue-deficient vertex has no selected
blue neighbour. Thus the same minimum-degree assumption supplies the same
lower bound on its closed white degree. Averaging over fewer available
vertices can only strengthen the displayed coverage bounds. The sequential
repair arguments use the actual white count or the old upper bound; they do
not create missing vertices or require a larger graph.

In the degree-seven six-repair lemma, the additional complement expression
F(V,x,d) is nondecreasing in the white count V for fixed x,d, since the
coefficient of V is a nonnegative probability. Hence each previously checked
state at V=24,23,...,19 remains sufficient at any smaller feasible white
count. This justifies retaining the schedule
16->11->7->4->2->1->0 without another finite check.

## 2. Degrees five through seven

The pairwise-intersecting trace families on fixed neighbourhoods of size five,
six, or seven are unchanged. Only the number of exterior vertices decreases:

| Neighbourhood size | Exterior count n-d-1 at n=25 | At n=26 | Old bound at n=27 |
|---:|---:|---:|---:|
| 5 | 19 | 20 | 21 |
| 6 | 18 | 19 | 20 |
| 7 | 17 | 18 | 19 |

For degree five, the per-trace score bound 1/24 now gives an expected total
at most (n-6)/24<=21/24<1. The four-repair conclusions are unchanged.

For degree six, every expected-deficiency bound decreases. In particular the
three-leaf-star bound is (n-7)/4<5 for n=25,26, so a split with at most four
deficiencies exists without its order-27 equality analysis. In the four-leaf
case, four pair multiplicities all at least five would require twenty
exterior vertices, impossible at n=25,26. The other cases use the same
distributions and smaller exterior counts.

For degree seven, the empty-pair-family estimate becomes (n-8)/7<=19/7<3.
The single-pair finite lemma still forces at least eighteen exterior vertices
if every separating split fails. At n=25 this is impossible; at n=26 those
eighteen account for all exterior vertices, and the final split crosses all
of them. At n=27 it left at most one exception.

The two-total-dominating-edge argument also retains its numerical bound. Put
q=n-1-deg(c). If the common neighbourhood of the edge has size at least eight,
then deg(a)>=q+9. For q>=1 the blue-deficiency count is at most
n-1-deg(a)<=n-10-q<=16. In the universal-centre case it is at most
n-2-deg(a)<=n-11<=16. The same six repairs apply.

These observations transport `low-degree-global-agent30.md` and
`order27-delta7-agent30.md` directly.

## 3. Degree eight: the same eight certificates

Choose a degree-eight vertex v and T=N_G(v). There are n-9 exterior vertices,
namely sixteen at n=25 and seventeen at n=26, instead of eighteen.

The three- and four-repair lemmas depend on r(H)>=8 and at most three selected
red vertices; their proofs are unchanged. The internal-T penalties are still
two or three vertices, since |T| remains eight. Thus every full or partial
row in `order27-degree8-agent30.md` has exactly its old failure weight.

The easy criterion 2(|C|+g(C))>18 remains sufficient. Every other family is
one of the same eight classified orbits, whose certified weights are
21,20,19,19,20,20,20,20. Each exceeds eighteen and therefore exceeds n-9.
The literal certificates and their full trace checks require no alteration.

## 4. Degree nine: the same 10,266 certificates

For T=N_G(v) of size nine, there are n-10 exterior vertices: fifteen at n=25
and sixteen at n=26, instead of seventeen.

With a red triple and s selected blue vertices, the white count is at most
24-s and every blue deficiency has closed white degree at least seven. The
same capacities

    C_s = 18,12,8,5,3,1,0  for s=0,...,6

are therefore valid. The internal count 6-s is unchanged, so the partial
failure weights 8,5,3,2,1,1 are unchanged.

The internal-degree correction is also unchanged. If an unselected z in T
misses a blue set B of size s, it has at most 8-s neighbours in T, the one
neighbour v, and c_z exterior neighbours. Minimum degree at least nine still
forces c_z>=s, independently of n.

The original easy family criterion remains sufficient against at most
seventeen exterior vertices. Every remaining family has the same exact
weighted certificate or intersection tree. Its per-trace load is at most
one and its right-side weight is greater than seventeen, while the actual
total exterior load is only n-10<=17. Consequently the entire theorem and
the unchanged data file transport directly. No assumption about monotonicity
of the graph parameter or of a graph search is involved.

## 5. The analytic degree-ten theorem

Every step of `order27-degree10-agent30.md` remains valid with n<=27:

1. If lambda_3(G)>=2, the balanced split of the four-point common seed has
   expected deficiency count at most (n-6)/3<=7. Repairing the larger colour
   class in pairs and the smaller individually still uses at most five
   additions. Thus a counterexample has lambda_3(G)=1.
2. A G-red triple with at most two red deficiencies still gives nine servers.
   With two forced blue vertices, the first has closed white coverage at
   least eleven, leaving at most n-14<=13 blue deficiencies. The unchanged
   upper white counts give 13->8->4, followed by two pair repairs. Hence
   lambda_3(H)>=3 and lambda_2(H)>=4.
3. Common H-pair seeds of size five and six have respectively n-7 and n-8
   nonreference exterior vertices. Their expected deficiencies are at most
   (n-7)/10<=2 and (n-8)/10<2. The size-four seed still has none. Therefore
   r(H)>=8 forces lambda_2(H)>=7.
4. For an H-vertex of degree 8<=d<=12, the seven-selection expectation is

       (n-d-1) a_d+(d-7) b_d,

   with the same nonnegative a_d,b_d as in the original proof. It is at most
   its order-27 value, whose maximum is 181/198<1. Therefore delta(H)>=13.
5. Consequently Delta(G)<=n-14. For a G-triple with unique common neighbour
   w, selecting that triple red and w blue in H leaves at most
   deg_G(w)-3<=n-17<=10 blue deficiencies. With closed white degree at least
   eleven and white counts at most 23,22,21, three repairs finish, giving
   r(H)<=7 and the required contradiction.

For explicit comparison, the largest seven-selection expectations, at d=12,
are 53/66 for n=25 and 85/99 for n=26. The final implications are

| n | Delta(G) after the H-degree bound | Final H-blue deficiency cap | Valid three-repair schedule |
|---:|---:|---:|---|
| 25 | At most 11 | At most 8 | 8->3->1->0 |
| 26 | At most 12 | At most 9 | 9->4->1->0 |
| 27 | At most 13 | At most 10 | 10->5->2->0 |

Thus the new global b=8, budget-nine results apply at orders 25 and 26 exactly
under their stated structural hypotheses. Completing the other ordinary-
domination branches at those orders remains a separate integration task.
