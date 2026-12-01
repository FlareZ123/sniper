# Sharp rare-event law for equality in complements of random regular graphs

Agent 26, 2026-12-01. Companion to the unrestricted two-root characterization of Brešar--Henning--Rall (2016), §9 Problem 1. This is a new application of the structural theorem, not an additional solved original problem. Independent review and priority pending.

## 1. The theorem

Let H be uniform among labeled simple D-regular graphs on n vertices (nD even), for fixed D, and G its complement; n>D+1. Put E_n={gamma_gr^t(G)=D+2}, the minimum-degree upper-bound equality event.

For every fixed D>=3 there are an explicitly computable positive integer rho_D and positive rational c_D such that

    P(E_n) ~ c_D n^(-rho_D).

Both constants are obtained exactly from a finite, n-independent family of ordinary graph motifs with at most 2D vertices. In particular:

| D | rho_D | c_D | one graph6 representation of unique leading motif |
|---|---:|---:|---|
|3|2|8/9|Es\O|
|4|1|81/4|C}|
|5|8|2293235712/390625|G}mqYG|
|6|5|500000/9|E~z?|
|7|16|135413275557888000000000/33232930569601|I~zD\|xBOO|
|8|11|5318839597640625/262144|G~~vE?|

The degree-three and degree-four values have short analytic proofs in §4. The other four rows are finite exact enumeration, not simulation. For all D, rho_D=D^2/4+O(D); the constructions in §5 yield the upper bounds rho_(2m)<=m^2-m-1 (m>=2) and rho_(2m+1)<=m^2+3m-2 (m>=1). Equality in these upper bounds is established here for 3<=D<=8, not claimed generally.

For D=0 the equality event is certain; for D=1 it is impossible; for D=2 the event is exactly that at least one cycle component has length >=4. Thus it is certain unless 3 divides n, when its failure probability is asymptotic to e^(3/4) sqrt(pi n)/(6^(n/3)(n/3)!).

## 2. Finite templates and the exact coefficient

Use the [two-root theorem](two-root-agent26.md), whose proof of endpoint saturation follows immediately by looking at the first row and final singleton footprint. In a D-regular complement H all roots are saturated at degree D. Let C(v)=N_H[v]. For equal or adjacent roots a,b in H, let U=C(a), W=C(b). The bipartite graph on separate copies of W minus a and U minus b, with G-edges, must have a unique perfect matching. Equivalently, choose orders x_1,...,x_D and y_1,...,y_D such that x_i y_i is a G-edge and x_i y_j is a G-nonedge for i<j.

Define a minimal forced template K as follows. Its vertex set is U union W. Specify all root neighborhoods, force H-edges on distinct x_i,y_j for i<j, and force H-nonedges on every x_i,y_i. Discard loops in a G-edge, conflicts, or maximum degree exceeding D. Take *only* the forced H-edges, setting every other unspecified pair to H-nonedge. Enumerate these finite templates up to labels (both equal and distinct root arrangements as in the two-root theorem). Every template is connected, and its roots have degree exactly D. Every equality graph contains an induced saturated-root template possibly with additional, unforced H-edges. Conversely an induced copy of a template with no further root neighbors implies equality; degree D automatically saturates the roots. In fact additional H-edges among nonroot template vertices cannot destroy its witness unless they are among the prescribed G-edges.

Put rho_D=min_K (e(K)-v(K)). For D>=3 this minimum is positive. For D=3 this follows from the exact cubic criterion in §4. For D>=4, the first singleton footprint after the initial root requires another row u whose closed H-neighborhood intersects the root's closed neighborhood in exactly D vertices. If u is adjacent to the root, they have D-2 common neighbors and their edge gives a book of D-2 triangles, with excess (edges minus vertices) D-3>=1. If nonadjacent, they have D common neighbors and give K_(2,D), of excess D-2>=2. These subgraphs lie within the root template: the first intermediate row belongs to W minus a, and its forced closed-neighborhood intersection consists of the root neighborhood minus its singleton new vertex. Even if that row is itself in the root neighborhood the conclusion holds. Since K is connected, its excess is at least that of a connected subgraph (adding each missing vertex via a tree costs at least one edge). Nonemptiness of the family follows from the constructions in §5.

For every template attaining rho_D, repeatedly remove degree-one vertices to obtain its (ordinary) graph 2-core F. This is connected, nonempty, of minimum degree at least two, with the same excess rho_D. Let M_D be the set of distinct unrooted isomorphism types of these F, with repetitions removed. Then the exact coefficient is

    c_D = sum_{F in M_D} [ product_{v in V(F)} (D)_{deg_F(v)} ] / [ |Aut(F)| D^{e(F)} ],

where (D)_j is the falling factorial. In particular trees attached to the same leading motif must *not* be counted as different rare events. This distinction is essential even for D=4.

## 3. Proof of the probability law

We give details of the configuration-model reduction; all graphs and degrees below are fixed while n tends to infinity along admissible orders. A specified collection of e disjoint stub pairs in the pairing of Dn stubs has probability

    1 / [(Dn-1)(Dn-3)...(Dn-2e+1)].

