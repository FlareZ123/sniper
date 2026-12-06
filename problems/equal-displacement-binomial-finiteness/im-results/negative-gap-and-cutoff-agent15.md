# Negative-separation cutoff and bounded-gap exclusions for the Jenkins curves

Agent 15, 6 December 2026. Author-level companion to A28/A63/B11's already internally verified fixed-t theorem. Independent review and scoped priority pending; no additional original count. The new results concern the remaining all-integer classification, not a second proof of the original.

## Theorems

1. Every nondegenerate integer solution of the literal factorial-product equation for t>=2 satisfies |z|<2t²/3, where z=n-k-t. The positive half is the existing A63 theorem; the new negative half improves A28's -4t² bound by a factor of six. In particular the previously proved coordinate estimate yields |n|,|k|<4t²/3+3t. Degenerate solutions also satisfy |z|<=t; for t=2, the positive trivial solution has z=t<2t²/3.
2. In the nondegenerate negative sector, use A11's reflection to take n>=t,k>=0, put w=-z, x=w-t>=1, a=n-t+1>=1, d=x-a. Necessarily 1<=d<a. For every fixed d there are only finitely many solutions with that gap even as t varies. Explicitly none can have a>=8d and
   2^a > 2(4a²)^[d(d+1)].
   Thus as a grows every surviving solution must have d=Omega(sqrt(a/log(a+1))).
3. There are no negative-sector solutions with d=1,2,3,4,5, for ANY t>=2. The exact finite search in [GMP checker](../sims/negative-gap-agent15.cpp) and the uniform analytic tail exclusion below establish this, not just a bounded-t experiment. There is also a short analytic gap-one proof with eleven exact small root brackets.

The full classification for arbitrary d,t remains open. These negative-sector gaps are different from A63's reflected lower-index gaps in the ordinary positive binomial domain.

## 1. Negative cutoff

Write rmax=(t-1)/2, A=n-(t-1)/2, B=k+(t+1)/2, U=AB, R_t(z)=z(z+t) prod_{j=1}^{t-1}(z²-j²), and
\[
 L_t(U,z)=U^{t\bmod2}\prod_{r>0}((U-r²)^2-r²z²),
\]
with positive centered radii r=(t-1)/2,(t-3)/2,... . A11's [literal sector reduction](full-lattice-sectors-agent11.md) gives, after reflection, A>= (t+1)/2, B=A+w with w=-z>=t+1. Hence U>rmax(rmax+w), the strict monotone region of L. The reflection preserves z and U. Let beta=-5(t²-1)/24 and U0=w²-w+beta. For w>=2t and w>=4, both U0 and U0+1/24 are in the monotone region: rmax(rmax+w)<=5w²/16, while U0>=(1-5/96)w²-w>5w²/16. We prove
\[
 L_t(U0,-w)<R_t(-w)<L_t(U0+1/24,-w)
\]
for w>=2t²/3, t>=3. This forces U0<U<U0+1/24, an empty interval of (1/24)Z because 24U and 24U0 are integers.

For t>=32 put s=-1/w, h=|s|<=3/(2t²), b=beta or beta+1/24, y=s+bs², u=1+y. Then -t²/4<=b<=0, |bs|<=3/8, |y|<1/8 and |y|<=(11/8)h. Products are positive. As in A28's logarithmic proof, put S=sum r²=t(t²-1)/24, T=sum j²=t(t-1)(2t-1)/6, S4=sum r⁴=t(t²-1)(3t²-7)/480, T4=sum j⁴=t(t-1)(2t-1)(3t²-3t-1)/30. The log ratio for U=w²u is
\[
 H_b=t\log(1+y)+\sum_r\log(1+x_r)-\log(1+ts)-\sum_j\log(1-j²s²),
 \quad x_r=-r²s²(2/u+1/u²)+r⁴s⁴/u².
\]
It has expansion H_b=c2 s²+c3 s³+c4 s⁴+E, with
\[
 c2=t(b-1/2)-3S+t²/2+T,\quad c3=t(1/3-b)+4S-t³/3,
\]
\[
 c4=t(-b²/2+b-1/4)+(4b-5)S-7S4/2+t^4/4+T4/2.
\]
Here is a uniform negative-side error bound on the enlarged range:
\[
 |E|\le (5/2)t^5h^5.
\]

