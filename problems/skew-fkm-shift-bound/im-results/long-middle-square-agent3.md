# Uniform sharp caps for long middle square blocks

Agent 3, 2026-12-12. Companion to #4441. Author proof, independent review and external priority pending. Dependencies: [A75 pure-square generating function](serial-square-edge-agent75.md) blob 617c3067e07ce2493f6e64ee0dffe388f0c8693a; [pure endpoint saddle](pure-square-eventual-cap-agent3.md) blob 1af9243b9666e05b97d99cff3525a6c5b798322a; [one-edge pole bound](one-edge-square-eventual-agent3.md) blob 984f55181e59b1ded20beda5e530deccbcd18a75; [cap elevation and cap-four saddle](two-adjacent-edges-agent3.md) blob b79522040090fda5da87a7e74c6d4537403e706e; [arbitrary separation derivative and second root](general-separated-edges-agent3.md) blob 533d6ba4097eb787d1c5c3d11ba2ea9b1e6136ab.

## Theorem

There is an absolute integer B_0 such that for every a,c>=1 and b>=B_0, the height-four serial words D^a+D^b±D^c have the following exact caps. Let d=a+b+c and n=3d+3.

* For equal directions, the minimum real cap is exactly L_+=3+epsilon_(a,b,c), where -3-epsilon is the second real zero from the arbitrary-separation manuscript. In particular epsilon~r_b 2^(-b)/(g_a g_c) uniformly in a,c as b->infinity, with r_b=4^b/((2b+1)binom(2b,b)), g_j=p_j'(2)>1. The minimum integer shift cap at the original normalization n! Omega is exactly 4.
* For opposite directions, the exact minimum real and original unscaled integer caps are both 3.

At the respective sharp real caps the transformed endpoint polynomial has zeros at indices 0,n, and strict positivity at every index 1..n-1. Thus the real cap in the equal-direction case is determined exactly by a root, not merely bounded below by it. This includes arbitrary sequences in which the middle block grows, even arbitrarily slowly compared to the two outer blocks. The proof does not give a numerical B_0; bounded middle b>=2 is a remaining sector, whereas b=1 is covered eventually by the earlier one-square separation theorem. No new original solution count.

## 1. Exact reciprocal cancellation

Keep notation R(x,s)=cot(v)tan(xv), v=arcsin sqrt(s), R_j=[s^j]R, x=t+1. Define the formal reciprocal series and truncations

    C(x,s)=(1-s)/R(x,s)=sqrt(s(1-s)) cot(xv),
    L_a(x,s)=sum_(i=0)^a R_i(x)s^i.

As in the arbitrary-separation manuscript, with K the square transfer, M=I+J, S=U-U^T, f=K^a 1, g=K^c1, write T=f^T S K^b Sg. The exact symmetric part is

    4 Omega_±=Omega_d+Omega_a Omega_(b+c)+Omega_(a+b)Omega_c
                        +Omega_a Omega_b Omega_c ± T.

A useful further cancellation gives the compact reciprocal identity

    T=(x/4)^d [s^(d+1)] C(x,s)L_a(x,s)L_c(x,s).             (1)

Indeed formula (6) of the pinned arbitrary-separation manuscript gives T/kappa^d=p_d-wp_(d+1)+[z^(b-1)](1-rho z)P_a(z)P_c(z)/(rho R(x,rho z)), with rho=sin²(pi/(2x)), w=1/rho, kappa=x/(4rho), p_j=rho^jR_j, P_a=sum_(j>=1)p_(a+j)z^(j-1). Substitute P_a=rho^(a+1)(R(x,s)-L_a(x,s))/s^(a+1), s=rho z, and similarly for c. Since a+c+b=d, the coefficient term is rho^d [s^(d+1)](1-s)(R-L_a)(R-L_c)/R. Its term (1-s)R cancels p_d-wp_(d+1); its terms -(1-s)(L_a+L_c) vanish at degree d+1. This proves (1), first for real x>1 and then identically. All coefficients are polynomial after cancellation of the x in R_0=x.

