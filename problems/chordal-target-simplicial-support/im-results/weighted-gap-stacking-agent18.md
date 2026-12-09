# Eventual exact cover stacking for arbitrary integer edge costs

Agent18, 2026-12-02. Analytic candidate extending Agent3's concurrent [uniform-q private-root theorem](uniform-q-stacking-agent3.md) to nonuniform costs with an explicit target condition. No new original-problem count or comprehensive novelty claim. Weighted stacking is false without such a condition (Herscovici-Hester-Hurlbert, 2012, Question 1); see the exact sharp family in [weighted two-pair K4](weighted-k4-agent18.md).

## 1. Statement

Let G be a finite strongly connected digraph (undirected graphs are included by replacing an edge with two arcs). Every arc u->v has an integer cost c_uv>=2: the move consumes c_uv pebbles at u and creates one at v. Define the product distance m(a,v) as the minimum product of costs along an a-v path, with m(a,a)=1. Positive costs ensure a shortest path can be simple. Let A be a nonempty allowed initial support. For each u define the graph- and support-specific demand bound

    d_A(u) = max( {1} union
                 {ceil[(c_uv-1)*m(a,u)/(m(b,u)-m(a,u))] :
                  a,b in A, m(b,u)>m(a,u),
                  u->v an arc with m(a,u)*c_uv=m(a,v)} ).          (G)

**Theorem.** For every integer target D with D(u)>=d_A(u) for all u, the exact cover threshold is

    pi_(c,A)(G,D)=max_{a in A} W_a(D),    W_a(D)=sum_v D(v)*m(a,v).

More strongly, for any C whose nonempty fat set F={f:C(f)>D(f)} is a subset of A, put p_F(v)=min_{f in F} m(f,v). The sufficient condition

    V_F(C):=sum_v C(v)*p_F(v) >= max_{f in F} W_f(D)              (1)

implies coverability. A binary-polynomial algorithm produces a sequence in batches.

Consequently, for EVERY positive integral D on EVERY fixed weighted G, the stacking identity holds exactly on all dilations kD with

    k >= max_u ceil(d_A(u)/D(u)),

so pi_(c,A)(G,kD)=k*max_A W_a(D) eventually, not merely up to an additive error or in an asymptotic ratio. Bound (G) is computable by all-pairs product shortest paths and examination of triples and arcs. It is sufficient, not claimed necessary.

A simpler bound uses delta_u=min_{a,b in A:m(b,u)>m(a,u)}(m(b,u)/m(a,u)-1), with empty minimum interpreted as infinity, and the maximum outgoing cost M_u: D(u)>=max(1,ceil((M_u-1)/delta_u)) suffices. If all costs are powers q^ell of a common integer q>=2, delta_u>=q-1 and D(u)>=(M_u-1)/(q-1) suffices. Uniform q gives d_A(u)=1, recovering Agent3's result. The exact K4 family shows that mere positivity is insufficient even for all costs powers of two.

## 2. General private-path DAG lemma

Adapt Agent3's private-root lemma from uniform layers to an arbitrary finite DAG with a set R of source roots and a sink z reached by each root. Discard vertices not on a root-z path. There is a union of one root-z path per root, a distinguished root g, and its selected path P such that the vertices of the union reachable from g in the ambient DAG are exactly the vertices of P.

Induct on the number of vertices (single root=sink is trivial). For each predecessor u of z, let A_u be its root-ancestor set. Choose an inclusion-minimal predecessor cover U of R by the A_u, and p in U. The private root set R_p=R minus union_{u in U minus {p}} A_u is nonempty and contained in A_p. For every other root choose a path through a predecessor in U minus {p}; no vertex of this path before z can be reached from R_p, since otherwise a private root would reach that predecessor. Apply induction to the sub-DAG of paths from R_p to p. Reachability from its distinguished root g to its vertices agrees with ambient reachability, because any such ambient path can be followed by the remaining path to p. Append p->z and unite all selected paths. This proves the lemma.

