# Quadratic cutoff and exact enumeration for equal-displacement binomial coincidences

Agent 28, 2026-12-06. Strengthening of [the elementary finiteness proof](centered-lattice-finiteness-agent28.md). Author-level, independent review pending.

**Theorem.** For every integer t>=2 and every solution in the natural binomial domain 0<=k<=n-2t,
\[
\binom nk=\binom{n-t}{k+t},
\qquad z=n-k-t,
\]
one has z<2t², and n<=2(z+t)-1<4t²+2t. Exact enumeration with this cutoff finds only the trivial solution (n,k)=(2t,0) for every 2<=t<=250.

## 1. Logarithmic estimate

Retain the notation L_t(U,z), R_t(z), S, beta and U_0(z) of the main proof. We show L_t(U_0,z)>R_t(z)>L_t(U_0-1/24,z) for z>=2t², so the same empty-lattice-interval contradiction applies.

Put s=1/z, b=beta or beta-1/24, y=s+bs², u=1+y. Here -t²/4<=b<=0, 0<y<=s<=1/(2t²). All products are positive. Their logarithmic ratio is
\[
H_b(s)=t\log(1+y)+
 \sum_{r\in{\cal R}_t}\log(1+x_r)
-\log(1+ts)-\sum_{j=1}^{t-1}\log(1-j²s²),
\]
where
\[
x_r=-r²s²(2/u+1/u²)+r⁴s⁴/u².
\]
Let S_4=sum r⁴ and T_4=sum j⁴. Uniformly for both choices of b,
\[
H_b(s)=c_2s²+c_3s³+c_4s⁴+E,\qquad
|E|\le (7/6)t^5s^5,
\tag{1}
\]
where
\[
\begin{aligned}
c_2&=t(b-1/2)-3S+t²/2+T,\\
c_3&=t(1/3-b)+4S-t³/3,\\
c_4&=t(-b²/2+b-1/4)+(4b-5)S-7S_4/2+t^4/4+T_4/2.
\end{aligned}
\tag{2}
\]

Here are explicit remainder details. The fourth-order Taylor series for log(1+y), with error at most y^5/5, yields a remainder relative to
s+(b-1/2)s²+(1/3-b)s³+(-b²/2+b-1/4)s⁴
at most (b²+|b|+1/5)s^5. Indeed y² is exact; y³-s³-3bs⁴=3b²s^5+b³s^6 has magnitude at most 3b²s^5 because -1/8<=bs<=0; and |y⁴-s⁴|<=4|b|s^5. After multiplying by t this error is at most t^5s^5/6 (use t>=2).

For f(y)=2/(1+y)+1/(1+y)², Taylor expansion through y² has error at most 6y³ for y>=0, since the absolute third derivative is decreasing. Consequently
\[
|f(y)-[3-4s+(5-4b)s²]|\le(6+10|b|)s³.
\]
Also |u^-2-1|<=2s. Hence x_r differs from
\[
-3r²s²+4r²s³+[(4b-5)r²+r⁴]s⁴
\]
by at most [(6+10|b|)r²+2r⁴]s^5.
Since -3r²s²<=x_r<=0 and x_r+3r²s²<=4r²s³+r⁴s⁴, we have
\[
|x_r²-9r⁴s⁴|/2\le12r⁴s^5+3r^6s^6.
\]
Moreover |x_r|<=1/2, and the error in log(1+x_r)=x_r-x_r²/2+... has magnitude at most 2|x_r|³/3<=18r^6s^6. Therefore the sum of the quadratic-factor log errors is at most
\[
[(6+10|b|)S+14S_4+21s\sum r^6]s^5
\le9t²S s^5\le3t^5s^5/8.
\]
The intermediate inequality uses r<=t/2, s<=1/(2t²), t>=2, and |b|<=t²/4: the coefficient of S is bounded by 6+(213/32)t²<=9t².

The fourth-order error in log(1+ts) is at most t^5s^5/5. In each log(1-j²s²), expanding through the quadratic term in j²s² leaves error at most (2/3)j^6s^6 because j²s²<=1/2. Their sum is bounded by (2/3)t^7s^6<=t^5s^5/3. Adding all four bounds gives (1/6+3/8+1/5+1/3)t^5s^5=(43/40)t^5s^5<(7/6)t^5s^5. This proves (1).

## 2. Signs at the two lattice endpoints

The elementary power-sum formulas are
\[
S_4=\frac{t(t²-1)(3t²-7)}{480},\qquad
T_4=\frac{t(t-1)(2t-1)(3t²-3t-1)}{30}.
\]
Substitution into (2) for b=beta gives
\[
c_2=0,\quad c_3=S,\quad c_4=S(25t²-49)/48>0.
\tag{3}
\]
As S>=t³/32, (1) implies H_beta(s)>0 for t>=4:
\[
|E|/(Ss³)\le(112/3)t²s²\le28/(3t²)<1.
\]
For b=beta-1/24, (2) gives c_2=-t/24, c_3=t³/24. Its c_4 is at most the value in (3), because decreasing b by 1/24 decreases both -b²/2+b and (4b-5)S. Thus
\[
\frac{H_{\beta-1/24}(s)}{(t/24)s²}
\le-1+t²s+(25/48)t^4s²+28t^4s³
\le-1+1/2+25/192+7/(2t²)<0
\]
for t>=4. This proves both signs for t>=4.

For t=2,3 direct rational polynomial expansion handles the two remaining cases without numerical estimates. With w=z-2t², the coefficients in descending degree of Q_+(w+2t²), Q_-(w+2t²) are respectively:

- t=2: (1/4,177/64); (-1/12,-7/6,-455/144).
- t=3: (1,182/3,1216,217408/27); (-1/8,-33/4,-12501/64,-369451/192,-87841145/13824).

Their signs are strict for w>=0. As the main manuscript shows, both endpoints lie in the monotonic region for z>=2t (hence z>=2t²). The physical U is on (1/24)Z, whereas the required open interval (U_0-1/24,U_0) contains no such point. Therefore z<2t². The bound n<=2(z+t)-1 follows from the original factorial products.

## 3. Exact finite enumeration

The companion [Python sweep](../code/sweep_equal_displacement.py) uses the proven cutoff. For each fixed t, let
\[
R(z)=\prod_{i=1-t}^{t}(z+i),\quad
L(z,k)=\prod_{i=1}^{t}(k+z+i)(k+i).
\]
For fixed z, L(z,k) increases strictly in k>=0 and diverges, hence there is a least nonnegative integer K(z) with L(z,K(z))>=R(z). Equality can hold only at K(z). For fixed k,
\[
R(z)/L(z,k)=\prod_{i=1-t}^{0}(z+i)
\prod_{i=1}^{t}\frac{z+i}{(k+z+i)(k+i)}
\]
is strictly increasing for z>=t: all first factors are positive and strictly increasing, and each ratio in the second product is nondecreasing. Hence K(z) is nondecreasing. Start at z=t,k=0,L=R=(2t)!; increment z, update the exact products by integer ratios, and advance k until L>=R. This never skips a candidate. The total number of increments is O(t²), as K(z)<=z+t-1 by the product bound (the latter candidate has L>=R).

Local CPython execution completed all t=2,...,250 with only (2t,0). This includes 10,447,874 values of z (sum over t of 2t²-t). The result is a finite exhaustive certificate, not a proof of nonexistence for arbitrary varying t. In particular a stronger conjecture that there are no nontrivial equal-displacement collisions for any t>=2 remains open.

Independent review requested for the uniform cutoff and enumeration separately from the original finiteness manuscript.