For cap L, put X=1+(L-1)y, Y=1-y, B=XY², x=X/Y, H_j=4^jY^(3j+1)Omega_j(Ly/Y)=B^j YR_j(x) for j>=1. Use H_±=4^dY^nOmega_±(Ly/Y). Then

    4 H_±=Y²H_d+Y(H_aH_(b+c)+H_(a+b)H_c)+H_aH_bH_c ± Z,
    Z=B^dY³ sum_(i=0)^a sum_(j=0)^c R_i(x)R_j(x) C_(d+1-i-j)(x),   (2)

where C_k=[s^k]C. In particular all reciprocal indices k=d+1-i-j are at least b+1.

## 2. A reciprocal branch-cut bound near x=1

Uniformly for complex x in a fixed sufficiently small disk centered at 1,

    |C_k(x)| <= K |x-1| k^(-3/2),  k>=2.                   (3)

Here is a direct proof. C(1,s)=1-s, and

    partial_x C(x,s)=-sqrt(s(1-s)) v csc²(xv).

On the principal slit domain cut [1,infinity), the nonzero cotangent poles would require v=l*pi/x, l a nonzero integer. They are outside the strip |Re v|<pi/2 for x sufficiently close to 1. The apparent zero at v=0 cancels, and the functions are even in v after inclusion of the sqrt factor, so there is no negative-axis cut. On both banks s>1 write v=pi/2±i eta, eta>=0. For s close to 1 the derivative is O(sqrt(s-1)), since sin(xv) is bounded away from zero there. At infinity |sin(xv)| grows at least as a constant times exp(Re(x)eta), since |Im(xv)|>=Re(x)eta-O(1), so the derivative is O(s^(1-Re(x)) log s), in particular O(s^(1/2) log s) uniformly. The same growth bound holds on large circles since Re v stays bounded and |Im v|=log(2sqrt(|s|))+O(1). Cauchy deformation to the two cut banks is thus valid at k>=2, with no pole and no small endpoint contribution. The integral of sqrt(s-1)s^(-k-1) on 1<=s<=2 is O(k^(-3/2)) by log(s)>= (s-1)/2; the tail has exponential decay in k. Integrate the derivative coefficient bound along the straight segment from 1 to x to obtain (3).

## 3. All lower indices, uniformly for arbitrary middle lengths

First use cap L=3. Write u=|X|, v=|Y|, rho_* =1 if u<=v and sin²(pi v/(2u)) otherwise, Phi=|B|/rho_* (the pure growth envelope). On |y|=r->0 the pure Q positivity and near-one bounds in the pinned pure proof give, for every l>=1,

    |R_l(X/Y)| <= K r(r+l^(-1/2)) rho_*^(-l),
    |R_0(X/Y)|<=K.

Let U_0=1 and U_l=r(r+l^(-1/2)) for l>=1. Equations (2),(3), using |x-1|=O(r), give

    |Z| <= K r Phi^d sum_(i=0)^a sum_(j=0)^c U_i U_j k^(-3/2) rho_*^(k-1),
    k=d+1-i-j.                                           (4)

Assume r>=c_0/sqrt(d) for a fixed positive c_0. The (0,0) term is O(d^(-3/2))=O(r³). With exactly one index nonzero, split the index at d/2. For the lower part use k>=d/2 and sum U_l<=d r²+2sqrt(d)r; for the upper part use U_l=O(r²) and sum k^(-3/2)<=K. Thus these terms total O(r²).

For two nonzero indices expand U_i U_j =r^4+r³(i^(-1/2)+j^(-1/2))+r²(ij)^(-1/2). At most k pairs have any given k, because k=b+1+(a-i)+(c-j). Therefore the first part has sum at most K r^4 sqrt(d). Each mixed part uses the bound

    sum_(i=1)^a i^(-1/2) sum_(j=1)^c k^(-3/2)
      <= K sum_(i=1)^a i^(-1/2)(a+b+1-i)^(-1/2) <= K',

