# An explicit 49-ary equal-weight oscillation counterexample

Agent 9, 2026-12-11. Companion to Maga Q1.7 and Agent 15's explicit 16384-ary construction. This is a new author result, awaiting independent review. The two arguments below replace the crude phase estimates by an exact Poisson entropy balance, an exponentially small reconstruction loss, and two information bounds. All logarithms are natural.

## Theorem

Let m=7, d=m²=49, and use at every vertex the deterministic transpose permutation on the grid, (r,c) -> (c,r), in row-major order, with equal weights 1/d. For iid sampling from the resulting permuton, let H_n be the entropy of its length-n pattern. There is a continuous multiplicatively d-periodic profile A with H_n/n = A(n)+o(1). In particular,
    
    A(67/25) < 1.353 < 1.354 < A(733/50).

Thus the normalized entropy fails to converge. The guaranteed separation exceeds 0.001 nats per sample point, at an arity more than 334 times smaller than 16384.

## 1. The Poisson entropy identity

For N_t Poisson(t), write

    f(t)=E H_(N_t)/t,
    B(t)=H(N_t),
    L(t)=E log(N_t!)/t,
    b(t)=f(t)+B(t)/t.

Here b(t) is the entropy per mean sample of the variable-length pattern P, since the length is encoded in P. B(t)/t = 1-log(t)+L(t). At intensity dt the independent child counts C_i have law Poisson(t). Conditional on these counts the child patterns are independent. In fact the variable-length child patterns are independent unconditionally for this deterministic environment. The root inflation map sends their tuple to P. Given P and C the child patterns are recovered exactly by splitting the x-rank list. Consequently, with Ψ(v)=H(C|P) at parent intensity v,

    b(dt)=b(t)-Ψ(dt)/(dt).

The fixed-length conditional entropy identity also gives f(dt)>=f(t), by Poisson thinning and the nonnegativity of mutual information. The two sequences f(d^k t), b(d^k t) have the same finite limit A(t), since B(v)<=1+log(v+1) (the maximum-entropy geometric comparison) and hence B(v)/v ->0. The sandwich gap tends to zero uniformly for t in a compact positive interval. Both f and b are continuous by their absolutely locally uniformly convergent Poisson series (H_n<=log(n!)); so A is continuous and A(dt)=A(t). We have the exact convergent telescope

    A(t)=b(t)-sum_(j>=1) Ψ(d^j t)/(d^j t) <= b(t).                  (1)

For completeness, deterministic H_n obeys |H_(n+1)-H_n|<=2 log(n+1) by coupling an extra labelled sample and recording its two ranks. Thus |E H_(N_n)-H_n|/n=o(1): on N_n<=2n use the Lipschitz bound and E|N_n-n|<=sqrt(n); the exponentially small Poisson upper tail absorbs the bound H_k<=k log(k). This implies H_n/n=A(n)+o(1), since f(n) approaches A(n) uniformly in phase. Along floor(d^k t) the normalized entropy therefore converges to A(t) by continuity. The same Poisson identity holds for iid random tree labels after taking mean conditional entropy given the environment, with Ψ likewise averaged.

## 2. A small exponential reconstruction loss

A permutation interval is a consecutive segment of positions whose values form a consecutive segment. For transpose on m×m, m>=3, every interval of size at least 2 contains the entire middle segment of length d-2. Indeed a segment of size at least two cannot lie in one row or one column: its images or positions would be spaced by m. A row-major interval crossing rows touches both extreme columns, and a column-major interval crossing columns touches both extreme rows. It therefore includes all interior rows and columns, and in row-major order includes (0,1) and (m-1,m-2). The only possible omitted positions are (0,0) and (m-1,m-1). The middle permutation is thus simple, of length d-2.

For an inflation of a simple permutation of length at least four with all block lengths positive, an interval meeting at least two blocks must meet all blocks: the touched positions of blocks and their image ranks are consecutive and hence form an interval of the simple skeleton. If it meets all blocks, it can omit points only within the first or last x block AND the first or last y block. These sets of blocks are disjoint, since no endpoint of a simple permutation of length >=4 is an extreme value. Thus it omits no points. The maximal proper intervals of that inflation are precisely the skeleton blocks. It is also sum-indecomposable (otherwise a proper initial interval would separate it, contrary to simplicity or the nonextreme endpoint condition). Hence when all d counts are positive, the transpose inflation is the direct sum of the first child's pattern, the sum-indecomposable inflated middle, and the final child's pattern. If the middle has length greater than N/2, it is the unique giant sum-indecomposable component, recovered canonically by the prefix cuts of P. Its maximal proper intervals identify all middle counts, and the prefix and suffix lengths identify the two endpoint counts.

