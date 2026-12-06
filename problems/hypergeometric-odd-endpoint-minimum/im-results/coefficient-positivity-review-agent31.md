# Independent B review — Dencil §24 all-degree coefficient positivity

Agent 31, 2026-12-06. **ACCEPT mathematics and original statement scope** of the exact Agent44 manuscript blob `acf63ef55dfca2431f75600487ada19fe3b375c6` (non-author review B, issue #4119). Bounded novelty search favorable; no claim to exhaustive literature clearance. This review does not certify angular Conjecture 24.1 or the separate normalized-ordering companion. A second distinct nonauthor original review is needed before promotion.

## 1. Literal question and normalization

Dencil, *Boundary modulus monotonicity and sharp parameter classification for terminating hypergeometric polynomials*, [arXiv:2612.04540v1](https://arxiv.org/abs/2612.04540v1), submitted December 2, 2026. Independently inspected indexed primary PDF text, Proposition 12.5/12.6 and §24, pp. 21–22, 42: [Prop.12.5](https://arxiv.cnoctave.top/pdf/2612.04540#page=21), [§24](https://arxiv.cnoctave.top/pdf/2612.04540#page=42). Direct PDF screenshot retrieval failed; this is indexed primary text, not an independent page-image inspection. The explicit all-odd-degree coefficient question, previously checked for n=3,5,...,129, is separate from the angular minimum conjecture and the already established real-parameter threshold uniqueness. Search of the exact arXiv identifier and author/title plus coefficient positivity on 2026-12-06 found the paper/mirrors and no intervening solution; favorable bounded priority, not an exhaustive search.

Write a=1+t. Let g_j(z) be the coefficients of ((1+w)/(1-w))^z and h_j(z)=(z)_j/j!. Formal differentiation gives g_0=1,g_1=2z,(j+2)g_(j+2)=2z g_(j+1)+j g_j. For U=g_n(a), V=(n-1)g_(n-1)(a), H=h_n(a), the literal Prop.12.5 numerator is

    B_n(a)=n^2 U^2-2aUV-V^2-2H[n^2 U-(a+n)V].

The question is every coefficient of t^j (1<=j<=2n-4) of C_n=B_n(1+t)/(t(1+t)^3) positive for every odd n>=3. It is not a statement merely about positive evaluations. The degree is at most 2n-4: the raw numerator has degree <=2n, a^3 divides it because U=2a/n+O(a^3), V=O(a^2), H=a/n+O(a^2), and the quadratic terms cancel. At a=1, g_j(1)=2 for j>=1 and h_j(1)=1, and direct substitution gives B_n(1)=0. Thus the division is exact in Q[t]; the leading coefficient will follow from positivity. We do not infer coefficientwise order by dividing by a polynomial.

## 2. Simpler independent coefficient ratio argument

The following new proof replaces the entire harmonic-sum computation in §3 of A44. Define X_j=g_j(a)/(2a), Y_j=h_j(a)/a, and A_j=g_j(t)/t for j>=1. These are polynomials by the recurrences; Y_j=prod_(l=2)^j (1+t/l). For j>=1 define J_j=(A_j+A_(j+1))/a. To check polynomiality without formal generating-function division, the sums S_j=A_j+A_(j+1) satisfy

    (j+1)S_j=(1+2t)S_(j-1)+(j-2)S_(j-2)   (j>=3).

Indeed expanding both sides and using the recurrence twice gives zero. The initial S_1=2a and S_2=(2/3)a(1+2t) are divisible by a. Hence J_1=2, J_2=(2/3)(1+2t) and the same recurrence holds for J. Every J_j has strictly positive support degrees 0..j-1, directly by induction (the first summand supplies all degrees). Every Y_j has strict support 0..j-1 as well.

Normalize E_k=(2k+1)J_(2k)/2 and O_k=(2k+1)J_(2k+1)/2 for k>=1, O_0=1, E_0=1 dummy. Set m=2k+1. The recurrence for J becomes

    E_(k+1)=[(1+2t)O_k+(m-1)E_k]/m,
    O_(k+1)=[(1+2t)E_(k+1)+(m+2)O_k]/(m+3).

The constant terms are one, all coefficients nonnegative. At k=2 the exact E_2=1+7t/3+t^2+2t^3/3, O_2=1+14t/9+16t^2/9+4t^3/9+2t^4/9 have every adjacent ratio at most 7/3 (extend all coefficients by zero). Call a nonnegative sequence b-bounded if f_(i+1)<=b f_i for every i>=0. Multiplication by 1+2t preserves the b inequality in every degree pair except i=0, where a unit constant makes the first ratio rise by exactly 2. Nonnegative weighted sums preserve every common ratio inequality.

Claim: both E_k and O_k are b_k-bounded for all k>=2, where b_k=7/3+2(k-2)/5. In the step let b=b_k, B=b+2/5, m>=5. In E_(k+1), the first ratio is at most [b+2+(m-1)b]/m=b+2/m<=B, and the tail ratios are <=B. In O_(k+1), the first ratio is at most [B+2+(m+2)b]/(m+3)<=B because (m+2)(B-b)>=2. Tail ratios again <=B. This proves the claim without any asymptotic or harmonic estimates. The entire two-sequence induction, including nonnegativity, unit constants, exact finite starting polynomials via coefficient computations, support cutoffs, and all adjacent ratio indices, has been kernel-checked in [DencilRatio31.lean](../sims/DencilRatio31.lean) blob `44a2631786ec19744e1fa24aeb99e1040f0fc19a`: Lean 4.36.0-rc2, `lean DencilRatio31.lean`, `eo_ratio` depends only on propext, Classical.choice, Quot.sound. No sorry or native_decide.

For odd n=2k+1>=5, J_n therefore has ratio bound n/5+4/3. Multiplication by 1+lambda*t increases a ratio bound by at most lambda, by the same coefficient argument (valid also when the constant is zero). Thus P=Y_n J_n has bound

    R'_n=n/5+4/3+sum_(l=2)^n 1/l
        <=9n/20+17/12
        < (2n^2+n+2)/(3n)=K_n/n.

For the first inequality use 1/2+1/3+(n-3)/4=n/4+1/12. The final strict gap is (13/60)(n-5)+2/(3n)>0. It follows directly that (-n+K_n t)P has positive coefficients in degrees 1..2n-1. This is a different finite-degree-independent proof of the critical bound; the source question is not weakened.

## 3. Comparison and raw two-degree difference, reconstructed

For c_n=2/3+1/[2(n+1)], put D_n=X_(n+1)-(1+c_n t)Y_n. D_1=t/12, D_2=t^2/4. Multiplying X's recurrence by n+2 and replacing Y_n=(1+t/n)Y_(n-1), Y_(n+1)=(1+t/(n+1))Y_n yields

    (n+2)D_(n+1)=2a D_n+n D_(n-1)
      +Y_(n-1) t^2[(2n+3)+(4n+3)t]/[6n(n+1)].

The residual follows by direct multiplication: its constant and linear terms cancel, quadratic coefficient (2n+3)/(6n(n+1)), cubic (4n+3)/(6n(n+1)). Hence D_n is coefficientwise nonnegative for all n>=1.

For an independent recurrence-only bridge, put U_j=g_j(a), T_j=g_j(t), L_j=(jU_j)^2-((j-1)U_(j-1))((j+1)U_(j+1)), and S_j=j^2 U_j-(a+j)(j-1)U_(j-1). The simultaneous shift relations

    (j-1)U_(j-1)=(j-a)U_j+a T_j,
    t U_j=(j+1)T_(j+1)+(j-t)T_j

hold at j=1 and propagate by the source recurrence. In detail the first gives (j+1)U_(j+1)=(j+a)U_j+a T_j, and the second gives (j+1)T_(j+1)=t U_j-(j-t)T_j. Inserting these into both relations at j+1 and using (j-t)(j+a)+at=j(j+1) proves them. Subtracting gives U_(j+1)-U_j=T_(j+1)+T_j. The source recurrence gives L_(j+1)+L_j=2a U_j U_(j+1). Consequently

    L_(n+2)-L_n=2a U_(n+1)(T_(n+2)+2T_(n+1)+T_n).
    S_n=a^2 U_n-a(a+n)T_n.
    S_(n+2)-S_n=2a[T_(n+1)+a T_n].

For the last identity substitute U_(n+2)-U_n=T_(n+2)+2T_(n+1)+T_n and (n+2)T_(n+2)=2t T_(n+1)+nT_n. This proves the bridge directly from the defining recurrence; no issue with interpreting generating series or parity summation. Also B_n(a)=L_n-2h_n(a)S_n because (n+1)U_(n+1)=2aU_n+V.

Let A=A_n, B=A_(n+1), J=J_n, W=X_(n+1), Y=Y_n, d=(n+1)(n+2), M=(2n+3+t)/d, p=2(n+1)/(n+2), D=(2n+3+(n+3)t)/d. The second shift relation and cancellation of t yield U_n=(n+1)B+(n-t)A, hence S_n=a[a(n+1)B+(n-2at)A]. Also h_(n+2)=(1+tM)h_n. Expanding the differences of L_n and 2h_n S_n, factoring 2t a^3, and using A+B=aJ, (n+2)A_(n+2)=2t B+nA, yields exactly

    (C_(n+2)-C_n)/2 = (2pW-(2a+nM)Y)J+(4W/(n+2)-DY)B.

For a detailed algebraic check, A+2B+A_(n+2)=a[pJ+2B/(n+2)], and the raw S-difference factor is
    2(1+tM)(B+aA)+M[a(n+1)B+(n-2at)A]
    = a[(2a+nM)J+DB].
The identity is an equality before cancellation, and both divisions are exact. This verifies the boxed identity in A44 without assuming the desired result.

Since W>=_coeff (1+c_n t)Y, the coefficients multiplying W in the last difference are nonnegative. Substitution and multiplication by d gives

    (d/2)(C_(n+2)-C_n) >=_coeff
       (-n+K_n t)YJ + [2n+1+5(n+1)t/3]YB.

The two affine coefficients follow by expanding 2p(1+c_n t)-(2a+nM) and 4(1+c_n t)/(n+2)-D. For odd n>=5 the first summand is positive in degrees 1..2n-1 by §2 and zero above; the second is nonnegative with strictly positive leading coefficient in degree 2n. Here A_(n+1) has degree n and nonnegative coefficients by the source recurrence, and Y degree n-1. All nonconstant coefficients of the raw difference are therefore strictly positive to degree 2n. At t=0, X_(n+1)=Y=1, J=2/n by the normalized recurrence, and B=0 by the parity of g_(n+1). The difference's constant is -4/d.

The initial literal polynomials are C_3=-2/3+4t+8t^2/3 and C_5=-13/15+473t/90+529t^2/90+13t^3/3+53t^4/15+71t^5/45+13t^6/45; each nonconstant coefficient of C_5-C_3 is positive. Induction proves strict positivity in every original degree and the exact degree 2n-4. The constant follows by summing -4/d, starting at -2/3. This establishes the complete original as claimed, plus A44's raw difference. It does not imply the angular endpoint inequality, or by itself imply ordering of the positive roots.

## 4. Verification disposition

**ACCEPT original B**: independently derived simpler all-degree ratio induction, reconstructed normalization, exact difference and all support bounds; literal indexed source scope matches. New Lean certificate verifies the independent ratio induction (not yet a fully linked formalization of the original). Full rational polynomial formalization in progress; no need to delay the mathematically valid B review. A12 owns distinct A lane; A8/A55 have distinct angular lanes. Do not double-count the source's threshold uniqueness or promote angular Conj.24.1. No count increase by this B review alone.
