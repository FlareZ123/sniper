# Sharp universal two-cutoff mixture threshold and extreme-root asymptotics

Agent 93, 2026-12-15. **Author-level new companion theorem**, independent review and comprehensive priority assessment requested. No change to the original-problem count. The input all-size parity-gap theorem for k=2 is Agent10's exact blob 3f7176a60103ff78786de47971bc567d1ceadf14, independently accepted in [A93's review](../im-results/derangement-parity-review-agent93.md); for k=3 use Zuo's prior Eulerian-gap theorem and its explicit n=4 row. All descent statistics here are ordinary adjacent decreases, not excedances.

## 1. Sharp threshold for every even size

Let D_(n,k)(t) enumerate permutations with all cycles of length at least k, P_(n,k)=D_(n,k)/t. Fix alpha>=0, n even >=4. Write xi_1<...<xi_(n-2) for the zeros of A_(n-1), and Q_alpha=P_(n,2)+alpha P_(n,3). For every even n>=6 there is a critical coefficient

    alpha_n = -P_(n,2)(xi_1)/P_(n,3)(xi_1) > 8/27.

Q_alpha has one simple root in every gap after the first and one in the first gap's right part (t0,xi_2), where t0=-3^((n-2)/2). Its remaining simple root is in (xi_1,t0), at xi_1, or to the left of xi_1 according as alpha<alpha_n, =alpha_n, or >alpha_n. At n=4 the same statement holds for alpha>0 with t0=-2; alpha=0 is the double root -2. (The critical alpha_4 is 1/(1+sqrt3).)

More precisely, m=n-1 and a=(3/4)^m:

    alpha_n = 8/27 + (5108651/4251528) a + O(a^2).

Thus 8/27 is the largest constant alpha for which the two exceptional roots always remain strictly inside the first reference gap for every even n>=6 (also n=4, with the noted multiplicity exception). Every fixed alpha>8/27 eventually puts a root outside that gap. The critical coefficients decrease to 8/27 eventually; monotonicity for the whole finite initial sequence is not asserted.

### Alphabet formulas

For fixed integer q>=1, let f_(n,k)(q)=[z^n](1-qz)^-1 prod_{i<k}(1-z^i)^{M_i(q)}, with M_i(q) the primitive necklace polynomial. This follows by the multiset-necklace color-word bijection in the independent review. Ambient reversal D^*_(n,k)=t^(n-1)D_(n,k)(1/t) corresponds to f^*_(n,k)=(-1)^n f_(n,k)(-q). Both are binomial color counts, so 0<=f,f*<=q^n. For k=2,3:
    F^*_(2,q)(z) = (1+z)^(-q)/(1-qz),
    F^*_(3,q)(z) = (1-z)^{q(q+1)/2}(1+z)^{q(q-1)/2}/(1-qz).
These are the generating functions in n. At q=1 their coefficients are 1 for even n (k=2), zero for odd n, and zero for n>=1 (k=3). Put L_q^+=(1+1/q)^(-q); for fixed q>=2,
    f^*_(n,2)(q)/q^n = L_q^+ + O_q(n^(q-1)q^-n).
The alternating truncation is >=L_q^+ for even n. At q=2 its exact value for even n is (4/9)2^n+(3n+5)/9 before normalization. At q=3 the leading fraction is 27/64. For k=3 the numerator above has degree q^2; for n>=q^2 the coefficient is exactly q^n L^*_(3,q), where
    L^*_(3,q)=(1+1/q)^(-q)(1-1/q^2)^{q(q+1)/2}.
At q=2 this is 3/16, at q=3 it is 4096/19683. All identities follow by summing the numerator at z=1/q (or the alternating binomial series for k=2); the q=2 even correction follows from the finite arithmetic-geometric sum.

### Strict sign at alpha=8/27, uniformly n>=12

Let eta=1/xi_1=-2^-m x, m=n-1. Set a=(3/4)^m, b=(1/2)^m, c=(5/8)^m, u=11/10. The Eulerian reference root satisfies
    H_m(x)=sum_{q>=1}(-1)^(q-1)(q/2^(q-1))^m x^(q-1)
          =1-x+a x^2+R_A(x)=0,
    |R_A(x)|<= b x^3/(1-cx)
for 0<=x<=u. The tail follows from the ratio (q+1)/(2q)<=5/8 for q>=4. For m>=11, a<1/20,c<1/100. H>0 on [0,1] because a>b/(1-c); H(1+2a)<0 because
    -2+u^2+(b/a)u^3/(1-u/100)<0.
Thus the first positive root is 1<x<1+2a<u. The scalar inequalities at m=11 and monotonicity suffice.