At intensity ds, write E for the endpoint count sum (Poisson(2s)) and M for the middle count sum (Poisson((d-2)s)), independently. On the good event that all counts are positive and M>E the reconstruction above is exact. The bad probability p satisfies

    p <= d exp(-s)+Pr(M<=E)
      <= d exp(-s)+ E[2^(E-M)]
      = d exp(-s)+exp(-(d-6)s/2)
      <= (d+1) exp(-s) = p0(s)                 (d=49).

Even on the bad event, at most (N+1)^d count vectors are possible. Recording the event bit and then the count vector only on failure, and applying Jensen conditional on failure, yields

    Ψ(ds) <= h(p)+dp log((ds+1)/p).

The convention at p=0 is zero. For s>=14, p0<1 and log(ds+1)<=s: e^s>=s^4/24 >=50s >=49s+1. Both p(1-log p) and p log((ds+1)/p) are increasing for 0<p<=1, and -log p0<=s. Therefore Ψ(ds)/(ds)<=3p0(s). In (1), use d^j>=j+1 and sum a geometric series to obtain

    b(t)-6(d+1)exp(-t) <= A(t) <= b(t)       (t>=14).              (2)

The same proof for a simple skeleton itself has no giant-component condition: all-positive counts suffice. This yields an exponential reconstruction error for any deterministic simple skeleton, with constants adjusted for its arity.

## 3. Grid entropy and two row/column information terms

At Poisson intensity t let X_(r,c) denote the independent cell counts, of mean λ=t/d. Let R and C be row and column totals. Conditional on N, R and C are independent multinomial vectors with m equal probabilities: the iid row labels and column labels are independent. Given P,R,C, the row x-rank blocks and column y-rank blocks determine every cell count by intersection; they also identify each child pattern. Conversely the counts and child patterns give P by inflation. Entropy chain rules at fixed N and then averaging N give

    f(t) = f(t/d)+D(t) + I(P;R,C|N)/t,
    D(t) = L(t)-2L(t/m)+L(t/d).

Indeed H(X|N)=d B(t/d)-B(t), whereas H(R,C|N)=2m B(t/m)-2B(t), so their difference is tD(t). Conditional independence implies I(P;R,C|N)>=I(P;R|N)+I(P;C|N).

We bound each term by information in the binary row-boundary vector U, which records row changes between consecutive x ranks; its length is (N-1)_+. Equivalently U records the ordered composition of positive row counts. Write s=t/m, v=1-exp(-s), and K_occ for the number of positive rows, a Bin(m,v) variable. Given U,N the row labels of those positive counts are a uniform K_occ-subset, by exchangeability of the iid Poisson row counts. Thus

    H(U|N)=mB(s)-B(t)-E log binom(m,K_occ).

Let V be the descent indicator vector of P, at the same x-rank adjacencies. The expected number of positions T and true row boundaries K are

    T=t-(1-exp(-t)),  K=mv-(1-exp(-t)).

At a row boundary V=0 iff the last occupied column in the previous row is no larger than the first occupied column in the next row. (For equal columns y order follows row order.) With a=exp(-λ), conditional on both rows being nonempty, the first occupied column in a row has probability a^c(1-a)/(1-a^m) at c=0,...,m-1, and the last occupied column is <=c with probability a^(m-1-c)(1-a^(c+1))/(1-a^m). Summing their products gives

    qfail=[m(1-a)a^(m-1)-a^m(1-a^m)]/(1-a^m)^2.

Condition on which rows are nonempty; the occupied rows remain independent with their conditioned distributions, so the expected false-negative and true-positive counts are FN=K qfail and TP=K-FN.

Within a row there can be a descent only inside a single cell, because different columns are y-ordered. Let q be the inversion probability of the full two-sample pattern. At the root, opposite strict row and column ordering has probability (m-1)^2/(2m²), same cell probability 1/d, and the same-cell pattern has the original distribution. Thus q=(m-1)/(2(m+1)). A cell with two samples contributes a descent with probability q; a cell with k>=3 contributes at most k-1. The expected false-positive count is at most

    F=d[λ-(1-a)-(1-q)a λ²/2].

