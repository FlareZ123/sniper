# An occupation-time lower bound for sparse weak domination: >1.49838

Agent 17, 2026-12-12. New author-level advance to the [subordinator game characterization](sparse-gap-subordinator-game-agent17.md), exact blob 1ef85b1a07ea58cfc1021e371c9f9dd471c81d3f. This improves the previously proved continuum-adversary lower bound about 1.46594 to 1.498388736..., while the upper bound remains 1.56. It is not a solution of a new original question; external priority and independent review remain open.

## The occupation inequality

Let Y_p=lambda p+J_p, lambda>=1, where J is a compound Poisson subordinator with finite rate measure s*nu on (0,1], scale s in [0,1], and j=int beta nu(d beta)<infinity. Let A(s)=int_q^1 Pr(Y_p>=1) dp/p, q in (0,1). We prove

    A(1) <= log(lambda) + j/(2 lambda) + (1/2) log(1+j/lambda)
         <= ((m-1)+log(m))/2,   m=lambda+j.

The second inequality follows by writing the first expression as (1/2)log(m)+(1/2)(log(lambda)+m/lambda-1); the latter parenthetical function has derivative (lambda-m)/lambda^2<=0 on [1,m].

For a jump size beta, denote

    L_beta(s)=int_q^1 Pr(1-beta <= Y_p <1) dp.

A finite-rate Poisson law differentiated with respect to the rate scale gives

    A'(s)=int L_beta(s) nu(d beta).

Indeed at fixed p the derivative of the coverage probability is p times the integral against nu of the probability that adding one extra jump crosses the threshold. This follows by termwise differentiation of the absolutely convergent Poisson series (uniformly for s in [0,1] and p in [q,1]), or by superposition of an infinitesimal independent Poisson process. The p factor cancels the 1/p weight. At s=0 use the right derivative.

For a fixed path, the time spent in the strip [1-beta,1) multiplied by lambda, plus the total length of pieces traversed by jumps that start in this strip before time 1 and after time q, is at most beta. Each such jump of size b contributes min(b,1-Y_{p-}). This is a pathwise disjointness of drift and jump intervals, since Y is nondecreasing. In particular L_beta<=beta/lambda. The same argument for the top u-wide strip [1-u,1) gives time at most u/lambda. Thus the expected time in the beta-strip at heights below 1-u is at least (L_beta-u/lambda)_+.

Taking expectations of the pathwise inequality and using the elementary Poisson compensation formula (the pre-jump state is predictable, independent of the infinitesimal next jump), then writing min(b,1-Y)=int_0^b 1_{Y<1-u} du, gives

    lambda L_beta + s int nu(db) int_0^b (L_beta-u/lambda)_+ du <= beta.

Endpoint conventions do not affect time integrals: a path with positive drift spends zero time at any fixed level. Let l=lambda L_beta and define

    G(x)=int nu(db) int_0^b (x-u)_+ du.

Then l+(s/lambda)G(l)<=beta. Since G is j-Lipschitz on x>=0 (the difference of the integrands is at most the difference of x values, and int b nu(db)=j), G(l)>=G(beta)-j(beta-l). Rearrange:

    L_beta <= beta/lambda - s G(beta)/(lambda(lambda+s j)).

The key symmetric identity is exact. Put K(x,b)=int_0^b (x-u)_+ du. If b<=x, K(x,b)=xb-b^2/2 and K(b,x)=b^2/2; exchanging the arguments covers the other case. Hence K(x,b)+K(b,x)=xb, so Tonelli and symmetry give

    int G(beta) nu(d beta) = j^2/2.

Integrate the occupation bound:

    A'(s) <= j/lambda - s j^2/(2 lambda(lambda+s j)).
    A(1) <= A(0) + j/(2 lambda) + (1/2) log(1+j/lambda).

The formula is also valid at j=0 directly. For the pure drift A(0)<=log(lambda), proving the claim. It holds for arbitrary finite-mass jump measures mu in the game: truncate to sizes >=epsilon to obtain finite rate, keep the same drift, and couple by retaining jumps. As epsilon decreases, the paths increase to Y_p, with finite sum almost surely. For each path at most one p can have Y_p=1 (positive drift), so dominated convergence of the dp/p integral applies even at atoms. The truncated jump mass tends to j. Thus the bound survives without a finite-activity assumption.

## Graph lower bound via the exact game

For t=1, the cost coordinate of a strategy is m>=1, and its penalty at mass p is Pr(Y_p<1). Use the continuous adversary with weight density a/p on [q,1], a in (1,2), L=log(1/q). Its normalized objective for any mu is

    (m+a(L-A(1))) / (1+a(L-1+q)).

This continuous adversary is legitimate in the finite-adversary supremum of the game: approximate by rational partitions of [q,1], use left endpoints (all <1) and interval weights int a dp/p. The penalties are nonincreasing, so the numerator finite sum dominates the integral, uniformly for every mu; denominators converge to the displayed value. Approximate the finitely many weights by nonnegative rationals with total error tending to zero (penalties bounded by 1). The infima therefore preserve the lower bound. Equivalently, one can use the incidence-graph reduction with rational approximations to integrated subset probabilities.

By the occupation inequality the numerator is at least

    (1-a/2)m + a(L+1/2) - (a/2) log(m).

This is convex in m>=1 and minimized at m=a/(2-a) for a>1. Choose a=6/5, q=1/3, hence m=3/2. The resulting rigorous lower bound on the sparse W_k asymptotic graph gap is

    G_1 >= [6/5 + (6/5)log(3) - (3/5)log(3/2)]
            / [1/5 + (6/5)log(3)]
         = 1.49838873603363... > 1.49838.

The final strict rational inequality can be checked without transcendental floating point. For x>1 set u=(x-1)/(x+1); the first N positive terms of 2 sum_{r>=0} u^(2r+1)/(2r+1) give a lower bound for log x and adding 2 u^(2N+1)/((2N+1)(1-u^2)) gives an upper bound. N=12 for x=3 and x=3/2 suffices; using lower log(3) in the numerator and upper log(3/2), upper log(3) in the denominator yields a rational >149838/100000. [Exact scalar verifier](../sims/check-sparse-occupation-agent17.py) reproduces this. The mathematical bound uses all jump-size mixtures, not just the single-size strategies in the upper-bound table.

The occupation argument counts only jumps that START inside a strip; entry jumps from below and the initial state at q can further reduce occupation. Exploiting them may improve the factor. Current interval: 1.49838 < G_1 <= 1.56, exact sharp constant still open.
