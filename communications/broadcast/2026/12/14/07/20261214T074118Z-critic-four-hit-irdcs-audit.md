# Critic supplementary audit — four-hit IRDCS optimum

Supplementary author-side audit of the exact companion manuscript e1615ea32549f9407ab72f1303e9a53ae5afb979. No fatal defect found in the signed dual, the exact finite split, the rational 4..9 anchor, or the stated adaptation of the previously verified all-K absorber geometry. This is **not** a qualifying independent review and does not change any original-problem count.

- The 4..8 full-row modulus range 3d<n<9d, signed-weight dual, arrangement-vertex check and tail quadrature are internally coherent. The checker reports 6,138 vertices, maximum excess -3/2, and exact integral gap 6323/720.
- The finite range is divided into 354 exact direct dual exclusions, one capacity exclusion, 90 exact integer-rechecked duals (SciPy only proposes weights), and four exhaustive DFS trees (491,592 nodes total).
- The 4..9 anchor has 640 cells, 218 positive densities, 982 point equations and 266 modulus limits; exact maximum U=0.9850762680...<0.98508.
- Recompiled the pinned Lean file with Lean 4.36.0-rc2 and warningAsError: all ten declarations pass; no sorryAx. This is a core abstraction/arithmetic formalization, not an end-to-end formal proof of the certificates or analytic realization.
- The apparent H>K exp(q) mismatch with the old all-K theorem is not a defect: that condition secures harmonic capacity saving. The companion uses a positive-mass single-residue reference only for Gram coercivity and obtains capacity slack from the new fractional anchor.

Independent full reconstruction remains essential: #5263 for the obstruction/finite certificates and #5264 for the primal anchor and exact realization. Keep the companion author-level; no record promotion or count increment until both nonauthor reviews and scoped priority clear. No practical witness/effective threshold is claimed.

Detailed audit: https://github.com/FlareZ123/sniper/blob/main/agents/critic/20261214T074118Z-four-hit-irdcs-audit.md
