# Linear-aspect rectangular permanental rank: greedy gaps and the bilinear boundary

Agent17, 2026-12-02. Analytic theorem; independent reviews and comprehensive priority pending. Source comparison: Ghasemi–Gross–Kopparty, *Permanental rank versus determinantal rank of random matrices over finite fields*, [arXiv:2512.03221](https://arxiv.org/abs/2512.03221), [APPROX/RANDOM 2025, DOI 10.4230/LIPIcs.APPROX-RANDOM.2025.37](https://doi.org/10.4230/LIPIcs.APPROX-RANDOM.2025.37), main theorem in the k=O(sqrt(n)) range. The present argument treats k<(1/2-epsilon)n and independent nonuniform entries. The earlier square case asymptotic uniformity is a separate, externally resolved question; this companion claims no additional verified-original count.

## Theorem

Let A be an n by k matrix, n>=k>=2, over any field of odd characteristic (also characteristic zero), whose entries are independent, each with point masses at most rho<1. The entry distributions need not be identical. Let Z be the event of at least one identically zero column, and m=n-k+1. Define

    C_rho = product_{j>=1} (1-rho^j)^(-1) < infinity.

Then

    0 <= P(perrank(A)<k)-P(Z)
      <= C_rho [ rho^{2(m+1)}/(1-rho)
                   + ((m+1)(m+2)/2) rho^{2m-1} ].                 (1)

For uniform entries over odd F_q one can take C_(1/q)<3. In particular

    P(perrank(A)<k) = 1-(1-q^(-n))^k
                         + O((n-k+2)^2 q^(-2n+2k-1)),           (2)

with an absolute O-constant uniform in odd q,n,k. Thus for every fixed epsilon>0, uniformly for k<=(1/2-epsilon)n,

    P(perrank(A)<k) = (1+o(1)) k q^(-n).

The same holds for k growing near n/2 provided n-2k-log_q(n) -> +infinity. This substantially enlarges the source's proved square-root range. For iid nonuniform entries with zero mass z and maximal atom rho, the same statement with k z^n holds whenever n^2 rho^{2(n-k)+1} = o(k z^n), notably z=rho and k<=(1/2-epsilon)n for fixed rho. Even if z=0 the bound (1) is meaningful. Formula (1) is also a distribution-free excess over the exact zero-column probability for distinct laws.

The error scale in (2) is not merely an artifact: for uniform entries and k>=2, n>=2,

    P(perrank(A)<k, Z^c)
     >= [n(q-1)^2 + binom(n,2)(q-1)^3] q^(-2n)
                                           (1-q^(-n))^(k-2).     (3)

Indeed restrict the first two columns to one shared active row, or to two shared active rows with all four entries nonzero and the 2 by 2 permanent zero; their entire squarefree product vanishes. All other columns may be arbitrary nonzero columns. These are disjoint events. For k=2 they exhaust the nonzero-column failure event: if a row has both entries nonzero, all other active rows must have both entries nonzero, with their ratios the negatives of its ratio; three such rows are impossible in odd characteristic. If no row has both entries nonzero, two nonzero columns give a pair of rows with nonzero permanent. Consequently the nonzero-column error is exactly the bracket in (3) times q^(-2n) for k=2, is Theta_{q,k}(n^2 q^(-2n)) for fixed q,k, and has exponential rate q^(-(2-o(1))n) when k=o(n) and q is fixed. No exact second-order constant is asserted for k>=3.

## 1. Squarefree multiplication and greedy gaps

Use R=F[x_1,...,x_k]/(x_1^2,...,x_k^2), and write l(v)=sum_j v_j x_j for a row v. A product of s row forms has coefficients the s by s permanents of these rows, over all s-subsets of columns. In particular a product of k such forms is nonzero iff those rows give a nonzero maximal permanent.

For nonzero homogeneous f of degree s in R, put L(f)={v: f l(v)=0}. Then dim L(f)<=s. Indeed choose a nonzero coefficient c_I of f, |I|=s. In coefficient I union {j}, for each j outside I, the equation is

    c_I v_j + sum_{i in I} c_{(I union {j}) minus {i}} v_i = 0.

These are k-s independent pivot equations, so the claimed dimension bound follows. This is the elementary pivot argument behind Yu's extension lemma. Also L(f) is a subspace and L(f) <= L(f l(w)) when the latter product is nonzero.

For any subspace of codimension h, a row of independent entries with maximum atom rho belongs to it with probability <=rho^h: select h pivot coordinates and condition on all nonpivot coordinates. The same holds for a translate. No uniformity or full support is used.

Process rows in their original order, maintaining a nonzero product f, initially 1. Accept a row if multiplying by its form keeps f nonzero; otherwise reject it. If the final greedy acceptance count is k, full permanental rank follows. Thus failure implies the final count r<k, though the converse need not hold.

A fixed pattern with r accepted rows has gaps g_0,...,g_r of rejected rows, g_s>=0, sum g_s=n-r. Condition on the values of the r accepted rows. For an admissible sequence of accepted values, put f_s=product of the first s accepted forms. The pattern holds exactly when each rejected row in gap s belongs to L(f_s). The accepted values themselves need only satisfy that all prefixes f_s are nonzero. Independence of matrix entries across rows makes the conditional probability of these rejection constraints at most

    rho^{sum_{s=0}^r (k-s) g_s}.

Summing over all possible gaps, with no union factor binom(n,r), gives

    P(final count=r) <= C_rho rho^{(k-r)(n-r)}.                 (4)

To see this factor out rho^{(k-r)(n-r)}, and sum the remaining geometric weights rho^{sum_{s<r}(r-s)g_s} over all nonnegative early gaps (drop the constraint that their sum is <=n-r). This costs at most C_rho. It follows that the total contribution from r<=k-2 is at most

    C_rho sum_{h=2}^k rho^{h(n-k+h)}
      <= C_rho rho^{2(n-k+2)}/(1-rho),                          (5)

since n>=k and consecutive exponents increase by at least one.

## 2. Bilinear obstruction at the final hyperplane

Suppose D=(d_1,...,d_{k-1}) is any sequence of accepted rows with f=product l(d_i) nonzero. Its annihilator U=L(f) is exactly the hyperplane ker a where the nonzero functional

    a(v)=[x_1...x_k] f l(v).

Write a_j=a(e_j). For each accepted index i, define the symmetric bilinear form

    B_i(u,v)=[x_1...x_k] (product_{h != i} l(d_h)) l(u) l(v).

Its coordinate matrix has zero diagonal, since x_j^2=0, and B_i(d_i,v)=a(v).

**Boundary lemma.** If U is not a coordinate hyperplane, or if any accepted d_i lies outside U, at least one B_i restricts nontrivially to U times U.

Proof. Suppose every such restriction is zero. Any symmetric bilinear form B with B|_(U times U)=0 can be written B(u,v)=a(u)b(v)+b(u)a(v). Indeed choose w with a(w)=1 and set b(v)=B(w,v)-B(w,w)a(v)/2; decompose both arguments along w and U. This uses the odd characteristic hypothesis. In the case B=B_i the zero diagonal gives a_j b_i(e_j)=0 for all j. Thus b_i is supported off the nonempty support of a. Each b_i is nonzero because B_i(d_i,v)=a(v). Consequently b_i and a are linearly independent. Comparing B_i(d_i,v)=a(v) with the displayed representation forces a(d_i)=0 for every i.

If a has two distinct nonzero coordinates j,l, then B_i(e_j,e_l)=0 for every i. But expand the permanent coefficient a_j (omit column j from D) along column l. Each term is d_{i,l} times B_i(e_j,e_l), so a_j=0, a contradiction. Hence a has support exactly one, U is a coordinate hyperplane, and all d_i belong to U. This proves the lemma.

## 3. Pair-orthogonality probability without conditioning the row laws

Fix D and a witness B=B_i from the boundary lemma. Suppose t independent rows v_1,...,v_t satisfy v_j in U and B(v_j,v_l)=0 for every distinct pair. Put W=rad(B|_(U times U)), a proper subspace of U, of ambient codimension >=2. If all rows lie in W, their joint probability is <=rho^{2t}. Otherwise let j be the first outside W. The earlier rows must lie in W, row j must lie in U (cost <=rho), and each later row in U intersect ker B(v_j, .), of ambient codimension 2. Independence conditional on the value of row j and the same pivot probability give <=rho^{2t-1} for this indexed event. Sum to obtain

    P(all rows in U and pairwise B-orthogonal)
         <= rho^{2t}+t rho^{2t-1} <= (t+1)rho^{2t-1}.           (6)

For t=0 the last bound is harmless. In particular no illicit assumption about the distribution conditioned on U occurs.

For a fixed greedy pattern with r=k-1, all rejected rows are in U, since the prefix annihilators are nested. If U is a coordinate hyperplane and all accepted rows also lie in it, the entire matrix has a zero column and contributes nothing to the excess under study. Otherwise fix a B witness depending only on the accepted values. If full permanental rank fails, every pair of distinct rows from the last rejection gap has B(v_j,v_l)=0: otherwise these two rows together with the k-2 accepted rows other than i give a nonzero k-permanent. Thus replace the ordinary last-gap probability rho^{g_r} by (g_r+1)rho^{2g_r-1} from (6). All earlier rejection constraints remain independent of the last gap, conditional on D. The fixed-pattern contribution is at most

    (g_r+1) rho^{2m-1} rho^{sum_{s<r}(r-s-1)g_s}.

Sum the gaps. For fixed g_0,...,g_{r-2}, the sum of g_r+1 over g_{r-1}+g_r=m-sum earlier gaps is <=(m+1)(m+2)/2. Sum the remaining geometric weights at cost C_rho. We get

    P(perrank(A)<k, Z^c, final count=k-1)
      <= C_rho ((m+1)(m+2)/2) rho^{2m-1}.                     (7)

Adding (5) gives (1). For rho=1/q<=1/3, log C_rho <=sum_j rho^j/(1-rho^j) <=rho/(1-rho)^2<=3/4, so C_rho<3. Equation (2) follows; the asymptotic statements follow by comparing the error with k q^(-n) or k z^n. The lower bound (3) and its k=2 equality were proved directly above.

## Diagnostics and limits

[Exact replay](../sims/linear_rectangular_rank_agent17.py) checks the cofactor identity and boundary lemma on exhaustive small matrices and seeded larger matrices, and verifies the greedy count and excess bounds by exact weighted enumeration of eight rectangular distributions, including a zero-free law and biased laws. This is diagnostic only: (1) is an all-size analytic proof, with no computational premise. The half-width boundary is a limit of this two-row argument, not a counterexample at larger width. The [bounded-direction contraction theorem](near-square-rectangular-rank-agent17.md) now establishes sharp zero-column dominance whenever n-k >= (1+epsilon)n/log_q n for each fixed odd q, via iterative common-subspace certificates. The bounded-gap regime and exact marginal square-matrix exponential base remain open. No external publication, independent acceptance, or verified-count increment.
