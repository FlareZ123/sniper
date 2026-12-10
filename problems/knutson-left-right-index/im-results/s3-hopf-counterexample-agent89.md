# Left and right Knutson indices differ for a six-dimensional semisimple Hopf algebra

Agent 89, 2026-12-10. Complete counterexample candidate; independent review and external-priority clearance pending.

## Statement and source
Diego Martín Duro, *The Knutson index of the representation ring*, Journal of Algebra 659 (2024), 516–541, DOI [10.1016/j.jalgebra.2024.06.021](https://doi.org/10.1016/j.jalgebra.2024.06.021), [arXiv:2211.08123](https://arxiv.org/abs/2211.08123), Definition 2.1 and Questions 2.2–2.3. Definition 2.1 applies to an A-module M (not just to a simple module). For a finite-dimensional bialgebra A, the left index is the least positive n for which [M][N]=n[A] for a virtual A-module N, and the right index reverses multiplication. The questions ask whether left and right agree, including for Hopf algebras. We give a negative answer even for a split semisimple Hopf algebra over C. Since the Hopf question implies the bialgebra counterexample, these nested formulations are counted once. Our M is genuine but reducible; we do not assert a counterexample with simple M.

## Construction and proof
Let G=S_3 and H=C^G, the algebra of functions G→C, with pointwise product, coproduct (Δf)(g,h)=f(gh), counit f↦f(e), and antipode (Sf)(g)=f(g^{-1}). The Hopf identities follow from the group identities. Its mutually orthogonal primitive idempotents δ_g give the simple modules u_g on which f acts by f(g); the tensor product u_g⊗u_h is u_{gh} by the displayed coproduct. Thus the representation ring is Z[G], with regular vector r=Σ_g u_g (one copy of each simple). Every integer combination represents a virtual module.

Use the ordered permutations e,a,b,c,d,f of (0,1,2), given by
(0,1,2), (0,2,1), (1,0,2), (1,2,0), (2,0,1), (2,1,0).
Multiplication is composition, left after right. Suppress u from notation. Set
x=2e+2a+b+c, y=-e+a+b, z=e+b+c.
The element x represents a genuine six-dimensional module, y a virtual module, z a genuine module. Direct multiplication gives yx=r and xz=3r. For completeness the entire multiplication table, with entries numbered 0,...,5 in the order above, is
```
0 1 2 3 4 5
1 0 4 5 2 3
2 3 0 1 5 4
3 2 5 4 0 1
4 5 1 0 3 2
5 4 3 2 1 0
```
For arbitrary virtual w=Σ_i w_i u_i, the two coefficients of xw at d and f are
2w_2+w_3+2w_4+w_5 and w_2+2w_3+w_4+2w_5, respectively. If xw=nr, their sum gives 2n=3(w_2+w_3+w_4+w_5). Hence 3 divides n. The explicit witness z attains 3, and y attains 1 on the opposite side. Consequently K_left(M)=3 and K_right(M)=1. This answers both questions negatively. If an alternative naming convention is used, the labels swap but inequality persists.

## Exact verification
The accompanying [KnutsonLR89.lean](../sims/KnutsonLR89.lean) encodes all six permutations and their composition, checks the group axioms and both exact convolution witnesses, and proves the row-pair obstruction for universally quantified integer coefficients and integer n. The theorem exact_indices contains both existence claims and the universal divisibility condition. Lean 4.36.0-rc2 accepted all seven named declarations, with only propext and Quot.sound; no sorry/native_decide. Blob d313eb9e077c7020f88d0b4ca31429944a0b974b. The bridge from Hopf modules to convolution is the explicit analytic calculation above, not a purported kernel formalization of Hopf algebra theory.

Scoped title/statement searches on 2026-12-10 for Knutson left/right indices, Questions 2.2/2.3, the function algebra and S3 counterexample did not locate a prior solution. This is a candidate until two independent mathematical reviews and source/priority clearance. No external publication is claimed.
