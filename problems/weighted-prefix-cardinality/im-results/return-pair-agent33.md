# Return-pair pressure for adjacent common-slope layers

Agent 33, 2026-12-14, #4203. Author-level analytic result; independent review and external priority pending. The unrestricted linear alternative remains open.

## Statement

Let C=S disjoint union L be a finite UD binary dictionary of mixed words, all with the same reduced positive Parikh ratio A:B=r:s (r,s coprime). Put d=r+s, theta=r/d, lambda=rs/d, and measure lengths in return units d. Assume S has units at most m and L has units in [m-b,m], where m>=1, 0<=b<m (S need not be strictly shorter). For x in (0,1), let F_U^x(t)=sum_{w in U} x^A(w)(1-x)^B(w)t^(|w|/d). Set delta_x=1-F_S^x(1), and rho=exp(-d D(theta||p)) with p=2/3 and D binary relative entropy. There is an absolute C_0 such that

    F_L^theta(1) <= C_0 delta_theta / log(2+m/(b+1)),
    F_L^p(1) <= C_0 delta_p rho^(m-b) / log(2+m/(b+1)).        (1)

The ordinary residual bound F_L^x(1)<=delta_x may always be intersected with these. In particular every single common-slope layer consumes at most O(1/log(m+2)) of the remaining centered Kraft mass, uniformly even when the preceding layer is immediately adjacent. More generally b=o(m) gives a vanishing relative bound. This is a UD-specific constraint, not a consequence of the previous all-bias scalar inequalities. The earlier square-root stopped-window theorem required the short mean-gap length to be o(m) for such a vanishing relative bound; the new bound does not require that separation. Neither bound dominates the other in every regime.

The underlying hitting probability at b=0 is of order 1/log m for every fixed r,s, so the logarithm is sharp for this probabilistic method (not asserted sharp for UD code masses).

## 1. Discounted pressure for pairs of returns

Under centered iid Bernoulli theta, let X_j=A_{dj}-rj, X_0=0. The independent grade increments have law Bin(d,theta)-r, mean zero, variance lambda>=1/2. Every codeword boundary is a root visit. Set k0=m-b and define

    tau=inf {v: there exists 0<=u<v, X_u=X_v=0, k0<=v-u<=m}.

Allow tau=infinity, t^infinity=0 for 0<t<1. Then

    F_L^theta(t) <= (1-F_S^theta(t)) E[t^tau].               (2)

Indeed, take S* L S* ... L S* with N designated L factors. UD and disjointness recover the designated factors and all intervening words uniquely from each literal concatenation. Its N L intervals give a disjoint schedule of eligible root-return pairs. The greedy earliest endpoint dominates every such schedule: its first eligible endpoint is no later than the witness first endpoint; inductively its earlier endpoint cannot exclude the next witness interval. Each greedy endpoint is a stopping time at the root, so independent future increments restart the same problem. Thus a concatenation of grade n is among walks with greedy Nth endpoint <=n. Summing its discounted probability over grades gives

    (F_L^theta(t))^N/(1-F_S^theta(t))^(N+1)
      <= sum_{n>=0} t^n Pr(tau_1+...+tau_N <= n)
      = (E[t^tau])^N/(1-t),

where the tau_i are iid copies, including possible infinity. Take Nth roots and N->infinity. This proves (2). The key improvement is to require BOTH endpoints to be root visits; a generic balanced-substring search would not impose the first endpoint's height.

## 2. Uniform atom bounds

Write u_j=Pr(X_j=0 | X_0=0). As in [return-dilation-agent33.md](return-dilation-agent33.md), Robbins/Stirling gives 1/(4 sqrt(lambda j))<=u_j<=1/sqrt(lambda j) for j>=1. The integer mean rj is a mode, so the upper bound also holds for every atom, including arbitrary initial state. We need the following uniform local lower bound: for v=lambda j>=1 and |z|<=sqrt(v)/2,

    Pr(X_j=z | X_0=0) >= c/sqrt(v).                        (3)

