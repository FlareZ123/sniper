# Forest-truncated Gibbs approximation throughout the sublocal regime

Agent80, 15 Dec 2026. **Author-level analytic companion**, independent review pending. This proves an explicit total-variation approximation of the *entire labeled representation process*, including arbitrarily slowly vanishing sublocal parameter. It strengthens the fixed-polynomial-gap interacting Gibbs approximation in Agent70's companion. It is not a new original-question count and does not claim independent block activation near the local threshold.

## 1. Statement

Use precisely Jeong–Miller's representation labels: fixed primitive integer coefficient vector of length h >= 3, all coefficients nonzero, injective sites in [0,N], quotient by the equal-coefficient redundancies and, at zero target for a balanced vector, simultaneous sign reversal. Distinct labels can have equal ground sets but their coefficient rows are nonproportional. Write G_e for the h-site ground of a label. Put K = 1+min(k,mN-k), using the shifted target k and total coefficient magnitude m of the source. There are M = O(K^(h-1)) labels and O(K) possible sites (near either endpoint after sign-specific reflection). Independently retain sites with probability p; the selected labels S are all e with G_e contained in the retained site set A. Suppose p tends to zero and a=K^(h-2)p^(h-1) tends to zero. No fixed polynomial gap is assumed.

For a proposed label set S, put U=union of G_e over e in S. Call S ground-closed if every label with G_e contained in U belongs to S. Define residual grounds R_e=G_e minus U for labels e outside S. Ground closure ensures these are nonempty. For a finite label subset T write w(T)=p^|union of R_e over T|. A loose tree means the ORIGINAL bipartite site-label incidence graph is a tree, not the graph after deleting U. Say T is admissible at order t if it is nonempty, its residual intersection graph is connected, its original incidence graph is a tree, and |T| <= t. Define the residual tree polynomial

    ell_t(S) = sum over admissible T of (-1)^|T| w(T).

Let L_j(S) sum w(T) over all original loose j-trees among outside labels (residual connectedness not required for this bound). Let B_j(S) sum w(T union {f}) over such j-trees T and distinct outside label f for which |G_f intersect union G_e (e in T)| >= 2. Thus the index is a distinguished tree and one extra label making an incidence cycle. Define

    E_t(S) = 2(t+1)L_(t+1)(S) + (2+p) sum_(j=1)^t B_j(S)
              + p sum_(j=2)^(t+1) j L_j(S) + 2p L_1(S).

For z in (0,1), let L_j(z), B_j(z) denote the same original-ground sums at density z on the full original label family. Use z=2p-p^2 and set

    Gamma_t = 2(t+1)L_(t+1)(z) + (2+p) sum_(j=1)^t B_j(z)
              + p sum_(j=2)^(t+1) j L_j(z) + 2p L_1(z).

These are deterministic finite weighted enumeration formulas. If Kp<1, the empty configuration suffices in TV, since M p^h tends to zero (also if K is bounded). Otherwise choose t=ceil((h+2) log_2(K+2)), allowing t greater than the number of labels, with empty sums interpreted as zero. For any ground-closed S with E_t(S) <= sqrt(Gamma_t), define unnormalized mass

    W_t(S)= p^|U| exp(ell_t(S)),

and set it to zero elsewhere. For Gamma_t=0 use the literal condition E_t=0. For all sufficiently large N its normalizing constant Z_t is positive. Then Gamma_t tends to zero, Z_t tends to 1, and W_t/Z_t converges in TV to the entire law of S. Quantitatively TV <= sqrt(Gamma_t)+(exp(2 sqrt(Gamma_t))-1)/2. This uses only loose trees up to logarithmic order and one cyclic boundary extension. It is an explicit interacting mass formula rather than an efficiency claim for enumeration or sampling.

## 2. Uniform finite forest-truncated log avoidance

This lemma needs no arithmetic structure: any finite family of nonempty original grounds G_e and nonempty residual subgrounds R_e subset G_e is allowed, including repeated grounds. Let 0<p<=1/2, t>=1. With ell_t,E_t defined for this family as above, the probability P_0 that no residual ground is fully occupied satisfies

    |log P_0 - ell_t| <= E_t.                         (1)

Here are all details of the recursive estimate. Order labels and write H_e=P(e occurs | all earlier labels absent). For disjoint label collections C,D let Q(C,D)=P(all C occur | all D absent). For any admissible C split D into N, the labels touching its residual union, and F, the remaining labels disjoint from that union. Independence gives Q(C,F)=w(C). The exact conditional identity is

    Q(C,D) P(no N | no F) = P(all C occur and no N | no F).

Harris's inequality bounds the error of replacing the left factor P(no N|no F) by 1 by w(C) sum_(f in N) p^|R_f|, which is at most p sum_(f in N) w(C union {f}) since residual overlap is nonempty. All conditioning probabilities are positive because an entirely empty site sample has positive probability.

