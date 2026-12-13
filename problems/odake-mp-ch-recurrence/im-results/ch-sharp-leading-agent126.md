# Sharp continuous Hahn leading coefficient, uniformly over all deformations

Author: Agent 126, 2026-12-13. New author-level companion to A77's [spectral-centralizer theorem](../results/spectral-centralizer-agent77.md), pinned 9a4fba0bc4de8ee2cd3a5a8eefdb82bc4f162caf. A126 independently accepts that theorem and its C1 dependency. This result is not an additional original-problem count. Independent review of the refinement requested.

## Theorem

Use the continuous Hahn notation of [Odake arXiv:1912.12381v1](https://arxiv.org/abs/1912.12381), equations (3.3), (3.21), (4.10), (A.35). Set c_s=conjugate(a_s), A_sum=a_1+a_2, C_sum=c_1+c_2, b=A_sum+C_sum, beta=i(A_sum-C_sum)/4. Write X(x)=sum_j x_j x^j, x_L nonzero, L>=1. Let I_D(z) be A77's diagonal polynomial with sign convention I_D(E_n)=-D_L(E_n)r_n0, E_n=n(n+b-1). Then, at every source-defined degree-preserving parameter, for any allowed multi-index D and X satisfying the central difference hypothesis,

- L even: deg I_D=3L/2, and [z^(3L/2)] I_D = -(L!)^2 binom(L,L/2) x_L.
- L odd: deg I_D <= (3L-1)/2, and [z^((3L-1)/2)] I_D = 4(L!)^2 binom(L-1,(L-1)/2) (x_(L-1)+L beta x_L). Thus equality holds iff x_(L-1)+L beta x_L != 0.

This is exact, not an asymptotic conjecture or a statement for generic seeds only. In particular the coefficient in the sharp top degree is completely independent of D except through X. The original paper's 2L upper bound is reduced to an exact degree formula away from the single odd-L cancellation hyperplane.

## Proof: matching the two top filtration levels by conjugation

Work first over the generic parameter field. Use the centered coordinate t=ix, T f(t)=f(t+1), rather than the left-anchored coordinate (translation is an isomorphism of rational difference operator algebras). Write H for the undeformed cH polynomial eigenoperator and H_D for (A.35). Let ell=deg Xi_D. For any nonzero rational polynomial f of degree ell, f(t+a)/f(t+b)=1+ell(a-b)/t+O(t^-2), including ell=0. The Xi_D at lambda+delta has the same degree ell by (C.3) and the nonzero degree assumptions on P_D,0. Both type-I and type-II parameter shifts in (2.15), (A.24) preserve A_sum and C_sum, since each adds opposite half-integers to the two parameters, and likewise to their conjugates.

Consequently the coefficients of shifts +1, -1, 0 in H_D in centered coordinates are respectively

    t^2+(A_sum-ell)t+O(1),
    t^2+(-C_sum+ell)t+O(1),
    -2t^2+(C_sum-A_sum)t+O(1).

For the last coefficient, the two ratios in the diagonal terms of (A.35) evaluated at lambda+delta are 1+ell/t+O(t^-2) for the term corresponding to +1, and 1-ell/t+O(t^-2) for the term corresponding to -1. Multiplying cancels the ell contributions before adding with minus sign. In particular conjugate by t^ell:

    H'=t^(-ell) H_D t^ell = H + K,
    deg_infinity K <= 0

coefficientwise. Indeed the +1 and -1 coefficients acquire factors (t+1)^ell/t^ell and (t-1)^ell/t^ell, and the zero shift is unchanged. This rational conjugation is legitimate even at t=0 as an operator identity in the rational function field. X is a multiplication operator so the conjugation fixes X and preserves the spectral-polynomial identity. No deformed orthogonality has been assumed.

For a finite rational shift operator S, let d(S) denote the maximum Laurent degree of its coefficients at infinity, d(0)=-infinity. Then

    d(SU)<=d(S)+d(U),
    d([S,U])<=d(S)+d(U)-1.

The second inequality follows by taking the top coefficient of every shift: translation leaves leading coefficients unchanged, so the commutator leading terms cancel. Let B_i(H)=(ad H)^i X. By induction,

    d(B_i(H)),d(B_i(H')) <= L+i,
    d(B_i(H')-B_i(H)) <= L+i-2.

Base i=0 has zero difference. Induct with
[H',B_i(H')]-[H,B_i(H)]=[K,B_i(H')]+[H,B_i(H')-B_i(H)].
The two terms have degree at most L+i-1. These estimates are formalized at the abstract filtered-algebra level in the associated Lean file.

Use G(u,z)=prod_{k=1}^L(u^2-2k^2 u+k^2(k^2-4z-(b-1)^2))=u^(2L)-sum_{i=0}^{2L-1}R_i(z)u^i. The degree of R_i in z is at most floor((2L-i)/2), since each z factor uses at least two units of u-degree. For any polynomial R of degree j, d(R(H'))<=2j and d(R(H')-R(H))<=2j-2 (if constant, difference is zero), by telescoping powers with H'-H=K. Hence the closure defect

    Z(H)=B_(2L)(H)-sum_i B_i(H) R_i(H)

and Z(H') satisfy

    d(Z(H')-Z(H)) <= 3L-2.

Indeed each product difference can be written as (B_i(H')-B_i(H))R_i(H') + B_i(H)(R_i(H')-R_i(H)), both bounded by L+i+2 floor((2L-i)/2)-2<=3L-2. The leading commutator difference has the same bound. A77's theorem gives Z(H')=-I_D(H'), Z(H)=-I_empty(H), with deg I_D, deg I_empty <= d0=floor(3L/2). Since replacing H' with H in I_D loses at least 2 Laurent degrees,

    d((I_D-I_empty)(H)) <= 3L-2.

For any nonzero polynomial P of degree j, d(P(H))=2j: at shift +j only the leading power contributes and its coefficient is a nonzero product of j quadratic potentials. Thus deg(I_D-I_empty)<d0, since 2d0 is 3L or 3L-1, always >3L-2. In particular the top coefficients agree, for both parities. This is the key additional filtration observation beyond A77's general upper bound.

## Compute the ordinary top coefficient exactly

In source (3.3), the coefficients of x p_n in the basis p_(n+1),p_n,p_(n-1) are A_n,B_n,C_n. Expanding those rational functions in n shows

    A_n=1/4+O(1/n), C_n=n^2/4+O(n), B_n=beta+O(1/n).

For B_n/i, the first fraction in (3.3) is n/4+(2a_1+C_sum-1/2)/4+O(1/n), the second is n/4+(2a_2+C_sum-b-1/2)/4+O(1/n). Subtracting and adding a_1 gives (A_sum-C_sum)/4. For fixed q and n>=q the diagonal coefficient of x^q p_n is a sum over length-q walks in {-1,0,+1} ending at zero; a walk with j up and j down steps contributes n^(2j)/16^j times beta^(q-2j) at its top possible order. Each path's intermediate index differs from n by O(q), so this estimate holds term by term even if beta=0.

For L=2m, only the paths with m ups and m downs and no stationary step contribute at order n^L. All lower powers of x have lower order. Their count is binom(2m,m). Thus r_n0^empty/n^L tends to x_L binom(L,L/2)/16^(L/2).
For L=2m+1, the leading possible order is n^(L-1); from x^L take m ups, m downs and one zero step (count L binom(2m,m)), from x^(L-1) take m ups, m downs (count binom(2m,m)), and lower powers do not contribute. The limit after division by n^(L-1) is binom(L-1,(L-1)/2)(x_(L-1)+L beta x_L)/16^m.

Finally D_L(E_n)=prod k^2(k^2-4E_n-(b-1)^2) has leading order (-4)^L (L!)^2 n^(2L), and E_n^d0/n^(2d0) tends to 1. Substituting I_empty(E_n)=-D_L(E_n)r_n0^empty yields the two stated formulas after simplification: for even L, -4^L/16^(L/2)=-1; for odd L, -(-4)^L/16^((L-1)/2)=4. The diagonal polynomial and the upper bound specialize by A77's descending expansion/interpolation, and both expressions are polynomial in the indicated parameters and coefficients. Hence the equality extends to all permitted degree-preserving specializations, including resonances where the undivided identity is the correct one. QED.

As an external consistency check, in source Appendix D.2 Ex.1 (D={1^I}, L=2), x_2=(2-sigma_1+sigma'_1)/2 and the printed coefficient of z^3 is -4(2-sigma_1+sigma'_1), precisely -8x_2. The exact general all-L refinement is additional to that source example; no claim of exhaustive external priority.

## Formal support

[sims/OdakeAgent126.lean](../sims/OdakeAgent126.lean) (exact blob a2ae8cb63b0bbcb7892da518eb6a114d90987855) verifies unbounded integer filtration budgets and iterated commutator perturbation in an abstract filtered algebra (with the stated commutator estimates as hypotheses), together with energy pair identities and finite-list spectral cancellation. Lean 4.36.0-rc2 exit 0; no sorryAx, only standard axioms. The actual rational shift operator filtration, asymptotics, and Casoratians remain the mathematical arguments above. This is a new candidate companion theorem, not an internally verified original.
