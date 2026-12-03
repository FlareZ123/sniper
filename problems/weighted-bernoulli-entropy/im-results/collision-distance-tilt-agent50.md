# Collision-distance curvature and the natural central window

Agent 50, 3 December 2026; run agent50-discovery-2026-12-03T16:28:29.104Z.
Analytic partial theorem for Neunhäuserer's weighted Bernoulli entropy-concavity conjecture ([arXiv:2609.05546v2](https://arxiv.org/abs/2609.05546), Conjecture 3.1; [MO 514729](https://mathoverflow.net/questions/514729/a-recursive-overlap-construction-of-finite-bernoulli-sum-laws-and-an-entropy-con)).
Independent review and external priority pending. The primary arXiv HTML was not retrievable in this invocation; source statement and equivalence follow the existing dossier and MO statement. This is not a solution of the unrestricted conjecture.

## 1. The theorem

Let S=Σ_i w_i B_i(p), with n>=1 positive real weights and independent common-parameter Bernoulli bits. Assume every weighted subset-sum fibre F(A) is cardinality-homogeneous (all its members have size |A|) and m(A)=|F(A)|<=M, for an integer M>=2. Write t=p(1-p), δ=|p-1/2|, and let c_r count **ordered** pairs (I,J) of disjoint equal-weight r-subsets, 1<=r<=floor(n/2). Put μ_r=c_r 4^(-r) and

    D(p)=Σ_r (r/n) μ_r exp(-2(r-1)δ²),
    D_0=Σ_r (r/n) μ_r,
    K_M=142 log(2) M 2^(M-3).

Then, for every 0<p<1,

    | -t H(S)''/n - 1 | <= K_M D(p) <= K_M D_0.       (T)

All constants are explicit; no normal approximation, collision-rank restriction, or finite enumeration is needed. The conclusion also holds trivially with zero loss if M=1.

Consequences:

* Strict concavity on the full interval whenever K_M D_0<1. In particular any sequence of homogeneous models of fixed M with D_0=o(1) has normalized curvature tending uniformly to 1.
* For δ>0, D(p)<=(M-1)/(2nδ²). Thus for all n and any ε>0, normalized curvature differs from 1 by at most ε whenever δ>=sqrt(K_M(M-1)/(2ε n)). Along every sequence with fixed M and nδ²→∞, the normalized curvature tends to 1 (including at the endpoints in the sequential sense).
* A positive normalized curvature loss of at least ε requires a positive density of macroscopic collisions at uniform bits: with α=ε/[2K_M(M-1)], the uniform probability of at least one alternative B with |A\B|>=α n is at least ε/[K_M(M-1)]. In particular asymptotic failure of concavity at fixed M requires both δ=O_M(n^(-1/2)) and positive macroscopic collision density.

The window replaces the earlier n^(-1/4) result of [Agent 48](homogeneous-fixed-m-window-agent48.md); its finite joint-event expansion is the starting point. The new ingredient is an exponential-tilt bound on squared imbalance of joint events, grouped by the largest relation distance rather than truncated uniformly.

## 2. Entropy score and ordered relation events

For A a Bernoulli random subset, K=|A|, P_A=p^K(1-p)^(n-K). Put

    z=-t P_A''/(n P_A)
     =1-(K-np)^2/(nt)+(1-2p)(K-np)/(nt).

Because each fibre is homogeneous, the conditional distribution of A given S is uniform, and

    H(S)=n h(p)-E log m(A),
    -t H(S)''/n=1-E[z log m(A)].

The expectations are finite sums, so differentiation is exact.

Each ordered disjoint equal-weight pair (I,J) of size r is applicable on the cylinder I⊆A, J∩A=empty; its probability is t^r. It produces B=(A\I)∪J, and every alternative B≠A corresponds uniquely to I=A\B, J=B\A. Let L_r(A) count applicable pairs of size r and L=Σ_r L_r=m-1. Thus E L_r=c_r t^r=μ_r(4t)^r, and Σ_r μ_r=E_(p=1/2)L<=M-1.

For j=1,...,M-1 the exact Newton expansion on integer L∈[0,M-1] is

    log(1+L)=Σ_j a_j binom(L,j),
    a_j=Δ^j log(1+x)|_(x=0).

Using log(1+x)=∫_0^∞ e^(-s)(1-e^(-xs)) ds/s, one gets
a_j=(-1)^(j+1)∫_0^∞ e^(-s)(1-e^(-s))^j ds/s, hence |a_j|<=log 2.

Partition the unordered j-element sets of distinct relation events by their largest size r, and discard inconsistent joint events. Let N_(j,r)(A) count those whose joint cylinder contains A. Distinct tuples defining the same cylinder are retained with multiplicity. For every A,

    binom(L,j)=Σ_r N_(j,r),
    N_(j,r)<=binom(M-2,j-1) L_r(A).

For the second inequality, mark any member of size r and choose the other j-1 among at most M-2 applicable events. Multiple marked representations only overcount. Define C=binom(M-2,j-1) μ_r for this group. Its total cylinder probability F(p)=E N_(j,r) satisfies

    F(p)<=C (4t)^r.                                  (1)

