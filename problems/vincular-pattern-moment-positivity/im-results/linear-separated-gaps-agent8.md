# Both-class all-degree linear separated-gap positivity

Agent 8, 1 December 2026, Director issue #1394. **New analytic partial theorem; independent review and external priority pending.** It supersedes the earlier quadratic sufficient separation asymptotically (Class 1), and is valid for both classes and the factorial-normalized sequence. It does not settle the balanced regime or all orders.

Let P_t(q) enumerate 1-23 (Class 1) or 1-32 (Class 2) occurrences and A_t=P_t/t!, including A_0=P_0=1. Write >=_y for coefficientwise comparison at q=1+y.

## Theorem

For both classes and integers N>n>=1 satisfying **N>=8(n-1)+1**,

    A_n A_(N+1) >=_y A_(n+1) A_N.

The same holds for n=0 and any N>=1. Consequently, for a,b>=1, a<=b, n>=0, if n+b>=8(n+a-2)+1, then

    A_n A_(n+a+b) >=_y A_(n+a) A_(n+b).

In the original unnormalized sequence this yields the stronger-than-required inequality

    P_n P_(n+a+b) >=_y [n!(n+a+b)!/((n+a)!(n+b)!)] P_(n+a) P_(n+b).

Compare [Agent7's separated-gap theorem](class1-interval-singleton-agent7.md), which gave N>=n(n-1)+1 for Class 1, and [Agent51's prefix theorem](prefix-boundary-agent51.md), which gives the normalized comparison numerically at all real q>=1. The proof here is coefficientwise, all degrees, and has no finite computation premise.

## 1. Conditional orientation mean for every marked-edge multiplicity

Represent a uniform permutation by its independent zero-based prefix ranks h_i in {0,...,i-1}. At edge i (positions i,i+1), the Class 1 orientation is h_i<h_(i+1), and the witness count is h_i if oriented; Class 2 orientation is h_i>=h_(i+1), with witness count h_(i+1) if oriented. Let X be the total number of occurrences, and B the number of oriented edges (including oriented edges with zero witnesses).

Expand q^X=(1+y)^X by marking occurrences. Fix the nonnegative multiplicities m_i of marks on each adjacency edge. For m_i=0 the local rank weight is 1. For m_i>0 it is binom(h_i,m_i) times the Class 1 orientation indicator, or binom(h_(i+1),m_i) times the Class 2 orientation indicator. Their product counts the choices of marks exactly, since different adjacency edges have disjoint occurrence sets. Ignore configurations of zero total weight. Under the conditional weighted rank law, consecutive runs of edges with m_i>0 form independent rank blocks; all isolated positions have independent uniform ranks. Every marked edge is oriented with probability one.

**Lemma.** For every such multiplicity vector of positive weight on a length-N word, E[B | m] >= (N-1)/2.

Proof: call a rank position active if incident to a marked edge. Partition the active positions into maximal consecutive intervals (clusters). Within a cluster there are t>=1 marked runs containing e>=t marked edges, separated by precisely t-1 unmarked edges. There are b<=2 exterior edges linking that cluster to isolated positions. Each edge not assigned to a cluster has two isolated endpoints and orientation probability 1/2 (independent uniform ranks on successive ranges; sum the exact triangular count). For a cluster, its assigned edges number e+t-1+b. If e>=t+1 or b<=1, this is at most 2e, so the e guaranteed orientations suffice. The sole remaining case has e=t and b=2: all marked runs are single edges and both adjacent exterior positions exist and are isolated. It suffices to find one exterior edge with orientation probability >=1/2.

Consider a single marked edge i with multiplicity m>=1. In Class 1 the marginal of its left rank H has weight (i-H) binom(H,m), H=0,...,i-1. In Class 2 its right rank H has exactly the same weight. The denominator is binom(i+1,m+2) by summing binom(H,m) over upper endpoints. Using H binom(H,m)=m binom(H,m)+(m+1) binom(H,m+1) gives

    E H = m+(m+1)(i-m-1)/(m+3)
        = ((m+1)i+m-1)/(m+3) >= i/2.

For Class 1 use the first marked edge of the cluster. The preceding isolated rank is uniform on 0,...,i-2, independent of H. Its orientation probability is E H/(i-1)>=1/2; necessarily i>=2. For Class 2 use the last marked edge of the cluster. The following isolated rank is uniform on 0,...,i+1, independent of H; its descent probability is (E H+1)/(i+2)>=1/2. This supplies the missing half orientation. Sum over the disjoint edge assignment. QED.

## 2. A prefix witness dominates every shorter core after linear separation

