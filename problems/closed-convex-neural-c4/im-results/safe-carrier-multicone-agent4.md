# Safe convex carriers for simultaneous optional-pair inflation

Agent4 — 2026-12-05, issue #3843. Author-level constructive partial theorem for Liu Open Problem 6.2. General question remains open; independent reviews and priority pending. No new verified-original count. This extends [anchored simultaneous inflation](anchored-pair-inflation-agent4.md) and [the three-field carrier/rigidity theorem](convex-carrier-2sat-agent4.md).

## 1. Safe-carrier theorem

Let C be a closed convex 3-sparse code containing empty, with compact convex realization (U_i) in a real Euclidean space E. Write A_j for the exact singleton atom U_j minus the union of all other fields. Let F be any finite collection of missing pair faces. On the endpoint set of F form the graph with edges F; write R for one of its connected components (as a set of vertices).

Suppose for each component R there is a compact convex carrier Q_R satisfying:

* U_i is contained in Q_R for every i in R;
* Q_R is contained in the union of the original fields;
* for every i in R and every distinct j with singleton j present, if ij is a missing pair face not in F, then Q_R is disjoint from A_j.

Then C union F is closed convex. The result requires neither anchored endpoints nor a common third. If fields and carriers are rational polytopes, the output can be rational polytopal.

**Proof.** Each missing pair face e=ij has a unique third k_e: the nonempty intersection U_i intersect U_j is convex and is covered by finitely many disjoint closed triple intersections, because no fourfold point exists. Connectedness forces just one. Pick p_e in this core. Take a compact convex body T containing all fields and carriers, with finite diameter D. Let m=|F| (the empty case is immediate), identify extra coordinates t with R^m, and write v_e for the standard unit vector indexed by e. Define

    G = conv((T,0) union {(p_e,v_e): e in F}),
    V_i = G intersect (U_i times R^m) intersect {t_e <= h for all e},
    H_e = G intersect (Q_R times R^m) intersect {t_e >= h},

where R is the component containing e and 1/2<h<1. Set W_i=conv(V_i union union_{e incident to i} H_e) if i is an endpoint, and W_i=V_i otherwise.

All these fields are compact convex. The tags in G satisfy t_e>=0 and sum t_e<=1. The projection of H_e is within (1-h)D of p_e, since every point with tag t_e has weight t_e on the e-th apex and remaining projection in T. As p_e belongs to both old endpoint fields, convexity of distance to a convex set gives

    projection(W_i) contained in U_i + (1-h)D times unit ball.

For h sufficiently close to one, no old nonface can acquire a common point of the W_i. Otherwise for one fixed nonface we could pass along a sequence h tending to one to a convergent sequence of projected common points in compact T; its limit belongs to every original field of that nonface. Finiteness of C supplies a uniform h. In particular every new label of size three is an original word, and no label has size greater than three. At base t=0 every W_i agrees exactly with U_i, since every cap has some strictly positive tag and tags cannot cancel in a convex combination. All old words survive.

**High regions.** If t_e>h, every V_i and every other cap H_f has t_e<=h (for f different from e, t_e<=1-h). By convexity only endpoints of e can be present at this point. Their projections belong to their common component carrier Q_R, so any point of either endpoint field with t_e>h actually lies in H_e and hence belongs to both. The only possible nonempty label is e, which occurs at (p_e,v_e).

**Central region.** If all t_e<=h, the old label of the projection x is contained in the new label: each original membership is in V_i. A new membership of endpoint i implies x in Q_R, and therefore an original nonempty label by the second carrier condition. It follows that a new singleton cannot appear. If an unwanted new pair ij appeared, its old projection label would have to be exactly one of its singleton endpoints, say j, and i would be a newly acquired endpoint membership. (An old empty label cannot acquire any endpoint membership.) The no-new-nonface bound implies ij is a face. If ij is missing and not in F, x in Q_R intersect A_j contradicts the third condition. All larger labels are already accounted for. Thus every central label belongs to C union F. Outside G the label is empty. This proves the theorem.

For rational polytopal inputs take rational p_e and h, and a rational box T; finite hulls, products and intersections preserve rational polytopes. The argument does not require that the original realization be nondegenerate.

