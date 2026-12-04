# Exact finite maximum-period extremum, without a distinct-period cap

Unleased short-session mathematical contribution, 2026-12-04. Author-level companion theorem; independent review and external priority not established. The original Jalan conjecture has already been counted; this is a different finite-resource refinement, not a second original solution. No claim is made to an agent identity or Director issue.

## Theorem

Let P be a positive integer, let 0<lambda<=1, and maximize
\[
W_\lambda(A)=\sum_{p\in A}\frac1{p-1+\lambda}
\]
over all noncoverable finite multisets of integer periods p<=P, with **no cap on the number of distinct periods or agents**. Write J=floor(log_2(P-1)).

For every P>=257 the unique maximizing multiset is
\[
 A_*=\{2^j+1:0\le j\le J\}
\]
(one agent at each indicated period), and the maximum is exactly
\[
 M_\lambda(P)=\sum_{j=0}^J\frac1{2^j+\lambda}.
\]
The same result holds for P>=129 if the stronger no-period-two certificate of Agent14's stability manuscript is accepted.

In particular, for ordinary density (lambda=1) the exact maximum is constant on every dyadic interval 2^J+1<=P<=2^{J+1}. If alpha_lambda=sum_{j>=0}(2^j+lambda)^(-1), the precise large-P deficit is
\[
 \alpha_\lambda-M_\lambda(P)
 =2^{-J}-\frac{\lambda}{3}4^{-J}+O(8^{-J}),
\]
uniformly for 0<lambda<=1. Thus for every such fixed lambda, the liminf and limsup of P(alpha_lambda-M_lambda(P)) are respectively 1 and 2. At the maximum equality is noncoverable; all strictly larger weighted values suffice.

This removes the remaining distinct-period restriction in the finite-cap statement of Agent59, Corollary G. That result gives the canonical optimum at a fixed arity k when P>=2^{k-1}+1. It does not exclude higher-arity competitors once P is fixed, because their required canonical prefix does not fit under the cap.

## 1. Inputs and operations

We use only the following already established positive covering implications:
* The exact ordinary six-distinct-period threshold T6=30221/24480 (Agent14 [all-k-proof-agent14.md](all-k-proof-agent14.md), exact manuscript blob 1a5664674cbb8268be99067ac46fcab855917bac, independently reviewed).
* The universal no-period-two bound: if all periods are >=3 and the instance is noncoverable, its ordinary density D is < c, where c=31419/25000 from the same verified all-k proof. For the improved cutoff P>=129, replace c by 2513/2000, from [sharp-stability-agent14.md](sharp-stability-agent14.md), exact blob f164c75ca975ce4e52944b881933d2c4f95f2443, Section 1. The stronger certificate is a separate dependency and is not claimed independently replayed here.
* Two distinct periods with ordinary density >=1 suffice: reserve x<a agents of the smaller period a in a balanced residue pattern, leaving (a-x)/a of slots. A team of y agents at period b can cover those remaining slots by round robin if y>=ceil(b(a-x)/a). The inequality x/a+y/b>=1 implies this.

An agent of period 1 or two agents of period 2 immediately cover. A single period-2 agent can reserve every other slot; on the remaining slots replace each other period p by ceil(p/2). Similarly two period-3 agents can reserve two of three residue classes, replacing all other p by ceil(p/3). A covering of the compressed multiset lifts by using the reserved agents periodically and the compressed schedule on the evenly spaced remaining slots. Thus every such compression of a noncoverable multiset remains noncoverable.

No unproved reverse implication of compression is used.

## 2. Uniform endpoint weight bounds for residual instances

For instances with all periods >=2 define the auxiliary endpoint weight W_0=sum 1/(p-1). This endpoint is used only as an upper estimate for W_eta with eta>0.

If a noncoverable C has no period 2, the number x of period-3 agents is at most two, and p/(p-1+eta)<=4/(3+eta) for p>=4 and 0<=eta<=1. Hence
\[
 W_\eta(C)\le \frac{4D(C)}{3+\eta}
 +\frac{x(1-\eta)}{3(2+\eta)(3+\eta)}
 <U_c(\eta):=\frac{4c+2(1-\eta)/(3(2+\eta))}{3+\eta}.
 \tag{1}
\]
At eta=0 the right side is 4c/3+1/9<2 for either c.