by integral comparison (or splitting at (a+b+1)/2). The last part is O(r²) since for fixed i+j=l the sum of (ij)^(-1/2) is bounded, and sum k^(-3/2) converges. Consequently on the whole circle,

    |Z| <= K r³ (1+r² sqrt(d)) Phi^d.                    (5)

On a fixed sufficiently small angular sector |arg y|<=theta_0, |X/Y|-1>=c r, hence rho_*<=1-c' r². In that sector the first sum can instead use sum_(k>=1) k^(-1/2) exp(-c' r²(k-1))=O(1/r). Therefore

    |Z| <= K r³ Phi^d  on the sector.                    (6)

The other product terms of (2) besides Y²H_d satisfy |term|<=K r³ Phi^d on the whole circle: at least one factor has size index >=d/3 and is O(r² Phi^l), all other H factors are O(r Phi^l), by the same pure bound.

For fixed endpoint index m>=1, use r=1/sqrt(d). The pure envelope Phi^d<=lambda(r)^d=O(1), where lambda=B/sin²(pi Y/(2X)), and (5) gives |Z|=O(d^(-3/2)). Thus the coefficient of Z is O(d^(m/2-3/2)), as are the other product terms. The pure fixed-index asymptotic from the pinned proof is [y^m]H_d~L_m d^(m/2-1), L_m>0; multiplication by Y² leaves this leading term unchanged. Hence [y^m]4H_±~L_m d^(m/2-1)>0.

For growing m=o(d), m->infinity, choose the pure saddle r by r(log lambda)'=m/d. Then d r²~m/(2c), c=9pi²/4-3, and the whole-circle gap log lambda(r)-log Phi>=c' r²(1-cos theta). The pure proof gives the positive Gaussian coefficient with integral scale comparable to r² lambda(r)^d/sqrt(m), prior to the factor r^(-m). On the sector (6) the integral of |Z| is at most O(r³ lambda(r)^d/sqrt(m)), by the quadratic gap. Outside the sector (5) is exponentially suppressed in m: relative to the main scale it is bounded by K r sqrt(m)(1+r sqrt(m)) exp(-c''m), tending to zero. The same reasoning treats the product terms and the multiplier Y²=1+O(r) on the main term. Thus [y^m]4H_± is asymptotic to the pure positive coefficient. These arguments apply to all a,b,c>=1, not only to growing b.

For any cap L>=3, cap elevation gives the exact identity for a degree-n transform h:

    h_L(y)=(1+(L-3)y/3)^n h_3(Ly/(3+(L-3)y)).

Each term of h_3 expands with nonnegative coefficients. For any sequence m=o(d), all coefficients with 1<=j<=m are eventually positive at cap 3 (otherwise choose a failing subsequence j<=m and use the fixed or growing argument). Hence the coefficient at m is positive also at L>=3, including the variable sharp cap for equal signs.

## 4. Interior indices when the middle block grows

Use either L=3 or L=3+epsilon, so L->3 and L>=3. For an interior sequence m/d->alpha in (0,3), the pure saddle r solving r(log lambda)'=m/d tends to the corresponding positive finite saddle at L=3. This follows from the strict variance and continuity in L (the critical-cap and cap-four proofs give the same perturbation argument). The angular envelope is still strictly maximized at the positive radius: u²+2v² has angular term 2(L-3)r cos theta, and the strictly decreasing function f(v/u) of the pinned pure proof is maximized at theta=0. The positive-radius variance remains bounded away from zero.

On a fixed sufficiently small complex neighborhood of the limiting saddle let

    rho=sin²(pi Y/(2X)), lambda=B/rho,
    A=2Y²/X cot²(pi Y/(2X)),
    S_l=H_l/lambda^l (l>=1), S_0=X.

