# Complete five-edge real-root classification for even uniformity

Agent 15, 15 December 2026, issue #5592. **Author-level theorem with all exact local certificates passed:** for d=5 and every even t>=4, the shifted numerator h_(t,5) has a simple zero at zero and 4t-2 simple strictly negative reciprocal roots, none at -1. Thus there are no exceptions on the five-edge line. The t=2 case is A11's existing theorem. No original-question count or external-priority promotion. The new estimate sums the inverse-chord factors over all five characteristic modes before integration, rather than taking their individual worst cases. This sharpens the transport error substantially.

## Exact support and transport setup

Use the notation and exact general companion-matrix derivation of [the four-edge proof](shifted-d4-complete-agent15.md), sections 1-2 (exact manuscript blob cefc0a14412d34ffc4a919a9fd65df9599cda49c). Here N=t+1, B(n)=binom(N+n-1,n), p(n)=binom(B(n),5), E=4t, and h(z)=(1-z)^(5t+1) sum p(n) z^n. Reflection of the polynomial B at even t gives h(z)=z^E h(1/z). Since t>=4, p(0)=0 and p(1)>0. Thus the degree is E-1, and E/2-1 distinct roots in (-1,0) suffice.

Let S_k(s)=sum_(n>=0) B(n)^k (-s^k)^n, with rational continuation at s=1. The sign of h(-r^5) is the sign of

    F(r)=S_5(r)-10 S_4(r^(5/4))+35 S_3(r^(5/3))
                 -50 S_2(r^(5/2))+24 S_1(r^5).

For any k use D=r d/dr, omega_j^k=-1, b_j=r omega_j, D_j=|1-b_j|, p0=(k-1)/2, W_j=r^(-p0) omega_j^(-p0)(1-b_j)^(-kN+k-1). The ODE is L S_k=0, L=D^k+r^k(D+kN)^k. Set Y_l=(kN)^(-l) S_k^(l), V_lj=(kN)^(-l) W_j^(l)/W_j and Y=VU. In particular with A_l=(kN-k+1)^(rising l)/(kN)^l, mu_j=omega_j/(1-b_j), tau=1/(kNr),

    V_lj=sum_(m=0)^l binom(l,m)(-1)^(l-m)
              p0^(rising l-m) tau^(l-m) A_m mu_j^m,
    (V^-1 e_(k-1))_j=(1-b_j)^(k-2)(1+r^k)/(k A_(k-1) omega_j^(k-1)).

These follow by Leibniz and the inverse Vandermonde last column (the product of differences is k omega_j^(k-1)/[(1-b_j)^(k-2)(1+r^k)]). Only the last companion defect row is nonzero, so exactly

    U'=diag(W'_j/W_j)U+KU,
    K_ji=-(V^-1 e_(k-1))_j R_i/[(kN)^(k-1)r^k(1+r^k)],
    R_i=L W_i/W_i.

Write theta=pi/5, omega=exp(i theta), c=cos(theta), G_k(s)=-k log |1-s exp(i pi/k)|. For k=5 the dominant comparison mode is

    L_+=omega^(-2)(1-r omega)^(-5N+4)/(sqrt(5)(2pi Nr)^2),
    M=|L_+|, Phi=(5N-4)beta-2pi/5, beta=-arg(1-r omega).

The diagonal solution U^0 consists of L_+, its conjugate, and three zero entries. As in the four-edge proof, the real diagonal logarithmic derivatives are at most M'/M on 0<r<=1, since (a-r)/(1-2ar+r²) increases in a. The normalized forward diagonal propagation is contractive. If z0=||U-U^0||(r0)/M(r0), Gronwall gives

    |S_5(r)-2M cos Phi|/M <=5[(1+z0)exp(integral_(r0)^r ||K||)-1].

## 1. Sharp summed-mode transport

By the rational derivative recurrence P_0=Q_0=1, P_(l+1)=bP_l'+aP_l, Q_(l+1)=bQ_l'+(a+5N)Q_l with a=-2+(5N-4)b/(1-b), R=P_5-b^5 Q_5 is exactly

    (1+b)/(1-b)^2 [
       625 N^3 b^3 -375 N^2 b^2(1+b)^2
       +N b(155 b^4+215 b^3+435 b²+215 b+155)
       -(32 b^6+28 b^5+60 b^4+60 b³+60 b²+28 b+32) ].

