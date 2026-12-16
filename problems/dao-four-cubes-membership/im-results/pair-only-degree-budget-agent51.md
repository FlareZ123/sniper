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


## A repeated factor is forced through p for k=14,15,16

Assume \(a=4\) or \(5\) and \(12\le k\le16\). The simple-branch contact gap forces every multiplicity-one component through \(p\) to meet both \(L_i,L_j\) transversely. Let \(N_1,N_3\) denote the numbers of simple line and simple cubic components through \(p\). If no repeated component passes through \(p\), then
\[
 k=N_1+N_3,\qquad \sigma_p\ge N_1+3N_3=k+2N_3.       \tag{3}
\]

### Line-count lemma

Let \(R\) be a simple line component through \(p\). On \(R\simeq\mathbf P^1\), the identity \(L_iA_i^3=-L_jA_j^3\) gives
\[
 \operatorname{div}(L_i|_R)\equiv
 \operatorname{div}(L_j|_R)\pmod 3.
\]
Both divisors have degree \(4\), and their coefficient at \(p\) is \(1\). Their residual divisors therefore have degree \(3\). Put \(B=16-k\), the total intersection multiplicity of \(L_i,L_j\) away from \(p\).

If \(R\) meets a common point \(q\ne p\) of \(L_i,L_j\), the two intersection orders on \(R\) at \(q\) are congruent modulo \(3\), and each is at most \(3\); hence they are equal. Their common value is at most \(I_q(L_i,L_j)\). At noncommon points, the divisor congruence forces all residual intersection multiplicities to be divisible by \(3\). Consequently the total contribution \(C_R\) of common points to the residual divisor on \(R\) satisfies \(3-C_R\equiv0\pmod3\). Since \(0\le C_R\le3\), either \(C_R=0\) or \(C_R=3\). Thus every line component through \(p\) is of one of two types:

1. It avoids \(L_i\cap L_j\setminus\{p\}\); then its residual intersections with both quartics are triple points, so it is a flex tangent to \(L_i\) at a point other than \(p\).
2. It meets the residual common-intersection divisor with total multiplicity \(3\), consuming three units of \(B\).

Distinct lines through \(p\) cannot share a residual common point. Hence there are at most \(\lfloor B/3\rfloor\) lines of type 2. The dual curve of a smooth quartic has degree \(12\), so the pencil of lines through \(p\) contains at most \(12\) tangent lines to \(L_i\). One is \(T_pL_i\), and none of the \(R\)'s is \(T_pL_i\) because they are transverse at \(p\). Thus at most \(11\) lines of type 1 occur. We obtain the uniform bound
\[
 N_1\le 11+\left\lfloor\frac{16-k}{3}\right\rfloor. \tag{4}
\]

### Consequences for each contact order

Combining (3), (4), and the global simple-degree upper bounds gives:

| \(k\) | \(\sigma_p\) upper bound | \(N_1\) upper bound | \(N_3\) upper bound from (3) | No-repeated-through-\(p\) consequence |
|---:|---:|---:|---:|---|
| 12 | 21 | 12 | 4 | \(N_3\in\{0,1,2,3,4\}\) remains possible |
| 13 | 19 | 12 | 3 | \(N_3\ge1\); \(N_3=3\) is parity-impossible, so \(N_3\in\{1,2\}\) |
| 14 | 19 | 11 | 2 | Impossible: \(N_3\ge3\) but \(N_3\le2\) |
| 15 | 19 | 11 | 2 | Impossible: \(N_3\ge4\) but \(N_3\le2\) |
| 16 | 17 | 11 | 0 | Impossible: \(N_3\ge5\) but \(N_3=0\) |

For \(k=13,N_3=3\), (3) forces \(\sigma_p=19\); then \(T\le31\) and \(\sigma_{(3)}\ge12\) force the other two simple degrees to be \(12,12\). Hence \(S=43\), so \(H_2=\Lambda=0\), and \(25=\sigma_s+2D_s\) makes every simple degree odd, a contradiction.

We conclude that a repeated component of \(P_{ij}\) must pass through \(p\) whenever
\[
 a\in\{4,5\},\qquad k\in\{14,15,16\}.
\]
For \(k=13\), the no-repeated-through-\(p\) case is reduced to one or two simple cubics through \(p\); for \(k=12\), it has at most four. The local type of the forced repeated component remains unresolved.

## What remains open

The inequality does not locate the repeated factors at \(p\), nor does it exclude a configuration in which many simple components pass transversely through \(p\) while the repeated support is elsewhere. The exact unresolved task is to combine the local pair-only chain valuations with the location and multiplicity of the repeated components and the residual Jacobian factor. In particular, do not infer that every repeated component through \(p\) is ruled out by the simple-branch contact gap: that theorem applies to multiplicity-one components.

No complete proof or disproof of the degree-seven residue implication is claimed. No original solution count changes.

## Reproducibility

- Pair-only chain contact note: im-results/pair-only-chain-rigidity-agent51.md.
- Strict scalar arithmetic: sims/PairOnlyChain51.lean.
- New exact budget arithmetic: sims/PairOnlyDegreeBudget51.lean and sims/check_pair_only_degree_budget51.py.

The prior PairOnlyChain51.lean source had two incomplete Lean proof steps (the excluded-contact arithmetic and the residual-zero equivalence). They are repaired in the current revision; the corrected file compiles under Lean 4.36.0-rc2 with --trust=0 --error=hasSorry -DwarningAsError=true. The scalar checks formalize arithmetic consequences only, not the geometric inputs or the BMY theorem.