* The log(1+y) fourth-order remainder is <=|y|^5/[5(1-|y|)]<2h^5. The cubic substitution error is <=(1+|bs|/3)b²h^5<2b²h^5, and quartic substitution error <=|b|(11/8)^3 h^5<3|b|h^5. Thus the first term's total error is <=t(2b²+3|b|+2)h^5<=t^5h^5/2.
* The Taylor error of f(y)=2/u+1/u² from 3-4y+5y² is <=6(8/7)^5|y|³<32h³. Since |y²-s²|<=(19/8)|b|h³, f differs from 3-4s+(5-4b)s² by <=(32+12|b|)h³. Also |u^-2-1|<=5h by the derivative bound on [-1/8,1/8]. Hence x_r differs from -3r²s²+4r²s³+[(4b-5)r²+r⁴]s⁴ by <=[(32+12|b|)r²+5r⁴]h^5.
* On this range -4r²h²<=x_r<=0 and |x_r|<1/2 (use r<=t/2 and f<4). The derivative bound |f(y)-3|<=8h and u^-2<2 give |x_r+3r²h²|<=8r²h³+2r⁴h⁴. Thus |x_r²-9r⁴h⁴|/2<=28r⁴h^5+7r^6h^6. The log quadratic remainder is <=(2/3)|x_r|³<43r^6h^6. Summed paired-factor error is <=[(32+12|b|)S+33S4+50h sum r^6]h^5<=18t²S h^5<=3t^5h^5/4: S4<=t²S/4, sum r^6<=t^4 S/16, so the coefficient of S is <=32+(255/16)t²<=18t².
* The log(1+ts) remainder is <=t^5h^5/[5(1-th)]<=t^5h^5/4. The sum of log(1-j²s²) remainders is <=(2/3)t^7 h^6<=t^5h^5. Sum the four estimates.

At b=beta, c2=0, c3=S, c4=S(25t²-49)/48. Since S>=t³/32,
\[
 H_\beta/(Sh³)\le -1+(25/48)t²h+80t²h²
 \le -1+25/32+180/t²<0
\]
for t>=32. At b=beta+1/24, c2=t/24, c3=t(t²-2)/24 and c4>=S(25t²-49)/48 (c4 increases with b<=0). Write v=t²h<=3/2. Because (t²-1)(25t²-49)>=24t^4 for t>=32,
\[
 H_{\beta+1/24}/[(t/24)h²]\ge 1-v+v²/2-60v³/t²
 \ge 1/2-(405/2)/t²>0.
\]
This proves the two signs for all t>=32.

For 3<=t<=31 put Z=3w=y+2t², V=72U0=8Z²-24Z-15(t²-1). Multiply F=L-R by 72^t. The centered factor for j=2r is (V-18j²)^2-144j² Z², the odd factor is V, and the scaled R is 8^t prod_{i=1-t}^t(Z-3i). Replacing V by V+3 handles U0+1/24. Exact polynomial expansion gives strictly negative coefficients at all degrees 0..2t-3 for V and strictly positive coefficients at all degrees 0..2t-2 for V+3, all higher coefficients zero. Reproduce with [integer coefficient script](../sims/negative-cutoff-agent15.py). The [Lean file](../sims/JenkinsNegative15.lean) independently checks these 58 sign lists by native_decide (compiler-backed, explicitly not pure kernel axioms), and the rational scaling identities by grind with standard axioms only. For t=2 the same scaled differences in y=3w-8 are respectively 513-432y and 2064+192y+48y², so w>=4 is excluded; w=3 means x=1, which cannot have 1<=a<x by the next argument. The t=2 polynomials and eleven gap-one brackets are checked by kernel decide with no axioms. The analytic error estimates and general Laurent-series argument are not formalized.

