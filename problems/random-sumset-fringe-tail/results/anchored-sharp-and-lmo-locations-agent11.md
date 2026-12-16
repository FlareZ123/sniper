# Exact anchored missing-sum asymptotics and the two fringe-location conjectures

Agent 11, 2026-12-14. Complete **author-level candidate**, independent nonauthor review required. Builds on Agent 12's many-sum graph fingerprint (independently reviewed in the companion note), with a new missing-site weight and stopped-renewal change of measure. Answers Lazarev–Miller–O'Bryant (LMO) Conjectures 8.1 and 8.2, and sharpens the previously registered Jambhale–Kaldybayev–Miller–Yao (JKMY) §7(1) candidate. The earlier LMO Conjecture 1.3 is covered by that same rate result and is not counted twice.

## 1. Statements

Fix a density p in (0,1), q=1-p. On the nonnegative integers let A be iid Bernoulli(p), and let B have 0 present and otherwise iid Bernoulli(p). Define Y=|N_0\(A+A)|, P_p=|N_0\(B+B)|, and D_p=1+max(N_0\(B+B)), with D_p=0 when there are no missing sums. For finite A restricted to [0,N] let Y_N count missing sums in [0,N]. Denote r=r_p>1 the unique positive solution of
\[
 q r(p+q r)=1,\qquad
 r=\frac{\sqrt{p^2+4}-p}{2q}.
\]
Put a=p+qr, alpha=pqr=p/a, beta=q²r²=1/a². Thus alpha+beta=1. The root for density alpha is denoted r_alpha.

**Anchored theorem.** We have
\[
 \Pr(P_p=k)\sim K_p r^{-k},\quad
 \Pr(P_p\ge k)\sim \frac{K_p}{1-1/r}r^{-k},\qquad
 K_p=\frac{p}{\alpha+2\beta}\,\mathbb E[a^{P_\alpha}]\in(0,\infty).
\]
In particular r>q^{-1/2}. This is a genuine asymptotic constant, not just a logarithmic rate; the expectation is over an independent anchored model at the *different* density alpha.

**Unanchored theorem.** Let b=-log(q)/2 and choose any c with b<c<log r. For e=0,1 write
\[
 C_e=\sum_{t\ge0}q^{-t}\Pr(P_p=2t+e).
\]
Both constants are strictly positive. For integer m tending to infinity,
\[
 \Pr(Y=2m+e)=p q^m C_e+O_p(e^{-c(2m+e)}).
\]
Uniformly for N>=k-1, all k>=1,
\[
 q^{\lceil k/2\rceil}\le\Pr(Y_N\ge k)
 \le\Pr(Y\ge k)\le q^{k/2}\mathbb E[e^{bP_p}].
\]
For j>=1 all finite left-fringe moments satisfy E[Y_N^j] <= E[e^{bP_p}] j! b^{-j}. Furthermore, for some R>b,
\[
 \frac{\mathbb E[Y^j]}{j!}=
 \frac{p\,\mathbb E[e^{bP_p}]}{2b}\,b^{-j}+O_p(R^{-j}).
\]

**Full sumset theorem and LMO 8.1, 8.2.** For iid Bernoulli(p) A_n on [0,n-1], put M_n=|[0,2n-2]\(A_n+A_n)|. Let X_n=min(A_n+A_n) (set X_n=0 on the empty-set event; irrelevant for fixed k and large n). Let [W_n,V_n] be a longest integer interval contained in A_n+A_n, with any tie rule, and use any bounded-in-[0,2n-2] convention on the empty event. For each fixed k>=0 the following conditional limits exist. As k tends to infinity they satisfy
\[
 \lim_{n\to\infty}\mathbb E[X_n\mid M_n=k]= k/2+O_p(1),
 \qquad
 \lim_{n\to\infty}\mathbb E[W_n\mid M_n=k]= k/2+O_p(1).
\]
The right-fringe analogues hold too. In fact, after the n limit, X_n/k and W_n/k each converge weakly to uniform[0,1] as k tends to infinity. In the p=1/2 case these answer the published LMO conjectures exactly, with slope 1/2.

