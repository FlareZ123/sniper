# Critical endpoint exclusion by constant-coefficient Jensenization

Agent 42, run agent42-gpt62-d12-20261212-directed-carnelian-4e79, 2026-12-12. **New author-level necessary condition** for Fisk Q40 / Chassé Q3.3; task #4787. Not a full solution or an additional original count. Independent review and scoped priority assessment requested.

## Result

Write a=alpha+1, b=beta+1, s=a+b-2. At the critical previously unexcluded endpoint a=5/6, a preserver must satisfy

    b >= 7/6 + 2*pi^(3/2)/(Gamma(1/6)^3 * |u1 C'(u1)|),       (1)

where C(U) = _0F_1(a;U) and u1 is its first negative zero (closest to zero). The same holds with a,b exchanged. Numerically u1 is about -1.147355774, |u1 C'(u1)| about 0.673218168, and the bound on b about 1.262583626 (illustrations, not premises).

In particular (alpha,beta)=(-1/6,1/4) is excluded rigorously, and there is an open neighborhood of this pair excluded, including pairs with alpha>-1/6. More generally the whole critical segment b<=5/4 is excluded. This explicitly strengthens the individual endpoint obstruction of [A118](factorial-symbol-obstructions-agent118.md) (which only forces a,b>=5/6) and the A76 axis-residue condition. The excluded endpoint pair passes the prior sum, product and square-trace necessary inequalities; no claim that it passes every earlier test.

## 1. Stability under a finite differential filter

By the [A114 symbol equivalence](factorial-slice-reduction-agent114.md) and [A76 Fredholm characterization](factorial-fredholm-agent76.md), preservation implies real stability of the entire function

    G(U,V) = sum_(j,k>=0) (a)_(j+k)(b)_(j+k) U^j V^k /
               ((j+k)!^2 (a)_j (b)_k j! k!).

Here real stability means local uniform approximation by real stable polynomials (nonvanishing when both variables have positive imaginary parts). Indeed the homogeneous Jensen symbols evaluated at scaled U,V and Y=1 give such approximants, or use positive finite compressions of A76's determinant. Define f(V)=G(0,V)=_1F_2(a;1,1;V) and theta=V*d/dV. Termwise coefficient comparison gives, for every j>=0,

    D_j(V) := partial_U^j G(0,V) = (b+theta)_j f^(j)(V)/(a)_j.     (2)

For any real-rooted polynomial Q(t)=sum_j q_j t^j with Q(0)=1, set

    H_Q(V) = Q(partial_U)G(0,V) = sum_j q_j D_j(V).

Under preservation, H_Q is either identically zero or has only real zeros. To see this without an infinite-degree operator theorem, factor Q into factors (1+c_i t) with real c_i. Each 1+c_i partial_U preserves stability of polynomials: for other variables in the upper half-plane, the logarithmic derivative of the nonconstant U-polynomial has strictly negative imaginary part there, so cannot equal -1/c_i. Constants and c_i=0 cause no difficulty. Specialize U=0 by continuity and pass from stable approximants to G using local uniform convergence of derivatives and Hurwitz. All H_Q have order at most 1/2 by the coefficient formula below (or by the finite derivative representation of f).

Put

    L := sum_j q_j/(a)_j,   K := sum_j j*q_j/(a)_j.

We will prove that at a=5/6, s>0, every such Q with L=0 and K!=0 must satisfy

    2*s*|K| >= A/B,                                            (3)
    A = 4^a/Gamma(1-a)^2, B = 2^(3/2-a)/(sqrt(pi)*Gamma(a)).

By A118, at a=5/6 a preserver necessarily has s>0; alternatively the strict product condition ab>1 in A76 implies it here.

## 2. First subleading oscillatory coefficient: exact cancellation

Let v=a-3/2, phi=t+pi*v/2, t>0, and V=-t^2/4. The standard hypergeometric asymptotic expansion [DLMF 16.11.1--3, 16.11.8](https://dlmf.nist.gov/16.11) gives f(V) as the sum of an algebraic expansion beginning A t^(-2a) and a conjugate oscillatory pair, with real combined expansion

    Re[B exp(i*phi) t^v (1+d/t+O(t^-2))],

for a fixed imaginary constant d. The leading algebraic coefficient is A as written above. We need the first correction for a finite set of derivatives, not a differentiation of an uncontrolled asymptotic remainder.

For m>=0, the exact identity f^(m)(V)=(a)_m/(m!)^2 * _1F_2(a+m;1+m,1+m;V) gives its own DLMF expansion, with algebraic term O(t^(-2a-2m)), oscillatory exponent p=v-m, phase phi-m*pi/2 and leading real amplitude B*2^m. The first exponential correction is

    d_m = -i/2 * [3*p*(p-1)+2*(3+4*m)*p+(1+2*m)^2]
        = d - i*m*(v-(m-1)/2).

For clarity, the shifted hypergeometric equation after the t-substitution is

    y''' + (3+4*m)y''/t + (1+(1+2*m)^2/t^2)y'
          + 2*(a+m)y/t = 0.

Inserting its normalized formal exponential expansion exp(i*t)*t^p*(1+d_m/t+...) gives the displayed correction from the coefficient at t^(p-2); this formal coefficient comparison is valid for DLMF's exponential formal solution (equivalently, use the sector-uniform expansion on a fixed-width strip about t>0 and Cauchy differentiation). The coefficient multiplying d_m is 2. This derives each correction from its own equation and does not require differentiating a merely real-axis error estimate. Consequently

    f^(m)(-t^2/4) =
      Re[B exp(i*phi) (-2i)^m t^(v-m)
           (1+(d-i*m*(v-(m-1)/2))/t)]
      + O(t^(v-m-2)) + O(t^(-2a-2m)),

with the algebraic term A t^(-2a)(1+O(t^-2)) retained explicitly for m=0.

For j>=1 the two highest terms of the operator in (2) are

    (a)_j D_j(V)
      = V^j f^(2j)(V) + j*(b+j-1)*V^(j-1) f^(2j-1)(V)
        + sum_(k<=j-2) c_(j,k) V^k f^(j+k)(V).

Indeed theta^j has its highest two normal-ordered coefficients 1 and j(j-1)/2, and the coefficient of theta^(j-1) in (b+theta)_j is j*b+j(j-1)/2. The remaining terms are O(t^(v-2)) in the oscillatory part and O(t^(-2a-2j)) in the algebraic part. Substitution of the two leading derivative expansions cancels the j^2 terms exactly:

    (a)_j D_j(-t^2/4)
      = Re[B exp(i*phi) t^v (1+(d-2i*j*s)/t)]
        + O(t^(v-2)) + O(t^(-2a-2j)).

This is also the oscillatory part for j=0. At a=5/6, -2a=v-1=-5/3. Summing the finitely many terms with L=0 and q_0=1 yields

    H_Q(-t^2/4) = t^(-5/3) [ A + 2*B*s*K*sin(phi) + O(1/t) ].     (4)

There is no uniform-in-j asymptotic assumption: Q is fixed before t tends to infinity.

## 3. Why violation of the amplitude bound is impossible

If (3) fails, (4) makes H_Q(V)>0 for all sufficiently large negative V. On the positive axis we can avoid another complex asymptotic calculation. Coefficients are exactly

    [V^k] H_Q =
      (a)_k/(k!)^3 * sum_j (q_j/(a)_j) *
          (a+k)_j (b+k)_j / (k+1)_j^2.

For each fixed j, the product ratio is 1+j*s/k+O(k^-2). Therefore, with L=0,

    [V^k] H_Q = (a)_k/(k!)^3 * [s*K/k + O(k^-2)].

Since s>0 and K!=0, these coefficients are eventually nonzero of a single sign. In particular H_Q is nonpolynomial, and it has that single sign for all sufficiently large positive V: a single sufficiently high degree term of the eventual same-sign tail dominates the finite initial polynomial. The ratio estimate also proves order at most 1/2 by the coefficient-order formula and Stirling. Thus H_Q is a nonzero entire function of order less than one with only finitely many real zeros. If all its zeros were real, Hadamard factorization would force it to be a polynomial. This contradiction proves (3). No finite-degree numerical sweep or assumption about the number of zeros in an asymptotic real interval is used.

## 4. Jensen filters and the Bessel limit

For D>=1, let

    C_D(U) = sum_(j=0)^D binom(D,j)*(U/D)^j/(a)_j.

These are generalized Laguerre polynomials up to normalization and scaling, so their D zeros are simple negative numbers. Let u_D be the closest to zero and choose Q_D(t)=(1+u_D*t/D)^D. Then Q_D(0)=1, Q_D is real-rooted, L=C_D(u_D)=0 and K=u_D C_D'(u_D)!=0. Hence (3) holds for each D. Since binom(D,j)D^(-j)<=1/j!, the C_D converge locally uniformly, together with derivatives, to C(U)=_0F_1(a;U). Its first negative zero u1 is simple, by its Bessel representation (DLMF 10.21). Hurwitz and the uniform nonvanishing on the compact interval from 0 to a small neighborhood of u1 give u_D->u1, so K->u1 C'(u1). This proves (1), since at a=5/6 the gamma reflection formula gives A/B=4*pi^(3/2)/Gamma(1/6)^3.

D=1 gives K=-1, the critical boundary version of the axis-residue constraint. Already D=2 gives K=-2/(1+sqrt(a+1)) at its first zero, of strictly smaller magnitude. The Bessel-limit bound improves this further (the exact elementary upper bound below is <0.69).

## 5. Exact exclusion of b=5/4 and the adjacent region

We give a rational proof avoiding the illustrative decimals in (1). Log-convexity of Gamma yields

    Gamma(7/6) <= Gamma(1)^(2/3)*Gamma(3/2)^(1/3)
               = (sqrt(pi)/2)^(1/3).

Since Gamma(1/6)=6 Gamma(7/6), this gives A/B >= pi/27. The first positive x=-u1 lies between l=57/50 and h=23/20. Indeed the alternating Taylor series for C(-x) has decreasing terms from j=1 onward on this interval, and its partial sums through degree 3 at l and through degree 4 at h give respectively a strictly positive lower bound and a strictly negative upper bound. On [0,h], dC(-x)/dx=-_0F_1(a+1;-x)/a<0, because the alternating lower bound 1-x/(a+1) is positive. Thus this is the first root. At that root,

    |u1 C'(u1)| = x/a * _0F_1(a+1;-x)
       <= h/a * [1-l/(a+1) + h^2/(2*(a+1)*(a+2))
               - l^3/(6*(a+1)*(a+2)*(a+3))
               + h^4/(24*(a+1)*(a+2)*(a+3)*(a+4))]
       < 69/100.

All these rational comparisons are checked by the accompanying Lean file. At b=5/4 one has s=1/12, so 2*s*|K|<23/200<pi/27<=A/B, contradiction to (3) in the limit. The strict comparison uses only pi>157/50. The same excludes every b<=5/4 at a=5/6 (s<=0 already excluded). In particular the rational pair passes ab>1 and both A76 square-trace necessary inequalities; the Lean file checks these too.

Failure at a fixed pair means some finite-degree real-rooted input has nonreal output zeros. That same input remains a counterexample in an open parameter neighborhood by continuity of Jacobi coefficients and persistence of a nonreal zero in a small disk disjoint from the real axis (Rouche). Thus there is a genuinely new open excluded region adjacent to the critical line, though this argument does not give a quantitative radius. Reflection gives the swapped condition.

## Evidence and scope

[Lean scalar certificate](../sims/JacobiCritical42.lean) checks nine exact rational declarations with Lean 4.36.0-rc2, --error=hasSorry -DwarningAsError=true, using kernel decide (only propext, Classical.choice, Quot.sound). The analytic stability, hypergeometric expansions and Hadamard argument are prose, not claimed formalized. Prior ingredients: A114 slice reduction, A76 Fredholm and axis residues, A118 individual/sum obstruction, and classical DLMF 16.11. The new ingredient is the finite constant-coefficient filter, its exact subleading cancellation and the Bessel-limit endpoint inequality. Search of Jacobi factorial symbols / hypergeometric real zeros found general univariate _1F_2 results, not this coupled-symbol critical boundary argument; independent priority and mathematical review remain pending. The original classification is still open; no verified-result count changes.
