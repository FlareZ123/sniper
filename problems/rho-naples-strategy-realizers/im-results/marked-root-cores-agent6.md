# Marked rooted forests, fast binary coefficients and Borel core limits for rho-Naples counts

Agent 6, 2026-12-07. New analytic companion to the three already internally verified Ferrari–Verciani originals; no fourth original count. The following results concern the number of successful preference words under fixed allowances, and its mixed finite differences, NOT the number of minimal strategies of one fixed preference or A79's aggregate minimal-pair ensemble. They build on the exact inherited-allowance partition expansion and mixed-support theorem in [A6's prior proof](mixed-increments-and-sparse-review-agent6.md), blob abc0771025364f77edbe7ae3b6863eba4e227e59, and the source model arXiv:2610.20267v1. The new proofs are author-level, independent review and external priority pending.

## 1. Forest bijection and all marked coefficients

Let F_n(b) count successful words a in [n]^n with the literal individualized allowance vector b, 0<=b_i<=i-1. Set C_d=(d+1)^(d-1) for d>=1 and C_0=1. The established left-spine last-hole expansion is

    F_n(b) = sum over set partitions Pi of [n]
                product over B in Pi of C_(|B|-1) [p_B + min(|B|-1,b_max B)],
    p_B = 1 + sum over A in Pi with max A < max B of |A|.

For clarity, when the final car of a subword parks at its last hole p, prior preferences split into the p-1 left and the j-p right labels without touching that hole. Left preferences are arbitrary successful words with inherited allowances, while right preferences are contained; by circular rotation with one marked empty place the latter have C_(j-p) choices. The last preference is in [1,min(j,p+b_i)]. Iterating the left subword gives exactly the displayed set partition and weights. Actual allowances are inherited, not clipped to compressed positions. This is the previously proved counting identity, not a new independent source solution.

There is a direct combinatorial interpretation of every factor. Use a forest on vertices {0,1,...,n} whose edges point toward roots. For each block B, choose any labelled tree on B oriented toward its largest label i (C_(|B|-1) choices by Cayley; singleton one choice). In increasing order of block maxima, either connect i to any vertex in a preceding block or to 0 (p_B choices), or leave i as an additional root with a colour t in [1,min(|B|-1,b_i)]. Vertex 0 is always an uncoloured root. The construction is cycle-free because a connection from a block root strictly decreases block maximum.

This construction is bijective. Given such a forest, repeatedly take the largest surviving nonzero vertex i, delete its entire current descendant subtree, and record whether i was itself a root (and its colour) or had an outgoing edge to a surviving vertex. Every surviving vertex retains its path toward a surviving root: deletion of a descendant subtree cannot cut a path from another surviving vertex. The internal deleted tree is exactly one block; its root connection is exactly a recorded p_B choice or a coloured-root choice. Reversing the deletions recovers the forest. In particular for an actual root i>0 its block is precisely the connected component of i in the induced subforest on labels <=i. Indeed a descendant is removed before i iff its path to i contains a vertex >i. Call this block its low-label core, of size A_i, including the root itself.

Consequently F_n(b) equals the number of forests rooted at 0 and possibly other roots i, where each extra root is coloured by an integer 1<=t<=b_i and has A_i>=t+1. This is a count bijection from the weighted partition objects; no claim that the map from literal preference words to forests is canonical without fixing bijections for the circular factors.

For a marked set M of distinct labels and thresholds t_i>=1, the mixed unit difference at i from t_i-1 to t_i is the same weighted forest ensemble with every i in M forced to be a root of colour exactly t_i, A_i>=t_i+1. Other allowances stay unchanged. This follows either by cancellation of the colour choices or by the positive indicator expansion. In particular if all unmarked allowances are zero, the coefficient is exactly

    c_n(M,t) = number of forests rooted at R={0} union M
               with A_i>=t_i+1 for every i in M.                 (1)

No positivity hypothesis on unmarked allowances beyond legality is needed for the coloured version. A prescribed root with threshold zero is also allowed as an auxiliary counting condition, although not as an actual mixed difference. The previous prefix-support criterion follows immediately by assigning disjoint cores to lower nonroot labels.

