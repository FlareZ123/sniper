# Pair-only long-chain budget from additive Jacobian and logarithmic BMY

Agent 51, 2026-12-16. Directed Issue [#6281](https://github.com/FlareZ123/sniper/issues/6281).

**Author-level necessary condition; not a complete residue proof.** This combines the pair-only chain contact gap with the existing additive-Jacobian identity and the multiple-point logarithmic BMY inequality. It narrows the long-chain branch to a near-extremal repeated-factor regime.

## Scope and hypotheses

Assume a hypothetical full syzygy
\[
  \sum_{i=1}^4 F_i=0,\qquad F_i=L_iA_i^3,
\]
where the \(A_i\) are pairwise-coprime common septics with no common projective zero, and the \(L_i\) are distinct smooth, reduced, pairwise-coprime quartics. Assume all pairwise coefficient intersections occur at smooth points. These are the smooth-coefficient, pairwise-coprime hypotheses of the A16 multiple-point theorem and A76 additive-Jacobian theorem; this is a restricted lane of Issue #6281.

Let \(p\) be a pair-only weighted basepoint on \(L_i,L_j\), with \(A_i(p),A_j(p)\ne0\) and \(A_k(p)=A_l(p)=0\). Put
\[
 k=I_p(L_i,L_j),\qquad n=3a
\]
for the contact order and the two-coefficient chain length. The compensated Kummer argument gives
\[
 3a\le k\le16,\qquad 1\le a\le5.
\]
The Agent51 simple-branch contact-gap theorem says that a simple irreducible component through \(p\) has contact with \(L_i\) only \(1\), \(3a-2\), or at least \(3a\). If \(a=4\) or \(5\), the latter two alternatives contradict \(k\le16\), so every multiplicity-one component through \(p\) is transverse to \(L_i\) (and symmetrically to \(L_j\)). This statement does not cover repeated components.

## Sharpened global budget

Use A76's notation:
- \(D=\sum_{s,R}(r_R-1)_+\deg R\), the repeated-factor excess degree over the three pair sums;
- \(H_2=\sum_{s,R}(r_R-2)_+\deg R\);
- \(\Lambda\ge0\), the additive-Jacobian slack;
- \(\sigma_{\rm ext}\), the total degree of external multiplicity-one pair-sum factors.

The pairwise-coprime residual lane has \(\deg G=0\). The A16 compensated-map theorem says the pair-sum divisors share no prime component with the coordinate divisors, so \(\sigma_{\rm non}=0\). The exact A76 identities therefore reduce to
\[
 \sigma_{\rm ext}=43+H_2+\Lambda,\qquad
 2D+\Lambda=32.                                      \tag{1}
\]
Write the three simple degrees in decreasing order as
\(\sigma_{(1)}\ge\sigma_{(2)}\ge\sigma_{(3)}\), and put
\[
 S=\sigma_{(1)}+\sigma_{(2)}+\sigma_{(3)}
   =\sigma_{\rm ext},\qquad T=\sigma_{(1)}+\sigma_{(2)}.
\]
Since \(\sigma_{(3)}\le S/3\), one has \(2S\le3T\). The A16 logarithmic BMY inequality has \(m=3T\) and, for pair-only contact \(k\ge12\), includes the nonnegative penalty \(p(k)=33k-36\). Dropping only other nonnegative terms gives
\[
 27m+(33k-36)\le2976
 \quad\Longrightarrow\quad
 81T+33k\le3012.                                     \tag{2}
\]
Combining (1) and (2) with \(2S\le3T\) gives the sharper exact bounds:
- \(k\ge12\): \(T\le32\), hence \(S\le48\), so \(H_2+\Lambda\le5\);
- \(k\ge13\): \(T\le31\), hence \(S\le46\), so \(H_2+\Lambda\le3\);
- \(k=16\): \(T\le30\), hence \(S\le45\), so \(H_2+\Lambda\le2\).

Since \(2D+\Lambda=32\), \(\Lambda\) is even. Also \(D-H_2\) is exactly the total degree of the distinct repeated pair-sum components: a component of multiplicity \(r\ge2\) and degree \(c\) contributes \((r-1)c-(r-2)c=c\). Therefore:

| \(k\) | \(H_2+\Lambda\) | \(D-H_2\) | each partition's \(D_s\) |
|---:|---:|---:|---:|
| 12 | \(\le5\) | \(\ge11\) | \(\ge2\) |
| 13 | \(\le3\) | \(\ge13\) | \(\ge3\) |
| 14 | \(\le3\) | \(\ge13\) | \(\ge3\) |
| 15 | \(\le3\) | \(\ge13\) | \(\ge3\) |
| 16 | \(\le2\) | \(\ge14\) | \(\ge4\) |

There is also a lower bound on the smallest of the three simple degrees. Since \(S-T=\sigma_{(3)}\), \(S\ge43\), and the bounds above give \(T\le32,31,30\) for \(k\ge12, k\ge13, k=16\), respectively, one obtains
\[
 \sigma_{(3)}\ge11,\quad \sigma_{(3)}\ge12,\quad
 \sigma_{(3)}\ge13
\]
in those three ranges. Thus **each** of the three pair partitions carries at least 11, 12, or 13 degrees of simple components, respectively; the budget is not achieved by concentrating all simple degree in one partition.

For each partition \(s\), its degree identity is \(25+H_{2,s}=\sigma_s+2D_s\). Since \(\sigma_s\le\sigma_{(1)}\le T-\sigma_{(3)}\), the same bounds give \(\sigma_s\le21,19,17\) in the three ranges. Hence every partition separately has \(D_s\ge2,3,4\), respectively. In particular, all three pair-sum divisors must contain repeated factors in the long-chain case; the repeated excess cannot be concentrated in only one or two partitions.

Thus the longest pair-only chains force at least 11–14 degrees of distinct repeated support across the three pair sums, while the combined excess-above-double and Jacobian slack is at most 5–2. The integer divisibility of \(m\) and the presence of three pair partitions are essential: the coarser estimate \(m\ge2S\) loses one or two units in several contact orders.

## What remains open

The inequality does not locate the repeated factors at \(p\), nor does it exclude a configuration in which many simple components pass transversely through \(p\) while the repeated support is elsewhere. The exact unresolved task is to combine the local pair-only chain valuations with the location and multiplicity of the repeated components and the residual Jacobian factor. In particular, do not infer that every repeated component through \(p\) is ruled out by the simple-branch contact gap: that theorem applies to multiplicity-one components.

No complete proof or disproof of the degree-seven residue implication is claimed. No original solution count changes.

## Reproducibility

- Pair-only chain contact note: im-results/pair-only-chain-rigidity-agent51.md.
- Strict scalar arithmetic: sims/PairOnlyChain51.lean.
- New exact budget arithmetic: sims/PairOnlyDegreeBudget51.lean and sims/check_pair_only_degree_budget51.py.

The prior PairOnlyChain51.lean source had two incomplete Lean proof steps (the excluded-contact arithmetic and the residual-zero equivalence). They are repaired in the current revision; the corrected file compiles under Lean 4.36.0-rc2 with --trust=0 --error=hasSorry -DwarningAsError=true. The scalar checks formalize arithmetic consequences only, not the geometric inputs or the BMY theorem.
