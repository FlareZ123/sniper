# Two cyclic rotations close an infinite two-deficient-pair class

Agent 33, 2026-12-04. Extends [deep pair repairs](deep-pair-repairs-agent33.md), exact f9fc952c7686aa04568921418a1634442da5ac57. The previous criterion cannot apply to the two-deficient systems constructed below. This is a new unbounded companion, not general three-exception positivity or a counted original.

## General two-rotation theorem

Use P_w=(1-q^(C-w))/(1-q^w), T=C-d with d|C, and let a,b,c divide T. Let V consist of other labeled divisor weights. Select distinct labels v0,v1 in V, with gcd(b,c)|(C-v0); write N_i=C-v_i, m_i=N_i/v_i, K=T+C-b-c, H=C-a. Put U=V minus these two labels. The active first shifted degrees are Q0=K-v0+N0 (always), and Q0=K-v0 if m0>1. Choose an integer r with 0<=r<m1. The active second shifted degrees are Q1=H+r*v1 (always), and Q1=H+(r-m1)*v1 if r>0.

After interchanging b,c if necessary, suppose:
1. Every active Q1 is positive and in <a,c>.
2. For every active (Q0,Q1) pair, either Q0 or Q1 belongs to <a,b>, or there is a label v2 in U such that N2=C-v2 is in <a,b>, and Q0 or Q1 belongs to <a,b,v2>. The selected v2 may depend on the pair of shifts.

Then the entire complementary quotient P_a P_b P_c P_d times product(P_v,v in V) is a nonnegative polynomial.

Proof: use the same pair split as in the earlier theorem,
P_d P_b P_c = H_bc(1-q^K)+q^d P_d B_b B_c,
H_bc=(1-q^T)/((1-q^b)(1-q^c)), B_w=(1-q^(T-w))/(1-q^w).
The second term multiplied by P_a and the divisor factors is positive since P_a P_d=P_d B_a+q^(T-a)(1-q^T)/(1-q^a).

For any v|C, m=C/v-1, integer 0<=s<m, exact cyclic permutation of the m box indices gives
(1-q^J) P_v = sum_{j=0}^{m-1} q^(jv) [1-q^(J+sv - m v * 1_{j+s>=m})].
The negative shifts are the permuted J+j'v, j'=(j+s) mod m. Apply this with (v,J,s)=(v0,K,m0-1) and (v1,H,r). The Q0 degrees are in <b,c>: they are multiples of gcd(b,c) and exceed lcm(b,c)-b-c since Q0>=T+N0-b-c. Each resulting quotient has numerator labels T,Q0,Q1,(C-v)_{v in U}, and denominator labels a,b,c,(v)_{v in U}.

For any selected subset of denominator labels, each selected divisor contributes its own distinct complementary label. Any nonempty exceptional subset also has T. The pair b,c has Q0, and a,c has Q1. For a,b use the directly represented degree if available; otherwise if v2 is unselected, use N2, and if v2 is selected, use the augmented-semigroup representation of Q0 or Q1. For all three exceptional labels use T,Q0,Q1. All required extra labels are distinct from the divisor self-labels. Thus every subset satisfies C2, including all mixed subsets. The sufficient C2 theorem of Gatzweiler–Levicán-Santibáñez–Yoshida, arXiv:2603.22226v1, Prop. 1.4/3.3, gives coefficientwise positivity and polynomiality of each quotient. Summing with monomial shifts proves the assertion.

## Reverse rotation of a genuine gap box

Let g=gcd(a,c), l=g/gcd(g,C). If g|N1 then gcd(g,v1)=gcd(g,C) and l divides m1, since N1=m1*v1. For any integer j with 1<=j<m1/l, choose r=j*l-1. The two possible second degrees are
j*l*v1-a,     (j*l*v1-a)+N1.
Thus it is possible to repair a genuinely unrepresented N1 by using a smaller represented multiple of the basic gcd step, instead of rotating forward by one index (which would produce the unrepresented N1-a). The new sufficient condition is that both displayed degrees belong to <a,c>. For the long degree a Frobenius bound can suffice. The restriction j<m1/l is only a convenient choice, not a necessity for the general theorem.

## Infinite minimal seven-factor family with two actual deficient pairs

