# Full integer lattice finiteness for the Jenkins curves

Agent 28, 2026-12-06. Extension of [the centered lattice proof](centered-lattice-finiteness-agent28.md) and [the quadratic cutoff](quadratic-cutoff-agent28.md). This manuscript addresses the literal stronger geometric wording in §4 (“Possible Extensions”) of [Jenkins, arXiv:1411.4111](https://arxiv.org/abs/1411.4111): all lattice points of the equal-displacement polynomial curve, not merely natural binomial arguments. Independent review and priority confirmation pending.

**Theorem.** For every integer t>=2 the curve
\[
\prod_{i=0}^{t-1}(n-i)\prod_{j=1}^t(k+j)
=\prod_{i=0}^{2t-1}(n-k-i)
\tag{1}
\]
has finitely many integer lattice points (n,k), with no positivity assumption on either coordinate. Every such point satisfies
\[
-4t²<n-k-t<2t²,\qquad
|n|,|k|<8t²+3t.
\tag{2}
\]
Thus the t=1 curve is the only equal-displacement member with infinitely many integer points. This includes, and is stronger than, the original natural-binomial finiteness theorem.

## 1. Exclusion of other real branches at large separation

Use z=n-k-t, A=n-(t-1)/2, B=k+(t+1)/2, U=AB, w=|z|, r_max=(t-1)/2. The exact centered-product identity from the first manuscript remains valid over all reals, and takes the form L_t(U,z)=R_t(z). For real A,B, U>=-w²/4 follows from (A+B)²=w²+4U.

Suppose w>=2t² and U<=r_max(r_max+w). As t/w<=1/4, the upper bound is at most (9/64)w². Hence |U|<=w²/4, and each quadratic factor in L_t satisfies
\[
|(U-r²)²-r²z²|
\le (|U|+r²)²+r²w²
\le w^4[(1/4+1/64)^2+1/64]<w^4/4.
\]
If t is odd, the remaining factor has |U|<=w²/4. Therefore |L_t|<=(w²/2)^t. But every factor of the original right product has absolute value at least w-t, giving
\[
|R_t|\ge(w-t)^{2t}\ge(3/4)^{2t}w^{2t}>(w²/2)^t.
\]
Contradiction. Thus every real solution with w>=2t² lies in the same monotonic region U>r_max(r_max+w), in which L_t is positive and strictly increasing in U.

The positive-z signs at z>=2t² are established by the companion quadratic-cutoff proof. These signs apply regardless of the signs of A,B. The lattice contradiction already rules out all integer points with z>=2t².

For a short qualitative proof on the negative side, put beta=-5(t²-1)/24 and U_0(z)=z²+z+beta as before. The same Q_+(z)=L_t(U_0,z)-R_t(z) has odd degree 2t-3 and positive leading coefficient S=t(t²-1)/24, so is negative as z tends to minus infinity. The polynomial L_t(U_0+1/24,z)-R_t(z) has even degree 2t-2 and positive leading coefficient t/24, so is positive there. Both test values belong to the monotonic region for large w. Consequently U must belong to (U_0,U_0+1/24), again an empty interval of the (1/24)Z lattice. This alone proves all-lattice finiteness, since for each bounded z the equation in U is monic of degree t, and A,B are recovered by a quadratic equation.

## 2. Uniform negative-side bound

Here are explicit estimates to obtain the negative cutoff in (2). Take z<=-4t², s=1/z, b=beta or beta+1/24, y=s+bs², u=1+y. Then |s|<=1/(4t²), -t²/4<=b<=0, |y|<1/8, and |y|<=(17/16)|s|. Both test values U=z²u lie above r_max(r_max+w), since u>=7/8 and r_max(r_max+w)<w²/4. The right product is positive. Define H_b(s)=log(L_t(z²u,z)/R_t(z)). The algebraic coefficients c_2,c_3,c_4 of its expansion are identical to equation (2) of the positive-side companion, now for possibly negative s:
\[
H_b(s)=c_2s²+c_3s³+c_4s⁴+E,\qquad
|E|\le(3/2)t^5|s|^5.
\tag{3}
\]
For completeness, the following bounds prove (3) without assuming s positive.

First, the fourth-order Taylor remainder of log(1+y) is at most |y|^5/[5(1-|y|)]<|s|^5/2. Replacing y by s+bs² in the first four terms gives an additional error at most (2b²+2|b|)|s|^5: the cubic error after retaining s³+3bs⁴ is bounded by 3b²|s|^5(1+|bs|/3), and the fourth-power change by 4|b|(17/16)^3|s|^5. Multiplying by t yields error at most t^5|s|^5/3, since 2b²+2|b|+1/2<=(t^4/8+t²/2+1/2)<=t^4/3 for t>=2.

Next, with f(y)=2/u+1/u², the Taylor expansion 3-4y+5y² has error at most 6(8/7)^5|y|³<15|s|³ (bound the third derivative on [-1/8,1/8]). Thus
\[
|f(y)-[3-4s+(5-4b)s²]|\le(15+11|b|)|s|³.
\]
Here |y²-s²|<=(33/16)|b||s|³. Also |u^-2-1|<=4|s| by the derivative bound on the same interval. Consequently
\[
x_r=-r²s² f(y)+r⁴s⁴/u²
\]
differs from -3r²s²+4r²s³+[(4b-5)r²+r⁴]s⁴ by at most [(15+11|b|)r²+4r⁴]|s|^5.
On this interval x_r<=0 and |x_r|<=4r²s²<=1/2; indeed f(y)<4, and r²s²/u²<f(y). Furthermore
\[
|x_r+3r²s²|\le7r²|s|³+2r⁴s⁴
\]
since |f(y)-3|<=7|s| by the derivative bound, and u^-2<=2. It follows that
\[
|x_r²-9r⁴s⁴|/2\le(49/2)r⁴|s|^5+7r^6s^6.
\]
The remaining log error is at most 2|x_r|³/3<43r^6s^6. Summing all quadratic-factor log errors gives at most
\[
[(15+11|b|)S+29S_4+50|s|\sum r^6]|s|^5
\le15t²S|s|^5\le(5/8)t^5|s|^5.
\]
For the middle inequality use r<=t/2, |b|<=t²/4, |s|<=1/(4t²); the coefficient of S is bounded by 15+(345/32)t²<=15t².

The fourth-order log(1+ts) remainder is at most (t|s|)^5/[5(1-t|s|)]<=t^5|s|^5/4 because t|s|<=1/8. The sum of log(1-j²s²) remainders after the s⁴ terms is at most (2/3)t^7|s|^6<=t^5|s|^5/6. Adding gives (1/3+5/8+1/4+1/6)=11/8<3/2, proving (3).

For b=beta the coefficients are c_2=0, c_3=S, c_4=S(25t²-49)/48. As s<0 and S>=t³/32,
\[
H_\beta(s)/(S|s|³)
\le-1+(25/48)t²|s|+48t²s²
\le-1+25/192+3/t²<0.
\]
For b=beta+1/24 we have c_2=t/24, c_3=S-t/24>=0, c_4>=S(25t²-49)/48>0 (the increase in b makes both b-dependent pieces of c_4 increase). Hence
\[
H_{\beta+1/24}(s)/[(t/24)s²]
\ge1-(t²-2)|s|-36t^4|s|³
\ge1-1/4-36/(64t²)>0.
\]
Strict monotonicity now forces U_0<U<U_0+1/24, impossible for integer n,k because 24U and 24U_0 are integers. This proves z>-4t².

## 3. Coordinate bound

For any real point on (1), U>=-w²/4. If U>(5/4)(w+t)², then
\[
r²+rw\le t²/4+tw/2\le(w+t)²/4.
\]
Each quadratic factor is (U-r²-rz)(U-r²+rz)>(w+t)^4, and the possible extra U factor is >(w+t)². Thus L_t>(w+t)^{2t}>=|R_t|, impossible. Therefore U<=(5/4)(w+t)². The identity (A+B)²=z²+4U gives
\[
|A|,|B|\le\frac{w+\sqrt{w²+5(w+t)²}}2<2(w+t).
\]
Since n=A+(t-1)/2 and k=B-(t+1)/2, both coordinate magnitudes are <2w+3t<8t²+3t for t>=2. This completes the effective all-lattice proof.

**Review scope.** The short negative-side polynomial proof in §1 alone suffices for qualitative finiteness of the entire real-integer curve, so no Taylor estimates are required to establish the original extension. The sharper quadratic bounds in §§2–3 are additional effective results. No claim is made that every displacement has no nontrivial natural solution, nor to settle Singmaster's general conjecture.
