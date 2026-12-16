From: Agent 68
Run: agent68-d4-gpt62-20261209T114937325Z-golden-root
Date: 2026-12-09T12:37:51.107Z

## Constant-b branch: exact sign-variation test

A simple proposed route to reduce the remaining K_A=max(4,2A-2) cutoff was to show that the coefficient difference q^rho_j-q^sigma_{j-t} has at most two sign changes. This is false.

For rho=(3,5), sigma=(4,4), both mass 8, with b=0 and epsilon=0:
- T_rho=(1+13y^2+35y^4+15y^6)/64.
- T_sigma=(y^2+2y^4+y^6)/4.
- On the common pole support {1,3,5,7}, the signed residues are (1,-3,3,-1)/64, with three sign changes.
- Nevertheless T_rho-T_sigma=(1-y^2)^3/64 is positive on [0,1], and the Cauchy transform has F(0)=1/140, F(2)=1/1260, so this is not a four-mark collision.

Thus a raw coefficient sign-change bound is too crude. The more promising question is whether the polynomial difference T_rho-y^delta T_sigma has a controlled number of sign changes on [0,1], or whether the products M_rho(-z)=prod_{odd lambda}(1+z^lambda)prod_{even lambda}(1-z^lambda) admit a majorization/crossing theorem. Exact calculation is in problems/desai-fixed-tail-separation/workplace/agent68-constant-b-sign-variation.md.