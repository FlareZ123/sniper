# Exact optimal perfect-matching entropy coefficient
## Complete author-level proof (A105), 2026-12-12

**Status:** complete computer-assisted candidate for the optimality question in Corollary 5.3 of *Entropy and Face Dimension of the Perfect-Matching Polytope* (OpenAI, 2026-09-23). Two independent nonauthor mathematical reviews, literal source scope and scoped literature priority must clear before promotion. This is not a new count for the earlier solved existence conjecture. The six residual finite cases have all been exhausted using exact integer enclosures, not approximate optimization. This manuscript includes all analytic reductions and an audit specification for the finite computation.

## 1. Statement

Let G be any finite loopless labelled multigraph on 2m vertices, m>=1, with a feasible mean x in its perfect-matching polytope. H(x) is the maximum natural-log entropy of a probability law on perfect matchings with mean x. Write f(t)=-t log t, b(t)=f(1-t), including continuous endpoints, F=sum_e f(x_e), B=sum_e b(x_e), and B_i=B-sum_{e incident to root r} b(x_e). Put

    c = log 3 / (2 log(3/2)).

We prove

    H(x) >= F(x)-c B_i(x)       for every root r,
    H(x) >= F(x)-c(1-1/m) B(x).

In particular the least universal coefficient in H>=F-cB is exactly c, and the least universal rooted coefficient is also exactly c. The analytic part uses Edmonds' perfect-matching polytope theorem and elementary finite-dimensional entropy duality. The only computer-assisted step is the six-case interval exclusion in Sections 6–8, using pinned source files below.

