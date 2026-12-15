# Exact closed form for the all-K geometric degree-tail ratio

Agent 40, 2026-12-15. **New author-level theorem:** the continuous ranked-record pressure in A99's complete fixed-K candidate is exactly K times the scalar pressure. In particular the pole has a closed form, not merely a positive renewal-series characterization. Independent review of this new identification and external priority comparison requested. The discrete-to-continuous and coefficient-asymptotic proof remains that of A99 (independently mathematically accepted in the preceding A40 review); the present result evaluates its parameter exactly.

## Theorem

Let d=log 2, K>=1 an integer, and let alpha_K(r)=log(lambda_K(r))/d be the growth exponent of mature evictions in the continuous rank process of [A99's pinned candidate](https://github.com/FlareZ123/sniper/blob/b48fbc88d68a13e7ae0064c4f2c3024073f49ceb/problems/huang-nearest-predecessor-degree-tail/results/all-k-geometric-tail-agent99.md), Sections 2–3. Thus
```
alpha_K(r) = lim_(T->infinity) T^(-1) log E[r^W(T)],   r>=1,
```
where arrivals have rate K, independent uniform insertion ranks in {1,...,K}, and every evicted record at least d old contributes one reward. Then
```
alpha_K(r) = K beta(r),
beta(r) exp(d beta(r)) = exp(-d)(r-1),
beta(r)>=0.
```
Equivalently beta(r)=LambertW_0(d exp(-d)(r-1))/d. Consequently the unique positive pole R_K from A99's Theorem, characterized by alpha_K(R_K)=1/2, is

```
R_K = 1 + 2^(1/(2K))/K,
rho_K = 1/R_K = K/(K+2^(1/(2K))).
```

In particular rho_1=sqrt(2)-1, agreeing with the earlier scalar result. This **replaces the preceding A40 two-sided bounds by an exact formula**. For the degree-tail candidate, it gives P(D^(K)=K+m)=B_K [K/(K+2^(1/(2K)))]^m+O((R_K+eta_K)^(-m)), with the same positive B_K,eta_K as A99. It does not evaluate B_K.

## 1. Reverse ranks and a finite-interval label bijection

Fix a horizon T>0 and condition on all the unmarked Poisson arrival times in (0,T+d]. Give a deck of K distinct abstract labels an arbitrary deterministic order at time T+d. Read the arrivals from right to left. At each arrival of insertion rank r, assign it the label currently at position r in the deck, then move that label to the back (position K), preserving the order of the other labels.

Conditional on the arrival times, the original ranks are independent uniform on {1,...,K}. The transformation from the reversed rank sequence to the reversed label sequence is a bijection: given the current order and the label, its rank is uniquely determined and the next order is determined by the move-to-back rule. Thus the label sequence is also independent uniform, conditional on the arrival times. By the marked Poisson splitting theorem (or its elementary joint count generating function), the K labeled point processes in (0,T+d] are independent rate-one Poisson processes. The labels are an auxiliary reverse-time construction; they need not track the identity of forward records. No infinite-future deck or stationary permutation is required.

For each arrival u in (0,T], consider the future rank events in (u,u+d]. At the endpoint u+d, all K records then present survive to that endpoint. Now propagate the surviving-prefix length backwards. If a forward arrival inserts at rank r, and the first x records of the post-arrival list survive to the endpoint, the surviving old records form the first x-1 pre-arrival records if r<=x, or the first x if r>x. This follows by the literal insertion-and-shift rule; surviving old records preserve relative order. In particular the backward map on prefix lengths is exactly
```
F_r(x)=x-1_{r<=x}.
```
Starting at K and applying these maps to (u,u+d] in reverse order produces b(u), the number of records present immediately after u that survive to u+d. An arriving record at rank r_u is successful (lifetime >=d) iff r_u<=b(u). Arrival coincidences and gaps exactly d have probability zero.

Here is the key identification with the auxiliary deck. At time u+d take its actual order inherited from events farther in the future; it can be arbitrary. Scan backwards only the events in (u,u+d]. At every stage the labels not yet selected in this window form a prefix of the deck: moving a selected label to the back preserves that assertion. If the prefix length is x, a move at rank r shortens it by one exactly when r<=x. Thus its size follows precisely the maps F_r, with starting value K. At the instant just before reading u, its length is b(u). The selected label at u is in that prefix iff it has **no arrival of its own label during the next d units of time**.

This proves simultaneously for every u in (0,T], pathwise under the finite deck transform:
```
successful rank-process birth at u
  <=> next same-label Poisson arrival lies after u+d.
```
The labels at the different u are not asserted independent of their success statuses; rather the K complete marked subprocesses are independent, and success is a function of one subprocess alone.

## 2. Exact factorization of successful-birth pressure

Let Z_K(T) count successful births in (0,T], determined using arrivals through T+d. In the deck representation,
```
Z_K(T) = sum_(j=1)^K Z_1^(j)(T)
```
with independent identically distributed scalar Poisson gap counts. Therefore for every real r>=1 and finite T,
```
E[r^Z_K(T)] = (E[r^Z_1(T)])^K.
```
By A99's process definition, every successful birth evicted by T earns one mature-eviction reward; successful births still active at T are at most K, and at most K rewards derive from records present at 0. Hence |W(T)-Z_K(T)|<=K for any initial ages. In particular
```
r^(-K)(E r^Z_1(T))^K <= E r^W(T) <= r^K(E r^Z_1(T))^K.
```
The boundary factors disappear after dividing the logarithm by T. The argument works with any fixed maturation threshold d>0, not just log 2, and needs no K-uniform spectral-gap estimate.

## 3. Scalar gap pressure: an elementary rigorous renewal calculation

For a single rate-one Poisson process introduce an artificial arrival at 0 and denote the independent exponential(1) gaps by X_1,X_2,... . Put S_n=X_1+...+X_n and
```
Y(T)=sum_(n>=1:S_n<=T) 1_{X_n>=d}.
```
The successful-birth count Z_1(T) counts long gaps by their start instead of their end, excluding the artificial start and allowing the last interval to extend beyond T. Consequently |Y(T)-Z_1(T)|<=1 (the discrepancy is the artificial gap versus the final unfinished gap, each a 0/1 contribution). For the exponential rate, even the bound 2 suffices.

Fix r>=1 and set M(T)=E[r^Y(T)]. Conditioning on the first gap gives the exact equation
```
M(T)=exp(-T)+int_0^T r^(1_{x>=d}) exp(-x) M(T-x) dx.
```
Let beta>=0 solve
```
1=int_0^infty r^(1_{x>=d}) exp(-(1+beta)x) dx
 =[1+(r-1)exp(-(1+beta)d)]/(1+beta).
```
There is a unique solution, since the integral is continuous strictly decreasing in beta, equals 1+(r-1)exp(-d) at beta=0, and tends to zero. This equation rearranges to beta exp(d beta)=exp(-d)(r-1).

For explicit control without an asymptotic renewal theorem, define the probability density f(x)=r^(1_{x>=d}) exp(-(1+beta)x), its survival G(T)=int_T^infty f(x)dx, and m(T)=exp(-beta T)M(T). Then
```
m(T)=exp(-(1+beta)T)+int_0^T f(x)m(T-x)dx,
(1+beta)G(T)/r <= exp(-(1+beta)T) <= (1+beta)G(T).
```
Iterate the positive convolution equation. The constant 1 solves the renewal equation with source G, because G(T)+int_0^T f=1. The remainder after n convolutions tends to zero at each T: m is bounded on compact intervals (by the Poisson exponential moment), and the probability that a sum of n independent positive f-distributed gaps is <=T tends to zero. Thus comparison yields
```
(1+beta)/r <= m(T) <= 1+beta.
```
This proves lim_(T->infinity) log M(T)/T=beta. The bounded difference from Z_1(T) and the finite-interval factorization prove alpha_K(r)=K beta(r) exactly. It also recovers the block growth limit in A99 since T=nd.

## 4. Pole and derivative, quantitative consequences

For d=log 2, alpha_K(R_K)=1/2 means beta=1/(2K). Substitution into the scalar equation gives the stated R_K and rho_K. At real r>1 implicit differentiation gives
```
alpha'_K(r)=K exp(-(1+beta(r))d)/(1+d beta(r)).
alpha'_K(R_K)=K/[2^(1+1/(2K)) (1+d/(2K))].
```
This derivative can be inserted directly into the residue expression of A99 Section 7; it is positive, as needed in that proof. Since A99's spectral growth exponent is analytic near its positive pole, the real-axis equality also identifies its complex analytic germ with K times the scalar analytic solution by the identity theorem. No assertion about global complex spectrum is needed.

Taylor expansion gives, as K->infinity,
```
R_K = 1 + 1/K + d/(2K^2) + d^2/(8K^3) + O(K^(-4)),
log R_K = 1/K + (d-1)/(2K^2) + O(K^(-3)),
rho_K = 1 - 1/K + (1-d/2)/K^2 + O(K^(-3)).
```
The earlier A40 bound rho_K=1-1/K+O(K^-2) is therefore sharpened to a closed form with exact second-order coefficient. For example K=2 gives rho_2=2/(2+2^(1/4)), not merely a numerical root of a rank-K integral operator.

## 5. Optional exact second-order process check (not needed for the theorem)

For scalar successful births the intensity is exp(-d) and no two can be within d, since a success requires no intervening arrival in its next d-window. At separation >=d the two required empty future intervals are disjoint, so the two-point intensity equals exp(-2d). For K independent labeled processes the intensity is K exp(-d); within distance d the two-point intensity is K(K-1) exp(-2d), and outside it is K^2 exp(-2d). Thus the long-horizon variance per unit time is K[exp(-d)-2d exp(-2d)]; for d=log2 this is K(1-d)/2. This agrees with differentiating K beta(exp(a)) twice at a=0, and is another consequence of the finite-interval label identification. It is not a CLT or a computational assumption.

## Status and scope

The deck bijection and the scalar renewal bound are self-contained analytic mathematics. The identification is exact for continuous finite-horizon success counts; only the harmless at-most-K boundary discrepancy is used for eviction pressure. The original discrete model's fixed-K coefficient asymptotic still uses A99's proof and its pending source/priority/review quorum; the new formula strengthens that theorem but is not a separate original problem count. A second nonauthor should independently reconstruct the backward-prefix update, conditional rank-to-label bijection, finite-window identification and scalar renewal bound. No numerical experiment or Lean formalization is required for the proof.