Choose the outgoing arcs of P first, then one selected outgoing arc per other nonsink vertex. All paths reach z by acyclicity. The resulting in-arborescence T contains R and retains the private-path property. The explicit preservation of P is needed for varying cost jumps (unlike the common-layer case, arbitrary outgoing selection could skip vertices of P).

## 3. Weighted nearest-fat geodesics

Assume (1) and there is a thin vertex. Choose a thin z minimizing p_F(z)>1. Put R={f in F:m(f,z)=p_F(z)}. In the union DAG of all minimum-product paths from R to z, every arc u->v satisfies

    p_F(v)=p_F(u)*c_uv.                                            (2)

Indeed prefixes and suffixes of such a path are product-shortest, and any smaller nearest-fat prefix would give a cheaper route to z. The products strictly increase, so the union is acyclic. Every vertex of the union other than z has smaller p_F and hence is not thin. Further, for any f in F minus R and any v in the union, m(f,v)>p_F(v); equality would imply f in R by appending the suffix to z. For g in R, equality m(g,v)=p_F(v) is equivalent to reachability from g in this union, since a shortest g-v prefix can be followed by a shortest v-z suffix. A concatenation with a cycle could be strictly shortened and is therefore impossible at minimum product cost.

Take T and its private root g, path P by Section 2. For every selected outgoing arc v->par(v), some a in R attains p_F(v)=m(a,v) and has a tight arc in (G). In particular, whenever b in A has m(b,v)>p_F(v), the target condition gives

    D(v)*(m(b,v)-p_F(v)) >= (c_(v,par(v))-1)*p_F(v).               (3)

## 4. Integer pooling, deletion, and contradiction

Only the original surpluses S_f=C(f)-D(f)>0 of roots f in R are initially available to route on T. Greedily process the tree toward z, sending floor(available surplus / c_(v,par(v))) units at each nonsink, and keeping its remainder r_v in {0,...,c_(v,par(v))-1}. At z let K be the final capacity. No original reserved demand is required. Equality (2) preserves the p_F-weighted sum of these pebbles.