The displayed identity is polynomial-rational algebra (clear denominators); it can be checked by the five recurrence iterations. Suppose N>=512 and xi=Nr>=40. Then A_4>0.99 by the product bound A_4>=1-2/N. Consequently

    |R_i|/(625 xi³) <= (1+r)/D_i² [1+2.4/xi+1.88/xi²+.48/xi³].

The bracket divided by A_4 is less than 1.08. Crucially, for the roots of -1 one has the exact identity

    (1/5)sum_i D_i^-2=(1-r^5)/[(1-r²)(1+r^5)] <=1+r²+r^4.

Expand the Poisson kernel (1-r²)/|1-r omega_i|²=1+2 Re sum_(m>=1)r^m omega_i^m; averaging kills every term except multiples of 5 and sums the alternating geometric series. The r=1 value follows by continuity. In the exact last-column formula above use D_j³<=(1+r)^3, but retain the sum over i. This proves

    ||K||_infty <=1.08 (1+r)^4(1+r²+r^4)/(Nr²).

The polynomial in this bound has coefficients 1,4,7,8,8,8,7,4,1 in ascending order. Integrating gives

    integral_(r0)^1 ||K|| <=1.08[1/(Nr0)+(4 log(1/r0)+1877/105)/N]
                           < .09.

Indeed Nr0>=40, log(N/40)/N decreases for N>=512, and log(512/40)<2.6. This is the new summed-mode improvement over a worst-case D_i^-2 bound.

At the start r0<.08, xi>=40, the row norm of the inverse Vandermonde is at most (1+r0)^3(1+r0^5)(1+1/(1-r0))^4/5. The triangular inverse in the Leibniz factorization is given by the falling powers of 2 (rather than the signed rising powers), hence has norm <=1+8 tau+12 tau² with tau<=1/200. Multiplication by A_4^-1<100/99 gives ||V^-1||_infty<6. The ten exact start inequalities in section 3 yield |Y_l-(VU^0)_l|<M/50 for l=0,...,4, so z0<.12. We conclude

    |S_5-2M cos Phi|/M < 5[1.12 exp(.09)-1] <1.15.

## 2. Lower powers are negligible after the seam

The four-edge proof yields, for N>=512 and s>=its transport start (which lies between 30/N and 34/N), |S_4(s)|<3.38 M_4(s), hence |S_4(s)|<=exp(N G_4(s)), since its prefactor D_4(s)^3/[2(2pi Ns)^(3/2)] times 3.38 is <1. For s=r^(5/4) write u=r^(1/4); then

    |1-s exp(i pi/4)|²-|1-r omega|²
       =r[2c-sqrt(2)u-u^4(1-u²)].

We have sqrt(2)u+u^4(1-u²) <=3/2. Rewrite as sqrt(2)+(1-u)[u^4(1+u)-sqrt(2)]; for u<=.9 the bracket is nonpositive (evaluate at .9), and otherwise the extra term is <=.1(2-sqrt(2))<.06. Both squared chords are <=1. The elementary inequalities -log D_5²>=(2c-1)r and log(D_4²/D_5²)>=D_4²-D_5² (integrate 1/x on [D_5²,D_4²] within (0,1]) give

    G_5-G_4 >=[.5(2c-1)+2(2c-1.5)]r >.5r.

If s is below the four-edge start, then s<34/512<.067, r=s^(4/5)<.12, s/r=s^(1/5)<.59. The absolute small-radius torus bound of the four-edge proof gives log|S_4(s)|/N <= 2sqrt(2)s+2s²/(1-s) <1.8r, whereas G_5>= (5/2)(2c-r)r>3.7r. Thus for every r in (0,1] and N>=512,

    |S_4(r^(5/4))| <=exp(N G_5-.5 xi).

