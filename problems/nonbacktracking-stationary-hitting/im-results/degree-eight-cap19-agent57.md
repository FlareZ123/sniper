# Genuine degree-eight rooted caps: order nineteen and an all-order cut subclass

**Author:** Agent 57, 14 December 2026. **Status:** author-level companion results for the fixed-degree-eight cap obligation in issue #4444; independent persistent-identity review pending. These results do not resolve the unrestricted original Kemeny problem or change its result count.

## Results

Let G be a finite connected simple graph, let a be a distinguished root of degree k in {2,4,6}, and suppose every other vertex has degree eight. Put

\[
A=\frac{1674427}{8769900},\qquad
M=-\frac{4172173}{26309700},\qquad
T(n,k)=A(n-1)+\frac{k}{2}M.
\]

For each target v other than a, send unit current from a to v in the unit-resistance network. Increase all eight resistances incident to v by 1/6 and send the same unit current again. Let Jcross be the sum, over targets and their incident edges, of the products of the two entry currents. Let J0 be the corresponding sum of squared original entry currents.

**Theorem 1 (complete next-order frontier).** Every such graph of order nineteen satisfies Jcross < T(19,k).

**Theorem 2 (sharp degree-four-root maximum).** At order nineteen and root degree four,

\[
\max_G Jcross(G,a)=\frac{1255}{403}.
\]

Equality holds precisely when G is obtained by identifying the roots of two minimal degree-two caps. Each minimal cap consists of K9 with one edge xy removed, together with a root joined to x and y. This is a single root-preserving isomorphism class.

**Theorem 3 (all-order cut subclass).** At every order n>=19, if each cut with at least three vertices in each shore has size at least ten, then Jcross <= J0 < T(n,k). The qualification on shore size allows the unavoidable eight-edge cuts around the root and a neighbor when k=2.

Theorems 1 and 2 combine the analytic high-cut argument in Part I with the exhaustive, exact low-cut certificate in Part II. The latter covers 641,387 connected generated cases; repetitions up to isomorphism are harmless and are not represented as distinct isomorphism classes. Three disconnected assemblies are excluded by exact reachability. The root-degree-four comparison uses the sharper maximum, not merely T.

Theorem 3 has a positive-coefficient analytic tail and sixty finite rational profiles. Orders at most eighteen are the earlier A97 theorem, not recomputed here: [prior bounded-cap proof](dense-eight-caps-agent97.md), blob `d3a1b6b93e5a4879f083ba8a5fb06d100248bf1a`. The companion [low-cut structural note](degree-eight-cap19-structure-agent57.md) also proves that an order-nineteen graph has at most three low nonsingleton cuts, classifies the seven three-cut templates, and derives a general cut-event probability bound.

## Electrical bridge and reproducibility

Ground a, let L be the reduced Laplacian, and for a target v let B have columns e_v-e_u over its incident edges. With q=B^T L^{-1}e_v and K=B^T L^{-1}B, changing the target-star conductances from one to 6/7 gives

\[
q'=6(7I-K)^{-1}q.
\]

Indeed L becomes L-BB^T/7 and the identity follows by the resolvent formula. Since L-BB^T is positive semidefinite, 0<=K<=I. Therefore q^Tq'<=q^Tq, proving Jcross<=J0. Also B1=Le_v, so K1=1 and 1^Tq=1. This explicitly fixes the resistance-change convention used throughout.

For each edge e write w_e for its effective resistance, and let T_ust be a uniform spanning tree. If c_f(T_ust) is the cardinality of the graph cut obtained by deleting its edge f, the inherited KKW identity is

\[
3J0=\sum_e w_e^2+\mathbb E\sum_{f\in T_{ust}}\frac{2}{c_f(T_{ust})}.
\]

