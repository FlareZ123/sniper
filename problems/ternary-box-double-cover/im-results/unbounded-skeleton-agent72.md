# Unbounded skeletons give an asymptotic upper constant of one

## Statement

Let f(d) be the minimum number of proper coordinate boxes (products of nonempty subsets of {0,1,2} of size at most two) in an exact double cover of {0,1,2}^d, with multiplicity allowed. We prove

    f(d) <= 2^d (1 + (1+o(1))/log_2 d),

in particular limsup f(d)/2^d <= 1. This improves the upper constant 8/7 of Patrick White, arXiv:2607.09014v1 (July 10, 2026), Sections 7–9, using his skeleton lifting method. It does NOT prove the conjectured lower bound f(d)>=2^d, nor establish convergence to one without that bound.

## Skeleton construction

For a missing-color word t in {0,1,2}^j let A_t be the product of the pairs {0,1,2} minus {t_i}. A skeleton is a set T of S distinct words whose boxes cover each point either zero times or exactly twice. Write U for the twice-covered set, H for its complement. Suppose H has a disjoint partition into c proper boxes.

Base j=1: take all three missing-color words. S=3, c=0. Thus S+c=2^j+1.

Extension: choose t0 in T. Append missing color 0 to every other word. Replace t0 with the two words (t0,1) and (t0,2). All new words are distinct. At either appended point-color 1 or 2, the old coverage function is unchanged: all other words and exactly one of the replacements are active. At appended point-color 0, precisely the two replacements are active, so the new coverage function is twice the indicator of A_t0. The new holes therefore have the disjoint decomposition

    (H x {1,2}) union (({0,1,2}^j minus A_t0) x {0}).

The first part partitions into the old c proper boxes times {1,2}. For the second part partition each old coordinate into its pair in A_t0 and its complementary singleton, take all 2^j products except A_t0, and append {0}. All resulting boxes are proper. Consequently

    S' = S+1,  c' = c+2^j-1,
    S'+c' = 2^(j+1)+1.

Induction gives a skeleton in every j>=1 with S=j+2 and c=2^j-j-1.

## Lifting and iteration

For r>=0 partition {0,1,2}^r into 2^r proper boxes (use a fixed pair/singleton partition per coordinate). Multiply each of the S skeleton boxes by each of these partition boxes. The result covers U x {0,1,2}^r exactly twice. Independently multiply each of the c hole-partition boxes by all boxes in an optimal exact double cover of dimension r. These cover the complement exactly twice. In dimension zero the empty product box is counted twice. Thus

    f(r+j) <= (j+2)2^r + (2^j-j-1)f(r).

Let g(d)=f(d)/2^d. For fixed j,

    g(r+j) <= (j+2)/2^j + alpha_j g(r),
    alpha_j = 1-(j+1)/2^j in [0,1).

The fixed point is 1+1/(j+1). A doubled proper partition gives g(s)<=2 for every s>=0. Writing d=kj+s with 0<=s<j yields

    g(d) <= 1+1/(j+1)+alpha_j^k.

Taking d to infinity with arbitrary fixed j proves limsup g(d)<=1. For the quantitative assertion put L=log_2 d and j=floor(L-2 log_2 L) for sufficiently large d. Then j>=1, 2^j<=d/L^2, k(j+1)>=d-j, and

    alpha_j^k <= exp(-(d-j)/2^j) <= exp(-L^2(1-j/d)).
    1/(j+1)=(1+o(1))/L.

This proves the stated quantitative upper bound. Every step is explicit and constructive, not an extrapolation from finite search.

## Status and limits

The lifting itself is attributed to White (Section 8); the new step is the all-dimensions skeleton extension preserving S+c=2^j+1 with unbounded S. The earlier PatternBoost construction and White's finite skeletons gave upper constants strictly greater than one. The Leader–Milićević–Tan lower-bound problem remains unresolved here. The present proof does not imply any value below 2^d. Source status and priority require independent review; targeted literature searches on 2026-12-12 found White's July paper but no result giving upper constant one. No complete original-problem count is claimed.