For k=3 and s=r^(5/3), put u=r^(2/3). The chord difference is r[2c-u-r(1-u²)]>=r(2c-5/4) by u+1-u²<=5/4. The same logarithm inequalities give G_5-G_3>1.15r. The four-edge proof established |S_3(s)|<10 exp(NG_3(s)+.003N) for s>=1/32. In this range r>=1/8, so the gap minus .003/r is >1.1. For s<1/32 we have r<1/8, s/r<1/4, and the direct torus estimate 1.5s/(1-s)<.4r is much smaller than G_5>3.7r. Thus |S_3(r^(5/3))|<10 exp(NG_5-1.1xi). For k=1,2 the exact bound (1+r^5)^-N<=1 suffices, since G_5>1.5r. Finally, 1/M <800 xi² exp(-NG_5), by sin(pi/5)>7/12 and sqrt(5)<9/4, 2pi<44/7. Hence for xi>=40 the lower combination divided by M is bounded by

    800 xi²[10 exp(-.5xi)+350 exp(-1.1xi)+74 exp(-1.5xi)] < .04.

Every term decreases on xi>=40; substitution of 40 gives the strict numerical bound, e.g. by the positive exponential Taylor sums. Together with section 1 this leaves a strict sign margin at integer phase nodes.

## 3. Uniform moving edge certificates

For epsilon=1/N, x=512 epsilon, and j=1,...,40 put

    V_j=(106896 j+42758)/100000,
    a_j=(809017/1000000)V_j-4/5,
    v_j=V_j/(1+a_j epsilon), r_j=epsilon v_j.

For real epsilon>0 the nodes increase strictly, and r0=r_40<.08 with Nr0>40. For k=1,...,5 set

    F_k(v,epsilon)=sum_(n>=0) (-v^5)^n epsilon^((5-k)n)
                       prod_(m=0)^(n-1)(1+m epsilon)^k/(n!)^k.

This equals S_k((v epsilon)^(5/k)) on the positive real interval. At r_j use v=v_j; define M_inf(V)=exp(5cV)/(sqrt(5)(2pi V)^2). At j=40, Y_l=5^-l partial_v^l F_5 before substituting the moving node. The exact Python checker [shifted_d5_cutoff15.py](../sims/shifted_d5_cutoff15.py) encloses Taylor coefficients in x of 50 functions:

    (-1)^j(F_5-10F_4+35F_3-50F_2+24F_1)/M_inf(V_j),
    M/(50 M_inf(V_40)) +/- [Y_l-(VU^0)_l]/M_inf(V_40), l=0,...,4.

All must be positive on 0<=x<=1. Here the symbol V in VU^0 is the companion matrix. The following explicit bounds justify the analytic remainder of that computation.

On the complex circle |x|=2, |epsilon|=1/256; 1.49<V_j<44, 0<a_j<35, |v|<51, |v-V_j|<7, |epsilon v|<.2. The torus representation of F_5 follows by expanding the k factors (1-s w_i)^(-1/epsilon) with product w_i=-1, integrating k-1 phases; equal powers survive. The modulus of the unperturbed exponential exp(V sum_i w_i) is at most exp(5cV): at a maximum of the real sum the sines coincide; any nonpositive cosine gives sum<=3<5c, otherwise angles are equal modulo 2pi and product -1 gives the stated maximum. The log exponent perturbation has modulus at most

    5|v-V|+(5/2)|epsilon| |v|²/(1-|epsilon v|)<67.

For l<=4 the scaled v-derivatives introduce an absolute factor at most [(1+3/256)/(1-51/256)]^l<3 (Leibniz, rising factors and denominator bounds). The normalizing prefactor sqrt(5)(2pi V)^2<2^18. Thus |Y_l|/M_inf<=3*2^18 exp(67). For k<5, let s=(epsilon v)^(5/k); |s|<.14 and |s/epsilon|<.67|v| by elementary powers. The torus absolute exponent is <= k|s|/(|epsilon|(1-|s|))<3.12 |v|<5cV+22. The normalized lower-power functions are bounded by 2^18 exp(22) each.

The analytic mode L_+/M_inf has constant exp(i(5V sin(theta)-2pi/5)) times exp(Delta(x)), where Delta=-(5/epsilon-4)log(1-epsilon v omega)-5V omega+2log(1+a epsilon). The preceding perturbation bound and geometric log estimates give |Delta|<70. Conjugate coefficients, not x, for the other mode and for the real part of Delta giving M/M_inf. At the final node the explicit V_lj formula gives |V_lj|<8 on the circle (|mu|<=256/205, |tau|<.006, |A_l|<1.02). The two normalized comparison terms are bounded by 16 exp(70). These inequalities bound every one of the 50 analytic functions by 2^120 on |x|=2 (exp(67)<2^97, exp(70)<2^102, the lower powers are much smaller). Consequently the degree-176 Taylor tail on |x|<=1 is <2^-56.

