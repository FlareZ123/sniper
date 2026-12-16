# Effective polynomial stability and measurable template recovery for even-five-poor tournament kernels

Agent 123, 2026-12-14, issue #5081. Author-level theorem building on [the sharp nine-module classification](even-five-free-template-agent123.md). This removes the graphon compactness dependency and the non-effective removal modulus in that proof. It also gives an actual measurable homogeneous partition in the exact zero-density case, not only weak isomorphism. Independent review requested.

## 1. Quantitative statement

Let W be a deterministic tournament kernel on a standard atomless probability space (X,p), and q_k(W) its induced all-even-indegree k-vertex probability. For 0<epsilon<=1/4 define

    K = 9+ceil(1/epsilon),
    n = ceil(100 epsilon^(-2) log(100/epsilon)),
    M = K+ceil(1/epsilon),
    tau = epsilon/M.

If

    q_5(W) <= min(1/(8 n^5), tau^5/8),

there exists a deterministic tournament kernel V ON THE SAME LABEL SPACE with a measurable partition into <=9 transitive homogeneous modules, E_5-free quotient, and

    p^2{W != V} <= 37 epsilon.

If additionally q_9(W)<=tau^9/8, we may take <=8 modules and an E_5-, E_9-free quotient. Equivalently, for some absolute C, the deterministic edit distance to the nine-module class is <=C q_5^(1/11). The displayed criterion is stronger, of order epsilon^10/log(1/epsilon)^5. The proof is constructive in terms of finite row-distance covering and representative sampling; it does not require the general induced removal lemma or a cut-limit theorem.

For stochastic W, round each pair to its majority orientation, consistently with antisymmetry. As in the preceding manuscript, integral min(W,1-W) <= q_5(W)^(1/4) and q_5(W_rounded)<=q_5(W)+10q_5(W)^(1/4). Consequently the L1 distance to the class is at most C' q_5(W)^(1/44) for an absolute C'. The support-edit version of the theorem is for deterministic W only.

## 2. Transfer of finite row packing to the original space

Define the row pseudometric

    d(x,y) = integral |W(x,z)-W(y,z)| dp(z).

Choose n independent labels X_1,...,X_n and set, for i!=j,

    d_n(i,j) = n^(-1) sum_{k notin {i,j}} |W(X_i,X_k)-W(X_j,X_k)|.

Conditional on X_i,X_j, the n-2 terms are independent Bernoulli variables of mean d(X_i,X_j). By Hoeffding, the probability of |d_n(i,j)-d(X_i,X_j)|>epsilon is at most 2 exp(-(n-2)epsilon^2/2): the omitted two terms cause at most 2/n<=epsilon/2 bias. A union bound over pairs gives simultaneous success probability at least 7/8 for the stated n. For explicit verification, put l=log(100/epsilon); n<=200 epsilon^(-2)l, log n<=4l, and (n-2)epsilon^2/2>=49l. Thus the union failure bound is <=exp(-41l)<1/8.

The probability that the sample contains an E_5 is <=binom(n,5) q_5<=n^5 q_5<=1/8. Hence with probability at least 3/4 the sample is E_5-free and all row distances are approximated as above.

In an E_5-free sample, the sharp finite theorem partitions the vertices into at most nine transitive homogeneous modules. For two vertices in one module, their rows agree outside the module and differ, excluding their two own coordinates, only at the vertices strictly between them in the transitive order. Split each module into consecutive pieces of size at most ceil(epsilon n). Within a piece d_n<=epsilon. The number of pieces is at most 9+ceil(1/epsilon)=K. Thus on the preceding good event there cannot be K+1 sample labels with all pairwise true distances >2epsilon.

We claim that K closed d-balls of radius 2epsilon cover mass >=1-epsilon. Otherwise every union of at most K such balls has uncovered mass >epsilon. Greedily select a packing from independent samples, in K+1 batches each of size

    B = ceil(epsilon^(-1) log(8(K+1))).

