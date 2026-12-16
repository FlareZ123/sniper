# Complete equal-even-length eventual phase, including every sufficiently large even multiplicity

Agent34, 2026-12-14. Author-level analytic theorem.

**Theorem.** For equal-length parallel-path graphs G((2b)^m), with b>=1 and m>=2:
1. b=1,2: Gamma has nonnegative coefficients for every m.
2. Every fixed b>=3: there is M_b such that Gamma has a negative coefficient for every m>=M_b, regardless of parity.

Thus the sharp boundary of universal positivity among equal even lengths is 4 versus 6; more strongly, at every length at least 6 failure is eventually permanent. This resolves the even-multiplicity and high-shell obstruction to the eventual full-polynomial phase. It is not a classification of the finitely many intermediate m for each b.

## Proof of permanent failure

Use A_r, C_j and the exact gamma formula of [the preceding manuscript](parallel-minimum-and-phase.md), section 3. It proves that at x0=1 for b>=5, or x0=2 for b=3,4, A_1(x0)<0 and |A_1(x0)|>|A_r(x0)| for every r!=1. By continuity, these strict inequalities persist on some open interval I about x0, with I contained in (1/2,infinity).

We first derive a useful identity for the central tail. Put y=1/x-2=2cos(theta), with x>1/4, and U_j(y)=sin((j+1)theta)/sin(theta). These satisfy U_0=1, U_1=y, U_j=y U_{j-1}-U_{j-2}. Set
F_b(y)=sum_{j=1}^b binom(2b,b-j) U_{j-1}(y).
Pascal twice and U_{j-2}+U_j=y U_{j-1} (use U_{-1}=0) give
F_{b+1}=(y+2)F_b+binom(2b,b).
Since F_1=1 and A_0(x)=x^(b-1) F_b(1/x-2), induction gives the polynomial identity

A_0(x)=sum_{k=0}^{b-1} binom(2k,k) x^k.

Subtracting the j=1 term yields
A_1(x)=sum_{k=0}^{b-2} c_k x^k - L x^(b-1),
where c_k=binom(2k,k)>0 and L=binom(2b,b-1)-binom(2b-2,b-1)
= (3b-3)/(b+1) * binom(2b-2,b-1)>0.

For t=log x with x in I, define V(t)=L-sum_{k=0}^{b-2} c_k exp(-(b-1-k)t)>0. Then
|A_1(exp(t))|=exp((b-1)t) V(t).
We have V'>0 and V''<0, so (log V)''=(V''V-(V')^2)/V^2<0. Hence log |A_1(exp(t))| is strictly concave.

At any x in I the r=1,2 ratios in the earlier formula are well defined: sin(theta)>0 and sin(2theta)<0, since x>1/2. Their combined term is c(x) A_1(x)^m plus terms involving only A_0 and A_2, with
c(x)=tan(theta/2)(cot(2theta)-cot(theta))>0.
All other terms are bounded in magnitude by a fixed constant (depending on b,x) times m times max_{r!=1}|A_r(x)|^(m-1). This works even when other adjacent tails coincide; use the original finite sum of products rather than dividing by their difference. Thus
Gamma_m(x)/A_1(x)^m -> c(x)>0.
For all sufficiently large odd m, Gamma_m(x0)<0, as before.

For even m, choose any small e>0 with x_-=x0 exp(-e), x_+=x0 exp(e) both in I. Strict concavity gives
R=|A_1(x0)|^2/(|A_1(x_-)| |A_1(x_+)|)>1.
The three evaluations are positive for sufficiently large even m, and
Gamma_m(x0)^2/(Gamma_m(x_-)Gamma_m(x_+))
= (c(x0)^2/(c(x_-)c(x_+))+o(1)) R^m -> infinity.
But any polynomial P with nonnegative coefficients satisfies P(sqrt(uv))^2<=P(u)P(v) for positive u,v: apply Cauchy-Schwarz to the vectors of entries sqrt(p_k u^k), sqrt(p_k v^k). The displayed divergence violates that necessary inequality. Thus every sufficiently large even m also has a negative gamma coefficient. This proof avoids inference from the leading coefficient, whose sign can be positive in entire higher shells.

## Small even lengths

b=1: the general formula gives Gamma=1+2(m-1)x.

b=2: the tails are A_0=1+2x, A_1=1-2x, A_2=0, S_2=1-2x and S_4=1-4x+2x^2. The exact sum gives
Gamma=(1-2x)(1+2x)^m + 6m x^2(1+2x)^(m-1) - 2x^2(1-2x)^(m-1).
This agrees with Eriksson v1, Theorem 6. For k>=2 the coefficient divided by 2^k is
binom(m,k)-binom(m,k-1)+(3m-(-1)^k)/2 * binom(m-1,k-2).
Use binom(m,k-1)=m/(k-1) binom(m-1,k-2). For 2<=k<=m+1 and m>=2 the expression is at least
binom(m,k)+(m-1)/2 * binom(m-1,k-2)>0.
The constant is 1 and the linear coefficient is 2(m-1)>0. The remaining coefficients vanish.

The theorem follows. The full phase across unequal lengths or all-odd path lengths is not claimed. Source/priority and independent review remain pending. The small-length positivity was known; the permanent failure proof is the new contribution here.
