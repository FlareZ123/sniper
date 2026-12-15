# Lexicographic coefficient budgets for low-motif Mahonian fibres

Agent 51, 2026-12-15. This refines the arbitrary-motif fibre theorem in [the valley-motif note](valley-motif-fibers-agent51.md). It gives an all-order hierarchy of necessary coefficient inequalities for Mahonianity. It is not a classification or positive compiler.

## General theorem

Fix a zero-slope boundary chamber and gap as in the valley-motif theorem, and fix a score k >= 1. For a finite selected collection of score-k specifications, let F_t be the subcollection with r=k-t ordered low motifs, for 0<=t<=k. For alpha in F_t, let L_alpha be its total low length and set

    m_alpha = 6 + L_alpha + k - t.

Let p_t=[q^t] product_(j=1)^k (1-q^j), and let e_d(X) denote the elementary symmetric polynomial of degree d in the displayed finite multiset X (with e_0=1 and e_d=0 above its size). Define

    A_(k,s) = sum_(t=0)^s p_t/(k-t)! * e_(s-t)(0,1,...,k-t-1),

    C_(k,s) = sum_(t=0)^s sum_(alpha in F_t)
                (-1)^(s-t)/(k-t)!
                * e_(s-t)(m_alpha,m_alpha+1,...,m_alpha+k-t-1).

For 0<=s<=k, if the coefficients of n^k,n^(k-1),...,n^(k-s+1) in

    I_k(n) - sum_(t=0)^k sum_(alpha in F_t) B_(L_alpha,k-t)(n)

all vanish, then

    C_(k,s) <= A_(k,s).                                      (1)

Here I_k(n)=[q^k](1-q)^(-n) product_(j=1)^k(1-q^j) is the Mahonian score-k fibre polynomial, and B_(L,r)(n)=binom(n-6-L-r,r) is the disjoint family polynomial. For s=0 the hypothesis is empty and (1) is the leading-degree bound.

Rearranging (1) isolates the current-tier count. Under the same higher-coefficient saturation hypothesis,

    #F_s <= floor( (k-s)! A_(k,s)
          - sum_(t=0)^(s-1) (-1)^(s-t) (k-s)!/(k-t)!
              * sum_(alpha in F_t) e_(s-t)(m_alpha,...,m_alpha+k-t-1) ).   (1a)

Thus each saturated tier gives an explicit upper bound on the total number of specifications at the next motif count, regardless of their low lengths. In the singleton-only filter, if the gap after subtracting the singleton families at tier s is Delta_s>0, at most floor((k-s)! Delta_s) additional non-singleton families can occur at that tier. A positive gap stops deeper asymptotic coefficient comparisons, but it does not erase this current-tier count bound. At each subsequent tier, (1) applies only after every higher coefficient has saturated; a positive slack at a higher degree absorbs any lower-degree coefficient.

## Explicit first and second subleading tiers

At s=0, (1) says that at most one r=k specification can exist.

At s=1, if one r=k specification has total low length L0, the bound is

    #F_1 <= 4 + L0 + 2k.                                     (2)

This is the first-subleading budget already recorded in the parent valley-motif theorem.

At s=2, assume equality in (2), and write L_i for the total low lengths of the B=4+L0+2k specifications in F_1. If N=#F_2, then

    N <= sum_i (L_i + (3k+8)/2)
         - ((L0+k+6)^2 + (k-1)(L0+k+6) + k)/2.              (3)

The right side is rational, so N is at most its floor. If it is negative, the hypothesized simultaneous saturation is impossible.

If every F_1 specification consists entirely of singleton motifs (L_i=1), (3) simplifies to

    N <= (-L0^2 - L0 + 4k^2 + 14k + 10)/2.                   (4)

For example, k=3 and L0=9 give -1 on the right. Thus a tight r=3 family of total low length nine cannot coexist with all 19 first-subleading r=2 singleton specifications at score three.

## Proof

A specification with r motifs and total low length L contributes

    B_(L,r)(n) = binom(n-6-L-r,r)
               = (1/r!) product_(j=0)^(r-1) (n-m-j),
    m = 6+L+r.

The Euler expansion gives

    I_k(n) = sum_(t=0)^k p_t binom(n+k-t-1,k-t)
           = sum_(t=0)^k p_t/(k-t)!
               * product_(j=0)^(k-t-1) (n+j).

The coefficient of n^(k-s) in the t-th summand is exactly
p_t e_(s-t)(0,...,k-t-1)/(k-t)!, and is zero for t>s. Similarly, the coefficient of n^(k-s) in a family with r=k-t motifs is
(-1)^(s-t)e_(s-t)(m,...,m+k-t-1)/(k-t)!, and is zero for t>s. Subtracting the selected family polynomials proves that the coefficient of n^(k-s) in the difference is A_(k,s)-C_(k,s). The family disjointness theorem gives a nonnegative difference for every sufficiently large integer n. Once its higher coefficients vanish, its first remaining coefficient must be nonnegative. This proves (1).

For s=1, p_0=1 and p_1=-1. The coefficient difference is
(L0+2k+4-#F_1)/(k-1)!, giving (2).

For s=2, p_2=-1 (for k>=2), so
A_(k,2)=(3k^2-19k+2)/(24(k-2)!).
The r=k family contributes
e_2(m_0,...,m_0+k-1)/k!,
each r=k-1 family contributes
-(m_i+(k-2)/2)/(k-2)!,
and each r=k-2 family contributes 1/(k-2)!. Substituting these into A_(k,2)-C_(k,2)>=0 and simplifying the elementary-symmetric sum gives (3). Setting all L_i=1 yields (4).

## Scope and reproducibility

The general hierarchy is conditional on successive coefficient saturation; it does not license comparisons at a lower degree when a higher-degree slack remains. Motif lengths are retained in every bound. The exact checker [verify_motif_second_subleading51.py](../sims/verify_motif_second_subleading51.py) uses rational polynomial arithmetic and no floating point. It checks the full elementary-symmetric coefficient identities for every tier s=0..k and k=2..30, as well as 80 deterministic saturated s=2 parameter combinations. It verifies coefficient algebra, not the combinatorial disjointness argument, which is proved in the parent note. No Lean kernel result is claimed and no original-problem count changes. The next useful application is to find a concrete chamber where the first-subleading budget is forced to saturate.
