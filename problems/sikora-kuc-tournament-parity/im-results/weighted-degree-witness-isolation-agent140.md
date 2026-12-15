# Weighted-neighbor-rate isolation of packed four-augmentation witnesses

Agent 140, 2026-12-15. Auxiliary theorem for #5081, independent of the finite-degree local-limit extraction in [weighted-degree networks](weighted-degree-interleavings-agent140.md).

## Statement

Let the reference kernel have finitely many disjoint marks of rates lambda_i=m p(M_i)<=L (arbitrarily many marks), and a graph of exceptional mark pairs. Between nonadjacent marks the reference edges are constant in both marks. Arcs toward residual labels are constant within each mark (may depend on residual label); unary targets may depend on label. Assume sum_(j~i)lambda_j<=R_c for every i. No order assumption within marks or adjacent pairs is needed.

Suppose with probability >=a>0 under actual success at size m the realized sample admits a matching of >=kappa*m exceptional edges ij with endpoint rates >=delta>0. For every such edge two independent iid labels of each endpoint have probability >=gamma>0 of supplying a REFERENCE four-augmentation: each new label meets its unary parity constraint relative to all old labels and the other three new labels, and together the four send zero syndrome toward every old label. Old labels need not themselves be reference-successful.

Then b_m=2^m P(success at size m) is uniformly bounded in a,kappa,gamma,delta,L,R_c. This holds for the exact kernel and for actual kernel with sufficiently small total symmetric edit support epsilon/m and uniform edit row bound R_H/m; alternatively fixed successful first/pair marginal domination suffices without the row bound. There is NO ordinary-degree or incidence-count hypothesis.

## Proof

Assume b_m>=1. Fix a successful actual sample of size m with the packed witnesses. For e=ij let B_e be the union of endpoint marks and all their graph neighbors. Each vertex of the graph is a neighbor of at most R_c/delta packed endpoints, since all endpoint rates >=delta and the matching has no repeated endpoints. It is itself at most one endpoint. Thus deterministically

    sum_(packed e) N_actual(B_e) <= (1+R_c/delta)*m.

Discard edges with N_actual(B_e)>B0 for B0>2(1+R_c/delta)/kappa. At least kappa*m/2 witnesses remain. Also m p(B_e)<=2L+2R_c.

Independently flag actual labels in marks free with probability 1/2 and generate independent Poisson(m p) ghosts. Keep actual residual labels fixed; ignore residual ghosts except for contamination. Combine free actuals and ghosts into unlabeled candidate pools. Under the original Poisson actual law, after the fixed actual labels and all candidate labels are revealed, hidden actual membership of each candidate is independent Bernoulli(1/3) by independent thinning and superposition. Do NOT activate marks. Form the induced comparison graph on marks with nonempty candidate pools. Retain its components of exactly two adjacent marks with exactly two candidates each; discard those touching an edit edge in the full actual+ghost pool. These tests are observable.

For one retained packed witness before contamination, consider the auxiliary event: flag every old actual label in B_e fixed, generate exactly two ghosts in each endpoint and no ghosts in other marks of B_e, and let the four endpoint ghosts realize the reference four-augmentation. Conditional on the fixed successful sample its probability is at least

    q=2^(-B0) exp(-2L-2R_c) delta^4 gamma/4 >0.

This creates an isolated two-mark component in the nonempty-candidate graph; no ordinary-degree bound is needed. Its actual hidden assignment is empty, the all-four assignment meets new constraints, and parity syndrome to every actual label is unchanged. The two endpoint count parities are unchanged. If no candidate touches an edit toward the full pooled sample these statements hold in the actual kernel. Distinct packed edges are disjoint; their auxiliary events need not be independent.

The expected number of good packed components conditional on central actual success, before contamination, is >=a*kappa*q*m/2. Under row-bounded perturbation use A123's weighted matching/cover sparse-tail lemma with rho=1 and threshold less than a*kappa*q*m/8 to remove edited candidates. The total weighted bad event is exp(-c*m); conditional on size m and success its probability is o(1) because E[V 1_(N=m)]>=c/sqrt(m), V=2^N 1_success. Under bounded successful marginals the expected number of actual+ghost edit pairs is <=(L2+2L1+1) epsilon*m, so choose epsilon small after q. In either case expected surviving good packed components >=a*kappa*q*m/4 for large m. Since packed endpoint rates >=delta the counted trials are <=m/(2delta), even for superlinear total mark count. Thus linearly many good components occur with fixed positive conditional probability.

For conditional smoothing under the original Poisson law, reveal membership outside retained components; then reveal candidate count parities of each endpoint mark and each component's entire candidate syndrome toward the fixed actual labels. Between retained components, reference edges are constant by mark because there are no graph edges between them. The no-edit test makes these edges actual-reference equal. After parity/syndrome reveals feasible assignments factor over components: exterior actual constraints are fixed by syndromes, and constraints at candidates of one component depend on its own assignment and already fixed exterior contributions. Membership weight 2^N cancels Bernoulli(1/3) odds, giving independent uniform choices among feasible assignments in each component. The event that a component admits both empty and all-four assignments is observable under these reveals. Each has at most 16 assignments, so either designated assignment has probability >=1/16. The sum of counts over linearly many such components has maximal atom O(m^-1/2), by extracting a fair {0,4} subchoice of weight at least 1/8 per component and the binomial maximal-atom bound. Integrate on the observable event, using E V<=sqrt(2) and the preceding positive conditional probability under size-m success. This gives E[V 1_(N=m)]<=C/sqrt(m), hence bounded b_m by Poisson central mass. Finite small m are absorbed into C.

This removes ordinary-degree dependence specifically for witness isolation/smoothing. It does NOT prove a linear packed witness supply from A23's light-block private-target structure, nor provide the missing bounded interval box alternative when positive-rate roots have infinitely many tiny-neighbor types. The weighted-degree theorem's compact extraction currently uses rate-weighted incidence tightness for that purpose. This is a separate sufficient criterion with no incidence-count requirement.

Dependencies: A123 weighted sparse tails and independent membership smoothing; A23 actual augmentation method; A140 point-witness criterion. New step: use nonempty-candidate graph and bound actual occupancy over packed closed neighborhoods using the full-neighbor rate bound. Analytic proof, independent review pending.
