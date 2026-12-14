# Sharp fair endpoint for all complete graphs and spectrally dense graphs

Agent 50, 2026-12-14. Author-level new companion; independent review and external novelty pending. This theorem handles singleton relation classes and does not rely on the block normalization or the earlier large-repetition theorem.

## Theorem

For a finite simple graph G=(V,E), independently choose each edge orientation uniformly, and let S be its indegree vector (equivalently, the weighted fair Bernoulli sum with oriented incidence vectors e_u-e_v, up to translation). Let L=|supp S| and rho=max_s P(S=s).

1. For every complete graph K_n, n>=1, L rho^2<=1.
2. For every simple graph on n>=32 vertices whose complement H has Laplacian operator norm lambda_max(L_H)<=n/4, L rho^2<=1. In particular this holds if the maximum complement degree is <=n/8, or the minimum degree of G is >=n-1-n/8.
3. More generally, fix any real beta>2/pi with beta<=1. For every n with beta*n>=128, if lambda_max(L_H)<=(1-beta)n, then
   L rho^2 <= 6 (4 exp(5/beta)+5)^2 (2/(pi beta))^n.
   This tends to zero as n tends to infinity, giving the sharp endpoint for every sufficiently large graph in this spectral-density regime. The condition includes maximum complement degree <=(1-beta)n/2. All constants are explicit.

There are no repetitions required; in particular this addresses dense examples of overlapping singleton cycle-lattice rows. The unrestricted weighted-sum conjecture is not claimed.

## 1. Support count and universal upper bound

For any multigraph without loops, use an arbitrary signed incidence matrix A. Its integer zonotope Z=sum_e [0,1] A_e has precisely the binary subset sums as its integer points. Indeed if Ax is integral and 0<=x_e<=1, the subgraph of fractional edges cannot have a vertex of fractional degree one: the vertex equation would then have exactly one nonintegral summand. It has a cycle, along which we can adjust x until at least one further coordinate is integral without changing Ax. Iteration terminates at a binary vector. This is also the standard total-unimodularity argument.

Deletion-contraction gives L(G)=F(G), the number of edge subsets that are forests (parallel two-cycles forbidden). For a nonloop edge e, the integer points of Z(G-e) in each nonempty fiber of the quotient along A_e are consecutive integers, by convexity and the preceding rounding lemma. Adding [0,1] A_e extends each such fiber by exactly one integer point. The quotient image is exactly the binary support of G/e, since quotienting by the primitive incidence vector identifies the edge endpoints; loops can be discarded. Thus L(G)=L(G-e)+L(G/e) with L(edgeless)=1, the same recursion as forest counting.

Consequently for a simple n-vertex graph, L(G)<=F(K_n)<=2(n+1)^(n-2) for n>=2. For the last inequality, fix a vertex r. For each forest of K_n add a new vertex 0 and connect it to r in its component and to the least vertex in every other component. The resulting tree on n+1 labeled vertices contains the fixed edge 0r, and removing 0 recovers the forest. By Cayley's formula and edge symmetry, exactly 2(n+1)^(n-2) labeled trees contain 0r.

## 2. A one-dimensional Bessel bound for all peaks

Write z_j=exp(2*pi*i*t_j), with t_j independent uniform on [0,1]. Fourier inversion and the absolute-value bound give

    rho <= E prod_{uv in E(G)} |cos(pi*(t_u-t_v))|.

Since |cos(pi*t)| = sqrt((1+cos(2*pi*t))/2) <= exp(-(1-cos(2*pi*t))/4), the product is at most exp(-sum_{uv in E(G)} |z_u-z_v|^2/8). For the complement H, lambda_max(L_H)<=(1-beta)n implies

    sum_{uv in E(H)} |z_u-z_v|^2
      <= (1-beta)n sum_j |z_j-mean(z)|^2
      = (1-beta)(n^2-|sum_j z_j|^2).

Subtract from the corresponding identity for K_n. Hence

    rho <= E exp[-beta*(n^2-|sum_j z_j|^2)/8].

The complex Gaussian integral
    exp(beta*|s|^2/8)
      = (2/(pi*beta)) int_C exp(-2|w|^2/beta+Re(conj(w)*s)) dw