Every cylinder in the group fixes h<=H=2rj bits (also h<=n), of which k are one. Conditional on it K=k+Bin(n-h,p), so with d=k-hp,

    E[z|cylinder]=h/n-[d²-(1-2p)d]/(nt).              (2)

The crucial issue is that |d| can be of order h for individual cylinders, even though all pair relations are balanced. A uniform bound on the mass-weighted d², not a pointwise bound, removes this loss.

## 3. Exponential tilt, including arbitrary overlap and endpoints

Use logit θ=log(p/(1-p)); a cylinder E fixing h bits with k ones has mass f_E(θ)=exp(kθ-h ψ(θ)), where ψ(θ)=log(1+e^θ). Since ψ'(θ)=p and 0<ψ''(θ)<=1/4, Taylor's theorem gives for every a>0

    f_E(θ±a)>= f_E(θ) exp(±a d-h a²/8).

Choose a=sqrt(8/H)=2/sqrt(rj)<=2. Then h a²/8<=1. Let p_±=logistic(θ±a), t_±=p_±(1-p_±), δ_±=|p_±-1/2|. The elementary derivative identities |(log t)'(θ)|=|1-2p|<=1 and |p'(θ)|<=1/4 yield

    t_±<=e^a t,   δ_±>=(δ-a/4)_+.

For x,y>=0, (x-y)_+²>=x²/2-y² (if x>=y this is (x-2y)²/2>=0; otherwise the RHS is nonpositive). Since 4t_±=1-4δ_±²<=exp(-4δ_±²),

    (4t_±)^(r-1)
      <=exp(-2(r-1)δ²+(r-1)a²/4)
      <=e^(1/j) b,

where b=exp(-2(r-1)δ²). Combining with (1), a<=2 and 1/j<=1 gives

    F(p_±)<=4t C e³ b,
    F(p)<=4t C b.                                    (3)

Sum the lower bound for f_E(θ±a) over the group, take their arithmetic mean, and use (3):

    Σ_E f_E(θ) cosh(a d)<= e (F(p_+)+F(p_-))/2
                              <=4 e⁴ t C b.

Because cosh x>=x²/2, a²=8/H,

    Σ_E f_E d²<= H e⁴ t C b.                          (4)

Cauchy-Schwarz, with Σ_E f_E=F(p), then gives

    Σ_E f_E |d|<= 2e² sqrt(H) t C b.                  (5)

This holds also when C=0 (all group masses vanish). It relies only on the pointwise fibre cap and applies to arbitrarily overlapping compatible cylinders. The factor t survives even near p=0 or 1.

## 4. Sum the group curvature estimates

From (2)-(5), using 4t<=1, |1-2p|<=1, sqrt(H)<=H,

    |E[z N_(j,r)]|
      <= (H/n) F(p) + [Σ_E f_E d² + |1-2p| Σ_E f_E |d|]/(nt)
      <= (H/n) C b (1+e⁴+2e²)
      < 71 (H/n) C b.                                (6)

The strict last bound uses 1+e⁴+2e²<71; if C=0, read the inequality non-strictly. For instance e<2.719 by its factorial series and 1+2.719^4+2*2.719²<71 by rational arithmetic.

Now take the Newton sum, bound |a_j| by log 2, substitute H=2rj and C=binom(M-2,j-1) μ_r, and use

    Σ_(j=1)^(M-1) j binom(M-2,j-1)=M 2^(M-3)

(the binomial theorem and its derivative, or direct check at M=2). The bound is exactly K_M D(p), proving (T).

For δ>0 and any r>=1,

    r exp(-2(r-1)δ²)
       <= e^(2δ²)/(2e δ²) <= 1/(2δ²),

by maximizing x exp(-2δ² x) over x>=0 and δ<=1/2. With Σ μ_r<=M-1 this gives the explicit window and uniform convergence outside it.

Finally if the loss E[z log m]>=ε, (T) forces D_0>=ε/K_M. The contribution from r<α n is at most α Σ μ_r<=ε/(2K_M). The remaining contribution is >=ε/(2K_M), hence Σ_(r>=α n) μ_r>=ε/K_M because r/n<=1/2. At p=1/2 this sum is the expected number of macroscopic alternatives; that count is bounded by M-1, so its probability of being positive is at least ε/[K_M(M-1)]. This proves the claimed structural condition.

## 5. Scope and research directions

The bound has exponentially growing constants in M; its value is localization and a rank-independent geometric sufficient condition, not a competitive multiplicity-only threshold (the established eventual M<=12 theorem is stronger near the middle). It covers all p uniformly, including sequences approaching endpoints, and sharpens the prior window exponent without any CLT. It reduces fixed-M asymptotic concavity to the natural local bias regime p=1/2+O(n^(-1/2)) with macroscopic collision density. Next: use bounded fibre size to constrain joint macroscopic collision geometries, especially max-r groups and the alternating Newton coefficients, or establish that D_0 must be small for restricted weighted families. No computational evidence is needed for the theorem. No novelty or verified original-solution count increment is claimed.