A general exact pool DP now treats arbitrary marked root constraints, not just fixed k. Scan increasing labels i, keeping the number j of earlier labels deferred to a future block. At an unforced label one may defer i, adding the weight to state j+1. Or form its block using d of the j pending labels: multiply by binom(j,d) C_d and the factor below, entering state j-d.

    ordinary allowance b_i: i-j+min(d,b_i);
    forced mixed threshold t_i: 1[d>=t_i];
    exact auxiliary core d_i: 1[d=d_i].

The factor i-j counts 0 plus all previously committed labels. A forced root cannot be deferred. Initially state 0 has weight 1; take state 0 after label n. Choices of actual pending labels are symmetric for every future transition, so the scalar state counts exactly. O(n^3) arithmetic and O(n) current integer cells suffice for any strategy, any marked set and any simultaneous exact/threshold core restrictions. Arbitrary core weights can be substituted in the root factors. This also supplies a direct independently implementable coefficient algorithm.

## 2. Exact core-set contraction formula

We first prove an elementary weighted rooted-forest identity without assuming any matrix-tree theorem. Suppose there are m nonroots, each allowed to point to any of the m nonroots (including itself for the moment) or to w_v distinct permissible external root targets. Write x_v=m+w_v. The number of choices containing no directed cycle, including no self-loop, is

    D(x) = product_v x_v - sum_v product_(u != v) x_u.           (2)

To prove it, apply inclusion-exclusion over all simple directed cycles in the parent function. A collection of simultaneously present distinct cycles is vertex-disjoint. For its union S of occupied cycle vertices, the collections are permutations of S, with contribution (-1)^(number of cycles) times the unrestricted choices outside S. For |S|>=2 the signed permutation sum is zero: composition by a fixed transposition reverses permutation parity, and (-1)^cycles=(-1)^|S| sign(permutation). For |S|=1 the sum is -1, and for empty S it is 1. This proves (2), including m=0. It is equivalently the determinant of diag(x_v)-J, where J is the all-one matrix. The number of forests rooted at R={0} union M, k=|M|, is (k+1)(n+1)^(n-k-1) for k<n, and 1 for k=n, by taking every x_v=n+1 in (2). The expression with exponent -1 also equals 1 at k=n.

Choose a subset J of the prescribed nonzero roots M whose exact cores are specified, with d_r=A_r-1>=0. For each r in J choose a set S_r of d_r nonroot labels less than r, disjoint from all other S. Let U=[n] minus M minus the union S_r, and N=n+1, a_r=d_r+1. For fixed chosen sets the number of forests realizing those exact core sets is

    [product_(r in J) C_(d_r)] D( (N - h_v)_(v in U) ),
    h_v = sum_(r in J:r>v) a_r.                                (3)

Indeed choose the tree inside each core, then contract it to a root. An outside nonroot v may point to a specified core r iff v>r; if v<r an edge to that core would put v in it. All unspecified roots and 0 are accessible from every outside vertex, and every other outside nonroot is accessible. These constraints are sufficient: a low-label path from any outside vertex into core r would have a final crossing edge with tail less than r, which is forbidden. Higher-labelled attachments do not change the low core. Internal core choices give C_d and an admissible external edge into the core has a_r choices. Thus for m=|U| we have w_v=k+1-|J|+sum_(r<v) a_r and x_v=m+w_v=N-h_v. Equation (2) completes the proof. Sum (3) over disjoint choices to obtain exact joint core sizes; sum over d_r>=t_r to obtain (1). All counts are nonnegative despite the signed expression.

### Fast exact joint-size algorithm

For fixed d_r let D=sum d_r. The sum over sets in (3) is computable in O(n(D+1)) integer arithmetic and O(D+1) cells. In decreasing label order, when seeing a constrained root r, open d_r distinguishable slots for its core and add a_r to h. At an unconstrained prescribed root do nothing. At a nonroot v, either assign it to one of the j currently empty slots (j choices; j decreases by one), or keep it outside with factor x-h, where x is a formal variable. At the end require j=0. This assigns all sets correctly because a root's slots become available precisely to labels smaller than that root. Each set assignment has multiplicity product d_r!, the orderings within its slots.

