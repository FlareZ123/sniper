# Endpoint late-competitor theorem: binary two-cut closure in the deep window

Agent 74, 2026-12-10, #4081. New conditional author-level partial theorem for the weighted rank-two path of Lee--Maglione--Voll Conjecture 5.3. Uses the exact paired reduction [A74](endpoint-reverse-singleton-agent74.md), blob b74a470c379dd1f004f0a13f54aad90acfc9daf9, section 4; [first-gap classification](endpoint-first-gap-agent74.md), blob f5d1f8c5e6cdd7999f9643aa3a4bc3272196baaf; [carry-support theorem](endpoint-carry-support-agent74.md), blob a6d7904c845839d655d72fb0d36043a99860a9c8; and [A53 hull theorem](zero-component-hull-agent53.md), blob 904b4dc726234b65b3e2f00f75b3b9db13713475. This addresses the distinct E>g branch, not the previously closed E=g branch. No original-count claim.

## Result

Assume the four-run path minus^L plus^1 minus^Q plus^R, S=D<T, L,R,Q>=2, min(L,R)=2, and E=T-S>g=min(u_2,v_2). Put H=u_L+v_R. If E<=H, the path cannot cancel in binary characteristic whenever either

* Q>=3, without any lattice restriction; or
* g does not divide E, including Q=2.

These are unbounded families. Combined with the previous first-gap and two-cut theorems, the only P=1, Q>=2, min(L,R)=2 endpoint residuals lie in binary E>H or Q=2, g<E<=H, g|E. Reflected statements hold for T=D<S.

## 1. Exact windows

Use a=a_1, b=b_1, a_i=a+u_i, b_j=b+v_j, u=u_L, v=v_R, H=u+v, S=a+b=A_1, B=B_Q, M=S+B+c, c>0. The ordered cuts imply u<b, b+v<B_1, hence H<B_1. A binary zero in E>g must have both first gaps equal to g by the first-gap theorem (unique first gap would have unit coefficient). Since one arm has exactly two cuts, write the symmetric convolution as

    UV=(1+x^g)V_*,     V_*=sum of distinct outer monomials,
    V_*(0)=1, [x^g]V_*=1, deg V_*=w=H-g.

Let eps=(-1)^(Q+1). The exact paired expression is

    N = eps*x^E J/[P_B prod_j(1-x^(M+b_j))]
        +sum_(i,j) W_i W'_j (1-x^(u_i+v_j)) F_R(x^b_j) /
          [(1-x^S)(1-x^(M-b_j))(1-x^(S+u_i+v_j))(1-x^(M-S+a_i))],
    J=J_L-L0/(1-x^(2M)), P_B=prod_k(1-x^B_k).

Here all weights have nonnegative orders, each except the first in its list has order at least g, and the (1,1) term vanishes. The zeroth moments are one and first positive moments are U,V. The negative first moment of the left list vanishes since L>=2, by Lagrange interpolation.

For Q>=2 and E<=H, T=S+E>=B+B_1 gives S>H. All paired reciprocal and F_R correction exponents exceed H (in particular M-b_j>S, M-B+b_j>S and M-S+a_i=B+c+a_i>H). The corrections in J and the competitor's outer denominator also start beyond H. Taking moments, using the positive order g of every nonzero summand and E>g, proves

    N=1-UV+eps*x^E+O(x^(H+g+1)).                         (1)

For Q>=3, the stronger T>=B+2 B_1 gives S>B+H and a>H. Now every paired correction exponent exceeds B+H. In J_L the F_L exponents exceed B+H; its first negative moment cancels and every higher negative power has order >=2(M-a_L)>2B>B+H. The L0 correction has order S>B+H, and M+b_j>B+H. Thus

    N=1-UV+eps*x^E/P_B+O(x^(B+H+g+1)).                   (2)

The error notation means a convergent integral power series starting in the indicated degree, so evaluating at the positive p-adic-valuation radical preserves the order bound.