For a fixed simple motif F with v vertices and maximum degree <=D, a fixed embedding into labeled vertices has product_w (D)_{deg_F(w)} choices of stubs. Conditional on simplicity these choices are disjoint. The remaining pairing has all but O(1) vertices of degree D and bounded degrees. Its probability of simplicity tends to exp(-(D^2-1)/4), the same limit as the original pairing. This standard bounded-degree simplicity limit also follows directly by factorial moments: the number of loops and unordered pairs of parallel edges tend jointly to independent Poisson variables of means (D-1)/2 and (D-1)^2/4. Disjoint loop/double-edge atoms give the factorial-moment products by the displayed pairing probability; overlapping distinct atoms have union with more edges than vertices in at least one connected component, hence their total contribution is O(n^-1) for every fixed moment. In the residual sequence, O(1) exceptional vertices do not change the leading moments. Further edges parallel to any of the prescribed F edges have probability O(1/n) by the stub bound. Thus the conditional simplicity ratio tends to one. The expected number X_F of unrooted copies in the uniform simple regular graph is consequently

    E X_F ~ n^{v-e} product_w (D)_{deg_F(w)} / (|Aut(F)| D^e).

The same argument without asymptotic equality gives O(n^{v-e}) for any fixed motif. See also Janson, *The probability that a random multigraph is simple*, Combin. Probab. Comput. 18 (2009), 205--225, https://arxiv.org/abs/math/0609802 , and Wormald, *Models of random regular graphs*, Surveys in Combinatorics (1999).

Let X=sum_{F in M_D} X_F. Every connected graph F of minimum degree at least two and positive excess rho has the property that every proper subgraph J has e(J)-v(J)<=rho-1. Indeed, deleting edges alone strictly reduces excess. If a nonempty proper subset S of vertices is retained, write T=V(F) minus S. Connectivity gives at least one crossing edge, while min degree two gives sum_{x in T} deg(x)>=2|T|. The number of removed edges is (that sum + number of crossing edges)/2, an integer >=|T|+1. The empty subgraph has excess zero. This also covers non-induced J. Therefore the intersection of two distinct copies of leading motifs has excess at most rho_D-1: if it were the whole of one, it would be a proper subgraph of the other, impossible at equal excess. The union has excess at least rho_D+1. There are finitely many possible union types, and the stub bound gives E[X(X-1)]=O(n^(-rho_D-1)). First and second moment inclusion-exclusion now gives P(X>0)~E X~c_D n^(-rho_D).

Any equality graph yields a template. A nonminimal template has integer excess >=rho_D+1, so the probability that any such template occurs as a subgraph is O(n^(-rho_D-1)). Minimal templates contain a leading motif. This proves P(E_n) <= P(X>0)+O(n^(-rho_D-1)).

For the converse, fix for each F in M_D a minimal template K reducing to F. The deleted vertices are pendant trees attached to F; a connected graph with nonempty 2-core has no other type of deleted component. Conditional on a prescribed realization of F in the configuration model, expose a bounded number of its remaining stubs, and then the stubs of the freshly reached vertices, to embed these fixed trees, avoiding all previously exposed vertices. At every step the number of forbidden stubs is bounded and the denominator is Dn-O(1), so collision probability is O(1/n). There are enough unused stubs at each vertex because K has maximum degree <=D. Also expose or test the remaining stubs on the bounded embedded vertex set to rule out all unwanted edges inside K; this costs failure probability O(1/n). Conditional on simplicity the failure bound remains O(1/n) because the conditional simplicity probability is bounded below. Hence the expected number of leading copies that do not extend to an induced K is O(n^(-rho_D-1)), by the same stub count. A successful K gives equality by the saturated-root criterion. This proves the matching lower bound and the stated asymptotic.

For D=2 use the known co-degree-three criterion: failure iff every component of H is a triangle. Uniform labeled simple 2-regular graphs have exponential generating function exp(sum_{ell>=3} z^ell/(2ell))=(1-z)^(-1/2)exp(-z/2-z^2/4). Its n-th coefficient is asymptotic to e^(-3/4)/sqrt(pi n), by the binomial coefficient asymptotic and analytic factor. The triangle-only count is n!/(6^(n/3)(n/3)!), giving the result. D=0,1 follow directly from the first two co-degree classes.

## 4. Analytic small-degree motifs

For D=3 use Agent 42's [exact criterion](regular-parameter-agent42.md): two nonadjacent vertices v,u with common independent neighbors a,b,c, and an external z adjacent to a,b but not c. Equivalently H has an induced K_(3,3) minus one edge (the degree-three vertices are saturated). This motif has v=6,e=8, automorphism order 8 and degrees 3,3,3,3,2,2. Its excess is 2. Distinct copies overlap only with smaller excess as above; an extra edge between its two degree-two vertices increases excess and is negligible. Hence c_3=6^6/(8*3^8)=8/9. This also proves positivity of the minimum template excess: a template embeds in some finite D-regular completion (or use the exact finite enumeration of the two root orders); applying the cubic characterization locally requires this connected excess-two motif within bounded distance of the witness. The enumeration below supplies an independent direct proof that all templates have excess at least two, so no regular-completion premise is needed.