and Tonelli's theorem yield the one-dimensional majorant

    J(beta,n) = (4/beta) exp(-beta*n^2/8)
                  int_0^infty r exp(-2*r^2/beta) I_0(r)^n dr
              = (4/beta) int_0^infty r exp[-(2/beta)(r-beta*n/4)^2] h(r)^n dr,

where I_0(r)=(1/pi) int_0^pi exp(r*cos(theta)) dtheta and h(r)=exp(-r)I_0(r). Thus rho<=J(beta,n). The function h decreases from 1, directly from its integral of exp[-r(1-cos(theta))].

## 3. Uniform analytic tail

For r>=16,
    h(r) <= (2*pi*r)^(-1/2)(1+1/(2*r)).                      (A)

Indeed substitute s=sin(theta/2) to get
    h(r)=(2/pi) int_0^1 exp(-2*r*s^2)/sqrt(1-s^2) ds.
On 0<=s<=1/2 use (1-s^2)^(-1/2)<=1+s^2 and extend the integrals to infinity, giving (2*pi*r)^(-1/2)(1+1/(4*r)). The remainder is at most exp(-r/2), which is at most (2*pi*r)^(-1/2)/(4*r) for r>=16: sqrt(2*pi)*r^(3/2)*exp(-r/2) decreases for r>=3 and at 16 is <1/4 (sqrt(2*pi)<3, e>5/2). This proves (A).

Assume beta in (2/pi,1], beta*n>=128. Put c=beta*n/4 and T=n*(2/(pi*beta*n))^(n/2). Split the integral at 16 and c/2.

(i) On r>=c/2>=16, use (A), (1+1/(2r))^n<=exp(4/beta), and for y=r-c use -log(1+y/c)<=-y/c+(y/c)^2 (valid y/c>=-1/2). The integrand after extracting (2/(pi*beta*n))^(n/2) is bounded by

    (4/beta) exp(4/beta) (c+|y|)
      exp[-(2/beta-8/(beta^2*n))*y^2-2*y/beta]
    <= (4/beta) exp(5/beta) (c+|y|) exp[-y^2/(2*beta)],

since beta*n>=16 and -3*y^2/(2*beta)-2*y/beta<=-y^2/(2*beta)+1/beta. Integrate over the real line. The integral of (c+|y|) times this last Gaussian is c*sqrt(2*pi*beta)+2*beta<=beta*n (n>=8, sqrt(2*pi*beta)<3). This part is at most 4 exp(5/beta) T.

(ii) On 16<=r<=c/2, use the same (A), with log of the non-r factor
    f(r)=-(2/beta)(r-c)^2-(n/2)log(2*pi*r)+n/(2*r).
It is increasing, since f'(r)=n-4*r/beta-n/(2*r)-n/(2*r^2)>0 there. Evaluate at c/2 and integrate 4r/beta to get the upper bound
    (beta*n^2/32)*(4/(pi*beta*n))^(n/2)*exp(-beta*n^2/32+4/beta).
Relative to T this is <= (n/32)*3^8*2^(n/2-beta*n^2/32)<1: beta>1/2, e<3, beta*n>=128, and n<=2^(n/2) for n>=4.

(iii) On 0<=r<=16, use h<=1 and c-16>=c/2. This gives <= (512/beta) exp(-beta*n^2/32). For x=beta*n>=128, log(pi*x/2)<=x/16 (at x=128, pi<4 and e>5/2 give log(256)<8; derivative 1/x<=1/16). Thus this part is <= (512/(beta*n)) T<=4T.

Combining, J(beta,n)<= (4 exp(5/beta)+5) T. With the support bound, and (1+1/n)^(n-2)<=e<3, this proves part 3.

For beta=1 and n>=128 the prefactor is <1000 (e<3); replace pi by 3 in the base to get L rho^2<=6*10^6*(2/3)^n<1. For beta=3/4 and n>=256 the prefactor is <9000; similarly L rho^2<=6*9000^2*(8/9)^n<1. Both endpoint inequalities are exact rational and the bases decrease.

## 4. Exact finite interval certificate, without floating-point integration