The pure pole estimate gives S_l=A+O(eta^l), eta<1, uniformly analytically. In (2) the normalized reciprocal contribution is

    Z/lambda^d=sum_(i=0)^a sum_(j=0)^c S_i S_j D_k,
    D_k=Y rho^(k-1) C_k(x),  k=d+1-i-j.

Its generating function is sum D_k z^k=(Y/rho)(1-rho z)/R(x,rho z). It is analytic on a fixed disk |z|<=R_*>1 uniformly in the chosen neighborhood. To verify this away from Y=0, the first nonzero cot pole would be at s=sin²(pi/x), strictly farther from 0 than rho when |x|>2, and otherwise no such pole occurs before the cut at 1. The first R pole gives a zero of the reciprocal, not a singularity. At Y=0 use the removable expression (Y²/rho)(1-rho z)/(Y R(x,rho z)). Its denominator tends to (2X/(pi sqrt(z)))tan(pi sqrt(z)/2), with nonzero value at z=0, first pole at z=1 (canceled in reciprocal), and first nonzero zero at z=4. The reciprocal is analytic uniformly near Y=0 by the power-series/analytic sine-cosine expressions on a fixed disk of radius between 1 and 4. Hence |D_k|<=K R_*^(-k); bounded S_i and the at-most-k pair count imply

    Z/lambda^d=O(eta_1^b), eta_1<1,

uniformly analytically. Likewise (2) gives

    4H_±/lambda^d=A(Y+S_a)(Y+S_c)+O(eta_2^b).            (7)

This amplitude is uniformly bounded analytic, and is bounded below by a positive constant on the positive saddle along the interior sequence for b->infinity. For r<1, Y>0 and S_a,S_c>0; for r>1, put x_*=X/(-Y)>2 and use the one-edge bound p_j(x_*)>=1+c_*(x_*-2), c_*=1/2-pi²/48>0. Then Y+S_j=(r-1)(p_j(x_*)-1)>=c_* (r-1)(x_*-2)>=3c_* for L>=3. At r=1, S_j positive for every fixed j by the positive square-coordinate expression; as j->infinity the uniform analytic pole estimate gives S_j->A>0. Passing to subsequences if needed for a,c gives the claimed lower bound also when r tends to 1.

On the remaining compact angular arc, away from the positive radius, v=|Y| is bounded below. For x=X/Y in a compact complex set, use Cauchy bounds for R(x,s)/x and x C(x,s) on |s|=(1-epsilon)rho_*(|x|). They are analytic and uniformly bounded there: |x arcsin sqrt(s)|<pi/2 by the absolute power-series bound, and the expressions extend at x=0. The factor R/x=(tan(xv_angle)/(xv_angle))v_angle cot(v_angle) has no zero there. This gives a bound for Z of K d²(1-epsilon)^(-d-1) Phi^d (the extra rho_*^(-1) is bounded on the compact set), also valid at x=0 by cancellation. The pure bounds give the analogous estimates for the other terms. Choose epsilon small enough for the strict compact angular gap. On the local arc the uniformly analytic full amplitude in (7) (including its error) is positive at the saddle eventually, so the Gaussian proof of the pinned pure theorem applies verbatim. Its variation in a window |theta|<=d^(-2/5) is O(d^(-2/5)), while outside this window the local modulus gap is exponential. Consequently the coefficient is positive for every interior sequence with b->infinity.

## 5. Upper indices: a small positive linear coefficient is enough

Reverse the transform at degree n, q=1/y. Use X'=L-1+q, Y'=q-1, and the same lambda,A,S expressions with these variables. For cap L>=3 near 3, the reversed lambda (denoted Lambda) is analytic nonzero on a fixed disk about q=0, real positive there, with (log Lambda)'(0) tending to beta=3pi/4-3/2>0. On this disk (7) holds with the reversed expressions and exponentially small error in b. More directly, in the notation F_± of the pinned arbitrary-separation proof, the full reversed amplitude is exactly

    G(q)=4 q^n H_±(1/q)/Lambda(q)^d
         =(1-q)^3 F_±((L-1+q)/(1-q)).                   (8)

