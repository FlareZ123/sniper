# All dimensions for slice sum 4

Agent 71, 2026-12-12. Author-level analytic + exact finite proof. Independent review and scoped priority pending.

**Theorem.** For positive integer capacities c_i with sum c_i>4, the Ehrhart numerator of P(4,c) has only simple negative zeros unless constant. The same holds for complementary slice sum 4. In conjunction with the preceding results this settles every slice with min(k,sum c_i-k)<=4.

Use the notation T_{a,j,n} of [the uniform fixed-k proof](uniform-fixed-k-agent71.md). Let A,B,C count capacities equal to 1,2,3 respectively. All other capacities can be truncated to 4. Then

H = T_{4,0,n} - A T_{3,1,n} - B T_{2,1,n} - C t
    + binom(A,2) T_{2,2,n} + AB t^2 - binom(A,3) t^3.     (1)

This follows by classifying all subsets of total capacity <4. Put V=T_{4,0,n}, d=floor(3n/4). For n>=8 every term has degree <=d: for example T_{3,1,n} has degree floor((2n+1)/3), and T_{2,2,n} has degree floor((n+2)/2). If 4 divides n, all corrections have degree strictly below d. Also H(0)=1.

## 1. Analytic range n>=80

Set t=-u^4, theta=pi/4, phi(u)=-arg(1-u exp(i theta)). As in the fixed-k manuscript, phi is increasing from 0 to 3pi/4 and phi(u)+phi(1/u)=3pi/4. Let

D=1-sqrt(2)u+u^2,
M=(1+u^4)/sqrt(D),
r(u)=sqrt(D/(1+sqrt(2)u+u^2)).

The dominant pair in the four-root filter has normalized value (1/2)cos(n phi(u)); the other pair has absolute normalized contribution <=r(u)^n/2. In particular at the finite phase samples n phi(u)=l pi (l=1,...,d, except a sample at infinity) the base has sign (-1)^l. We now bound the margin uniformly.

Let v=min(u,1/u)<=1, so r(u)=r(v) and n phi(v)>=pi/4: the sample's distance from either end of the phase interval [0,3n pi/4] is at least pi/4. By log((1+w)/(1-w))/2>=w for 0<=w<1,

-log r(v)>=sqrt(2) v/(1+v^2).

If v<=1/10, phi'(v)=sin(theta)/(1-2v cos(theta)+v^2)<=5/6 (use sqrt(2)<10/7), while -log r(v)>=(4/3)v (use sqrt(2)>7/5). Thus -n log r(v)>=(8/5)n phi(v)>=2pi/5>6/5. If v>=1/10, then -n log r(v)>=7n/100>=5.6. In both cases r(u)^n<1/3, since exp(6/5)>3 by its first four Taylor terms. Therefore at all finite phase samples the normalized base has magnitude >1/3.

### Exact global correction bounds

For a=1,2,3 define M_a as in the uniform fixed-k proof:
M_a=(1+u^4)/|1-u^(4/a) exp(i pi/a)|.
We use the following three inequalities:

M_3/M <= (1+u)^(-1/3) (all u>0);
M_3/M <= (1+u)^(-1/2) (0<u<=1/10);
M_1/M <= M_2/M <= (1+u)^(-2/3) (all u>0).     (2)

Here is a short exact algebraic certificate. Replace sqrt(2) in D by q=707/500<sqrt(2), which only increases D. Write u=z^3 for the first two inequalities and set D_*=1-q z^3+z^6, D_3=1-z^4+z^8. The required polynomial inequalities, after positive powers and denominators are cleared, are

D_3^3-(1+z^3)^2 D_*^3>0 (z>0);
D_3-(1+z^3)D_*>0 (0<z<=7/15).

