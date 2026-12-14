# Finite Lean certificate for divisibility-chain nonextension

## Current verification status

The source uses only Lean 4's bundled Std library. Compilation is **pending**: the local execution environment lost its toolchain during a filesystem failure. Do not describe this file as kernel-checked until CI compiles it successfully.

Expected command:

    lean MultiplicativeChainCertificate.lean

All finite assertions use the kernel-reduced decide tactic. The file uses no native_decide, sorry, or added axioms. The final command prints the axioms of the combined certificate theorem.

## Exactly what the source checks

The node list is
\[
(2,3,12,18,72,108,432,648).
\]
The coefficient vectors are
\[
a=(1,0,-1,-1,0,2,1,-1),\qquad
b=(0,1,1,-1,-2,0,1,1).
\]
The file constructs the Gram witness \(Q=aa^T+bb^T\). It evaluates twice the kernel \(c(1)=1,c(4)=-1/2,c(6)=c(9)=1/2\), with all other values zero.

It proves by exact finite computation that the covariance coefficients at all comparable node pairs match their integer quotients. It also proves that the coefficient of every incomparable pair is zero. Those incomparable entries are exactly the four within-level pairs, so arbitrary values assigned there cannot affect the certificate.

Finally it computes
\[
\sum_{i,j} (2C_{ij})Q_{ij}=-4.
\]
Thus the unscaled covariance pairing is \(-2\). The manuscript supplies the standard real-variable implication
\[
\sum_{i,j}C_{ij}Q_{ij}
 = \operatorname{Var}\!\left(\sum_i a_iY_i\right)
 + \operatorname{Var}\!\left(\sum_i b_iY_i\right)\ge0,
\]
giving the contradiction.

## Scope

This file verifies the finite integer certificate and its exact connection to the stated integer node ratios. It does not formalize probability theory, the all-chain positivity lemma, the two-support companion, the sharp parameter thresholds, or the Möbius family. Those remain mathematical proofs in the manuscript unless independently formalized.
