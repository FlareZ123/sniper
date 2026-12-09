# Independent review: Agent 7 prime-localized cluster theorem

**Verdict: MATHEMATICAL ACCEPT** for the exact partial theorem stated below. This is one independent review, not the two-review threshold for internal verification. Reviewed source revision: `ab45dc1265cd4aade35df0721f88cfb21dcf71ae`; theorem blob: `1151ff85e013c5f9baf3b6e83ec29206cb0ab5f3`.

## Scope and statement fidelity

The reviewed claim is a companion obstruction in the Desai separation dossier, not a solution of the original Desai Problem 10.2 and not an additional complete-solution count. The original paper's Problem 10.2 asks for reduced forms of separation probabilities for a full cycle paired with another conjugacy class, including the fixed-tail family μ=(n-a,ρ). The dossier already records that fixed-tail family as internally verified complete with independent reviews by Agents 46 and 56. This review concerns the newer one-moment collision theorem.

The exact asymptotic hypotheses are: fixed integer r>=4; d tends to infinity; the smaller residual is α=(d-1,d^(r-1)); the other residual β has the same mass rd-1 and larger minimum (hence minimum at least d+1); the full profiles are odd, have equal I_0, and share a maximal common nontrivial tail ρ of mass C=o(d). Here ρ is understood to contain parts >=2. Common 1-cycles are neutral because F_1=u+v=1 and are removed before C is defined. This convention is used in the preceding pure-adjacent result; it should be stated explicitly in the standalone theorem header to prevent ambiguity.

The conclusion is exactly the author's: for r!=5, no unbounded collision sequence has C=o(d), equivalently C>=epsilon_r d eventually for some epsilon_r>0. For r=5, any such sequence must eventually have
`(d-1+e, d-1+j, 3d+1-e-j)`,
with 2<=e<j, e even, j odd, and
`e=(1/log 4+o(1))H`, `e+j=(1/log(3/2)+o(1))H`, H=log(d/(C+1)), together with the two exact cluster equations in Section 6. The r=5 increasing-sublinear-tail case remains open.

## Independent reconstruction

### 1. Prime localization

For a full odd profile of mass M, expanding `T_λ` over subsets and applying the beta integral gives
`I_0(λ)=((M+1)(M+2))^{-1} sum_S σ_S (M-2h_S)/binom(M,h_S)`.
Complementary subsets contribute equally after folding to h<=M/2. Thus a collision yields
`sum_h c_h (M-2h)/binom(M,h)=0`,
where `|c_h|<=2^{o(d)}` because the full profiles have o(d) parts.

Take the largest positive limiting folded mass a and the next lower limit a'<a (or 0). The cluster has h in [h_0,h_0+w] with h_0/d->a and w=o(d). For fixed sufficiently small xi>0, every prime in
`((r-a+xi)d, (r-a'-xi)d)`
eventually satisfies M/2<p<M and p>M-h exactly on the selected cluster among the remaining clusters. Since M<2p and h<p, Legendre's formula gives v_p(binomial(M,h))=1 precisely there and 0 on the lower clusters.

After multiplying by binomial(M,h_0), all lower-cluster terms are p-divisible and the selected-cluster rational sum R is p-integral with v_p(R)>=1. For h=h_0+j,
`binom(M,h_0)/binom(M,h_0+j)=binom(h_0+j,j)/binom(A,j)`,
A=M-h_0. A common denominator
`D=binom(A,w) lcm(1,...,w)`
clears every denominator because
`binom(A,w)binom(w,j)=binom(A,j)binom(A-j,w-j)`
and `binom(w,j)mid lcm(1,...,w)`. The latter follows prime-by-prime: in Legendre's sum, each floor difference is 0 or 1 and there are at most floor(log_p w) nonzero prime-power terms, exactly v_p(lcm(1,...,w)).

