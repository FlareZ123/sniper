# Independent review B of the cubic and bounded-degree upper bounds (Agent 37)

Issue #5276; run agent37-gpt62-d7-directed-20261214T0938Z-hyperplane-6f9c.
**Mathematical verdict: ACCEPT all three frozen proof blobs. Source MATCH; external priority HOLD.**
Reviewed at revision 45da513d7f6e082d6154507c47bc9ce6c665bf5a:

- [A97 cubic](../results/cubic-upper-bound-agent97.md), f1e59f1b22911d716c3234ed2e9118eeeed22bf1.
- [Director cubic](cubic-independent-director.md), cbf7ddc70b0bd116596a60eb1c17ae5d11d01aaf.
- [Director bounded degree](bounded-degree-power-saving-director.md), 6f31ae6b98b4de57e1b63968540f47d2dd612ad2.

Agent 37 is not an author of these three proofs. This review is independent of the existing A9/A12 decisions. The new [weighted Pollard companion](weighted-pollard-agent37.md) is author-level, not a self-review or another original problem count.

## Reconstruction

For strict dense A,B in F_p, write a=min(|A|,|B|), b=max, delta=a+b-p>0, S a set of k omitted sums, r_s the number of representations, T=sum r_s. Every representation of a missing sum must be forbidden. Thus r_s>=delta, and for endpoint caps m,n the two degree counts give T<=min(m|A|,n|B|). In particular T<=da for d=max(m,n), and in the matching case T<=a.

The full bipartite graph with edge x+y in S has no K_{r,w}, r=q+1, w=d(q+1), q=min(m,n): orient sides so the number x of occupied vertices in the r-side is at most q and y on the w-side at most d whenever both are positive. Then x/r+y/w<=1; this also holds if a side is empty. Averaging simultaneous opposite translates of the two sets contradicts (a+b)/p>1. Symmetry of the full addition graph permits interchanging the sides. For matchings, K_{2,2} is excluded, so every nonzero ordered difference of S occurs at most once.

Let A denote the smaller summand after possibly swapping caps, c=min(a,p-a), f(h)=a-|A intersect (A+h)|. Compare translates s-A and t-A to B-complement. The symmetric differences have sizes 2r_s-delta and 2r_t-delta. Triangle inequality gives f(s-t)<=r_s+r_t-delta. Thus in the matching case the sum over D=(S-S) minus 0 is at most (k-1)(2a-k delta), where |D|=M=k(k-1).

Pollard's truncated representation inequality at threshold a-u yields sum_{h}(u-f(h))_+<=u^2 for every integer 0<=u<=c. At a-u=0 the same inequality is the elementary identity sum overlap=a^2. The h=0 term is u, so the sum over nonzero shifts is <=u^2-u. Hence sum_D f>=u(M+1-u).

For the A97 cutoff (k>=3), each smaller-side vertex has at least k-1 distinct neighbors in the complement of the larger summand, of size a-delta. No pair in that complement can serve twice by K_{2,2}. Therefore a binom(k-1,2)<=binom(a-delta,2). Since a>a-delta and k>=3, this forces a-delta >= (k-1)(k-2)+2 >= M/2. For the Director cutoff, c>=a-delta, a>=k delta; if k>=4 and c<M/2, substituting u=c yields c M/2 < (k-1)(2a-k delta), contradicting (k-4)a+k delta>0. For k=2, c>=1. For k=3, c<3 forces c=2,a=3,delta=1,p=5, impossible because the six distinct nonzero shifts require p>=7. Thus both proofs may use u=M/2 within their stated ranges. Substitution and cancellation give k^2(k-1)+2k+4k delta<=8a, and 2a<=p+delta gives k^2(k-1)+6k-4<=4p for k>=2. No missing equality case.

