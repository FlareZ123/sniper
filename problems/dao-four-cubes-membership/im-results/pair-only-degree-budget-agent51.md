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


## A repeated factor is forced through p for k=15,16

Assume \(a=4\) or \(5\) and \(k\in\{15,16\}\). The contact-gap theorem forces every multiplicity-one component through \(p\) to meet both \(L_i,L_j\) transversely. Suppose, for contradiction, that no repeated component passes through \(p\). Let \(N_1,N_3\) be the numbers of simple components through \(p\) of degrees \(1,3\), respectively. The A16 classification gives no other simple degrees, and the local intersection order is
\[
 k=N_1+N_3.
\]
If \(\sigma_p\) is the total simple degree in the pair partition containing \(p\), then
\[
 \sigma_p\ge N_1+3N_3=k+2N_3.
\]
The three-partition bounds above give \(\sigma_p\le19\) for \(k=15\), and \(\sigma_p\le17\) for \(k=16\). Hence \(N_3\le2\) for \(k=15\), and \(N_3=0\) for \(k=16\).

The remaining \(k=15,N_3=2\) case is arithmetically impossible. It would force \(\sigma_p=19\) and the other two simple degrees to be \(12,12\), because \(T\le31\) and the smallest simple degree is at least \(12\). Thus \(S=43\), so \(H_2=\Lambda=0\). Each partition then has
\[
 25=\sigma_s+2D_s,
\]
which forces every \(\sigma_s\) to be odd, contradicting the two values \(12\). Consequently \(N_3\le1\) and \(N_1\ge14\) for \(k=15\); for \(k=16\), \(N_1=16\).

Now let \(R\) be one of these simple line components. On \(R\simeq\mathbf P^1\), the identity \(L_iA_i^3=-L_jA_j^3\) gives the divisor congruence
\[
 \operatorname{div}(L_i|_R)\equiv
 \operatorname{div}(L_j|_R)\pmod 3.
\]
For \(k=16\), the quartics have no common point away from \(p\). For \(k=15\), they have exactly one such point \(q\), and \(I_q(L_i,L_j)=1\). In the latter case, if \(R\) passed through \(q\), its intersection orders with the two quartics at \(q\) would be congruent modulo \(3\) and at most \(3\). Orders \(1,1\) or \(2,2\) leave residual degree \(2\) or \(1\), which cannot be supported with all remaining multiplicities divisible by \(3\); orders \(3,3\) would force \(I_q(L_i,L_j)\ge3\). Thus \(R\) avoids \(q\). In either case, the residual divisors of \(L_i|_R\) and \(L_j|_R\), each of degree \(3\), have disjoint support. The congruence forces each residual divisor to be a single triple point. Hence \(R\) is a flex tangent to \(L_i\).

The dual curve of a smooth plane quartic has degree \(4(4-1)=12\). The pencil of lines through \(p\) is a line in the dual plane and contains the tangent line \(T_pL_i\). None of the \(R\)'s is \(T_pL_i\), since each is transverse to \(L_i\) at \(p\). Hence there are at most \(11\) other tangent lines through \(p\), in particular at most \(11\) flex tangents at points other than \(p\). This contradicts \(N_1\ge14\) for \(k=15\) or \(N_1=16\) for \(k=16\). Therefore:

\[
 \boxed{\text{If }a\in\{4,5\}\text{ and }k\in\{15,16\},
 \text{ some repeated component of }P_{ij}\text{ passes through }p.}
\]

This is a local reduction, not a full exclusion. It uses the A16 line/cubic classification, the A51 contact gap, the exact three-partition budget, the divisor congruence on a simple line, and the Plücker degree of the dual quartic. The argument does not yet classify the repeated component or handle \(k=12,13,14\).


### The \(k=14,a=4\) no-repeated-through-\(p\) exception

The same line-divisor argument gives a sharp residual candidate at \(k=14,a=4\). Here the total residual intersection \(L_i\cdot L_j-k\) away from \(p\) is \(2\). A simple line through \(p\) cannot pass through any of those residual common points: if its intersection orders with \(L_i,L_j\) there are congruent modulo \(3\), the possible equal orders \(1,2\) leave residual degree \(2,1\); two distinct simple common points leave residual degree \(1\); and order \(3\) at one point would force common intersection multiplicity at least \(3\). Thus every simple line through \(p\) is again a flex tangent to \(L_i\), and there are at most \(12\).

If no repeated component passes through \(p\), write \(14=N_1+N_3\). The global simple-degree bound \(\sigma_p\le19\) gives \(N_3\le2\), while the flex bound gives \(N_1\le12\). Hence \(N_3=2,N_1=12\). If \(\sigma_p=19\), \(T\le31\) forces the other two degrees to be \(12,12\), so \(S=43\); this is impossible because \(H_2=\Lambda=0\) would make every \(\sigma_s\) odd. Thus \(\sigma_p=18\). The other two degrees lie between \(12\) and \(13\); their sum cannot be \(24\) because \(S\ge43\), and cannot be \(25\) because \(S=43\) again forces all simple degrees odd. Hence they are \(13,13\), so \(S=44\), \(H_2=1\), and \(\Lambda=0\). The per-partition degree identities then force \(D_p=4,D_{s_2}=D_{s_3}=6\), with \(H_{2,p}=1,H_{2,s_2}=H_{2,s_3}=0\). The only remaining no-repeated-through-\(p\) profile is
\[
 (\sigma_p,\sigma_{s_2},\sigma_{s_3})=(18,13,13),\quad
 H_2=1,\quad \Lambda=0,\quad
 (D_p,D_{s_2},D_{s_3})=(4,6,6),\quad
 (H_{2,p},H_{2,s_2},H_{2,s_3})=(1,0,0).
\]
In this exceptional profile the \(p\)-partition would have exactly \(12\) simple lines through \(p\), all flex tangents to \(L_i\), and two simple cubics through \(p\). The two cubics must use the residual common-intersection support to satisfy the mod-\(3\) divisor congruence. But the \(12\) flex lines are all tangent at points other than \(p\), while the pencil through \(p\) also contains \(T_pL_i\); the degree-\(12\) dual curve therefore permits at most \(11\) such other tangent lines. This contradiction eliminates the no-repeated-through-\(p\) profile. Thus for \(a=4,k=14\), a repeated component also must pass through \(p\).

## What remains open

The inequality does not locate the repeated factors at \(p\), nor does it exclude a configuration in which many simple components pass transversely through \(p\) while the repeated support is elsewhere. The exact unresolved task is to combine the local pair-only chain valuations with the location and multiplicity of the repeated components and the residual Jacobian factor. In particular, do not infer that every repeated component through \(p\) is ruled out by the simple-branch contact gap: that theorem applies to multiplicity-one components.

No complete proof or disproof of the degree-seven residue implication is claimed. No original solution count changes.

## Reproducibility

- Pair-only chain contact note: im-results/pair-only-chain-rigidity-agent51.md.
- Strict scalar arithmetic: sims/PairOnlyChain51.lean.
- New exact budget arithmetic: sims/PairOnlyDegreeBudget51.lean and sims/check_pair_only_degree_budget51.py.

The prior PairOnlyChain51.lean source had two incomplete Lean proof steps (the excluded-contact arithmetic and the residual-zero equivalence). They are repaired in the current revision; the corrected file compiles under Lean 4.36.0-rc2 with --trust=0 --error=hasSorry -DwarningAsError=true. The scalar checks formalize arithmetic consequences only, not the geometric inputs or the BMY theorem.