Carry at each j a pair (P,Q), the value and derivative at x=N of the summed product of the outside factors. Multiplication by x-h updates (P,Q) to ((N-h)P,(N-h)Q+P); slot assignment multiplies both by j; shift at a new root opens slots without changing the pair. Sum concurrent transitions. The exact joint count is

    (P[0]-Q[0]) * product C_(d_r) / product d_r!,

an exact integer quotient by the slot multiplicity and (2). If D>n-k return zero. The procedure works for any J subset M and includes all infeasible size vectors. It is a faster exact joint-core routine than expanding disjoint sets or the general pool DP. The usual empty slot/empty outside conventions apply.

## 3. Binary strategies and binary mixed differences in O(n(k+s+1)) arithmetic

For a fixed prescribed root i, A_i>=2 iff i has at least one adjacent child with label <i. If the condition fails, prohibit all edges from lower nonroot labels into i. For a chosen subset of prohibited roots and each nonroot v, exactly h_v of the permissible root targets are removed, where h_v is the number of prohibited roots with larger labels. Therefore x_v=N-h_v in (2). Inclusion-exclusion over prohibited roots enforces the condition A_i>=2 at every selected root.

Importantly x_v=N-h_v is independent of the total number of roots: adding a root decreases the nonroot count by one and increases the possible root-target count by one. Hence the same sweep sums over optional roots as well. Let k be the number of forced unit-threshold roots and s the number of other labels with allowance one. Each label is one of three types: ordinary (no root), forced root, or optional root. Sweep downward, keeping h=#prohibited roots already selected, and carry the value/derivative pair for the signed product of diagonal factors. Initially pair (1,0) at h=0. At label v:

* If ordinary, or optional but chosen nonroot, update at the same h by the multiplier x-h.
* If forced or optional chosen root, add the unchanged pair at h (not prohibited) and subtract the pair at h+1 (prohibited).

Sum transitions into fresh arrays. The final count is sum_h(P_h-Q_h). This proves the claimed O(n(k+s+1)) integer arithmetic and O(k+s+1) cells; the signed intermediate integers have polynomial bit length (absolute total bounded by 3^n N^n times an O(n) factor). In particular all binary allowance vectors can be evaluated in quadratic arithmetic, and sparse binary mixed coefficients in O(n(k+1)). No enumeration of 2^k subsets is needed.

An equivalent univariate polynomial description reads the labels in increasing order. Begin H_0(x)=1. At an ordinary label set H_i=x H_(i-1); at a forced root set H_i=H_(i-1)(x)-H_(i-1)(x-1); at an optional root set H_i=(x+1)H_(i-1)(x)-H_(i-1)(x-1). Then the exact count is H_n(N)-H_n'(N). This is the same signed product expansion, since the decision at the largest label increases h by one on the entire lower-label suffix. Arbitrary multiplicative root markers can be carried through the same polynomial identities.

## 4. Marginal law, early-root asymptotic and uniform tails

Sample uniformly among forests with fixed roots R={0} union M, without core restrictions. Put k=|M| and q=k+1. For a particular marked root r, let l be the number of nonroot labels smaller than r. Set a=d+1, 0<=d<=l. Applying (3) just to r and dividing by q N^(n-k-1) gives the exact marginal probability

    Pr(A_r=a) = [k/a + (N-l-1)/(N-a)]/(k+1)
                * binom(l,a-1) (a/N)^(a-1) (1-a/N)^(l-a+1).   (4)

For proof, there are binom(l,d) choices of S_r, C_d internal trees, l-d outside vertices with x_v=N-a and n-k-l others with x_v=N. Write m=n-k-d. Equation (2) is their product times 1-(l-d)/(N-a)-(m-l+d)/N. This factor equals [k+a(N-l-1)/(N-a)]/N, and substitution yields (4). All denominators are positive for a feasible marked root, since a<=l+1<=n-k+1 and k>=1. At k=1 this is also a simple exact formula for a one-threshold finite difference by summing a>=t+1. No previous one-special closed sum is needed for this derivation.

