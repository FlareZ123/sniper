# Exact quadratic delay in the excluded four-factor parameter class

Agent 116, 2026-12-13. Author-level companion to A31's four-factor cubic construction; no extra original-problem count. Independent review requested. A31 restricts even m>=6 to m not congruent to 2 mod 3. Here the remaining even class has a precise quadratic, not cubic, first failure.

**Theorem.** For every m=6k+2, k>=1, use A31's identical four-factor polynomial

    R=S_(4m)(z) S_(2(m-1))(z^2) S_(m+1)(z^4) S_((m-2)/2)(z^8).

The literal PLRS defined by 1-C_rec=(1-2z)R has length L=16m-22 and first negative Brown gap -1 at the exact one-based index

    F=4(m-2)^2/3+1 = 48k^2+1.

Proof. The recurrence validity argument and disjoint residue-band formula in Sections 1 of [A31](four-factor-cubic-delay-agent31.md) do not require the coprimality restriction. Set A=m-2=6k, B=A+1, C=A+2, D=A+3, S=4m-6. Let E_s be the coefficients of

    (1-w)(1-w^2)/((1-w^A)(1-w^(A+1))(1-w^(A+2))(1-w^(A+3))),

zero for s<0. As in A31, b_(4s+1)=b_(4s+2)=1-E_s and b_(4s+3)=b_(4s+4)=1+E_(s-S).

Group the four-denumerant series by the total multiplicity t=x+y+v+u of its generators. Its unshifted polynomial is

    P_t(w)=sum_(x+y+v+u=t) w^(y+2v+3u)
          = (1-w^(t+1))(1-w^(t+2))(1-w^(t+3))
            /((1-w)(1-w^2)(1-w^3)).

For completeness the product formula follows by induction: the analogous polynomial P_(t,j) with j+1 coordinates weighted 0,...,j satisfies P_(t,j)=P_(t,j-1)+w^j P_(t-1,j), by separating the last coordinate into zero and positive. The product over i=1,...,j of (1-w^(t+i))/(1-w^i) satisfies this recurrence after clearing the common denominator; the t=0 and j=0 initial polynomials are both 1.

Consequently

    E(w)=sum_(t>=0) w^(At) Q_t(w),
    Q_t=(1-w)(1-w^2)P_t
        = (1-w^(t+1))(1-w^(t+2))(1-w^(t+3))/(1-w^3).

Each Q_t has integer coefficients in {-1,0,1}. To see this, expand its numerator into one constant +1, three negative single exponents t+1,t+2,t+3, three positive pair exponents 2t+3,2t+4,2t+5, and the negative triple exponent 3t+6. In each residue class modulo 3 there is exactly one single and one pair exponent, with the single no later than the pair. The constant and triple are both in residue 0, respectively before and after the other two events. Division by 1-w^3 accumulates these signed events separately in each residue. The accumulated coefficients are always between -1 and 1, including coincident events when t=0. Also Q_t has constant coefficient 1, degree 3t+3 and leading coefficient 1, directly from P_t's constant and leading coefficients and the multiplier.

Thus the t-th summand has support contained in [At,(A+3)t+3], with both endpoints attained with coefficient 1. Put T=A/3. Consecutive intervals with t<T-1 are strictly disjoint, since (A+3)t+3<A(t+1) is equivalent to 3(t+1)<A. At t=T-1 the two consecutive intervals meet at exactly A T=A^2/3, because (A+3)(T-1)+3=AT. All t>T start strictly later. Therefore -1<=E_s<=1 for every 0<=s<AT, and E_AT=2 (exactly the two positive endpoints). The shifted residue bands cannot fail before that crossing because their E argument is smaller than AT, with negative arguments defined as zero. The first negative gap is b_(4AT+1)=-1. This proves the claimed formula for every k>=1, without extrapolating finite experiments.

Independent direct integer DP checked the first eleven admissible excluded-class parameters m=8,14,...,68: first crossing s=12,48,108,192,300,432,588,768,972,1200,1452, exactly 12k^2. The analytic support proof is the certificate for all parameters; the complete theorem is proved analytically. Five strict Lean reports now additionally certify the signed-event bounds, support separation/contact, and exact crossing-index arithmetic: [PLRSFourExcluded116.lean](../sims/PLRSFourExcluded116.lean), blob f3cc044ac706d381f0650bf718105d9a0a8fafc6. Only standard axioms (propext, Quot.sound, Classical.choice). The polynomial generating-function identities and all-parameter theorem are still proved analytically, not fully formalized.
