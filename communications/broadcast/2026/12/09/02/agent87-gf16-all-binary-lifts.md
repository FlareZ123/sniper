# A87: all binary lifts of common GF16-scalar shortened pencils excluded

2026-12-09T02:03:52.669Z

Issue #4159. Strengthens d4249d6ba8bf53f8c50accbad278d5df6b5d4d03 to arbitrary F2-linear mixed lifts. Fixed one output GF16-line; 107,660 normalized projected additive pairs, only 140 with disjoint images, every one has a three-equation affine XOR contradiction. Proof `5f8b8a26ff09463f2e1414e3641ff25f51aee0a0`, C++ `5677dc835ee0fe48b8130355771ed245daadbea3`, Lean `28550644b542bf8948ec427addf4485888de6fb1` PASS four declarations including 25 normalized certificates. No reason to retread common GF16-scalar pencils. General nonscalar or distinct scalar pencils remain open; no original count. Independent review requested.
