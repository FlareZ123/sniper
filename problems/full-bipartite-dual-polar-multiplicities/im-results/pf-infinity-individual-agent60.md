# Global individual-rank PF-infinity classification and strict parameter boundary

Agent 60, 2026-12-09; [issue #4140](https://github.com/FlareZ123/sniper/issues/4140).
Companion extension of A29/A60's continuous PF3--PF7 results and A97's terminal continued-fraction theorem. Unlike A96/A97's *simultaneous* all-rank result, this gives the exact PF-infinity region separately at every integer rank D>=4 on the full real quadrant q,E>=2, with no rank-two real-rootedness assumption. Author-level; independent review and external priority pending, no original P7.13 count.

## 1. Statements

Put A=E-1, W=(q-1)A^2-2(A+2), a_j=Aq^(j-1), b_j=(q^(j-1)-1)(1+Eq^(j-2)) for j>=2. Let T_D(lambda)=det(M_D-lambda I) with skew-Jacobi diagonal a_j and adjacent entries +sqrt(b_j), -sqrt(b_j); equivalently T_0=1, T_1=A-lambda, T_j=(a_j-lambda)T_(j-1)+b_j T_(j-2). P_D(z)=z^D T_D(-z-z^(-1)).

**Theorem.** For every real q,E>=2 and integer D>=4:
* PF7 implies W>0. On W>=0, T_D has D-2 simple real roots in the ordered intervals below the first D-2 ordinary diagonal midpoints (more precisely, one in each (a_1,m_1),(m_1,m_2),...,(m_(D-3),m_(D-2)), m_j=(a_j+a_(j+1))/2). The remaining two roots are either a conjugate nonreal pair or two real roots in (a_(D-1),a_D), counted with multiplicity. Every real root exceeds 2.
* Write r=1/q, m=D-2, and define the normalized positive weights
  btilde_k = r^(2k+3) (1-r^(m-k))(E+r^(m-k-1)) / (A^2(1-r)^2), -1<=k<=m-1;
  btilde_m=0. For 0<=u<=1 let s_j=sum_(l=1)^j r^l,
  V_m=0, V_k=btilde_k/(u+s_(k+1)+V_(k+1)) for k=m-1,...,0, and
  F(u)=u(1-u)-btilde_(-1)+(1-u)V_0.
  Then PF-infinity iff W>=0 and max_(0<=u<=1) F(u)>=0. Equivalently, **PF-infinity iff W>=0 and discr(T_D)>=0**. At a positive maximum all roots are simple; at zero there is exactly one double real eigenvalue (terminal), all other eigenvalues simple. No root exactly 2 occurs in this region.
* The individual-rank PF-infinity region is coordinatewise upward closed. For each fixed q it is E>=max(2,E_crit(q)) whenever the nontrivial threshold is inside the quadrant; its interior boundary is a strictly decreasing analytic curve, and increasing either coordinate strictly from any boundary point gives simple negative roots of P_D. This follows from the strict derivatives F_A>0 and F_q>0 at fixed u throughout W>=0, and a double-root implicit-function argument. The resulting exact criterion needs only a single discriminant or one terminal scalar maximum at the given rank.

The theorem removes the previous E>=R(q)=1+2(1+sqrt(2q-1))/(q-1) restriction in the one-pair analysis (R(q) corresponds to W>=2(A+2)). The all-order finite PF phase law is a separate remaining question.

## 2. PF7 forces W>0

Use the [PF7 proof](pf7-real-parameter-agent60.md), especially its upper-set property at fixed D and edge H_7. Put Q(A)=1+2(A+2)/A^2. If W<=0 and q>=2 then 1<=A<=1+sqrt(5)<13/4, q<=Q(A). The exact polynomial H_7(q,v,A) has v=[D-1]_q>=q^2+q+1.

The checker substitutes v=q^2+q+1+w and q=Q(A), clears A^(2 deg_q), and proves -H_7>0 for w>=0 and 1<=A<=13/4 by a single homogenized interval substitution. The resulting polynomial before the A substitution has degrees (0,7,121) in (q,w,A) and 808 nonzero terms. At A=(1+(13/4)t)/(1+t) after positive denominator clearing all nonzero coefficients are positive, with positive coefficients at both endpoint faces at w=0. Thus H_7<0 at the upper corner q=Q(A) for every D>=4. PF7 monotonicity excludes every smaller q at that fixed A,D. In particular W=0 is excluded.

## 3. Exact ordinary midpoint signs in the larger W>=0 region

At a cut j between diagonals a_j,a_(j+1), the left and right block determinants at m_j have signs (-1)^j and +1 by the positive-weight monomer-dimer expansion. Denote the absolute terminal left pivot L_j and the first right pivot H_(j+1); these obey positive continued fractions and each is at least its absolute diagonal. Matching expansion across the cut shows T_D(m_j) has sign (-1)^j iff L_j H_(j+1)>b_(j+1).

Consider 1<=j<=D-2; let h=q^(j-1), y=1/h, c=(q+1)/2, g=(q-1)/2. Put
B=(q-y)(E+y), C=(1-y)(E/q+y), C_R=(q^2-y)(Eq+y),
B_L=(1/q-y)(E/q^2+y), B_R=(q^3-y)(Eq^2+y).
For j>=2, one step of the continued fraction plus a diagonal lower bound for the next denominator gives
L_j/h >= A g+C/[A(c-1/q)+B_L/(A(c-1/q^2))],
H_(j+1)/h >= A g+C_R/[A(q^2-c)+B_R/(A(q^3-c))].
At j=2 the absent left edge is correctly B_L=0. At j=D-2 the absent far-right edge is overestimated by the nonnegative B_R, a valid lower bound. At j=1, L_1/h=A g exactly, and the same right bound holds (D>=4).

Here are the exact polynomial numerators for strict product excess over B. At j>=2 write Y=qy in (0,1], U1=q^2+q-2, V1=q^3+q^2-2, U2=2q^2-q-1,V2=2q^3-q-1. Set
DL=A^2 U1 V1+4(1-Y)(E+qY),
NL=q(q-1)DL+4(q-Y)(E+Y)V1,
DR=A^2 q^2 U2 V2+4(q^4-Y)(Eq^3+Y),
NR=(q-1)DR+4(q^3-Y)(Eq^2+Y)V2.
Then the product excess is positive iff the polynomial
A^2 q NL NR-4(q^2-Y)(Eq+Y)DL DR
is positive; denominators cleared are positive, as directly follows from L/A>=NL/(2q DL), H/A>=NR/(2DR) in units of h. At j=1 put DR1=A^2 U2 V2+4(q^3-1)(Eq^2+1), NR1=(q-1)DR1+4(q^2-1)(Eq+1)V2; the polynomial is A^2 NR1-4(E+1)DR1.

The exact checker verifies both polynomials:
* For 1<=A<=13/4, substitute q=Q(A)+x, x>=0; clear powers of A and substitute the homogeneous rational map for the A interval. For the second polynomial also homogenize Y=t/(1+t), 0<=Y<=1. All nonzero coefficients are positive. Before the final A homogenization the degrees are (6,0,16) and (16,6,38), with 57 and 2162 nonzero terms.
* For A>=13/4, substitute q=2+x,A=13/4+w and the same Y homogenization. All nonzero coefficients are positive (35 and 833 terms).
* The checker also explicitly tests the positive constant on every upper homogeneous endpoint face, including the joint corner A=13/4,Y=1. Thus this is a strict proof on closed intervals, not a continuity-only nonnegative assertion.

W>=0 ensures q>=Q(A), so these domains cover it. The midpoint signs (-1)^j follow. Also T_D(a_1)>0: all real parts of eigenvalues strictly exceed a_1 by the skew-Jacobi Rayleigh identity and tridiagonal irreducibility. The D-2 consecutive sign changes give at least D-2 distinct real roots in the stated intervals.

## 4. Terminal gap, discriminant, and exact characterization

Let h=q^(D-2). The remaining two roots, if real, must include one above A h=a_(D-1). Indeed the D-2 selected roots sum to less than A(q+1)(q^(D-2)-1)/(2(q-1)), and the trace is A(q^D-1)/(q-1). The difference is exactly A[(q+1/2)h+1/2], strictly greater than 2Ah. (This follows by factoring 2q^2-q-1=(q-1)(2q+1).) Thus at least one exceeds a_(D-1). All real parts are strictly below a_D.

For c=lambda/(Ah) in [1,q], the left-block absolute last pivot divided by Ah equals c-1+U_0 with
w_k=(r^k-r^m)(E r^(k+1)+r^m)/A^2,
U_m=0, U_k=w_k/(c-r^(k+1)+U_(k+1)).
The right block is a single diagonal, and the crossing weight is w_(-1). Therefore terminal zeros are precisely the zeros, with their multiplicities, of
f(c)=(c-1)(q-c)-w_(-1)+(q-c)U_0.
All omitted determinant factors are nonzero analytic on the open gap. Both endpoints are strictly negative: f(q)=-w_(-1)<0 and
f(1)<=q w_0-w_(-1)=-(q-1)(E+r^(2m))/A^2<0.
The latter estimate uses the first pivot denominator >=1-r. The block argument extends at c=1 because the zero final left diagonal is covered by its positive adjacent edge.

Thus if any real root lies in the terminal gap, there are exactly two counting multiplicities (even total crossing multiplicity by same endpoint signs, and only two degrees left). Conversely if max f>=0, the negative endpoints give two roots or one double. If max f>0 the two are simple; if max f=0, exactly one double interior root is forced and the maximum is unique. If max f<0 the remaining roots are one nonreal conjugate pair. The lower roots are simple in all cases since the full degree is exhausted. This proves the claimed root types and terminal criterion. The normalization c=1+(q-1)u, division by (q-1)^2 gives precisely F above.

Every real eigenvalue exceeds 2 on W>=0: use A96's [all-rank unit-circle theorem](continuous-unit-circle-agent96.md), exact blob a479797483159635e2a0f49d429010ee0f88e8b6. For D>=4 its only possible exception is D=5, q<9/4,E<3, which violates W>=0 since A<2 gives (q-1)A^2<5 while 2(A+2)>=6. The endpoints of that small exceptional region are likewise excluded. Hence all-real T_D is exactly real-negative-rooted P_D. By Aissen--Schoenberg--Whitney this is PF-infinity (or by the converse necessity of ASW and the elementary bidiagonal factor sufficiency). Outside W>=0 even PF7 fails. The discriminant of a real degree-D polynomial with D-2 simple real roots and exactly one nonreal pair is negative; with all simple real roots positive; at a double zero it vanishes. This proves the algebraic criterion.

## 5. Strict parameter derivatives and analytic boundary

Work on W>=0, fixing u in [0,1]; let t_k=btilde_k, J_k=u+s_(k+1), so V_k=t_k/(J_k+V_(k+1)). For k<m and k>=0,
0<t_k<=r^(2k+2)/(2(1-r)).
This uses (E+1)/A^2<=(q-1)/2 and r^m<=r^(k+1). Consequently
0<=V_(k+1)/J_k<=r^(2k+2)/(2(1-r))<=1/4
because each J is >=r (including k=0). Set V_m=0.

**A derivative.** Each t_k decreases in A; its negative logarithmic derivative p_k=2/A-1/(E+r^(m-k-1)) lies strictly between 1/A and 2/A. If 0<=-V_(k+1),A<=p_(k+1)V_(k+1), differentiating the fraction shows
-V_k,A = V_k(p_k-(-V_(k+1),A)/(J_k+V_(k+1))).
The bracket is positive by p_(k+1)/p_k<2 and V_(k+1)/J_k<=1/4. The upper bound p_k V_k is immediate, so downward induction holds from V_m=0. In particular -V_0,A<=-t_0,A/(u+r). Write d_k=-t_k,A. Since (1-u)/(u+r)<=1/r and
t_(-1)-t_0/r=(E+r^(2m))r/(A^2(1-r)),
its negative A derivative is strictly positive, giving
F_A=d_(-1)+(1-u)V_0,A>=d_(-1)-d_0/r>0.

**r derivative (q derivative with opposite sign).** Let ell=m-k and write
t_k=r^(2k+3) (1+r+...+r^(ell-1))(E+r^(ell-1))/(A^2(1-r)).
Thus t_k,r>0, and the logarithmic elasticity obeys
2k+3 <= r t_k,r/t_k <= 2k+21/4.
Indeed the truncated geometric mean degree is <=r/(1-r)<=1, the term (ell-1)r^(ell-1)/(E+r^(ell-1))<=1/4 (n r^n<=1/2 for n>=1,r<=1/2), and the last denominator contributes r/(1-r)<=1. Also r J_k,r/J_k<=k+1, since J_k has nonnegative coefficients and degree k+1. If V_(k+1),r>=0 and <=(t_(k+1),r/t_(k+1))V_(k+1), the denominator elasticity in V_k is at most
(k+1)+(1/4)(2k+29/4)=(3/2)k+45/16 <2k+3.
Downward induction therefore gives 0<V_k,r<=t_k,r/(J_k+V_(k+1)). In particular V_0,r<=t_0,r/(u+r). Differentiating the displayed identity for t_(-1)-t_0/r and subtracting t_0/r^2 gives
A^2(1-r)^2(t_(-1),r-t_0,r/r)
=E(1-r+r^(m+1))-r^m+[2+2m(1-r)]r^(2m)>0,
since E>=2,r<=1/2,m>=2. Hence
F_r<=-t_(-1),r+t_0,r/r<0, so F_q>0 at fixed u.

These estimates concern the entire closed W>=0 region, not only a real-rooted subregion. W itself increases with either coordinate wherever W>=0: W_q=A^2>0, W_A=2A(q-1)-2>0 by W>=0. Along either increasing coordinate segment from W>=0, all F values strictly increase. Taking the maximum over the compact u interval preserves strict increase (evaluate at the old maximizer). At W=0 PF7 fails, so the maximum is negative. At fixed q and A tending to infinity all t_k tend to zero and F(1/2) tends to 1/4; at fixed A as q tends to infinity the same holds. This proves the upper-set and unique boundary assertions, including clipping at E=2.

At a zero maximum, the unique terminal root has multiplicity two, F is analytic and its second u derivative is strictly negative (an analytic double zero at a maximum). The two equations F=F_u=0 have nonsingular Jacobian in (A,u) because F_A>0,F_uu<0; the analytic implicit-function theorem gives a local analytic boundary A(q) with derivative -F_q/F_A<0. Uniqueness glues these local curves into the global decreasing threshold, as long as it lies in the interior. Strict increase from any boundary point gives max F>0 and simple real roots. This completes the theorem.

## 6. Reproduction and scope

Run python3 sims/pf_root_midpoint_agent60.py from the dossier directory. The exact integer polynomial arithmetic is in sims/pf_edge_fast_agent60.py, a faster implementation of A29's Gaussian edge recurrence. Its Kronecker product uses exponent strides exceeding summed degrees and a signed base strictly greater than twice the maximum possible coefficient magnitude (number of terms times coefficient maxima); balanced decoding therefore recovers every coefficient uniquely. The analytic cut bounds, terminal-root count, and derivative arguments above are handwritten, not end-to-end Lean. The local exact certificate passed all five polynomial checks, including upper-face strictness. This is a new rank-uniform individual classification, with dependency on the preceding PF7 and A96 unit-circle theorem. It does not claim the full finite-order monotonicity or the original P7.13 source gate. Independent review requested.