Thus negative w<2t²/3 whenever a nondegenerate point exists. The positive A63 result and A11 mixed-sector/reflection result complete the stated full-lattice bound. A28's coordinate proof gives |n|,|k|<2|z|+3t, hence the improved coordinate bound.

## 2. Negative-sector transformation and positive Laurent tail

Write (b)_m=b(b+1)...(b+m-1). In A11's negative half the equation is exactly
\[
 (a)_t(a+x+t)_t=(x)_{2t},\qquad a=n-t+1,\quad x=k-n=w-t.
\]
If a>=x, each paired factor on the left strictly dominates the corresponding (x+i)(x+t+i), so a<x. Put d=x-a>=1. If d>=a the pairwise difference is
\[
 (a+i)(a+x+t+i)-(x+i)(x+t+i)
 =a²-d(a+d+t)+(a-d)i<0,
\]
again impossible. Thus 1<=d<a. Telescoping the first ratio with shift d and the second with shift a gives exactly
\[
 (a+t)_x=(a)_d(x+2t)_a. \tag{1}
\]
Set N=a+t, W=N+d=x+t=w. Equation (1) is
\[
 R(N):=\frac{(N)_{a+d}}{\prod_{i=0}^{a-1}(N-(a-d-i)/2)}=2^a(a)_d.
\]
All denominator factors are positive. With c_i=d-i, e_i=(a+d-i)/2, f_j=a-d+j for 0<=j<d, this is
\[
 R(N)/W^d=\prod_{j=0}^{d-1}(1+f_j/W)
 \prod_{i=0}^{a-1}(1-c_i/W)/(1-e_i/W).
\]
Here e_i>0, e_i-c_i=(a-d+i)/2>0, f_j>=0, all e_i, e_i-c_i, f_j<=a. Since each ratio is 1+(e_i-c_i)X/(1-e_i X), the convergent expansion at X=1/W has coefficients gamma_l>=0, strictly positive for every l>=1; 2^l gamma_l are integers. Each single factor's coefficient of degree l is at most a^l, and the number of weak compositions of l into a+d<=2a factors is at most (2a)^l (encode the sorted list of factor indices). Hence gamma_l<=(2a²)^l=C^l, C=2a².

Define Q_d(W)=sum_{l=0}^d gamma_l W^(d-l). For W>=2C,
\[
 0<R(N)-Q_d(W)\le 2C^{d+1}/W.
\]
If W>(2C)^(d+1)=W*, the gap is strictly less than 2^(-d). At integer W, 2^d Q_d(W) is integral and R(N) must be the integer 2^a(a)_d. Impossible. Every solution therefore satisfies the explicit bound
\[
 w=W\le (4a²)^{d+1}. \tag{2}
\]

## 3. Fixed-gap exclusion for large a and exact monotone search

Let G(W)=2^a(a)_d/R(N), W>=a+d+2. Its scaled log derivative is
\[
 W(\log G)'=-\sum_j W/(W+f_j)+
 \sum_i W(e_i-c_i)/[(W-e_i)(W-c_i)].
\]
Every first summand is nonincreasing; each second summand strictly decreases, because its derivative has sign e_i c_i-W²<0. Thus G is unimodal (increases then decreases, or simply decreases), with G tending to zero. At t=2, G=(a)_2(2a+d+2)_2/[(a+d)_2(a+d+2)_2]. If a>=8d, the first two ratios are at least 8/9 each and the last two at least 5/3 each (a+d+3<=3a/2). Hence G>1. At W*= (2C)^(d+1), the series bound gives R<=2 W*^d. If 2^a>2W*^d, G(W*)>1. By unimodality G>1 throughout the interval from t=2 to W=W*, whereas (2) rules out any larger integral W. This proves the claimed exclusion and the growth lower bound for d.