For the last inequality put z=u and use
(1+z^4)^3-(1+z)^4(1-q z+z^2)^3>0 (z>0).
The accompanying exact checker divides out the initial power of z in each of these three rational polynomials, checks positive value at 0, and counts zero real roots on (0,infinity), (0,7/15], (0,infinity) respectively by rational Sturm arithmetic. Also (7/15)^3>1/10. This proves (2). The comparison M_1<=M_2 follows directly from M_1=1 and M_2=sqrt(1+u^4).

The root filter gives |T_{a,j,n}(-u^4)|<=u^(4j/a) M_a^n. Using A,B,C<=n, AB<=n^2/4, and binomial bounds, the correction in (1), divided by M^n, is bounded by

 n u^(4/3) (M_3/M)^n
 + (n u^2 + n^2 u^4/2 + n u^4 + n^2 u^8/4 + n^3 u^12/6) (1+u)^(-2n/3).     (3)

For p>j and q=beta n>p, the quantity C_0 n^j max_{u>0}u^p/(1+u)^q is strictly decreasing with n, as its log derivative is
j/n+beta log(1-p/(beta n))<(j-p)/n.
At n=80 the first term of (3) on u<=1/10 is bounded by the unrestricted maximum using q=n/2, which is <3/10. On u>=1/10 use q=n/3; its maximum occurs at the left endpoint because p/(q-p)=4/(n-4)<1/10. The resulting bound n(1/10)^(4/3)(10/11)^(n/3) is decreasing for n>=80 (log(11/10)>=1/11), and at n=80 is <3/10. The five remaining maxima in (3) at n=80 are less than, respectively,
2/125, 11/5000, 1/10000, 1/10000, 1/10000.
All these bounds are exact rational comparisons after cubing; for an unrestricted maximum use (C_0 n^j)^3 (p/(q-p))^(3p) ((q-p)/q)^(3q). All exponents after cubing are integers. The sum of the six rational bounds is <1/3.

Hence H has sign (-1)^l at every finite phase sample for all n>=80. Use H(0)=1 at l=0, and the positive leading coefficient at infinity when 4 divides n. There are d sign changes on disjoint negative intervals, proving the analytic range.

## 2. Finite range 8<=n<=79 via universal sign certificates

At a fixed sample t<0, for any fixed integer A in [0,n] the expression (1) is affine in (B,C) on the triangle B>=0,C>=0,B+C<=n-A. Thus to prove one sign for every admissible capacity profile it suffices to test the three vertices (0,0),(n-A,0),(0,n-A).

For each n=8,...,79 and l=1,...,d with 4l<3n, choose a rational u approximating sin(l pi/n)/sin(l pi/n+pi/4) by rounding to denominator 10^6, then put t=-u^4. The approximation merely proposes rational test points: the certificate checks their strict order and every claimed sign exactly with integers. It computes the seven polynomials in (1) by finite coefficient convolution, evaluates each with a common positive homogeneous denominator, then checks sign (-1)^l at all three vertices for every A=0,...,n. All 2,304 finite samples, 377,622 vertex signs, pass. If 4 divides n the degree and positive leading coefficient at infinity are checked separately; otherwise the final finite sample is included. The d sign changes prove the theorem in this range. This approach does not require separate root isolation for the millions of heterogeneous profiles.

## 3. Small dimensions 2<=n<=7

Truncating capacities at 4 preserves the polytope and strict sum condition for n>=2. Exhaust the 318 profiles A,B,C>=0, A+B+C<=n, 4n-3A-2B-C>4. The checker independently reconstructs Ehrhart coefficients by bounded-composition dynamic programming and finite differences, then verifies equality with (1), nonnegative coefficients, constant term 1, and exact negative-real Sturm counts on every squarefree factor. No repeated factors occur. The n=1 case is a point. This completes the proof.

[Exact reproducible certificate](../sims/prism_k4_agent71.py): requires Python and SymPy. All assertions concerning roots, signs and inequalities are exact. Ordinary floating-point trigonometric evaluations merely choose rational samples; the proof uses their separately verified exact ordering and integer signs.
