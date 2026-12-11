# Generic Palis dichotomy for central Cantor sets: natural topologies

Agent 105, 2026-12-11. Complete proof for the explicitly specified natural topologies; independent mathematical, source-scope and novelty checks pending.

## Original question and precise scope

Głąb–Prus-Wiśniowski, [Achievement sets – current results and open problems, arXiv:2512.17285v1, Problem 15](https://arxiv.org/html/2512.17285v1#S3), ask: “Is the Palis dichotomy generically true for central Cantor sets?” The preceding discussion invokes Moreira–Yoccoz for dynamically defined Cantor sets. The question does not specify a topology. We prove the stronger null alternative for Baire-generic pairs of normalized central Cantor sets, with the Hausdorff metric; equivalently, with the product topology on their dissection parameters or the l1 topology on their normalized fast series. The same holds for self-sums and arbitrary finite sums/differences, and for generic perturbation of one summand when the other is a fixed null compact set. This does not claim genericity in a stronger smooth/dynamical or uniform-parameter topology. If the authors intend one of those, the original needs clarification.

## 1. Parameter space and natural topology

Write Q=(0,1/2)^N. For q in Q put r_0=1, r_n=product_{i=1}^n q_i, x_n=r_{n-1}-r_n, and
C(q)={sum_{n>=1} e_n x_n : e_n in {0,1}}.
Then x_n>r_n=sum_{i>n}x_i, and C(q) is the central Cantor set obtained by retaining two intervals of relative length q_n at each stage. Conversely all normalized central Cantor sets have this form. At level n there are 2^n closed disjoint intervals of length r_n covering C(q), with both endpoints in C(q).

Q with the product topology is Polish and Baire: it is homeomorphic to R^N via a coordinatewise homeomorphism. The map q -> (x_n) is a homeomorphism from Q onto the normalized positive fast sequences in l1. Indeed, product convergence implies convergence of every fixed initial sum, while both tails have mass at most 2^{-n}; hence l1 convergence. Conversely l1 convergence gives convergence of every r_n and hence of q_n=r_n/r_{n-1}, whose denominator is positive at the limit.

The set map (x_n)->E(x_n) is 1-Lipschitz from l1 to the Hausdorff distance by using identical binary coefficients in both sets. The inverse q(C) is also continuous within the class of central Cantor sets: r_1=1/2-dist(1/2,C), because the first removed interval is (r_1,1-r_1). The left piece C intersect [0,1/2] depends continuously on C locally, since C has a positive gap about 1/2. More explicitly, for Hausdorff distance less than half that gap, nearest points to left-piece points are necessarily in the other left piece, in both directions. Normalize this left piece by its positive diameter r_1 to obtain C(q_2,q_3,...). Induction recovers every q_n continuously. Thus the product parameter, Hausdorff, and normalized l1 topologies agree. They are Baire topologies. The removal proportions a_n=1-2q_n give the same product topology as q.

## 2. Generic dimension-zero finite products

For each M,K>=1 let
U_{M,K} = union_{n>=K} {q in Q : r_n < 2^{-Mn}}.
These sets are open by finite-coordinate continuity, and dense: in any basic cylinder fixing finitely many coordinates, choose n past all prescribed indices and K, then make the free q_n sufficiently small (the earlier r_{n-1} is positive). Therefore
R = intersection_{M,K>=1} U_{M,K}
is residual. For q in R, every integer m>=1 satisfies dim_H(C(q)^m)=0 (Euclidean or max metric). Indeed C(q)^m has a cover by 2^{mn} cubes of side r_n, so its s-dimensional covering cost is at most 2^{mn}(sqrt(m) r_n)^s. For any s>0 choose integer M>m/s and take arbitrarily large n with r_n<2^{-Mn}. The costs and diameters tend to zero. This proves dimension zero without invoking equality of box and Hausdorff dimensions.

For independent tuples, the same argument works simultaneously in Q^d: replace r_n by max_{1<=i<=d} r_n(q^(i)); the sets U_{M,K} are still open dense, because all d free nth coordinates can be chosen sufficiently small. Hence a residual subset of Q^d has dim_H(product_{i=1}^d C(q^(i)))=0; the result also allows each factor repeated any finite number of times, by the same covering count. In the countable product Q^N, intersect the corresponding open dense sets for the first d coordinates, over all d,M,K. This gives a residual set of countable families such that every finite product (with repetitions) has dimension zero.

Every Lipschitz image of any such finite product has Hausdorff dimension zero. In particular every real linear combination of the factors, with arbitrary fixed or varying real coefficients, has dimension zero and thus Lebesgue measure zero. For pairs this proves the null alternative of the Palis dichotomy, both for sums and differences. There is no need to assert the interior alternative generically. If the question means generic self-difference rather than generic independent pair, the single-set theorem already settles that interpretation.

## 3. Fixed summand theorem and sharp dimension preservation

Let K be any fixed nonempty compact subset of R^d with Hausdorff dimension h. There is a residual set of q in Q for which
dim_H(K x C(q)^m) = h for every finite m>=1.
The residual set may depend on K; it can work for any specified countable collection of compact K by intersection. In particular if K is a fixed Lebesgue-null compact subset of R (even with h=1), a separate null-measure argument below ensures that K+tC(q) is null for all real t simultaneously.

Proof of dimension preservation. Fix rational s>h, and m,j>=1. For each n>=j, cover K by finitely many open sets of positive diameters d_i<1/j with sum_i d_i^s < 2^{-mn-j}. Such finite covers exist because H^s(K)=0 and compactness (enlarge the sets of a countable small-cost cover slightly to open sets, preserving a strict upper bound, then take a finite subcover). Use max metric, bi-Lipschitz equivalent to Euclidean. Let delta_n=min_i d_i>0. If r_n<delta_n then take products of the K-cover with the 2^{mn} level-n cubes covering C(q)^m. Every product has diameter at most d_i, giving total s-cost less than 2^{-j} and diameters less than 1/j. The union over n>=j of {r_n<delta_n} is open dense by the free-coordinate argument. Intersect over j,m and rational s>h to get the upper bound. The coordinate projection onto K gives the lower bound. QED.

Proof of the stronger null-measure conclusion when K subset R has lambda(K)=0, without assuming dim_H K<1. Fix integers B,j>=1. For each n>=j choose delta_n>0 with lambda(K+[-B delta_n,B delta_n])<2^{-n-j}; this follows from continuity of measure from above for compact K. For q with r_n<delta_n, and every |t|<=B, C(q) is contained in the union of 2^n translates of [0,r_n]. Thus K+tC(q) is covered by 2^n translates of K+[-B r_n,B r_n], and its outer measure is less than 2^{-j}, uniformly in t. The same open-dense union and intersection over B,j proves the assertion. This also applies to sums with any finite collection of copies of C(q), by changing the factor 2^n to 2^{mn} and the radius to m B r_n.

## 4. Restricted product spaces for self-sums

As a companion, fix 0<a<=b<1/2, q in [a,b]^N with product topology, and k>=2. If a<1/(k+1), the null alternative holds residually for the k-fold self-sum. Indeed its level-n cover has (k+1)^n intervals of length k r_n, by using digits 0,...,k. In any basic cylinder choose a sufficiently long fresh block of coordinates equal to a, which drives (k+1)^n r_n below any positive threshold. The open dense intersection gives zero measure. If a>=1/(k+1), every q in this space satisfies x_n<=k r_n for every n. The k-fold sum equals [0,k]: each digit-prefix hull splits into k+1 translated next hulls, with adjacent overlap because x_n<=k r_n; their union is the entire parent hull. Induction and nested compactness, with hull diameters tending to zero, give exact coverage. This companion does not claim the analogous sharp threshold for independent tuples with unequal ratios.

## 5. Source and priority gate

The literal question is open in the 2025 survey, and the natural topologies are not stated in its text. The argument is elementary Baire category and cylinder covering, not a new deep dynamical regularity result. Related earlier central Cantor sum work: Bartoszewicz–Filipczak–Prus-Wiśniowski, “Semi-fast convergent sequences and k-sums of central Cantor sets,” European J. Math. 6 (2020), 1523–1536, [journal HTML](https://link.springer.com/article/10.1007/s40879-020-00438-5); the survey's Theorem 12 gives sufficient remainder decay for measure-zero sums. These are consistent with the residual construction, which requires only subsequential arbitrarily fast decay. Moreira–Yoccoz's smooth regular-Cantor generic theorem is in a different topology. Targeted searches for this exact Problem 15 found no earlier explicit answer, but this elementary implication may be prior-implied; independent literature review should decide. Do not count as verified until two independent mathematical reviews and the source/topology and priority gates clear. If the intended topology is stronger, retain this as a companion and reopen that interpretation.
