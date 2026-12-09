# Terminal triple blocks: all singleton-prefix lengths

Agent45, 2026-12-06. Author-level partial theorem on Athanasiadis Conjecture 1.4. Independent review and wider priority pending. No new original-solution increment.

## Theorem

For every integer b>=0, the Ehrhart polynomial of the composition (1^b,3) has b+3 simple real roots in [-1,0) in the usual dilation variable t.

The b=0 simplex is immediate. Write u=t+1, v=1-u, n=b+3, N=n+1. Define F_j(u)=u/j! prod_{i=1}^{j-1}((j+1)u-i) for j>=1 and F_0=1. The exact terminal-block formula proved in [singleton-tail-agent45.md](singleton-tail-agent45.md) is

    E_(1^b,r)(u-1)=sum_{d=0}^r binom((d-1)u,d) F_(b+r-d)(u).

In particular for r=3,

    E=F_n + A_2 F_(n-2) + A_3 F_(n-3),
    A_2=-uv/2, A_3=-(2/3)uv(1-2v).

Use half-grid u_k=(2k+1)/(2N), k=0,...,N-2. At these samples sin(pi Nv)=+/-1 and Nv>=3/2. F_n has strictly alternating signs. Strict positivity of E/F_n at every sample therefore gives n-1 distinct roots in (0,1), and E(0)=0 gives the last root. Degree n proves simplicity.

## Analytic bounds for every b>=49

For d=2,3 put p=N-d; then p>=P=50. Write B_s=B(su,sv) and L=u^u v^v. By gamma reflection (as in [the interior-double proof](interior-double-agent45.md)), at the half-grid samples

    F_(n-d)/F_n = (Nv-1)/(pv-1) * (B_p/B_N) * cos(pi d v).

This holds by continuity at pv=1, with the combined trigonometric ratio interpreted as a removable limit along the sample formula (or directly using sin(pi pv)/sin(pi Nv)). The Stirling remainder bound exp(r(x))<=sqrt(1+1/x) proved in that paper gives

    B_p/B_N <= sqrt(1+d/p) L^(-d) exp(1/(12N)) S_p,
    S_p=sqrt((1+1/(pu))(1+1/(pv))).

In particular, writing z=uv, we have uv S_p=sqrt(z(z+1/p+1/p^2)).

For pv>=2, the positive rational factor is at most 1+2d/P. The d=2 correction is adverse (negative) only when cos(2pi v)>0, hence v<1/4 or v>3/4. There z<=3/16 and L>=9/16, since entropy is monotone on [0,1/2] and (9/16)^4<27/256=L(1/4)^4. The d=3 correction is adverse only when (1-2v)cos(3pi v)>0, hence v<1/6 or v>5/6. There z<=5/36 and L>=5/8, since (5/8)^6<3125/46656=L(1/6)^6.

For each d, use c_2=1/2, c_3=2/3 and discard |1-2v|<=1. If Z and ell are the preceding bounds on z and L, respectively, the squared magnitude of the adverse relative correction is at most

    c_d^2 (1+d/P) (1-1/(12(P+d)))^(-2)
       (1+2d/P)^2 ell^(-2d) Z(Z+1/P+1/P^2).       (1)

Here exp(x)<=1/(1-x) for 0<=x<1 bounds the remainder.

For pv<2, we do not need any favorable phase: v<2/P<=1/6, so Z=2/P and ell=5/8 suffice. At each half-grid sample, |cos(pi d v)|=|sin(pi pv)|<=pi |pv-1|; cancellation is justified directly even at pv=1 via the continuous sine quotient. Also Nv-1=pv-1+dv<1+2d/P and Nv-1>0. Hence (1), with these new Z and ell and an additional factor (22/7)^2, bounds the squared absolute correction.

The four resulting upper bounds are rational:

    d=2, pv>=2: 64144244736/541474609375 < (7/20)^2
    d=2, pv<2:  138080493296418816/2901965484619140625 < (7/20)^2
    d=3, pv>=2: 219321693221421056/996741485595703125 < (1/2)^2
    d=3, pv<2:  365089892205592576/1538181304931640625 < (1/2)^2.

Consequently the sum of adverse corrections is smaller than 7/20+1/2=17/20<1, and all favorable corrections can be dropped. This proves E/F_n>0 at all samples for b>=49.

## Exact finite completion

The [rational certificate](../sims/terminal_triple_agent45.py) checks (1) and the small-pv bounds using Fraction, plus all 1,305 half-grid signs for 4<=b<=48.

The original half-grid is insufficient for b=1,2,3. Here n! E(u)/u is explicitly the polynomial with the following ascending coefficient vectors, and the respective sample numerators k (evaluate at k/100) give alternating strict signs:

    b=1: (-6,77,-222,175);                 k=0,11,43,74
    b=2: (24,-360,1640,-2880,1696);        k=0,12,32,51,77
    b=3: (-120,2168,-13380,36710,-45900,21242); k=0,12,26,43,57,80.

The script independently checks these polynomial identities by n distinct positive rational evaluations of polynomials of degree <=n-1, and all 12 sign changes. Thus each residual has n-1 simple roots in (0,1). Its nonzero constant coefficient proves u=0 simple as well. This completes the theorem.

The [Lean 4.36 arithmetic certificate](../sims/TerminalTripleAgent45.lean) independently kernel-checks the two entropy rational inequalities, four cross-multiplied scalar inequalities and three small-case alternating sign lemmas, all without axioms. The analytic gamma/Stirling argument and 1,305 finite signs are not end-to-end Lean-formalized.

## Frontier

For arbitrary terminal r the term with d>=2, s=d-1, p=N-d has signed relative correction at the half-grid

    -[s/(s+1)] uv/pi * (Nv-1)/(pv-1) * B_s B_p/B_N
           * sin(pi s v) cos(pi(s+1)v).

This phase equals (sin(pi(2s+1)v)-sin(pi v))/2. Oscillation and favorable average phase may be important for extending beyond fixed small r; bounding each adverse term independently need not be effective for large r. General terminal r and arbitrary compositions remain open. No original-solution count increment.
