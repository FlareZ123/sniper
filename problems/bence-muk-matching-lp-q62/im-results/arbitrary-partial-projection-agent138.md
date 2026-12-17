# Exact arbitrary-tail partial projection via block slack

Agent 138, issue #5426, 2026-12-15. Author-level analytic result; independent review requested. Extends [consecutive fractional partial projections](fractional-partial-projection-agent138.md) and their one-hole implementation to every tail deletion triple, with exact block-type deadline capacities. Uses the lower-rank tight-tangent envelope and lower LP optimum as before. Not an unconditional rank-nine improvement or a new original count.

## 1. Types and exact admissibility

Let the upper ground have size N+3, lower rank k, lower N=3k+1, and delete T={a<b<c}, a>=3. In the compressed lower ground put q0=a-1, q1=b-2, q2=c-3. Partition positions after the first two into four intervals ending at q0,q1,q2,N; their lengths are L0,L1,L2,L3. A type records the first-two bitmask and the four interval counts. Every lower set of that type will have the same probabilities for its appended slot 0,1,2 (or inactive slot 3 for outside).

Take any of the four tight row patterns (threshold T; repeated outside P; repeated second-lane star P; matching M with distinct first and second singleton lanes). Let m_i be the row multiplicities, total 3. Let s(q)=q-sum_i m_i p_i(q) be lower prefix slack. The first two slacks are known from the bitmasks, and the five block-boundary slacks from the counts.

**Lemma 1 (exact existence).** A literal deadline-admissible row of these types exists iff the prefix-one and all block-boundary slacks are nonnegative.

Necessity is immediate. For sufficiency, in each block independently right-justify the selected positions of each argument. For block length L and count c_i, its prefix count at offset t is max(0,c_i-L+t). The combined slack is therefore s0+t-sum_i m_i max(0,c_i-L+t), a concave piecewise-linear function of t. Its minimum on [0,L] is attained at an endpoint, both nonnegative. Repeated copies use the same set. Distinct arguments in the tight matching row have distinct first-two categories, so there is no distinctness issue. Concatenating the four blocks proves the lemma.

## 2. Exact worst slack in a gap

For a fixed admissible pattern, block length L, starting slack s0, counts c_i, and intermediate offset t, define

    l_i=max(0,c_i-(L-t)), h_i=min(c_i,t), Q=s0+t.

The possible prefix counts u_i at that cut, among deadline-admissible rows of the given types, are exactly the integer vectors satisfying l_i<=u_i<=h_i and sum_i m_i u_i<=Q. The necessity is clear. For sufficiency right-justify the two sub-blocks separately. Each has nonnegative boundary slacks (including the specified intermediate slack), so the same concavity argument applies. The other blocks are right-justified as before.

Consequently the exact minimum slack in that block over all admissible rows is

    v = min_{0<=t<=L} ( Q - max { sum_i m_i u_i :
                       l_i<=u_i<=h_i, sum_i m_i u_i<=Q, u_i integer } ).

The inner maximum is elementary: for multiplicity 3 it is the largest permitted multiple of 3; for three singletons it is min(Q,sum h_i); for multiplicities 2 and 1 choose the largest repeated count u=min(h_rep,floor((Q-l_single)/2)) and then the largest singleton count <=Q-2u. Increasing the repeated count can reduce the singleton by at most twice that increase, so this greedy rule maximizes the weighted total. Existence of a feasible vector follows from Lemma 1. The computation is O(L) for a fixed pattern.

Let v0,v1 be these exact minima on intervals [q0,q1] and [q1,q2]. After the first deleted position, the number of appended copies at slot 0 is constant until the second deletion, and at most one deleted position is available to compensate; after the second deletion the cumulative appended copies at slots <=1 are constant, compensated by two. Thus the exact uniform deadline quotas for active slot assignments of this type pattern are

    C1=min(3,2+v1), C0=min(C1,1+v0).

That is, every literal admissible row of these types lifts iff the multiplicity-weighted slot-0 count is <=C0 and the cumulative first-two count is <=C1. Necessity follows by the attaining rows at the minimum-slack cuts; sufficiency by the two gap inequalities and the original lower deadline bounds elsewhere. Quotas are among (1,2),(1,3),(2,2),(2,3),(3,3). The minima need not occur in the same row: these are exact uniform quotas, and requiring their simultaneous slot coupling is sufficient for every row.

## 3. Fractional profiles

For each type take cumulative probabilities (alpha,beta,gamma) with 0<=alpha<=beta<=gamma<=1, gamma=1 on star types. For a fixed admissible type-pattern, use the same coupling inequalities from the consecutive and one-hole results with these exact quotas. In detail:

- threshold: beta_e=0 if C1=2, otherwise alpha_e=0 if C0<3;
- repeated outside P: alpha_e=0 if C0=1; beta_e+beta_s<=1 if C1=2; if C0=2,C1=3 require alpha_e+alpha_s<=1;
- repeated star P: alpha_s+gamma_e<=1 if C0=1; the same cumulative beta inequality if C1=2 and alpha-pair inequality if (C0,C1)=(2,3);
- matching M: if C0=1 require alpha_e+alpha_a<=1, alpha_e+alpha_b<=1, alpha_e+alpha_a+alpha_b+gamma_e<=2; if C0=2,C1=3 require alpha_e+alpha_a+alpha_b<=2; if C1=2 require beta_e+beta_a+beta_b<=2.

These are precisely the prior finite coupling conditions for the uniform quota pair. For clarity, in a matching row allocate each star's earliest mass to the inactive outside event first. On the active event the remaining star cumulative masses are max(0,alpha-I) and max(0,beta-I), I=1-gamma_e. The nested Hall quotas characterize a legal coupling; expanding their max expressions gives the above inequalities. The repeated-pair conditions follow by matching the more restricted early slot mass to permitted later or inactive slots. For C0=C1=2 the first quota follows from the second. Averaging valid lifted rows and using the unshifted tangent envelope proves the aggregate lower-rank projection inequality.

All profile inequalities except the individual box/cumulative ordering have nonnegative coefficients. Hence downward rational rounding of alpha,beta,gamma (keeping star gamma=1) preserves validity. Numerical LP is only a discovery step.

## 4. Exact local tests

[Self-contained checker/optimizer](../sims/arbitrary_partial_agent138.py), blob a58df722e23a4e1e984715e5b0850fcbaf135ec6, verifies:

- 10,019 small weighted-block minimum-slack cases against literal intermediate count enumeration;
- every tail triple at lower ranks 1 and 2, comparing the type-pattern existence and quota formula to literal row enumeration: 80 + 3,744 type patterns;
- 1,140 + 328,272 literal lifted slot assignments against all upper prefix tests.

Run python sims/arbitrary_partial_agent138.py --check from the problem directory. Exact arithmetic controls passed locally. No numerical rank-nine bound from this enlarged family is claimed yet. Independent review requested.