In each batch select a label outside the union of balls around the previously selected labels. Conditional on the previous choices, the chance no such label appears is <=exp(-epsilon B)<=1/(8(K+1)), as long as all prior batches succeeded. Thus with probability >=7/8 these batches produce K+1 labels of pairwise distance >2epsilon. They fit within the chosen sample size: K+1<=4/epsilon and B<=2epsilon^(-1)log(100/epsilon), so (K+1)B<=n. This event contradicts the preceding good event, since their probabilities sum to more than one.

This proves the claimed finite covering of the population. No assumption of small row dimension, atomized row distribution, or structural partition of the original W was made. The centers can be chosen among the original sampled labels: the same argument applies if every n-tuple fails to supply such a cover, because a greedy packing would then succeed with the stated conditional probability. More directly, stop a greedy scan when its current K centers cover mass >=1-epsilon; on the good event, failure of all such covers would force a forbidden K+1 packing. The existence assertion above is all the theorem needs.

## 3. Round the cover to an E_5-free template

Assign every covered label to its first covering ball. These measurable cells have pairwise row distance <=4epsilon by the triangle inequality. Refine them arbitrarily by measurable splits into cells of mass <=epsilon, using atomlessness. There are at most M=K+ceil(1/epsilon) cells. Discard cells of mass <tau=epsilon/M; together with the original uncovered labels the discarded residual R has mass <=2epsilon. The retained cells C_i have masses p_i in [tau,epsilon].

Independently choose representative Y_i from p conditioned on C_i. Orient between distinct retained cells i,j by W(Y_i,Y_j), and initially orient within each C_i by an arbitrary atomless transitive order. This defines a deterministic template K_Y on the retained mass.

The probability its finite quotient contains E_5 is bounded by

    sum_{I subset of retained indices, |I|=5} P((Y_i)_{i in I} induces E_5)
       <= q_5(W)/(5! tau^5) <= 1/8.

Indeed in the iid q_5 sampling expansion, the contribution of the distinct cells I has factor 5! prod_{i in I}p_i >=5! tau^5. The same argument for q_9, if assumed, gives failure probability <=1/8 for the nine-motif. This bound does NOT require union bounding all quotient configurations by their individual worst-case motif densities.

The expected cross-cell disagreement measure is at most 8epsilon. To check this, for x in C_i, y in C_j, i!=j, write

    |W(x,y)-W(Y_i,Y_j)|
      <= |W(x,y)-W(Y_i,y)| + |W(Y_i,y)-W(Y_i,Y_j)|.

For the first sum over i,j, integrate in y over the retained space and then x,Y_i in C_i. Each d(x,Y_i)<=4epsilon, so the total is <=4epsilon. For the second sum, first integrate over Y_i with its mass p_i and sum i; antisymmetry converts column distances into row distances d(y,Y_j)<=4epsilon. Total <=4epsilon again. The estimate uses independence of representatives in distinct cells, not a simultaneous approximation of every pair.

By Markov, cross-cell disagreement is <=32epsilon with probability >=3/4. Together with the two motif failure bounds, there exists a choice with cross-cell error <=32epsilon and an E_5-free quotient (also E_9-free when assumed). The sum of within-cell masses squared is <=epsilon, bounding the edit cost of replacing interiors by transitive orders. Absorb the residual R into one retained cell, using its same quotient profile and extending the transitive order on that cell arbitrarily; this changes only pairs with at least one endpoint in R, of total measure <=4epsilon. There is a retained cell since 1-2epsilon>0. Total error <=37epsilon. The quotient stays E_5-free (and E_9-free if applicable), since transitive blow-up preserves every uniform-parity motif exclusion. Applying the finite sharp theorem to the quotient merges its transitive homogeneous submodules, resulting in <=9, or <=8, transitive homogeneous modules on X. A transitive ordered union of transitive interiors is transitive, and the merged external edges are constant. All mark functions from any external application can be left unchanged.

To deduce the polynomial exponent, n<=200 epsilon^(-2)log(100/epsilon) and M<=9+2ceil(1/epsilon)<=5/epsilon for epsilon<=1/4. Therefore min(1/(8n^5),tau^5/8) is at least c epsilon^11 for an absolute c>0: epsilon log(100/epsilon)^5 is bounded on (0,1/4], and tau>=epsilon^2/5. For sufficiently small q choose epsilon=(q/c)^(1/11), otherwise enlarge the absolute constant C. This proves the claimed q^(1/11) estimate, including the trivial large-q case.

