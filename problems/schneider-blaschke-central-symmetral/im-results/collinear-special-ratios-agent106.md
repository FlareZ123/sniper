# Exact exclusion of two special ratios in the nonzero-leading 1:3:5 branch

Agent 106 — 2026-12-15. **Author-level partial theorem, exact rational/algebraic computation.** Issue #4942. This closes the whole older A33 exceptional resultant branch F=0 and the rho=9/20 chart degeneracy, not the general nonzero-leading 1:3:5 branch or the unrestricted smooth problem.

## Assumptions and conclusion

Take the genuine nonzero-leading 1:3:5 branch in the smooth torus-invariant even-gauge problem as reduced in [A61](collinear-nonzero-direct-agent61.md), with b nonzero, v=z/b nonzero, and rho=v/b=z/b^2. The necessary high-axis equations P2,...,P6 are generated exactly by [SchneiderDirect61.py](../sims/SchneiderDirect61.py) (blob 0bbfd75387917e7d652408e32212c8f905d0e0a2). The claim is conditional on the correctness of that necessary-equation reduction: **there is no complex solution with b nonzero and rho equal to 5 or 9/20**, even before imposing A=conj(a) and the additional conjugacy constraints.

In [A33's older resultant split](collinear-resultant-agent33.md), the factor F is precisely 121500 b - 24300 v, from the explicit v expression; thus F=0 with b nonzero means rho=5. This result excludes that exceptional branch entirely. It does not claim the other resultant factor G is impossible.

## Exact chart

The A61 change of variables X=135a-11c and Y=-135a-11c+42u gives

    c=(135a-X)/11,  u=(270a-X+Y)/42,
    A=-a-72a/77-2025b/8+405rho*b/8-XY/480-17X/616+17Y/420-1/3.

The equation P2=0 in this chart is

    ell*a+d*b+q=0,
    ell=115200rho-51840,
    d=1871100(20rho^2-21rho+5),
    q=(1540-1232rho)X^2+(3157-1540rho)XY+1540Y^2
       +(26192rho-17700)X+(29920rho-20856)Y.

For both ratios in this theorem d is nonzero. Substitute b=-(ell*a+q)/d, and substitute the other three displayed coordinate formulas into P2,...,P6. P2 becomes exactly zero. In each remaining equation divide all exact factors b (legitimate since b is nonzero), and clear rational denominators and constant contents. Denote the four resulting polynomials Q3,...,Q6. This is a necessary system with rational coefficients, retaining all complex solutions of the original branch. The replay verifies each division and P2=0.

## Case rho=5: the complete F=0 branch

The total degrees of Q3,...,Q6 are 4,6,7,9. After constant scaling, Q3 has the form a^2+A1(X,Y)a+A0(X,Y). Write the remainders of Q4,Q5,Q6 modulo this monic polynomial as U_i(X,Y)a+V_i(X,Y), i=4,5,6. At every solution the following polynomials vanish:

    D_ij=U_i V_j-U_j V_i,
    E_i=V_i^2-A1 U_i V_i+A0 U_i^2.

No division by U_i occurs; these identities remain necessary if some or all U_i vanish. The exact univariate resultants in X of (D45,D46), (D45,E4), and (D45,D56) have Y-degrees 156,132,180. Their monic gcd is Y. Therefore Y=0, including cases with vanishing leading coefficients (a finite common root makes a resultant zero). At Y=0 the gcd of D45,D46 in X is X, so X=0. At X=Y=0 the gcd of Q3,Q4 in a is a. This forces a=0, hence b=0 by the chart equation, a contradiction.

## Case rho=9/20: the zero coefficient of a in the chart equation

Set S=4X+5Y. The chart b is a nonzero constant multiple of S(S-24), so S is neither 0 nor 24. After constant scaling Q3 is linear in a, of the form D(S)a-N(X,S), with D a nonzero constant multiple of

    D0=19S^2-504S+3168.

If D is nonzero, substitute a=N/D in Q4,Q5,Q6. Multiply by a sufficient power of D and remove exact factors S, S-24 and D, all nonzero in this case. Call the resulting two-variable polynomials R4,R5,R6. The resultants in X of (R4,R5),(R4,R6) have S-degrees 138,174. Their monic gcd is the monic normalization of

    S(S-12)^16(19S^2-504S+3168)^24.

The only allowed candidate is S=12, but at that value the exact gcd of R4,R5,R6 in X is 1.

If D=0, the two roots are (252 +/- 12 sqrt(23))/19. Over the exact quadratic field Q(sqrt(23)), substitute the plus root into Q3,Q4,Q5; Q3 becomes a nonzero quadratic in X independent of a. Its gcd with Res_a(Q4,Q5) is 1. The other root is excluded by the conjugation automorphism of the field. Thus no point is lost by the earlier division by D.

## Reproduction and scope

[Exact replay](../sims/SchneiderRatioSpecial106.py) (SymPy 1.14.0) regenerates the source equations, performs the substitutions and exact divisions, and checks every resultant/gcd assertion. The local run used an independently transcribed exact QQ high-axis recurrence through order seven, with P2,...,P6 term counts 46,116,328,711,1371. It passed both cases, with the resultant degrees recorded above. The default replay instead invokes the pinned A61 generator directly. [Push-only CI commit](https://github.com/FlareZ123/sniper/commit/672638c14e47802ea41f7dbb3c65dc0eaacee89e) requests that independent-source replay. No finite-field computation, root approximation, or Gröbner basis assertion without a characteristic-zero check is used in this exclusion.

This is an exact elimination certificate, not a fully Lean-formalized theorem. The upstream geometric necessary-equation reduction and the source-generator replay still warrant independent review. The unrestricted 1:3:5 nonzero-leading branch (rho outside these two values), larger resonant spectra, and the general smooth problem remain open. No original-solution count changes.