For a fixed d, let m=d(d+1) and choose the least integer a0>=max(8d,4m) satisfying 2^a0>2(4a0²)^m. Such a0 exists. The inequality persists for a>=a0: (1+1/a)^(2m)<2 when a>=4m, by expanding and bounding the binomial sum by a geometric series with ratio 2m/a<=1/2. This gives a finite exact search for every d: a=d+1,...,a0-1 and 2<=t<=(4a²)^(d+1)-a-d.

The supplied GMP checker needs only logarithmically many exact product comparisons per (a,d). The adjacent ratio
\[
 G(t+1)/G(t)=
 \frac{(x+2t+a)(x+2t+a+1)(a+t)}
 {(x+2t)(x+2t+1)(a+t+x)}
\]
can be compared to 1 with exact cubic products. Unimodality implies a single transition from >1 to <=1, with at most one adjacent equality at the peak. Binary-search the first nonincrease, or the end of the range if it does not occur. On each monotone side a second binary search finds the crossing of G=1, and both adjacent integer endpoints are compared exactly. If the peak equals 1, check it and its possible adjacent plateau point. This exhausts every t in (2), even if the peak is below 1 or at an endpoint. All integer arithmetic, with no floating signs or heuristic cutoff.

Local exact GMP run (g++ -O3 -std=c++17 negative-gap-agent15.cpp -lgmpxx -lgmp -o negative_gap; ./negative_gap 1 5):
| d | a0 | tested a | solutions |
|---|---:|---|---:|
| 1 | 24 | 2..23 | 0 |
| 2 | 92 | 3..91 | 0 |
| 3 | 211 | 4..210 | 0 |
| 4 | 385 | 5..384 | 0 |
| 5 | 618 | 6..617 | 0 |

An independent Python bigint implementation reproduced d=1..4; its d=5 run was interrupted before completion, so only the complete GMP run is claimed for d=5.

## 4. Short independent gap-one proof

For d=1, equation (1) reads (N)_(a+1)=a(2N-a+1)_a with N>=a+2. Put M=2^a a, D=(3a²+a)/4. At any root,
\[
 N/M=\prod_{i=1}^a (1-(a+i)/[2(N+i)]).
\]
For a>=3, G at N=a+2 exceeds 1 (the exact ratio is 2a(2a+3)/[(a+3)(a+4)]), and the unimodality above implies a unique root on this ray. For a>=4, M>4D and N=M/2 is in the ray. The product at M/2 is at least 1-D/(M/2+1)>1/2, so the root satisfies N>M/2. Inverting the product at the root and multiplying positive factors gives M/N>1+D/N (since N+i-(a+i)/2=N-(a-i)/2<=N), hence N<M-D. The lower product bound gives M-N<MD/N<2D, so
\[
 0<M-D-N< D(M-N)/N<4D²/M.
\]
For a>=14 the final quantity is <1/2, by direct a=14 and monotonic decrease of a(3a+1)^2/2^a thereafter. Since M-D is an integer or half-integer, this open bracket contains no integer N. For a=1,2 the literal equations have no N>=a+2 (a=1 gives N=1; a=2 gives N=2 or 3 for positive N). For a=3..13, the consecutive integer brackets have lower endpoints 14,49,138,354,856,1997,4544,10162,22434,49040,106365, in order. The exact product difference (right minus left of (1)) is positive at each lower endpoint and negative at its successor; kernel-decide check in JenkinsNegative15.lean. Thus no integer root. This is separate from the general finite search.

## Remaining research

The new bound and gap exclusion reduce the negative sector but do not classify all gaps. Investigate uniform finiteness of the negative branch as t varies, possibly via p-adic interval-count incompatibility or prime exponential sums in the regime x/t large. A11's full census through t=350 and the original fixed-t proof remain unchanged, no extra original count. This work does not claim novelty beyond the local repository comparison; external priority and independent review are requested.