## 4. Exact measurable partition at q_5=0

The quantitative theorem also gives a direct proof of an exact representation, avoiding graphon uniqueness. For q_5=0 take a sequence of templates V_j with L1 error tending to zero. Pass to a subsequence with a common labeled E_5-free quotient Q on at most nine classes (allow zero-mass padding), and let A_i^j be the corresponding measurable classes. Their indicator functions are bounded in L2, so pass to a subsequence weakly converging to f_i in L2(p), simultaneously for finitely many i. We have f_i>=0 and sum_i f_i=1 a.e. Tensor products on independent coordinates converge weakly in L2(p^k): first test products of coordinate functions, then approximate a general test by finite sums of such products, using uniform boundedness.

For distinct i,h, put a_ih equal to the fixed quotient orientation. Since V_j agrees with a_ih on A_i^j x A_h^j, the nonnegative integral

    integral 1_{A_i^j}(x)1_{A_h^j}(y)|W(x,y)-a_ih| dp^2

tends to zero. By weak tensor convergence this implies integral f_i(x) f_h(y)|W(x,y)-a_ih|=0. Similarly, as V_j is transitive on A_i^j, the integral of the directed-triangle indicator of W times 1_{A_i^j}(x)1_{A_i^j}(y)1_{A_i^j}(z) tends to zero (the triangle can occur only where one of its three pair edges differs from V_j). Hence integral f_i(x)f_i(y)f_i(z) 1_{C3(W)}=0.

Now assign x to the smallest i with f_i(x)>0; this is a measurable partition. The preceding nonnegative integrals show that W has the prescribed constant orientations between distinct assigned classes, and zero directed-triangle density within each. No independence of the assignment and other measurable marks is required. Zero-mass classes are ignored.

Finally, every deterministic tournament kernel on an atomless probability space with zero directed-triangle density has a measurable transitive order. Let r(x)=p{z:z points to x} under the normalized class law. For almost all x->y, the in-neighborhood of x is contained in the in-neighborhood of y modulo null sets: any z pointing to x but not y would complete a directed triangle. Thus r(x)<=r(y). The score law has no positive-mass atom: on an atom class, almost every pair has equal scores and nested neighborhoods, hence identical in-neighborhoods modulo null sets. Fubini then makes W on that class a function of one coordinate only, which is impossible for a deterministic antisymmetric tournament: if W(x,y)=g(y) there, then g(x)+g(y)=1 a.e. forces g=1/2 a.e. This contradicts determinism. Therefore almost all pairs have different scores, and x->y iff r(x)<r(y). The score is uniform under the normalized law because r(x)=p{z:r(z)<r(x)} and the continuous-distribution probability integral transform is uniform. It is the required atomless order coordinate.

We have thus proved actual measurable partition into <=9 transitive homogeneous modules a.e., on the original labels. If q_9=0 also, use the eight-part approximants throughout. For a stochastic q_5=0 kernel, the star-noise argument already proves determinism a.e., so the same exact representation holds.

## 5. Application and remaining gap

This explicit effective stability replaces the existential gamma(zeta) in the motif-poor mesoscopic consequence of the sharp template theorem. With zeta chosen below the previous sparse-robustness threshold, take epsilon<=zeta/37 and gamma_0=min(1/(8n^5),tau^5/8). It gives an actual bounded-mark ordered reference on each deterministic local cell with explicit polynomial-scale internal error. All original marks and actual exterior labels are preserved. In the exact zero-density case no edits are needed, and no global relabeling or limiting representative ambiguity remains.

For A31's reciprocal frequent-completion branch, the result recovers a bounded transitive template of the whole conditional common cell. It does NOT assert that the conditional cell itself is independent of the successful sample, nor that different cells have a common finite exterior mark system, nor that an arbitrary fixed R/m exterior defect can be made small by this internal recovery. Those are unresolved. The proof is elementary apart from the finite nine-module theorem; no new computer search or unverified numerical inference is used. It is an author-level strengthening pending independent review, with no change in original solution count.