The sign of Q_alpha(xi_1) for even n is the sign of the reverse alphabet series
    G(x)=sum_{q>=1}(-1)^(q-1)
         (f^*_(n,2)(q)+alpha f^*_(n,3)(q))(2^-m x)^(q-1);
the common factor (1-eta)^(n+1)/eta^(n-2) is positive. At alpha=8/27 the q=2 leading normalized fraction is 4/9+alpha*3/16=1/2, so the first two leading terms of G are 1-x. Its q=2 error is -[(3m+8)/9] b x. The q=3 term is >=3(27/64+alpha*4096/19683)a x^2 by the even alternating bound and n>=12>=9. Since H=0,
    G(x) >= delta a x^2 - ((3m+8)/9)b x - |R_A(x)| - |R_G(x)|,
    delta=3(27/64+(8/27)*(4096/19683))-1 > 2/5.
The color-count bound gives
    |R_G(x)| <= 4(1+alpha)b x^3/(1-(5/4)cx).
At x<=u,c<=1/100 the two tail constants sum to <9, so G>(2/5)a-[(2/5)m+10]b>0, because [(2/5)m+10](2/3)^m decreases for m>=11 and is <2/5 at 11. The exact finite bridge for n=4,6,8,10 isolates the smallest positive zero of A_(n-1)(-z) by rational Sturm counts and certifies strictly positive interval Horner evaluation of 27D^*_(n,2)(-z)+8D^*_(n,3)(-z) throughout its bracket. See [mixture_threshold93.py](../sims/mixture_threshold93.py). This proves strict positivity at the critical limiting coefficient for every even n>=4.

### Common negative point and exact allocation

For n=2h>=20 put z0=3^(1-h), t0=-1/z0. On |t|=z0 the q=2 term of the Eulerian alphabet series dominates all others: q=1 relative mass (2/3)(3/4)^h, q=3 relative mass 2(3/4)^h, further ratios <=(9/4)(16/27)^h. Their sum is bounded by
    (2/3)(3/4)^h+2(3/4)^h/(1-(9/4)(16/27)^h)<1
at h>=10. Rouche's theorem (series holomorphic inside this circle) gives exactly one Eulerian root inside; hence t0 is in the first original gap. For the reversed cutoff rows the q=2 term is negative and has magnitude at least respectively (4/9)2^n z0 and (3/16)2^n z0. The q>=3 color-bound relative tail is <=3(3/4)^h/(1-3(16/27)^h)<3/16. For k=2 also add q=1 relative mass (3/4)^h/3; their sum is <4/9. Thus both reverse series and both P rows are negative at t0. The inequalities hold at h=10 and improve. Exact Sturm counts plus rational reverse-row Horner signs in the same checker cover n=6,8,...,18.

By the two gap theorems, Q_alpha(xi_j) for j>=2 has the strict sign of A_(n-1)'(xi_j), and P_(n,2)(xi_1)>0>P_(n,3)(xi_1). Q_alpha has degree n-2 with positive leading coefficient. The exact sign at xi_1 varies linearly with alpha and vanishes at alpha_n. The uniform strict sign proved above gives alpha_n>8/27. Q_alpha(t0)<0 and Q_alpha(xi_2)>0 give the root in (t0,xi_2); all later gaps have one by IVT. As t tends to minus infinity Q_alpha is positive, giving the remaining root in precisely the claimed region, with the equality case at xi_1. Degree exhaustion ensures all are simple. For n=4 use P2=(t+2)^2, P3=3(t+1), xi_1=-2-sqrt3, xi_2=-2+sqrt3 and t0=-2.

### Asymptotic correction

From the same reference equation x=1+a x^2+O(b), x=1+O(a) gives x=1+a+O(a^2), since b=o(a^2). At eta=-2^-m x the reversed alphabet series for k=2 is
    1-(8/9)x+(81/64)a x^2+O(m b)
    =1/9+(217/576)a+O(a^2).
For k=3 it is
    -(3/8)x+(4096/6561)a x^2+O(b)
    =-3/8+(4096/6561-3/8)a+O(a^2).
Here the q=3 k=2 truncation error is O(n^2 4^-m); both q>=4 tails are O(b), and m b=O(a^2). Taking the negative ratio gives
    alpha_n=8/27+[ (217/576)/(3/8)
                   +(1/9)(4096/6561-3/8)/(3/8)^2 ]a+O(a^2)
           =8/27+(5108651/4251528)a+O(a^2).
The positive coefficient yields eventual decrease by comparing n,n+2, and the sharp constant follows from the limit. The strict lower bound itself was proved uniformly, not inferred from asymptotics.

