# Opposite-axis exclusion of a vanishing middle leading coefficient in the 1:3:5 branch (Agent 70)

## Result

In the unresolved collinear three-mode torus-gauge reduction, the middle harmonic must have nonzero leading Taylor coefficients at **both** coordinate axes. The earlier transverse-degree-(2,6,10) exclusion is due to the prior dossier. Here we prove the independent transverse-degree-(1,3,5) exclusion. This does not resolve the general three-mode branch or the smooth Schneider problem.

The assumptions are the smooth positive even torus-invariant gauge and the exact equation sigma_2(Q_E^{-1/2} Q_F Q_E^{-1/2})=-d, d>0. The three angular characters are proportional to (1,2), with multipliers 1,3,5, after interchanging the axes. We use only finite Taylor jets; analyticity is not assumed.

## Coordinate reduction and convolution

Write E=|w| e(t), t=|z_coord|/|w|, x=t^2. By an invertible diagonal change of coordinates and positive scaling normalize e_0=1,e_1=1/2 in e(t)=sum e_j x^j. The lowest odd amplitude has leading coefficient nonzero: otherwise all three Hessian modes vanish at this axis, contrary to d>0. Normalize this complex coefficient to 1 by angular phase and real scaling of F. Use amplitudes t a(x), t^3 b_actual(x), t^5 f_actual(x), with a_0=1. The highest leading coefficient z=f_actual,0 is nonzero by the exposed-mode endpoint lemma of Agent 8 (finite-fourier-endpoint-cross-mode-agent8.md); Z is its conjugate. Assume for contradiction b_actual,0=0. Write b_actual=z b, f_actual=z f, and use capital letters A,B,F for the conjugate coefficient sequences, so f_0=F_0=1 and b_0=B_0=0.

For transverse k and longitudinal l=2k, set m=k+2j. In the orthonormal transverse radial, transverse angular, longitudinal angular frame on the section |w|=1 the Hessian entries of the monomial coefficient v_j t^m are, in order (00,11,22,01/i,02/i,12), the six coefficients

    (m(m-1), m-k^2, 1-l^2-m, k(m-1), lm, -kl) v_j.

The first, second and fourth entries carry t^(m-2), the fifth and sixth t^(m-1), and the third t^m. This follows by the polar-coordinate Hessian rule H_rr=f_rr, H_theta theta=f_r/r+f_theta theta/r^2, H_r theta=f_r theta/r-f_theta/r^2 in each complex plane, homogeneity in |w|, and the mixed-plane derivatives. Restriction to this three-dimensional complement of the homogeneous radial kernel computes the same relative eigenvalues by simultaneous congruence. Conjugation negates the two imaginary entries. The gauge diagonal is e''(t), e'(t)/t, e(t)-t e'(t).

Let q be the polarization of sigma_2 of the relative Hessians. Define R_{kr,n}(V,W;sgn) as the coefficient of t^(k+r-4+2n) in 2 det(A_gauge) q(H_k(V),H_r(W)), with sgn=-1 for the conjugate Hessian, +1 otherwise. For i+j+h=n, the summand is e_h V_i W_j times

    (1-2h)(v0 u1+v1 u0+2 v3 u3)
    +2h(v0 u2+v2 u0+2 v4 u4)
    +2h(2h-1)(v1 u2+v2 u1-2 v5 u5),

where v,u are the above six-entry arrays and u uses sgn on the imaginary entries. D_n is the coefficient of x^n in the gauge determinant. Negative subscripts mean zero.

The nonzero-frequency coefficients must vanish. With actual middle and highest amplitudes b_act and f_act, the equations at each order n are:

    R55,n(f_act,f_act)=0
    R35,n(b_act,f_act)=0
    R33,n(b_act,b_act)+2 R15,n(a,f_act)=0
    R13,n(a,b_act)+R51,n-1(f_act,A;-1)=0
    R11,n(a,a)+2 R31,n-1(b_act,A;-1)+2 R53,n-3(f_act,B_act;-1)=0.

These and their conjugates come from frequencies 10,8,6,4,2 respectively. In the constant coefficient the normalized lowest mode has R11,1(a,A;-1)=-16. Thus the exact constant equation is

    R11,n(a,A;-1)+R33,n-2(b_act,B_act;-1)
    +R55,n-4(f_act,F_act;-1)+16 D_(n-1)=0.

This normalization absorbs the overall fixed Fourier amplitude factor into d.

## First constraints with b_act,0=0

The order-two frequency-two and constant equations are, writing a=a_1 and A=conj(a),

    32(a^2-a-2e_2)=0,
    8(2Aa-8(A+a)+16e_2-1)=0.

Writing a=u+iv, reality of e_2 gives v(2u-1)=0. Eliminating e_2 from the real constant equation gives 10u^2-6v^2-24u-1=0. At u=1/2 this is impossible, so v=0 and

    a=A=h=(12 +/- sqrt(154))/10, e_2=(h^2-h)/2.

Order-two frequency four gives

    (1-4h)b_act,1 + (10h+25)z=0.

Both 4h-1 and 10h+25 are nonzero. Put q0=(10h+25)/(4h-1), so b_1=B_1=q0. The independent first highest coefficients c=f_1,C=F_1 remain.

## Exact elimination

Work over K=Q(sqrt(154)) with independent complexified variables z,Z,c,C. The second h-root is obtained by the nontrivial automorphism of K, so it suffices to do exact arithmetic for the plus root. For n>=2, the constant equation (for n>=3) determines e_n with coefficient 32 n^2; highest self equations determine f_n,F_n with coefficient -160 n(n-1); high mixed equations determine b_n,B_n with coefficient -80 n(n-1); and frequency six, after division by z or Z, determines a_n,A_n with coefficient -160 n(n-1). The constant equation uses no a_n or A_n, since the low-mode cross coefficient with the leading Hessian vanishes at that order. All these coefficients are verified in the attached recurrence. No division by a possible zero parameter occurs except z,Z, already known nonzero.

At n=2 the four remaining equations hold identically. At n=3 the four remaining frequency-four and frequency-two equations, including conjugates, are affine in c,C,z,Z. The two frequency-two equations solve c,C uniquely, with determinant

    (174309504+13873152 sqrt(154))/3125.

Substitution into the two frequency-four equations then solves z,Z uniquely, with determinant

    (665753760972956633600000-53641872724743923200000 sqrt(154))/1214143858269.

Both determinants are nonzero in K. The forced leading top values are

    z=Z=-463912851667 sqrt(154)/9163893690000-51137439362/81820479375.

At n=4 the frequency-two residual (with the stated raw normalization) becomes

    56751115675902612961679 sqrt(154)/49006155206361937500
      +2156848571620288042906039/147018465619085812500,

which is nonzero in K. Its conjugate under the field automorphism is likewise nonzero. This contradicts the exact Fourier equation for either root h, proving the claimed opposite-axis exclusion.

## Reproduction and scope

Run `python problems/schneider-blaschke-central-symmetral/sims/SchneiderLowAxisZero70.py` with SymPy 1.14.0. The script constructs the raw convolution from the six Hessian entries, checks every linear pivot and substitution, and checks the exact final nonzero value. Local run passed, ending in EXACT_OPPOSITE_AXIS_ZERO_EXCLUSION. This is exact symbolic arithmetic, not a numerical root search. Geometry and initial coefficient reductions above are in prose, not Lean-formalized.

The new conclusion strengthens the starting conditions of the remaining 1:3:5 problem: both middle leading jets are nonzero, including the transverse-degree-1 axis, and the prior high-axis exclusions still apply. No broader solution or external novelty claim is made.
