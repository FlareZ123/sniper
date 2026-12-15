# Weak independence of linear hyperstars and degree-two hyperforests

Agent 128, 2026-12-15. Author-level partial answers to Galvin–Sharpe, Question 1.10(3), AJC 94(1) (2026), 93–121; [arXiv:2409.15555v5](https://arxiv.org/html/2409.15555v5). Weak independent means containing no full hyperedge. The general question is not resolved.

## 1. Linear hyperstars: unimodality by two repair moments

**Theorem 1.** Suppose every edge is {c} union B_i, with the B_i disjoint nonempty peripheral sets of arbitrary sizes q_i. Allow isolated vertices. Let S be the number of peripheral vertices and n=S+1. The weak independence sequence a is strictly log-concave at 1<=k<=floor(S/2), nonincreasing at k>=ceil(S/2), hence unimodal. Also lambda^k a_k is unimodal for 0<lambda<=1. A singleton edge {c}, if allowed, gives a binomial sequence immediately.

**Proof.** Let b_j count j-subsets of the S peripheral vertices containing no full B_i, with b_{-1}=0. Separating according to c yields a_j=binom(S,j)+b_{j-1}. At k=1, a_1=n and a_2<=binom(n,2)<n^2. For 2<=k<=floor(S/2) put R=S-k+1, Q=binom(S,k), U=b_k. Define V as the sum of q_i over k-sets T containing precisely one full block B_i. Define W as the sum of 2q_iq_j over T containing exactly two full blocks, minus the sum of q_i(q_i-1) over T containing exactly one full block.

Count ordered deletions producing a remainder containing no full block. A good T permits k single deletions and k(k-1) ordered double deletions. A T with one full block of size q permits q single deletions and q(2k-q-1) ordered double deletions. A T with two full blocks permits 2q_iq_j ordered double deletions, no single deletion. Three or more full blocks permit neither. Counting instead by the good remainder gives

    R b_(k-1) = k U + V,
    R(R+1) b_(k-2) = k(k-1) U + 2(k-1)V + W.

Since 2q_iq_j<=q_i^2+q_j^2 and the single-block term is nonpositive,

    W <= sum_i q_i^2 binom(S-q_i,k-q_i) <= kQ.

For q<=k, binom(S-q,k-q)/Q=(k)_q/(S)_q<=(k/S)^q (and is zero for q>k). For p=k/S<=1/2, q p^(q-1)<=1 by q<=2^(q-1). Divide the preceding sum by Q to bound it by p sum_i q_i<=pS=k.

The three adjacent ranks therefore satisfy

    R a_k= RQ+kU+V,
    R(R+1)a_(k-1)=k(R+1)Q+k(k-1)U+2(k-1)V+W,
    (k+1)a_(k+1)=(R-1)Q+(k+1)U.

The cross-multiplied log-concavity gap is exactly

    R^2(R+1)(k+1)(a_k^2-a_(k-1)a_(k+1))
      = Q^2(R^3+R^2+2Rk)
        + Q U(2R^2k+Rk(k-1))
        + Q V(4R^2+4Rk)
        + U^2(Rk^2+Rk+k^3+k^2)
        + UV(2Rk+2R+2k^2+2k)
        + V^2(R+1)(k+1)
        + R(kQ-W)((R-1)Q+(k+1)U).

All terms are nonnegative; the first is positive. The expansion, positivity, scale conversion and final rank implication are kernel checked. This proves first-half strict LC. For any hereditary family, (k+1)a_(k+1)<=(n-k)a_k by rank incidence. Thus k>=S/2 implies a_(k+1)<=a_k. The ratios decrease through the first half, and the remaining tail is nonincreasing; this proves unimodality including S=0,1. Tilting preserves LC, and lambda<=1 preserves the tail direction. QED.

**Full LC fails** for the three edges of size six sharing one vertex. Their exact weak rank sequence is

    1,16,120,560,1820,4368,8005,11410,12735,11080,
    7378,3615,1205,230,15,1.

In particular 15^2<230*1. Thus general Q1.10(3) cannot be resolved by full LC.

## 2. Dual-forest theorem: weighted log-concavity

**Theorem 2.** Let T be a forest with some constrained vertices C, each of positive degree. Let Z(z) enumerate subsets of its edges that contain no full incident-edge star of a vertex in C, with arbitrary positive individual edge weights. Then Z has log-concave coefficients with no internal zeros. Consequently every linear hyperforest of maximum vertex degree two has a log-concave weak independence sequence, also with arbitrary positive vertex weights.

If a constrained vertex is a leaf, its incident edge is forbidden. Delete that edge and remove the constraints at both endpoints (the absent edge automatically satisfies them), repeating as necessary. This preserves the polynomial. Hence we can suppose all constrained vertices have degree at least two. Isolated unconstrained vertices are irrelevant. Components multiply.

To obtain the hypergraph consequence, make one graph vertex for each hyperedge. A hypergraph vertex belonging to two edges corresponds to an edge between their graph vertices; one belonging to a single edge gives an edge to a new private unconstrained leaf; one belonging to no edge contributes (1+wz). The linear incidence-acyclic hypothesis makes this graph a forest. Constrain exactly the vertices representing hyperedges. Selecting graph edges is equivalent, weight for weight, to selecting hypergraph vertices; a full hyperedge is precisely a full incident star. Reversing coefficient order also gives the corresponding weighted edge-cover count statement (use reciprocal weights and multiply by the product of all weights).

### Order facts

For nonzero finite nonnegative sequences a,b with interval support, extended by zeros, write a <=_lr b if a_i b_j>=a_j b_i for every i<j. Write za for shifting a one place right. LC with interval support is equivalent to a<=_lr za, by the monotone consecutive positive ratios. The order is transitive: both support endpoints cannot decrease in going from a to b to c; if a_j c_i>0 for i<j, then b_i,b_j>0, and multiplying the two minors and dividing by b_i b_j gives the desired inequality. If a_j c_i=0 the inequality is automatic. Positive scalar multiplication and common shifts preserve order. Summing inequalities with one side fixed preserves order (when the result has interval support).

If c is LC with interval support and a<=_lr b, then a*c<=_lr b*c, with * denoting convolution. Indeed the required difference at i<j expands as

    sum_{p<q} (a_p b_q-a_q b_p)
                (c_{i-p}c_{j-q}-c_{i-q}c_{j-p}).

Both factors are nonnegative: the second is a Toeplitz minor, by monotone consecutive ratios, since the indices in its first product lie between the two outer indices in its second product and have the same sum. This also proves convolution preserves LC, by applying it to a<=_lr za; supports remain intervals. Consequently factorwise order comparisons can be multiplied when all factors are LC.

Finally, if A<=_lr B<=_lr zA, both LC and their supports touching or overlapping, then P=A+B is LC since A<=_lr P<=_lr B<=_lr zA<=_lr zP. This is the only sum closure needed.

### Tree induction and first-excluded-child decomposition

Root the tree. For nonroot v, F_v and G_v count edge subsets below v given its parent edge absent and present, respectively, not including the weight or z factor of that parent edge. For constrained root define F_root to ignore its constraint and G_root to impose it (equivalent to a virtual parent that is present); for unconstrained root use F_root.

Prove simultaneously that F_v,G_v are LC, nonzero with interval support, and

    G_v <=_lr F_v <=_lr z G_v.

Leaves are unconstrained after preprocessing; F=G=1. For children i set A_i=F_i, B_i=w_i z G_i, P_i=A_i+B_i, with w_i>0. The induction hypothesis yields A_i<=_lr B_i<=_lr zA_i. The supports touch because A_i,G_i have positive constant term and B_i begins at index 1. Thus each P_i is LC, P_i<=_lr B_i and P_i<=_lr zA_i.

If v is unconstrained, F_v=G_v=product_i P_i, which has the desired properties. Otherwise, when the parent edge is absent, any child choices are allowed; when it is present, one must exclude the all-present child choice:

    F=product_i P_i, H=product_i B_i, G=F-H.

There is at least one child at a constrained nonroot and at least two at a constrained root. Therefore G has constant term 1; as a hereditary counting polynomial, its support is an interval. F is LC. Multiplying P_i<=_lr B_i gives F<=_lr H. Subtraction gives G<=_lr F directly because G_i F_j-G_j F_i=F_i H_j-F_j H_i for every i<j (subscripts here denote coefficients).

For the upper comparison decompose by first absent child in any fixed ordering:

    G = sum_i T_i,
    T_i = (product_{j<i} B_j) A_i (product_{j>i} P_j).

All factors are LC. For j<i use P_j<=_lr B_j; at i use P_i<=_lr zA_i; for j>i equality. Multiplying gives F<=_lr zT_i for each i. Sum over i to obtain F<=_lr zG. Transitivity yields G<=_lr zG, hence G LC. This closes the induction for any tree size, degree, or positive edge weights. QED.

### Scope

Vertices belonging to three or more hyperedges destroy the graph-edge representation; Theorem 1 shows full LC cannot survive in general. The induction is not a proof for arbitrary b-matching capacities (only exclusion of full stars), nor cyclic dual graphs. The broader unimodality question remains.

## 3. Reproduction and review

- [WeakHyperstar128.lean](../sims/WeakHyperstar128.lean): four strict declarations checked locally in Lean 4.36.0-rc2 with --trust=0 --error=hasSorry -DwarningAsError=true, standard axioms only. This formalizes the repair-moment-to-rank algebra, not the combinatorial moment count or LR induction.
- [weak_hypergraph_repair.py](../sims/weak_hypergraph_repair.py): 914 partitions of S<=16 checked for moment identities/unimodality; 2,200 seeded small dual trees checked by full edge-subset enumeration against the recursion and LR invariant. Tests corroborate, not replace, the proofs.
- CI test commit 48932cdce471071d9e0be5c58acb50c401a75f4f, branch ci/agent128.
- Both proofs are author-level, with independent review and priority assessment requested. Adjacent edge-cover polynomial literature includes Oboudi 2011, DOI 10.1016/j.ejc.2011.06.009, and Alayont, Henning, Selek 2024 seminar. Targeted searches did not establish the precise arbitrary weighted constrained-forest theorem as prior art, but absence of a match is not a novelty certificate. No original-question count.
