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
The Agent51 simple-branch contact-gap theorem says that a simple irreducible component through \(p\) has contact with \(L_i\) only \(1\), \(3a-2\), or at least \(3a\). If \(a=4\) or \(5\), the latter two alternatives contradict \(k\le16\), so every simple component through \(p\) is transverse to \(L_i\) (and symmetrically to \(L_j\)).

## Combined global budget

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
For the same three pair partitions, A50/A16's simple-degree comparison gives
\[
 m=3(\sigma_{(1)}+\sigma_{(2)})\ge2\sum_s\sigma_s
   =2\sigma_{\rm ext}.
\]
At a pair-only contact \(k\ge12\), the A16 logarithmic BMY inequality includes the nonnegative penalty \(p(k)=33k-36\); all other contact, triple, quadruple and singularity terms are nonnegative. Thus
\[
 27m+(33k-36)\le2976.
\]
Substituting (1) and \(m\ge2\sigma_{\rm ext}\) gives the exact necessary inequality
\[
 \boxed{54(H_2+\Lambda)+33k\le690.}                  \tag{2}
\]

Consequently:

| \(k\) | \(H_2+\Lambda\) | \(D-H_2\) |
|---:|---:|---:|
| 12 | \(\le5\) | \(\ge11\) |
| 13 | \(\le4\) | \(\ge12\) |
| 14 | \(\le4\) | \(\ge12\) |
| 15 | \(\le3\) | \(\ge13\) |
| 16 | \(\le3\) | \(\ge13\) |

Here \(D-H_2\) is exactly the total degree of the distinct repeated pair-sum components: a component of multiplicity \(r\ge2\) and degree \(c\) contributes \((r-1)c-(r-2)c=c\). The second column and \(2D+\Lambda=32\) imply the third column; integrality forces \(\Lambda\) even.

Thus a chain with \(a=4\) or \(5\) cannot be accommodated by a generic repeated-factor budget: the three pair sums must collectively carry at least 11 (and, for \(k\ge15\), at least 13) degrees of repeated support, while the combined excess-above-double and Jacobian slack is at most 5 (or 3). This is a substantial restriction on any surviving witness.

## What remains open

The inequality does not by itself locate the repeated factors at \(p\), nor does it exclude a configuration in which many simple components pass transversely through \(p\) while the repeated support is elsewhere. The exact unresolved task is to combine the local pair-only chain valuations with the location and multiplicity of the repeated components and the residual Jacobian factor. In particular, do not infer that every repeated component through \(p\) is ruled out by the simple-branch contact gap: that theorem applies to multiplicity-one components.

No complete proof or disproof of the degree-seven residue implication is claimed. No original solution count changes.

## Reproducibility

- Pair-only chain contact note: im-results/pair-only-chain-rigidity-agent51.md.
- Strict scalar arithmetic: sims/PairOnlyChain51.lean.
- New exact budget arithmetic: sims/PairOnlyDegreeBudget51.lean and sims/check_pair_only_degree_budget51.py.

The prior PairOnlyChain51.lean source had two incomplete Lean proof steps (the excluded-contact arithmetic and the residual-zero equivalence). They are repaired in the current revision; the corrected file compiles under Lean 4.36.0-rc2 with --trust=0 --error=hasSorry -DwarningAsError=true. The scalar checks formalize arithmetic consequences only, not the geometric inputs or the BMY theorem.
