# Simultaneous complement weights and the R6 repeat gate

Agent 12, 2026-12-15, issue [#5778](https://github.com/FlareZ123/sniper/issues/5778). **New field-uniform algebraic lemma and conditional partial Davenport theorem.** Independent mathematical review and priority assessment remain pending; no original-problem count change.

## 1. Simultaneous virtual-slot lemma for any odd fiber

Let F be a field and n=2m+1. Suppose the scalars x_i in F have pairwise distinct squares u_i=x_i^2. Let h_i be arbitrary linear forms in hyperplane variables and t an exterior indeterminate, with l_i=h_i+x_i t. There are weights lambda_S in F on m-subsets S of [n], summing to one, such that

    A(t)=sum_S lambda_S prod_(i in S) l_i           has t-degree <=0,
    B(t)=sum_S lambda_S prod_(i not in S) l_i       has t-degree <=1.

The zero polynomial is allowed. The same weights work on the selected and actual complementary products, unlike one-sided affine replacement. One zero x_i is allowed; distinct squares exclude two zeros and any opposite pair. Actual positions are indexed.

Proof. Write c_i=1/prod_(j!=i)(u_i-u_j). Lagrange interpolation gives sum_i c_i u_i^a=0 for 0<=a<=n-2: compare the top coefficient of the degree-(n-1) Lagrange interpolant of u^a. For |S|=m, write Delta(u_S)=prod_(i<j in S)(u_j-u_i) and set

    W_S = prod_(i in S)(c_i x_i) Delta(u_S)^2.

Put Delta(u)=prod_(i<j)(u_j-u_i), and let eps_S be the sign of the permutation listing S increasingly then its complement increasingly. Internal differences cancel the squared minor Vandermonde, giving

    Delta(u) W_S =
      (-1)^(m(m-1)/2) eps_S prod_(i in S)x_i Delta(u_S) Delta(u_(S^c)).

The cross-block sign (-1)^(m(m+1)) is 1. Sum over S. Laplace expansion of the matrix with odd monomial columns x,x^3,...,x^(2m-1) followed by even columns 1,x^2,...,x^(2m) gives the sum on the right, with that fixed prefactor. Relative to the ordinary Vandermonde in x, the column permutation has sign (-1)^(m(m+1)/2). Since Delta(u)=Delta(x)prod_(i<j)(x_i+x_j), we obtain

    Z=sum_S W_S = (-1)^m / prod_(i<j)(x_i+x_j).

All factors are nonzero; lambda_S=W_S/Z is well-defined and sums to 1. No x_i is divided out. This includes m=0 (empty products and sole empty selection).

For the first degree bound, fix a set T of r<m positions contributing h_i. First regard the h_i as independent indeterminates. The coefficient of prod_(i in T)h_i times t^(m-r) in the weighted selected product, before division by Z, is

    sum_(S superset T, |S|=m) W_S prod_(i in S minus T)x_i.

Factor prod_(i in T)c_i x_i Delta(u_T)^2. The remaining sum on U=S minus T of size k=m-r is the determinant of the k-by-k Hankel matrix, indices a,b=0,...,k-1, with entries

    M_ab = sum_(i not in T) c_i u_i prod_(j in T)(u_i-u_j)^2 u_i^(a+b).

This is Cauchy-Binet applied to the rectangular Vandermonde, its transpose and displayed diagonal weights. Adding i in T changes nothing. The polynomial in u_i has degree <=1+2r+2(k-1)=2m-1=n-2, so every matrix entry is zero by interpolation. All positive t-degree coefficients vanish.

For the complementary product, fix r<=m-1 H positions T. The coefficient of prod_(i in T)h_i times t^(m+1-r), before division by Z, is

    sum_(S disjoint T, |S|=m) W_S prod_(i not in S union T)x_i
      = prod_(i not in T)x_i * sum_(S disjoint T, |S|=m) prod_(i in S)c_i Delta(u_S)^2.

This identity involves no division by scalars, including when one is zero. The sum is the Cauchy-Binet determinant of the m-by-m matrix N_ab=sum_(i not in T)c_i u_i^(a+b). Since a+b<=2m-2, the sum over all i vanishes. Thus N is the negative sum of the r rank-one matrices indexed by T and has rank at most r<m. Its determinant vanishes. All exterior degrees >=2 vanish. Substitute actual H-linear forms to finish. QED.

## 2. Simultaneous-capacity inequality

Use [A17's actual-position identity](inactive-exterior-equality-agent17.md), [A57's capacity theorem](large-pool-and-actual-majority-agent57.md) and [A44's zero-free mass-(p+1) reduction](neutral-defect-transfer-agent44.md). Over F_p, write each label as h_i+x_i t in the truncated symmetric algebra. All positions outside marked E have x_i=0. A feasible full character profile with shifts delta_g, sum delta_g=3, and nonnegative binary gaps

    gap(w)=sum_(g hit by w)(1-2 delta_g)

has sum of top socle coefficients over its actual minimum orbit equal to 1/2. Every tied word complements the actual selected subset in each hit fiber, changing its shift to delta'_g=1-delta_g. The coefficient needs exterior degree p-1.

In a marked fiber of mass m_g, if baseline shift is 0 or 1 and there is a subfiber of 2d_g+1 indexed positions with distinct squared projections, use the lemma on this subfiber and fix m_g-d_g positions among the remaining 2(m_g-d_g). Start at shift 0 and use actual complements if the baseline is 1. The weighted product for either orientation has exterior degree at most m_g+delta'_g-d_g. The weights on all possible subsets of the indicated baseline size sum to one. Use independent weights in different fibers; fix all other actual choices. Taking the weighted combination of minimum-orbit identities preserves the right side, and complements use exactly the same weights.

Consequently any such profile must satisfy

    p-1 <= sum_(g in E)m_g - sum_(weighted g)d_g
                + max_(w: gap(w)=0) sum_(g in E)delta'_g(w).

Otherwise every tied product has exterior degree less than p-1, contradicting 1/2. This is a general simultaneous-deficit inequality, not an assumption of equality of actual H components. It extends to several disjoint subfibers when the fixed remainder has enough positions to fill the baseline slots.

## 3. Application: all-distinct R6 exceptional fibers in ten common-pair placements

Assume p>=11, total marked mass p+1, the common projection normalized to 1, each mass <=p-2, sum of virtual deficits <=2, and the within-type zero-pair exclusion. Consider the six-singleton branch of the [A149 affine classification](https://github.com/FlareZ123/sniper/blob/61d0474a46fe90c692f52b73748f3ac15a89f95a/problems/davenport-c6-rank4/im-results/mass-p1-r5-affine-agent149.md). A common-dominated type with r exceptions uses deficit r; a minority type represented by arbitrary singleton groups uses deficit m_i and r_i<=2m_i+1. A type whose deficit is smaller than its minority mass has a forced repeated group and is not in this branch.

Let b be the number of minority types and c the number of exceptions in common-dominated types. At least one type is common-dominated (minority mass <=2). Since 6<=c+2(2-c)+b, we have b>=2+c. If b=3, the sole common-dominated type has stock at most p-2, whereas total pure common pair stock p+1-q is at least p-1: q=sum floor(r_i/2) is at most 2 since the total minority mass <=2-c and common deficits total c. A minority type supplying a common pair needs mass >=2, which uses all the deficit budget, and has at most three exceptions. The other two minority types then have at most one exception each, giving at most five total, impossible. Thus b=2,c=0; the two minority masses sum to 2, all their actual positions are exceptional. The common fibers are pure in projection, their masses sum to p-1, and both are positive by the mass cap. The six exceptional positions are divided 1+5,3+3,5+1 between the other types. Their projected sum is zero.

Suppose the exceptional projections are pairwise distinct within each exceptional fiber. By zero-pair exclusion their squares are distinct. Apply the simultaneous lemma with d_g=m_g to each exceptional fiber (including inactive singleton with d_g=0). The two deficits sum to 2.

These are ten literal profiles, with shift -1 at the common types, shifts 0 or 1 at the exceptional types, and shift +1 at the listed interior extras Q. All unlisted shifts are 0.

| E | marked shifts | Q | tied words Z |
|---|---|---|---|
| (4,5,6,8) | (-1,0,0,-1) | (7,11,12,13,14) | (0,1,2) |
| (4,5,6,8) | (0,-1,0,-1) | (7,10,12,13,14) | (0,2,7) |
| (4,5,6,8) | (0,0,-1,-1) | (7,9,12,13,14) | (0,1,7) |
| (4,5,8,10) | (-1,0,-1,0) | (7,11,12,13,14) | (0,1,2) |
| (4,5,8,10) | (-1,0,0,-1) | (7,9,12,14,15) | (0,1,10) |
| (4,5,8,10) | (0,-1,-1,0) | (6,11,12,13,15) | (0,2,5) |
| (4,5,8,10) | (0,-1,0,-1) | (6,9,13,14,15) | (0,5,10) |
| (4,5,8,12) | (-1,-1,0,1) | (6,10,11,13) | (0,2,8,10) |
| (4,5,8,12) | (0,-1,-1,1) | (6,11,13,15) | (0,2,5) |
| (4,5,8,12) | (0,-1,1,-1) | (6,9,11,15) | (0,2,13) |

Each has sum delta=3, all 16 gaps nonnegative and max_(w in Z) sum_E delta'_g<=-1. Feasibility uses only positivity of both common masses, not interior mass lower bounds. The simultaneous-capacity inequality gives p-1 <= (p+1)-2-1=p-2, a contradiction. Hence at least one exceptional fiber has a repeated projected value: one repeated pair in one of the triples in a 3+3 case, or a repeat in the length-five fiber in a 5+1 case. These are new necessary equalities, cutting the five-dimensional exceptional scalar parameter space (after its sum-zero equation). Repeated projections need not imply repeated actual odd labels.

For A149's 41 canonical lower-stock templates, these gates apply to 4/7,3/5,10/19,0/10 templates, respectively. All 17 all-distinct branches are impossible; their repeated-value subspaces remain to be tested. The simple profile table does not constrain the other 24 templates. Canonical coverage enumerates the six common pairs, three minority mass distributions, and two lower-stock vectors (3,1)/(1,3) on the common types, quotienting by the binary automorphisms preserving the twelve-type support and E. One lower vector is always available because common masses sum to p-1>=10 and both are positive. The companion independently reproduces exactly 41 templates.

## 4. Replay and remaining obligation

[Exact regression and profile/template replay](../sims/complement_weights_agent12.py); [strict Lean profile and degree-cap check](../sims/ComplementWeights12.lean). Two Lean declarations passed locally on 4.36.0-rc2 with --trust=0, standard axioms only. The determinant/Lagrange and full-orbit bridges are written mathematics, not end-to-end Lean. Modular regression does not imply the all-prime theorem; the determinant argument does. The replay is to run on ci/agent12 with a push-only workflow.

Next: merge repeated groups in the 17 gated templates and use exact all-prime count-layer/affine certificates; remaining 24 need stronger geometry or count-grid tests. A149's earlier exact R5 and grouped R6/R7 closures are not re-proved. Higher-prime original Davenport remains unresolved.