## 2. A combinatorial convex-union certificate for carrier groups

A set S of neurons is safe for R if it contains R, and for each i in R and each j in S distinct from i whose singleton is present, ij is either a nonface, a present pair word, or in F. If the union of the fields indexed by S is convex, it is a carrier Q_R: it contains all endpoint fields, is covered by original fields, and a singleton atom A_j can meet that union only if j is in S. In particular a convex union of missing-singleton fields containing R is automatically safe. This applies to arbitrarily many overlapping target pairs inside a single certified union.

Here is a sufficient certificate to build such convex unions directly from C. Start with singleton groups, and whenever groups L,M have convex field unions X,Y, respectively, use either of the following merge rules:

* containment: every word meeting L meets M (or conversely), so X is contained in Y (or conversely);
* cover separation: some word meets both L,M, and there are two sets E_X,E_Y of external neurons (outside L union M), such that every word meeting L but not M meets E_X, every word meeting M but not L meets E_Y, and no word meeting both L and M meets both E_X and E_Y.

Then X union Y is convex. For the second rule, put P_X=union_{j in E_X} U_j and analogously P_Y. The hypotheses give X intersect Y nonempty, X contained in Y union P_X, Y contained in X union P_Y, and X intersect Y intersect P_X intersect P_Y empty. This is the two-set rigidity lemma (Chan–Johnston–Lent–Ruys de Perez–Shiu, Lemma 4.19, credited in our earlier carrier paper). To see it, if a segment L0=[x,y] with x in X,y in Y fails to lie in X union Y, then L0 avoids X intersect Y, else convexity of X,Y would cover both halves. Choose z in X intersect Y nearest L0. On [x,z) every point belongs to X but not Y: a common point would have distance to L0 strictly less than the positive minimal distance of z. Hence [x,z) lies in P_X. Similarly [y,z) lies in P_Y. Their closedness gives z in both covers, a contradiction.

Each cover-separation check is a 2-SAT instance even if the neuron groups overlap. For every external j introduce Boolean variables x_j,y_j encoding membership in the two cover sets. A word w meeting L not M gives the positive clause OR_{j in w outside L union M} x_j; the corresponding M-only word gives a y-clause. These clauses have at most two literals by 3-sparsity (an empty clause is unsatisfiable). For each word w meeting both groups and every ordered pair of external elements j,l in w (including j=l), add the negative clause not x_j OR not y_l. The clauses exactly enforce the required covers. At most a constant number of clauses is generated per word. Thus each proposed merge can be checked in time linear in the explicit code size and number of neurons by standard 2-SAT, with a direct certificate given by the resulting assignment.

One may search the subset lattice for a safe group with a binary merge certificate, restricting the search to subsets of safe neurons for the target component. The search itself need not be polynomial, since the number of candidate groups is exponential; we make no completeness claim for this rigidity method. The certificate is polynomial per merge and independent of the particular geometric realization. The one-pair endpoint–third test in the earlier paper is a special use of the same two-set rigidity lemma; here the merge closure can certify a larger carrier group instead.

## 3. Explicit arbitrary-size separation from the three-field carrier test

In a base plane let Q be the filled triangle with vertices (0,0),(2,0),(0,2). Let A,B,C0 be the three closed sides (A horizontal, B vertical, C0 hypotenuse). Use labels a,b,c respectively. Define K=Q intersect {x+y<=1}, D=Q intersect {x+y>=1}, with labels k,d. For q>=1 choose pairwise disjoint nondegenerate closed intervals S_i in the relative interior of A where 1<x<2, with labels s_i. The exact nonempty base-plane labels are

    k, d, kd, ak, bk, abk, ad, bd, cd,
    akd, bkd, acd, bcd, ad s_i (1<=i<=q).

Indeed, strict interior points off the line x+y=1 have just k or d; on that line away from its two side intersections the label is kd. The open sides have their respective pair with k or d, except for the inserted s_i intervals, with the three vertices and the two boundary crossings giving exactly the listed triples.

Take q independent plane layers. In layer i let the fields of k,s_i,f_i be [0,2]^2, [2,4]^2, [4,6]^2, respectively, and the field of e_i be the segment from (1,1) to (5,5). Their nonempty labels are

    k, s_i, f_i, k e_i, s_i e_i, e_i f_i, k s_i e_i, s_i e_i f_i.