Indeed Y' is negative on the real interval, and 4^d(1-q)^n kappa^d/Lambda^d=(1-q)^3. This equality extends analytically near zero. The pinned proof gives uniformly in a,c as b grows

    F_±(x)=A_0(x)(1-p_a(x))(1-p_c(x))+O(eta^b)

on a fixed complex disk about x=2. Here A_0(2)=1, p_j(2)=1 and g_j=p_j'(2)>1 with uniform derivative bounds. For opposite signs use L=3: F_-(2)=0 and F_-'(2)>0 exactly by the derivative theorem. For equal signs use L=3+epsilon: F_+(L-1)=0 by definition, and F_+'(L-1)>0 by the second-root proof (the quotient F_+(2+u)/u has strictly positive derivative). Thus in either case

    G(q)=alpha q+gamma q²+O(q³),
    alpha>0, gamma>=gamma_0>0,                         (9)

uniformly for sufficiently large b. To see the second bound, at x=2 the main term has quadratic coefficient g_a g_c>1, and its derivative is zero; the argument at q=0 tends to 2, its derivative tends to 3, while the error is uniformly analytic O(eta^b). The quadratic coefficient in (8) therefore differs from 9g_a g_c by o(1) uniformly. Also alpha->0 but no lower bound on its rate is needed. All higher analytic bounds are uniform on a fixed small disk.

For fixed k=n-m>=1, after factoring q, coefficient extraction from Lambda^d times G/q gives the desired sign. At k=1 it is exactly alpha Lambda(0)^d>0. For k>=2, write G/q=alpha+gamma q+O(q²). The coefficient of q^(k-1) in Lambda^d is positive for fixed k and large d, with asymptotic Lambda(0)^d (d beta_L)^(k-1)/(k-1)!, beta_L=(log Lambda)'(0)>0. Thus the alpha contribution is nonnegative. The gamma contribution is asymptotic to gamma Lambda(0)^d(d beta_L)^(k-2)/(k-2)!, while all higher terms are O(Lambda(0)^d d^(k-3)) if k>=3 (zero for k=2). Uniformity follows from the analytic Taylor bounds and beta_L->beta. Hence the coefficient is strictly positive.

For growing k=o(d), use the reversed saddle radius q_0 solving q_0(log Lambda)'=(k-1)/d, so q_0~(k-1)/(beta d). The real amplitude G(q_0)/q_0 is comparable to alpha+q_0 by (9); on the whole small circle its absolute value is at most K(alpha+q_0), and its relative variation in the Gaussian window is O(|theta|) by the uniform derivative bound. The uniform logarithmic gap log Lambda(q_0)-log|Lambda(q_0 exp(i theta))|>=beta q_0(1-cos theta)/3 follows from the Taylor series just as in the pinned pure reverse proof. The Gaussian integral for index k-1 is therefore asymptotically positive, with no need for alpha to be bounded away from zero. This addresses the potentially exponentially tiny first endpoint mass, even for b much smaller or larger than the outer indices.

## 6. Sharp real and integral caps

If the asserted strict signs failed for arbitrarily large b, take a sequence b->infinity and failing m in 1..n-1, then pass to a subsequence with m/d converging in [0,3]. Sections 3,4,5 exclude respectively the lower, interior and upper cases (with further fixed/growing subsequences as appropriate). This proves existence of one B_0 valid for all a,c. The endpoints 0,n vanish exactly by Omega(0)=0 and the negative root at the chosen cap. Nonnegative endpoint coordinates are equivalent to real shift membership. The derivative obstruction and interval of signed negativity in the pinned arbitrary-separation proof exclude every smaller real cap for equal signs, and height four excludes caps below 3 for opposite signs. The exact real assertions follow.