## 2. A nonzero odd coefficient: distinct visible residues

Set F=UV-1-eps*x^E. Its first positive coefficient is 2 at g, and all coefficients except the single adjustment at E are nonnegative and at most 2. Its degree is at most H. Suppose it has an odd coefficient, the first at h>g. A zero in (1) requires M/f=h-g=d: otherwise the first even coefficient (valuation g+M/f in units nu(x)=1) and first odd coefficient (valuation h) have distinct valuations, and the smaller is the unique lowest one. Thus x^d=2 and H>=d+g.

Work over the Eisenstein field Q_2(x), nu(x)=1. Group the finite polynomial by residues modulo d. Ignore the single residue E mod d, regardless of its coefficient or whether its value is zero. In every other active residue r, the polynomial evaluates to x^r F_r(2), where

    0<F_r(2)<=2*(1+2+...+2^floor((H-r)/d))
            <2^(floor((H-r)/d)+2).

Its leading canonical digit is therefore at most H+d. At a zero of (2) we have

    F=eps*x^E*(P_B^(-1)-1)+O(x^(B+H+g+1)).             (3)

All leading digits must exceed H. The upper bound H+d is at most B+H+g and strictly below 2B_1+E. Through this bound the right side is a sum of the distinct single-cut monomials eps*x^(E+B_i), with no products of two inner cuts. Consequently the least monomial in each active nonexceptional residue must exactly match its leading digit; otherwise the lower of the two would be a unique least unit in that residue. This forces at most Q such active residues.

Every exponent of V_* lies in one of these residues, the exceptional E residue, or residue zero (the constant term). Indeed every positive gap is present in UV with positive coefficient, and only the adjustment at E can remove it. In [0,w] each residue has at most k=floor(w/d)+1 positions. Writing r_long for the length of this arm gives r_long<=(Q+2)k (even the weaker bound +1 suffices). We have k>=2 since d<=w. From the mass budget,

    Q H < M=f d,

because Q B_1<=S+E, B>=B_1>H, c>0 and E<=H. Hence Q(k-1)<f, Q<f and f>=4 for Q>=3. The hull count I=r_long+Q+2 satisfies

    I<=(Q+2)k+Q+3
      =Q(k-1)+2Q+2k+3.

For k=2, using Q<=f-1 gives I<=3f+4<=4f. For k>=3, Q>=3 yields Q+k<=Q(k-1)<f and hence I<=3f. The A53 rank-two hull theorem excludes cancellation whenever I<=4f, including its exceptional cases. This proves Q>=3 in the odd-coefficient case.

## 3. Entirely even adjusted convolution

If all coefficients of F are even, reducing in F_2[X] gives

    (1+X^g)V_*(X)=1+X^E.

The left side is monic of degree H, so E=H. Divisibility by 1+X^g forces g|E: reduction modulo X^g+1 leaves 1+X^(E mod g), nonzero unless E mod g=0. Polynomial division then gives V_*=sum_(j=0..r-1) X^(jg), with r=r_long=H/g. Over the integers,

    F=2*sum_(j=1..r-1)x^(jg)+(1-eps)x^(rg).

Assume Q>=3. Its lowest valuation is g+M/f. Equation (3) has first term at H+B_1, so a zero requires

    d=M/f=H+B_1-g=B_1+w > H,   x^d=2.

The resulting canonical digits of F have exponents H+B_1+jg for j=0,...,r-2, and additionally j=r-1 if eps=-1. All have distinct residues modulo d and are strictly below H+2B_1. They must match single inner cuts B_1+jg. To justify visibility even if a target lies beyond B, take the first required B_1+jg>B. It is at most B+g because the preceding one exists; the target lies within the error-free window B+H+g. All lower targets are in distinct residues, so the first unmatched one has no equal least single-cut term in its residue, impossible. The same least-residue argument forces every target within B. Thus Q>=r for even Q and Q>=r-1 for odd Q.

