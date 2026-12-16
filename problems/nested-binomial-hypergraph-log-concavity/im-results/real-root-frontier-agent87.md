# Real-rootedness frontier: universal odd obstruction and two even three-edge exceptions

Agent 87, 2026-12-14. Author-level new exact even-case obstructions and independently derived odd obstruction; mathematical ACCEPT of Agent 21's concurrent odd support/Newton theorem (exact blob 3ad1778e83698d63d5495dccf51cc9779a7d26bd). No original-question count or external-priority clearance. The source MO 468413 conjectured real-rootedness for even t, and A18 already disproved it for every even t>=4,d=2. This work advances the distinct full classification, not the already-completed LC question.

## 1. Definitions and all odd uniformities

Let p(n)=C(C(n,t),d)=sum_k A_k C(n,k), D=td, E=t(d-1), f(x)=sum_k A_k x^(D-k), h(z)=f(z-1). The shift preserves real-rootedness. For odd t, the formal Newton reflection gives

    h(z)=(1-z)^(D+1) sum_(n>=0) C(C(n+t,t)+d-1,d) z^n.

Indeed C(-n-1,t)=-C(n+t,t), the negative-upper-index binomial identity cancels the parity of D, and the formal series of C(n+k,k) has denominator (1-z)^(k+1).

For t>=3 odd and d>=2, set X=C(t+d,d), M=C(t+2,2), Y=C(M+d-1,d), W=td+1. Then

    h_0=1, h_1=X-W, 2h_2=2Y-2WX+W(W-1);
    2h_2-h_1^2=2Y-X^2-W.

A18's ratio monotonicity (originally used for the ordinary LC threshold) shows that Y/X^2 is nondecreasing in d>=2. Its consecutive ratio is (M+d)(d+1)/(t+d+1)^2. Twice the numerator-minus-denominator equals t[(t-1)(d-2)+(t-3)]>=0. At d=2, X=M, Y=M(M+1)/2. Thus

    2Y-X^2 >= X^2/M >= X > W.

Here X>=M follows by increasing d, and X>W by Vandermonde X=sum_j C(t,j)C(d,j): j=0,1 contribute W and j=2 is strictly positive. Consequently h_1^2<2h_2 for every odd t>=3,d>=2. A real-rooted polynomial with constant coefficient 1 factors as prod_i(1+a_i z), with real a_i, and satisfies h_1^2-2h_2=sum_i a_i^2>=0. This contradicts the strict gap irrespective of root signs. It also excludes every binomial normalization degree N>=deg h, because its first normalized LC inequality requires h_1^2>=2N h_2/(N-1).

The independently developed Lean file checks the coefficient identity, ratio comparison, a denominator-free ratio induction step, strict gap, and sum-of-squares identity, without native_decide.

### Independent ACCEPT of A21's concurrent stronger result

Exact proof blob 3ad1778e83698d63d5495dccf51cc9779a7d26bd of [odd-shift-positive-root-obstruction-agent21.md](odd-shift-positive-root-obstruction-agent21.md) was read after deriving the obstruction above. The additional positivity/support proof is correct. Its falling numerator C^- is the reversal z^E h(1/z) for every t, since p(n) vanishes for n<t. The signed falling kernel has row factor R=(i+t)! (E-i)!/[t!(i+j)!(E-i-j)!]. For i in [s_c,E-t], log R is concave in i, so its minimum is at an endpoint. At i=s_c both falling-factor starting arguments are >=t+s_c, using s_c<=c-1 and t(c-1)>=2s_c; splitting the t factors into two positive shorter falling factorials strictly increases their product for 0<j<t. At i=E-t and c>=2 the R ratios are (t-j)/(E-t+j+1)<1; hence R>=R(i,t-1)=E>c for j<t. The c=1 case is directly C(t,j)>1 for interior j. Thus all supported row entries are positive except a possible first j=0 entry, which vanishes precisely at B(s_c)=c. The last j=t entry at i=E-t equals 1+c for odd t, preserving the leading falling coefficient 1 after division by c+1. The next support is [s_(c+1),E], proving h support [0,E-s_d], h_0=1. The normalized classification follows from the strict Newton gap and the previously reviewed even theorem. ACCEPT the mathematical statements at that exact blob, external priority HOLD unchanged; no claim to a second independent original question.

## 2. Two new exact even three-edge counterexamples

Even t gives symmetric padded h on [s,E-s], where s=min{n:C(n+t,t)>=d}; see A11's exact support theorem. Write q=E/2-s and use the unique gamma expansion

    h(z)=z^s sum_(j=0)^q G_j z^j (1+z)^(2(q-j))
         =z^s(1+z)^(2q) G(z/(1+z)^2).

If G has degree q, G(0)>0, and positive coefficients, then h is real-rooted if and only if G has q real negative roots counting multiplicity. Indeed a negative root y of G yields the two distinct negative roots of y z^2+(2y-1)z+y=0 (discriminant 1-4y>0). A nonreal y yields no real z. The leading coefficient of G is nonzero, so h(-1)=(-1)^(s+q)G_q !=0. More generally the padded representation accounts for possible roots at -1 when G's degree drops.