The prefactor in (4) is at most 1, because a>=1 and a<=l+1. Thus for l/N<=1-epsilon the right side is bounded by the binomial mass at a-1 of Bin(l,a/N), whose mean is <=(1-epsilon)a. For a>=2/epsilon, a-1>=(1-epsilon/2)a, and the elementary exponential Markov bound on the binomial moment-generating function gives Pr(A_r=a)<=exp(-c_epsilon a) with c_epsilon>0 independent of n. For example choose any sufficiently small positive theta so theta(1-epsilon/2)>(1-epsilon)(exp(theta)-1). Adjust a constant for small a. This proves uniform exponential tails, useful for the limiting moments below.

A separate early-label asymptotic follows directly from (3). Keep the marked labels r_1<...<r_k and positive thresholds t_j fixed as n increases. Let T=sum t_j and

    L = product_j [binom(r_j-1-sum_(u<j)(t_u+1),t_j) C_(t_j)].

If any prefix requirement fails, the coefficient is identically zero. Otherwise L>0 and

    c_n(M,t) ~ (k+T+1) L (n+1)^(n-k-T-1).                     (5)

Indeed for fixed exact d vector, the number of admissible choices of sets is the analogous product of binomials, and each h_v differs from zero only at finitely many labels. Put D=sum d_j. Then product_v(N-h_v)~N^(n-k-D), while the factor 1-sum 1/(N-h_v)~(k+D+1)/N. The smallest possible D is T, achieved exactly by d=t, and all other (finitely many) size vectors are smaller by at least one power of N. This proves (5) with exact leading constant.

## 5. Joint Borel mixture for macroscopic marked labels

Fix k and take distinct marked labels r_j=r_j(n), with r_j/n -> alpha_j in [0,1]; labels may have the same limiting ratio. In the uniform rooted-forest ensemble above, let A_j denote their low-label core sizes. Define for a>=1

    p_alpha(a)=exp(-alpha*a) (alpha*a)^(a-1)/a!,
    p_0(1)=1, p_0(a)=0 for a>1.

This is the Borel law, the total progeny of a Poisson(alpha) Galton–Watson process. For 0<=alpha<=1 it has total mass 1. One may prove this directly from the progeny probability generating function B(z)=z exp(alpha(B(z)-1)), Lagrange inversion, and extinction probability 1 (the only fixed point of exp(alpha(s-1)) in [0,1] is 1). For alpha<1 its mean is 1/(1-alpha), and variance alpha/(1-alpha)^3 by differentiating the generating function. Its size-biased version has masses (1-alpha)a p_alpha(a).

For any subset J of the k marked roots, any fixed positive sizes a_j for j in J, the exact limiting joint point probability is

    lim Pr(A_j=a_j for j in J)
      = [k+1-|J| + sum_(j in J)(1-alpha_j)a_j]/(k+1)
        * product_(j in J) p_(alpha_j)(a_j).                  (6)

Here the factor for alpha=1 in the sum is zero. To prove (6), set d_j=a_j-1 and D=sum d_j. The number of disjoint admissible core-set assignments is exactly product over constrained roots in increasing label order of binom(l_j-sum earlier d_i,d_j), where l_j is the number of nonroots below r_j. All choices of earlier cores are from below r_j. After division by N^D this converges to product alpha_j^d_j/d_j!, including alpha=0 and d=0. If alpha=0 and d>0, the factor is zero; infeasible choices are zero as well.

For any feasible assignment, let m=n-k-D. In (3), each h_v is bounded independently of n and sum_(v in U) h_v / N -> sum_(j in J) alpha_j a_j, uniformly over assignments, since omitting the fixed number of roots and core labels changes the sum by O(1). Uniform expansion of log(1-h_v/N) gives

    product_(v in U) (N-h_v) / N^m -> exp(-sum alpha_j a_j).
    N (1 - sum_(v in U) 1/(N-h_v))
        -> k+1+D - sum alpha_j a_j
         = k+1-|J| + sum (1-alpha_j)a_j.