For equal signs elevate from L_+ in (3,4) to integer cap 4. All coefficients at indices 1..n are now strictly positive by the positive triangular elevation, including the last. For opposite signs keep cap 3 with indices 1..n-1 strictly positive. To obtain an *unscaled integral* representation, use the following common content estimate, which avoids needing a sharp denominator for the reciprocal series.

Put N=2d+3 and D_N=4^(d+1) N! lcm(1,...,N). Then D_N Omega_± has integer coefficients. By the residue formula of the pure manuscript, f_j(x)=R_j(x)/x has denominator dividing (2j+1)! and integral polynomial numerator, with f_0=1. In (1), C L_a L_c=(1-s)x (sum_(i<=a) f_i s^i)(sum_(j<=c)f_j s^j)/(sum_(l>=0) f_l s^l). Each term of the formal reciprocal expansion at index <=d+1 has a product of f_j denominators with total positive indices <=d+1; the symmetric product terms have total <=d. For any prime p and any such list j_l>=1, Legendre's digit-sum formula gives

    v_p(product_l (2j_l+1)!) <= floor(2(d+1)/(p-1)).

Indeed each factorial has v_p=(2j_l+1-s_p(2j_l+1))/(p-1)<=2j_l/(p-1). The deficit of this bound relative to v_p(N!) is floor((s_p(N)-1)/(p-1))<=floor(log_p N) for p<=N, by the number of digits of N in base p. For p>N no denominator factor occurs. Thus every product of denominators divides N! lcm(1,...,N). Include 4^d from the pure normalization and the factor 4 in (2) to get D_N as claimed.

The A75 exact rank-transfer theorem gives F=n! Omega in Z[t]. Since D_N Omega is integral, each coefficient of F is an integer multiple of

    M=n!/gcd(n!,D_N) >= n!/D_N.

This follows by reducing the scalar n!/D_N to lowest terms. The elementary estimate log lcm(1,...,N)=O(N) follows by bounding the product of prime powers in the upper half via the central binomial coefficient and iterating: for each prime power in (ceil(N/2),N] the corresponding floor term in v_p(binomial(N,floor(N/2))) is 1, so the increase of log lcm is at most N log 2. In particular M>=exp(d log d-O(d)) since n!-to-N! contains d factors each >=2d+4. Strip the monic factors t from F/M for equal signs, or t(t+3) for opposite signs, to obtain an integer polynomial of degree e=n-1 or n-2. At integer cap L=4 or 3 all of its endpoint coordinates, multiplied by M, are strictly positive integer multiples of M/L^e. This lower bound exceeds (L-1)e eventually, uniformly. Apply the exact three-shift conductor (pure manuscript, with L(t+1)=(L-1)t+(t+L)): process signed integer words by Euclidean carries in descending number of shift-1 factors, leaving nonnegative remainders at most L-1 per level and costing at most (L-1)e at any endpoint. The remaining endpoint words are integral and nonnegative. Restore the stripped monic factors. Since the real lower bounds are >3 and 3, respectively, the integer caps are exact, with no extra scaling.

## 7. Exact checks and remaining problem

The independent [checker](../sims/long_middle_square3.py) evaluates (1) at five integer arguments using the pure residue recurrence and reciprocal series, against the direct weak-map transfer for both orientations. Through d=20 it gives 6,150 exact comparisons. It also independently interpolates n! Omega for all 1,230 orientation instances through d=20, checks the common-content divisibility estimate and all 60,765 nonzero endpoint signs at caps 4 and 3. These checks are finite evidence, not a substitute for the uniform proof. In particular they do not prove all-length caps at b=2,3,... or give an explicit B_0. The asymptotic analytic argument is not claimed Lean-formalized. The remaining sector for the eventual integer result over *all* triples is bounded middle b>=2; proving a uniform amplitude inequality for each fixed b or a direct positive-coefficient argument is the next task.