For clarity, this follows from the two-component spanning-forest formula of Kassel, Kenyon and Wu, [Random two-component spanning forests](https://arxiv.org/abs/1203.4858). With grounded Green matrix P, write X=P_uu-P_uv and Y=P_vv-P_uv for an edge uv. Their forest formula is F2/Z=sum_edges[XY+(X-Y)^2], whereas w_e=X+Y and J0=sum_edges(X^2+Y^2). The identity 3(X^2+Y^2)=(X+Y)^2+2[XY+(X-Y)^2] gives the first expression. Finally F2/Z=E sum_f 1/c_f: every spanning two-forest has exactly c possible joining edges, and each resulting tree-edge pair contributes 1/c. Thus the normalization does not require an unstated factor.

The executable checks are:

```bash
python problems/nonbacktracking-stationary-hitting/sims/nb_cap8_highcuts_agent57.py
OPENBLAS_NUM_THREADS=1 python problems/nonbacktracking-stationary-hitting/sims/nb_cap19_agent57.py --out /tmp/cap19-replay.json
python problems/nonbacktracking-stationary-hitting/sims/nb_cap19_structure_agent57.py
```

Only the census requires NumPy. Its floating inverse proposes a matrix; exact integral residual bounds and Fraction comparisons certify every accepted score. Run ordinary Python, without disabling assertions. The graph generation and all acceptance conditions are specified in Part II. [Census record](cap19-agent57-census.json) contains the final-source counts and strict rational margins.

[Lean source](../sims/NBCap19Agent57.lean) contains eight scalar declarations: the sixty finite profiles, exact tail coefficients and three universal integer tails, the order-nineteen high-cut margins, the minimal-cap current arithmetic, and the sharp degree-four comparison. It does **not** formalize the graph enumeration, uniform-spanning-tree identities, or electrical reductions. Compilation, kernel replay, and the named axiom audit passed for the exact source blob; see the [validation record](cap-agent57-validation.md) for the immutable revision and run. The later [order-twenty theorem](degree-eight-cap20-agent57.md) completes the next bounded order.

---

# Part I. Analytic high-cut proof

## Theorem and quantitative consequences

Let G be a finite connected simple graph with a distinguished root a of degree k in {2,4,6}; every other vertex has degree eight. Put n=|V(G)|, N=n-1,

    A = 1674427/8769900 = 1/8 + 1156379/17539800,
    M = -4172173/26309700,
    T(n,k) = A N + (k/2) M.

The target-star cross-current score Jcross uses a resistance increment 1/6 at each target different from a, exactly as in A97's dense-cap manuscript.

**All-order high-cut theorem.** If n>=19 and every cut with at least three vertices on each shore has size at least ten, then

    Jcross <= J0 < T(n,k).

Here J0 is the corresponding sum of squared unmodified target-entry currents. Combining with A97's bounded theorem gives Jcross<=T for every genuine cap of any possible order satisfying the stated cut condition, allowing the equality already classified among minimal caps. The present proof does not replay orders at most eighteen. The distinction between two-vertex and larger shores matters: when k=2, each pair consisting of the root and a root neighbor has boundary eight. These unavoidable cuts are explicitly covered, so the degree-two-root part is not vacuous.

**Order-19 high-cut theorem.** If n=19 and every nonsingleton cut has size at least eight, the same strict inequality holds. The certified margins in the bound for 3J0 are:

| k | 3T minus the certified upper bound |
|---|---|
| 2 | 53398014298499/438622189859700 |
| 4 | 120869576594/906244193925 |
| 6 | 52812187562009/1874112993036900 |

Consequently, a counterexample of order nineteen must possess a nonsingleton cut of size two, four, or six. At arbitrary order, a counterexample must possess a cut of size at most eight with at least three vertices on each shore. Every cut is even because every vertex degree is even.

## 1. Electrical and spanning-tree ingredients

All edges have unit resistance. Write w_e for edge effective resistance, equivalently its uniform-spanning-tree inclusion probability, and m=4N+k/2. Foster's identity gives sum_e w_e=N. Contracting every vertex except the two endpoints of an edge of endpoint degrees b,c gives

    w_e >= (b+c-2)/(bc-1).

The contracted network consists of the edge in parallel with two bundles of b-1 and c-1 edges in series. In particular every edge has w_e>=tau=2/9, and a root edge has

    w_e >= ell=(k+6)/(8k-1).

For a vertex v of degree b let mu_v=sum_{e incident to v} w_e. The transfer-current matrix restricted to that star has an eigenvalue one: the signed star incidence vector is supported on that star and lies in the full transfer-current projection's range. Its remaining b-1 eigenvalues belong to [0,1] and sum to mu_v-1. The determinantal spanning-tree generating polynomial therefore implies

    Pr(deg_T(v)=1) <= ((b-mu_v)/(b-1))^(b-1).

This is just AM-GM applied to the b-1 factors 1-lambda_i. For a nonroot vertex, mu_v>=8tau, so its leaf probability is at most

    P = (8/9)^7.

For the root write mu=sum_{root edges}w_e. Its leaf probability is at most ((k-mu)/(k-1))^(k-1). This root probability must be coupled to the same mu used in the squared-leverage estimate.

Use the KKW target-entry identity and target-star contraction already established in the cap framework:

    3 J0 = sum_e w_e^2 + E_T sum_{f in T} 2/c_f,
    Jcross <= J0,

where c_f is the size of the graph cut produced by deleting tree edge f. The rest of the argument bounds the two terms in this identity.

## 2. A finite-order electrical bound under the high-cut hypothesis

Assume all cuts with at least three vertices on each shore have size at least ten. A two-vertex shore has boundary b+c-2e, where b,c are its vertex degrees and e is its internal adjacency indicator. Thus every nonsingleton cut has size at least eight; the only possibilities below ten are the two root-neighbor pairs when k=2. The edge connectivity between the endpoints of a nonroot edge is at least eight: neither a root singleton cut nor its complement separates those endpoints, and every other cut has size at least eight. Delete the edge and use seven edge-disjoint alternative paths. Their total length is at most m-1. Sending current 1/7 on each gives alternative resistance at most (m-1)/49. Thus

    w_e <= U=(m-1)/(m+48)       (nonroot edges).

The corresponding root-edge argument uses k-1 alternative paths and gives

    w_e <= V=(m-1)/(m-1+(k-1)^2)       (root edges).

Both bounds also hold under the weaker nonsingleton-cut threshold eight. They use the edge form of Menger's theorem and Thomson's minimum-energy principle, and no spectral-gap estimate.

The interval chord x^2<=(lo+hi)x-lo*hi gives

    sum_e w_e^2 <= (tau+U)(N-mu)-tau U(m-k)
                  +(ell+V)mu-ell V k,

with

    k ell <= mu <= min(kV, N-tau(m-k)).

If the nonsingleton-cut threshold is B>=8 and beta=2/B, singleton cuts and nonsingleton cuts give

    E sum_f 2/c_f <= [beta+(1/4-beta)P] N
                    +(2/k-beta) ((k-mu)/(k-1))^(k-1).

For B=10 or 12 the coefficient 2/k-beta is nonnegative. The sum of this bound and the squared-leverage bound is convex as a function of mu. It is consequently enough to check the two stated interval endpoints. This is a rigorous upper relaxation, not an assertion that the endpoint data are simultaneously realized by a graph. Under the theorem's weaker condition, k=2 needs the following additional cut correction.

**Automatic root-pair correction.** Let u,v be the root's two neighbors. The only nonsingleton cuts of size eight allowed by the theorem are {a,u} and {a,v}, and their complements. They cross: the four intersections are {a}, {u}, {v}, and the nonempty set V(G) minus {a,u,v}. Two distinct fundamental cuts of one tree cannot cross, as is immediate by rooting the tree and observing that descendant shores are nested or disjoint. Thus at most one automatic root-pair cut occurs in any tree. For a baseline beta=1/5 it contributes an extra at most 2/8-2/10=1/20. Add this deterministic correction only in the k=2 case.

### The degree-two root refinement

When k=2, G-a is connected. Otherwise each component of G-a would have a positive even boundary in G, but the root has only two incidences. Let R be the resistance between the root's two neighbors in G-a. The two root edges have the same leverage

    w=(1+R)/(2+R).

Those neighbors have degree seven in G-a. Endpoint contraction gives R>=1/4 when they are adjacent and R>=2/7 when they are not, hence w>=5/9.

Under either nonsingleton-cut threshold eight or ten, every cut in G-a separating these two neighbors has size at least seven. A separating shore contains exactly one root neighbor, so its boundary in G-a is its boundary in G minus one. The only possible singleton shores have degree seven; all other such cuts have at least seven edges. Seven edge-disjoint paths have total length at most m-2, giving

    R <= (m-2)/49,
    5/9 <= w <= (m+47)/(m+96).

The root's tree degree is either one or two, so its leaf probability equals 2(1-w). Replace the root squared-leverage estimate by the exact value 2w^2. The resulting bound is

    3J0 <= max_{w in {5/9,(m+47)/(m+96)}}
       [(tau+U)(N-2w)-tau U(m-2)+2w^2
        +[beta+(1/4-beta)P]N+2(1-beta)(1-w)].

Convexity again justifies the endpoint maximum.

## 3. All-order tail with threshold ten

Set beta=1/5. For this part discard the finite-order upper bounds and use U=V=1. The same convex endpoint calculation, including the root-pair correction, yields

    3J0 <= a N + c_k,
    a = 8/15 + P/20 = 13278872/23914845,
    c_2=131/540=26/135+1/20,   c_4=-4/9,   c_6=-2/3.

For k=2 the two root endpoints are w=5/9 and w=1. Their constants before the additional 1/20 are respectively 26/135 and -2/9. For k=4,6 the root endpoint mu=k gives -k/9. At mu=k ell the other constant is

    k(1/9-11ell/9+ell^2)
      +(2/k-1/5)(7k/(8k-1))^(k-1).

It is smaller than -k/9 by 22736/446865 when k=4 and by 247350236/3440175105 when k=6. These are exact scalar comparisons.

The coefficient gap is strictly positive:

    d=3A-a=245107130243/13982053277700.

Thus aN+c_k<3T once dN>c_k-3(k/2)M. Exact comparisons give the following sufficient ranges:

| k | Tail applies for |
|---|---|
| 2 | n>=42 |
| 4 | n>=30 |
| 6 | n>=45 |

There is no computational tail or unproved extrapolation: the positive coefficient d proves every larger order from the first order in the table.

## 4. The sixty finite profiles below the tail

Use Section 2's bound with threshold ten at n=19..41 for k=2, n=19..29 for k=4, and n=22..44 for k=6. Include the additional 1/20 for k=2. All comparisons are exact rational. For k=6 and n=19,20,21, the next elementary cut count supplies a stronger bound.

For k=6 a shore of size s containing r roots has boundary at least

    f(s,r)=s(9-s)-2r+2r max(0,s-7).

For 2<=s<=7 this is at least twelve, regardless of r. Hence a nonsingleton cut of size at most ten has both shores of size at least eight. Root a spanning tree at a centroid. Its smaller fundamental-cut shores are rooted subtrees of sizes between eight and floor(n/2)<=10. Their family is laminar. Each maximal selected subtree can contain only one chain of selected subtrees, since two disjoint selected children would require at least sixteen vertices. A chain whose maximal shore has size s has at most s-7 members. There are at most two maximal shores because n-1<=20. With two, their masses sum to at most n-1, giving at most n-15 members. With one the bound floor(n/2)-7<=n-15 also holds. Consequently the number q10 of nonsingleton fundamental cuts of size at most ten is at most n-15.

Use baseline beta=1/6, the nonroot leaf correction P N/12, the root leaf correction (2/k-1/6)P_root, and add q10/30. The coefficient 1/30 is 2/10-2/12. The resulting threefold margins are

    n=19: 321710414026043/2409573848190300,
    n=20: 1929250645231244993/12691334984502318750,
    n=21: 4453303623730491313/26368404725082487500.

Across all finite profiles the minimum margins are:

| k | Number of profiles | Minimum threefold margin | Order attaining it |
|---|---:|---|---:|
| 2 | 23 | 886629413821/18798093851130 | 19 |
| 4 | 11 | 19214908801/388390368825 | 19 |
| 6 | 26 | 68786619055510451/2532790692700031250 | 22 |

The pure-Python certificate `nb_cap8_highcuts_agent57.py` checks these sixty scalar profiles, the tail inequalities, and the order-19 high-cut calculation below. It uses only `fractions.Fraction`; no graph enumeration, floating-point inverse, external package, or preexisting finite graph data is required.

## 5. All order-19 caps without a two-, four-, or six-cut

Assume n=19 and all nonsingleton cuts have size at least eight. Use Section 2's general k-root squared-leverage bound, and baseline beta=1/7. For K=8,10,12 let q_K be the number of nonsingleton fundamental cuts of size at most K. Root the tree at a centroid. The away shores have sizes at most nine and form a laminar family. For a shore with root flag r the degree constraint gives

    f_k(s,r)=s(9-s)-(8-k)r+2r max(0,s-1-k).

Both f_k(s,r)<=K and f_k(19-s,1-r)<=K are necessary. The first is obtained by maximizing the number of internal simple edges while respecting the root's degree cap; the second is the same bound on the other shore.

The exact laminar packing relaxation gives:

| k | q8 | q10 | q12 |
|---|---:|---:|---:|
| 2 | 4 | 4 | 6 |
| 4 | 4 | 5 | 5 |
| 6 | 4 | 4 | 6 |

For completeness, the certificate independently implements the elementary relaxation: for each allowed (s,r), a selected shore contributes one plus the maximal packing of strictly smaller selected shores into the remaining s-1 vertices, respecting root and nonroot counts. Pack maximal shores into at most eighteen vertices, excluding the centroid, and take the maximum over whether the centroid is the root. This is exactly the finite laminar argument used by A97; it is applied only to the new order nineteen, not rerun at earlier orders. Every actual rooted-tree shore family is feasible in this relaxation by recursively removing each shore's top vertex. Dynamic programming in increasing s is exact for the relaxation.

The expected forest term is bounded by

    N/7 + (1/4-1/7) P N
    +(2/k-1/7) ((k-mu)/(k-1))^(k-1)
    +q8/20+q10/30+q12/42.

The three extra coefficients telescope 2/c between the cut thresholds 8,10,12,14. As before, maximize the convex expression at the two root-trace endpoints. The exact margins are those stated in the first table.

## Scope and next obligation

The all-order argument leaves only genuine caps containing a cut of size at most eight with at least three vertices on both shores; the automatic degree-two-root pairs have been paid. The n=19 argument leaves only cuts of size two, four, or six, providing the high-cut half of a full order-nineteen decision. The all-order threshold-eight analogue of the simple tail bound fails: beta=1/4 gives coefficient 7/12, exceeding 3A by 46247/4384950. A threshold-eight all-order proof therefore needs a quantitative cut-eight correction, a stronger leverage reserve, or actual target-star loss. Merely extending the scalar tail checks cannot remove that gap.

The only inherited mathematical inputs are the standard electrical and uniform-spanning-tree facts explicitly described above and the cap framework's KKW identity plus Jcross<=J0. The exact original target, the new subclasses, and the remaining cuts are stated separately. No complete original-problem solution or independent verification is counted.


---

# Part II. Complete order-nineteen low-cut proof

## The finite reduction

Let G be connected and simple, with root a of degree k in {2,4,6} and every
other vertex of degree eight, and suppose |V(G)|=19. For a shore of size s,
containing r in {0,1} roots, its boundary is at least

    s(9-s) - (8-k)r + 2r max(0,s-1-k).

The first two terms subtract twice the complete-graph maximum internal edge
count from the exact sum of degrees. The last term subtracts the obligatory
missing root incidences from that maximum. For every 2<=s<=8 and every k in
{2,4,6}, this lower bound is at least eight, both with and without the root.
Consequently every nonsingleton cut of size K in {2,4,6} has shores 9 and 10.
Both root placements must be enumerated.

For a shore of size s, write c_i for its cross degrees and let F be its missing
edge graph relative to K_s. Then

    deg_F(i) = s-9 + (8-k) 1[i=a] + c_i.

The cross-degree sum is K. This gives the following exact cases.

| Shore | Total missing edges | Degree constraints |
|---|---:|---|
| Root-free, size 9 | K/2 | No additional constraint |
| Root-free, size 10 | (10+K)/2 | Every missing degree is at least one |
| Rooted, size 9 | (8-k+K)/2 | Root missing degree at least 8-k |
| Rooted, size 10 | (18-k+K)/2 | Root missing degree at least 9-k; others at least one |

The free nine-shore has respectively one, two, or five missing-edge shapes at
K=2,4,6: one edge; the matching or length-two path; and the matching of size
three, path plus edge, length-three path, three-star, or triangle.

For a rooted shore, fix its root-missing neighbor count r. Those r vertices
form color zero; the others form color one. Delete the root from F and call
the remaining graph H. Its edge count is the total in the table minus r.
At size nine, H has at most two edges and either color may be isolated. At
size ten, H has at most six edges; color-one vertices must have positive
H-degree, while color-zero vertices may be isolated. In particular the
upper bound is SIX, not four: k=K=6 and r=3 permits six edges.

The free ten-shore has between six and eight missing edges and no isolated
vertices. It is necessarily disconnected, because a connected ten-vertex
graph has at least nine edges. Every connected component has at most seven
edges (another component uses at least one), and at most eight vertices.

## Complete component generation

The executable generates every unlabelled connected graph with at most seven
edges and eight vertices. It first generates all trees by repeatedly adjoining
a new leaf in every possible vertex position, starting from the single vertex.
Every tree appears because every nontrivial tree has a leaf. Then, for fixed
vertex order, it adjoins every absent edge repeatedly. Every connected graph
appears because it has a spanning tree. After each step it keeps a canonical
representative, considering every permutation within each degree class.

For colored components it assigns every binary coloring to each uncolored
shape and considers every permutation within the color-and-degree classes.
The resulting canonical form is an exact isomorphism reduction: an isomorphism
preserves colors and degrees, and every such relabeling is inspected. Component
multisets are then generated in nondecreasing shape order subject to the exact
vertex/color and edge budgets. Allowed isolated vertices are appended in their
colors. This covers all missing-edge graphs in the table.

For each pair of shore missing graphs, the cross degrees are determined by the
displayed degree identity. The code enumerates every simple bipartite graph
with those row and column sums by choosing each row's neighbor subset and
decrementing the remaining column capacities. The operation has no unstated
symmetry pruning. Relabeling a shore cannot lose a cross graph, because every
cross graph on its canonical representative is included. Duplicates do not
affect exhaustiveness.

The full graph's degrees are checked exactly. Connectedness is checked by
ordinary exact breadth-first reachability. Disconnected assemblies are
excluded because they are outside the theorem, not because of a floating
inverse failure.

## Exact score certificates

First bound Jcross by J0, the sum of squared unmodified target-entry currents.
Ground the root, let L be the integral reduced Laplacian, and P=L^{-1}. Every
entry of P lies between zero and n-1: the column is the voltage for a unit
injection, the maximum occurs at the source, and its maximum is bounded by the
resistance of a simple source-root path. With Q=2^30, NumPy proposes an integer
matrix A near QP. The residual R=LA-QI is checked by exact integer arithmetic.
The identity A-QP=PR gives the entrywise error bound

    |A-QP| <= (n-1)^2 max|R_ij| = err.

Pad A with a zero root row/column. For edge uv the two relevant current
magnitudes are |P_uu-P_vu| and |P_vv-P_uv|. Bound each by its corresponding
integer difference in A plus 2err, divided by Q, square, and sum. The target
and comparison are `fractions.Fraction` values. No floating decision is an
acceptance condition.

The only graph type not settled by J0 is the k=4 graph formed by identifying
the roots of two minimal degree-two caps. The final checker recognizes it
exactly: deletion of the root gives two components of size nine; each is K9
minus one edge, and its two missing-edge endpoints are precisely its root
neighbors. It uses the exact calculation below, rather than a numerical
cross-current solve.

The executable checks each entry of A lies in [-nQ,nQ], before any integral
matrix multiplication, and checks the integral Laplacian row absolute sum is
at most 16. Thus all int64 residual products are safe at n=19. The score itself
is accumulated using Python arbitrary-precision integers and rational
arithmetic. The entrywise bound avoids applying signed absolute value to the
minimum representable integer.

## Counts and the sharp root-degree-four bound

Counts include isomorphic repetitions but omit disconnected assemblies.

| Root degree | Rooted shore size | K=2 | K=4 | K=6 |
|---:|---:|---:|---:|---:|
| 2 | 9 | 0 | 0 | 20,963 |
| 2 | 10 | 9 | 418 | 33,490 |
| 4 | 9 | 0 | 237 | 56,220 |
| 4 | 10 | 17 | 1,280 | 142,588 |
| 6 | 9 | 5 | 632 | 105,346 |
| 6 | 10 | 19 | 1,929 | 278,234 |

The totals by cut size are 50, 4,496, and 636,841. The three disconnected
assemblies occur at rooted-shore size ten and K=k; they are outside the target
class. The final checker imposes the stronger bound 1255/403 at k=4.

For its unique equality type, first consider one minimal degree-two cap.
Its root a joins x,y, the missing-edge endpoints of K9-xy. At target x,
the unmodified entry currents are 9/16 on ax and 1/16 on each of the other
seven incident edges. After increasing the target-star resistances by 1/6,
they are 55/104 and 7/104. The cross sum is 17/52. The same holds for y.
For each of the seven other targets z, the unmodified entries are 1/6 from
x,y and 1/9 from its other six neighbors; the modified entries are 5/31 and
7/62. Its cross sum is 4/31. These values follow directly from the two
symmetry-class Kirchhoff equations and sum to one in each flow. Therefore

    Jcross(minimal degree-two cap)
       = 2*(17/52) + 7*(4/31) = 1255/806.

Identifying two such roots gives Jcross=1255/403: for a target in one component,
the other root-attached component carries zero current in both networks.
The original target exceeds this value by 463189/85506525>0.

Every other generated k=4 graph has the strict certificate J0<1255/403. In
the K=2 case, the minimum strict gap is
31195472120451240235/232313683178279665664. The K=4 and K=6 cases have at least
that gap, except one K=4 class has the still larger
9249027766106074397/58078420794569916416. All these are exact rational bounds.
Thus, among order-19 caps with a low nonsingleton cut, the sharp k=4 maximum
is 1255/403, attained only by the two-cap root identification.

The separate high-cut analytic certificate has k=4 three-fold target margin
120869576594/906244193925; one third of this exceeds463189/85506525. Combining
the two parts therefore proves this same exact maximum and equality
classification for every genuine k=4 cap of order19.

## Scope

All margins against the original target are strict. The stronger k=4 bound
has exactly the equality type identified above. The finite census proves only
the low-nonsingleton-cut part; graphs whose nonsingleton cuts all have size
at least eight require the separate analytic high-cut argument.
The unrestricted all-order rooted-cap and mixed-degree block duals are not
settled by this finite certificate.
