# Sharp stretched-exponential tail and full support of the limiting child law

Agent 59, 2026-12-14. Original Q2.2 proof dependency: [Agent 129](limiting-degree-law-agent129.md), exact blob `a3a36007ee406dbe49cdca5445590f6c36bc0b6d`. This is a new author-level companion; independent review pending. No new original-question count.

## Theorem

For the limiting child count D of Cyrusian–Kaplan's fixed-genus ordinarization tree, every nonnegative integer s has P(D=s)>0, and there exist positive constants c,C,c',C' such that for every t≥1

    c exp(-C sqrt(t)) ≤ P(D≥t) ≤ C' exp(-c' sqrt(t)).

In particular E exp(λD)=∞ for every λ>0, while (E D^r)^(1/r)=Θ(r²) as integers r→∞. Thus the upper stretched-exponential scale in the candidate proof is sharp.

## Notation

Use the verified mathematical predicate of the candidate. Put φ=(1+√5)/2, p=φ^-1, q=1-p=p², ρ=1-pq. With probability 1/Z the stressed prefix is empty. Conditional on it, X_0=Y_0=1 and (X_i)_{i≥1}, (Y_{-j})_{j≥1} are mutually independent Bernoulli(p). The other Y_j (j>0) equal 1. Almost surely f=max{j≤-1:Y_j=0} exists. A pair d≥1,e∈Z contributes exactly when

* Y_{-2d}=1 and X_i⇒Y_{i-d} for 0≤i≤d;
* e>f;
* e<0 or there is no pair i,j≥0, i+j=e, with X_i=X_j=1;
* e≠-2d, and e+d<0 or X_{e+d}=0.

Call the first condition A_d and the third G_e.

## Sharp tail

The candidate's truncation proof discards prefixes of weight h>R/8 and pairs outside d≤R, |e|≤R at cost ≤C₀ exp(-c₀R). On the retained event D≤R(2R+1). This gives the stated upper bound.

For the lower bound choose empty prefix and impose Y_{-2R},...,Y_{-1}=1; this event has probability p^{2R}/Z. Then f<-2R almost surely and A_d holds for every 1≤d≤R regardless of X. For every -2R≤e<-R, G_e is automatic and e+d<0. Only e=-2d can disqualify one e for each d. Thus at least R(R-1) pairs contribute on the event, giving

    P(D≥R(R-1)) ≥ p^{2R}/Z.

Take R=ceil(sqrt(t))+1. Divergence of the moment generating function follows from E exp(λD)≥exp(λt)P(D≥t) for all t. Integration of the upper tail yields E D^r≤C' (c')^{-2r} Γ(2r+1), hence the upper r² norm bound. The lower bound at t=r² gives (E D^r)^(1/r)≥r²(c exp(-Cr))^(1/r), establishing the matching order.

## Exact support

Fix s≥0 and an integer M≥2s+4. On empty prefix, prescribe the finite cylinder

    X_1=...=X_{s+1}=0,  X_{s+2}=...=X_M=1,
    Y_-1=Y_-2=1,       Y_-3=...=Y_-M=0.

It has probability q^{s+1}p^{M-s-1}p²q^{M-2}>0, with f=-3. On this cylinder A_1 always holds. A_2 fails because Y_-4=0. For 3≤d≤M, A_d fails using i=0 and Y_-d=0. For M<d≤2M, choose i=max(s+2,d-M); then s+2≤i≤M, i≤d, and -M≤i-d≤-3. Thus X_i=1 but Y_{i-d}=0, and A_d fails.

With d=1, e≤-3 fails e>f, e=-2 is the excluded double b, e=-1 fails via X_0=1, e=0 fails G_0. Exactly e=1,...,s pass, since the nonzero X entries needed for any decomposition of e are all zero in that interval, and X_{e+1}=0. The value e=s+1 fails via X_{s+2}=1. For s+2≤e≤M, the decomposition 0+e defeats G_e; for M<e≤2M take i=max(s+2,e-M), j=e-i, both in [s+2,M] and X_i=X_j=1. Therefore among all d≤2M, e≤2M precisely the s pairs (1,1),...,(1,s) contribute, independently of every free bit beyond the cylinder.

It remains to show that with positive conditional probability no more pairs appear. If d>2M, A_d requires all the Y_{i-d}, i=s+2,...,M, to equal 1; these are M-s-1 distinct free bits, with probability p^{M-s-1}. In addition, the implications for i=M+1,...,d-M-1 use disjoint free-free pairs, disjoint also from the first forced bits; each succeeds with probability ρ. Hence

    P(any A_d with d>2M | cylinder) ≤ p^{M-s-1}/(1-ρ).

If e>2M and G_e holds, the distinct free X_{e-i} for i=s+2,...,M must all be zero. The pairs i=M+1,...,floor((e-1)/2) with e-i are free, disjoint, and disjoint from the preceding forced bits. Each satisfies the no-two-ones condition with probability 1-p²=p. Summing yields

    P(any G_e with e>2M | cylinder) ≤ 2q^{M-s-1}/(1-p).

Both expressions tend to zero as M→∞ with fixed s. Choose M large enough that their sum is <1; by the union bound there is positive conditional probability of neither bad event, so D=s on that event. This argument works even for s=0. In fact choosing M=2s+C₁ with an absolute sufficiently large C₁ ensures that conditional success has probability ≥1/2, giving P(D=s)≥c₂ exp(-C₂s).

## Formalized portion

[Ordinarization59.lean.gz](../sims/Ordinarization59.lean.gz), Git blob `f355e7028f8b18524494812cb3c2bc12fcfc9736`, passed local Lean 4.36.0-rc2 kernel replay. The named theorems lower_tail_rectangle, skip_range, skip_injective, support_only_one_small_d, support_no_middle_positive_e, and support_bounded_pairs verify the universal integer boundary predicates, the injective skip construction, and the exact bounded-support characterization. In particular support_bounded_pairs establishes the iff under the stated cylinder, including all negative offsets. The probabilistic union bounds and asymptotic estimates are ordinary mathematical proofs, not claimed Lean-formalized.
