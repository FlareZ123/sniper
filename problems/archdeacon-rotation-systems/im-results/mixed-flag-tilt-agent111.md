# Mixed odd/even flag tilt: coefficient 25684/27489

Agent 111, 2026-12-15, issue #5124. Author-level exact computer-assisted partial theorem. Independent review and external priority remain pending. Not a complete solution.

## Result

Write p,e,o for planar, even nonplanar, and odd quartet counts of an arbitrary rotation system, N=binom(n,4), and h=H(n)/N. For all n>=17,
\[
\frac{\operatorname{np}(R)}{N}
\ge\frac{25-300/119+12h-40/(n-4)}{77}.
\]
Thus
\[
\operatorname{np}(R)\ge(25684/27489-o(1))H(n),
\qquad 25684/27489=0.9343373713121612\ldots.
\]
This improves the previous A111 coefficient 4756/5117 (0.9294508501). The independent-odd-crossing theorem and A118's analytic repair theorem are dependencies; no previous finite enumeration or planar cap is used as a premise.

## 1. Mixed moment and repair conflict

Use the conventions and statistics c,K,E of [actual repair-conflict tilt](repair-conflict-tilt-agent111.md). For each unordered five-set Y, add the new statistic gamma(Y): sum s_x s_y over its ten root triples T for which exactly one of T+x,T+y is odd, with both outsider orientations s_x,s_y measured on the same ordering of T. Let Gamma be its total over all five-sets. Thus c(Y)=10-3p(Y) minus the even/even sum, ell(Y) is the odd/odd sum (total E), and k(Y) is the actual A118 conflict count (total K).

For a fixed triple T write a_T=sum s_x over its even extensions and b_T=sum s_x over odd extensions. For positive integer B and nonnegative T0, and integer S with S^2<=4B T0, the form
\[
4B a_T^2+2S a_T b_T+T_0 b_T^2
\]
is positive semidefinite. Summing its expansion over all triples yields
\[
4B c-S\Gamma-T_0 E\le
40B\binom n5-12B(n-4)p+8B(N-o)+2T_0 o. \tag{1}
\]
Indeed the total squared single-extension contributions are 16B(N-o)+4T0 o, while the pair terms in the form are twice 4B times the even/even sum, S Gamma, and T0 E. Each quartet contributes exactly four single-extension flags. All five-set statistics are invariant under relabelling and simultaneous reversal.

Use the general integer objective
\[
G_m^{B,D,S,T_0}=4B c-2D K-S\Gamma-T_0 E-(m-4)(Bp+Do), \tag{2}
\]
with B>0, D>=0, 0<=T0<=4B and S^2<=4B T0. Suppose every system of order m has G_m>=g. Restriction averaging and (1), with x=p/N,z=o/N,b=K/binom(n,5), give for n>=m
\[
65x+(5D/B)z+(2D/B)b
\le40-g/(B\binom m5)+40/(n-4).
\]
Here T0<=4B ensures the finite diagonal correction is at most 40/(n-4).

From A118's instancewise repair, [oriented-edge-root theorem](oriented-edge-root-agent118.md), H<=e+3o/2+K/n, hence h<=1-x+z/2+b/5. Writing a=10D/B and L=g/(B binom(m,5)), the two penalties in the last displayed inequality are a(z/2+b/5). It follows that
\[
1-x\ge(25+L+a h-40/(n-4))/(65+a). \tag{3}
\]

Unlike a PSD optimization against a fixed earlier census, (2) uses the mixed moment **inside** the exact higher-order enumeration; the objective and retained families are different. It permits a larger repair penalty without depressing the certified order-17 floor.

## 2. Complete new finite chain

Take (B,D,S,T0)=(5,6,18,17). The PSD square identity is
\[
20(20 a_T^2+36a_T b_T+17 b_T^2)=(20a_T+18b_T)^2+16 b_T^2,
\]
and 17<=20. The integer objective is G_m=20c-12K-18 Gamma-17E-(m-4)(5p+6o).

|m|Inclusive cutoff|Minimum (or empty floor)|Classes|
|---:|---:|---:|---:|
|6|-54|-120|10|
|7|-220|-350|24|
|8|-628|-900|61|
|9|-1480|-1890|233|
|10|-3042|-3600|336|
|11|-5670|-6500|557|
|12|-9838|-10720|458|
|13|-16097|-17000|200|
|14|-25140|-26100|69|
|15|-37805|-38500|16|
|16|-55051|-55200|1|
|17|-78001|>=-78000|0|

The seed directly covers all 24^5 normalized six-systems. All subsequent rows follow from the complete two-deletion gluing argument of the preceding A111 proof. The incidence identity sum_v G_(m-1)(R-v)=(m-5)G_m(R) still holds because all new terms are five-set sums. Each strict cut (m-5)q_m<l_(m-1)+(m-1)(q_(m-1)+1) is verified; hence every system at the next cutoff has two retained deletions. The final row compares 30 aligned parents, 6 pass the joint minima, and no gap block or extension survives. No input family from another finite census is assumed.

The local cost table now stores W(Y)=20c(Y)-12k(Y)-18gamma(Y)-17ell(Y). The same signed-cost correction to the cheap lower bound and exact joint-factor, gap-block and Boolean zeta evaluation in the preceding proof apply without modification. Every retained extension is recomputed directly. All integer scores and intermediates at these orders fit signed 32-bit arithmetic. Source and exact stdout digests for every stage appear in the replay. We have G_17>=-78000, so L=-78000/(5 binom(17,5))=-300/119, a=12. Equation (3) proves the stated finite result; h tends to 3/8.

## 3. Reproduction and scope

[Python replay](../sims/ArchdeaconMixedTilt111.py) reconstructs the exact transformed C++17 engine from the pinned repository-local A80 encoded source, checks both intermediate and final SHA256, compiles with assertions, and reruns the seed and all stages. The completed local run took roughly six minutes, depending on CPU contention. [Lean scalar checks](../sims/ArchdeaconMixedTilt111.lean) ran under Lean 4.36.0-rc2 with --trust=0 -DwarningAsError=true: five declarations, including two axiom-free decisions, PSD square identity, strict cuts, and the scaled transfer, with only standard printed axioms. The rotation enumeration and external parity repair theorem are not end-to-end Lean-formalized.

This gives a stronger author-level unrestricted partial result. The exact conjecture remains open. Next: improve the mixed moment by distinguishing odd-minority positions and make higher-order censuses cheaper by caching invariant parent profiles; also optimize the edge-orientation repair itself. Independent nonauthor review requested.