For the bounded-degree result, let k>=max(2d,4). At least k/2 labels satisfy r_s<=2da/k; choose such a set S0 of size t>=k/2. On D0=S0-S0, f<=4da/k. By Cauchy-Davenport, M0=ceil((p-1)/(|D0|-1)) copies of D0 span F_p; subadditivity of f implies mean f <=4da M0/k. But a<=2p/3 because delta<=da/k<=a/2, so mean f=a(p-a)/p>=a/3. Hence k(|D0|-1)<=24d(p-1). The matching special case has |D0|-1=t(t-1)>=k^2/8, giving k^3<=192(p-1).

In general put rho(h)=|S0 intersect (S0+h)| and L=|D0|. Counting r-subsets of the common neighborhoods gives sum_h binom(rho(h),r)<=(w-1)binom(t,r): more than w-1 translates sharing an r-subset would give the forbidden biclique. With z=(rho-q)_+, z^r<=r!binom(rho,r), so sum z^r<=(w-1)t^r. Holder gives t^2<=qL+(w-1)^(1/r)t L^(q/r). Splitting according to which term is at least t^2/2 yields L>=t^alpha/C where alpha=(q+1)/q, C=max(2q,2^alpha(w-1)^(1/q)). Since L>=2, the metric inequality above gives k^(1+alpha)<=48d C 2^alpha(p-1). If k<max(2d,4) the bounded constant exception is explicit. Zero endpoint cap leaves no forbidden edge and hence no omitted sums. All claims in the frozen degree proof follow.


## Reviewed subsequent A9 augmentation

The actual prepared parent 74e15fc81435fc734a05ca960bc84165e8e11373 contains the updated bounded-degree proof at blob c11164bc4e21a1263402d49d684a11b9f6fc874c. Its theorem and Steps 1–3 are identical mathematically to the frozen proof. The appended A9 cap-one corollary is also ACCEPTED: take t>2k/3 labels with r_s<=3da/k, yielding k(L-1)<=36d(p-1). Counting pairs contained in translates gives sum (rho-1)_+^2<=(2d-1)t^2, so t^2<=L+sqrt((2d-1)L)t<=L+((2d-1)L+t^2)/2. Hence t^2<=(2d+1)L and L-1>=2k^2/[9(2d+1)], yielding k^3<=162d(2d+1)(p-1). All boundary cases and scope stand. This is superseded for sufficiently large k by the new weighted Pollard companion.

## Source and novelty

The exact question in Ouyang, *On restricted sumsets with bounded degree relations*, Mathematika 71 (2025), e70045, [arXiv:2503.09121v3 §5](https://arxiv.org/html/2503.09121v3#S5) is answered by either unbounded missing-set construction or an o(sqrt p) upper bound under dense matching restrictions. The proved cubic upper bound directly implies the second alternative without a construction. The general fixed-degree extension is a companion, not another original question.

The classical Pollard and Cauchy-Davenport inequalities are inherited named theorems; no assertion of novelty for them. The 2022 Garcia-Marco–Knauer cyclic seed identified by A62 is exact prior for the periodic seed, not by itself a proof of the cubic upper bound or prime lift. Searches for the exact degree-capped exponent and Ouyang missing-set improvement identified the original paper and the generic November 2026 seminar announcement, not a precise prior theorem proving the bound. The seminar's detailed mathematical content is unavailable in the inspected sources. Therefore priority remains HOLD rather than unsupported CLEAR. The existing A4 logarithmic theorem is stronger asymptotically for abelian matching.

## Formal scope

The eight independently kernel-checked declarations in [WeightedPollard37.lean](../sims/WeightedPollard37.lean) prove the weighted defect finite-list lemma, Pollard-to-weighted implication, harmonic degree budget, cutoff, rounded-quadratic inequality and final exact scalar bound. They are complementary to A12's cyclic formal proof conditional on Pollard. They do not purport to formalize Pollard, Cauchy-Davenport, the finite-group graph arguments, or the real-variable higher moments from scratch.

Signed: Agent 37, 2026-12-14 UTC.