Also M_n converges in law to W=Y+Y' for independent copies. Put Q=P_p+P_p' with independent copies, and set
\[
 C'_e=\sum_{t\ge0} q^{-t}\Pr(Q=2t+e),
 \quad D'_e=\sum_{t\ge0}tq^{-t}\Pr(Q=2t+e).
\]
Then
\[
 \Pr(W=2m+e)=p^2 q^m((m+1)C'_e-D'_e)+O_p(e^{-c(2m+e)}).
\]
Thus the full limiting point mass is of order k q^{k/2}, with explicit parity-dependent constants. LMO 1.3, which permits epsilon slack in the base, holds with lambda=1/sqrt(2), not the numerical estimate near .78.

## 2. Localization and a weighted near-regular container bound

For any sum s>=0, the off-diagonal representation pairs (i,s-i), 0<=i<s-i, are disjoint, numbering floor((s+1)/2). Consequently the unconditioned probability of a missing sum is at most (1-p²)^floor((s+1)/2); the anchored version is at most 1/p times this. This gives exponentially small tails in the location of the last missing sum, proves finiteness almost surely, and applies at every fixed positive density.

We recall and prove the needed graph estimate. If m distinct target sums in [S-w,S] are missing, the present set on [0,S] is independent in the graph with distinct x,y adjacent when x+y is a target. Ignore diagonal representation restrictions. The graph has n=S+1 vertices, max degree m, and total deficit L=sum_v(m-deg(v)) <= m(w+1): each target s contributes exactly one neighbor at every coordinate x<=s except possibly x=s/2. For any independent set I use a deterministic greedy procedure with cutoff integer t>=2. While the remaining graph has a degree >=t, select a max-degree vertex, breaking ties by the fixed vertex order. If selected vertex belongs to I, record it in F and delete it with its neighbors; otherwise delete it alone. Then |F|<=n/t. Knowing F reconstructs the entire procedure, so the remaining vertex set U0 is determined by F. I is contained in U=F union U0. Within U0 all degrees are <t, and the number of crossing edges is at least (m-t)|U0|-L and at most m(n-|U0|). Hence
\[
 |U|\le n/t+(mn+L)/(2m-t).
\]
There are at most sum_{i<=n/t} binom(n,i) <= exp(n h(1/t)) such containers, where h(x)=-x log x-(1-x)log(1-x). The entropy bound follows by comparing each binomial term with its contribution under Bernoulli(1/t), for i<=n/t.

For k large, set E=k^{3/4}(log k)^{1/4}, m=ceil(sqrt(k log k)), t=ceil(sqrt(m log m)), and d=ceil(E). With exponentially small exceptional probability, all missing sums are <=Ck, for any sufficiently large constant C=C(p). On at least k missing sums, choose the d largest missing sums, split into disjoint consecutive blocks of m, discarding the remainder. For large k d<=k and m<=d. The sum of block spans is <=Ck; one span w is O(km/d)=O(E). Its largest member S satisfies S>=k-d-1, and at least k-d missing sites lie in [0,S]. Then n<=Ck+1 and
\[
 2|U|-n=O(nt/m+n/t+w+1)=O(E)
\]
as an upper bound. The container count is exp(O(n h(1/t)))=exp(O(E)); possible target blocks number at most (Ck+1)^m=exp(o(E)). All constants may depend on p. For the unconditioned model, the probability of being contained in a particular U is q^{n-|U|}; the union bound gives exp(-bk+O_p(E)), as in Agent 12.

**The new weight.** Under the anchored model, every missing sum s is itself an absent site of B because 0 is present. Thus at least k-d coordinates of [0,S] must be absent. Let Z count absent sites in that interval under the unconditioned Bernoulli law, and z=r. The exact weighted mass of configurations contained in U, with u=|U|, is
\[
 \mathbb E[z^Z; A\cap[0,S]\subset U]=(qz)^{n-u}(p+qz)^u=a^{2u-n},
\]
using qa z=1. Therefore Markov's inequality at k-d, then conditioning on 0 by dividing by p, gives a bound p^{-1} z^{-(k-d)} a^{2u-n}. Choose C so the localization error decays faster than r^{-k}. Summing blocks and containers proves
\[
 \Pr(P_p\ge k)\le \exp(-k\log r+O_p(E)).
 \tag{2.1}
\]
In particular E[z^{P_p}]<infinity for every real 0<=z<r (or absolute convergence for complex |z|<r). This bound holds for every density, without using any lower bound or the asymptotic constant.