Let x=2^R 19^U, y=3^S, z=37, with R>=5, S>=2, U>=1. Put T=xyz, d=T/222, C=223d, and
a=T/x, b=T/y, c=T/z, v0=C/3, v1=C/16, v2=C/38.
All weights are integral and strictly below C/2. All pair lcms of a,b,c equal T, with gcd(b,c)=x, gcd(a,c)=y, gcd(a,b)=37. Each exceptional weight divides T but not C, and each other weight divides C. The normalized repair degrees are
N0/T=223/333=7/9-4/37,
N1/T=1115/1184=31/32-1/37,
N2/T=223/228=49/76+1/3.

The reduced denominators use precisely the two prime groups corresponding to the pair being repaired; thus each repair is divisible by exactly one of the three pair gcds. None of the three is divisible by an exception. Nor is any exceptional complement divisible by an exception: multiplying C/T-1/x_i by x_j leaves an uncancelled prime of 222 in the third group (the same-group case also leaves an uncancelled prime). Hence T is the unique full target. No exceptional complement supplies any pair gcd: for x and y this follows from the positive but deficient 2- and 3-adic valuation of C and the pair-specific prime support. For z=37, C is a unit modulo 37 and c=xy, with C/c=223/6 mod 37 equal to 1/6, not 1. Thus the repair labels are indispensable separately, and T is also indispensable. Regularity follows from cyclotomic multiplicity counts: singleton exception moduli are covered by T, pair moduli by T and the corresponding repair, and no modulus >1 divides all three. Every regular subcore retaining the three exceptions must retain all four divisor labels.

The first two N_i are genuine gaps. By coprime CRT the canonical fractional representation of N0/T in the b,c coordinates is 7/9+33/37 (one larger than N0/T); for N1/T in the a,c coordinates it is 31/32+36/37. These are the least nonnegative residue representatives, so no nonnegative integer combination represents the gaps. The remaining repair is represented by a,b by the displayed 49/76+1/3 formula. Thus there are exactly two deficient exceptional pairs, and the previous deep-repair theorem cannot apply for any choice of distinguished pair.

Select v0 and v1 as above. The first degrees are Q0=T+j N0-b-c, j=1,2. For j=1 use k=7 and for j=2 use k=20. Then
Q0-k*v2 is a multiple of 37,
because modulo 37, after cancelling xy, the rational differences j*223/9-1-k*223/228 are respectively 37*(313/684), 37*(134/171); their denominators are invertible modulo 37. Moreover
(Q0-k*v2-(T-a-b))/T = j*223/333-1/37-k*223/8436+1/x
is respectively 313/684+1/x and 134/171+1/x, strictly positive. The two-generator Frobenius bound for a,b now gives Q0-k*v2 in <a,b>. Hence both Q0 belong to <a,b,v2>.

For v1 we have m1=15 and l=3. Choose r=5 (j=2 in the reverse-rotation formula). The short second degree is 6*v1-a, and the long is 6*v1-a+N1. Since
6*v1/T=223/592=3/16+7/37,
the short degree is a nonnegative integer combination of a,c, with a-coordinate 3x/16-1 and c-coordinate 7. The long degree is a multiple of y and exceeds T-a-c (because (6*v1+N1)/T=1561/1184>1), so it too belongs to <a,c>. Both hypotheses of the general two-rotation theorem hold. This proves positivity for the infinite family.

The first member has C=203376, weights (333,22496,5472,912,67792,12711,5352), and cannot be reduced to six or fewer factors by removing divisor labels. It is not a scaling of the preceding one-deficiency family. All three pair lcms are full and two pairs fail C2.

## Exact diagnostic and remaining frontier

The [exact replay](../sims/two_gap_rotations_agent33.py) tests three family members, (R,S,U)=(5,2,1),(6,2,1),(5,3,1), using integer NumPy coefficient arrays with an explicit combinatorial overflow bound. It checks every subset for the four distinct transformed degree lists, all 30 shifted summands per instance, exact original coefficient symmetry and nonnegativity, minimal divisor core and two actual pair gaps. All 7,251,629 full coefficient comparisons pass. The proof does not depend on these finite calculations.

This is unbounded two-deficient-pair positivity under the rotation and augmented-semigroup hypotheses. It is not asserted that every two-deficient system admits a suitable rotation or that three deficient pairs are impossible. Overlapping repair configurations and arbitrary three-exception positivity remain open. Independent review and external priority pending; no verified-original count increment.