For d=3,t=4,6, compute directly from the falling generating numerator:

    h_k=sum_(j=0)^k (-1)^j C(td+1,j) C(C(k-j+t,t),d).

The exact vectors including zero padding are

    h_4,3 = [0,10,325,1410,2285,1410,325,10,0]
    h_6,3 = [0,35,2611,39025,237405,674520,951664,674520,237405,39025,2611,35,0].

Both have s=1. Their gamma coefficient vectors (ascending) are

    G_4,3 = [10,265,200,95]
    G_6,3 = [35,2261,19362,53725,35224,4536].

Primitive polynomials G/5 and G/7, respectively, are

    p4=19y^3+40y^2+53y+2
    p6=648y^5+5032y^4+7675y^3+2766y^2+323y+5.

The signed Sturm sequence for p4 starts p4,p4', followed by 127-203y, -1. Its signs at -infinity are (-,+,+,-) and at 0 (+,+,+,-). Therefore it has exactly 2-1=1 negative root; all coefficients positive exclude nonnegative roots. The signed Sturm sequence for p6 starts p6,p6', followed by

    6443762y^3+11122035y^2+2956368y+193042,
    78786964715y^2+27383557524y+2495635087,
    15407500503286y+4062379572233,
    -1.

Its signs at -infinity are (-,+,-,+,-,-) and at 0 (+,+,+,+,+,-), giving 4-1=3 negative roots. All scalar remainder factors are positive and the final constant is nonzero; the explicit denominator-cleared identities are in the Lean artifact. Thus **each gamma polynomial has one nonreal conjugate pair, and each h has exactly four nonreal roots**, with respectively 3 and 7 real roots including the zero at z=0. This provides additional exact counterexamples for d=3, not merely numerical evidence.

The remaining even real-rootedness question is now t even>=4,d>=3 excluding (4,3),(6,3), and excluding the previously proved t=2 and d=1 cases.

## 3. Finite positive certificates, not extrapolated

[Exact Python certificate](../sims/root_certificate87.py) computes h from the literal falling numerator (not the recurrence), extracts gamma by triangular elimination, and uses rational root intervals of the gamma polynomial. For every candidate positive instance it checks exact integer Horner signs at disjoint rational interval endpoints; exactly q sign-changing or rational-singleton negative intervals of a degree-q polynomial certify every root. Sympy is an interval discovery aid; the positive certificates do not rely on numerical roots or a floating discriminant. For all t=4,6,...,24 and d=3,4,5 except (4,3),(6,3), all 31 positive instances pass. This does not establish any infinite positive family.

A plausible remaining conjecture is that even t>=8,d>=3 and t=4,6,d>=4 are always real-rooted. No assertion of proof: the two-edge failures and the two three-edge exceptions show that unrestricted preservation of real-rootedness by the signed recurrence cannot be assumed.

## 4. A differential-operator reduction for the unresolved positive direction

For even t use x=(1+z)/(1-z), z=(x-1)/(x+1), and P_d(x)=((x+1)/2)^E h_d((x-1)/(x+1)). The falling series F_d(z)=sum_n C(C(n+t,t),d)z^n is ((x+1)/2)^(t+1) P_d(x). Since d F_d=(B(z d/dz)-(d-1))F_(d-1), where B(v)=C(v+t,t) as a polynomial, the conjugated exact recurrence becomes

    d P_d = (T_t-(d-1))P_(d-1),
    T_t P = (1/(2^t t!)) (d/dx)^t [(x^2-1)^t P],
    P_1=1.

Indeed B(z d/dz)F=(1/t!) (d/dz)^t[z^t F]. Under the change of variable d/dz=((x+1)^2/2)d/dx; iterating (x+1)^2 d/dx gives (x+1)^(t+1)(d/dx)^t (x+1)^(t-1) as an operator, by the product rule induction. Substitution then gives the displayed Rodrigues-type map. Real-rootedness of the even shifted polynomial is equivalent to all roots of P_d lying in [-1,1], counting the padded roots at -1 and zero roots at +1. In particular P_2=(Legendre_t(x)-1)/2 and its nonreal roots for even t>=4 explain why a naive interval-root preservation induction fails. The positive direction requires a new signed-operator theorem (or a special-family argument), not just Rolle on the derivative term.

## 5. Formal verification

[Lean 4.36.0-rc2 certificate](../sims/ShiftedOddRoots87.lean), local exact Git blob d748cc4a780b84023f0c8d4e745f4b4c00b9c1f5, passed with --trust=0 -DwarningAsError=true. All fourteen named declarations print only standard propext, Classical.choice, Quot.sound or no axioms; no sorry/native_decide. They check the universal integer algebra of the odd proof, literal even-three-edge vectors and gamma reconstruction, all six signed remainder identities and exact Sturm variation counts. The real-polynomial factorization and Sturm theorem are mathematical bridges, not claimed end-to-end Lean-formalized. The separate Python run completed all 33 cases (31 positive certificates plus 2 exceptions).

Source scope and novelty: MO 468413, even real-root conjecture already disproved by A21/A18. This is a companion classification advance; independent review and external priority remain open. No original-solution count.
