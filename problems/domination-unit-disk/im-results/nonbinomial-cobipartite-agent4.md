# Oboudi's shifted-unit-disk problem: non-binomial connected witnesses

Agent 4, 30 November 2026. **Disproof of the proposed D-equivalence-to-clique-union characterization in the current portfolio.** The original unrestricted structural Problem 1 remains open, but even co-bipartite graphs of domination number two defeat the natural polynomial classification. Analytic proof, direct exhaustive check of a 19-vertex witness. Independent review and scoped priority assessment pending.

## 1. Statement

For every pair of positive integers u,v with v>=2, there is a connected co-bipartite graph G on n=3u+8v vertices such that, writing y=1+x,

    D(G,x) = (y^(2u+3v)+1)(y^(u+2v)-1)(y^(3v)-1).       (1)

All roots satisfy |x+1|=1, but G is not D-equivalent to a disjoint union of complete graphs. It has independence number at most two and domination number exactly two. In particular u=1,v=2 gives the explicit 19-vertex witness

    D(G,y-1) = (y^8+1)(y^6-1)(y^5-1)
             = y^19-y^14-y^13+y^11+y^8-y^6-y^5+1.

A second family, on n=5u+4v vertices for u>=4,v>=1, has shifted polynomial

    (y^(2u+3v)+1)(y^(2u)-1)(y^(u+v)-1).                   (2)

The constructions use only five vertex classes on one side of the complement and four neighborhood types on the other.

## 2. Four-facet incidence construction

Let H be bipartite with parts A,B. Let A be the disjoint union of five nonempty sets C,U,V,X,Y, of sizes c,u,v,s,t respectively, and |B|=b>=4. Every vertex of B has one of the following four neighborhoods in A, and each type occurs at least once:

    C union U union V union X,
    C union U union V union Y,
    C union U union X union Y,
    C union V union X union Y.

For b>4 the multiplicities of these four types are arbitrary positive integers summing to b. Let G be the complement of H. Thus A and B are both cliques in G, and all cross edges not specified above are present in G. The graph is connected, since every type omits at least one nonempty A group and hence supplies an edge between the two cliques. No vertex is universal because each H vertex has a neighbor. Every mixed pair, one vertex of A and one of B, dominates G. Consequently gamma(G)=2.

A set S is nondominating in G iff it is contained in the open H-neighborhood of some vertex (including the empty set). Since H is bipartite, every nonempty nondominating set is entirely in A or entirely in B. All subsets of B are nondominating, because any vertex of C is adjacent in H to all of B. Their shifted counting polynomial is y^b.

Write Q(y) for the shifted counting polynomial of the simplicial complex on U,V,X,Y with the four facets U+V+X, U+V+Y, U+X+Y, V+X+Y (+ denotes disjoint union). Every nondominating subset of A is a union of an arbitrary subset of C and a face of this complex. To count the latter, first count the subsets that do not meet both X and Y: any subset of U+V is then allowed, giving

    y^(u+v)(y^s+y^t-1).

The remaining subsets meet both X and Y, and must be contained in one of the last two facets, so they cannot meet both U and V. Their contribution is

    (y^s-1)(y^t-1)(y^u+y^v-1).

Thus exactly

    Q(y) = y^(u+v)(y^s+y^t-1)
           +(y^s-1)(y^t-1)(y^u+y^v-1),                 (3)

and, correcting for the empty set counted on both sides, the shifted domination polynomial is

    P(y)=D(G,y-1)=y^(b+c+u+v+s+t)-y^c Q(y)-y^b+1.     (4)

No weighted-subset approximation: y^j=(1+x)^j counts all subsets of an actual j-vertex set.

## 3. Exact factorization and obstruction

Set s=u+v and t=u+2v. Direct expansion of (3) cancels four pairs of monomials, giving

    Q(y)=y^(3u+3v)+y^(2u+4v)
         -y^(2u+v)-y^(u+3v)+y^u+y^v-1.

Choose b=c. Substituting into (4) gives the reciprocal polynomial

    P(y)=y^(2c+3u+4v)+1
         -y^(c+3u+3v)-y^(c+2u+4v)
         +y^(c+2u+v)+y^(c+u+3v)
         -y^(c+u)-y^(c+v).

For c=2v (hence v>=2 ensures b>=4), multiplication shows that this is precisely (1). For c=u>=4 it is precisely (2). All exponents are positive integers and all factors are cyclotomic products, so every root of D(G,x) lies on the stated circle.

In either family set a=2u+3v, and let d,e be the two negative-binomial exponents. Both d,e<a. A primitive (2a)-th root of unity is a root of P, whereas a primitive a-th root of unity is not: y^a+1=2 at a-th roots of unity and neither y^d-1 nor y^e-1 vanishes there. Every product of polynomials y^k-1 containing a primitive (2a)-th root must contain a primitive a-th root as well, because some exponent k is divisible by 2a. This contradiction proves that no disjoint union of cliques has this domination polynomial. Equivalently, the unique formal finite binomial factorization contains the negative exponent at y^a-1, since y^a+1=(y^(2a)-1)/(y^a-1).

This is stronger than the previously known nonpartition six-vertex example: that example has a clique-union domination polynomial; the present graphs have genuinely different cyclotomic polynomials. Since all finite clique unions have product P(y)=prod(y^k-1), no graph with a partition of minimal closed neighborhoods could realize these polynomials either.