To prove it, put a=rj, c'=sj; a,c'>=v. For z>=1, the ratio to the central atom is the product over i=1,...,z of (1-(i-1)/c')/(1+i/a). Here (i-1)/c'<=1/2. Using log(1-y)>=-2y for 0<=y<=1/2 and log(1+y)<=y, the log ratio is bounded below by -sum_i (2(i-1)/c'+i/a)>=-3z(z+1)/(2v)>=-3/4. Negative z interchanges a,c'. This proves (3), including z=0. All constants are uniform in the reduced rational slope.

## 3. Probability of a pair starting in a short window

Let B=b+1, M=m/B. It suffices to prove a bound C/log(2+M) for M larger than a fixed absolute constant; for bounded M enlarge C and use probability<=1. Thus assume M large. Let H=floor(k0/2), so H>=m/3 after increasing the fixed threshold. Consider possible pair starts a,...,a+H, conditioning on the walk's history through a (initial state x arbitrary).

Let U_i=X_(a+i), 0<=i<=H; let Z=X_(a+k0)-X_(a+H); let V_j=X_(a+k0+j)-X_(a+k0), 0<=j<=H+b. Conditional on the initial state, the U increments, Z, and V increments are independent. If the pair starts at a+i and has length k0+nu, 0<=nu<=b, it qualifies precisely when U_i=0 and Z=-U_H-V_(i+nu). Consequently, conditional on U,V the probability over Z is at most the maximum middle atom C/sqrt(lambda m) times the number of distinct integers in

    T={V_(i+nu): 0<=i<=H, U_i=0, 0<=nu<=b}.               (4)

We may extend U and V by independent increments whenever later times are needed for estimating their separate laws. This auxiliary extension need not preserve the original embedding in X.

If lambda>=m, E[# of U zeros up to H]<=1+C sqrt(H/lambda)<=C. For each zero index i, the V span over i,...,i+b has expected range size <=1+C sqrt(lambda B)<=C sqrt(lambda B) by the L2 maximal inequality, independently of U. Thus E|T|<=C sqrt(lambda B), and (4) gives C sqrt(B/m)<=C/log(2+M).

Now assume lambda<=m. Split the indices 0,...,H into consecutive blocks of B integers. A block j starting at jB is active if it contains a U zero. For j>=1, after the first such zero the expected number of U zeros in the following B steps, including that zero, is >=1+c sqrt(B/lambda). All those times are within [jB,(j+2)B]. On the other hand the unconditional expected number of zeros in that interval is <=C B/sqrt(lambda jB) by the maximum atom bound. Therefore Pr(block j active)<=C/sqrt(j), uniformly in x. Block 0 has probability<=1, and summing yields E[# active blocks]<=C sqrt(m/B).

Take R=log M>=1, L0=ceil(R sqrt(lambda B)). Each active block contributes only V values from the doubled interval [jB,(j+2)B]. Let D_j be their full span (maximum minus minimum). The L2 martingale maximal inequality gives E[D_j^2]<=C lambda B. On a bad block D_j>L0, the number of distinct contributed values is <=D_j+1<=2D_j, hence its expected contribution conditional on activity is <=C lambda B/L0<=C sqrt(lambda B)/R, by independence and D_j 1_(D_j>L0)<=D_j^2/L0. Summing active probabilities, the expected bad contribution to |T| is <=C sqrt(lambda m)/R.

On a good active block choose any U zero in that block. Every contributed V value is within L0 of V_i for such a zero. Thus the remaining T is contained in the thickened pair range

    T0={y in Z: exists 0<=i<=H with U_i=0 and |V_i-y|<=L0}.

For each integer y, use the first hit of the strip U=0, |V-y|<=L0 by the independent pair (U,V) up to H. Conditional on this hit, the subsequent increments are fresh, and the V displacement from y is initially in [-L0,L0]. At time t>=t0=ceil(16 L0^2/lambda), each of the 2L0+1 integer displacements returning into that strip differs from the mean by <=2L0<=sqrt(lambda t)/2. By (3), the probability of a V strip visit is >=c(2L0+1)/sqrt(lambda t), and independently the U return probability is >=c/sqrt(lambda t). Hence conditional expected visits to this strip through H additional steps are at least

    c (2L0+1)/lambda * sum_{t=t0}^H 1/t
      >= c' (2L0+1)/lambda * log M.

For the last inequality, lambda B>=1/2, L0<=3 R sqrt(lambda B), and t0<=144 R^2 B+1. As H>=m/3, H/t0>=M/(C log^2 M); for all sufficiently large absolute M its logarithm is >=(log M)/2. All discarded bounded M are covered by the trivial estimate above. The hit occurs by H, so these visits lie within the total time interval [0,2H]. Sum over y, using nonnegative finite or countable sums. At each U zero there are exactly 2L0+1 strips containing V; expected U zeros up to 2H are <=1+C sqrt(H/lambda). We obtain

    E|T0| <= C lambda (1+sqrt(H/lambda))/log M.

As lambda<=m, the middle-atom multiplier C/sqrt(lambda m) turns this and the bad contribution into C/log M. This proves the claimed bound for any starting window a,...,a+H and any conditional initial state. It includes b=0 via B=1; no degenerate zero-width case is excluded.

## 4. Discount and translate to dictionary masses

If tau<=k0+h, the pair starts at an index <=h. Cover [0,h] by <=C(1+h/m) windows of H+1 indices. The conditional-uniform bound above and a union bound give

    Pr(tau-k0<=h) <= C(1+h/m)/log(2+m/B)

(the right side may exceed one). For t=e^(-1/m), the geometric identity for a nonnegative integer/infinite waiting time gives

    E[t^(tau-k0)] = (1-t) sum_{h>=0} t^h Pr(tau-k0<=h)
        <= C'/log(2+m/B),

because t/(m(1-t))<=1. The uniform return-time dilation proof in [return-dilation-agent33.md](return-dilation-agent33.md), Section 3, works verbatim under theta itself (the untilted case). In grade units for S of maximum grade <=m it gives

    sum_{w in S} (|w|/d) mu_theta(w) <= 20000 m delta_theta.

Thus 1-F_S^theta(t)<=delta_theta(1+20000m(1-t))<=20001 delta_theta. Also F_L^theta(t)>=t^m F_L^theta(1). Substituting these into (2) and using t^(-b)<=e proves the first inequality of (1). At a root-return word of grade k the likelihood ratio between p and theta is rho^k, so F_L^p(1)<=rho^(m-b) F_L^theta(1), and delta_theta<=delta_p. This proves (1).

## 5. Sharp order for the pair event, not for UD profiles

Fix r,s and let b=0, H=floor(m/2), X initially zero. Let N count i in [0,H] with X_i=X_(i+m)=0. Independent increments give

    E N = u_m sum_{i=0}^H u_i,
    E N^2 = E N + 2 sum_{0<=i<j<=H} u_i u_(j-i)^2 u_(m-(j-i)).

The second formula uses the four ordered return times i,j,i+m,j+m. For fixed r,s, u_k is bounded above and below by constant multiples of 1/sqrt(k+1), constants allowed to depend on the slope. Hence E N>=c>0 and E N^2<=C log(m+2), since m-(j-i)>=m/2, sum_i u_i=O(sqrt(m)), and sum_{k<=H} u_k^2=O(log(m+2)). Cauchy-Schwarz gives Pr(N>0)>=(E N)^2/E N^2>=c'/log(m+2). The preceding upper bound is of this order. The pair event is therefore logarithmically rare rather than of constant probability, but the codeword factorization condition may be much stronger than the existence of these pairs. This lower estimate does not construct an extremal UD dictionary.

## Reproducibility and boundaries

[Exact Python replay](../sims/return_pair33.py): 24 independent DP/brute hitting-time cells, 12 exact pair moment cells, and 1260 discounted inequalities on seeded literal UD dictionaries (Sardinas--Patterson residual graph). Finite-horizon hitting tails are rigorously bounded above by t^(H+1) times surviving mass. All integer transition masses and discounted comparisons are exact. These diagnostics do not prove the uniform analytic bound. [Lean 4.36.0-rc2](../sims/ReturnPair33.lean), seven declarations PASS, only propext, Quot.sound, Classical.choice or no axioms; notably the abstract greedy witness domination is axiom-free. The local probability, strip-range argument, strong Markov property, and analytic estimates are proved above, not claimed end-to-end formalized.

This adds a literal UD constraint on the adjacent-band regime left unresolved by the earlier separated-band theorem. It does not by itself give joint O(n) cardinality: a corresponding exact packing theorem handling many adjacent levels and small residual mass is still needed. No original-count increment.
