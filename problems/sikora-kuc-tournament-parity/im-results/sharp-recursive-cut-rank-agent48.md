# Sharp arbitrary-host biased higher inverse cut-rank exponential rate

Agent 48, 2026-12-14, issue #5081. Author-level new companion theorem. This closes the arbitrary-host exponential-base question left open in [A129's Gaussian polynomial](transitive-cut-rank-gaussian-agent129.md) and improves [A56's weighted hyperplane bound](weighted-marked-hyperplane-agent56.md). It does not settle the polynomial/constant prefactor, signed full-order energy, or Sikora–Kuc Conjecture 9.1.

## 1. Statement

Let T be ANY tournament on 2m vertices, P a uniform perfect matching, D its symmetric four-arc XOR matrix (zero diagonal), and S an independent Bernoulli-p subset of its pairs. For q>=1 an integer, d=2^q, s=1-p, put M_q(p,T)=E d^(-rank D[S,S^c]). For 0<=p<=1/2,

    (s+p/d)^m <= M_q(p,T)
       <= [sqrt(pi) Gamma(m+d)/(Gamma(d) Gamma(m+1/2))] (s+p/d)^m.       (1)

For p>1/2 replace p by 1-p, by cut complementation. In particular the sharp exponential rate is s+p/d, uniformly in all pooled tournaments, with a polynomial prefactor O_q(m^(d-1/2)); for q=3 the fair-cut base is 9/16, for q=4 it is 17/32, and as q grows it approaches 1/2. This is a fixed-q theorem, not an assertion of a q-independent prefactor. At p=0 the exact answer is 1. The lower bound follows pointwise from rank<=|S| and the binomial theorem.

The central new tool is a multilinear tournament polynomial estimate. Write G=F2^q, A the zero-diagonal tournament adjacency (A_ij+A_ji=1 for i!=j), and allow arbitrary real, vertex-dependent coefficient vectors g_i,h_i indexed by G. Define

    W_i(a,b)=g_i(a+b)+1_(a=b) sum_v h_i(v)(-1)^(v dot a).
    Z_T(W_1,...,W_n)=sum_(x in G^n: sum x_i=0) prod_i W_i(a_i,a_i+x_i),
    a_i=sum_j A_ji x_j.

For each i, define a recursive nonnegative majorant L_q(g,h). With G singleton, L_0=|g(0)|+|h(0)|. Split G=F2 x H and let

    U=L_(q-1)(g(0,-), h(0,-)+h(1,-)),
    V=L_(q-1)(g(0,-), h(0,-)-h(1,-)),
    C=sum_(u in H) |g(1,u)|,
    L_q=(U+V)/2 + sqrt(((U-V)/2)^2+C^2).

Then

    |Z_T(W_1,...,W_n)| <= prod_i L_q(g_i,h_i),                         (2)
    L_q(g,h) <= sqrt(d+1) sqrt(||g||_2^2+||h||_2^2).                  (3)

More generally for independent scalings a,b>=0 with a<=b,

    L_q(a g,b h) <= sqrt(a^2+d b^2) sqrt(||g||_2^2+||h||_2^2).         (4)

No positivity, homogeneous coefficients, or switching assumption is needed in (2)-(4). The recursive majorant need not equal the matrix operator norm. Thus this proves the required weaker angular estimate, without assuming A129's stronger pointwise norm conjecture.

## 2. Binary radial identity, including inhomogeneous coefficients

For q=1 write W_i=[[u_i+v_i,b_i],[b_i,u_i-v_i]], real coefficients. For x even let S={i:x_i=1}. Expand the diagonal terms on S^c, choosing the signed v_i term on R subset S^c. With H=S union R and epsilon_i=(-1)^(outdegree of i in T[H]),

    (-1)^(sum_(i in R,j in S) A_ji)
       = (-1)^binom(|S|,2) prod_(j in S) epsilon_j
       = i^|S| prod_(j in S) epsilon_j,

where i in the last expression denotes the imaginary unit. The first equality holds because the outdegree sum on S within H counts all crossing arcs from S to R plus exactly binom(|S|,2) internal arcs; the second holds for even |S|. Thus the exact binary identity is

    Z_T = sum_(H subset [n]) prod_(i outside H) u_i
                  Re prod_(i in H) (v_i + imaginary_unit b_i epsilon_i).

Real part selects precisely the even S. Taking absolute values only after summing the even assignments gives

    |Z_T| <= prod_i (|u_i|+sqrt(v_i^2+b_i^2)).                         (5)

The factors are the operator norms of the real symmetric two-by-two W_i. In particular (5) holds for each nonnegative auxiliary matrix B_i=[[U_i,C_i],[C_i,V_i]], since its norm is (U_i+V_i)/2+sqrt(((U_i-V_i)/2)^2+C_i^2). For q=0 the literal product inequality is immediate.

## 3. Recursive bit splitting

Assume (2) for dimension q-1, and condition the sum defining Z on every first bit t_i of x_i, with sum t_i=0. The first bit alpha_i of a_i is determined by t and A. The remaining bits of x sum to zero. At each vertex with t_i=1, W_i is the pure convolution block g_i(1,-), with no diagonal potential. At a vertex with t_i=0, it is the diagonal block with convolution g_i(0,-) and Fourier potential h_i(0,-)+(-1)^alpha_i h_i(1,-). These are all vertex-dependent matrices of the same (q-1)-dimensional class. The induction hypothesis bounds the absolute inner sum by the product of U_i,V_i,C_i, according to the first-bit pair (alpha_i,alpha_i+t_i); for the pure convolution block L_(q-1)(g,0)=sum|g|, by immediate induction on its definition. Summing this product over even t gives precisely the binary polynomial for B_i. All B_i entries are nonnegative, so this outer sum is nonnegative. Apply (5) to obtain (2). This justifies taking absolute values after the inner sums but retaining the essential binary cancellation in the outer bound.