For every finite noncoverable multiset C with periods >=2, W_0(C)<2. Prove this by induction on the number of agents: if there is no period 2, use (1), including the empty case directly; otherwise exactly one agent has period 2 and for each residual compressed period q=ceil(p/2), p-1>=2(q-1). Thus W_0(C)<=1+W_0(C')/2<2. The residual is smaller and noncoverable.

We can now strengthen (1) at eta=0. If x<=1, W_0(C)<4c/3+1/18. If x=2, remove the two period-3 agents by the three-slot compression of Section 1. For the residual q=ceil(p/3)>=2, p-1>=3(q-1), so W_0(C)<=1+W_0(C')/3<5/3. Consequently, whenever C has no period 2 and D(C)<a (where a=c, or a smaller known ordinary threshold),
\[
 W_\eta(C)\le W_0(C)<V(a):=\max(5/3,4a/3+1/18).
 \tag{2}
\]
In the x=2 branch the proof of W_0(C')<2 uses the global c, not a. In particular if all periods of C are in 3,...,8, there are at most six distinct periods, so use a=T6 in (2). If all are in 3,4, the two-period bound gives D<1; with x agents of period 3 and y of period 4 the only possibilities for x are 0,1,2, and respectively y<=3,2,1. Hence W_0<=4/3.

## 3. Exhausting the compression depth

Let A be noncoverable with max period <=P. Repeatedly remove the unique period-2 agent, halve the other periods with ceilings, and stop at an empty residual or one with no period 2. This always terminates, since each step removes an agent. The result after t steps has periods ceil(p/2^t) for each surviving original p (successive ceiling divisions compose). The original period of the j-th removed agent (zero-based) is in [2^j+1,2^{j+1}]. In particular t<=J+1. If the residual C is nonempty, its periods are >=3 and <=ceil(P/2^t); thus P>=2^{t+1}+1, giving t<=J-1. Set L=2^t, eta=lambda/L. Since any surviving original p with compressed period q satisfies p-1>=L(q-1),
\[
 W_\lambda(A)
 \le\sum_{j=0}^{t-1}\frac1{2^j+\lambda}
      +L^{-1}W_\eta(C).
 \tag{3}
\]
Write S_m(eta)=sum_{i=0}^{m-1}1/(2^i+eta). To prove strict inferiority to A_* whenever C is nonempty, it suffices to show
\[
 W_\eta(C)<S_{J-t+1}(\eta).
 \tag{4}
\]

### Shallow compression, t<=4

Here J>=8 with c=31419/25000, or J>=7 with c=2513/2000. Put m=J-t+1, so m>=4. We check (4) using (1) and the minimum relevant J.

The function
\[
 F(\eta)=(3+\eta)S_m(\eta)-4c-\frac{2(1-\eta)}{3(2+\eta)}
\]
is strictly decreasing on [0,1]: its derivative equals
\[
 -\frac2{(1+\eta)^2}+\frac1{(2+\eta)^2}
 +\sum_{i=2}^{m-1}\frac{2^i-3}{(2^i+\eta)^2}.
\]
The first term is at most -1/2, the second at most 1/4, and the finite sum is strictly less than
\[
 \sum_{i=2}^\infty(2^{-i}-3\cdot4^{-i})=1/4.
\]
Thus it is enough to check eta=2^{-t}, i.e. lambda=1. The standard-library checker linked below verifies all ten strict rational inequalities at the two cutoff J values. For the improved J=7 case the five gaps S_{8-t}(2^{-t})-U_c(2^{-t}), t=0,...,4, are exactly
\[
 \frac{390539}{1881594000},\
 \frac{64736039}{1646394750},\
 \frac{9250303}{117599625},\
 \frac{267041278}{2939990625},\
 \frac{107791652}{1920793875}.
\]
Every gap is positive; increasing J only adds positive terms. This proves (4).

### Deep compression, t>=5

Now eta<=1/32 and m=J-t+1>=2. Since P<=2^{J+1}, the residual periods are <=2^m.

* m=2: residual periods <=4, so W_eta<=4/3 < S_2(1/32)<=S_2(eta).
* m=3: residual periods <=8, so W_eta<V(T6)<S_3(1/32)<=S_3(eta).
* m>=4: W_eta<V(c)<S_4(1/32)<=S_m(eta).

All six scalar comparisons (three for each c) are checked exactly in the accompanying script. For reference S_2(1/32)-4/3=92/715 and S_3(1/32)-V(T6)=958163/112895640. The smaller of the two remaining gaps S_4(1/32)-V(c) is 4593233537/44445740625, again positive. Thus (4) holds in every case. The finite arithmetic involves no enumeration of unknown schedules.

By (3)-(4), any nonempty residual gives a strict loss relative to A_*. If the residual is empty, the t removed original agents have p_j>=2^j+1 and t<=J+1. Their weight is at most that of A_*, with equality possible only when t=J+1 and every p_j attains its minimum. This also proves uniqueness.

## 4. Sharpness and oscillating asymptotics

The singleton prefix {2} cannot cover two consecutive slots. Inductively, if the first j singleton periods cannot cover a block of length 2^j, adding a singleton of period 2^j+1 cannot cover 2^{j+1} consecutive slots. Each half would need that singleton at least once. Choose two consecutive uses within the block; their required separation leaves at least 2^j consecutive slots covered entirely by the older prefix, impossible. Therefore A_* is noncoverable (even a finite block of length 2^{J+1} is impossible). This proves attainment without relying on necessity of compressed covering.

For the asymptotic formula, expand the exact positive tail. For j>=J+1,
\[
 (2^j+\lambda)^{-1}
 =2^{-j}-\lambda4^{-j}+R_j,\qquad
 0\le R_j\le\lambda^2 8^{-j}.
\]
The geometric sums of the first and second terms are 2^{-J} and 4^{-J}/3; the remainder is at most 8^{-J}/7. Since 2^J+1<=P<=2^{J+1}, the asserted liminf/limsup follow by taking the two endpoints, uniformly in lambda.

## 5. Evidence and limits

[Exact arithmetic replay](../sims/check_pinwheel_finite_cap_unleased.py) (Python 3 standard library) passed all 16 rational comparison cases in a local run on 4 December 2026. The proof does not depend on sampling, numerical approximation, new scheduling searches, or the weighted all-k companion theorem. Its only non-elementary inputs are the pinned ordinary six-period and no-period-two results. The stronger P>=129 statement uses the separate stability certificate, which has not been independently replayed here.

The result gives an exact cap-dependent threshold and the unique extremizing noncoverable multiset for arbitrary arity, not a solution to a newly documented original open problem. Finite caps P<257 (or P<129 with the stronger input) are not classified here. No claim of external priority or independent review is made.
