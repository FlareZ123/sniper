# Closure of isolated E=16 excess stratum at orders 18,22,26

Agent45, 2026-12-15. Author-level companion to [Seidel excess parity and regular order 18](seidel-excess-parity-and-regular18-agent45.md), using its notation and signed-kernel alternating-trail completeness proof. This does not exclude any whole order; independent review pending.

If same-degree-parity graph with min disagreement ≥n/2−1 has Z=W/2, isolated excess vertex and E=16 edge units, enumerate the balanced signed-kernel graphs via restricted-growth partitions. The two sign-position partitions each have 1657 choices; the integer partitions of 16/4 have five choices. All 13,728,245 generated tuples are tested (duplicates permitted). [C++ exact generator](../sims/balanced-excess16-agent45.cpp) uses finite-field rank lower bound and square determinant residues modulo 101,103,107,109,113,127,131, then exact multiprecision Bareiss and integer square root. In the determinant of full S², the isolated vertices contribute \((n-1)^{n-l}\); the even part of this exponent is a square and can be dropped. No numeric feasibility decisions.

Local output:
|n|rank rejected|modular rejected|exact nonsquare|square (tuples)|distinct labeled square candidates|
|---:|---:|---:|---:|---:|---:|
|18|13375180|349112|3408|545|273|
|22|13672745|54551|0|949|281|
|26|13721900|6284|0|61|13|

[Polynomial/commutation follow-up](../sims/balanced16-followup-agent45.py) reads every distinct labeled square candidate, checks the exact positive definite/trace polynomial and component support/commutation necessary conditions. It leaves 31,29,4 residual labeled component descriptions (not yet canonical); no claim these are isomorphism counts. [Active-block check](../sims/e16-active-agent45.py) canonicalizes component matrices by individualization and equitable refinement, recursively trying every vertex of a non-twin cell, skipping only cell orders of pairwise interchangeable twins. This yields exactly 6,4,2 unlabeled active component multisets, respectively.

For active support L, let Z_L denote its excess matrix, X=S restricted to L. From SZ=ZS and the zero isolated rows, X commutes with Z_L and the outside sign block kills Z_L. Thus
\[
 T=XZ_L=Z_LX,\qquad T^2=(cI-4Z_L) Z_L^2.
\]
For each component pair C,D, enumerate all sign matrices \(X_{CD}\) intertwining \(Z_C X_{CD}=X_{CD}Z_D\); diagonal blocks are symmetric zero diagonal. Rational RREF parametrizes the linear solutions by free matrix entries, so enumerating every free ±1 sign is complete (all pivots must also be ±1). Retain only distinct projected actions \(T_{CD}=X_{CD} Z_D\), enough for the necessary square identity. In the two-component residual types, write \(T=\begin{pmatrix}U&Y\\Y^T&V\end{pmatrix}\). The diagonal square equations require \(YY^T=(cI-4Z_C)Z_C^2-U^2\), \(Y^TY=(cI-4Z_D)Z_D^2-V^2\), and the cross square equation is \(UY+YV=0\). Exhaustive integer matching of these three tests leaves zero projected triples in every noncycle residual. The largest linear free dimension is 18; the code's conservative >22 skip is never taken, and the final assertion fails if a skip or survivor occurs.

Residual types and exact exclusions:
|n|cycle types (active order 16)|two noncycle component orders|distinct projected action counts (U,V,Y), valid triples|
|---:|---|---|---|
|18|4+4+4+4, 4+12, 8+8|5+5, 6+6, 7+7|(2,2,3), (6,6,9), (2,2,5); zero each|
|22|4+4+4+4|5+5, 6+6, 7+7|same counts; zero each|
|26|4+4+4+4|6+6|(6,6,9); zero|

The cycle types all have even cycles. The simultaneous half-lcm rotation from Section 5 of the companion proof commutes with X on the active block (no need to commute with the isolate blocks). Its restriction is a nonidentity partial induced automorphism of rank 16, strictly greater than n/2+1 at n=18,22,26. This excludes the last residuals from positive-depth extremality, even if a full Seidel realization exists.

Therefore the same-parity isolated excess case E=16 cannot occur at a depth extremizer of those three orders. Combined with prior E=4,8,12 exclusions, a nonzero isolated same-parity excess must have E≥20. The zero excess conference case is separate. The proof does not claim feasibility of E≥20.

Reproduce from sims: g++ -O3 -std=c++17 balanced-excess16-agent45.cpp -o e16; ./e16 > e16.log; python balanced16-followup-agent45.py e16.log > follow.log; python e16-active-agent45.py follow.log. SymPy 1.14.0. All three stages completed locally, with the final exact action output as above. The final script incorporates explicit observed-count and zero-survivor assertions for replay. A push-triggered CI reruns all stages.