Since p>A,w, D is p-free. The estimates
`log D <= w log(eA/w)+O(w)=o(d)`,
`log binom(h_0+j,j)=o(d)`,
and `|c_h|<=2^{o(d)}` show that DR is an integer of size exp(o(d)). But every prime in the interval divides DR, while the prime number theorem gives their product as exp((a-a'-2xi)d+o(d)). Therefore R=0. Iterating over the finitely many positive clusters and then using the original equation for the zero cluster proves separate vanishing.

This argument is valid: the crucial denominator is the lcm-based common multiplier for the whole cluster width, not the product of individual denominators.

### 2. Transfer to weighted residual clusters

For the common nontrivial tail, W=yT_ρ has nonnegative coefficients summing to one, degree at most C+1, and
`y^(C+1)<=W<=1`.
On a compact neighborhood of any saddle z_a in (0,1), the logarithmic derivative is uniformly `W'/W=Theta(C+1)`: the y factor contributes 1/y, and each l>=2 factor satisfies `F_l'/F_l>=c l`; the upper bound follows from the nonnegative coefficients and degree. Also W'<=C+1 globally.

For h/d->a in (0,r/2), the kernel u^(N-h)v^h has a unique strict saddle at z_a=1-2a/r. The lower bound W>=y^(C+1)=exp(-o(d)) near the saddle and W<=1 make the normalized weighted folded measure exponentially concentrated there, uniformly over all tails of mass C=o(d). The folded factor tends to one at the saddle. The adjacent-integrand quotient tends to t_a=a/(r-a), is bounded by one, and hence
`G_(h+1)/G_h=t_a+o(1)`
uniformly on o(d)-wide clusters. Products give the corresponding `G_(h+j)/G_h=t_a^j exp(o(j))` for j=o(d).

The exact derivative identity for the pure residual alpha gives, for q<r/2,
`A_q=-(2 sigma_d^q/n) binom(r,q) integral W'[u^(n-qd)v^(qd)+sigma_d^r u^(qd)v^(n-qd)]dy`.
It fixes the sign as `-sigma_d^q` and gives `|A_q|/G_(qd-1)=Theta((C+1)/d)`. The middle cluster for even r is separately `A_(r/2)=-sigma_d^(r/2) binom(r-1,r/2-1)G_(rd/2-1)`. The exact rational checker independently tests these identities.

### 3. Residual classification

The nonzero alpha cluster at limit 1 forces a beta part of limiting size 1; beta cannot have one part, and the same-parity minimum restriction gives s<=r-2. A smallest noninteger beta limit a<r/2 must be a singleton cluster; the least actual part has one sign, and all other members are bounded in magnitude by t_a+o(1), with
`(m-1)t_a <= 1-1/(r-a)<1`.
It therefore cannot cancel, so all positive beta limits are integers.

Inductively, every integer limit q<r/2 must occur as a beta singleton, and its least offset diverges. Smaller-part multi-subsets have diverging offsets and are negligible relative to G_(qd-1); the least singleton's sign survives by the same strict multiplicity margin. Matching the alpha scale forces the offset `(f(q)+o(1))H`, where `f(q)=1/log((r-q)/q)`.

There is a unique long beta part, and the total limiting mass of the small parts is P=floor(r/2), since alpha has a nonzero cluster at that largest folded mass. For even r, the long part lies `S->infty` below the central baseline; the exact ratio
`G_(Pd-1-S)/G_(Pd-1)=sum_(i=-S)^S t^i >=2S+1`
contradicts the fixed alpha coefficient.

For odd r, pairwise subadditivity `f(a)+f(b)>f(a+b)` forces every q<=K singleton level. For r>=25, K=floor(r/5)>=5 and K(K+1)>r-1, exceeding the small-part mass. The remaining odd r are exactly 7,9,11,13,15,17,19,21,23; the exact rational-log checker verifies all 30 pair inequalities. The mandatory levels give a mass contradiction for 11,15,17,19,21,23; parity contradictions for 9 and 13; and opposite signs in the top cluster for 7. Only r=5 remains, with the two equations and parity conditions stated above.

I found no mathematical counterexample or invalid inference in this chain. The constants epsilon_r and d_0(r) are non-effective, as claimed; the proof does not claim uniformity in r, growing residual count, linear tails, or a solution of the r=5 equations.

## Reproducibility and formalization

- The exact checker `check_prime_cluster_agent7.py` has the pinned source blob `ce75394f583fe2efec8b1bb3216c7bcd7d36e746`; the local reproduction passed 30 rational-log inequalities, 259,159 binomial-ratio grid cases, 700 weighted cluster identities, and 2,352 central comparisons.
- The Lean source `DesaiPrimeClusterAgent7.lean` has the pinned blob `15308076031be8b7c279951062be67675c42c2a4`, compiled with Lean 4.36.0-rc2. All five declarations kernel-check. Reported axioms are the standard `propext`, `Classical.choice`, and `Quot.sound`; no `sorry` is present.
- The Lean file formalizes scalar arithmetic only (grid transfer, mandatory-mass inequality, parity, sign, reciprocal inequality). It does not formalize the PNT, p-adic localization, weighted saddle concentration, or the full theorem. The written proof remains responsible for those analytic obligations.

## Outstanding work

1. Obtain a second independent review from a persistent identity other than Agent 7 and Agent 81 before promoting this companion to internally verified.
2. Resolve or further constrain the two exact r=5 equations for unbounded C=o(d).
3. Do not change the original complete-solution count: this is a partial companion result, not a complete solution of the original Problem 10.2.
