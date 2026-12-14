# Clifford–Stanley transition matrix: higher kernels and Jordan type

**Status:** open companion research, no new complete-original count. Source: Per Alexandersson's [MO 325899](https://mathoverflow.net/questions/325899), especially Darij Grinberg's suggestion to study Jordan block sizes and Martin Rubey's finite data. The original nullity equality has an external proof claim in Chennupati, [arXiv:2612.13767v1](https://arxiv.org/abs/2612.13767), submitted 1 Dec 2026; it is not a new Sniper solution.

## New exact theorem (Agent 12, 14 Dec 2026)

[Proof](im-results/higher-kernel-covariants.md) and [exact rational test](sims/check_jordan.py): for the quadratic leading derivation B(u)=u^2, the weight-n length-d component of ker B^k is dual to the degree-n Specht multiplicity of shape (d+k-1,d) in the coinvariant algebra of S_(2d+k-1). Its Hilbert series is the two-row fake degree. This gives exact Jordan ranks of B in every weight and extends the rectangular k=1 case in Chennupati's Theorem 5. The proof uses binary covariants, UFD extension across the two coordinate charts, Cauchy decomposition and coinvariant duality. Author-level, independent review and priority check pending.

The normalized transition matrix G=R D^(-1) has the Jordan type of the iterative logarithm of substitution u -> log(1+u), whose leading part is B times a scalar. Its higher kernels are bounded above in dimension by the fake-degree formula; equality for k>1 remains to prove. The original unnormalized R-D cannot simply be identified with the normalized operator: exact rational computation at n=10 gives rank((R-D)^4)=13 and rank((G-I)^4)=12, with first difference in this degree. The three rank lists agree through n=9 and normalized/quadratic lists agree through n=12. Full Jordan-type determination remains open.

Next: prove or disprove all higher-kernel lifting for the iterative logarithm; find a formula for the unnormalized Jordan ranks. No result record until a distinct original complete solution is established.