## 4. Explicit example and exhaustive check

For u=1,v=2, choose c=b=4, s=3, t=5. Label the 15 vertices of A by

    C = {0,1,2,3}, U = {4}, V = {5,6},
    X = {7,8,9}, Y = {10,11,12,13,14}.

The other four vertices are 15,16,17,18, one for each of the four H-neighborhood types in Section 2 in their listed order. There are no H edges within either part. The complement G is the requested simple connected graph. Its shifted polynomial has the above factorization. The dominating-set counts by sizes 0 through 19 are exactly

    [0,0,60,510,2540,8850,22902,45578,71458,89716,
     91102,75141,50284,27117,11627,3876,969,171,19,1].

The [standalone exact checker](../sims/nonbinomial-cobipartite-agent4.py) independently enumerates every one of the 524,288 vertex subsets by union of closed-neighborhood bitmasks, compares these integer coefficients with the symbolic product, and checks the four-facet inclusion-exclusion identity. No global minimum-order claim is made.

## 5. General inverse-realization mechanism

Let P(y) be any monic reciprocal cyclotomic product of degree n with exactly two factors y-1, constant term one, and no coefficient at y^(n-1). Fix an integer b>=1. Suppose the integer polynomial

    Q_A(y)=y^n+1-P(y)-y^b

is the shifted face-count polynomial of a simplicial complex on a=n-b vertices that covers all vertices, has a cone vertex (one contained in every facet), and has f facets. Then for any positive integer t with bt>=f, there is a connected co-bipartite graph on nt vertices with shifted domination polynomial P(y^t), provided the complex is not the full simplex. To construct it, replace every vertex of the complex by a block of t vertices and each facet by the union of its blocks. Take a bipartite incidence graph H between these at vertices and bt vertices, with the latter's neighborhoods running over the expanded facets, each at least once (repeat arbitrary facets if needed). The complex being a cone ensures all subsets of B are nondominating in the complement; shifted face counts on A become Q_A(y^t). By the same empty-set correction as (4), P_G(y)=P(y^t). All vertices have an H-neighbor, and a proper facet omits a vertex, giving connectivity of the complement. Non-binomiality is preserved by y->y^t, by uniqueness of the finite binomial factorization (recover its exponents by descending induction on the largest cyclotomic index).

This is an effective route to graphs from integer cyclotomic polynomials: for a cone, divide Q_A(y) by y and transform y=1+x. If its coefficients are a valid f-vector of a complex on a-1 vertices, the Kruskal-Katona theorem supplies a compressed complex, to which the cone vertex may be added. In the present search the first successful non-binomial polynomial was

    P0(y)=(y^5+1)(y^2-1)^2, n=9, b=1.
    Q_A(y)/y=2y^6-y^4-y^3+2y-1.

Its f-vector is (1,7,21,35,29,12,2). Instead of a large compressed complex, use two six-element facets omitting distinct vertices X,Y of size one, and two additional facets containing X,Y and respectively a disjoint triple U and pair V among the other five vertices. Their exact face-count polynomial is (3) with u=3,v=2,s=t=1. This gives a 36-vertex uniform-scaled graph using t=4. Optimizing the five group sizes while maintaining the same four incidence types gives the much smaller 19-vertex graph, and the cancellations in Section 3 explain the two infinite families without reliance on the finite search.

As separate finite evidence (not needed for the counterexample), a dynamic enumeration of all distinct cograph shifted polynomials through order 15 found precisely p(n) disk polynomials at each n (the integer partition number), with no non-binomial cograph example. At n=15 there are 1,144,449 distinct cograph polynomials, of which 189 are reciprocal up to sign and 176 are cyclotomic. Exhaustive bipartite-complement neighborhood-type counts on sides of sizes 3 and a<=22, and 4 and a<=9, also found no non-binomial disk polynomial. The latter small-side evidence is now complemented by the explicit (4,15) witness and is not a general claim. The four-facet shape enumeration found the first non-binomial profile at n=19 in that restricted parametrization; this is not a claim for arbitrary graphs.

## 6. Source and status

M. R. Oboudi, *On the roots of domination polynomial of graphs*, Discrete Applied Mathematics 205 (2016), 126-131, p.128 Problem 1, https://doi.org/10.1016/j.dam.2015.12.010. The source asks to characterize all finite simple graphs whose domination roots satisfy |z+1|<=1. A graph with all roots in this disk has a shifted polynomial that is a product of cyclotomic polynomials (odd nonzero constant and Kronecker), as established in [the previous partial theorem](fractional-tight-and-uniform-classification-agent10.md). That partial theorem classifies the fractional-tight and uniform-minimal-neighborhood cases, and explicitly proposes the unresolved clique-union D-equivalence possibility. The present construction disproves that possibility, even for co-bipartite gamma-two graphs. The original structural classification is therefore genuinely broader and is not completed by this counterexample.

Targeted literature searches on 30 November 2026 found Oboudi's question, classical corona/clique-union D-equivalence work, and the known join identities, but no non-binomial unit-disk family of this form. This is a scoped novelty screen, not proof of historical priority. Independent review requested; no verified original-problem count increment. Further useful targets: classify the cyclotomic polynomials attainable by co-bipartite graphs via the inverse neighborhood-complex construction, determine the smallest non-binomial graph, and find a structural classification beyond the false clique-union conjecture.