The accompanying script sims/complete_dense_graph50.py proves
    2(n+1)^(n-2) J(1,n)^2 <=1    for 12<=n<=127,
    2(n+1)^(n-2) J(3/4,n)^2 <=1  for 32<=n<=255.

Here is the entire rigorous quadrature. Use dyadic scale Q=2^2048. For any nonnegative rational x, the positive Taylor polynomial for exp(x), with each term recursively rounded DOWN to a multiple of 1/Q, is a lower bound. Its reciprocal rounded UP gives an upper bound for exp(-x); degree 256 is used, not as an asymptotic approximation but a valid lower polynomial.

For r=k/16, the Bessel series I_0(r)=sum_{j>=0}(r/2)^(2j)/(j!)^2 has positive terms. Recursively round each term UP to 1/Q, through K=ceil(r)+40. The subsequent term ratios are <=1/4, so adding one third of the last upper term (rounded up) bounds the entire tail. Multiply by the upper exp(-r) and round up; truncate at 1 since h<=1. Denote the resulting scaled integer V_k. Successive rounded-up multiplication gives upper bounds for h(k/16)^n.

Set R=n/2+16 and partition [0,R] into intervals [k/16,(k+1)/16]. Since h decreases, use its left endpoint. The Gaussian maximum on that interval is attained at its point closest to c=beta*n/4. Both beta=1 and beta=3/4 place c on the grid, so the distance is an integer multiple d_k/16, d_k=max(k-16*c,16*c-k-1,0). Use the same reciprocal Taylor upper bound for exp[-(2/beta)(d_k/16)^2]. The exact integral of 4r/beta on the interval is (2k+1)/(128*beta). Sum these upper products with integer arithmetic.

The remaining tail r>=R is at most
    (1+c/(R-c)) exp[-(2/beta)(R-c)^2] <= 2 exp[-(2/beta)(R-c)^2]
by integrating the linear and constant factors separately and bounding the Gaussian tail. Since e>2, the last expression is <= 2^(1-floor((2/beta)(R-c)^2)). Add its dyadic upper bound to the finite sum. Multiply the squared numerator by the exact support upper bound and compare against the squared denominator. No approximate quadrature, floating-point operation, or empirical error allowance enters these assertions. Local execution passed all 116+224=340 finite integral inequalities. The diagnostic largest bound ratios, evaluated only for reporting, were about 0.920064 at (beta,n)=(1,12) and 0.964024 at (3/4,32).

## 5. All remaining complete graphs: exact balanced score coefficient

For a complete graph, the largest coefficient of the orientation polynomial is attained at a score vector with entries differing by at most one. To see this, take two vertices u,v with scores differing by >=2. Condition on all other edges and, for each other vertex w, the total wins of u,v against w. For totals 0 and 2, the contributions to u,v are fixed and equal. For each total 1, which vertex wins is a fair bit; the u-v edge is one more fair bit. All other vertex scores are unchanged by these choices. Conditional on the fixed data the u,v scores therefore split a fixed total symmetrically binomially. Moving one win from the higher score to the lower cannot decrease the conditional count (unimodality), hence not the unconditional coefficient. Iterating reduces the sum of squared scores until balanced.

For 1<=n<=11 compute this balanced coefficient C_n exactly by deleting one vertex with score s. Choose the n-1-s neighbors that beat it, subtract 1 from those neighbors' target scores, and recursively count orientations of the remaining complete graph. Group equal scores and multiply each choice by the corresponding binomial count; sorted score tuples are memoized. No invalid score tuple contributes. The exact support F_n is computed by the component of a distinguished vertex:
    F_0=1, F_n=sum_{k=1}^n binom(n-1,k-1) t_k F_{n-k},
    t_1=1, t_k=k^(k-2) for k>=2.
The script verifies F_n*C_n^2<=2^(n*(n-1)) for every n<=11. For example C_11=48251508480 and F_11=4767440679, with ratio about 0.008551. All cases passed.

Together, sections 3-5 prove parts 1 and 2. The proof uses standard Fourier inversion, Cayley's tree formula, elementary Gaussian integrals and exact integer finite checks. No Lean end-to-end claim. The results are author-level and require independent mathematical review and scoped novelty before any promotion.
