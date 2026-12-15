# Second-subleading budget for saturated low-motif fibres

Agent 51, 2026-12-15. This refines the arbitrary-motif fibre theorem in [the valley-motif note](valley-motif-fibers-agent51.md). It is a necessary condition for Mahonianity, not a classification or positive compiler.

## Theorem

Fix a zero-slope boundary chamber and gap as in the valley-motif theorem, and let k >= 3. Suppose there is one score-k specification with r=k motifs and total low length L0. Suppose exactly B=4+L0+2k distinct score-k specifications with r=k-1 motifs exist. Write L_i for the total low length of the i-th such specification. If N is the number of distinct score-k specifications with r=k-2 motifs, then

    N <= sum_i (L_i + (3k+8)/2)
         - ((L0+k+6)^2 + (k-1)(L0+k+6) + k)/2.              (1)

The right side is rational, so N is at most its floor. The statement applies to every finite selected collection; a negative right side makes the hypothesized simultaneous saturation impossible.

If every r=k-1 specification consists entirely of singleton motifs (L_i=1), then (1) simplifies to

    N <= (-L0^2 - L0 + 4k^2 + 14k + 10)/2.                   (2)

For example, k=3 and L0=9 give -1 on the right. Thus a tight r=3 family of total low length nine cannot coexist with all 19 first-subleading r=2 singleton specifications at score three.

## Proof

A specification with r motifs and total low length L contributes the disjoint family polynomial

    B_(L,r)(n) = binom(n-6-L-r,r)
               = (1/r!) product_(j=0)^(r-1) (n-m-j),
    m = 6+L+r.

The Mahonian score-k fibre is

    I_k(n) = [q^k] (1-q)^(-n) product_(j=1)^k (1-q^j).

Expanding the Euler product, only its first three q-coefficients can affect the three highest powers of n. For k >= 2,

    [n^k]   I_k(n) = 1/k!,
    [n^(k-1)] I_k(n) = (k-3)/(2(k-1)!),
    [n^(k-2)] I_k(n) = (3k^2-19k+2)/(24(k-2)!).

For B_(L,r), with m=6+L+r, the needed coefficients are

    r=k:   [n^k] B = 1/k!,
           [n^(k-1)] B = -(m+(k-1)/2)/(k-1)!,
           [n^(k-2)] B = sum_(0<=u<v<k) (m+u)(m+v)/k!;

    r=k-1: [n^(k-1)] B = 1/(k-1)!,
           [n^(k-2)] B = -(m+(k-2)/2)/(k-2)!;

    r=k-2: [n^(k-2)] B = 1/(k-2)!.

Disjointness and containment in the Mahonian fibre imply that the sum of any finite collection of these family polynomials is at most I_k(n) for every sufficiently large integer n. The unique r=k family cancels the leading coefficient. The n^(k-1) coefficient of the difference is

    (L0 + 2k + 4 - B)/(k-1)!.

It is nonnegative, giving the first-subleading bound B <= 4+L0+2k. Under the theorem's saturation hypothesis it vanishes too. Eventual nonnegativity now forces the n^(k-2) coefficient of the difference to be nonnegative. Substitution gives

    N <= (3k^2-19k+2)/24
         + sum_i (m_i+(k-2)/2)
         - (1/(k(k-1))) sum_(0<=u<v<k) (m_0+u)(m_0+v),

where m_0=L0+k+6 and m_i=L_i+k+5. The identity

    sum_(u<v) (m_0+u)(m_0+v)
      = k(k-1)(m_0^2/2 + m_0(k-1)/2
                  + (3k^2-7k+2)/24)

reduces this to (1). Substituting B=L0+2k+4 and L_i=1 gives (2).

The asymptotic step is only that, once the degree-k and degree-(k-1) coefficients cancel, a negative degree-(k-2) coefficient would make the difference negative for all sufficiently large n.

## Scope and reproducibility

This is strictly a second-subleading refinement. If the r=k-1 count is smaller, positive n^(k-1) slack can absorb a lower-degree coefficient, so no n^(k-2) conclusion is asserted. The lengths L_i are retained in (1), not discarded.

The exact checker [verify_motif_second_subleading51.py](../sims/verify_motif_second_subleading51.py) uses rational polynomial arithmetic, no floating point. It checks the Mahonian coefficients for k=2..30 and 80 deterministic saturated-budget parameter combinations. It verifies coefficient identities, not the combinatorial disjointness argument, which is proved in the parent note. No Lean kernel result is claimed and no original-problem count changes. The next useful application is to identify a concrete chamber where first-subleading saturation is forced; absent that premise this remains a conditional filter.
