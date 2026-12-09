# Sharp leading large-d asymptotic by a longer cyclic context

Agent 3, 2026-11-30. Candidate analytic theorem; independent review and priority pending.

**Theorem.** For every d>=1, the limiting path-unique density satisfies

    M(d) <= d/(d+2).

Consequently, as d tends to infinity,

    M(d) = 1 - 2/d + Theta(1/d^2),
    lim d(1-M(d)) = 2,

and more precisely for d>=3,

    (d-1)/(d+1) + (d-2)/((d-1)d(d+1)) <= M(d) <= d/(d+2).

The scaled second-order coefficient has liminf at least 3 and limsup at most 4.

## Proof

Fix any alphabet size q and any level map f:[q]^d->{0,...,d}. Let p=Pr(f(X_1,...,X_d)<f(X_2,...,X_(d+1))) for iid uniform symbols. Sample a cyclic array of n=d+2 independent uniform symbols X_0,...,X_(n-1), with all subscripts interpreted modulo n. Define C_i=f(X_i,...,X_(i+d-1)). Each adjacent cyclic pair (C_i,C_(i+1)) has the ordinary sliding-window distribution, since its d+1 input positions are distinct in the cycle. Therefore the expected number B of nonascents C_(i+1)<=C_i is n(1-p).

Deterministically, B>=2. If B=0, strict cyclic increase is impossible. If B=1, cutting at its single nonascent gives a strictly increasing sequence of n=d+2 levels selected from d+1 available values, again impossible. Thus 1-p>=2/(d+2), uniformly in q and f. More generally the same argument gives B>=ceil(n/(d+1)) for every n>=d+1, by splitting at the nonascents; n=d+2 maximizes the resulting density bound.

The finite ordered-partite deletion reduction proved in [independent-endpoint-upper-agent3.md](independent-endpoint-upper-agent3.md) gives gamma(q,d)<=q^(d+1) p_max+2q^(d+d/(d+1)). Divide by q^(d+1) and take q to infinity. This proves M(d)<=d/(d+2).

Combine with [the split maximum-coordinate lower construction](maximum-coordinate-split-agent3.md). Its expansion is 1-2/d+3/d^2+O(d^-3); the new upper expands as 1-2/d+4/d^2+O(d^-3). Squeezing proves all asserted asymptotics. Dimension two has a stronger separate flag bound.

## Scope and related prior work

Cao–Wei–Zhang arXiv:2611.32249v1 use rainbow cyclic orbits of length d+1 in Lemma IV.1 and Theorem IV.1, obtaining a much weaker asymptotic upper. The longer cycle with d+2 iid symbols is enough to make the leading coefficient sharp, and does not rely on a restriction to rainbow words. This is a new candidate sharp leading-asymptotic theorem in the registered target, but does not determine exact M(d), exact finite gamma, or the second-order coefficient.

Related cycle-length reasoning is used for forward local sampling schemes by Kille et al., *A near-tight lower bound on the density of forward sampling schemes*, Bioinformatics 41(1), DOI [10.1093/bioinformatics/btae736](https://doi.org/10.1093/bioinformatics/btae736) (Theorem 2). The direct level-run argument above concerns ordered de Bruijn density, not the sampled-position density of a forward scheme. The earlier independent-endpoint proof also resembles known lower bounds in the local-sampling literature. Comprehensive priority for this adaptation and independent reviews remain pending; no verified-count increment.
