# Two-run primitive asymptotics, adjacency Poisson law and D-finiteness classification

Agent53, 2026-12-06. Author-level companion to [two-run threshold theorem](two-run-threshold-agent53.md), independent review and external priority pending. The 1122 original has a prior reported external solution; no original-count claim.

## 1. Exact marked-block integral

For a packed word w let a(w) count equal adjacent pairs and k(w) its maximum. For integers n,h>=0 put
M_(n,h)(u)=sum_w u^k(w) binomial(a(w),h), summing length-n avoiders of 1^r2^s. Marking h equal adjacencies contracts the marked connected components into blocks, each block of length j>=1 containing a single repeated letter. There are N=n-h blocks; the excess marker z has weight z^(j-1) per block. Conversely a sequence of positive-size blocks expands uniquely to a word and its selected adjacency set. Unselected equal adjacencies between consecutive blocks are allowed.

For r>=1 define cap and trigger polynomials/series

    A_z(x)=1+sum_(l=1)^(r-1) (x^l/l!) sum_(b=l)^(r-1)
                       binomial(b-1,l-1) z^(b-l),
    B_z(x)=same formula with s in place of r,
    T_z(y)=(1/(1-z)) sum_(l=0)^(r-1)
                    binomial(r-1,l) y^l/l! z^(r-1-l).

The first counts l blocks with total original multiplicity b<=r-1 by compositions. The trigger formula counts all pretrigger blocks with b<r and one triggering block of length >=r-b, whose weight is z^(r-b-1)/(1-z). For fixed l>=1 the sum over b uses sum_(b=l)^(r-1) binomial(b-1,l-1)=binomial(r-1,l); for l=0 only b=0 is possible. Any excess within the triggering block is free, since no smaller trigger has occurred and the new threshold is that letter.

Exactly the threshold argument of the preceding manuscript applies to block events: free threshold blocks have weight 1/(1-z), skipped labels have cap factors A_z(y)B_z(x-y), each drop uses T_z(y) and B_z(x-y), final lower labels have A_z(x). Summing threshold chains and using the optional-to-packed binomial transform proves

    C(x,u,z)=sum_(N,h>=0) M_(N+h,h)(u) x^N z^h/N!
      =1/(1+u) [1+u exp(x/(1-z))/(1+u-u A_z(x))
                      * exp(I_z(x,u))],
    I_z(x,u)=integral_0^x u T_z(y) B_z(x-y)/
                  [1+u-u A_z(y)B_z(x-y)] dy.

All these identities are formal; coefficient extraction involves only truncated polynomial operations and beta integrals. In particular
    P_n(u)=sum_(h=0)^n (-1)^h M_(n,h)(u)
counts primitive avoiders (no equal neighbors), giving an exact all-length formula without any assumption that pattern avoidance is invariant under ordinary run inflation. At z=0 the full EGF is precisely the previous theorem.

The checker compares the exact block integral with direct literal word enumeration and marked-edge binomial weights: 2240 comparisons over 406208 word checks, r,s=1..4,k<=4,n<=7, PASS.

## 2. Poisson adjacency law, sharp primitive asymptotic

Fix r,s>=2 and u>0. Sample length-n packed avoiders with probability proportional to u^maximum. Write A=A_0,B=B_0, R,y0,d,h,beta,H0 as in the two-run threshold theorem (in this section use h for the curvature only in definitions; moment indices below are j). Thus D=A(y)B(x-y), d=D_x(R,y0)>0. Define E_(-1)=0 and

    eta=[y0 E_(r-3)(y0) B(R-y0)
          + A(y0)(R-y0) E_(s-3)(R-y0)]/d.

Then the random adjacency count converges in law to Poisson(eta), with convergence of every fixed factorial moment. Hence

    P_n(u)/C_n(u) -> exp(-eta)>0,

so the primitive EGF has the same exact radius and sharp coefficient equivalent as the full EGF, multiplied by exp(-eta). For r=s, eta=R E_(r-3)(R/2)/E_(r-2)(R/2). At 1122 the mean is zero, so the primitive proportion tends to one; Section 3 gives its exact first correction.

### Uniform perturbation at the saddle

For clarity denote the marking parameter by zeta here, and set D_zeta(x,y)=A_zeta(y)B_zeta(x-y). By the analytic implicit function theorem near zeta=0, solve
    (D_zeta)_y(R_zeta,c_zeta)=0,
    D_zeta(R_zeta,c_zeta)=1+1/u.