For D=4 the first singleton forces either a diamond K_4 minus one edge (adjacent row) or a K_(2,4) (nonadjacent row). The latter has excess 2. A diamond with no edge between its low-degree vertices extends, except with O(1/n) conditional probability, to an induced root template: choose one of the degree-three diamond vertices as root, and its fourth neighbor outside the diamond. In H the four root neighbors induce a 3-vertex path plus an isolate; in G they induce a triangle with a pendant edge. The symmetric double cover of this latter graph has a unique perfect matching (remove the pendant leaf and its neighbor, then the remaining edge). Thus the sole leading motif up to isomorphism is the diamond, with excess 1, degree list 3,3,2,2 and automorphism order 4. Its coefficient is 24^2*12^2/(4*4^5)=81/4.

## 5. All-degree quadratic exponent bounds

For D=2m, choose coincident roots and let the other 2m vertices be ordered 1,...,2m in the left list and in reverse order in the right list. No matching loops occur. Forced H-edges among them are precisely the unordered distinct pairs with i+j<2m+1, of which there are m(m-1). The root joins all 2m. Every degree is <=D; hence the connected template has e=m^2+m and v=2m+1, giving rho_D<=m^2-m-1.

For D=2m+1 (m>=1) use distinct roots with t=2 exclusive vertices A1,A2 and B1,B2 on each side, and I of size 2m-2 common nonroot vertices. First match the I vertices in forward/reverse order as above, then (B1,a),(B2,A1),(b,A2). The root edges number 2D-1. Within I there are (m-1)(m-2) forced H-edges; every I vertex joins A1,A2 (4m-4 edges); the other forced edges are B1-A1,B1-A2,B2-A2. There are no conflicting G-edges. All vertices have degree <=D: an I vertex has at most (2m-3)+4=D, an A vertex at most 1+(2m-2)+2=D, a B vertex at most 3. Thus e-v=m^2+3m-2, proving the upper bound.

For any distinct-root template, with t=|U minus W| and s=D-t-1 common nonroot vertices, the root edges number 2D-1 and v=D+t+1. Of the D(D-1)/2 strict upper-triangular cells, at most 2D-1 involve a root and at most s are actual loops; all others specify distinct-vertex nonroot H-edges, each counted at most twice. Therefore

    e-v >= s-1 + (D(D-1)/2 - (2D-1) - s)/2
         = D(D-1)/4 - D - 1/2 + s/2.

For coincident roots, the same count with no root cells and at most D loops gives e-v>=D(D-1)/4-D/2-1. These lower bounds and explicit upper constructions prove rho_D=D^2/4+O(D). They do not prove the apparent parity-dependent exact formulas.

## 6. Exact finite census

The C++ enumerator [random-regular-cores-agent26.cpp](../sims/random-regular-cores-agent26.cpp) implements exactly the finite forced templates, using a 128-bit unordered-pair mask for up to 16 vertices. For coincident roots fix the left order by relabeling and vary the right permutation; odd D impossible by the symmetric matching argument. For distinct roots enumerate t=1,...,D-1 and s=D-t-1, with root/overlap labels fixed. Relabel the B and I groups to put their left subsequences in increasing order and relabel the A group to put its right subsequence in increasing order. This loses no isomorphism type. Odd D and t=1 cannot occur by overlap parity; the independent checker includes those cases. An unspecified H-edge could only increase excess, so no free-edge enumeration is necessary. For each permutation pair, reject contradictory constraints or degree excess; keep all distinct masks at the minimum. The reported fourth field is the number of candidates at or below the incumbent minimum when visited, not the total number of feasible templates.

The Python [classifier and independent small-degree brute force](../sims/random-regular-cores-agent26.py) computes actual 2-cores, removes isomorphic repetitions by exact NetworkX graph isomorphism, counts automorphisms by exact enumeration and evaluates rational constants. It also separately enumerates all orders without the symmetry reduction for D<=5. Commands:

    g++ -O3 -std=c++17 random-regular-cores-agent26.cpp -o /tmp/grundy-cores
    python random-regular-cores-agent26.py /tmp/grundy-cores

Executed locally with NetworkX 3.6.1. Reduced permutation pair counts for D=3,...,8: 9,472,2225,52056,406063,8096768. Unreduced counts for D=3,4,5: 72,2304,57600, all with identical minimum and motif isomorphism classes. Exactly one distinct leading motif for each of the six degrees. No probabilistic simulations were used. The first two values also have the independent short proofs above.

## 7. Scope and review

The fixed-degree probability law follows from the candidate two-root theorem and standard configuration-model estimates; no independent review of either new proof or census is claimed. A scoped search for random regular graphs and the Grundy minimum-degree equality question retrieved standard random-graph subgraph/simplicity estimates, not this equality-event law. This is not exhaustive novelty clearance. The original unrestricted structural characterization remains a candidate pending independent reviews. No change to the verified original count. Next questions: prove or disprove the parity-dependent exact excess formulas and classify all leading motifs for arbitrary D, rather than enlarging the permutation census blindly.
