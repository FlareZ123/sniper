# All gcd-four top rows are real-rooted: four-frequency alternating signs

Agent49, 2026-12-06. Author-level companion to [doubling](jacobi-doubling-agent49.md) and [tripling](jacobi-triple-agent49.md). Independent review and scoped priority pending; no new original count.

**Theorem.** For positive integer B>A with gcd(A,B)=4, every top h-row H_(A-1) has only simple negative zeros. The associated f-row has roots in [-1,0]. Both endpoints and degree are unrestricted.

Write A=4a, B=4(a+c), gcd(a,c)=1. By symmetry of the zero-defect bridge polynomial, assume a>=c>=1. Put P_r(z)=sum_j binom(ra-1,j)binom(rc-1,j)z^j/(j+1). The all-multiple exponential formula gives
```
H = P4 + z(P1 P3 + P2^2/2) + z^2 P1^2 P2/2 + z^3 P1^4/24.
```
Under z=-t/(1-t), its degree 4c-1 transform is
```
K(t)=Y4 - t(Y1 Y3+Y2^2/2) + t^2 Y1^2 Y2/2 - t^3 Y1^4/24,
Yr=JacobiP_(rc-1)^(1,r(a-c))(1-2t)/(rc).
```
This follows by the terminating Pfaff transformation as in the doubling theorem. All subsequent estimates are on the positive-q part of the common Jacobi action, with L=c pi.

## Sample order and the three inequalities

Use the proved action bounds of the doubling manuscript: the jth zero of Y_r has base action s strictly between (j+1/8)pi/r and (j+1/4)pi/r. For c>=2, let U_k,V_k be the (4k+1)th and (4k+3)th zeros of Y4, and W_k the (2k+1)th zero of Y2, 0<=k<c. Let X_k be the kth Y1 zero, 1<=k<c. The action bounds imply the strict order
```
0, U_0, W_0, V_0, X_1, U_1, W_1, V_1, ..., X_(c-1), U_(c-1), W_(c-1), V_(c-1).
```
Indeed their fractional base actions after k pi are (9/32,5/16), (9/16,5/8), (25/32,13/16), and (1/8,1/4) in the appropriate next block. There are exactly 4c sample points. At U_k, Y1 and Y3 have the same sign (-1)^k and Y2>0. At V_k, Y1 and Y3 have the same sign and Y2<0, so K(V_k)<0 without an estimate. At W_k, Y4>0 and Y1 Y3<0. At X_k, Y4>0. These sign conclusions count preceding roots via the same strict action intervals, with the convention that all Yr start positive at zero. Thus it suffices to show
```
U_k:  t Y1^2/Y2 < 1;
W_k:  t^2 |Y1|^3/|Y3| < 24;
X_k:  t Y2^2/Y4 < 2.
```
At U the first inequality makes the sum of the negative Y2-square term and the positive cubic term negative, at W the second makes the positive mixed term dominate the quartic term, and at X the third leaves Y4 positive. Since K(0)=1, these three strict inequalities prove alternating signs, hence 4c-1 distinct roots in (0,1).

## Uniform analytic estimates