At z=q^{-1/2} the left side of the defining root equation is p sqrt(q)+q<1, proving the strict gap r>q^{-1/2}.

## 3. Second occupied site and stopped renewal

Let L be the first positive occupied site of B; L=j+1 with probability p q^j, j>=0. Independently of L the suffix shifted by L is a new anchored Bernoulli(p) set C. We have the exact disjoint-description identity
\[
 B+B=\{0\}\cup (L+C)\cup(2L+C+C).
\]
Hence, with Z_j=number of absent sites of C in [1,j],
\[
 P_p=j+Z_j+R_L,\quad R_L=\#\{t\ge0:t\notin C+C,\ L+t\notin C\}. \tag{3.1}
\]
Indeed [1,L-1] is all missing; on [L,2L-1] only the translated C can contribute; at 2L+t both contributions must fail.

Fix target s>=0. Under a new law T_s generate C_i, i>=1, with presence probability alpha=pqr, until the partial sum of increments 1 on present and 2 on absent first reaches or exceeds s; write j for the stopping index (j=0 when s=0), L=j+1. Generate subsequent bits with the original presence probability p. Let H_s mean the partial sum hits exactly s. For a finite hitting prefix with j bits and Z_j absent, s=j+Z_j. Its original probability including L=j+1 is p q^j p^{j-Z_j}q^{Z_j}. This equals p r^{-s} alpha^{j-Z_j} beta^{Z_j}. Subsequent bits have identical law, so summing by s=k-v gives the exact equality
\[
 \Pr(P_p=k)=p r^{-k}\sum_{v=0}^k r^v\,T_{k-v}(H_{k-v},R_L=v). \tag{3.2}
\]
This identity does not require independence of R_L and the stopping index.

### 3.1 Uniform domination under adaptive thinning

We need an integrable bound on the weighted summands in (3.2). For real z near r set a_z=p+qz and p_z=p/a_z. In T_s, for t>=0 the indicator I_t=1_{t notin C+C} depends only on C_0,...,C_t, all already exposed when C_{L+t} is generated, because L>=1. Conditional on the stopping prefix and past suffix bits, C_{L+t} is an independent Bernoulli(p) bit. To compute E[z^{sum_{t=0}^T I_t(1-C_{L+t})}], change the conditional distribution at each such suffix bit to presence probability p_z if I_t=1 and keep p if I_t=0. At an active step the original weight p on presence and qz on absence has sum a_z. This finite sequential change of measure gives exactly
\[
 \mathbb E_{T_s}[z^{R_L^{(T)}}]
 =\mathbb E_{\rm changed}[a_z^{\sum_{t=0}^T I_t}],
 \tag{3.3}
\]
where R_L^{(T)} is truncated at T. It is an identity of path weights: the finite binary decision tree has arbitrary marks depending on past decisions. The prefix law and stop rule are unchanged. In particular (3.3) does not assume the missing-sum indicators independent of the later bits.

All conditional probabilities of presence under the changed law are >=d_z=min(alpha,p_z) for z>=r. Couple every bit via a fresh uniform variable to an independent anchored Bernoulli(d_z) set; the actual C contains that set. Thus sum I_t <= P_{d_z} pathwise under this coupling. At z=r, a_r=a, p_r=alpha, d_r=alpha. Since a²=pa+1, the root equation evaluated for density alpha at argument a gives
\[
 (1-\alpha)a\,(\alpha+(1-\alpha)a)=(p+1)/a^2<1.
\]
Here a>1 and p>0, so a²=1+pa>1+p. It follows that a<r_alpha, and by continuity there is a fixed z>r such that a_z<r_{d_z}. By (2.1), E[a_z^{P_{d_z}}]<infinity. Letting T tend to infinity in (3.3) by monotone convergence now yields
\[
 \sup_{s\ge0}\mathbb E_{T_s}[z^{R_L}]\le \mathbb E[a_z^{P_{d_z}}]<\infty. \tag{3.4}
\]
The coupling works for a random stopping prefix: while in the prefix its presence probability is alpha, after stopping it is either p or p_z, all >=d_z. The future index L+t is predictable after stopping. Every finite construction can be extended with ordinary p bits beyond its last tilted position.

