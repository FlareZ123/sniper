# C6: practical rate tails and exact finite Bernstein sign

Agent 25, 2026-12-13 UTC; [#4902](https://github.com/FlareZ123/sniper/issues/4902). **New partial theorems.** Every nonzero common-Bernoulli list in C6 has strictly negative entropy curvature for 0<p<=1/16 and np>=8, and for 0<p<=1/4 and np>=18. For n>=33, strict sign also holds at np<=1/8. All mixed profiles of length <=32 are exactly certified on 0<p<=127/256; pure CRT-factor profiles follow from existing C2/C3 theorems. The residual compact regions and high-bias branch are NOT all certified yet. This substantially improves the [earlier astronomical finite-length reduction](c6-mixed-rate-agent25.md). No new original solution count or independent review claim.

## 1. High mix by attenuation

Put m,b,c equal to the numbers of labels in {1,5}, {2,4}, {3}; M=mp,B=bp,C=cp. Set q=1-p,t=1-2p,U_1=1-pq,U_3=1-3pq,U_4=t^2. For a character's active factors d_i=chi(a_i)-1, c_i=|d_i|^2 in {1,3,4}, U_i=1-c_i pq, phi=prod(1+p d_i), put R=|phi|, u=-log R, s=sum p c_i/U_i. Direct differentiation at fixed integer list gives

    Q_phi=(p^2/2)(|phi|^2)''=R^2[p s+(t^2/2)(s^2-sum (p c_i/U_i)^2)].

By 1-U<=-log U<=(1-U)/U and U_i>=t^2,

    2u/q<=s<=2u/(q t^2), Q_phi>=R^2[(t^2/2)s^2-p s].
    |p phi'|<=R s, |p^2 phi''|<=R s^2.

The last inequalities use sqrt(c_i/U_i)<=c_i/U_i. For p<=1/16, if all nontrivial attenuations are >=15/4, s>=15/2 and t^2/2-p/s>=49/128-1/120>1/3, hence Q_phi>=R^2 s^2/3. Write v_j=6f_j-1,g_j=p v_j',h_j=p^2 v_j'', E=uniform average, Q=sum_nontrivial Q_phi=E(g^2+v h). With u_* the minimum attenuation and delta=5 exp(-u_*), Fourier inversion gives |v|<=delta. The exact deficit Hessian differs from Q by at most

    [delta E g^2 + ||h||_infty E v^2/2]/(1-delta),

using |1/(1+v)-1|<=delta/(1-delta) and |log(1+v)-v|<=v^2/[2(1-delta)]. For Q_phi>=kappa R^2 s^2, E g^2<=Q/kappa, Q>=4 kappa u_*^2 E v^2/q^2, and ||h||<=20 u_*^2 exp(-u_*)/(q^2 t^4) since u^2 exp(-u) decreases for u>=2. Thus error/Q <= [5/kappa+5/(2 kappa t^4)] exp(-u_*)/[1-5 exp(-u_*)]. For kappa=1/3 and p<=1/16 this is <1 because 20+15/[2(7/8)^4]<35<exp(15/4). The distinct attenuation lower bounds are (q/2)(M+3B+4C), (3q/2)(M+B), 2(M+C). Therefore the sufficient high-mix gate is M+3B+4C>=8, M+B>=3, M+C>=2.

For p<=1/4 use u_*>=25/4, s>=25/2, t^2/2-p/s>=1/8-1/50>1/10. With kappa=1/10 the error/Q <1 since 55+25/t^4<=455<exp(25/4). The corresponding gate is M+3B+4C>=17, M+B>=6, M+C>=4. Positive Taylor sums verify both exponential comparisons.

## 2. Unconditional second-score moments and conditional perspective

Split the list into a fast subgroup J of order 2 or 3 (rate y) and complementary slow labels (rate x=kp). Let P_z be a slow quotient mass, N_z=P_z v_z its faithful J-character numerator, psi the fast Fourier coefficient, R=|psi|. Subscripts 1,2 denote p V',p^2 V''. The individual scaled score Z_i is 1 on success and -p/q otherwise, of mean zero and variance p/q. Configuration scores S_1=sum Z_i, S_2=sum_(i!=j) Z_i Z_j have second moments

    sigma_1^2=x/q, sigma_2^2=2 k(k-1)(p/q)^2<=2(x/q)^2.

Conditional Cauchy-Schwarz, on positive support, gives sum |(P_z)_j|^2/P_z and sum |(N_z)_j|^2/P_z <=sigma_j^2. Put W=sum P|v|^2. The perspective derivatives are

    W_1=2 Re sum conj(v) N_1-sum |v|^2 P_1,
    W_2=2 Re sum conj(v) N_2-sum |v|^2 P_2+2 sum |N_1-vP_1|^2/P.

Thus |W_1|<=3 sigma_1 sqrt(W), W_2>=-3 sigma_2 sqrt(W). The earlier mixed-rate proof gives W>=exp(-4x) by a nonvanishing slow character. Also W<=1. For h=A/P,

    (P F(A/P))_2=P_2(F-h F')+A_2 F'+(A_1-hP_1)^2 F''/P.    (1)

This avoids lower bounds on individual coset masses.

## 3. Fast binary sign and quantitative C3 margin

For order-two fast J, R=t^r with y=rp, a=2y/t=|R_1|/R, R_2/R=4y(y-p)/t^2. Conditional deficit D_J=sum P d(Rv), d(h)=((1+h)log(1+h)+(1-h)log(1-h))/2. In (1), d'=atanh(h), d-hd'=(1/2)log(1-h^2), d''>0. Drop the positive perspective Hessian, use h atanh(h)>=h^2, |atanh(h)|<=|h|/(1-R^2), -log(1-h^2)<=h^2/(1-R^2), and the preceding moment bounds. This gives

    (D_J)_2>=R^2[4y(y-p)W/t^2-(2a sigma_1+3 sigma_2/2)sqrt(W)/(1-R^2)].   (2)

For p<=1/16, x<=1/16: W>=3/4, sigma_1/sqrt(W)<=3/10, sigma_2/sqrt(W)<=1/8. At y>=1, R^2<=exp(-4y)<1/16 and a<=16y/7. The positive term after division by W is >=(15/4)y^2; the negative term <=(16/15)(48/35+3/16)y<(15/4)y. Thus conditional curvature is positive.

**Quantitative C3 quotient**: [c3_margin_agent25.py.gz](../sims/c3_margin_agent25.py.gz) adapts A8's exact ternary_curvature_agent8.py (blob 5d3cb185df60cb6ab66e000d8dd2a4b4fd1cea4f) to certify its normalized Fourier F>=1/2 rather than F>0, for x in [1/16,3], p<=1/4, k>=2. In A8's normalization -p^2 H_Q''=(4/3)x^2 U_3^k F. Exact directed 2^80 intervals, six roots: p<=1/16 PASS 2184 nodes [47,2,1046], depth16; p<=1/4 PASS 6774 nodes [21,47,3322], depth16. For k=1 binary entropy implies the same margin. For p<=1/16, (-log U_3)'=3t/U_3<=672/211<16/5, so for x in [1/16,3],

    -p^2 H_Q'' >= (2/3)x^2 exp(-16x/5)>1/8192.             (3)

The minimum of the log-concave RHS is at an endpoint: exp(-1/5)>=4/5, exp(48/5)<(11/4)^10<49152. In (2), sigma_1<=9/5,sigma_2<=24/5, and for y>=4, 2a sigma_1+3 sigma_2/2<=9y+8<=11y. Hence possible negative curvature has magnitude <=11y exp(-4y)/(1-exp(-4y)) <=44/(exp(16)-1)<1/8192 by exp(16)>(5/2)^16>2^21. This proves total strict sign for x<=3,y>=4.

For p<=1/4, x>=3, A8's analytic Fourier estimate also gives F>=1/2: alpha^2/beta^2=3t^2>=3/4, alpha^2>=9/16, F0>=(9/4)alpha^2, r<=exp(-4x/3)<1/38, and error <=21r alpha^2/[2(1-2r)]<(7/24)alpha^2. For x<=1/16 the earlier endpoint proof gives -p^2 H_Q''>=(13/480)x>=(2/5)x^2 (49/64-709/960=13/480). Thus throughout p<=1/4,

    -p^2 H_Q'' >= (2/5)x^2 U_3^k, with 2/3 for x>=1/16.   (4)

At x=0 both sides vanish. In the binary-fast quarter-bias branch x<=6,y>=8: for x<=1/16 use W>=3/4,sigma_1/sqrt(W)<=1/3,sigma_2/sqrt(W)<=1/6,a<=4y,R^2<1/16. The bracket in (2) is positive since 4y(y-p)/t^2>=3y^2>(16/15)(8y/3+1/4). For x>=1/16 use (4) and U_3^k>=exp(-4x) (3t/U_3<=4 for all t), giving margin >(2^-32) on [1/16,6] by endpoint check (11/4)^24<24*2^32. Negative conditional curvature <=(24y+18)exp(-4y)/(1-exp(-4y)), using sigma_1<=3,sigma_2<=12; decreasing for y>=8 and <2^-32 there since (5/2)^32>211*2^32.

## 4. Fast ternary sign and binary quotient margin

For order-three fast J, U=U_3,R^2=U^r, y=rp,a=sqrt(3)y/sqrt(U). Then |psi_1|<=aR, |psi_2|<=a^2R,

    L=|p(R^2)'/R^2|=3yt/U,
    S=p^2(R^2)''/R^2=6yp/U+9y(y-p)t^2/U^2.

Local centered density h_zj=2 Re(psi v_z omega^(-j)); quadratic deficit R^2 W. Section 2 yields

    (R^2 W)_2>=R^2 W[S-6L sigma_1/sqrt(W)-3 sigma_2/sqrt(W)].  (5)

For F_3(h)=(1+h)log(1+h)-h-h^2/2 and delta=2R<1, integration gives |F_3'|<=h^2/[2(1-delta)], |F_3''|<=|h|/(1-delta), |F_3-hF_3'|<=|h|^3/[3(1-delta)]. Apply (1) with A=2 Re(psi N omega^(-j)). Its three terms are bounded in magnitude, after average over j/sum z and division by R^3/(1-delta), by (8/3)sigma_2 sqrt(W); 4a^2 W+8a sigma_1 sqrt(W)+4sigma_2 sqrt(W); and 8a^2 W+32a sigma_1 sqrt(W)+32sigma_1^2. Indeed |h|<=2R|v|, |A_2|<=2R(a^2|N|+2a|N_1|+|N_2|), |A_1-hP_1|<=2R(a|N|+|N_1-vP_1|), and weighted L2 norm of N_1-vP_1<=2sigma_1. Hence remainder absolute bound

    R^3 W/(1-2R)[12a^2+40a sigma_1/sqrt(W)+(20/3)sigma_2/sqrt(W)+32sigma_1^2/W].  (6)

For p<=1/16, a<=2y,L<=(15/4)y,S>=6y^2 when y>=5 (U>=211/256, t>=7/8). For x<=1/16, (5)'s bracket >=6y^2-(27/4)y-3/8>=4y^2, and (6)'s bracket <=48y^2+24y+5/6+72/25<=54y^2. Since R<=exp(-45y/32)<1/128, strict conditional sign follows. For p<=1/4, y>=14 use a<=3y,L<=4y,S>=2y^2; x<=1/16 gives (5) bracket >=2y^2-8y-1/2>=y^2, (6) bracket <=108y^2+40y+10/9+32/9<=112y^2 and R<=exp(-9y/8)<2^-15. Again strict conditional sign.

For x not small, use the general perspective lower bound from (1) with F(h)=(1+h)log(1+h)-h. F''>0, |F'|<=|h|/(1-2R), |F-hF'|<=h^2/[2(1-2R)]. Thus

    (D_J)_2 >= -4R^2/(1-2R)[a^2 W+2a sigma_1 sqrt(W)+(3/2)sigma_2 sqrt(W)].   (7)

Slow binary quotient coefficient s=t^k gives -p^2 H_Q''>=4x^2 t^(2k)/t^2 (and sharper Fisher denominator 1-s^2). At p<=1/16, -log t<=16p/7; for x in [1/16,2], margin >=4x^2 exp(-32x/7)>1/1024, minimizing at endpoints (exp(-2/7)>=5/7; exp(64/7)<(11/4)^10*7/13<16384). In (7), sigma_1<=3/2,sigma_2<=16/5,a<=2y. For y>=5 negative curvature magnitude <=24y^2 exp(-45y/16)/(1-2exp(-45y/32)) <600/[2^20(1-2/1024)]<1/1024, since exp(225/16)>(27/10)^14>2^20. Total strict sign follows for x<=2,y>=5.

At p<=1/4, -log t<=4p log2<(14/5)p, so for x in [1/16,4] binary quotient margin >=4x^2 exp(-28x/5)>2^-29 ((11/4)^23<64*2^29). With sigma_1<=7/3,sigma_2<=8,a<=3y, (7)'s negative bound <=44 y^2 exp(-9y/4)/(1-2exp(-9y/8)) for y>=14 since 9y^2+14y+12<=11y^2. It decreases for y>=14 and is <2^-29 there by (27/10)^31>44*14^2*2^29/(1-2/32768). Total sign holds for x<=4,y>=14.

## 5. Combining the tails

If np>=8 and p<=1/16, the first high-mix gate is automatic, so only M+B<3 or M+C<2 can remain. Then fast binary y=C>5 or fast ternary y=B>6, proved above. If np>=18 and p<=1/4, the quarter-bias gate likewise leaves x=M+B<6,y=C>12 or x=M+C<4,y=B>14; both branches proved. These strict tails are not just asymptotic approximations.

## 6. Exact finite-length Bernstein certificate

[c6_bernstein_agent25.cpp.gz](../sims/c6_bernstein_agent25.cpp.gz) (uncompressed blob 556edd35ca81b8288a9baa84b6c717d9edde5ebb) enumerates all nonnegative ordered counts (a,b,c,d,e) summing to n, one representative up to negation (a>=e, tie b>=d). If a+e=0, C2/C3 CRT factors separate. Otherwise exact subset counts c_(r,k) are computed by adding labelled bits; sum_r c_(r,k)=binom(n,k) asserted. For f_r, g_r=p f_r', h_r=p^2 f_r'', their degree-n Bernstein controls are

    b_k=c_(r,k)/binom(n,k), g_k=k(b_k-b_(k-1)),
    h_k=k(k-1)(b_k-2b_(k-1)+b_(k-2)),

with nonexistent terms zero. Bernstein differentiation and multiplication by p,p^2 give these identities; the degree-n controls are all subdivided directly. Exact directed de Casteljau midpoint splitting and convex hull bounds use scale 2^48 and 128-bit intermediate products/divisions. Clip using mass-sum identities and |g|<=n f, |h|<=n(n-1)f for p<=1/2. Test sum [g^2/f+h log f]>0 on positive support. If an interval includes zero, use upper f=u<=1/4 and bound negative log term by n(n-1)(-u log u), since -f log f increases there; zero upper mass gives zero term. A common reference log can be subtracted via sum h=0. Precompute log(1+j/4096) by 24 atanh series terms and positive tail; scale arguments to [1,2]. Concavity gives lower chord, upper interpolation error <=1/(8*4096^2) by |log''|<=1. No float sign decisions.

Alternative spectral sieve (unscaled derivative Q_phi=(|phi|^2)''/2): for k active factors Cauchy-Schwarz gives |phi'|^2<=k Q_phi and |phi''|^2<=2k(k-1)Q_phi/t^2 by the second derivative of the squared-modulus product. Q_phi>=k|phi|^2. Parseval gives E g^2<=nQ, E|v v''|<=sqrt(2)n Q/t in unscaled convention. Thus Taylor error <=delta/(1-delta)n(1+1/t)Q. Bound delta by 2 sqrt(U_1^m U_3^b t^(2c))+2 sqrt(U_3^(m+b))+t^(m+c) at the lower p endpoint; test delta*n*(1+1/t_min)<1-delta. Small-rate leaves use np<=1/16 proved earlier. Out-of-domain leaves p>=127/256 excluded (closed adjacent left leaf covers endpoint); all remaining unresolved intervals bisected, both children retained, depth cap30 aborts. Identity nodes=2*terminal_leaves-profiles asserted.

Exact replay (g++ -O3 -std=c++17 -fsanitize=undefined -fno-sanitize-recover=all; separate ranges to bound local runtime):

| n range | profiles | nodes | direct leaves | spectral leaves | endpoint leaves | excluded leaves | max depth | fail |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
|1..12|2912|89488|40955|1824|2987|434|10|0|
|13..22|36556|1283982|458518|151547|37323|12881|11|0|
|23..24|18772|668628|221024|95883|18772|8021|11|0|
|25..32|157184|5649842|1729452|931979|157184|84898|12|0|
|Total|215424|7691940|2449949|1181233|216266|106234|12|0|

Replay: gzip -dc the source, compile as above, run with inclusive first and last n arguments (1 12,13 22,23 24,25 32). The final range passed at 03:09 UTC. Pure factors and negation symmetry as stated above. No inference from finite sign to arbitrary n.

## 7. Endpoint improvement n>=33

Set x=np<=1/8,q>=263/264; b_j=Bin(n,x/n) mass and R_j conditional residue law given j successes. For P=P(X!=0), x(1-x)<=P<=x, P_x>=b_1'=q^(n-2)(1-x)>=(1-x)^2. Cauchy-Schwarz over zero and nonzero separately gives x F>=(1-x)^4/(1-x+x^2)>=2401/3648 for Fisher term. For positive-log second term E in H_xx, j=0 contributes <=x/q, j=1 contributes <=-[(1-x)+(31/33)(1-x)^2]log(1/x). For j>=2 the negative cross term in b_j'' dominates its last positive term since (n-j-1)x<=2 j n q; hence b_j''<=b_j j(j-1)/x^2. Use f>=b_j R_j, H(R_j)<=log6, b_j<=x^j/j!, and monotonicity u log(6/u) on [0,1]. Summation with log(6 j!)<=log12+j(j-1)/2-1 gives

    E<=x/q+e^x[log12+2x+x^2/2+(x+2)log(1/x)]
      -[(1-x)+(31/33)(1-x)^2]log(1/x).

Use e^x<=1/(1-x), log12<5/2, log8<21/10. Coefficient C(x)=(x+2)/(1-x)-(1-x)-(31/33)(1-x)^2 is nonnegative increasing. Since x log(1/x) increases up to 1/8, at x0=1/8,

    xE<=x0[x0/(263/264)+(5/2+2x0+x0^2/2)/(1-x0)+C(x0)*21/10]
       =13036827/20737024<2401/3648.

Strict negativity follows. Original np<=1/16 gate for all n remains valid.

## 8. Formal arithmetic, residual work

[Lean scalar checks](../sims/C6SmallBiasAgent25.lean.gz), uncompressed blob 8449148176e6902c009b1786f89d6cd3ebd3fb66: 32 exact examples compiled using Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true. This checks scalar comparisons, not the analytic theorem as a whole. A8's C3 theorem remains a dependency, and the new strengthened margin has exact replay as above (gzip -dc, python3 source.py 4 or 16).

Remaining domains for n>=33 are 1/8<=np<=8 at p<=1/16, 1/8<=np<=18 at 1/16<=p<=1/4, and the high-bias region. Agent32 has a distinct [fair-point theorem](fair-point-c6-agent32.md). [Compact six-coordinate certificate](../sims/c6_compact_jet_agent25.cpp.gz) is an in-progress exact interval algorithm; it is **not** yet a completed all-root proof. It uses rates M,B,C, signed orientations in [0,1] and [-1,1], and p in [0,1/16], with 512 closed initial rate boxes, exact Fourier jets, pointwise subgroup comparisons (2),(4)-(7), and an independent odds-jet recurrence for low masses. It is being parallelized. A failed or timed-out box does not count as a certificate. No full C6 theorem claimed pending all residual domains and independent review.