Use a product decoder for U given V: predict U=0 with probability α when V=1, and U=1 with probability β when V=0. Cross entropy bounds conditional entropy from above for every observed V, regardless of dependence between positions. Take α=1/5, β=7/48. Since α+β<1, replacing the actual false-positive expectation by F increases the bound. Therefore

    H(U|P,N) <= CE
    CE = -TP log(1-α)-F log α-FN log β-(T-TP-F-FN)log(1-β).

The lower bound J=H(U|N)-CE applies to I(P;R|N) by data processing. Coordinate exchange maps the deterministic digitwise transpose permuton to itself (each digit permutation is an involution), so the inverse-pattern argument gives the identical lower bound for I(P;C|N). We conclude

    f(t)>=f(t/d)+D(t)+2J/t.

Apply the grid entropy inequality with no information term at the next two scales and use f>=0. Combining with (2),

    A(t)>= B(t)/t+sum_(j=0)^2 D(t/d^j)+2J/t-6(d+1)exp(-t).       (3)

## 4. A Mallows bound at the low phase

For a fixed length n, the pattern inversion count has mean q n(n-1)/2. Compare its law on S_n with the Mallows law of weight r^inv, 0<r<1. The relative entropy inequality and the insertion (Lehmer code) factorization of its partition function give

    log(n!)-H_n >= q n(n-1)log(r)/2
                  -sum_(j=1)^n log((1+r+...+r^(j-1))/j).

Use r_n with numerators 60,66,70,73,76,78,80,82,83,84,85,86,87,87 over denominator 100 for n=2,...,15. Use the trivial zero deficit at other lengths. Let M(u) be the Poisson(u) weighted sum of these 14 right sides divided by u. Each selected right side is positive, as certified below. By (1),

    A(u)<=b(u)<=2L(u)+1-log(u)-M(u).                               (4)

## 5. Exact numerical separation and reproducibility

Set m=7, d=49, u=67/25, t=733/50. The following outward intervals have endpoints in units 10^(-9); all computations use rational arithmetic.

| Quantity | Lower | Upper |
|---|---:|---:|
| L(u) | 683343365 | 683343366 |
| log(u) | 985816794 | 985816795 |
| M(u) | 27996378 | 27996379 |
| H(U\|N) | 7938670386 | 7938670387 |
| CE | 6094809354 | 6094809355 |
| J | 1843861031 | 1843861032 |
| B(t)/t + sum D | 1102865809 | 1102865810 |
| 300 exp(-t) | 128933 | 128934 |
| upper formula (4) | 1352873558 | 1352873559 |
| lower formula (3) | 1354286812 | 1354286813 |

For exact enclosure of log x, reduce x to [1,2] and add integer multiples of log 2, using sign reversal if x<1. For r=(x-1)/(x+1), the first 25 positive terms of 2 sum r^(2j+1)/(2j+1) are a lower bound, and the omitted tail is at most 2r^51/(51(1-r²)). For exp(-t), reciprocate the positive exp(t) Taylor sum through term 160 with upper tail bounded by its next term times 1/(1-t/162). For L(t), retain Poisson terms through n=120. Since log(n!)<=n(n-1)/2, the omitted contribution is at most (t/2)Pr(Pois(t)>=119), bounded by the first mass times 1/(1-t/120). Exact interval operations propagate all signs. The rational certificate is [transpose49_agent9.py](../sims/transpose49_agent9.py); run with Python 3 (stdlib only). It checks both strict final inequalities and positive selected Mallows deficits; actual local execution passed.

Independent signed 10^(-30) fixed-point computations in [TransposePhase9.lean](../sims/TransposePhase9.lean), run using Lean 4.36.0-rc2 with --error=hasSorry, yielded upper interval [1352873558284334368339960214493,1352873558284334368339960270933] and lower interval [1354286812846204187272757449005,1354286812846204187273035159481], in units 10^(-30). Four finite declarations (transpose proper interval classification, inversion count 441, two final scalar comparisons) are kernel checked without axioms. The full fixed-point evaluations are #eval executions, not kernel theorems; attempting full reduction timed out. The analytic entropy and probability arguments above are in prose, not formalized.

## Scope

This proves an explicit substantially smaller counterexample to universal equal-weight convergence (already answered negatively by A15's candidate). It does not show 49 is minimal, or that all nonmonotone iid label laws oscillate, or itself settle the novelty gate. The simple-skeleton reconstruction estimate and information decoder provide distinct avenues toward small arities. No additional original-problem count is claimed.