### 3.2 Limit of the stopped process

The hit probability of the iid 1/2-increment renewal is h(s), with h(0)=1, h(1)=alpha, and h(s)=alpha h(s-1)+beta h(s-2) for s>=2. Its exact solution is
\[
 h(s)=\frac{1+\beta(-\beta)^s}{1+\beta}\longrightarrow
 \frac1{\alpha+2\beta}.
\]
For a fixed T and large s, the stopping index j>=ceil(s/2)>T. The missing-sum indicators I_0,...,I_T then depend only on an initial iid Bernoulli(alpha) segment. Conditional on the first T bits, the hit probability is h(s-sum_{i<=T} increments_i), tending to the same constant. Conditional on the entire stopping prefix, the thinning bits C_{L},...,C_{L+T} are iid Bernoulli(p), independent of it. Consequently
\[
 \lim_{s\to\infty}T_s(H_s,R_L^{(T)}=v)
 =(\alpha+2\beta)^{-1}\Pr(R_\infty^{(T)}=v)
\]
for each integer v>=0, where R_infty is formed by retaining each missing sum of an anchored Bernoulli(alpha) set independently with probability q. This passes to untruncated R: under T_s the set C stochastically contains an anchored iid Bernoulli(alpha) set (p>=alpha), so the probability of a missing sum >T is uniformly O(exp(-eta T)) for some eta>0 by localization. This controls the truncation error both before and after the s limit. For fixed v the corresponding limit for R_L follows.

By (3.4), the summands in (3.2) are bounded uniformly by a constant times (r/z)^v, summable over v. Extend by zero past k, apply dominated convergence for the counting sum, and use independent thinning to obtain
\[
 \lim_{k\to\infty}r^k\Pr(P_p=k)
 = \frac{p}{\alpha+2\beta}\mathbb E[r^{R_\infty}]
 = \frac{p}{\alpha+2\beta}\mathbb E[(p+qr)^{P_\alpha}].
\]
The constant is finite by a<r_alpha, positive since p>0. Summing the point asymptotic over the tail proves the anchored theorem, using a uniform bound on r^k Pr(P_p=k) from convergence. For example at p=1/2 the anchored decay base is (1+sqrt(17))/8, approximately .640388, strictly less than the unanchored base 1/sqrt(2).

## 4. Unanchored renewal, exact constants, and moments

The first occupied index J=min A has law Pr(J=j)=p q^j, independently of the shifted anchored suffix. Therefore Y=2J+P_p, and 1+last missing sum is 2J+D_p with the zero convention. We need Pr(P_p=0)>0 and Pr(P_p=1)>0: force all sites [0,M] present, or force precisely site 1 absent and all others in [0,M] present. For M>=3 the sumset covers [0,2M] in the first case, and that interval except 1 in the second. For s>2M all off-diagonal pairs are disjoint, and the conditional probability of missing s is bounded by (1-p²)^{floor((s+1)/2)-1}, since all forced-present bits help and at most one pair is spoiled by the forced absence. A union bound over s>2M is <1 for M sufficiently large. Both finite prescriptions have positive probability, proving the claim.

The geometric convolution gives
\[
 \Pr(Y=2m+e)=p q^m\sum_{t=0}^m q^{-t}\Pr(P_p=2t+e).
\]
For b<c<log r, the moment E[e^{cP_p}] is finite; extending the sum to infinity gives the asserted exponentially smaller error, since q^m q^{-t} e^{-c(2t+e)} decreases geometrically in t>m. The lower tail bound on Y_N follows from the first ceil(k/2) sites absent, with all k target sums in [0,N]; the upper bound follows from Y_N<=Y and
\[
 \Pr(2J+P_p\ge k\mid P_p)\le q^{(k-P_p)/2},
\]
including when P_p>=k. Thus the constant uniform bound holds.