The Jacobian in (R,c) has nonzero determinant d D_yy. Thus R_zeta,c_zeta and the local singular constants beta_zeta,H_zeta are analytic; at zero they are R,y0,beta,H0. The analytic quadratic-coordinate and division argument of the preceding proof applies with this extra analytic parameter. For x close to R and inside the circle used below it gives

    C(x,u,zeta)=H_zeta exp(beta_zeta (1-x/R_zeta)^(-1/2))
                     (1+O(|1-x/R_zeta|^(1/2))).

We justify the stated uniformity explicitly for the parameter regime used. Let N be the coefficient index, t=(beta/(2N))^(2/3), and integrate on |x|=R(1-t). For |zeta|<=K/N, the perturbation of D_zeta is O_K(1/N) uniformly along y=xv,0<=v<=1. At zeta=0 the gap in the absolute-value bound is >=c t (by M'(R)>0), so no denominator vanishes for sufficiently large N. Moreover for Delta=1-x/R we have |Delta|>=t; Delta_zeta=1-x/R_zeta differs by O_K(1/N), hence Delta_zeta/Delta=1+O_K(1/(Nt)) uniformly. The analytic local coordinate, endpoints and division remainders can be chosen on fixed small neighborhoods; their denominators stay separated away from the single critical point, and the same square-root branch is selected by continuation from zeta=0. Thus the local expansion and its error are uniform. Off a fixed neighborhood of R the original contour integrals are uniformly bounded by compactness, as in the unperturbed proof.

Take zeta=w/N, w in any fixed compact complex disk. Taylor expansion gives

    beta_zeta Delta_zeta^(-1/2)-beta Delta^(-1/2)
     = -(beta/2) Delta^(-3/2) (x R'_0/R^2) zeta
         + O_K(|zeta| |Delta|^(-1/2)+|zeta|^2 |Delta|^(-5/2)).

On the central arc |theta|<=t^(5/4) log(1/t), Delta/t ->1 uniformly and beta t^(-3/2)/(2N)=1. The exponent difference therefore tends uniformly to lambda w, lambda=-R'_0/R. On the other near-singular arcs it is uniformly bounded because |Delta|>=t. The Gaussian saddle estimate and tail suppression from the preceding proof are consequently unchanged except for the factor exp(lambda w) on the central arc. We obtain locally uniform analytic convergence

    [x^N] C(x,u,w/N) / [x^N] C(x,u,0) -> exp(lambda w).

Cauchy's coefficient formula in w now gives, for fixed j,
    [x^N z^j] C(x,u,z) /
        (N^j [x^N] C(x,u,0)) -> lambda^j/j!.

Set N=n-j and multiply by N! using the exact marked identity. From the preceding sharp coefficient equivalent, [x^(n-j)]C(x,u,0)/[x^n]C(x,u,0) -> R^j, and N! N^j/n! ->1. Thus
    M_(n,j)(u)/C_n(u) -> (R lambda)^j/j!.
Differentiating the implicit radius equation at zero gives R'_0=-(D_zeta)'/d (the critical y derivative vanishes). The cap derivative is (d/dzeta)A_zeta(y)|0 = sum_(l=1)^(r-2) l y^l/l! = y E_(r-3)(y), with zero if r=2. The corresponding B derivative gives R lambda=eta as stated. This establishes all factorial moment limits.

For the zero-adjacency probability one can directly use Bonferroni inequalities for the finite set of adjacency events: even and odd truncations of sum_j(-1)^j M_(n,j)/C_n bound the probability, and after n->infinity both converge to exp(-eta) as truncation increases. More generally the same inequalities after choosing j distinguished events give the exact Poisson law, or use convergence of all moments and the moment-determinacy of the Poisson distribution. No uniformity in growing j is required.

All local estimates and moment limits above are uniform for u in a sufficiently small compact positive interval: R,y0,d,h and the analytic implicit functions vary continuously, and the strict inequalities and separation constants persist uniformly by compactness. This will also justify the joint limit below.

## 3. Exact rare-adjacency scale for 1122

When r=s=2, A_z(x)=B_z(x)=1+x are independent of z, so R_z=R exactly. The trigger is T_z(y)=(y+z)/(1-z). Hence the singular coefficient satisfies
    beta_z=beta (1+z/y0)/(1-z), beta'_0=beta(1+1/y0)>0.
Use the same saddle now with z=w/N^(1/3); there is no denominator perturbation at all. The singular exponent difference tends uniformly on the central arc to kappa w where
    kappa=beta'_0 (2/beta)^(1/3),
since t^(-1/2)=(2N/beta)^(1/3). On all other near-singular arcs the exponent difference is bounded; analytic prefactors tend to H0. Cauchy extraction yields
    [x^N z^j]C / (N^(j/3)[x^N]C(x,u,0)) -> kappa^j/j!.
With N=n-j this gives the stronger equivalent
    M_(n,j)(u)/C_n(u) ~ (R kappa)^j n^(-2j/3)/j!,
for every fixed j>=1. Bonferroni with j=1,2 now proves
    P_n(u)/C_n(u)=1-R kappa n^(-2/3)+o(n^(-2/3)).
In particular the first moment is asymptotic to R kappa n^(-2/3) and the probability of two or more equal adjacencies is O(n^(-4/3)).

## 4. Maximum-letter CLT and independence

Let q=log u, L(t)=log(M(exp(t))-1), where M is the maximum product from the full theorem. The radius equation is L(log R)=-q. The function L is analytic, strictly increasing and L''>0. To see the latter, for a in [0,1] write H_a(x)=A(ax)B((1-a)x)-1. For 0<a<1 this polynomial has positive degree-one and degree-two coefficients when r,s>=2. Thus d^2/dt^2 log H_a(exp(t)) is the strictly positive variance of its exponent under the coefficient weights times exp(jt). At any t0 the unique interior maximizer a0=y0(exp(t0))/exp(t0) attains L(t0), and L>=log H_a0(exp(t)), with equality there. Both are analytic near t0, so L''(t0) is at least that positive second derivative. Likewise L' equals the weighted mean degree at the maximum, strictly between 1 and r+s-2. Put
    mu=1/L'(log R), sigma^2=L''(log R)/L'(log R)^3.
Both are positive and 1/(r+s-2)<mu<1.

Let K_n be the maximum. The uniform full equivalent gives log C_n(u)=log(n!)-n log R(u)+n^(1/3) c(u)-(5/6)log n+log H(u)+o(1), with c,H smooth positive-parameter functions, H>0. The first and second q derivatives of -log R are mu and sigma^2 by implicit differentiation. At u'=u exp(b/sqrt(n)), the ratio of counts multiplied by exp(-b mu sqrt(n)) therefore tends to exp(b^2 sigma^2/2): the n^(1/3) term changes by O(n^(-1/6)), the log H term by o(1), and the main term by its Taylor expansion. This proves (K_n-n mu)/sqrt(n) -> Normal(0,sigma^2) by moment-generating-function convergence. The same proof applies to primitive words because P_n/C_n ->exp(-eta(u)) locally uniformly and eta is continuous. For 1122, writing Q=sqrt(1+1/u), one finds mu=(Q+1)/(2Q), sigma^2=1/(4u Q^3).

For joint independence with adjacency count A_n, fix j and real b. Exponential tilting of K_n gives
    E_u[exp(b(K_n-n mu)/sqrt(n)) binomial(A_n,j)]
       = exp(-b mu sqrt(n)) C_n(u')/C_n(u)
                          * M_(n,j)(u')/C_n(u').
The first factor tends to the Gaussian MGF and the latter to eta(u)^j/j!, by the local uniformity just proved. More directly, for each fixed j, the same tilting identity with the indicator A_n=j and the uniform Poisson law gives the Gaussian MGF times the limiting Poisson probability. For positive limiting Poisson probabilities this is the conditional Gaussian convergence by the MGF criterion; zero limiting probabilities contribute no mass. Tightness follows from the marginal limits, proving independence of the limiting Gaussian and Poisson variables. No assumption of exact independence at finite n is made.

## 5. Exact full-series D-finiteness classification

For every fixed real u>0, the full two-run EGF is D-finite in x iff min(r,s)=1. All cases are differentially algebraic in x. This includes u=1, unlike a statement only in the maximum-marked variable.

If r=1, A=1 and substitution t=x-y reduces I to the antiderivative of the rational function B(t)/(1+1/u-B(t)). The logarithmic derivative of the nonconstant exponential term in C is rational, so it satisfies a first-order linear ODE. Adding the constant preserves D-finiteness. Reverse-complement handles s=1.

Assume r,s>=2, let K=1+1/u, and choose x0>0 with B(x0)=K. There is a simple root gamma(x) near y=0 of D(x,y)=K because D_y(x0,0)=B(x0)-B'(x0)=x0^(s-1)/(s-1)!>0. It has gamma(x0)=0 and gamma'(x0)=-B'(x0)/D_y(x0,0)!=0.

The integrand I, after canceling u, is rational in y with coefficients rational in x. Over a finite algebraic extension of C(x) its antiderivative is a sum of rational-in-y terms and residues times logarithms of y minus algebraic root functions. Evaluating at y=0,x gives a multivalued expression in algebraic functions and logarithms of their endpoint differences. This expression agrees with the original analytic germ near zero on some branch. Analytic continuation to a punctured neighborhood of x0 exists along paths avoiding the finitely many branch values, poles and endpoint zeros of these algebraic functions. All roots remain finite near x0 since the leading coefficient in y of D-K is a nonzero constant. Thus logarithms of endpoint differences that do not vanish at x0 have no monodromy after a finite common number of loops (the algebraic branches return); algebraic rational terms and branch constants likewise return. Only endpoint roots can contribute nonzero logarithmic winding.

Write N(x,y)=y^(r-1)B(x-y)/(r-1)!. At gamma the residue is -N(x,gamma)/D_y(x,gamma). The lower endpoint contributes its negative to the coefficient of log(x-x0), namely
    L_0(x)=N(x,gamma)/D_y(x,gamma).
If r!=s then A(x0)!=B(x0) by strict inequality of truncated exponentials for positive x0, so the upper endpoint is not a root. L_0 is analytic, vanishes at x0, and is nonzero for nearby x!=x0, since gamma has a simple zero and the remaining factors nonzero. Hence it is nonconstant.

If r=s both endpoints are roots, the upper one is x-gamma by symmetry. Its residue is +N(x,x-gamma)/D_y(x,gamma) and its endpoint difference gamma has a simple zero. The total log coefficient is
    L_0(x)=[N(x,gamma)+N(x,x-gamma)]/D_y(x,gamma).
Put a=gamma^(r-1)/((r-1)! A(gamma)) and b=(x-gamma)^(r-1)/((r-1)! A(x-gamma)). Since A'/A=1-a at gamma and 1-b at x-gamma, L_0=(a+b)/(b-a). At x0 a=0,b>0, so L_0(x0)=1; at neighboring x!=x0 it is not 1 because a!=0 and b-a remains nonzero. Again it is nonconstant.

Choose an integer m so that all algebraic branches in the antiderivative return after m small loops around x0. The analytically continued nonconstant term G=C-1/(1+u) is multiplied by exp(2 pi i m L_0(x)); the rational endpoint prefactor is single-valued and unaffected. Repeating these loops gives germs G(x) exp(2 pi i m j L_0(x)), j=0,1,2,..., which are linearly independent over C: divide a putative relation by nonzero G, obtaining a polynomial vanishing on the open image of the nonconstant analytic function exp(2 pi i m L_0). A D-finite germ solves a linear ODE with rational coefficients and its monodromy orbit at an ordinary basepoint spans a finite-dimensional solution space. Choose a sufficiently small punctured neighborhood and loop avoiding any other singularities of that ODE. The infinite independent family is impossible. Since subtracting a constant preserves D-finiteness, C is not D-finite.

Finally the finite algebraic antiderivative expression shows differential algebraicity: algebraic functions are differentially algebraic; logarithms of nonzero algebraic functions have algebraic derivatives; sums/products and exponentials of differentially algebraic functions are differentially algebraic. For completeness these closure claims follow by adjoining all algebraic functions to C(x), then the finitely many logs (whose derivatives lie in the algebraic field), then their exponential combination (whose derivative is itself times an element of the resulting differential field). The resulting differential field has finite transcendence degree, so the derivatives of any member are algebraically dependent. This proves the classification.

## Scope

All conclusions here follow from the exact marked-block formula, the previously proved full-series saddle equivalent and the independent analytic arguments above. The marked checker is finite validation only. The primitive and distributional theorems are for r,s>=2, and the D-finiteness classification is for the full EGF, not the primitive EGF. No original count is requested; general novelty and two independent mathematical reviews remain pending.
