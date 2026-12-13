# Complete noncollinear three-mode torus rigidity: the signed midpoint case

Agent 33, issue #4942, 2026-12-13. Author-level theorem with explicit finite certificates. Together with [the collision-free and independent 1:3 exclusions](three-mode-resonance-agent33.md), this excludes every three-frequency angular spectrum spanning R^2 in the smooth four-dimensional torus-gauge setting. The subsequent [collinear reduction](collinear-three-mode-reduction-agent33.md) leaves only the nonzero-leading-third-harmonic branch of the 1:3:5 collinear resonance. Larger resonant spectra, arbitrary gauges, and the general smooth higher-dimensional problem remain open. No original-problem count change.

## 1. Setup and the exact seven Fourier equations

Use [A8's smooth self-null endpoint lemma and Hessian formulas](finite-fourier-endpoint-cross-mode-agent8.md). Let E=|w|a(t), t=|z|/|w|, be an even torus-invariant C-infinity positive-curvature gauge, and let F be odd, C-infinity, with three angular frequencies modulo sign, and E+F a positive-curvature support satisfying proportional brightness. Delete actual translations. If the three frequencies span R^2, the preceding A33 classification leaves only a signed midpoint relation
    p+q=2m,
with p,q linearly independent. Write p=(a,A), q=(b,B), m=(c,C) with c=(a+b)/2 and C=(A+B)/2, all integral. Each coordinate sum of a frequency is odd. Denote the complex Hessian amplitudes by P,Q,M. The normalized bilinear form is
    q(X,Y)=(tr(A_even^-1 X) tr(A_even^-1 Y)-tr(A_even^-1 X A_even^-1 Y))/2,
where A_even=diag(a'',a'/t,a-ta'). This notation uses lower-case q for the form and frequency q, distinguishable by arguments. The exact nonconstant Fourier equations are
    q(P,P)=q(Q,Q)=q(P,M)=q(Q,M)=q(P,conj Q)=0,
    q(M,M)+2q(P,Q)=0,
    q(P,conj M)+q(M,conj Q)=0.
The zero-frequency condition is q(P,conj P)+q(Q,conj Q)+q(M,conj M)=-2 kappa, kappa>0. These equations follow by expanding the real part of each mode in the signed spectrum; there are no other collisions since p,q are independent. In particular P and Q are self-null and nonzero, and hence by A8 have nonzero leading coefficients of the exact coordinate degree at each axis. A self-null translation frequency is an actual translation; neither p nor q can be a translation frequency in a surviving triple.

At either axis normalize a(0)=a''(0)=1, and write
    a(t)=1+t^2/2+L t^4/8+U t^6+O(t^8).
We work with the raw polarization R(X,Y)=2 det(A_even) q(X,Y), to avoid denominators:
    R(X,Y)=sum over (i,j,k)=(0,1,2),(0,2,1),(1,2,0)
             (A_even)_kk (X_ii Y_jj+X_jj Y_ii-2X_ij Y_ij).
For b(t) at signed frequency (k,l), the Hessian entries are
    X00=b'', X11=b'/t-k^2 b/t^2, X22=(1-l^2)b-tb',
    X01=ik(b'/t-b/t^2), X02=il b', X12=-kl b/t.
For a leading coefficient times t^s, with s>=|k| of the correct parity, the leading z-block (after stripping the amplitude and t^(s-2)) is
    Z(s,k)=[[s(s-1), i k(s-1)],[i k(s-1),s-k^2]].
For a high self-null positive degree k>=2 this is k(k-1) vv^T, v=(1,i). A high mode of negative degree has the conjugate leading block. For a general nonflat mode of signed degree c and first exponent s>=2, the contraction with v is
    v^T Z(s,c) v=(s-c)(s-c-2),
and with conj(v) is (s+c)(s+c-2). These formulas provide the leading high-high mixed coefficient: the high self-null trace is zero at leading order, and all cross/w-block terms are higher order. Opposite high degrees thus have a nonzero leading nonconjugate coefficient.

For a low mode of degree -1 and other frequency B!=0, leading coefficient times t(1+d t^2+...), paired with a general positive degree c>=2 with leading exponent s>=c and other frequency C, the raw mixed coefficient at t^(s-1), after stripping leading amplitudes, is
    (s+c)[(-6c+2s+4)d+B^2(c-s)+2BC].                 (A)
Indeed the low z-block at order t is d[[6,-2i],[-2i,2]], its w-entry is -B^2 t, and its cross vector at order 1 is (iB,B). Substitution into the raw formula yields (A), without assumptions on d's phase. When s=c the vanishing equation is d=BC/[2(c-1)]. With both degrees oriented positive and conjugating the low mode, A8's same identity is d=-lj/[2(k-1)] in R for high (k,l), low (1,j).

The other endpoint identities from A8, or direct substitution, used throughout are as follows. A degree-zero self-null mode has endpoint diagonal diag(u,u,v), u(u+2v)=0, so its Hermitian contribution vanishes at the endpoint. A degree >=3 mode has zero endpoint Hessian. For a self-null low mode, when d is real and J=j^2!=0,
    L=16d^2/J-4d,
    [t^2]q(low,conj low)/|leading amplitude|^2
       =8d^2-16Jd+2JL-J = K(d,j):=40d^2-24Jd-J.       (B)
For a general low mode the first expression for the Hermitian coefficient holds (without the self-null substitution for L). For a high degree k>=2 with leading exponent k, the leading Hermitian term is -2k^2(k-1)^2 |amplitude|^2 t^(2k-4). In particular for degree 2 with second radial coefficient h, the Hermitian t^2 coefficient per squared leading amplitude is 16L-48 Re h-8l^2. The last identity follows by raw expansion (constant -16, raw t^2 coefficient -8(2l^2+12 Re h-1)) and det(A_even)=1+(2L-1/2)t^2+....

A crucial square-gap corollary: if d is rational and j is a nonzero integer, K(d,j) cannot vanish. A rational root would make the discriminant 16j^2(36j^2+10) a rational square; 36j^2+10 lies strictly between (6|j|)^2 and (6|j|+1)^2.

## 2. Finite axis reduction (no frequency cutoff assumption)

At a chosen axis, after reflection and swapping p,q, suppose a>=|b|, a>=1. Both cannot be zero since p,q are independent. Their degrees have the same parity since m is integral.

(i) If b=0 then a is even, c=a/2. Q contributes zero to the endpoint Hermitian sum. If a>=6 then both P and M have degree >=3, also contribute zero, contradiction. Thus (a,b)=(2,0) or (4,0).

(ii) If b>0 then the unique q(P,conj Q)=0 excludes two high degrees and two low degrees by the leading blocks in A8. Thus b=1, a odd >=3. Let d be the second radial coefficient of Q; q(P,conj Q)=0 gives d=-AB/[2(a-1)] rational and (B) applies. If a>=7, c>=4, neither P nor M contributes to t^2 of the Hermitian sum, contradicting the square-gap. If a=5, c=3, either the leading t^3 jet of M is zero (same contradiction) or the t^2 coefficient of q(M,conj Q) must vanish because q(P,conj M) starts at order t^4. This gives d=-CB/[2(c-1)]=-CB/4. The earlier formula gives d=-AB/8, so A=2C=A+B, impossible since B!=0. Thus the same-sign pair is only (3,1).

(iii) Suppose b=-j, j>=2. The endpoints have opposite high degrees, so q(P,Q) has a nonzero leading term at t^(a+j-4). The resonance implies that M is not flat. If c>=2, its first exponent s>=c gives (s+c)(s+c-2)>0, contradicting q(Q,M)=0 by the leading contraction. If c=1 and s>=3, the same contraction is nonzero. Hence c=0 or 1, and for c=1 M has a nonzero linear jet. Also C!=0 in the latter case: otherwise subtract the actual translation corresponding to that jet, and the remainder is either flat (contradicts resonance) or has s>=3 (contradicts q(Q,M)). If c=0 and a=j>=3, both endpoints vanish at the axis and the resonance makes the zero-coordinate diagonal M null; its Hermitian contribution is zero, contradicting kappa>0. Thus c=0 allows only (2,-2). If c=1 then a=j+2. For j>=4, the q(P,Q) resonance term starts at t^(2j-2), so M is self-null through t^2; q(Q,M)=0 forces its second radial coefficient d=BC/[2(j-1)] rational. Neither endpoint contributes to t^2, contradiction by (B). This leaves (4,-2) and (5,-3).

(iv) Suppose b=-1. Then a odd, c=(a-1)/2. For a>=5 (c>=2) either M is flat or its first exponent s is c or c+2, since q(P,M)=0 forces (s-c)(s-c-2)=0. In the flat case the resonance makes all Taylor coefficients of q(P,Q) vanish, hence d_Q=AB/[2(a-1)] rational. In the nonflat case (A) from q(Q,M)=0 applies. If s=c, d_Q=BC/[2(c-1)]; if s=c+2 and c>=3, the coefficient of d_Q in (A) is nonzero, also forcing it rational. For a>=9 there is no t^2 contribution from P or M, contradicting (B). For a=7, c=3, the flat and s=c+2 alternatives give the same contradiction, so M must have a nonzero leading degree-three jet, with d_Q=BC/4. For a=5, c=2, the flat alternative is likewise impossible; s=c+2=4 makes the coefficient of d_Q vanish in (A) and requires C=B. But B is even while C is odd, by frequency parity, contradiction. Thus a=5 forces a nonzero degree-two jet of M, with d_Q=BC/2. The remaining small a=1,3 need no further reduction here. This leaves (1,-1),(3,-1),(5,-1),(7,-1).

Altogether the signed axis pair belongs, up to simultaneous sign and swap, to
    (3,1), (2,-2), (4,-2), (5,-3), (1,-1),
    (3,-1), (5,-1), (7,-1), (2,0), (4,0).
Take this finite list independently at both axes, impose oddness of p,q,m, independence of p,q, and discard self-null translation endpoints. Up to coordinate reflections, coordinate interchange, and endpoint interchange, exactly the following 14 pairs remain. The finite coverage is also kernel-checked in SchneiderMidpoint33.lean. The label in the right column identifies the exclusion below; it does not assert a global symmetry of the radial coefficients.

| p | q | exclusion |
|---|---|---|
| (-7,-2) | (1,2) | H7 |
| (-7,0) | (1,-4) | H7 |
| (-5,-4) | (1,2) | O5, B=-2 |
| (-5,-4) | (3,0) | H5 |
| (-5,-2) | (1,4) | HH |
| (-5,-2) | (3,2) | translation forbidden in (iii) |
| (-5,0) | (1,-2) | O5, B=2 |
| (-5,0) | (3,-4) | H5 |
| (-4,-3) | (2,-1) | SS, A=4 |
| (-4,-1) | (0,3) | Z |
| (-4,-1) | (2,-3) | SS, A=-2 |
| (-4,-1) | (2,1) | translation forbidden in (iii) |
| (-3,-2) | (1,2) | TR |
| (-3,0) | (-1,-2) | SS, A=0 |

The list is a direct enumeration of at most 40^2 ordered axis combinations, not a heuristic angular cutoff. The script constructs the actual set and checks equality to the listed representatives; the Lean coverage checks every allowed combination belongs to a listed orbit. It suffices to exclude a triple at either axis.

## 3. Immediate high-degree signs

H7: orient the pair (7,-1) at the first axis; the two possibilities have (B,C)=(2,0) or (4,2) up to a common reflection. Section 2(iv) forces a nonzero degree-three midpoint jet and d_Q=BC/4, i.e. (d_Q,|B|)=(0,2) or (2,4). The low coefficients K are -4 and -624. The degree-three midpoint has a strictly negative t^2 Hermitian coefficient, and P contributes zero. Their sum cannot be zero.

H5: orient the pair (5,-3) with midpoint degree one. The two nontranslation cases have (B,C)=(0,2) or (4,2) up to reflection. The resonance term q(P,Q) is O(t^4), so M is self-null through t^2, with d_M=BC/4. The low K is -4 or -36 and the degree-three Q adds a strictly negative t^2 coefficient. Again impossible.

## 4. Exact finite-jet notation

In every remaining case with nonzero first midpoint jet, normalize the leading amplitudes of Q and M to 1 and delta>0 by common positive scaling of F and the two independent angular rotations. This is possible because q,m are independent. Write r=delta^2>0 and let gamma!=0 be the possibly complex leading amplitude of P. In raw coefficient expressions strip the amplitudes, so all three displayed normalized mode series have leading coefficient 1. Then
    R(P,P)=R(Q,Q)=R(P,M)=R(Q,M)=R(P,conj Q)=0,
    r R(M,M)+2 gamma R(P,Q)=0,
    gamma R(P,conj M)+R(M,conj Q)=0.
The raw Hermitian sum is |gamma|^2 R(P,conj P)+R(Q,conj Q)+r R(M,conj M); it is its own constant term times det(A_even). Taylor coefficients of even order up to the stated order are therefore exact polynomial equations. Use second higher radial coefficients fP,fQ,fM where necessary: the first nonzero self-null high-high coefficient generally DOES depend on these coefficients. They are retained in all eliminations below.

The companion Python script independently expands the displayed Hessians and raw bilinear form and performs the exact rational/Gaussian-rational eliminations in this section. Only the finite orders explicitly used are needed; omitted jets cannot enter them, as is also seen by the orders of the z-block, cross block and w-entry (t^(s-2),t^(s-1),t^s). For high-low products the low leading z-block vanishes, so the first relevant order is t^(k-1), the next t^(k+1). For high-high products at degrees k,l the first nontrivial same-handed coefficient can be t^(k+l), for which the second higher radial coefficients are included.

## 5. SS: same-sign axis (3,1)

Here p=(3,A),q=(1,B),m=(2,C), and after reflection the possibilities (A,B,C) are (4,-2,1), (0,2,1), (-2,4,1). Put
    P=t^3(1+e t^2+fP t^4+...), Q=t(1+d t^2+g t^4+...),
    M=t^2(1+h t^2+fM t^4+...).
q(P,conj Q) and Q self-null give d=-AB/4 and L=16d^2/B^2-4d. In all three cases K(d,B)<0. P has a strictly negative t^2 Hermitian term, so M must have a nonzero degree-two jet (if absent there is no M t^2 contribution), justifying the amplitude normalization. The coefficient at t^1 of the mixed collision is -48 gamma-8(BC+2d)=0, hence gamma=-B^2/12 real.

The three complex linear equations [t^4]R(P,conj Q)=0, [t^3]R(Q,M)=0 and [t^3](gamma R(P,conj M)+R(M,conj Q))=0 give unique real values, including the imaginary equations:
| A,B | d,L | e,h,g | M Hermitian t^2 coefficient per r |
|---|---|---|---|
| 4,-2 | 2,8 | 43/20,22/15,23/3 | 248/5 |
| 0,2 | 0,0 | 15/92,2/69,-5/69 | -216/23 |
| -2,4 | 2,-4 | 33/56,5/14,-53/14 | -624/7 |

The latter two rows contradict the negative sum of all t^2 coefficients. In the first row the P and Q contributions are -8 and -36, so r=55/62. Now the two self/resonance equations [t^6]R(P,P)=0 and [t^4](r R(M,M)+2 gamma R(P,Q))=0 give respectively
    -8(300 fP+1241)/25=0,
    -16(55 fM-448)/31=0.
They force fP=-1241/300 and fM=448/55 (and imaginary parts zero). The additional [t^5]R(P,M) equals -16(75 fM+25 fP-88)/25=-221492/825, nonzero. This closes SS.

## 6. O5: opposite (5,-1)

By section 2(iv) M has nonzero degree-two jet. Orient p=(5,A),q=(-1,B),m=(2,1); the two cases are B=2 or -2, A=2-B. Normalize
    P=t^5(1+e t^2+fP t^4+...), Q=t(1+d t^2+g t^4+...),
    M=t^2(1+h t^2+fM t^4+...).
q(Q,M) at t^1 forces d=B/2, real; self-null Q gives L=4-2B.

If B=2, the exact [t^6]R(P,conj Q)=-32(5 conj g+1), and [t^3]R(Q,M)=-24(2g+h-1). Thus g=-1/5,h=7/5. Both K(1,2)=-60 and the M Hermitian coefficient 16L-48h-8 are negative. P has no t^2 term, contradiction.

If B=-2, write h=x+iy. The three equations [t^3]R(Q,M), the mixed collision at t^3 and [t^6]R(P,conj Q) give
    g=-3h/2-1/2,
    gamma=-2x/5+1/20-7iy/10,
    e=3x/2+1/2-3iy/2.
The self equation [t^10]R(P,P)=0 uniquely determines fP, then [t^7]R(P,M)=0 determines fM (complex coefficients allowed). Substituting these into the t^4 resonance gives the residual real and imaginary parts
    -18 r (13y-7x+1)(13y+7x-1)/25,
    468 y r (7x-1)/25.
The constant t^2 equation is -12(4xr-10r-11)=0, so r>0 implies x>5/2. The imaginary part then forces y=0, and the real part is strictly positive. Contradiction.

## 7. HH: hard opposite (4,-2) axis

The remaining triple of this type can be oriented p=(4,-1),q=(-2,5),m=(1,2). Section 2(iii) gives a nonzero first midpoint jet. Put
    P=t^4(1+e t^2+fP t^4+...), Q=t^2(1+h t^2+fQ t^4+...),
    M=t(1+d t^2+g t^4+...).
q(Q,M) at t^1 forces d=5. The t^2 resonance has real coefficients and forces gamma real. q(Q,M) at t^3 gives g=11L/6+3h/2-25/6; the imaginary part of the mixed collision at t^3 is -176 Im h, so h,g real. The real mixed collision, t^2 resonance, and constant t^2 equation, respectively, reduce to
    168 gamma-48h-7L+515=0,
    24 gamma+Lr-80r=0,
    2Lr+4L-12h-31r-50=0.
Their unique solution for r>0 is
    gamma=(172r^2+375r)/(120r+184),
    L=(684r+715)/(15r+23),
    h=(301r^2+901r+570)/(60r+92).
Next q(P,M) at t^5 determines e (real, coefficient nonzero), and Q and P self-null at t^4 and t^8 determine fQ,fP (also real). All are rational functions of r; the replay derives them by linear elimination. The remaining q(P,conj Q) at t^6 yields
    F1(r)=235653201r^4+788999862r^3-252781523r^2-2528364724r-1734548540=0.
At t^4, the resonance determines the even gauge coefficient U, with a nonzero coefficient for r>0. Substitute it in the constant Hermitian t^4 equation (raw constant at t^4 minus its t^0 value times [t^4]det A_even). This yields the independent polynomial
    F2(r)=24654093r^4+39416356r^3-152571051r^2-382299820r-215091060=0.
More precisely the two raw residuals are -2F1/[507(15r+23)^2] and -3F2/[26(15r+23)^2]. All denominators are nonzero for r>0. No later radial coefficients enter either constant t^4 or resonance t^4, because Q is degree two, P degree four and M degree one.

There is an exact short certificate for coprimality. Modulo 101 the two degree-four polynomials retain their leading coefficients 1 and -7 and satisfy
    (-35r^3-18r^2-27r+26) F1 + (-5r^3-10r^2-11r-46) F2 = 1 mod 101.
The companion Lean file checks the coefficient convolution. If a nonconstant rational common factor existed, Gauss's lemma gives a primitive integral common factor, and because both leading coefficients survive modulo 101, its degree survives reduction. The modular identity forbids such a factor. Thus F1,F2 are coprime over Q and have no common complex root. This closes HH without numerical root approximations.

## 8. Z: zero-coordinate axis (4,0)

Orient p=(4,-1),q=(0,3),m=(2,1). The degree-zero self-null Q gives no constant defect and P has zero endpoint Hessian, so M has a nonzero degree-two jet. Normalize
    P=t^4(1+e t^2+fP t^4+...), Q=1+d t^2+g t^4+...,
    M=t^2(1+h t^2+fM t^4+...).
The Q self equation at zero is 8d(d-8)=0. If d=0 then Q self at t^2 gives g=0. At this order R(Q,M) and R(M,conj Q) coincide, so the mixed collision at t^2 forces -96 gamma=0, contradiction.

If d=8, the Q self equation at t^2, q(Q,M) at t^2 and q(P,conj Q) at t^4 successively give
    g=2L+3, h=L/6-5/6, e=3L/5+1/5,
all real. The mixed collision at t^2 gives gamma=-4; R(P,Q) at t^4 equals -768. The Q Hermitian t^2 coefficient is -8*3^2*8^2=-4608, since its self coefficient is zero and only the imaginary cross entry changes sign in Hermitian versus nonconjugate polarization. The M coefficient is 16L-48h-8=8(L+4), so r=576/(L+4), L>-4. The self equation [t^8]R(P,P)=0 and [t^6]R(P,M)=0 give
    fP=3L^2/8+11L/60-11/120,
    fM=L^2/16-21L/40+21/80.
The t^4 resonance after substitution is 6144(L+52)/[5(L+4)], strictly positive. Contradiction.

## 9. TR: translation-frequency midpoint remainder

The last triple is p=(3,2),q=(-1,-2),m=(1,0). At this axis subtract the actual linear first jet of M, leaving a smooth radial coefficient beginning at order >=3. This does not change any Hessian or equation. Normalize the leading coefficient of Q to 1. If M has a nonzero cubic coefficient, normalize it to delta>0 by rotation; P has leading coefficient gamma. Put
    P=t^3(1+e t^2+...), Q=t(1+d t^2+g t^4+...), M=t^3(1+h t^2+...),
with M's angular degree still 1. The raw t^2 coefficients, stripping amplitudes, are
    R(Q,M):16(d-2), R(M,M):32, R(P,Q):-48(d+1),
    R(P,conj M):-48, R(M,conj Q):32(d-1).
Hence d=2,L=8, gamma=2/3 real and r=6. The Hermitian t^2 sum is -72(2/3)^2+K(2,2)+8*6=-20, impossible.

If the cubic coefficient vanishes, any first nonzero Taylor exponent s>=5 would contradict q(P,M)=0 by its leading factor (s-1)(s-3). Thus M is flat at this axis (not assumed globally zero), and all finite Taylor coefficients of q(P,Q) and q(P,conj Q) vanish. The t^2 resonance gives d=-1, and Q self-null gives L=8. The constant t^2 equation gives |gamma|^2=11/6. The t^4 raw mixed equations are
    -24(4e+6g+3)=0, -16(7e+3 conj g)=0,
forcing e=3/10,g=-7/10, real. Q self at t^4 gives U=14/5. The raw constant t^4 residual after these substitutions is 9012/5, nonzero. This excludes the flat alternative without a unique-continuation assumption.

## 10. Scope and reproducibility

All 14 endpoint representatives are now excluded, so no asymmetric exact proportional-brightness support in the stated class has three noncollinear angular modes. The proof uses the prior A8 self-null endpoint theorem (including actual translation removal), the torus Hessian formula, and exact finite Taylor consequences of the brightness identity. It makes no analytic-continuation assumption; flat midpoints are explicitly handled.

[Exact SymPy replay](../sims/SchneiderMidpoint33.py) checks the finite list, mixed coefficient systems, and residuals, including the two quartics. [Lean companion](../sims/SchneiderMidpoint33.lean) kernel-checks finite orbit coverage, signs, denominator-cleared residual arithmetic and the modular Bezout identity. Local Python replay and Lean 4.36.0-rc2 with --error=hasSorry and -DwarningAsError=true passed; the latter prints only standard axioms (or none) for its named checks. Differential geometry, regularity, and the reductions to the finite systems are proved in prose. This is an author-level partial solution pending independent review; do not promote it to a general smooth solution.
