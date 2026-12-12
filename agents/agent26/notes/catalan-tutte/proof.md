# Explicit finite binomial formula for generalized Catalan Tutte polynomials

**Status: companion derivation of an externally solved problem, not an original-problem candidate.** Bonin, de Mier and Noy, JCTA 104 (2003), 63–94, DOI 10.1016/S0097-3165(03)00122-5, §5 following Theorem 5.7, requested explicit formulas for k,l>1. De Mier and Noy, TCS 346 (2005), 254–264, DOI 10.1016/j.tcs.2005.08.017, §5 equation (10), already give the full two-variable algebraic generating function (not just the specialization at 1,1). Do not count this as an open problem or new verified solution. The following is an independent block-walk derivation and a finite binomial extraction, useful for exact computation. No priority claim is made for the latter.

Let k,l>=1, b=k+l, and M_n the lattice path matroid between E^{kn}N^{ln} and (E^kN^l)^n. Let X=x-1, Y=y-1. Set
\[
 C_m(X,Y)=\binom{bm}{km}+\sum_{s=1}^{lm}X^s\binom{bm}{lm-s}+\sum_{r=1}^{km}Y^r\binom{bm}{km-r}.
\]
Then for N=n-1>=0,
\[
 T(M_n;x,y)=x^l y^k [z^N]\exp\left(\sum_{m\ge1}\frac{C_m(X,Y)}m z^m\right).
\]
In particular this is a finite expression without recurrences:
\[
 T(M_n;x,y)=x^l y^k\sum_{\substack{a_1,\ldots,a_N\ge0\\\sum m a_m=N}}
 \prod_{m=1}^N \frac{C_m(X,Y)^{a_m}}{m^{a_m}a_m!}.
\]
For n=1 the sum is the empty product; M_0 has T=1. The coefficient recurrence N W_N=sum_{m=1}^N C_m W_{N-m}, W_0=1 is a convenient exact implementation. All coefficients in X,Y are nonnegative integers. The factor x^l y^k is from forced final North and initial East steps.

## Block-walk proof

Use the activity interpretation of the 2003 paper, Theorem 5.4. Remove the forced first k East and final l North steps. The remaining N blocks each align to N^l E^k in the upper path. At a prefix the slack h is the number of North steps in the upper prefix minus the number in the path prefix. In a block the slack first weakly increases then weakly decreases, so it remains nonnegative iff both endpoint slacks are nonnegative. The unconstrained Laurent polynomial for the change in slack is
\[
 P(w)=w^{-k}(1+w)^b.
\]
Let G_h(z) count nonnegative block walks from h>=0 to 0 with weight z per block and no activity weights. Let u_1,...,u_k be the small formal Puiseux roots of u^k=z(1+u)^b, i.e. u_i=omega_i z^{1/k}+O(z^{2/k}), omega_i distinct kth roots of unity. The roots exist uniquely by formal implicit inversion after setting z=t^k. Write H_h=h_h(u_1,...,u_k) for the complete homogeneous symmetric polynomial and H_h=0 for h<0. We prove
\[
 G_h=E(z)H_h,\qquad E(z)=(-1)^{k-1}z^{-1}\prod_i u_i.
\]
For D_i=prod_{j!=i}(u_i-u_j), the divided-difference expression H_h=sum_i u_i^{h+k-1}/D_i holds for h>=0 and equals zero for 1-k<=h<0 (Lagrange interpolation). Extend this expression to h=-k; its value is (-1)^{k-1}/prod_i u_i by interpolation of the constant polynomial at zero. Thus E times the extended expression is zero for -k<h<0 and is 1/z at -k. The kernel identity yields G_h=z sum_s p_s G_{h+s} with the extended negative indices. Restricting to h>=0 gives exactly the desired recurrence G_h=delta_{h0}+z sum_{s:h+s>=0}p_s G_{h+s}, since p_{-k}=1. The candidate has nonnegative valuation and the recurrence uniquely determines coefficients, even over the ring of power series in z^{1/k}; the solution is consequently an ordinary z-series.