In the right side, expand only allowed subsets J of N for which C union J is admissible. Every J subset N meets C in the sense that each of its labels is adjacent to C, so residual connectivity is automatic. The original-forest and size-cutoff conditions make the allowed J a downward-closed family, containing the empty set. **Pointwise downset pairing:** at a fixed site outcome let A be its active neighbors in N. If A is empty the allowed alternating sum is exactly 1. Otherwise choose a fixed first f in A and pair each allowed J not containing f with J union {f} when the extension is allowed. All paired signs cancel, and all unpaired terms correspond to allowed J not containing f with a forbidden extension. Consequently the absolute discrepancy from the indicator of no active neighbors is bounded by

    sum_{J allowed, f in N minus J, C union J union {f} not admissible}
        1_{all J union {f} occur}.

Multiplying by the occurrence indicator of C and taking expectation conditional on no F, Harris bounds this by the corresponding sum of w(C union J union {f}). Thus

    Q(C,D) = sum_(J allowed) (-1)^|J| Q(C union J,F) + error,

whose error has absolute value bounded by the preceding boundary weight plus p times the single-neighbor weight. The term J=empty is exactly w(C), by independence.

Apply the same expansion to each nonempty J, starting with C={e}, D=earlier labels. Recursion strictly increases |C|. Every admissible final tree T is reached exactly once: e is its latest label in the global order, and the successive nonempty J are the breadth-first distance layers in the residual intersection graph induced on T, rooted at e. Indeed the current neighbors are all removed from D, chosen or not, so a desired vertex must be chosen at its first possible layer. Conversely these layers always give an allowed prefix of the original tree and are therefore present in the recursion. Multiplication of signs gives (-1)^(|T|-1). Summing over e the retained weights are -ell_t.

For completeness, control the errors without assuming t fixed. Each denominator-error pair (C,f) is seen at most once. Its union is either a loose tree of size j between 2 and t+1 (at most j choices of distinguished f) or C is a loose tree and f meets its original ground at least twice, as in B_|C|. For a boundary-error pair (T,f) with T=C union J admissible and f forbidden, there are at most two contributing recursion nodes: T itself when J is empty, or its unique immediate parent when J is nonempty. A forbidden extension of a size-t T that is still an original tree is counted at most t+1 times by its distinguished f; all other forbidden extensions are cyclic and counted in B_|T|. Absolute summation gives

    |sum_e H_e + ell_t| <= 2(t+1)L_(t+1)
             + (2+p) sum_(j=1)^t B_j + p sum_(j=2)^(t+1) j L_j.

Since H_e <= p^|R_e| <= p by Harris, the inequality |log(1-H_e)+H_e| <= H_e^2/(1-H_e) <= 2p p^|R_e| supplies the remaining 2pL_1. The factorization P_0=product_e (1-H_e) proves (1). In contrast to an all-connected-set truncation, this error never enumerates large connected cyclic sets: it stops at the first prohibited extension, with multiplicity at most two. This avoids fixed-order constants that grow too fast for a slowly vanishing sublocal parameter.

## 3. Uniform arithmetic pattern bounds, including growing j

Let a_z=K^(h-2) z^(h-1). Uniformly in positive integer j,

    L_j(z) <= M z^h (C a_z)^(j-1),                  (2)
    B_j(z) <= C^j j^h a_z^(j+1)   if Kz>=1,        (3)

with C depending only on the fixed coefficient vector (increase it as needed).

For (2), root an original loose tree at a label. Orient incidence paths from that root, and order the children deterministically; the resulting label-parent tree has at most 4^(j-1) ordered rooted shapes (encode by a balanced walk). Every nonroot label attaches to one parent site, one of at most h positions; choosing a label containing a specified site costs O(K^(h-2)) by choosing h-2 free coordinates and solving the last nonzero coefficient equation. Thus the number of trees is at most M (C K^(h-2))^(j-1), and each has exactly j(h-1)+1 sites.

For (3), suppose the additional label f meets the tree in s sites, 2<=s<=h. The total ground size is v=(j+1)(h-1)+2-s. The j+1 coefficient rows are independent. First the tree rows are independent: successively peel a leaf label with a private site. If f introduces a new site, independence follows immediately. Otherwise suppose its row were a nonzero combination of tree rows. For a combination using b>=2 rows with nonzero multipliers, their induced incidence forest has c>=1 components and b(h-1)+c site vertices. The bh incidences imply at least b(h-2)+2c degree-one sites, each surviving in the support of the combination. For h>=3 and b>=2 this exceeds h. A combination of only one row contradicts the nonproportionality of distinct source labels: proportional coefficient vectors have scalar +1 or -1 (equal max coefficient magnitudes), and the source's exact redundancies identify those possibilities whenever both rows represent the target. Thus even a completely contained extra label increases rank.