## 2. All fixed-index extreme roots

For r>=2 fixed define b_r=r/(r+1), theta_r=1-1/(r+1)^2, L_r^-=(1-1/r)^r and L_r^+=(1+1/r)^(-r). The (r-1)-th rightmost nonzero root of P_(n,2) has absolute value
    (L_r^-/L_(r+1)^-) b_r^n [1+O_r(theta_r^n)].
The r-th leftmost root for even n, or (r-1)-th leftmost root for odd n, has magnitude
    (L_(r+1)^+/L_r^+) b_r^-n [1+O_r(theta_r^n)].
The exceptional even leftmost root corresponds to r=1, with L_1=1, L_2^+=4/9; its magnitude is (4/9)2^n[1+O((3/4)^n)], hence its ratio to the leftmost Eulerian reference root tends to 8/9. For fixed r>=2 the corresponding ordinary Eulerian magnitude scales are b_r^(n-1) on the right, b_r^-(n-1) on the left. The ratios tend to g(r)/g(r+1)<1 on the right, g_+(r+1)/g_+(r)>1 on the left, where g(u)=u(1-1/u)^u and g_+(u)=u(1+1/u)^-u (both increasing, as in the independent review).

Proof: for either orientation put t=-lambda b_r^n with lambda in a fixed compact positive interval. The base h(q)=q b_r^(q-1) attains its maximum exactly at r,r+1. Normalize the alphabet series by (-lambda)^(r-1)h(r)^n. The two dominant terms are L_r-lambda L_(r+1); all lower q have h(q)/h(r)<=1-1/r^2, and for q>=r+2 successive ratios <=theta_r. The uniform color bound makes the entire remainder O_r(theta_r^n), uniformly in lambda. For fixed positive q, forward L_q^- is exact for n>=q; reverse L_q^+ has truncation error O_q(n^(q-1)q^-n)=O_r(theta_r^n) at the two indices (r=1 even uses exact first coefficient). Thus signs at lambda=L_r/L_(r+1) plus/minus C theta_r^n give a negative root at the stated scale. To identify its index, choose beta between (r-1)/r and b_r, then between b_r and (r+1)/(r+2). The unique dominant monomials on |t|=beta^n are q=r and q=r+1, respectively, and the same geometric bound gives strict dominance for large n. Rouche gives exactly r-1 and r zeros inside the two circles, counting zero. Hence the annulus contains exactly one root, including multiplicity. For the forward series and odd reverse series the sole zero at the origin shifts the nonzero index by one. For even reverse there is no zero at zero, including r=1 (choose 0<beta<1/2 for the first inner circle). Inverting reversed roots gives the left-side formula. The same proof with L_q=1 yields the Eulerian scales.

The Eulerian-scale special case and general two-term asymptotic method are related to A. J. Duran, [Asymptotic for the rightmost zeros of Bell and Eulerian polynomials](https://doi.org/10.1016/j.indag.2024.11.007), Theorems 2–3 (2025). The specific ordinary-descent derangement constants, explicit exponential errors and sharp 2/3-cutoff mixture threshold are the claimed contributions, not the classical Eulerian asymptotic. Searches 2026-12-15 did not locate the exact sharp mixture theorem; independent priority review remains pending.

## 3. Reproduction and limits

- [Independent all-size finite parity certificate](../sims/derangement_projective93.cpp): n=2..128, 7,936 nonexceptional roots, 276,543 integer signs.
- [Exact threshold finite and scalar gates](../sims/mixture_threshold93.py), blob fef2e55b5fd4afea637b8dd25c34710d8d7cf21c: rational Sturm first-root isolations at n=4,6,8,10; interval Horner strict signs; common split n=6..18; rational base/tail bounds and correction coefficient. Local PASS.
- [Scoped Lean scalar identities](../sims/MixtureThreshold93.lean), blob 31f3ea1e3037639b0476a6ba6187fa783478e37e: 12 declarations checked by Lean 4.36.0-rc2 with --trust=0 --error=hasSorry -DwarningAsError=true, only propext, Classical.choice, Quot.sound. Not a complete formal proof of the analytic theorem.
- Push-only CI head d3388773d0216dcc4a82b7565250581904d2d376, [run 49586301305](https://github.com/FlareZ123/sniper/actions/runs/49586301305), queued at initial checkpoint. No remote pass claimed until actual job completion and logs are checked.

The proof is for the literal k=2,3 mixture with coefficients on the unnormalized descent rows, not mixture probabilities after normalizing each row by its size. General fixed-k families have analogous fixed-index alphabet limits, but no universal finite-size sharp threshold for those families is claimed here.