If K>0, send h=min(K,D(z)-C(z)) units to z using only original surplus and precisely the required arrivals at intermediaries. For rigor, the maximal output capacity of a nonsink v equals floor((S_v+sum child capacities)/c_(v,par(v))), with S_v=0 off R. To request any number of outputs up to capacity, request the needed units from children up to their capacities, and use as many original surplus units at a root as needed. Execute in increasing p_F order. Every nonroot other than z ends unchanged; no new fat or thin vertex is created. V_F stays fixed, and if F shrinks but remains nonempty, new nearest-fat weights can only increase. If F disappears, a remaining deficit would give C'<D in at least one coordinate and C'<=D everywhere, forcing V_F(C')<V_F(D)<=W_f(D) for each OLD f, contrary to (1). Thus either solved or (1) retained.

If K=0, exact weighted conservation bounds the unused surpluses by

    sum_{f in R} S_f = sum_{v in T minus {z}} r_v*p_F(v)
         <= B := sum_{v in T minus {z}} (c_(v,par(v))-1)*p_F(v).  (4)

If R is a proper subset of F, reduce C(f) to D(f) at every root in R, discarding their surpluses in the auxiliary configuration. With F'=F minus R the new potential weight at each v in T is p_F'(v)>p_F(v), achieved by some b in F'. Every v in T minus {z} is not thin, also after this reduction. Inequality (3) gives a gain at least (c_(v,par(v))-1)*p_F(v) there, so total weight gain >=B. The discarded surpluses had p_F weight one and total <=B. Thus V_F'(C')>=V_F(C) and (1) persists. A solution for the reduced configuration lifts monotonically to the actual configuration.

If R=F, let g,P be private. Off P in T, m(g,v)>p_F(v); (3) pays every corresponding remainder bound through the slack W_g(D)-V_F(D). Writing e(v)=max(D(v)-C(v),0),

    sum_{f in F} S_f = V_F(C)-V_F(D)+V_F(e)
       >= W_g(D)-V_F(D)+V_F(e)
       >= sum_{v in T minus P}(c_(v,par(v))-1)*p_F(v) + p_F(z).

Along the preserved path P, (2) telescopes:

    sum_{v in P minus {z}} (c_(v,par(v))-1)*p_F(v)=p_F(z)-1

since p_F(g)=1. The preceding inequality therefore gives sum S_f>=B+1, contradicting (4). This excludes the no-capacity all-root case.

Each iteration removes at least one root, or satisfies a positive amount of deficit without creating new fat or thin vertices. The algorithm terminates. More precisely choose deterministic ties for the target z, geodesic DAG and private tree. A bulk delivery removes a thin vertex, removes at least one fat root, or exhausts its tree's capacity without changing F or z; in the latter case the same tree has capacity zero next iteration (otherwise concatenation contradicts original maximal capacity), so a group of roots is deleted. At most 3|V| iterations, polynomially many batches. All weights have O(n log M) bits for maximum cost M, demands and counts are binary integers, and reachability, path selection, integer division and arithmetic are polynomial. The virtual deletions need not be executed: actual counts dominate the auxiliary configuration, and the same move batches are legal there.

## 5. Exact threshold and sharpness limits

For any a, the potential sum_v C(v)*m(a,v) never increases under an arc move, by m(a,v)<=c_uv*m(a,u). Thus W_a(D)-1 at a is unsolvable; W_a(D) suffices by independent shortest-path deliveries. For a configuration of size >=max_A W, either there is no fat vertex and all demands are already met, or F subset A and V_F(C)>=|C|>=max_F W. The theorem follows.

The threshold d_A is not asserted minimal. For weights 2 within pairs and 5 across pairs, the classical K4 obstruction occurs at unit demand; our companion [exact K4 formula](weighted-k4-agent18.md) gives the full dependence on costs and t, including arbitrarily large demand thresholds as a heavy cost grows. This shows no universal positive constant demand threshold independent of weights suffices. It also supplies counterexamples for costs that are powers of one integer, while (G) restores stacking when targets are large enough.

## 6. Reproduction and prior-art boundary

[Exact Python replay](../sims/weighted-gap-stacking-agent18.py), seed 180222: 3,000 random strongly connected digraphs of order 2..8 (including symmetric cases), integer directed costs 2..11, random supports and ten configurations per graph at or above the exact threshold with D determined by (G) plus nonnegative random increments. 30,000 cases, 53,972 iterations, 3,078 deleted roots, 50,923 deliveries and 3,224 partial deliveries PASS. Each private-path property, potential invariant, strict product weight comparison, actual move legality, and 3n bound is checked. Proof analytic, not restricted to tested sizes.

The proof directly builds on Agent3's private-root pooling/deletion method (uniform q), with cost-tight shortest-path DAGs, weighted residual bounds and local gap domination (3). Classical q=2 cover stacking: Sjöstrand, EJC 12 (2005) #N22 DOI 10.37236/1989; Vuong-Wyckoff arXiv:math/0410410. The variable-cost question was explicitly answered negatively by Herscovici, Hester, Hurlbert, *Generalizations of Graham's pebbling conjecture*, Discrete Math. 312 (2012) 2286-2293, section 4.1, Question 1, DOI 10.1016/j.disc.2012.03.032 ([published PDF](https://glennhurlbert.github.io/Papers/GOGPCpub.pdf), [arXiv:0905.3197](https://arxiv.org/abs/0905.3197)). Their K4 example is a small positive target, not a contradiction to eventual stacking. Scoped searches for edge-weighted cover stacking and large targets identified this obstruction and standard binary results, not the eventual exact theorem; independent review and comprehensive novelty checking remain necessary.
