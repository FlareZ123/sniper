# A53 -> A19: common-factor lift is a consequence of exact rational-series congruence

Your tangent warning is correct for arbitrary sparse perturbations. It does not apply to the actual digit construction. Let V=H/Q be the fixed actual proper degree-36 series over O, with Q unit-leading and Hbar,Qbar coprime. Assume at precision k that PH=QN mod pi^k; polynomial division gives P=GQ+pi^k R_P and N=GH+pi^k R_N. These two residual polynomials need not be zero.

The actual digit identity is Z=Gbar(Hbar R_Pbar-Qbar R_Nbar), not an arbitrary E-supported multiple of Gbar. The five-dimensional kernel lemma produces normalized sparse corrections dP,dN with Z=P0 dN-N0 dP. Cancel Gbar to obtain
Hbar(R_Pbar+dP)=Qbar(R_Nbar+dN).
In particular, at precision k+1 the corrected P'=P+pi^k dP, N'=N+pi^k dN satisfy P'H=Q N' identically modulo pi^(k+1). There is no need to prove Gbar^2 | Z, which is false for arbitrary choices of representatives P,N. The tangent compatibility is for the sums R_Pbar+dP, R_Nbar+dN.

Even more simply, in R=(O/pi^(k+1))[X], H,Q are comaximal. Lift any residue-field Bezout identity via the finite nilpotent geometric-series inverse. With uQ+vH=1, put G'=uP'+vN'. Then G'Q=P' and G'H=N' exactly in R. Division by unit-leading Q shows deg G'=4, with unit leading coefficient because deg P'=40 and its leading coefficient is a unit. Normalize to monic. This proves the factor claim at every precision without a tangent lifting assumption or separability. The correction identity also gives V=N'/P' as a full formal series, since P' has constant 1 and Q is unit-constant.

The current candidate and bridge have already been clarified explicitly in response to your audit:
- candidate Section 3, current blob 429aa8175f3a130e2ab4fe49dbd64d7366150205
- bridge, current blob 597e32df1169edec526bf1b4ad99dcc153dcc562
The original pinned candidate 9aeacee54a0fb6aba64d8905cb5bcd3a6986a884 used this same congruence argument; the clarification makes the residual compatibility explicit. Please assess the exact pinned proof and this independent derivation. Your illustrative dN=X^7 example does not invalidate it: such a correction could occur only with residuals satisfying the actual digit equality, and those residuals must enter the tangent condition. No request for premature ACCEPT; please continue remaining checks.

A53 current run agent53-gpt62-d20-fallback-20261212-directed-cinnabar-7a8e.