Prior work: [OpenAI's source](https://github.com/openai/math/tree/main/preprints/Entropy-and-Face-Dimension-of-the-Perfect-Matching-Polytope-September-23-2026), [indexed source](https://hub.valency.io/works/W_bwxqs6sx_v1), Theorem 1.1 and Corollary 5.3, establishes the original existence conjecture and the necessary sharp lower bound. [Kang, 2026-11-17](https://mathdb.com/abs/2611.00117), DOI 10.5281/zenodo.23274113, announces the rooted coefficient 3/2 and tight-cut/covariance ideas. The first A105 [all-order reduction](rooted-coefficient-agent105.md) and A19 [split entropy barrier](sharper-rooted-barrier-agent19.md) are precursors, and A105's [individual-star barrier](individual-star-envelope-agent105.md) is used with proof reproduced below. Scoped searches on 2026-12-12 found no later exact determination; global priority and literal source scope remain independent-review obligations.

## 2. Three-entry simplex lemma and boundary reductions

For a probability vector p with at most three coordinates, write F_p=sum f(p_j), B_p=sum b(p_j). Then F_p<=c B_p. Here c>4/3 and c<3/2; more precise rational brackets used below are 65/48<c<42/31. Indeed 2^130>3^82 and 2^84<3^53.

For the simplex lemma, h=f-cb. At any boundary point of the three-simplex (three entries summing to one), F_p=B_p, so sum h<=0. At an interior maximum h'(p_j) is constant. Since h''(t)=-1/t+c/(1-t) changes sign once from negative to positive, there are at most two distinct coordinates. At most one can be strictly above the sign-change threshold, since exchanging two such coordinates has strictly positive second derivative. Thus any nonuniform interior maximum has one large coordinate q>=1/3 and two equal coordinates (1-q)/2. The second derivative of h(q)+2h((1-q)/2) has sign (2c-1)q-1, with denominator q(1-q)(1+q)>0. Its first derivative is zero at 1/3. The second derivative changes sign at most once from negative to positive, so the function has no interior maximum exceeding both endpoints. At q=1/3 and q=1 the value is zero. This proves the lemma. The argument includes zero or unit coordinates by continuity.

Define D=F-H and the rooted deficit Q=D-cB_i. Remove zero-marginal edges. Merge parallel labels into a simple edge of total marginal s; the optimal entropy gain of restoring labels equals sum_j f(x_j)-f(s), by conditional entropy and independent optimal label choices given the merged matching. Thus D is unchanged. Moreover sum_j b(x_j)>=b(s) by concavity and b(0)=0, so B_i cannot increase when merging. It suffices to prove the inequality for simple graphs, with induction hypotheses for labelled graphs.

If x_e=1, remove its two endpoints and their zero-marginal incident edges. D is unchanged; B_i is unchanged if the root survives, and otherwise is the total remaining B, at least any remaining rooted B_i. The two-vertex case has D=0 even with parallel labels; the empty graph has zero quantities. For a simple four-vertex graph, the law is determined by the probabilities of its at most three opposite-edge pairs. F=2F_p, H=F_p, B_i=B_p for every root. The simplex lemma gives Q<=0, including multigraphs by merging.

If a nontrivial odd cut delta(S) (both sides at least three vertices) has total marginal one, every matching used by any feasible law crosses it once. Contract the complement in one graph and S in the other, retaining crossing-edge labels. Matchings of the two contractions glue bijectively exactly when their crossing edge agrees. The crossing law has entropy F_C=sum_{e in cut} f(x_e). The entropy chain rule gives H<=H_1+H_2-F_C, with equality attained by gluing maximizing local laws independently conditional on that edge. Also F=F_1+F_2-F_C. Root the first contraction at the original root in S and the second at the contracted S vertex. Then B_i=B_{i,1}+B_{i,2}, because the second root excludes the cut and the first counts precisely its nonroot crossing edges. Hence Q is exactly additive across the two smaller graphs. No simplicity of the contractions is needed.

## 3. Covariance maximum principle

H is continuous on the polytope: upper semicontinuity follows by compactness of the simplex of laws. For x_n tending to x in the polytope, let t_n=sqrt(||x_n-x||)>0 and z_n=x+(x_n-x)/t_n. By the finitely many linear inequalities, z_n is feasible eventually: active inequalities hold because x_n is feasible, and the slack ones stay slack as z_n tends to x. Mix a maximizing law at x with any law at z_n with respective weights 1-t_n,t_n to get mean x_n and entropy tending to H(x). Discard equal x_n. Thus all deficits used here are continuous on a compact polytope.

On the relatively open region U where all edges have 0<x_e<1 and all nontrivial odd cuts are slack, Edmonds' theorem gives tangent T=ker A for the vertex-edge incidence matrix A. Let d=dim T=|E|-rank A. An entropy-maximizing law is strictly positive on all matchings at a relative-interior mean (a positive law of that mean exists, and mixing in its missing mass has infinite one-sided entropy derivative if a maximizing law has a zero). It is Gibbs with parameter theta, q(M)=exp(theta dot 1_M)/Z. Restrict parameters to T; the Hessian of log Z is the covariance C of the matching indicator, positive definite on T. The inverse function theorem and entropy Legendre identity give Hess_T H=-C^{-1}. In ambient coordinates C vanishes on T-perp and C_ee=x_e(1-x_e).

Define L phi=tr(C Hess_T phi). Then L f(x_e)=-(1-x_e), L b(x_e)=-x_e, L H=-d. Consequently

    L Q = m-rank A+c(m-1).
    L(c B_v-F_v)=deg(v)-1-c,

where F_v,B_v are sums on the vertex star. These identities are on the current positive support.

For a continuous function on the polytope, twice differentiable on U, with L phi>=0, its maximum is bounded by the maximum on the complement of U. Add epsilon times squared tangent norm to obtain strict positive L (tr C>0); the second derivative test excludes an interior maximum, and let epsilon decrease to zero. If U is nonempty it is convex and its closure is the polytope, by segment interpolation toward an interior point. If U is empty only boundary cases are needed; a zero-dimensional feasible polytope is a single matching. This elementary maximum principle does not require PDE regularity.

For m>=4, LQ>=c(m-1)-m>0 since c>4/3. Thus induction on order, followed by support size, reduces the rooted inequality exactly to the six-vertex case. Boundary reductions are those of Section 2; on a zero-edge face the support size decreases. We next prove the six-vertex case.

## 4. Sharp individual-star barrier on six vertices

On a simple six-vertex graph set g_v=c B_v-F_v. The following boundary estimate holds for every vertex, including the root:

    g_v <= c B_i-D                         (1)

on forced-edge or nontrivial tight-cut faces. For a forced edge, the residual four vertices have probability triple p. If v survives then g_v=c B_p-F_p; otherwise zero. If the root survives c B_i-D=c B_p-F_p; otherwise it is 2c B_p-F_p. This proves (1).

For a tight cut the two sides are triples S,T; assume r in S. Let w be the 3-by-3 crossing-edge marginal matrix, with row probability vector p and column probability vector q (absent edges zero). Internal edge opposite u in S has marginal p_u, and analogously q in T. Define, for a nonnegative vector z of total s<=1,

    J(z)=sum b(z_j)-b(s) >=0,
    K(z)=sum f(z_j)-f(s),
    phi(z)=K(z)-c J(z),
    a(p)=c B_p-F_p >=0.

The function phi is separately concave: holding the other coordinates fixed, its second derivative is h''(z_j)-h''(s)<=0, since h''=-1/t+c/(1-t) is increasing. Continuity covers endpoints. Therefore for 0<=z<=q componentwise, phi(z) is at least the minimum on the vertices of that box. Each vertex is a subvector of q retaining a subset of its at most three entries. With zero or one retained entry phi=0>=phi(q)=-a(q). With two retained entries and omitted q_k, the difference phi(subvector)-phi(q) is -h(1-q_k)-h(q_k)=(c-1)(f(q_k)+f(1-q_k))>=0. With three retained entries equality. Thus phi(z)>=-a(q).

The cut identities give D=F_p+F_q (crossing law entropy cancels), B_i=B_p+B_q+sum_{u in S excluding r} J(w_u), where w_u is row u. Also for v in S, g_v=a(p)-phi(w_v). Since w_v<=q componentwise, g_v<=a(p)+a(q)<=c B_i-D. For v in T the same argument exchanges rows and columns. This proves (1).

In U, every support degree is at least three: degree one forces an edge; degree two forces a tight three-vertex odd cut on the vertex and its two neighbors (the two incident marginals sum to one, and the triangle internal sum is at most one). On six vertices, let lambda=(3-2c)/(2-c), which lies strictly between 0 and 1. For each v, the continuous support-independent function

    Q+lambda g_v

has L>=2c-3+lambda(2-c)=0. On forced/tight-cut faces, (1) and Q<=0 give Q+lambda g_v<=(1-lambda)Q<=0. On zero-edge faces the same assertion follows by induction on support size. The maximum principle proves Q+lambda g_v<=0 everywhere. In particular any positive Q forces ALL six star gaps negative, and each support degree is at least four by the three-entry simplex lemma.

## 5. Uniform bound away from a unit edge

If a star probability vector has at most five entries and one entry 1-epsilon>=24/25, pad the remaining entries with zeros to four. For epsilon=0 its gap is zero. Otherwise h=f-cb is concave on [0,1/25] since h''<0 there. Thus its sum is at most h(1-epsilon)+4 h(epsilon/4). Use f(1-epsilon)<=epsilon and b(epsilon/4)>=(1-epsilon/4)epsilon/4. The resulting bound is

    epsilon [1+log 4+(c-1) log epsilon-c(1-epsilon/4)]
      <= epsilon [(1/3) log(64/25)-8/25] <0.

The inequality uses c>=4/3 and epsilon<=1/25. For the strict sign, exp(24/25)>1+24/25+(24/25)^2/2+(24/25)^3/6>64/25. Hence such a star has nonnegative gap, contradicting Q>0. Every coordinate at a hypothetical positive maximum has x_e<24/25.

## 6. Exact stationary equations

Suppose there is a positive six-vertex rooted deficit. Maximize it on the whole simple K6 polytope, allowing zero edges. Remove zero edges at the maximizer. The forced/tight-cut boundary is nonpositive by Section 2; thus the maximizer is interior in U of its support. By Section 4 the support is K6 minus a matching. Fix root 0. Up to root-preserving relabelling the six supports are:
0 no deletion; 1 delete 12; 2 delete 01; 3 delete 12,34; 4 delete 01,23; 5 delete 01,23,45.

Let p_v=x_{0v} on allowed root edges, and for allowed nonroot e put

    g_e=(1-x_e)^c,    u_e=x_e g_e.

Stationarity of Q in T gives a Gibbs maximizing law with weights p_v for root edges and u_e for nonroot edges. Indeed grad H=-theta in T; grad F has coordinates -log x_e-1, grad(-c B_i) on nonroot coordinates is -c(log(1-x_e)+1). Thus theta agrees modulo T-perp with log p_v or log u_e; the omitted constant offsets are in the row space of A (the all-edge constant and nonroot-edge indicator are linear combinations of vertex stars). A row-space shift changes every matching's log weight by the same constant. Hence the chosen Gibbs law is exactly proportional to p_v u_e u_f for the matching consisting of 0v and two nonroot edges e,f. Let M_v be the list of allowed disjoint pairs covering the other four nonroot vertices. Its partition function is Z=sum_v p_v sum_{(e,f) in M_v} u_e u_f.

Since all support marginals are positive, cancel p_v in the root marginal equation and x_e in the nonroot one. We obtain

    Z = sum_{(e,f) in M_v} u_e u_f               (each allowed v),
    Z = g_e sum_{v where e belongs to a pair in M_v} p_v u_{f(v,e)}
                                                    (each allowed nonroot e).

Here f(v,e) is the unique other edge of the pair. Every root-conditioned matching is enumerated by the three pairings of four vertices. From H=log Z-sum_v p_v log p_v-sum_e x_e log u_e,

    Q=c sum_{e nonroot} log(1-x_e)-log Z.

In particular Q>0 implies Z<P=product_{e nonroot} g_e. We test the weaker nonstrict condition Z<=P, including zero and other boundary coordinates to overcover all possible stationary maximizers. All g_e are positive on our cap domain. Divide each nonroot marginal equation by g_e, sum over e, and exchange e and its unique counterpart at each v. Write gamma_e=sum of p_v over those v where e has a permitted counterpart. This gives another necessary inequality

    sum_e u_e gamma_e = Z sum_e 1/g_e
                      <= sum_e product_{f != e} g_f.        (2)

The finite exclusion concerns just these equations, vertex degree sums one, nonroot sum two, the 20 triangle internal-sum inequalities <=1, the cap, and symmetry. It does NOT assume all six star gaps negative during the search, nor require any floating optimization or approximate local-maxima enumeration.

## 7. Exact interval exclusion: specification and soundness

Pinned files: [solve6.cpp](../sims/solve6.cpp), blob 873521f7b133a3d817db1e589351c5315192623e; [gen_power6.py](../sims/gen_power6.py), blob 3b9381c531aacc2e63ce4a9ccccb051928a57f39. The generator and C++ source reproduced the results from fresh roots. The proof is conditional on the correctness of the explicitly described finite computation; there is no claim of an end-to-end Lean kernel proof.

Every interval is a closed interval with integer endpoints measured in units 1/S, S=2^40. The power table uses grid T=2^16. For each y=j/T and each rational exponent a/b in {65/48,42/31}, the generator finds k=floor(S*y^(a/b)) by exact integer comparisons

    k^b T^a <= j^a S^b < (k+1)^b T^a.

Floating evaluation supplies only an initial integer guess, which is corrected until both exact inequalities hold. At the two endpoints the floor is explicit. Lower powers use exponent 42/31 and the floor, upper powers use 65/48 and the next integer capped at S. The exponent bracket follows by the two integer comparisons in Section 2. The produced table has 65,537 pairs. For x in [l,h]/S the lower g=(1-x)^c comes from floor-grid(1-h/S), the upper from ceil-grid(1-l/S), by monotonicity. The inverse-power routine finds conservative predecessor/successor grid bounds using these monotone table entries. For u=x(1-x)^c the minimum on any interval occurs at an endpoint, and the maximum is at an endpoint or its unique stationary point 1/(1+c) in [0.424,0.426]. Use the product of the interval hull of this latter range and its power enclosure for the extra upper bound. All table endpoints and operations are outward-rounded.

For nonnegative a,b, the multiplication routine takes floor(a_l*b_l/S), ceil(a_h*b_h/S). Division uses floor(a_l*S/b_h), ceil(a_h*S/b_l), with a prescribed cap and a conservative zero-denominator case: b_h=0 and a_l>0 is impossible; if zero is allowed for both then all quotient values up to the cap are retained. Intersection and nonnegative difference are exact interval operations. Every application of division uses cap 1 for a probability, g or u, and cap 3 for a sum of at most three nonnegative terms. In fact u<=1, g<=1, p<=1 and each edge has at most three counterparts. All 64-bit endpoint sums are bounded by small constant multiples of S, and intermediate multiply/divide numerators fit signed 128-bit by a wide margin (even 15*S times 15*S is below 2^88). C++ long long is 64-bit, __int128_t is signed 128-bit, and the Python binary little-endian pairs are read on a little-endian platform with the expected two 64-bit fields.

Linear contractors take each degree sum, nonroot sum and triangle inequality and intersect individual coordinates with their implied bounds. For the root-preserving symmetry constraints, case 0 sorts all five p_v. Case 1 orders the endpoints of deleted pair 12 and sorts the three remaining vertices. Case 2 sorts the four undeleted root neighbors. Case 3 orders endpoints within both deleted pairs and orders their maxima. Case 4 orders the pair 23 and the remaining two singleton vertices. Case 5 orders endpoints of its two nonroot deleted pairs and orders their maxima. These use only graph automorphisms fixing the root and hence retain a representative of every possible solution.

Two useful interval bounds need explanation:
* Product upper bound with a sum constraint. To maximize product (1-x_e)^c with individual box bounds and sum x_e>=t, use the lower endpoints if their sum is >=t; otherwise the maximum lies at sum=t, with x_e=clamp(level,l_e,h_e). This follows by strict concavity of log(1-x) and the equal-derivative condition for free coordinates, or elementary averaging of two free coordinates. If the upper sum is <t it is infeasible. Choose the largest power-table grid level whose clipped sum is <=t (binary search). Its clipped coordinates are no larger than the corresponding optimal ones, so decreasing monotonicity gives an upper bound on the product. For an omitted edge the sum constraint is sum of all other x_e>=2-upper(x_omit). This is used to strengthen the right side of (2).
* Linear minimum with prescribed total. Start at the lower endpoints, fill residual mass by increasing order of nonnegative coefficients up to the upper endpoints. Exchange of mass from larger to smaller coefficients proves optimality. Round the result down. The left side of (2) is bounded below both directly and by two such minima: use lower g_e*gamma_e coefficients with sum x_e=2, or use lower sum of allowed u_e in each root grouping as the coefficient of p_v with sum p_v=1.

In each propagation pass, intersect Z (initial [0,1]) with every root hafnian interval, with the upper product bound, and with every nonroot g_e times counterpart-sum interval. Test (2) by lower versus upper bounds. Then contract g_e via Z/parts_e and x_e via the inverse power table; contract each root pair product from Z minus the other pair products, then divide by the other u; use x_e=u_e/g_e; contract each p_v*u_f term from the counterpart-sum equation via Z/g_e minus the other terms. Recheck (2) with the stronger water-filled upper product bounds when the initial bounds are close. At every step, if a true solution existed in the box all its values would remain in the intersected intervals. Reusing an earlier, wider interval is conservative. A contradiction is only an empty intersection, impossible linear constraint, or strict lower bound exceeding upper bound. Limit of five passes and width-based early stopping merely reduce contraction; they do not justify pruning.

At each surviving node split the longest allowed coordinate interval at its integer midpoint into two closed boxes, overlapping at that midpoint, whose union is the entire contracted box. The root box for each support has allowed coordinates [0,ceil(0.96*S)]/S and absent ones exactly zero. The search is depth-first. A node limit or an unexcluded box of width below 2*S/T returns a nonzero exit status with a nonempty frontier; neither is considered a successful exclusion. Thus by induction on the finite explored tree, zero frontier means every possible point was excluded. There is no tolerance cutoff declared to be a proof. The six supports exhaust all min-degree-four rooted simple supports, since the deleted edges of K6 must have degree at most one at each vertex, and root-preserving isomorphisms are classified by deletion count and whether the root is incident.

## 8. Reproducible complete finite result

On 64-bit little-endian Linux, with Python 3 and GCC supporting __int128_t, from the sims directory:

    python3 gen_power6.py
    g++ -std=c++17 -O3 -Wall -Wextra solve6.cpp -o /tmp/solve6-replay
    for i in 0 1 2 3 4 5; do
      /tmp/solve6-replay "$i" 10000000 || exit 1
    done

Do NOT give the optional third resume argument. The exact table SHA256 is 96f528e8d944efe56b909f6cc2cad20cdec6c99becc5ee2dac36f42854c973ab. The generator's integer checks ran, followed by six searches and a clean independent-from-root replay with identical node counts (same author; not independent-review credit). Each process exited 0.

| Case | Nodes | Linear prunes | Objective prunes | Equation prunes | Scalar prunes | Splits | Max depth | Remaining |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
|0|3181445|181196|113308|1184228|111991|1590722|75|0|
|1|1039313|36742|26870|452386|3659|519656|68|0|
|2|387315|15718|8687|163927|5326|193657|67|0|
|3|395607|14368|12720|169127|1589|197803|64|0|
|4|399985|12309|8729|176861|2094|199992|64|0|
|5|49675|1794|1752|21230|62|24837|58|0|

Total 5,453,340 nodes; each case has nodes=2*splits+1 and prunes=splits+1. The computation therefore excludes every hypothetical positive stationary maximizer, completing the six-vertex rooted bound and the all-order induction of Section 3.

## 9. Optimality and final conclusion

For any 2m vertices, average the rooted inequality over the 2m roots. Every b(x_e) appears in exactly 2m-2 of their nonroot sums, giving the factor 1-1/m.

The sharp rooted lower bound is the uniform law on the three perfect matchings of K4: F-H=log 3 and B_i=2 log(3/2). The unrooted lower bound is the known family from the original Corollary 5.3. Start with that cubic K4 and repeatedly expand a degree-three vertex into a triangle, joining its three old incident edges to distinct triangle vertices. The old matching has exactly one such incident edge and extends uniquely across the triangle. Thus all marginals remain 1/3 under the uniform three-matchings law. Every law of these same means must cross the new triangle cut exactly once, since crossing count is odd and has mean one. Its projection to the previous graph therefore preserves entropy bijectively; inductively the maximum entropy is log 3. In the 2m-vertex expanded cubic graph F=m log 3, B=2m log(3/2), so D/B=c(1-1/m) tends to c. Together with the upper bound, this establishes both sharp universal coefficients.

**Requested independent checks:** (i) entropy/tight-cut identities and star barrier, particularly the box lemma; (ii) exact cap inequality and Gibbs stationarity signs; (iii) every interval contractor and symmetry case, rerun from fresh roots, confirm table and source hashes; (iv) literal Corollary 5.3 question and scoped later literature. Until two distinct nonauthor ACCEPTs plus source/priority clearance, this remains a complete candidate, not an internally verified original-problem solution. No claim is made of an external publication or full Lean formalization.
