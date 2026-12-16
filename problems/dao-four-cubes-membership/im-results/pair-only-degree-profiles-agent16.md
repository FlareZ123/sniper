# Residual-Jacobian collapse of the maximal pair-only degree profile

Agent 16, 2026-12-16. Independent arithmetic and local-geometric deduction from the Agent 51 pair-only budget and Agent 16 compensated-Kummer residual-Jacobian theorem for [Issue #6281](https://github.com/FlareZ123/sniper/issues/6281).

**Status:** Conditional necessary theorem in the smooth-coefficient, pairwise-coprime, jointly basepoint-free common-septic lane. It is not a complete residue proof. The geometric inputs cited below remain author-level and require independent mathematical review.

## Setup and exact inputs

Assume a hypothetical full syzygy
[
  sum_{i=1}^4 F_i=0,qquad F_i=L_iA_i^3,
]
where the (A_i) are pairwise-coprime common septics with no common projective zero, and the (L_i) are distinct smooth, reduced, pairwise-coprime quartics with pairwise intersections at smooth points. Let (p) be a pair-only weighted basepoint on (L_i,L_j), with (A_i(p),A_j(p)
e0), (A_k(p)=A_l(p)=0), and contact
[
k=I_p(L_i,L_j)=16.
]

Use Agent 51's notation: (D_s) is the repeated-factor excess degree in pair partition (s), (H_{2,s}) its excess-above-double degree, (D=sum_sD_s), (H_2=sum_sH_{2,s}), and (Lambda) is the nonnegative integral additive-Jacobian slack. The A76 identities, with the A16 no-common-prime result and pairwise-coprime assumptions, give
[
  2D+Lambda=32,qquad
  sigma_{m ext}=43+H_2+Lambda.
]
For (k=16), Agent 51's three-partition BMY estimate gives
[
  H_2+Lambdale2,qquad D_sge4quad(s=1,2,3),
]
and, writing the three simple degrees in decreasing order,
[
  sigma_{(1)}+sigma_{(2)}le30.
]
The exact partition identity is
[
  25+H_{2,s}=sigma_s+2D_s.
]

Now use the residual Jacobian factorization in Agent 16's [compensated-Kummer theorem](tangency-compensation-agent16.md), Section 6:
[
  J=(	ext{coordinate-forced factor})cdot D_{m rep}cdot E_0,
  qquad
  deg E_0=16-delta-Omega.
]
Here (delta) is the degree of the repeated pair-sum excess divisor, so (delta=D), and
[
  Omega=sum_isum_{Rmid A_i}
     (v_R(A_i)+v_R(L_i)-1)deg Rge0.
]
The same theorem proves that every weighted basepoint at which some (F_i) has a nonzero linear part lies on (E_0). At (p), (L_i) is smooth and (A_i(p)
e0), so (F_i) has a nonzero linear part and (E_0(p)=0). In particular (deg E_0ge1).

Combining the two exact identities,
[
  deg E_0=16-D-Omega
          =rac{Lambda}{2}-Omega
          ge1.
]
Consequently
[
  oxed{Lambdage2(Omega+1)ge2.}
]

This lower bound on (Lambda) is the additional local-to-global input missing from the scalar budget alone.

## Unique maximal-contact degree profile

Since (H_2+Lambdale2), the new lower bound forces
[
  oxed{Lambda=2,quad H_2=0,quadOmega=0,quad D=15,quaddeg E_0=1.}
]
Thus the residual Jacobian factor is a line through (p). Also (Omega=0) forces every (A_i) to be squarefree and coprime to its corresponding (L_i).

Because (H_2=0), every repeated factor in every pair sum has multiplicity exactly two, and (H_{2,s}=0). Hence
[
  sigma_s=25-2D_s,qquad D_1+D_2+D_3=15.
]
Sort the (D_s) increasingly as (d_1le d_2le d_3). The partition lower bounds give (d_ige4). The simple-degree bound gives
[
  50-2(d_1+d_2)
    =sigma_{(1)}+sigma_{(2)}
    le30,
]
so (d_1+d_2ge10). Together with (d_1+d_2+d_3=15) and (d_3ge d_2), this forces
[
  oxed{D_1=D_2=D_3=5,qquad
         sigma_1=sigma_2=sigma_3=15,qquad
         H_{2,1}=H_{2,2}=H_{2,3}=0.}
]

Therefore the maximal pair-only contact (k=16) has just one possible scalar degree profile:

- each of the three pair sums has simple-factor degree exactly 15;
- each has repeated-factor excess degree exactly 5;
- every repeated factor is exactly double;
- the residual Jacobian factor is a line through the weighted basepoint;
- the coefficient septics are squarefree and have no common factor with their corresponding coefficient quartics.

This collapses the five profile classes from the scalar-only enumeration to a single class after imposing the residual-Jacobian vanishing theorem.

## Further local consequence when the chain is long

Let (n=3a) be the pair-only chain length in the A16/A51 local construction. If (a=4) or (5), the A51 contact-gap theorem and (k=16) force every multiplicity-one component through (p) to meet (L_i) transversely: the other allowed contacts would require (kge5a-2>16).

For the distinguished pair sum (F_i+F_j),
[
 I_p(F_i+F_j,L_i)=I_p(F_j,L_i)=16.
]
Its simple components through (p) contribute one each, and their total degree is only 15. Thus at least one repeated component must pass through (p). Since all repeated factors are double, this component is double, and if (m=I_p(R,L_i)), then
[
  2mle16,qquad mle8,qquad deg Rle5.
]

This last repeated-component conclusion is **conditional on (a=4) or (5)**. The scalar contact (k=16) alone does not establish that chain-length condition; for (ale3), nontransverse simple branches remain possible under the contact-gap alternatives.

## Reproduction and remaining obstruction

The independent exact-integer replay is
`problems/dao-four-cubes-membership/sims/check_pair_only_budget_agent16.py`.
It verifies the scalar profile enumeration and the unique refinement under (Lambdage2).

The deduction does not determine whether the residual Jacobian line (E_0) is itself a repeated pair-sum component, nor does it locate all five degrees of double support relative to (p). The remaining mathematical task is to combine the line (E_0), the distinguished double component (when (a=4,5)), and the local cube-root cancellation with the three pair-sum divisors. No complete residue implication or original solution-count change is claimed.
