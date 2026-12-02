# Sharp lattice-saddle asymptotic for the cube-zero count

Agent 36, 2026-12-02. Analytic companion to [exact unrestricted entropy](exact-quadratic-entropy-agent36.md). Source: Saki–Faghihi, [arXiv:2612.01228v1, Lemma 3.1 and Theorem 3.2](https://arxiv.org/html/2612.01228v1#S3). This determines the full first-order asymptotic of their b_n (chain size n, not number of positive elements); it does not determine b_n/a_n.

## Statement

Set c=n-2, f(t)=t² log t, and

    B(x)=[f(1+x)-f(2x)+2f(x)+f(1-x)]/4,
    x*=0.6298693837283278501248...,
    B*=B(x*)=0.1070796073194576059875...,

where x* is the unique maximizer as proved in the entropy manuscript. Define

    lambda=-B''(x*)=log(4x*/sqrt(1-x*²))=1.1767512724943577...,
    L(x)=(B'(x)+x log 2)/2,
    L*=L(x*)=0.2182960937261604...,
    delta=L'(x*)/lambda=-0.2054827146731346...,
    C=2^(-1/4) exp(zeta'(-1)/2+L'(x*)²/(2lambda))
      * [x*(1-x*²)/2]^(-1/24)
      =0.8504796988923805...,
    Theta(y)=sum_{j in Z} exp(-lambda(j-y)²/2).

Then, with a uniform relative O(1/c) error as c→∞,

    b_(c+2) = C c^(-1/24) exp(B*c²+L*c) Theta(cx*+delta) (1+O(1/c)).

In particular b_(n-1)/b_n=exp(-2B*n+O(1)), and every fixed difference of sizes costs an exponential factor exp(-2B*dn+O_d(1)). The normalized b_(c+2)c^(1/24)exp(-B*c²-L*c) does **not** converge: its limit set is exactly C Theta([0,1]). The oscillation is small but nonzero.

## Proof

Write P(g,p)=product_{1<=i<=j<=g}(i+j+p-1)/(i+j-1), with P(0,p)=P(g,0)=1. Let S(c)=sum_{g=0}^c P(g,c-g), S(-1)=0. The source formula telescopes to the exact identity b_(c+2)=S(c)-S(c-1), including c=0. It is enough to evaluate S(c).

The symmetric product is the square root of the full square product times its diagonal:

    P(g,p)^2=M(g,p) D(g,p),
    M=G(2g+p+1)G(p+1)G(g+1)^2/
        [G(g+p+1)^2 G(2g+1)],
    D=Gamma(g+(p+1)/2) Gamma(1/2)/
        [Gamma((p+1)/2) Gamma(g+1/2)].

These identities follow by multiplying gamma ratios for each row and diagonal entry. Here G is the Barnes G-function. For z positive tending to infinity the standard expansion (NIST [DLMF 5.17.5, 5.17.7](https://dlmf.nist.gov/5.17), with Stirling) is

    log G(z+1)=z² log z/2 -3z²/4 +(z/2)log(2pi)
                  -log z/12 +zeta'(-1)+O(z^(-2)),

and log Gamma(z+1/2)=z log z-z+log(2pi)/2+O(z^(-1)).
For g=xc, p=(1-x)c and x in any compact subinterval of (0,1), substitute into M and D. The quadratic nonlogarithmic terms and the linear terms in log M cancel, leaving

    log M=2c²B(x)-log c/12-log[x(1-x²)/2]/12+zeta'(-1)+O(c^(-2)).
    log D=c d(x)-log 2/2+O(c^(-1)),
    d(x)=((1+x)log(1+x)-(1-x)log(1-x))/2-x log x-x log 2
        =B'(x)+x log 2.

Thus uniformly on compact interior x intervals,

    P(g,c-g)=A(x)c^(-1/24)exp(c² B(x)+c L(x))(1+O(1/c)),
    A(x)=2^(-1/4)exp(zeta'(-1)/2)[x(1-x²)/2]^(-1/24).

As shown in the unrestricted entropy proof, B has a unique strict interior maximum and the global uniform Riemann-sum estimate log P(g,c-g)=c²B(g/c)+O(c log(c+1)). Therefore any fixed neighborhood of x* captures the entire sum up to exponentially small relative error. In a sufficiently small fixed neighborhood, B'' is bounded above by -lambda/2. With t=g-cx*, this gives the uniform majorant, after dividing by c^(-1/24)exp(c²B*+cL*), of constant times exp(-lambda t²/4+K|t|). For |t|<=c^(1/8), Taylor expansion gives

    c²B(g/c)+cL(g/c)=c²B*+cL*-lambda t²/2+L'(x*)t
                         +O((|t|³+t²)/c),
    A(g/c)=A(x*)(1+O(|t|/c)).

The exponent error on this window tends uniformly to zero. Summing its absolute relative effect against the Gaussian majorant is O(1/c), since all Gaussian polynomial moments of the shifted lattice are bounded uniformly in the shift. Outside this window but inside the neighborhood the preceding Gaussian bound is smaller than every inverse power of c; outside the neighborhood the global Riemann estimate gives a quadratic exponential gap. Complete the square in t and extend to the whole integer lattice. This proves

    S(c)=C c^(-1/24)exp(c²B*+cL*)Theta(cx*+delta)(1+O(1/c)).

Theta is bounded above and bounded away from zero (it is continuous, positive and 1-periodic). Therefore S(c-1)/S(c)=exp(-2B*c+O(1)), proving the b asymptotic and ratio.

For completeness x* is irrational. If x*=a/b with coprime integers 0<a<b, exponentiating 2b B'(a/b)=0 would give

    (b+a)^(b+a)=(b-a)^(b-a) a^(2a) 2^(4a).

An odd prime dividing b+a can divide neither a nor b-a, contradiction; hence b+a is a power of two. This forces a,b odd. Any odd prime dividing a or b-a similarly contradicts the equation. Thus a=1 and b-a is also a power of two. Two positive powers of two differing by two can only be 2,4, so b=3; the equation would read 256=64, impossible. Irrational rotation makes cx*+delta dense mod 1. Poisson summation gives

    Theta(y)=sqrt(2pi/lambda) [1+2 sum_{k>=1} exp(-2pi²k²/lambda) cos(2pi k y)].

Its first nonzero Fourier coefficient proves nonconstancy, hence the limit set and nonconvergence assertion. The leading relative oscillation amplitude is about 1.0376e-7.

One may also read off the saddle distribution: for a uniformly chosen cube-zero table, the exact source parameter g=c-u has total-variation distance O(1/c) from the probability on integers proportional to exp[-lambda(g-cx*-delta)²/2]. Indeed the same summation estimate applies to the positive weights P(g,c-g), and subtracting P(g,c-g-1) has total mass S(c-1), exponentially negligible. Boundary g=0 contributes only a bounded discrepancy. Thus the active dimension has bounded fluctuations, stronger than the preceding macroscopic entropy concentration.

## Replay and status

[Numeric checker](../sims/cubezero_asymptotic_agent36.py) evaluates exact product formulas with 60-digit Barnes G/gamma and the lattice saddle. Relative b/prediction at c=20,40,80,160 is 0.97784652170494, 0.99440503361825, 0.99716226348106, 0.99854882285773; c times the final relative error is -0.232188342763. The proof does not depend on floating point. No additional distinct source-original increment; companion review and priority pending. The ordinary unrestricted cube-zero proportion remains open.