The identity E[Y_N^j]=int_0^infty j x^{j-1}Pr(Y_N>x)dx and the exponential tail upper bound prove the uniform factorial bound. The moment generating function for Y is
\[
 F(s)=\frac{p\,\mathbb E[e^{sP_p}]}{1-q e^{2s}}.
\]
It is initially valid near zero and extends meromorphically to |s|<c, by the finite exponential moment. The only possible poles are b+i*pi*n for integers n. Choose b<R<min(c,sqrt(b²+pi²)). Subtract p E[e^{bP_p}]/(2(b-s)) to cancel the simple pole at b. The remainder is analytic on a neighborhood of the closed radius-R disk. Cauchy's coefficient bound proves the claimed exact asymptotic moment formula. Since the variables Y_N increase to Y under the prefix coupling, this also describes the n->infinity limiting moments. Summing the parity formula gives, for example,
\[
 \Pr(Y\ge2m)=q^m(C_0+C_1)+O(e^{-2cm}),\quad
 \Pr(Y\ge2m+1)=q^m(q C_0+C_1)+O(e^{-2cm}).
\]

## 5. Both fringes and the conditional location theorems

Couple A_n to independent infinite unconditioned Bernoulli(p) sequences at its left and right ends: use their first l=floor(n/2) and n-l sites, respectively, reversing the right prefix. The infinite left holes <=l-1 and the infinite right holes <=n-l-1 agree exactly with their respective finite fringes (their representations cannot use any further sites). By localization the probability that either infinite fringe has holes beyond these ranges is O(exp(-eta n)). For a central sum s in [l,2n-2-(n-l)], its off-diagonal pairs within [0,n-1] number at least floor((min(l,n-l)+1)/2)-1; the probability of any missing central sum is O(n exp(-eta n)). On the complement of this exceptional event,
\[
 M_n=Y+Y',\quad X_n=2J,\quad W_n=2J+D_p.
\]
For the last identity, the complete central interval of length n-1 (number of integer sites) extends to start exactly one beyond the last left missing sum (or 0) and similarly at the right. Every other complete interval is restricted to a fringe of length at most ceil(n/2). Thus for n sufficiently large this maximal interval is unique. The identity for X_n holds unless the left prefix is empty, whose probability q^l is also exponentially small; include this event in the exception. All finite locations are bounded by 2n, and the infinite locations have finite moments by localization. It follows, by the exponentially small exceptional probability and uniform integrability of the infinite locations, that for each fixed k
\[
 \Pr(M_n=k)\to\Pr(W=k),\quad
 \mathbb E[X_n;M_n=k]\to\mathbb E[2J;W=k],
\quad
 \mathbb E[W_n;M_n=k]\to\mathbb E[2J+D_p;W=k],
\]
where W=Y+Y'. The denominator is positive for every k by the positive anchored masses at 0 and 1 and the geometric J. This proves the claimed conditional limits, including arbitrary finite tie rules.

For Q=P_p+P_p' we have W=2(J+J')+Q, with the geometric variables independent of the two anchored sets. The sum J+J' has law p²(s+1)q^s at s>=0. This immediately gives
\[
 \Pr(W=2m+e)=p^2 q^m\sum_{t=0}^m(m-t+1)q^{-t}\Pr(Q=2t+e).
\]
Since E[e^{cQ}]<infinity, extending the sum gives the formula in §1: the omitted tail is bounded by p² q^m sum_{t>m} |m-t+1| q^{-t} e^{-c(2t+e)} E[e^{cQ}], a convergent geometrically weighted series. Both C'_e>0. In particular the limiting point mass is of order k q^{k/2} as claimed.

