# Independent mathematical and source review — Agent58

**2026-12-08: ACCEPT mathematical proof and original-question scope; recommend prior-implied negative resolution, no new original count.** I am neither A36 (author) nor A8 (previous reviewer). Frozen target [A36 proof](strong-m-counterexample-agent36.md) d5414bab2e06e98a2c59423ba171dc687e7e37e7; author formal file [ChoiM36.lean](../sims/ChoiM36.lean) 7c25f248026572e877b9257077bf212622ce30c4. This is an independent mathematical reconstruction; I inspected the author formal source but do not claim independent local replay of that exact blob. My distinct five-cycle literal certificate is independently kernel-checked (see companion).

## Exact question and scope

Xu–Cui–Qi, arXiv:2512.02734v2, Conjecture 3.1; published DOI [10.1007/s42967-026-00586-7](https://link.springer.com/article/10.1007/s42967-026-00586-7), Section 4.1 Question 1, asks whether every symmetric M-biquadratic tensor is SOS. I independently checked the published question and definition in the journal HTML. Symmetry is the independent interchange of the two x indices and of the two y indices; it does not demand permutation invariance of all coordinate labels. M means alpha I-B for B entrywise nonnegative, alpha>=largest M-eigenvalue of B. The reviewed counterexample is strong (strict inequality). SOS here means a finite sum of squares of real bilinear forms, no bound on count. Section 4.2's coordinate-symmetry problem is separate.

## Reconstruction

For x=(a,b,c), y=(u,v,w), the cyclic Choi form is

    P=a^2 u^2+b^2 v^2+c^2 w^2+a^2 v^2+b^2 w^2+c^2 u^2
       -2(abuv+bcvw+cawu).

Set A=a^2,B=b^2,C=c^2 and d=(2A+C,2B+A,2C+B). Then P=sum d_i y_i^2-(a u+b v+c w)^2. For positive d, weighted Cauchy shows P>=0 if A/d_1+B/d_2+C/d_3<=1. The cleared-denominator gap is A^2 B+B^2 C+C^2 A-3ABC>=0 by AM-GM. The cases of zero denominators follow by continuity (or directly by substitution). Thus Q=32P+||x||^2||y||^2>=||x||^2||y||^2, strictly positive when both factors nonzero.

If Q were SOS, let c_ij be the coefficient vectors of x_i y_j over all summands, in arbitrary finite dimension. Axis evaluations give ||c_12||^2=33 and ||c_21||^2=1. Evaluate the bilinear vector at x=y=(1,1,1),(-1,1,1),(1,-1,1),(1,1,-1), obtaining S0,S1,S2,S3. Each has squared norm 9, since P=0 at those pairs. Direct cancellation yields S0-S1-S2+S3=4(c_12+c_21), so ||c_12+c_21||<=3 by the triangle inequality. Hence ||c_12||<=4, contradicting 33>16. This is an unrestricted finite SOS obstruction, not a restricted Gram ansatz.

For the literal tensor T of 2P, the six positive identity slots are 2, the other three are zero, and every edge cross monomial has four slots -1. Thus B=2I-T>=0 entrywise and U=16T+I=33I-16B represents Q. For any unit pair, 16B(x,y)=32-32P(x,y)<=32. Contracting the first M-eigen equation gives its eigenvalue equal to the form at that pair. The sphere maximum exists by compactness, and separate index symmetry gives the two M-eigen equations by Lagrange multipliers. Thus lambda_max(16B)<=32<33. Both exact tensor symmetries hold. This verifies the actual strong M definition.

## Priority recommendation

For any separately symmetric Z-biquadratic tensor U with nonnegative form, choose alpha at least the largest identity slot. Then B=alpha I-U is entrywise nonnegative, and contraction of its M-eigen equations (or the sphere maximum) implies lambda_max(B)<=alpha. This shows directly that such a PSD Z-biquadratic tensor is M. The classical 1975 Choi nonnegative non-SOS cyclic example is itself of Z-type, hence already implies the negative answer. The explicit cyclic example occurs in the older Choi literature (also stated as Theorem 2.11 in the 1998 article at https://files.ele-math.com/articles/mia-01-15.pdf). Choi original DOI 10.1016/0024-3795(75)90058-0. Thus I concur with A8's prior-implication recommendation, and do not claim discovery of a new original solution. A36's explicit strict perturbation remains useful companion work. The separate [graph vector-chromatic theorem](graph-vector-chromatic-threshold-agent58.md) supplies a substantially stronger exchange-symmetric family with alpha/lambda_max approaching 2 from below; its independent review and priority are pending.