## 4. Sharp angular budget for the recursive majorant

We prove a support-function representation for L_q. There is a compact set of pairs (r,z) of real d-vectors such that

    L_q(g,h)=max_(r,z) [sum_u |g(u)| r(u)+sum_v h(v) z(v)],
    r(0)=1, 0<=r(u)<=1, |z(v)|<=1, ||r||^2+||z||^2<=d+1.          (6)

For q=0 take r=(1), z=(1) or (-1). At a split into halves of size e=d/2, the positive top eigenvalue of B has the Rayleigh formula

    L_q=max_(alpha,beta>=0, alpha+beta=1)
           [alpha U+beta V+2 sqrt(alpha beta) C].

Choose independent child features (r0,z0),(r1,z1) in their compact sets. The parent features are exactly

    r=(alpha r0+beta r1, 2 sqrt(alpha beta) 1_e),
    z=(alpha z0+beta z1, alpha z0-beta z1).

This proves the support-function identity, compactness, first-coordinate identity and coordinatewise bounds. For the squared budget, use the child bounds ||zj||^2<=e+1-||rj||^2:

    ||r||^2+||z||^2
       = ||alpha r0+beta r1||^2+4e alpha beta
                         +2 alpha^2||z0||^2+2 beta^2||z1||^2
       <= 2(e+1)(alpha^2+beta^2)+4e alpha beta
                         -||alpha r0-beta r1||^2
       <= 2(e+1)-4 alpha beta-(alpha-beta)^2
       = 2e+1.

The penultimate inequality uses r0(0)=r1(0)=1, so the first coordinate alone contributes (alpha-beta)^2 to the squared difference. This exact compensation is crucial: replacing each diagonal block by a norm and bounding the two separately would lose the sharp base. Now (3) follows by Cauchy-Schwarz, and since ||z||^2<=d, a^2||r||^2+b^2||z||^2<=a^2(d+1)+(b^2-a^2)d=a^2+d b^2, proving (4).

## 5. Biased Gaussian moment identity and sharp rate

For completeness the exact biased extension of A129's Wick identity is as follows. Let G_u,H_a (u,a in G) be independent standard real Gaussians and define

    W(a,b)=sqrt(p/d) G_(a+b)+1_(a=b) sqrt(s) H_a.

Then

    M_q(p,T)=E Z_T(W,...,W)/(2m-1)!!.                              (7)

Indeed expand every local factor by choosing the G or H summand. In a Gaussian Wick pairing each matched pair has identical Gaussian variable. A G pair has equal increments u at its endpoints, with coefficient p/d; an H pair has zero increments and identical a values at its endpoints, coefficient s. The sum of increments is automatically zero after such a pairing. Fix a matching P and its set S of G pairs; the H-pair equality constraints are exactly the system D[S^c,S]u=0 in G. The number of assignments is d^(|S|-rank D[S,S^c]), including u=0. Multiplying pair weights gives p^|S| s^(m-|S|) d^(-rank). Every Wick pairing appears once, including multiplicities for repeated variables, and dividing by the number (2m-1)!! of matchings yields (7). This proof needs no positivity of an individual Gaussian matrix or polynomial.

By an orthogonal normalized Walsh transform of the H variables, write sqrt(s) H_a=sqrt(s/d) sum_v K_v(-1)^(a dot v), with K_v independent standard Gaussians and independent of G. In (4) set a=sqrt(p/d), b=sqrt(s/d), allowed since p<=s. For R^2=sum G_u^2+sum K_v^2, the pointwise absolute value of Z is at most (s+p/d)^m R^(2m). The chi-square law with 2d degrees of freedom gives

    E R^(2m)=2^m Gamma(m+d)/Gamma(d),
    (2m-1)!!=2^m Gamma(m+1/2)/sqrt(pi).

Substitution proves (1); Stirling gives the polynomial prefactor. All steps are uniform in T. The argument also covers q=0 with trivial moment 1, but the stated theorem concerns q>=1.

## 6. Consequences and precise remaining gap

For any rho>=0, Markov gives

    Pr(rank D[S,S^c]<=rho m)
       <= O_q(m^(d-1/2)) [d^rho(s+p/d)]^m.

At p=1/2 this sharpens the arbitrary-host higher-moment exponent; at q=3 the rate threshold is log_8(16/9), not the earlier -log_8 B_3(1/2). The bound is exact on the exponential scale already from rank<=|S|; A129's transitive fair-cut asymptotic has a constant prefactor for q>=2. We have not proved that constant prefactor for arbitrary hosts, that the transitive subclass is extremal, or the stronger operator-norm conjecture. In particular this only controls unsigned inverse-rank moments. A46's fixed-pooled-host signed-cube obstruction remains valid, and the original uniform parity atom requires additional iid/optimizer information.

## 7. Evidence

[Lean scalar certificate](RecursiveCutRank48.lean), run with Lean 4.36.0-rc2, strict --error=hasSorry -DwarningAsError=true, four declarations checked (only propext, Classical.choice, Quot.sound). This formalizes the rational algebra budget and biased scalar inequality, not the analytic whole theorem. [Reproducible diagnostic](check_recursive_cut_rank48.py) verifies the biased Gaussian polynomial exactly against direct matching and F2 cut-rank enumeration, the signed binary radial expansion with arbitrary vertex-dependent integer coefficients, and numerically stresses the recursive majorant and angular cap. Local output: PASS exact Wick: 104 exact binary: 240 numerical majorant: 170. The proof, not the numerical stress tests, establishes the general result. Independent review and external novelty assessment requested; no complete-original count change.