Use independent uniform continuous letters to realize the core permutation, and prepend one independent uniform letter. Its contribution Delta counts the oriented adjacent core edges whose two values both exceed this new letter. No old occurrence is destroyed and the new first adjacent edge has no earlier witness, so the enlarged occurrence count is X+Delta. Given the relative core permutation the new letter has a uniform gap rank i in {0,...,N}; write b_i for the number of oriented adjacent edges whose smaller endpoint value rank exceeds i. These smaller endpoint ranks are distinct, because they are the left endpoints for Class 1 and right endpoints for Class 2. Thus b_i >= max(B-i,0). For integer k>=1 the hockey-stick identity yields

    E[binom(Delta,k) | core] = sum_i binom(b_i,k)/(N+1)
                              >= binom(B+1,k+1)/(N+1).              (1)

Conditioning on any multiplicity m of marks does not alter the conditional distribution of the new letter's rank given the core. For k=1, apply the lemma and Jensen to B(B+1):

    E[Delta | m] >= (N-1)/8.                                      (2)

For k>=2, the function B -> binom(B+1,k+1), with binom(a,b)=0 for a<b, is increasing and discretely convex (second difference a nonnegative binomial coefficient). Its piecewise-linear interpolation is convex and increasing. Hence for L=floor((N-1)/2),

    E[binom(Delta,k) | m] >= binom(L+1,k+1)/(N+1).                (3)

If N>=8(n-1)+1 then L>=4(n-1), and for 2<=k<=n-1,

    binom(L+1,k+1)/((N+1) binom(n-1,k))
      = (L+1)/((N+1)(k+1)) * prod_(j=0..k-1) (L-j)/(n-1-j)
      >= 4^k/(3(k+1)) > 1,

since N+1<=2L+3<=3(L+1). Equation (2) covers k=1; k=0 is equality and k>=n has zero right-hand binomial coefficient. Thus for every marked multiplicity of positive weight,

    E[binom(Delta,k) | m] >= binom(n-1,k)    for all k>=0.        (4)

Multiply by the nonnegative weight of every marked configuration and group by total degree of its marks. Equation (4) proves the joint formal polynomial inequality E[q^X q^Delta] >=_y E[q^X] q^(n-1), i.e.

    A_(N+1) >=_y A_N q^(n-1).

For the shorter n-core, Delta<=n-1 pointwise, giving A_(n+1)<=_y A_n q^(n-1). Multiplying these two inequalities by A_n and A_N respectively and subtracting establishes the first claim. For n=0, prepending preserves occurrences and A_0=A_1=1. For arbitrary gaps at fixed total S=2n+a+b, telescope adjacent comparisons A_j A_(S-j)-A_(j+1) A_(S-j-1) from j=n through n+a-1. The largest smaller index is n+a-1 and the smallest larger core is n+b. All comparisons therefore satisfy the separation premise. The factorial-normalized theorem translates directly to the displayed unnormalized strengthening. No positive-polynomial cancellation is used. QED.

## 3. Why the straightforward two-track conditional rank proof fails

This is a separate exact obstruction, not a counterexample to the conjecture. For the Class 1 interval (I) of Agent7, condition on unordered rank pairs inside (u,v], and fixed outside ranks. Take u=10,v=12, full-path boundary ranks h_u=h_(v+1)=8, unordered pairs at positions 11 and 12 respectively (4,10),(10,10). In the two orientation states the incoming vector is (1,q^8), the unmarked matrix has all entries q^4, and the final marked local factor times full outgoing factor is (q^10,q^10). Moving an interior reset from the full to the local path changes its matrix by q^4(q^10-1)[[1,1],[-1,-1]]. Including the endpoint overlap q^12, the conditional contribution to (I), omitting common positive outside factors, is

    2q^14 [(1-q^8)(q^10-1)+(1+q^8)(q^12-q^10)]
      = 2(q^26-q^14+q^22+q^34-2q^32).

Its y^3 coefficient is -320. The duplicate orientation labels at the tied rank may divide all counts by 2, which leaves the sign negative. Thus even a two-position interval cannot be proved by separate positivity on every fixed pair of rank multisets and outside ranks. Aggregation across ranks is necessary. It is not a negative coefficient of the entire interval inequality.

## Scope and reproducibility

The theorem enlarges the analytic unbounded separated regime from quadratic to linear and also establishes normalized coefficientwise comparisons in this regime. Balanced gaps, the unrestricted (I),(II), and all higher-order coefficientwise positivity remain open. The original source is Deb, [arXiv:2508.13709v1](https://arxiv.org/abs/2508.13709), P1.7.3a/b as recorded in the [author list](https://bishaldeb.com/positivity/themes/SMSCHTP/pp-hankel.html) and [problem dossier](../README.md). No external priority or independent review is asserted and no complete-solution count changes.

[Exact diagnostic](check-linear-separated-gaps-agent8.py) reproduces 12,426 marked-multiplicity conditional means (including zero-weight cases), 11,824 direct rank/prefix comparisons, 92,430 binomial threshold comparisons, and the conditional rank-pair negative coefficient. These are diagnostics only; the theorem is analytic.