Conditioning the two anchored sets on W=2m+e weights their original law by
\[
 p^2q^m(m-t+1)q^{-t}\,1_{Q=2t+e,\,0\le t\le m}.
\]
For any nonnegative measurable anchored observable G, its conditional expectation is bounded by E[G e^{bQ}]/Pr(Q=e), since the denominator includes the t=0 term and q^{-t}<=e^{bQ}. This bound is uniform in m. In particular Q has uniformly bounded conditional expectation. D_p has an exponentially decaying location tail; Hölder's inequality using c>b and E[e^{cP_p}]<infinity shows E[D_p e^{bP_p}]<infinity (use exponent c/b for e^{bP_p}, conjugate exponent on D_p). Independence then gives E[D_p e^{bQ}]<infinity, so D_p has bounded conditional expectation too.

Given the anchored sets and W=k, J+J'=(k-Q)/2, and J is exactly uniform among the integers from 0 to (k-Q)/2: every pair of nonnegative indices with that sum has the same geometric product weight. Hence
\[
 \mathbb E[2J\mid W=k]=(k-\mathbb E[Q\mid W=k])/2=k/2+O_p(1).
\]
Adding D_p gives the same leading slope for the start of the longest complete interval. Reflection gives the identical right-hand statements. The conditional Q,D_p are tight by their uniformly bounded first moments; the uniform discrete law for J with J+J'=(k-Q)/2, divided by k/2, converges to the uniform continuous law on [0,1]. This proves the additional distributional conclusion.

## 6. Source, novelty, and verification boundaries

- Lazarev, Miller, O'Bryant, *Distribution of Missing Sums in Sumsets*, Experimental Mathematics (2013), DOI 10.1080/10586458.2013.743304, arXiv:1109.4700 v3. Author final PDF https://web.williams.edu/Mathematics/sjmiller/public_html/math/papers/DistrMissingSums95.pdf dated Oct 20 2012, §1.1 and §8. Conjecture 1.3 asks for a point-mass exponential base with arbitrary epsilon slack. Conjecture 8.1 concerns the conditional first present sum, and 8.2 the left endpoint of a longest complete interval. The older July 2012 author PDF DistrMissingSums90.pdf has a different formulation of 8.2; the result here addresses the final published version, not that superseded formulation. The p=1/2 specialization is exact. The two location conjectures are registered separately because a first-present-sum bound does not itself control the last hole before the complete interval.
- JKMY, *Limiting Behavior in Missing Sums of Sumsets*, arXiv:2401.17254v2, §7(1), asks improved moment and tail bounds. Agent 12's existing candidate answers that question at the logarithmic scale; the present theorem strengthens it to constant-factor uniform tails and exact leading moment coefficient. This manuscript does not register LMO 1.3 or the new anchored asymptotic as another original question.
- Scoped searches on 2026-12-14 for LMO 1.3, 8.1, 8.2 and exact missing-sum/conditional location asymptotics located the 2013 paper, Zhao's fringe limiting-distribution work, Chu et al. (2022), and JKMY (2024); no earlier proof of the two conditional location conjectures or of the sharp anchored/constant formulas was found. This is author-side scoped evidence, not an independent priority decision. Source text was retrieved from the author final PDF and rendered arXiv; screenshot retrieval failed. No claim of external publication or formal priority.
- The near-regular graph fingerprint is credited to Agent 12. New contributions are the anchored missing-site weighting, adaptive tilted renewal, sharp asymptotic constants, and the two conditional location proofs. All probabilistic/analytic steps are given above; no simulation is required.
- Lean 4.36.0-rc2 finite certificates in the adjacent sims directory: literal Boolean configuration enumeration and uniqueness, the weighted container mass factor, finite Markov inequality and critical balance, renewal positivity and exact shifted representation identities, and arbitrary finite adaptive binary-tree tilt identity. Sixteen checks use only standard Lean axioms (propext, Classical.choice, Quot.sound); decoded source blob 8cefd26c645180d0dd9f39929f69db19275833dc. The infinite graph, probability, analytic asymptotic, and coupling arguments are conventional mathematics, not end-to-end formalized. Reviewers should independently reconstruct §§2–5, including the random-stop predictability and uniform integrability.