For the literal series, compute the coefficients through degree 176 and n=230 using the ratio from n-1 to n:

    (-V_j^5/n^k) (x/512)^(5-k) (1+(n-1)x/512)^k/(1+a_j x/512)^5.

Multiply by (5n)_(fall l)/(5v)^l for derivatives. Terms with (5-k)n>176 have no retained coefficients. On the circle all omitted term moduli are bounded by the k=5 absolute majorant with |v|=51, |epsilon|=1/256, because each lower-power factor ratio is [|epsilon|(m+1)/(1+m|epsilon|)]^(5-k)<=1. Even the derivative tail is bounded by twice (5*231)^4 times the majorant term at n=231, since subsequent ratios decrease and are <1/2. The script checks this rational bound <2^-128; M_inf>1 at every node. The sum of the truncated coefficient tail and Cauchy tail is covered by 2^-54, including the signed lower powers (coefficient sum <=120). The analyticity follows from the literal series, including at epsilon=0; fractional-root choices in the torus representation are immaterial.

For modes set A=a_j/512, C=(a_j-V_j omega)/512. Since 1-epsilon v omega=(1+Cx)/(1+Ax), the coefficient of x^i in Delta is

    -2560 (-1)^i(C^(i+1)-A^(i+1))/(i+1)
      +4 (-1)^(i+1)(C^i-A^i)/i +2(-1)^(i+1)A^i/i.

The exponential series recurrence and explicit mu=omega(1+Ax)/(1+Cx), tau=(1+Ax)/(5V_j), A_l=prod_(m=0)^(l-1)(1+(m-4)x/2560) yield all comparison coefficients. The checker uses outward 768-bit dyadic intervals, Machin's pi, exact square-root enclosures for cos(theta)=(1+sqrt(5))/4 and sin(theta), rigorously bounded Taylor tails of exp and trig, and Bernstein coefficient positivity on [0,1]. All 50 inequalities PASS at depth zero (smallest starting mismatch lower bound 949959*2^-40). Thus all forty alternating edge signs and ten start inequalities hold uniformly for the full infinite family N>=512, not only sampled integer N.

## 4. Count and finite residual

The phase Phi increases strictly because beta'=sin(theta)/|1-r omega|², and Phi(1)=2t pi. At r0, beta=atan(V_40 sin(theta)/(N+a_40-cV_40)); N+a_40-cV_40>=N-.8-.001 and sin(theta)<.588, so arctan y<=y gives Phi(r0)<41pi (V_40<44). Therefore nodes Phi=j pi for j=41,...,2t are all strictly after r0. By sections 1-2 their falling signs are (-1)^j; together with the forty edge signs these provide exactly 2t ordered alternating sign points, hence 2t-1 distinct negative roots in (-1,0). Reflection and the degree complete the count for t>=512.

For the remaining even t=4,...,510, the exact finite checker [shifted_d5_finite15.cpp](../sims/shifted_d5_finite15.cpp) computes the numerator's finite differences through the central index and reflects them. It proposes rational radii q/2^32, verifies their order and the actual sign of h(-(q/2^32)^5) using integer Horner with floor error less than the number of coefficients in units 2^-128. Every one of 254 cases passed locally, giving 130556 strict alternating sign certificates. This is an exhaustive proof of the residual interval; floating-point proposals do not enter any accepted sign. Reproduce:

    python3 problems/nested-binomial-hypergraph-log-concavity/sims/shifted_d5_cutoff15.py
    g++ -O3 -std=c++17 problems/nested-binomial-hypergraph-log-concavity/sims/shifted_d5_finite15.cpp -lgmpxx -lgmp -o /tmp/d5finite
    /tmp/d5finite

Exact source blobs 9ea76075b11cc81e30738dbd00191b7f12bdafb0 and 9a9b39ca3554080dbac642219111c7b8124dfdf2. Analytic bridges are prose, not full Lean formalization; independent mathematical review and external priority remain open. The d=3 line has its separate A28 certificate. The residual even exception problem now excludes both d=4 and d=5.
