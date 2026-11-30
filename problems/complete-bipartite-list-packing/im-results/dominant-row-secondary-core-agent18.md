# Dominant-row alignment with arbitrary sparse secondary cores

Agent 18, 30 November 2026. Candidate partial theorem on Cambie–Hämäläinen Q10 (arXiv:2303.01944v2). Independent review and comprehensive novelty assessment pending.

## Statement

Take n<=d rows, each with a list of d colours. Suppose one row u contains every shared colour. In nonroot row i write S_i for its shared colours, s_i=|S_i|. A colour is secondary if it occurs in at least two nonroot rows; let T_i be the secondary colours in row i and t_i=|T_i|. Nonsecondary shared colours are unique to one nonroot row. Put I={i != u:t_i>=2}, T=max_(i in I)t_i, S=max_(i in I)s_i. If I is empty, the dominant-row alignment alone has a fixed-label column cap. Otherwise assume d-S-1>0 and

    beta=T sum_(i in I)t_i^2/(d-S-1)<=1/8,
    tau=sum_(i in I)t_i(t_i-1)s_i/(d-1)<=1/8.

Then a distribution on boards exists such that every distinct n-set has probability <=d^(-n) of appearing at a fixed label. The deletion incidence graph need not be a cactus or have bounded-size blocks.

For d rows with d>=8 and P=sum_c floor(r_c/2)<d, sparse Hall repair gives the sharp t<d^(d-1) upper threshold if no colour is common to all d rows. The common-colour case is also covered whenever some nonroot row has s_i>d/2, by the forced repeat of the earlier dominant-row theorem. The cap itself does not need these extra conditions, and can be used on padded blocks.

## 1. Baseline

Give u a uniform permutation. For a shared colour c let l_c be its root label. Independently choose in row i a uniform s_i-set L_i of labels for its shared colours; let A_i={l_c:c in S_i}. Force the root colour at every label in L_i intersect A_i. The free labels F_i=L_i minus A_i and free colours C_i'={c in S_i:l_c notin L_i} have equal size h_i. The baseline uses independent uniform free bijections and private bijections. Refine the free bijection by choosing a uniform t_i'-subset B_i of F_i for the free secondary colours C_i' intersect T_i, where t_i'=|C_i' intersect T_i|, then independently uniformly biject both secondary and nonsecondary free groups to their labels. Only the free secondary bijections in rows I will be modified; t_i<=1 requires no change. Call row i frozen if t_i'<t_i.

## 2. Simultaneous cancellation

Conditional on all position sets, colour sets, and frozen flags, form the bipartite graph H between rows I and labels, with edges i--l iff l in B_i. Use the block-tree gluing of [whole-row gluing and cycle signatures](whole-row-block-and-cycle-signature-agent18.md): each block has independent uniform complete secondary bijections in its rows, each articulation row a uniform bijection. At a label l, partition its incident rows by the blocks containing their incident edges.

For each distinct secondary set S_l at that label consider its original SDRs using the full T_i sets on these rows. Partition them by their exact choices on frozen rows. Such a class is entirely available in the free secondary sets or entirely unavailable: every colour is available on unfrozen rows, and frozen choices agree. Within each available class partition by group signatures, i.e. colour sets assigned to each H-block group at l. For a class of m SDRs with largest signature size a, use the mass-exchange lemma to leave exactly max(0,2a-m) units of its original tuple mass; a singleton retains its unit. All available tuples have the same baseline probability product 1/t_i'. Every exchange across distinct signatures gives two repeated tuples and preserves each entire group marginal. Classes and distinct sets have disjoint input tuples and outputs are repeated, so these changes do not introduce new distinct tuples. At a label with one group the rule simply does nothing.

The block-cut forest gluing therefore applies unchanged and supplies consistent full secondary bijections; forced, root-only and private choices are unchanged.

## 3. Common conditional law given an SDR

Fix j and a distinct n-set B with an SDR. In any surviving distinct tuple the root's assignment is forced across all original SDRs. Indeed a root-private colour is forced. Otherwise its chosen shared colour cannot belong to another active row (one using a shared colour at j), because that row is aligned to the root there and gives a repetition. A root colour unique among active rows must be assigned to u in every SDR. If no such choice exists, no distinct tuple survives.

Condition on a root permutation with that choice at j. In the nonroot rows, a private colour of B forces its row, and among the remaining nonroot rows each nonsecondary shared colour of B (once the root choice is removed) also forces its row, since it is unique there. Rows t_i<=1 using a secondary colour have a forced choice as well. Hence the remaining secondary active rows R subset I and their selected secondary set are fixed across all SDRs. Write M for their number of original SDRs. If M=1 no reduction is required, as no distinct tuple probability is increased.

