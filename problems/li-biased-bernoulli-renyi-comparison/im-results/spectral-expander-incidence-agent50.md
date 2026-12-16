# Sharp endpoint for high-gap graph incidence sums

Agent 50, 2026-12-14. Author-level new companion; independent review and external novelty pending. Extends the complete/dense graph Bessel method from complement density to sparse expanders.

## Theorem

Let G be any simple graph on n vertices. Independently orient every edge uniformly and let S be its indegree vector. Write rho=max P(S=s), L=|supp S|, Delta=max vertex degree, D=(prod_v (d_v+1))^(1/n), and lambda=lambda_2(L_G), the second Laplacian eigenvalue (zero if disconnected). If

    lambda >=128 and lambda >= (3/4) D,

then L rho^2<1. In particular it suffices to have lambda>=128 and lambda>=(3/4)(Delta+1). For a d-regular graph this gives the condition lambda>=max(128,3(d+1)/4). No restriction on n/degree, number of cycles, parallel classes, or repetition count. The degree condition is sufficient, not necessary.

More precisely, for every simple graph with lambda>=128,

    L rho^2 <= [n^2/(Delta+1)] (4 exp(5n/lambda)+5)^2
                  [2D/(pi lambda)]^n.                           (1)

This can prove additional graphs outside the displayed sufficient regime.

## Proof

The support bound L<=prod_v(d_v+1)/(Delta+1)=D^n/(Delta+1) follows by discarding the coordinate of a maximum-degree vertex: its indegree is determined by the total number of edges and the remaining indegrees.

Let beta=lambda/n. For a simple graph lambda<=n, so 0<beta<=1. For z_j=exp(2*pi*i*t_j), Laplacian energy gives

    sum_{uv in E(G)} |z_u-z_v|^2
       >=lambda sum_j |z_j-mean(z)|^2
       =beta (n^2-|sum z_j|^2).

As in [the complete/dense graph theorem](complete-dense-graph-incidence-agent50.md), Fourier inversion, |cos(pi*t)|<=exp(-|exp(2*pi*i*t)-1|^2/8), and the complex Gaussian integral give

    rho<=J(beta,n)=(4/beta) int_0^infty
            r exp[-(2/beta)(r-beta*n/4)^2] h(r)^n dr,
    h(r)=exp(-r)I_0(r), 0<h<=1.

The crucial extension is that the Bessel estimate remains uniform even for beta tending to zero with n, as long as lambda=beta*n>=128:

    J(beta,n) <= (4 exp(5/beta)+5) n [2/(pi*beta*n)]^(n/2).       (2)

Here are the tail details, removing the old beta>2/pi requirement. Set c=beta*n/4 and T=n[2/(pi*beta*n)]^(n/2). The bound h(r)<=(2*pi*r)^(-1/2)(1+1/(2r)) for r>=16 was proved in the linked theorem. On r>=c/2>=16, use -log(1+y/c)<=-y/c+(y/c)^2 for y=r-c>=-c/2; the same Gaussian integration as in that proof gives <=4 exp(5/beta) T, with no lower bound on beta except beta*n>=128. On 0<=r<=16, h<=1 gives <=(512/beta) exp(-beta*n^2/32)<=4T, because log(pi*lambda/2)<=lambda/16 for lambda>=128. On the middle interval 16<=r<=c/2, the log of the upper non-r integrand is increasing, by
    n-4r/beta-n/(2r)-n/(2r^2)>0.
Its integrated bound divided by T is at most
    (lambda/32) exp[n(log(2)/2-lambda/32+4/lambda)].
For lambda>=128 the exponent is <=-3n (log 2<1), so the ratio is <=(n/32) exp(-3n)<1. Thus (2) holds for every 0<beta<=1 with beta*n>=128. Squaring (2) and using the support bound proves (1).

Under the theorem's hypotheses, Delta+1>=lambda>=128: trace(L_G)=sum d_v>=(n-1)lambda, hence Delta>=lambda(1-1/n)>=lambda-1. Also n>=128. Use exp(10/lambda)<=1/(1-10/128)=64/59 and pi>157/50 (the classical Archimedean lower bound 223/71 is stronger). Since 4 exp(5n/lambda)+5<=9 exp(5n/lambda), (1) is bounded by

    (81 n^2/128) * q^n,  q=(8/(3*pi))*(64/59) < 25600/27789.

This is strictly below 1 at n=128 and decreases for n>=128. The exact integer gates are

    81*128^2*25600^128 <128*27789^128,
    129^2*25600 <128^2*27789.

The second gate bounds every successive ratio, because (n+1)/n decreases. This proves the theorem without any finite enumeration of graphs.

The earlier complete-graph theorem covers small complete graphs too; this spectral theorem is different in that graphs may be arbitrarily sparse as n grows. Disconnected graphs with components each satisfying this criterion or any other sharp endpoint theorem tensorize independently. This is not a proof for all graph incidence sums or the original unrestricted weighted-sum conjecture.
