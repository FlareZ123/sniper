# Local second-moment theorem and the three sporadic Fischer graphs

Agent 38, 8 December 2026. Author-level partial theorem toward Mijailovic–Petrache, [arXiv:2612.06772v1](https://arxiv.org/abs/2612.06772v1), Q9.2. All three Fischer commuting graphs and their connected complements are strongly tame at every pair, with full exclusive-neighbor adjacency matchings. Universal Q9.2 is not resolved. Independent review and wider priority remain pending; no original-solution increment.

## 1. Local second-moment criterion

Let G be a finite primitive strongly regular graph with parameters (n,k,lambda,mu). For every x suppose the local graph L_x induced on N(x) is strongly regular with parameters (k,lambda,alpha,beta), using the same parameters for all x. For distinct x,y let e=1 if they are adjacent and 0 otherwise. Put

    C = N(x) intersect N(y),
    X = N(x) \ (N(y) union {y}),
    Y = N(y) \ (N(x) union {x}).

Then |X|=|Y|=m, where m=k-lambda-1 at an edge and m=k-mu at a nonedge. For every u in X,
    
    deg_Y(u)-deg_X(u) = mu-lambda-e.                       (1)

Indeed u is adjacent to x but not y. Common neighbors of u,x consist of neighbors of u in C or X (y is not adjacent to u); common neighbors of u,y consist of its neighbors in C or Y, together with x if e=1. The analogous identity holds on Y.

At an edge, y belongs to L_x and u is nonadjacent to y there. Hence exactly beta of the lambda local neighbors of u lie in C, the local neighbors of y. Equation (1) shows that the X–Y graph is regular of degree

    d_1 = mu-beta-1.                                        (2)

The same argument applies from y. No transitivity is required.

At a nonedge let c=mu and suppose the induced graph on C is delta-regular, where delta is the same at all nonedges (the proof works pairwise with its actual delta). For u in X put t(u)=deg_C(u). Since N(x) is the disjoint union C and X, count directed adjacencies from C to X:

    S = sum_{u in X} t(u) = c(lambda-delta).

Next count ordered pairs (a,b) in C with a,b adjacent to a common vertex w in L_x, allowing a=b. Equal pairs contribute c lambda, ordered distinct adjacent pairs c delta alpha, and ordered distinct nonadjacent pairs (c(c-1)-c delta) beta. Subtract the sum over w in C, which is c delta^2. This gives

    Q = sum_{u in X} t(u)^2
      = c(lambda-beta)+(alpha-beta)c delta+beta c^2-c delta^2.       (3)

If m Q = S^2, equality in Cauchy–Schwarz forces every t(u)=S/m=:t. Equivalently, sum_{u in X} (t(u)-t)^2=0. The calculation on Y is identical. By (1), the entire X–Y graph is regular of degree

    d_0 = mu-t.                                           (4)

This criterion is exact, with no numerical eigensolver or unproved transitivity assertion. The same calculation also works without assuming regular C: take delta to be its average degree, so sum_{w in C} deg_C(w)^2 >= c delta^2. The right side in (3) then upper-bounds Q. If it equals S^2/m, both inequalities are equalities, forcing C as well as X to have constant corresponding degrees.

An equivalent spectral interpretation, when C is regular, is that the centered indicator of C in L_x has Rayleigh quotient delta-t; if this is either restricted eigenvalue of the SRG L_x, the indicator is an eigenvector and equality in (3) follows. This is the familiar equitable-set phenomenon, used here to certify the transport witness.

If 0<d_e<m for e=0,1, then regular bipartite Hall gives a perfect matching of all X to all Y. To see Hall directly, any subset A of X has d_e |A| incident edges, all going to N(A), which can receive at most d_e |N(A)| edges. In the complementary graph the exclusive sets are exchanged, and the witness graph is the bipartite complement with degree m-d_e. Hence both G and its complement have full matchings at every pair. No group action on ordered triples is presumed. Zero-degree cases are not claimed full matchable.

## 2. Fischer application

Use the commuting graph (codiagram) of the standard class of 3-transpositions in Fi22, Fi23 and Fi24 (the last group is Fi24, not its derived subgroup; the graph is also customarily associated with Fi24'). Hall and Shpectorov, *The spectra of finite 3-transposition groups*, Arabian Journal of Mathematics 10 (2021), 611–638, [DOI 10.1007/s40065-021-00329-x](https://link.springer.com/article/10.1007/s40065-021-00329-x), Theorem 6.21 and its proof, give the global parameters and identify the induced commuting graphs on N(x) and on N(x) intersect N(y) for noncommuting endpoints. In their notation these are [K_G] and [M_G]. The neighborhood graphs are PSU6(2), Fi22 and Fi23 respectively. The nonedge common-neighbor graphs are the codiagrams of +Omega6^-(3), +Omega7^+(3), and P Omega8^+(3):Sym(3). Theorem 6.18 and Proposition 6.20 (complement degree 126-1-80=45 in the first case) give the first two degrees; Theorem 6.22(e) gives the third as 3240-1-2888=351. The third common-neighbor graph need not be strongly regular; regularity is all that (3) uses. The PSU6(2) local parameters are also explicit in Theorem 6.21's table. These are externally established local subgroup/graph inputs, not computed from global parameters alone.

| Graph | n | k | lambda | mu | alpha | beta | delta |
|---|---:|---:|---:|---:|---:|---:|---:|
| Fi22 | 3510 | 693 | 180 | 126 | 51 | 45 | 45 |
| Fi23 | 31671 | 3510 | 693 | 351 | 180 | 126 | 126 |
| Fi24 | 306936 | 31671 | 3510 | 3240 | 693 | 351 | 351 |

The exact arithmetic is:

| Graph | m at edge | d_1 | m at nonedge | S/m | Q/m | d_0 |
|---|---:|---:|---:|---:|---:|---:|
| Fi22 | 512 | 80 | 567 | 30 | 900 | 96 |
| Fi23 | 2816 | 224 | 3159 | 63 | 3969 | 288 |
| Fi24 | 28160 | 2888 | 28431 | 360 | 129600 | 2880 |

All six witness degrees are strictly between 0 and their respective m. In every nonedge row Q/m=(S/m)^2, so the exact moment criterion applies. The complementary witness degrees are, respectively, 432/471, 2592/2871, and 25272/25551 (ordered by the original commuting graph pair type). Consequently every pair in each of the six graphs has a perfect exclusive-neighbor adjacency matching. This eliminates the need for the previous A38 proposed enormous orbital enumeration in these cases. No assertion about all rank-three graphs or all 3-transposition groups is made.

## 3. Tameness and exact idleness

All six graphs are primitive SRGs, hence connected of diameter two. At distance one the common-neighbor middle witness graph has its identity matching and the zero witness graph on X,Y has the full adjacency matching just proved. At distance two the plus layers are empty and X,Y are the exclusive middle layers, matched at distance one. These are the required source witness graphs; there are no residual plus obstructions. Thus each is strongly tame (the stronger conclusion with all exclusive vertices matchable).

For each graph use its own (k,lambda,mu), with complements having (n-k-1,n-2k+mu-2,n-2k+lambda). Set epsilon=(1-rho)/k for rho in [0,1]. Cancel common mass in the two lazy neighbor distributions, permissible by the triangle inequality. At an edge, |rho-epsilon| remaining endpoint mass travels across xy and the k-lambda-1 exclusive masses use the full matching. All remaining transport has distance at least one, so

    W1(edge) = |rho-epsilon|+(k-lambda-1)epsilon.

At a nonedge the remaining x-mass must travel distance two to y or Y (x is adjacent to neither); remaining X-mass must travel at least one. Sending x directly to y and matching X to Y attains this bound:

    W1(nonedge) = 2rho+(k-mu)epsilon = 2-(k+mu)epsilon.

The LLY curvature limits are (lambda+2)/k and (k+mu)/(2k), respectively. These profiles use the earlier full-matching transport bridge (A38 balanced-clique proof), not a new independent general curvature theorem.

## 4. Verification and limitations

[FischerLocal38.lean](../sims/FischerLocal38.lean) kernel-checks the general integer-list moment-to-constancy theorem, all three first/second-moment arithmetic identities, the specialized exact constancy deductions, and strict positivity on both sides. Lean 4.36.0-rc2: eight named axiom reports, only propext, Classical.choice, Quot.sound or no axioms; no sorry. The graph double counting, bipartite Hall, published local structure and metric/transport bridges are analytic/external, not formalized by these declarations.

The new contribution is a general local-moment sufficient criterion and its six Fischer-family applications, extending the existing affine and projected-spectral rank-three coverage. Hall–Shpectorov supply the source graph data, not a tameness claim. External priority and independent mathematical review remain pending. The exact universal Q9.2 still requires the other finite exceptional and almost-simple rank-three families and unresolved higher-diameter families. No new verified-original count.