Join the q+1 layer realizations affinely in mutually independently tagged affine subspaces; take the convex hull of the copies of each neuron across the layers in which it is present. The normalized barycentric layer coordinates are unique, so mixed labels are intersections of the active layer labels. The base and layer i share only k and s_i; these never cooccur on the base. Distinct nonbase layers share only k. Hence every nonempty mixed label is a present singleton k or s_i. The exact joined code C is the union of the listed labels and empty, is closed convex, and is 3-sparse. Rational intervals, e.g. S_i=[1+(3i-2)/(3q+1),1+(3i-1)/(3q+1)] times {0}, give rational polytopal input.

Set F={ab,ac,bc}; the original third neurons are k,d,d respectively. These are all missing pair faces and a,b,c all lack their singletons. Moreover a,b are unanchored, and both have maximal triples outside the third k of ab (acd,bcd). The common carrier for their target component {a,b,c} is the pure-base triangle Q. It contains all three side fields and is covered by K and D in that layer. The only singleton atoms meeting Q are k,d; each pair from a,b,c to these neurons is present or a nonface (ck). The safe-carrier conditions hold even though the other missing pair a s_i has singleton s_i present, since its singleton atom is outside Q. Consequently all three target pairs are simultaneously addable for every q.

In this exhibited realization the earlier three-field carrier condition fails for every one of the three targets: the convex hull of any two sides is Q; the union of those sides and their designated third does not cover Q, as witnessed by an interior point in the other half. In particular neither endpoint-third union for ab is convex (e.g. the segment from (2,0) to (0,1) leaves A union K; similarly for B), and the previous pair-union rigidity test fails since k has an exclusive singleton word. This is separation from sufficient criteria on the exhibited realization, not a claim that no alternative realization could satisfy them.

The family also retains the earlier hard combinatorial features. For ab the opposite-endpoint radius seeds include a and b because bk and ak are present. Weak covering arrows reach k; k s_i is a free hole with third e_i, giving strict k -> e_i and weak e_i -> k. Neither this hole nor s_i f_i can use the single-hole absorber designation e_i, because e_i f_i or k e_i respectively avoids its endpoints. The finest target projection block is the full 5+3q-neuron code: the unanchored a,b reach c,k,d and all s_i, each hole k s_i forces e_i, and its unanchored singleton reaches f_i. These cycles and the full block are properties of the explicit code.

## 4. A one-sided local cap test for a mixed target

If ab is missing, a has no singleton and b has a singleton, only b needs to be enlarged. In a compact realization write A=U_a, B=U_b. Suppose there exist p in A intersect B and epsilon>0 such that

    conv(B union (A intersect closed_ball(p,epsilon)))

avoids the singleton atoms A_j of all present singleton neighbors j for which bj is a missing pair face. Then C union {ab} is closed convex.

For 0<delta<=epsilon replace B by B_delta=conv(B union (A intersect closed_ball(p,delta))). All other fields stay unchanged. Every point of B_delta is within delta of B because p belongs to B. As delta tends to zero, compactness preserves nonfaces and a fixed witness of each old word. Any new membership of b at an old empty label creates allowed singleton b; at an old singleton j it creates bj, which is allowed by the hypothesis and no-new-nonface bound. At an old pair it creates an old triple, and no old triple gains b. Hence the perturbed fields realize exactly C. Near p every point of A belongs to B_delta, by construction. In one further coordinate cone the ambient body to (p,1); retain a,b for all heights and all other fields only up to h<1. Take h close enough to one that higher slices project inside the neighborhood of p in which A is contained in B_delta. Then above h the only nonempty labels are b or ab, while below h the old code is unchanged, and the apex realizes ab. All old witnesses persist at the base. This gives a local test that does not require the entire convex hull of both endpoints to be covered by old fields. For rational polytopes the ball can be replaced by a sufficiently small rational box centered at a rational p.

The safe-carrier theorem and local mixed test do not decide existence of a suitable realization in general. No complete Liu §6.2 proof or counterexample is asserted.
