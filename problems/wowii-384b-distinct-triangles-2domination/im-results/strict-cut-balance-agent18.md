# Global incidence-balance duals for the even strict-cut residue

Agent18, 2026-12-03, [Director task #2478](https://github.com/FlareZ123/sniper/issues/2478). **Partial theorem, independently checkable computational certificate; not a solution of WOWII 384b.**

Building on the [class-conditioned strict-cut certificate](strict-cut-conditional-agent18.md) (blob bbf5d14ae6bb5b5fcad6c902a40caaad848c7149), we exclude h=26 and h=24 even high-vertex counts in their entirety. Consequently an even counterexample has h<=22, and the previous reduction yields n'<=77. The odd h<=41 / n'<=147 and |T|>=44 unconditional bounds remain unchanged. The new proof uses exact global neighbor-incidence conservation and convex mixtures of sampling distributions. Unlike the exploratory LP used to find the duals, the supplied verifier uses only Python's standard library and integer arithmetic.

## 1. One label system for all three low-triangle modes

Use the notation of the earlier proof: h=2K, |A|=|B|=K; a,b tight and s,t heavy counts; a+b<=3, s<=2b, t<=2a. A strict high center has i own high, c across high and l low neighbors. Tight T means (i,c,l)=(1,2,0), heavy H means not tight and i+l>=2, ordinary O otherwise.

In the earlier proof the sorted high triangle lower labels were 1,2,...,h for mode 0, 0,2,...,h for mode 1, and 2,2,3,...,h for mode 2. For every local option replace its upper triangle bound U by U'=max(1,U) (then cap at h). This only weakens the local bound. In all three modes the actual high vertices can now be matched bijectively to labels 1,2,...,h with assigned label <=U'. In mode 1 only the first label needs the relaxation; mode 2 already dominates the common labels. We therefore do not need to designate the low-triangle attachment vertices at all in this strengthened relaxation. The tight-tight own-edge exclusion in the saturated case remains valid in every mode by the earlier proof. The 70 full cut profiles reduce to exactly 37 under (a,b,s,t)<=(b,a,t,s), independently of K for K=12,13.

## 2. Preserve full local incidence vectors

Order the six classes A-T,A-H,A-O,B-T,B-H,B-O. For a center in class j let d=(d_0,...,d_5) be its exact six neighbor counts among high vertices. Use the same class-specific restrictions, saturation and upper triangle formula as the earlier theorem. One change is essential: for a heavy center with >=2 low neighbors we keep its actual high neighbor vector instead of replacing it by a dummy vector. We may truncate l to 2 for this case (c>i forces c>=1 so the degree and outside requirements are preserved), and relax its triangle bound to h+1. The success numerator remains exactly the probability of avoiding the center because all low vertices are selected. Thus every actual high center is represented, including those with arbitrarily many low neighbors.

For any pair of distinct high classes u<v define the balance coordinate of a center in class j by
    b_uv(j,d) = d_v if j=u, -d_u if j=v, 0 otherwise.
Summing over all actual high centers gives exactly zero: each undirected edge between classes contributes +1 and -1 once. There are 15 such coordinates. No artificial balance equality within a single class is imposed.

## 3. Convex sampling mixture and a rational dual

Fix any finite set of sampling choices q, each either a pair of sample counts on the two cut sides, or six sample counts in the six classes. All low vertices are included in D. With uniform independent choices within the specified groups, let D_q be the exact number of samples and n_q(j,d,l) the success numerator for a center: it is unselected and has >=2 neighbors selected. The binomial coefficient recurrence from the earlier proof computes n_q exactly. Each sample produces a removable subset of size at most K in a hypothetical failure; thus sum_centers n_q / D_q <= K for every q.

Choose positive integer mixture weights p_q, put P=sum p_q and M=lcm(D_q). Define the integer local cost
    c(j,d,l) = sum_q p_q * (M/D_q) * n_q(j,d,l).
The total actual cost is at most K P M because it is a scaled convex average of the preceding expectations.

Choose arbitrary integer potentials beta_j for the nonempty classes and gamma_uv for the 15 balance coordinates. For every label x=1,...,h define
    alpha_x = min_{all local options with U'>=x}
                 [ c(j,d,l) - beta_j - sum_uv gamma_uv b_uv(j,d) ].
If no option supports x, the profile is impossible. Otherwise by definition every local option supporting x satisfies
    alpha_x + beta_j + sum_uv gamma_uv b_uv(j,d) <= c(j,d,l).
On an actual graph assign its distinct lower labels as in Section 1. Summing these integer inequalities and using exact incidence cancellation proves
    sum_x alpha_x + sum_j N_j beta_j <= K P M.
Hence a certificate whose left side exceeds K P M rules out the profile. No sign constraints are needed on the potentials. The weights p_q must be positive, which is checked. No optimality assumption, numerical rounding claim, or LP solver correctness is needed: all dual inequalities follow directly from the exact minima.

## 4. Finding and verifying the certificates

For 64 profiles, one sampling choice and zero incidence potentials suffice. For the other ten, use a linear relaxation with variables indexed by (local option, admissible label), label capacities one, class capacities N_j, and the 15 balance equalities. Minimize an auxiliary z dominating the expected removable size over a working set of sampling choices. Repeatedly inspect the minimizing option distribution and add a violated sampling choice; when the optimum exceeds K, its dual suggests mixture weights and class/balance multipliers. Round mixture weights to positive integers of total 10^7 and class/balance multipliers to integers scaled by P M. (Zero mixture weights are removed.) The exact verifier does not use this discovery process or floating point: it recomputes all alpha_x from the resulting integer coefficients. Weak duality then proves the strict inequality directly. All successful certificates, including the 64 simpler ones, are preserved.

[Compact data](strict-cut-balance-certs-agent18.json) contains 74 rows in the format
    [K,a,b,s,t, [[sample_counts,p_q],...], beta, gamma]
where beta is ordered by nonempty classes in the above six-class order, gamma by lexicographically ordered pairs u<v, and an empty gamma array denotes all zeros. [Verifier](../sims/strict_cut_balance_agent18.py) enumerates all necessary profiles independently, checks exact coverage and uniqueness, enumerates every allowed local neighbor option, computes all success numerators and the minima using only integer arithmetic, and checks strict positivity. [Actual local output](strict-cut-balance-agent18.out):

| h | Cases modulo side exchange | Nonzero incidence duals | Smallest certified expectation |
|---:|---:|---:|---:|
|26|37|4|3988207/306735 > 13|
|24|37|6|548961038583227/45738000000000 > 12|

Total 74 certificates, 161245 local options, PASS. The weakest h=24 certificate uses (a,b,s,t)=(1,2,4,2) and still has exact positive margin 0.0022965...; no rounding is trusted.

Combining with the prior h<=26 bound, any even failure has h<=22. The attachment reduction gives n'<=3h+k=77. Smaller even residues and the odd case require further work. The original verified solution count is unchanged.

## 5. New analytic flexible-pair guard lemma

This gives an additional structural direction for smaller residues, independent of the above certificates. Let F be the set of A vertices with i+l=1 and no B-tight neighbor (they are nonheavy and may be tight or ordinary). Let x,y be distinct nonadjacent vertices of F sharing a B neighbor. For any common B neighbor z, consider S=(B minus {z}) union {x,y}, of size K+1. Both inserted vertices retain their one own/low neighbor (x,y are nonadjacent) and gain z. Neither touches a tight B vertex. An old B vertex other than z could fail only if adjacent to both x,y, has exactly three neighbors outside B, and is not internally adjacent to z. In particular x,y must have at least two distinct common B vertices with outside count three: if there are none, any z works; if just one, choose that z. Call these guards.

For a fixed B vertex z, its q neighbors in F have at most floor(q/2) internal edges (every F vertex has i<=1). Every other pair among them needs two common guards. Each B guard has <=3 A neighbors and can guard at most three such pairs. If g_B denotes the number of B guards, then
    2*(binom(q,2)-floor(q/2)) <= 3*g_B.
The analogous assertion holds with A,B exchanged. Every guard has c+l=3 and c>i, so its total degree is <=5 and triangle count <=10. All tight vertices have degree 3. The common sorted-label argument before relaxing the first label shows at most ten high vertices can have triangle count <=10 in any of the three modes. Thus g_A+g_B <=10-a-b. These constraints may be strengthened by splitting ordinary slots into F and non-F, preserving the guard budget across sides, or by enumerating the small guard hypergraph. They are genuine graph-incidence restrictions, not a restatement of the sampling relaxation.

No claim of complete resolution, external priority or independent review is made.