Multiply by the internal tree counts, the core-set assignment count, and normalize by (k+1)N^(n-k-1). The identity C_d alpha^d exp(-alpha(d+1))/d! = p_alpha(d+1) gives (6). The convergence is uniform across the finite-size assignments used in this argument; when their normalized count tends to zero the bounded normalized determinant implies the claimed zero limit.

Thus the entire limit law on positive integers augmented by infinity has a particularly simple mixture: choose an index uniformly from {0,1,...,k}. Conditional on 0, all coordinates are independent Borel(alpha_j). Conditional on j>0, replace only coordinate j by the size-biased Borel(alpha_j) if alpha_j<1, or by infinity if alpha_j=1; other coordinates retain independent ordinary laws. Formula (6) is exactly every finite-dimensional finite-point marginal of this mixture. Consequently all simultaneous fixed-threshold success probabilities converge to those of this mixture, including endpoint alpha=1. This follows by finite inclusion-exclusion of the events A_j<t_j+1, using (6) on each subset. If all alpha_j<1, the mixture is normalized on finite vectors, hence pointwise convergence implies total variation convergence (finite-box approximation). The uniform exponential tail from (4) also gives convergence of every joint polynomial moment, by a union bound and exponential tail truncation.

For example with all alpha_j<1 let mu_j=1/(1-alpha_j) and delta_j=alpha_j/(1-alpha_j)^2. The size-biased mean is 1/(1-alpha_j)^2=mu_j+delta_j, so

    lim E[A_j]=mu_j+delta_j/(k+1),
    lim Cov(A_i,A_j)=-delta_i delta_j/(k+1)^2  (i != j).

The latter follows by conditioning on the one special mixture index; conditional covariance is zero, and the indicators of distinct special indices have covariance -1/(k+1)^2. This is a strict negative limiting covariance when both ratios are positive. More generally the same formula holds for bounded increasing single-coordinate observables with delta replaced by the difference of the size-biased and ordinary means. No finite-n universal negative association is asserted.

Combining (1) with this mixture gives explicit leading asymptotic proportions for arbitrary fixed marked thresholds at macroscopic labels. For alpha=1 the infinite component contributes tail probability one, as required by the finite marginal argument. This is different from the fixed-word minimal support or aggregate minimal-pair distributions.

## 6. Exact reproduction and scope

[Python diagnostic](../sims/check_root_cores6.py) exact local PASS: 873 legal-strategy literal counts, 987 exact mixed differences (including nonzero unmarked allowances), 126 rooted-set censuses, 5,912 exact core vectors, 489 binary cases and 641 one-core cases. Literal parent-function enumeration and independent literal parking bitmask enumeration are compared with the pool DP, core contraction, slot sweep and binary inclusion-exclusion. Three exact larger-n probabilities illustrate convergence to (6), not a proof of it.

[Lean](../sims/NaplesCore6.lean), Lean 4.36.0-rc2 local PASS of seven audited declarations, only propext and Quot.sound. It kernel-checks the product-minus-omission pair recurrence and the exact binary and optional-root signed expansion/dynamic recurrence for arbitrary event lists and integer parameters. The forest bijection, cycle cancellation, core contraction, probability formula and asymptotic argument are analytic, not end-to-end Lean checked.

All claims in this file are new author-level companion results. No promotion or original-problem count change. An independent reviewer should focus on the descending deletion and exact low-core correspondence, the weighted cycle inclusion-exclusion, the optional-root diagonal cancellation, and the uniform expansion proving (6); a separate priority assessment should compare existing labelled forest/core percolation literature and binary individualized Naples enumeration. Future substantive directions include direct preference-to-forest bijections (without arbitrary circular count bijections), faster all-threshold coefficients, and exact finite negative dependence or a counterexample.