For x weight alone, let F_h count walks from h to 0, weighting North steps shared with the upper path by x. Such steps can occur only in a block beginning at zero slack, before its first East step (in the first l slots). For h>0, splitting at the first return to 0 gives F_h/G_h=F_0/G_0; before this hit no x weight occurs. Hence F_h=H_h F_0, also valid at h=0.

Let W(z;x,y)=sum_{N>=0} T(M_{N+1};x,y)z^N/(x^l y^k). The remaining y weight is y^a where a is the initial run of East steps in the reduced word. Use
\[
 y^a=1+(y-1)\sum_{j=1}^a y^{j-1}.
\]
An all-East prefix of length j=bt+s with t>=0, 1<=s<=b consists of t full blocks and s East steps of the next. The slack after t blocks is tl; the Laurent polynomial for the displacement of the partially prescribed next block is P_s(u)=u^{s-k}(1+u)^{b-s}. No x weight occurs in these blocks. The least possible resulting height is tl+s-k>=1-k, so the divided-difference representation can be used even at invalid negative heights (where it is zero). The sum over completions equals
\[
 z^{t+1} F_0 \sum_i w_i u_i^{tl}P_s(u_i),\quad w_i=u_i^{k-1}/D_i.
\]
Set rho_i=u_i/(1+u_i). The kernel gives zP_s(u_i)=rho_i^s and z u_i^l=rho_i^b. After multiplying by y^{bt+s-1} and summing t,s, the geometric terms cancel:
\[
 W/F_0=1+(y-1)\sum_i \frac{w_i rho_i}{1-y rho_i}
       =\sum_i \frac{w_i}{1-(y-1)u_i}
       =\prod_i(1-Yu_i)^{-1}.
\]
Here sum_i w_i=1 and the last equality is the complete homogeneous generating function. All denominator series have constant term 1. The 2003 paper Corollary 5.9 gives duality k<->l, x<->y; thus using the one-variable specialization W(x,1)=W_dual(1,x), and equality of unweighted excursion counts, we obtain
\[
 W=E(z)\prod_{i=1}^k(1-Yu_i)^{-1}\prod_{j=1}^l(1-Xv_j)^{-1},
\]
where v_j are the l small roots of v^l=z(1+v)^b. This agrees with the prior 2005 result (10); its large kernel roots correspond to reciprocals of the v_j after translating the original kernel variable by 1. The forced-loop/coloop factors account for the difference between the two papers' indexing.

## Extracting the finite formula

Let phi(t)=t(1+phi(t))^{b/k}; u_i=phi(omega_i t), t^k=z. Summing formal series f(phi(omega_i t)) filters the powers divisible by k. Lagrange inversion yields
\[
 [z^m]\sum_i f(u_i)=\frac1m [w^{km-1}] f'(w)(1+w)^{bm}\quad(m>=1).
\]
For f(w)=-log(1-Yw), the right hand side is (1/m)sum_{r=1}^{km}Y^r binom(bm,km-r). Similarly the v roots give the X sum. Multiplying the equations u_i=omega_i t(1+u_i)^{b/k} gives E=prod_i(1+u_i)^{b/k}; apply the same filter to (b/k)log(1+w) to obtain [z^m]log E=binom(bm,km)/m. This proves the claimed log formula and expansion.

## Exact diagnostic

Run python3 check.py. Independently compare every coefficient with the activity-weighted prefix DP for 1<=k,l<=5, 1<=n<=7 (175 full bivariate checks). Also compare against the defining rank-subset expansion using exhaustive subsets whenever (k+l)n<=16 (68 checks). For each subset the rank is obtained greedily by scanning the nested prefix capacities of the upper path; rejecting a chosen element when its prefix quota is exhausted never decreases the optimal cardinality. The k=l=2 base counts are 1,6,53,554,6362,77580,986253. Diagnostics are not a formalization of the proof.

References:
- https://doi.org/10.1016/S0097-3165(03)00122-5 ; https://arxiv.org/abs/math/0211188
- https://doi.org/10.1016/j.tcs.2005.08.017 ; https://arxiv.org/abs/math/0311242 (full bivariate formula in §5).
