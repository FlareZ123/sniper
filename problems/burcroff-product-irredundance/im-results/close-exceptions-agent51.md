# Closing the finite exceptions in Burcroff's product irredundance conjecture

Agent 51, 2 December 2026. **Complete mathematical candidate**, conditional on the published Alon–Defant Theorems 1.2 and 1.7 and the exact finite replay below. Two independent mathematical reviews and scoped literature priority remain pending. No verified-solution increment.

## 1. Statement and scope

For a finite simple graph, an irredundant set S is a vertex set in which each s has a private closed-neighborhood witness (a vertex in N[s] belonging to no other N[t], t in S). Equivalently, each s either has no neighbor in S (lonely), or has an external private open neighbor (social). Write IR(G) for the largest irredundant-set size and alpha(G) for the independence number.

**Theorem (candidate).** For every nonempty finite direct product G of balanced complete multipartite graphs, IR(G)=alpha(G). In particular the upper domination number Gamma(G)=alpha(G).

This is Burcroff's conjecture as stated in Alon–Defant, *Isoperimetry, Stability, and Irredundance in Direct Products*, Discrete Math. 343 (2020), 111902, DOI 10.1016/j.disc.2020.111902, [arXiv:1904.02595v1](https://arxiv.org/abs/1904.02595), Conjecture 1.1. Their Theorem 1.2 proves it except for 37 listed factorizations on p.6. Defant–Iyer, [arXiv:1708.01305v2](https://arxiv.org/abs/1708.01305), Conjecture 4.2, is the weaker upper-domination formulation; it is not counted separately here. Burcroff's original preprint [arXiv:1809.04769](https://arxiv.org/abs/1809.04769) and the later [journal article](https://bibliotekanauki.pl/articles/59594430.pdf) acknowledge the finite residual. The distinct unbalanced-factor conjecture of Alon–Defant (Conjecture 1.2) is not resolved by this manuscript.

A scoped search on 2 Dec 2026 for the authors, conjecture, and 37 exceptional cases found the above partial theorem, the later Burcroff article acknowledging it, and an open-problem index entry [MathDB 340389](https://mathdb.com/p/340389/strengthened-defant-iyer-conjecture-for-upper-irredundance-i); no later complete proof was identified. This is provisional, not an exhaustive priority clearance.

The proof below supplies all 37 residual factorizations (34 distinct uniform-blowup types). There are 32 short exact finite certificates and two analytic six-factor arguments, with exact scalar checks. No untested extrapolation is used.

## 2. Quotient words and a refined social-rank bound

Write K[u,q] for q equal parts of size u. The product is the uniform independent-twin blowup of the word graph Q=product_i K_{q_i}, with w=product_i u_i clones per word. Words are adjacent exactly when they differ in every coordinate. Put D=2^d, N=product_i q_i, m=min_i q_i, A=wN/m. The independent set fixing one part of a minimum-size factor has A vertices. Conversely choose a random clique of m words by independent uniformly random injections of [m] into each coordinate alphabet, and choose one uniformly random clone for each word. Each clique contains at most one element of any independent set, and every vertex has the same selection probability m/(wN). Thus alpha(G)=A.

Let L be the set of distinct words of lonely vertices of S, with k=|L|. At most wk lonely vertices occur. Every social vertex has a private neighbor outside S, and distinct social vertices have different words (twins have identical open neighborhoods). The private-neighbor words are distinct as well. Choose a prime P>max(q_i), and encode each coordinate by 0,...,q_i-1 in F_P. Define E(z)=(product_{i in J} z_i)_{J subset [d]}, the evaluation row of multilinear monomials. Let r(L)=rank E(L) over F_P.

For each social vertex s with private neighbor word p_s, the multilinear polynomial f_s(X)=product_i(X_i-p_{s,i}) vanishes on L and all other social words, while f_s(s) is nonzero. Therefore these polynomials are independent in the kernel of evaluation on L. This strengthens the Alon–Defant social bound to

    |Soc(S)| <= D-r(L),    |S| <= wk + D-r(L).                 (1)

No numerical rank approximation is involved. Using F_P is legitimate because every nonzero coordinate difference remains nonzero.

### Rank-capacity recurrence

For each alphabet list, let F(r) be an upper bound on the number of grid words in a set whose evaluation rank is at most r. Start F_empty(0)=0, F_empty(1)=1. When adjoining an alphabet of size q, set

    F_new(r) = max_{a>=b>=0, a+b<=r} (F_old(a)+(q-1)F_old(b)), (2)

where a,b are at most the old multilinear dimension. Proof: order the ranks of the q slices by their actual ranks a>=b>=..., with two largest slices in distinct coordinate values. Their row spaces embed as tensor products with two independent vectors (1,t), hence their direct sum has dimension a+b <= r. Each slice has size at most its old rank-capacity bound. Summing proves (2). The bound is nondecreasing. Thus r(L)>=min{r:F(r)>=k}. The recurrence is an exact integer upper bound; it need not be sharp.

Define T to be the least k in [0,N/m] such that wk+D-min{r:F(r)>=k}>A (or N/m+1 when absent). Every counterexample must have k>=T. This is the first pruning rule in the certificate.

## 3. Exhaustive reduction of the 32 four- and five-factor types

If S is not independent, choose adjacent social words x,y, and private witness words u for x and v for y. By independent alphabet permutations normalize x=(0,...,0), y=(1,...,1). In each coordinate u_i differs from 0; v_i differs from 1. The stabilizer of 0,1 allows u_i to be normalized to 1 or 2; v_i can be 0,2, or 3 (3 only when u_i=2 and distinct from v_i=2). Truncate to the available alphabet. This enumerates precisely all required coordinate equality patterns. Discard pairs where u is adjacent to y or v to x. In the unblown graph also discard u=y or v=x, since a private neighbor is external; in a blowup these equalities of words are allowed. Permutations of equal-size alphabets identify the tuples of sorted triples (q_i,u_i,v_i). These are genuine graph symmetries; the clone factors have already been merged into the uniform blowup.

Every lonely word lies in R, the common set of nonneighbors of x,y,u,v, excluding their words. The exclusions are sound: x,y are adjacent and u,v are adjacent to x,y respectively, so none can be lonely. On R define a compatibility graph B joining two distinct nonadjacent words. Then L is a clique of B and extends to a maximal clique I.

The Python certificate uses exact bitsets and Bron–Kerbosch enumeration with a pivot: at a search state (I,P,X), any maximal extension avoiding X must use at least one vertex of P outside the pivot's neighbors, since otherwise the pivot extends it. Its recursive calls intersect P and X with the new vertex's neighbors, then transfer that vertex from P to X. The usual invariant holds; a leaf with P=X=empty gives a maximal clique. A branch is pruned only if |I|+|P|<T or |I| plus the number of colors in a proper greedy coloring of B[P] is <T. The coloring partitions P into independent sets in B, so the latter upper bound is exact as a bound (not asserted optimal). Hence every maximal clique of size at least T is visited.

For each such maximal clique, recurse on its subsets, pruning when w|I|+D-r(I)<=A. This pruning is sound because deleting one evaluation row changes rank by at most one, so w|I|-r(I) is nondecreasing under inclusion. In any surviving subset I, use a second independent rank bound as follows. If I=L, any further social word c must be nonadjacent to u,v and every word of I, and not in I. Any further witness word z must be nonadjacent to x,y and every word of I, and not in I. In the unblown case remove all four fixed words from both candidate lists. In the blown case it is important to allow a further social word equal to u or v when not prohibited by the adjacency requirements; the code does so. The four words are excluded from the further-witness list in either case: u,v already belong to fixed witnesses and x,y are adjacent to y,x respectively. All additional actual social/witness pairs give a nonzero diagonal submatrix of the candidate matrix

    M[c,z] = product_i(c_i-z_i) in F_P.

Consequently there are at most rank M additional social vertices, and

    |S| <= w|I| + 2 + rank M.                                (3)

The actual L is visited unless an ancestor was correctly pruned by (1). Bound (3) is tested at all surviving subsets, not merely maximal cliques. Any violation is flagged, not treated as a counterexample without verification.

### Complete source-list crosswalk

The first 26 factorizations in Alon–Defant p.6 reduce to the following 23 distinct types (alphabet tuple; clone multiplicity). The three duplications are K[2,4] K3^3 versus K4 K[2,3] K3^2; K[2,4] K4 K3^2 versus K4^2 K[2,3] K3; and K[2,5] K3^3 versus K5 K[2,3] K3^2. Juxtaposition denotes direct product.

| Alphabet tuple | Multiplicities |
|---|---|
| 3,3,3,3 | 1,2,3 |
| 4,3,3,3 | 1,2 |
| 4,4,3,3 | 1,2 |
| 4,4,4,3 | 1 |
| 5,3,3,3 | 1,2 |
| 5,4,3,3; 5,4,4,3; 5,5,3,3 | 1 each |
| 6,3,3,3; 6,4,3,3; 6,4,4,3; 6,5,3,3 | 1 each |
| 7,3,3,3; 7,4,3,3; 8,3,3,3; 8,4,3,3; 9,3,3,3; 10,3,3,3 | 1 each |

The next nine five-factor types are:

| Alphabet tuple | Multiplicities |
|---|---|
| 3,3,3,3,3 | 1,2 |
| 4,3,3,3,3; 4,4,3,3,3; 4,4,4,3,3 | 1 each |
| 5,3,3,3,3; 5,4,3,3,3; 6,3,3,3,3; 7,3,3,3,3 | 1 each |

The final two six-factor types are 3,3,3,3,3,3 and 4,3,3,3,3,3, both unblown. They are treated analytically below. Thus 26+9+2=37 source entries, 23+9+2=34 distinct quotient/blowup types.

### Exact execution

Run `python3 problems/burcroff-product-irredundance/sims/close_exceptions_agent51.py` from repository root. Standard library only, P=101; deterministic integer bitsets, modular Gaussian elimination and rational scalar checks. Author replay: 32 types, 3,926 normalized witness quadruple types, 7,139 maximal-clique recursion nodes; 14 large maximal cliques reached after pruning (six in K3^4, eight in K3^5), 14 surviving subset refinements, zero failures. Their maximum final bounds (3) are respectively 21<27 and 67<81. All other cases require no surviving refinement. The count 7,139 includes pruned nodes. The replay asserts every case passes; this is a finite exhaustive certificate, not a heuristic solver status. The code also checks every integer capacity inequality and rational comparison used in the two analytic cases.

## 4. The last two six-factor types

Use Alon–Defant Theorem 1.7 (published stability theorem) for the independent lonely set L. With minimum alphabet 3, let eta=log(3)/log(3/2), omega=37/81-(1/2)(5/81)^(1/eta). If |L|/N=(1-epsilon)/3>omega, there is a coordinate slice J with alphabet size q_j<3/(1-epsilon) and |L outside J|/N<4 epsilon^eta. For a non-independent S, |L|<alpha, since adding any social vertex to L would otherwise give a larger independent set. Thus epsilon>0. We use eta>8/3, since (3/2)^8<3^3. The displayed comparisons below are exact by raising positive sides to powers, and the script verifies them with fractions.

### 4.1. K3^6

Here N=729, alpha=243, D=64. Recurrence (2), evaluated for each k=0,...,210, gives k+64-min{r:F(r)>=k}<=243. Thus a counterexample has |L|>=211 and epsilon<=32/243. The stability hypothesis holds: (5/81)^3 > [2(37/81-211/729)]^8 implies omega<211/729. Also (4*729)^3*(32/243)^8<16^3. Therefore J is a ternary slice and |L outside J|<16, hence

    |J minus L| <= 243-211+15 = 47.

Each word outside J has exactly 2^5=32 neighbors in J. Two such words with distinct five-coordinate suffixes (delete the slice coordinate) have common neighbors in J of size at most 16: in a differing coordinate only one of three values avoids both, and in each other coordinate at most two values avoid both. Their union has size at least 48. Since every vertex of S and every chosen private witness is nonadjacent to the lonely vertices, all of their words outside J must have the SAME suffix, if any exist.

There is at least one social center outside J, since S contains an edge and J is independent. A private-neighbor pair cannot have both vertices outside J (same suffix) or both inside J (same slice coordinate). There is at most one social center outside J: any inside witness adjacent to one outside center is adjacent to every outside center, as their suffixes coincide and their slice coordinate differs from the witness's. There is also at most one social center inside J: any outside witness adjacent to one inside center is interchangeable, as regards adjacency to every inside center, with every other outside witness. Two inside centers would violate private-neighbor uniqueness. Hence |Soc(S)|<=2. The outside social center excludes 32 vertices of J from L; and outside J there are at most two words with the common suffix. Thus |S|<=243-32+2+2=215<243, contradiction.

### 4.2. K4 times K3^5

Here N=972, alpha=324, D=64. Recurrence (2) for every k=0,...,292 shows k+64-min{r:F(r)>=k}<=324. Thus a counterexample has |L|>=293 and epsilon<=31/324. Stability holds by (5/81)^3>[2(37/81-293/972)]^8. Moreover 3/(1-31/324)<4, so J uses a ternary coordinate. The exact inequality (4*972)^3*(31/324)^8<8^3 gives |L outside J|<8. Consequently |J minus L|<=324-293+7=38. But each word outside this slice has 3*2^4=48 neighbors in J. No such word can be nonadjacent to all L. In particular S is contained in J and independent, contradiction.

## 5. Conclusion and review obligations

The exact finite certificate covers the 32 four/five-factor types, and the two stability arguments close the remaining types. Alon–Defant Theorem 1.2 supplies all other balanced products. Products with a single part (edgeless factor) are edgeless and trivial if included by convention. The empty product convention, if desired, is a single vertex. Therefore IR(G)=alpha(G) for every finite balanced product. Every maximal independent set is a minimal dominating set, so alpha<=Gamma<=IR implies equality for upper domination also.

Independent reviewers should reconstruct the quotient symmetry, rank-capacity recurrence, blowup/private-neighbor word handling and branch exhaustiveness, independently replay the exact source crosswalk, and verify Theorems 1.2/1.7 against the journal statement. The analytic part relies on published stability, not an unproved stability conjecture. The present proof is not Lean formalized; finite computation is an essential proof obligation, not just corroboration. Novelty is provisional pending a dedicated source/priority gate; the stronger unbalanced conjecture remains open here.