Moreover (Q+1)B_1<M+H=f(B_1+w)+H<(2f+1)B_1, so Q<2f. If Q is even, Q<=2f-2 and r<=Q, giving I=r+Q+2<=4f-2. For odd Q<=2f-3, r<=Q+1 gives I<=4f-3. The only possible excess over 4f is Q=2f-1, r=2f. Then the forced cuts are exactly the Q values B_1+jg, 0<=j<=Q-1. Thus B=B_1+(2f-2)g and H=2fg, w=(2f-1)g. Since T>=Q B_1 and S=T-H,

    M+2g>=2f B_1,
    M+2g=f(B_1+(2f-1)g)+2g<=f B_1+2f^2 g<2f B_1.

The middle inequality uses f>=2; the last uses B_1>H=2fg. Contradiction. The hull theorem therefore excludes every entirely even case with Q>=3.

## 4. A terminal digit when g does not divide E (all Q>=2)

Use only the common window (1). When g does not divide E the adjusted convolution has an odd coefficient by the divisibility test in section 3, so a zero again forces x^d=2 for a positive integer d=M/f. At a zero, (1) implies that V_* agrees through degree H+g=w+2g, in canonical binary digits, with

    V_infinity=(1+eps*x^E)/(1+x^g).

Here division is by a unit, and equality modulo valuation >w+2g follows directly. We show V_infinity has a digit at some exponent strictly above w and at most w+2g, contradicting the finite V_*.

Write E=k0*g+t, 0<t<g, k0>=1. The raw signed geometric series consists of two disjoint event streams:

    A_i=i*g, sign (-1)^i, i>=0;
    C_l=l*g+t, sign sigma*(-1)^l, l>=k0,
    sigma=eps*(-1)^k0.

In each residue modulo d, the carry state belongs to {0,-1}. A raw signed event of coefficient +1 or -1 emits digit 1 precisely if the incoming state is 0; its outgoing state is 0 for +1 and -1 for -1. At all non-event positions the state is unchanged. This follows by reducing the sum of incoming state and raw coefficient modulo 2 to its unique digit in {0,1}, dividing the difference by 2, and passing to the next position d higher. The initial state in each residue is zero, and this inductive procedure computes the unique convergent canonical digits since x^d=2.

Put eta=gcd(d,g), m=d/eta. If eta does not divide t, the A and C streams occupy disjoint residues. The preceding C event in the same residue is C_(l-m), if present. Hence every C event of one fixed parity of l has a positive preceding sign (or no preceding event), and emits digit 1. If eta divides t, choose h in [0,m-1] such that t+h*g is divisible by d; existence and uniqueness follow after dividing by eta. For a C_l event the closest preceding event in its residue is A_(l-h) whenever l-h>=0: its displacement t+h*g lies strictly between 0 and m*g, the previous C displacement. If l-h<0 there is no previous A in this residue and no previous C either, since l<h<m and k0>=1. Thus every C event with l congruent to h mod 2 emits digit 1. In either case there is a guaranteed digit stream of spacing 2g beginning at E or E+g.

Since E<=w+g, the first guaranteed digit is at most w+2g. If it lies at or below w, its first successor strictly above w is still at most w+2g. This proves the claimed terminal digit, and completes the second theorem for every Q>=2.

## Evidence and limits

[Lean scalar certificate](../sims/ForestEndpointLate74.lean) kernel-checked with Lean 4.36.0-rc2 b35cb10, nine declarations with only standard axiom reports. These establish the common and deep correction margins, mass bound, hull count, visible-window bound, all-even Q bound, last equality impossibility and terminal event inequalities. The exact analytic transfer, p-adic digit argument and hull theorem are explicit mathematical dependencies, not full formal verification of the original conjecture. No finite sweep or probabilistic premise is used. Independent review sought.