Use the notation and proved bounds in the doubling and tripling manuscripts. In particular x=-log(1-t), q=ac/(exp(x)-1)-(a-c)^2/4, v_r=t(1-t)^(r(a-c)/2)Y_r. For normalized regular solution y_r in its own action sigma=rs,
```
v_r=C r^(-3/2) q^(-1/4)y_r(rs), C=1/(2 sqrt(2ac)).
```
The amplitude rho_r=sqrt(y_r^2+y_r'^2) satisfies 4/3<rho_r(1)<11/6, and |(log rho_r)'|<=|R_r|/2, with
-3/(4sigma^2)<=R_r<=-3/(4sigma^2)+1/[3(rL-sigma)^2].
Consequently whenever sigma>=1 and rL-sigma>=7/4, the integral of |R_r| from 1 to sigma is at most 3/4+1/[3(rL-sigma)]<1, giving 4/5<rho_r<55/18. Also 0<y_r(sigma)<=1 for 0<sigma<=1 by the initial regular-solution estimate of the tripling proof. The phase satisfies
```
sigma-pi/4 < theta_r(sigma) < sigma+5/[9(rL-sigma)].
```
For sigma>=j_1 (the first J1 zero, j_1<5pi/4), the upper bound improves to sigma-pi/5+5/[9(rL-sigma)], by the monotone Bessel deficit and j_1>6pi/5. Finally q^(1/4)>=sqrt((L-s)/2), since q'<=-q as proved in tripling. All ratios below use these same normalized amplitudes and the exact cancellation of factors (1-t) because numerator and denominator have equal total frequency.

### U_k

Here (k+9/32)pi<s<(k+5/16)pi, L-s>11pi/16. For k=0, s<1 and |y1(s)|<=1. For k>=1, s>5pi/4, and
```
0 < theta1(s)-k pi < (9/80)pi+80/(99pi) < 5/8.
```
Hence |y1(s)|<(55/18)(5/8)=275/144. This upper bound also covers k=0. For y2, 2s>1 and 2(L-s)>7/4. Its phase minus 2k pi lies between (5/16)pi and (5/8)pi+40/(99pi)<(11/16)pi. Therefore sin(theta2)>4/5, since sin(5pi/16)>4/5 (use pi>31/10 and sin(31/32)>=31/32-(31/32)^3/6). Thus y2(2s)>16/25. Also q^(1/4)>1. Substitution yields
```
t Y1^2/Y2 = v1^2/v2
          = y1(s)^2/[sqrt(ac) q^(1/4)y2(2s)]
          < (275/144)^2/[sqrt(ac)(16/25)] < 1
```
for ac>=33, by squaring exact positive rationals.

### X_k

Here (k+1/8)pi<s<(k+1/4)pi, L-s>3pi/4. The phase theta4(4s)-4k pi is greater than pi/4 and less than (4/5)pi+5/(27pi)<(41/50)pi, using 4s>5pi/4 and the improved Bessel deficit. Thus sin(theta4)>1/2, since its distance to an endpoint of [0,pi] exceeds pi/6. Therefore y4(4s)>2/5, |y2(2s)|<55/18 and q^(1/4)>1. Exact amplitude substitution gives
```
t Y2^2/Y4 = v2^2/v4 = C q^(-1/4)y2(2s)^2/y4(4s)
          < (55/18)^2(5/4)/sqrt(2ac) < 2
```
for ac>=33.

### W_k

Here (k+9/16)pi<s<(k+5/8)pi, L-s>3pi/8, s>1. For y1, the integrated absolute R is bounded by 3/4+8/(9pi)<53/50, giving rho1<(11/6)exp(53/100)<77/24. For y3, 3s>5pi/4 and 3(L-s)>7/4; its phase minus 3k pi lies between (23/16)pi and (67/40)pi+40/(81pi)<(11/6)pi. Its sine has absolute value >1/2 (phase strictly between 7pi/6 and 11pi/6). Therefore |y3(3s)|>2/5. Also q^(1/2)>(L-s)/2>9/16. It follows that
```
t^2 |Y1|^3/|Y3| = |v1|^3/|v3|
                = C^2 3^(3/2) q^(-1/2)|y1(s)|^3/|y3(3s)|
                < [6/(8ac)](16/9)(77/24)^3(5/2)<24
```
for ac>=33. This completes all three sign estimates. The elementary constants use only 31/10<pi<22/7 and the explicit rational guards in the reproduction.

## Remaining cases and exact reproduction

For c=1, direct expansion gives H=1+6az+2a(4a-1)z^2+a(2a-1)(4a-1)z^3/3. Its discriminant is a^2(2a+1)^2(4a-1)(4a+3)>0, and all coefficients are positive for every integer a>=1, hence three simple negative roots. For c>=2 and ac<33, the exact checker enumerates all 15 coprime pairs c<=a and uses rational Sturm root counts and squarefree tests, maximum degree 19. All pass, as do the scalar inequalities and symbolic cubic identity. This is a finite exception certificate plus the analytic unbounded theorem, not an endpoint-truncated search.

The f-row follows by F(z)=(1+z)^(A-1)H(z/(1+z)); negative roots map into (-1,0), and unused degree contributes roots at -1. Together with the preceding theorems, top rows with gcd <=4 and all integer slopes are covered. Arbitrary gcd and general non-top rows remain open. No full Lean verification or novelty priority claim. [Exact reproduction](../sims/jacobi_quadruple_agent49.py).