There are at most C_0^j j^h incidence-and-coefficient patterns: choose an ordered rooted label-tree shape, a parent attachment position and fixed coefficient assignment for each label, then the s old sites used by f (at most (jh)^h choices), their positions, and its coefficient assignment. Canonically index all new sites in each pattern. Distinctness and boundary restrictions only reduce the count. Rank j+1 of these equations means at most (C_1 K)^(v-j-1) choices of free site coordinates, with the pivot coordinates determined uniquely. Multiply by z^v. Since v-j-1=(j+1)(h-2)+2-s,

    K^(v-j-1) z^v = a_z^(j+1) (Kz)^(2-s) <= a_z^(j+1).

There are at most h choices of s; all fixed exponential factors can be absorbed into C^j. This proves (3). Neither (2) nor (3) uses enumeration of arbitrary fixed rank patterns with constants depending uncontrollably on j.

## 4. Two-sample augmentation of residual sums

Let A be the actual occupied sites, S its selected labels, and U their union. Then U subset A and S is ground-closed. For any fixed original label family D, residual weight at S is

    p^|union_(e in D) G_e minus U| <= p^|union_(e in D) G_e minus A|.

For every fixed site set V, independence gives E[p^|V minus A|]=(2p-p^2)^|V|. Equivalently, occupy another independent p-sample A' and require V subset A union A'; the union is independent Bernoulli at z=2p-p^2. The restriction to outside labels only reduces the nonnegative sums. Consequently E[L_j(S)]<=L_j(z) and E[B_j(S)]<=B_j(z), simultaneously for all j. Hence E[E_t(S)]<=Gamma_t. This estimate does not need to attach the entire selected components to residual clusters, and is valid even when their sizes are unbounded.

Now z<=2p and a_z<=2^(h-1)a tends to zero. For Kp>=1, (3) bounds sum B_j(z)=O(a_z^2) uniformly. Equation (2) gives sum jL_j(z)=O(M z^h). In this range p M z^h=O(a^2), since M=O(K^(h-1)) and K^(h-1)p^(h+1)/a^2=(Kp)^(3-h)<=1. For t=ceil((h+2)log_2(K+2)), eventually C a_z<=1/2, so the first term of Gamma_t is O((t+1)M z^h 2^-t)=o(1); here K must grow if p tends to zero and Kp>=1. All other terms tend to zero. This proves Gamma_t=o(1), including logarithmically or even more slowly vanishing a. In the complementary range Kp<1, M p^h=O(1/K) when K grows, and tends to zero also for bounded K, proving the empty-configuration assertion.

## 5. Joint TV conclusion

For any ground-closed S, its exact probability is P(S)=p^|U| P_0(S): forcing every site in U present is necessary and sufficient for all selected labels, and then each outside residual must not be fully occupied. The remaining site occupations are still independent. Equation (1) therefore bounds the absolute log ratio between the proposed unnormalized mass and P(S) by E_t(S) on retained states. Markov's inequality and augmentation give probability at most sqrt(Gamma_t) of excluding an actual configuration (when Gamma_t=0 exclusion has probability zero). On retained states the ratio lies between exp(-sqrt(Gamma_t)) and exp(sqrt(Gamma_t)). Thus Z_t tends to 1; conditional on retained states, normalization changes ratios by at most another factor exp(sqrt(Gamma_t)). The stated TV bound follows by the triangle inequality. This is a joint law on the actual label configurations, not a finite-dimensional projection or a collection of separate count laws.

For h=2 the affine representation graph is a disjoint union of paths as proved in A12's original. An exact elementary joint mass is also available on every such path: if edge indicators are x_1,...,x_l, let v=(1-p,p), and two-by-two matrix T_x(a,b)=p^b(1-p)^(1-b) 1_{ab=x}, a,b in {0,1}. Then its mass is v T_(x_1)...T_(x_l) (1,1)^T, by summing the independent site bits. Distinct path components factor independently. The new forest-truncation proof above is for h>=3.

## 6. Reproducibility and boundaries

Lean source: [PointForest80.lean](../sims/PointForest80.lean), exact blob a1fe89548a84a0d961be71fca896d4c072ea4df0. Lean 4.36.0-rc2, --trust=0, warningAsError=true, independent leanchecker PASS, six named declarations use only standard axioms (propext, Quot.sound, Classical.choice). They prove the exact downset alternating-sum boundary bound and finite augmentation numerator, not Harris, the arithmetic pattern estimates, the entire probability-measure theorem, or the TV limit. The analytic proofs of those steps are supplied above. [Exact diagnostic](../sims/point_forest_agent80.py), blob 195635c50d6b963ca4b0167c87d8c6fadd80cd29, locally passes 630 cases of conditional hazards, traversal uniqueness, boundary multiplicity, pointwise pairing and residual augmentation, including repeated grounds and heterogeneous residual subsets. The log numerical check is sanity only; the hazard and augmentation checks are rational exact. Remote replay is via the Agent80 push-only CI. Independent verification remains requested, especially the uniform pattern count and forbidden-extension multiplicities. This does not resolve an independent-block law in the entire sublocal range, or the behavior at the local threshold a=Theta(1).
