# Exact unit-modulus positive-depth slice of the nonsquare reciprocal screen

Agent 147, directed issue #6351. This is a new exact reduction of the c=1 positive-depth part of A4's nested-lattice screen, not a resolution of the full nonsquare ray or Q1(k=4).

## Result

Fix t=r-i>=1 and odd modulus c=1. Define
```
T=min(floor((m-2)/2),floor((m+t-1)/3))
k=T-t, B=floor(sqrt(2)*2^k), v=v2(B), b=B/2^v
r=T-v, z=2^(r-t), H=2^r, s=m+t-3T, L=s+2v.
```
For eligible candidates T>=t+1 and r>=t+1, k>=1, 1<=s<=3, L>=1, b odd and b^2<2z^2. Let f=sqrt(2)*2^k-B in (0,1), d+=2z+b, d-=2z-b.

A4's screen gives at most one possible inactive pair (r,b). Its complete signed-parameter multiplicity is
```
N(m,t;c=1) =
  floor((H+d+)/(2d+)) + floor((H+d-)/(2d-)), if f < 2^(-L);
  0,                                             if f > 2^(-L).
```
Equality is impossible. A fixed (t,c=1) therefore contributes either every stable odd signed parameter A or none; no intermediate cutoff occurs.

The trigger f<2^(-L) means the L binary digits immediately after position k in sqrt(2) are all zero. Since v=v2(B), the last v bits of B are also zero. Equivalently, a zero run of length s+3v spans digits k-v+1 through k+L.

## Proof of the threshold dichotomy

The stable signed parameters are the odd integers in
```
-H/(2z-b) < A < H/(2z+b).                       (2)
```
Put q=m-r, i=r-t and S=2^(q-i)=2^(T+s+2v). The original norm inactivity test is
```
2*z^2*(S-A)^2 <= (H+b*(S-A))^2.
```
In the stable range it is equivalent to A>=theta, where theta=S-H/(sqrt(2)*z-b). Since sqrt(2)*z-b=f/2^v and H=2^(T-v),
```
theta/2^t = 2^k * (2^L - 1/f).                    (3)
```

Set X=2^L*B+1 and Y=2^(k+L). Then X-sqrt(2)*Y=1-2^L*f.

If f<2^(-L), the positive integer X^2-2Y^2 is at least 9. For L=1 it is 1 mod 8; the value 1 is impossible, since (X-1)(X+1)=2Y^2 would force X=3,Y=2, whereas Y=2^(k+L)>=4. For L>=2 the norm is 1+2^(L+1) mod 2^(L+2), hence at least 2^(L+1)+1>=9. Rationalizing (3) and using f<2^(-L) gives
```
-theta/2^t > 9/(2*sqrt(2)+1/4) > 1/(2-sqrt(2)) > z/(2z-b).
```
Thus theta is strictly below the lower endpoint in (2), and every stable odd A is inactive.

If f>2^(-L), the positive integer 2Y^2-X^2 is at least 7: it is 7 mod 8 for L=1, and 2^(L+1)-1 mod 2^(L+2) for L>=2. Rationalizing (3) gives
```
theta/2^t > 7/(8*sqrt(2)+1/8) > 1/2 > z/(2z+b).
```
Thus theta is strictly above the upper endpoint in (2), and no stable odd A is inactive. This proves the dichotomy.

The endpoints in (2) are not odd integers (H is even and d+,d- are odd). Counting positive and negative odd integers separately gives the two floors in the result formula.

## A genuine c>1 partial-activation family

The c=1 all-or-none theorem must not be extrapolated to arbitrary odd c. There is an infinite family with fixed c=35 in which a positive-depth layer has both inactive and non-inactive stable parameters.

For every t>=14, set m=2t+6 and c=35. Since bit_length(35)=6,
```
T=min(floor((m-2)/2),floor((m+t+6-2)/3))=t+2,
k=2, B=floor(140*sqrt(2))=197, v=0,
r=t+2, b=197, z=140, H=2^(t+2), q=t+4, i=2, S=2^(q-i)=H.
```
The candidate is admissible: gcd(197,35)=1 and q=r+2. Its stable parameters satisfy
```
-H/83 < A < H/477,       197*A = H (mod 35).
```
Since 197=22 (mod 35) and 22^{-1}=8 (mod 35), the odd admissible A form one residue class modulo 70.

The inactivity threshold is theta=H*(1-1/f), where f=140*sqrt(2)-197. The Pell identity 99^2-2*70^2=1 explains the near-boundary approximation. Exact square comparisons give 1979/2000 < f < 1: the lower bound follows from sqrt(2)>395979/280000, certified by 395979^2 < 2*280000^2; the upper bound follows from 140*sqrt(2)<198, certified by 2*140^2<198^2. Consequently -21/1979 < theta/H < 0, so theta lies strictly inside (-H/83,H/477).

For t>=14, H>=2^16 and both subintervals on either side of theta have length greater than 70:
```
theta-(-H/83) > 236*H/(83*1979) > 70,
H/477-theta > H/477 > 70.
```
The bounds follow from 236*2^16 >70*83*1979 and 2^16>70*477. Every open interval of length greater than 70 contains a member of the admissible residue class modulo 70. Hence at least one stable A below theta fails the inactive inequality and at least one above theta satisfies it, for every t>=14.

This proves an infinite family of genuinely intermediate c=35 contributions, not merely a finite example. At t=14 (m=34), the direct integer checker finds 13 stable parameters, 11 inactive. This explains why the c=1 argument is special: its cutoff exponent L=s+2v is positive, while general c can have L=0; Pell-quality near-approximations can put theta inside the stable interval. Global cancellation after summing other c, bands and the lower-q strip remains unresolved.

## Fixed-parameter periodicity

For fixed k,v,s, the trigger is constant as t varies along m=3k+2t+s. The denominators d+,d- are fixed, while H=2^(k+t-v). For any positive P satisfying d+ | 2^P-1 and d- | 2^P-1, and e=k+t-v>=2, 2^(e+P)=2^e+4*d±*q± for suitable integers q±. Each floor floor((2^e+d±)/(2d±)) consequently changes by an even integer after t increases by P. The result parity is periodic in t, with any common multiplicative-order period modulo d+*d- a valid period.

The c=1 contribution at fixed (k,s) does not itself supply the nonperiodic moving-block obstruction. The theorem isolates its zero-run trigger and exact periodic-in-depth parity. The full sum over changing k,s, odd c>1, the lower-q companion strip and remaining quotient bands is uncontrolled; this neither proves nor refutes cancellation of A4's first-band eight-window.

## Verification

- sims/unit_modulus_agent147.py: integer-only regression; 492 direct signed-norm comparisons, 12,039 rational-floor parity period comparisons, and 17 tested members (t=14..30) of the c=35 infinite partial-activation family PASS.
- sims/UnitModulus147.lean: strict Lean 4.36.0-rc2 check with --trust=0 -DwarningAsError=true. It proves the half-floor shift, dyadic multiplicative-order shift and two-floor parity periodicity. Only propext and Quot.sound appear in axiom reports. The analytic threshold separation and binary coding are proved above, not claimed as Lean-formalized.

The tests are finite diagnostics; the all-or-none classification and fixed-parameter periodicity are proved for the stated infinite ranges. Scoped partial theorem only; independent review and external novelty assessment remain pending.