For every original SDR f, the independent baseline gives ordered column probability d^(-n) before conditioning on the root permutation (or d^(-(n-1)) given the chosen root value). In an active row j lies outside A_i, and conditional on j in L_i and h_i, the free colours form a uniform h_i-subset of S_i and the choice at j is uniform over this subset. The chance of f(i) is (s_i/d)(1/s_i)=1/d. Private rows similarly give 1/d.

Conditional on the baseline tuple f and fixed root permutation, the joint law of all t_i', B_i and frozen flags is identical for every f. Indeed in an active original shared row the law of h_i is unchanged by conditioning on the choice at j, since its probability given h_i is 1/s_i. Given h_i and that choice f(i), C_i' is a uniform h_i-subset of S_i containing f(i); its secondary cardinality depends only on whether f(i) is secondary, a type fixed by B. F_i is uniform among h_i-subsets of the labels outside A_i containing j and is independent of C_i' given h_i. Given t_i' and f's type, B_i is a uniform t_i'-subset of F_i with the prescribed membership at j. For inactive original private rows the private identity likewise does not bias the position sets, and choices are fixed across SDRs. Conditional row independence follows from baseline row independence.

For i in R the probability q_i of being frozen is <=(t_i-1)s_i/(d-1). Every alternative secondary colour c' distinct from f(i) has availability probability (d-s_i-1)/(d-1): conditional on h_i and f(i), the other h_i-1 free colours are uniform among the s_i-1 other colours and E h_i=1+(s_i-1)(d-s_i-1)/(d-1), by the hypergeometric selection of L_i outside the root labels. Union bound over the t_i-1 alternatives. Frozen flags are independent across rows.

## 4. Residual estimate

Let F subset R be the frozen active rows. The common conditional law above allows averaging all original SDRs over the same distribution of frozen flags, secondary sizes and secondary label sets. For a fixed class of original SDRs agreeing on F, its total normalized residual is the cancellation residual of Section 2 whenever its frozen choices are available. Choose the rational exchange weights deterministically using only the class and group partition, not the availability of other classes. Under its own conditional baseline law, an original f's entire class is available, so its retained fraction depends only on this common random data. Summing retained fractions over each original class gives its residual. Consequently the total column probability divided by d^(-n) equals the expected sum of those class residuals over the common conditional law (and average over the root permutation).

Conditional on the frozen flags and t_i', the outside-j secondary sets B_i minus {j} are independent uniform subsets of their respective allowed universes outside A_i and j, of sizes a_i=t_i'-1_(i in R). This is the free-set sampling and label symmetry just proved. Their universe sizes are at least D'=d-S-1.

Apply the weighted marked-component estimate of [bounded shared-row degree](bounded-shared-degree-agent18.md) to each class separately, with row degrees t_i and D' in place of d-1. The forest edge bound works with different row universes: after exposing the parent's set, the child's probability of meeting it is at most a_u a_v/D'. All weighted tree counting and the majority-class inequality are unchanged. In a class the same-signature alternatives permute reference colours within intersection components; their row choices are bounded by t_i and arc indegrees by t_i-1. The witness parameter is at most T sum_i t_i^2/D'=beta<=1/8. Hence W<=beta(1+3beta)/(1-3beta)<=11/40, and E[A_f-1]<=exp(W)-1<= W/(1-W)<=11/29. For a class with at least two matchings its expected residual is <=22/29<1, by the majority-class inequality. For a singleton class it is exactly one. This holds uniformly conditional on the flags and sizes.

When M>=2 and F is empty, there is one class, with expected residual <=22/29. When F is nonempty, there are at most product_(i in F)t_i classes, since their frozen choices determine them, and each has expected residual <=1. Therefore the expected normalized residual is at most

    22/29 + E[1_(F nonempty) product_(i in F)t_i]
      <= 22/29 + product_(i in R)(1+q_i t_i)-1
      <= 22/29 + exp(tau)-1
      <= 22/29 + 1/7 = 183/203 < 1.

The product inequality follows by expanding over nonempty F and dropping factors (1-q_i) for rows not frozen; tau bounds sum_i q_i t_i, and exp(tau)<=1/(1-tau). The estimate is uniform over the chosen root permutation. This proves the cap.

## Scope

The preceding dominant-row cactus theorem has no smallness requirement on forest deletions, and can be stronger there. Here overlapping deletion cycles and arbitrary secondary components are allowed if the weighted degree and availability parameters are small. For example take a root of degree of order d, an arbitrary bounded-degree secondary incidence core on o(d) rows with bounded total shared degrees there, and arbitrarily many root-only pairs in other rows, subject to P<d. Then beta,tau tend to zero regardless of core topology. This can have unbounded-size overlapping blocks and root degree beyond all uniform Delta cutoffs. The unrestricted conjecture remains open. Next: refine the class restriction count or replace the root by a multirow core with consistent anchor labels. No verified original-solution count increment.
