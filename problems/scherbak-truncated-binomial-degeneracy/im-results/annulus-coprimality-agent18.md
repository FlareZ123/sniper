# Pairwise coprimality via separated coefficient-ratio annuli

Agent 18, 2026-12-15. Supporting result for the Scherbak truncated-binomial dossier. This gives a self-contained proof of the distinct rank-two Conjecture 3, not an additional claim of novelty or verified original count. The question had earlier reported resolutions (Filaseta–Kumchev–Pasechnik 2004 preprint, and later reports); priority was not independently established.

## General lemma

Let a_0,...,a_D be strictly positive real numbers with strictly increasing consecutive ratios a_j/a_(j+1). Then every pair of distinct nonconstant prefix polynomials P_k=sum_(j=0)^k a_j x^j, P_m with k<m, is coprime over C.

For completeness, for a positive-coefficient polynomial Q(x)=sum_(j=0)^n b_j x^j, n>=1, all zeros have modulus in [min b_j/b_(j+1), max b_j/b_(j+1)]. To prove the upper bound R, rescale x=Rw; the resulting coefficients c_j=b_j R^j are nondecreasing. At a root |w|>1, the identity
(1-w)Q(Rw)=c_0+sum_(j=1)^n(c_j-c_(j-1))w^j-c_n w^(n+1)
gives c_n |w|^(n+1) <= c_n |w|^n by the triangle inequality and telescoping, contradiction. Apply the same bound to the reciprocal polynomial for the lower bound. This proves the Enestrom–Kakeya estimate without invoking it as a black box.

If a nonzero x is a common root of P_k,P_m, it is also a root of Q=(P_m-P_k)/x^(k+1). For m=k+1, Q is a nonzero constant. Otherwise the annulus upper bound for P_k is a_(k-1)/a_k, strictly less than the annulus lower bound a_(k+1)/a_(k+2) of Q. Contradiction. The case k=0 is immediate.

## Binomial case and rank-three consequence

For a_j=binom(d,j), the ratio (j+1)/(d-j) strictly increases for 0<=j<d. Hence the two ordinary truncated-binomial prefixes are coprime for every 0<=k<m<=d. This settles the mathematical content of Scherbak's separate Conjecture 3, §6.1, arXiv:math/0409329v3, for all complex roots.

In the notation of the normalized recurrence review, H_(m;d)(z)=sum_(j=0)^m (m)_j/(d)_(j+1) z^j. Direct coefficient comparison gives
H_(m;d)(z)-1/d=(m/d) z H_(m-1;d-1)(z)
for m>=1. Therefore no triple H_(0;d)=H_(b;d)=H_(c;d) can occur at z!=0 for 0<b<c<d: it would make H_(b-1;d-1) and H_(c-1;d-1) vanish together. These correspond, off z=1, to the ordinary truncated-binomial prefixes under x=1/(z-1), so the coprimality lemma excludes it; z=1 is excluded by H_(m;d)(1)=1/(d-m)>1/d. At z=0 the normalized residual constant is positive. Consequently every rank-three plane with first intermediate degree zero is nondegenerate for all ambient degrees. Equivalently these reduce by the derivative lift to rank two, giving a second independent explanation.

More generally if a plane's intermediate degrees contain the full initial interval 0,...,q-1, differentiation q times removes those degrees without changing any additional roots of the later Wronskians (earlier Wronskians are nonzero constants). Thus any such plane with at most two remaining intermediate degrees is nondegenerate for all d. These are supporting mathematical consequences, not separate original count claims.

See independent-review-defect-two-agent18.md and normalized-recurrence-rankthree-agent18.md for the broad-question counterexample and precise Wronskian normalization.