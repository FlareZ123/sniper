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


## A repeated factor is forced through p for k=12,13,14,15,16

Assume \(a=4\) or \(5\) and \(12\le k\le16\). The simple-branch contact gap forces every multiplicity-one component through \(p\) to meet both \(L_i,L_j\) transversely. Let \(N_1,N_3\) denote the numbers of simple line and simple cubic components through \(p\). If no repeated component passes through \(p\), then
\[
 k=N_1+N_3,\qquad \sigma_p\ge N_1+3N_3=k+2N_3.       \tag{3}
\]

### Flex tangents through a point on a smooth quartic

For a smooth plane quartic \(C\) and \(p\in C\), let \(P_p(C)\) be the polar cubic with respect to \(p\). Bézout gives \(C\cdot P_p(C)=12\). The intersection multiplicity at \(p\) is at least \(2\): in local coordinates \(p=(0,0)\), \(C:y=f(x)\), the condition that the tangent at \((x,f(x))\) pass through \(p\) is \(xf'(x)-f(x)=0\), which vanishes to order at least \(2\). If \(q\ne p\) is a flex point whose tangent passes through \(p\), choose local coordinates \(q=(0,0)\), \(T_qC=\{y=0\}\), \(C:y=f(x)=a_mx^m+\cdots\) with \(m\ge3\), and \(p=(u,0)\), \(u\ne0\). The condition that the tangent at \((x,f(x))\) pass through \(p\) is \(f(x)+f'(x)(u-x)=0\), which vanishes to order at least \(m-1\ge2\). Thus every such flex point consumes at least two units of the polar intersection number, as does \(p\). Therefore
\[
 \boxed{\text{At most four flex tangent lines to }C\text{ through }p
 \text{ can be tangent at points }q\ne p.}             \tag{4}
\]


The raw Bézout estimate of five is not attained. Let \(\pi_p:C\to\mathbf P^1\) be projection from \(p\), after removing its base point; it has degree three. If \(p\) is itself a flex, the polar intersection multiplicity at \(p\) is at least three, so at most four other flex tangencies are possible. Suppose instead that \(p\) is ordinary and that five distinct flex tangencies \(q_1,\ldots,q_5\) existed. Bézout is then saturated: the polar intersection multiplicity at \(p\) is exactly two, each \(q_i\) contributes exactly two, and there are no other points whose tangent passes through \(p\). In particular each \(q_i\) has contact exactly three. For the projection \(\pi_p\), the point \(p\) is unramified and each \(q_i\) is totally ramified of index three. Riemann--Hurwitz gives total ramification \(2g(C)-2+2\deg(\pi_p)=4+6=10\), exactly the contribution of these five points, so there is no other ramification. The monodromy group is therefore generated by 3-cycles; since the cover is connected and degree three, this transitive subgroup of \(A_3\) is all of \(A_3\). Thus \(\pi_p\) is a cyclic Galois cover of degree three. A nonidentity deck transformation \(g\) preserves \(\pi_p^*\mathcal O_{\mathbf P^1}(1)=K_C(-p)\) and also preserves \(K_C\), hence preserves \(\mathcal O_C(p)\). A degree-one effective divisor is unique in its linear equivalence class on a genus-three curve, so \(g(p)=p\). This contradicts the fact that a deck transformation acts freely on an unramified fiber, while \(p\) is unramified. Therefore five flex tangencies are impossible and the bound is four.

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

Distinct lines through \(p\) cannot share a residual common point. By the sharpened flex bound (4), at most four lines of type 1 occur; there are at most \(\lfloor B/3\rfloor\) lines of type 2. Hence
\[
 N_1\le4+\left\lfloor\frac{16-k}{3}\right\rfloor.    \tag{5}
\]

### Excluding every no-repeated-through-\(p\) case

Write \(T=\sigma_{(1)}+\sigma_{(2)}\) for the sum of the two largest simple degrees and \(\sigma_{(3)}\) for the smallest. For any one partition, \(\sigma_p\le\sigma_{(1)}\le T-\sigma_{(3)}\); the established bounds \(T\le(32,31,31,31,30)\) and \(\sigma_{(3)}\ge(11,12,12,12,13)\) give the \(\sigma_p\) upper-bound column below. Combining (3), (5), and these global simple-degree upper bounds gives:

| \(k\) | \(\sigma_p\) upper bound | \(N_1\) upper bound | \(N_3\) lower bound if no repeated factor | \(N_3\) upper bound from (3) |
|---:|---:|---:|---:|---:|
| 12 | 21 | 5 | 7 | 4 |
| 13 | 19 | 5 | 8 | 3 |
| 14 | 19 | 4 | 10 | 2 |
| 15 | 19 | 4 | 11 | 2 |
| 16 | 17 | 4 | 12 | 0 |

Every row is contradictory. Therefore a repeated component of \(P_{ij}\) must pass through \(p\) for every \(a\in\{4,5\}\) and \(k\in\{12,13,14,15,16\}\).

### Additional structure at \(k=16\)

Here \(L_i,L_j\) meet only at \(p\). For any irreducible component \(R\) of the \(p\)-partition through \(p\), including a repeated component, let \(c=\deg R\), \(m_i=I_p(R,L_i)\), and \(m_j=I_p(R,L_j)\). On the normalization of \(R\), the divisor identity modulo \(3\) has disjoint supports away from the preimages of \(p\). Thus all intersection multiplicities away from \(p\) are multiples of \(3\). Since both pullback divisors have degree \(4c\),
\[
 m_i\equiv m_j\equiv c\pmod3.                         \tag{6}
\]
Every simple component through \(p\) has \(m_i=1\) by the contact gap. Its degree is \(1\) or \(3\) by A16, and (6) forces degree \(1\). Hence all simple components through \(p\) are lines, all flex tangents to \(L_i\) away from \(p\). The sharpened polar bound gives \(N_1\le4\), so the repeated components through \(p\), counted with their divisor multiplicities, contribute
\[
 R_{\mathrm{rep}}=16-N_1\ge12
\]
to the local contact.

### Rigidity of the common-hyperflex-line branch

Suppose the forced repeated component is a line \(R\) with \(I_p(R,L_i)=I_p(R,L_j)=4\). On \(R\simeq\mathbf P^1\), both quartic restrictions have divisor \(4p\). The restricted syzygy therefore supplies a scalar \(\mu\in\mathbf C^\times\) such that
\[
 A_j|_R=\mu A_i|_R,\qquad L_i|_R=-\mu^3L_j|_R.
\]
Thus \(R\mid(A_j-\mu A_i)\) and \(R\mid(L_i+\mu^3L_j)\). Write \(L_i+\mu^3L_j=RC\), with \(C\) cubic. Since \(L_i,L_j\) meet only at \(p\) with multiplicity \(16\), while \(R\cdot L_i=4p\), restriction to \(L_i\) gives \(\operatorname{div}(C|_{L_i})=12p=\operatorname{div}(R^3|_{L_i})\). Hence \(C-cR^3\) vanishes on the quartic \(L_i\) for some scalar \(c\); its degree is three, so \(C=cR^3\). The scalar is nonzero because \(L_i,L_j\) are not proportional. Consequently
\[
                         L_i+\mu^3L_j=cR^4.             \tag{7}
\]

Now write \(A_j-\mu A_i=R^tB\) with \(R\nmid B\). Neither \(A_i\) nor \(L_j\) is divisible by \(R\): otherwise \(R\mid A_i,A_j\), contrary to pairwise coprimality, or \(R\mid L_j\), contrary to smoothness. Expanding with (7) gives
\[
 P_{ij}=cR^4A_i^3+
 L_j\bigl(3\mu^2A_i^2R^tB+3\mu A_iR^{2t}B^2+R^{3t}B^3\bigr).
\]
In characteristic zero the leading coefficient of the parenthesis is nonzero modulo \(R\). If \(t<4\), it follows that \(v_R(P_{ij})=t\). If \(t\ge4\), then \(v_R(P_{ij})\ge4\), and the already established global multiplicity bound \(r=v_R(P_{ij})\le4\) forces \(r=4\). In either case, because \(r\ge2\), we obtain
\[
                         R^r\mid A_j-\mu A_i.
\]
Thus a multiplicity-\(r\) common-hyperflex line is accompanied by a septic-pencil member vanishing to order at least \(r\) along that line, while the quartic pencil contains \(R^4\). This is a conditional structural restriction, not an exclusion of the hyperflex branch.

The partition budget also bounds the type of each repeated component. Since \(H_{2,s}\le2\), \(\sigma_s\ge13\), and \(25+H_{2,s}=\sigma_s+2D_s\), we have \(D_s\le7\). A repeated component of degree \(c\) and multiplicity \(r\) therefore satisfies
\[
 (r-1)c\le7,\qquad (r-2)c\le2.
\]
In particular \(r\le4\); if \(r=3\), then \(c\le2\); if \(r=4\), then \(c=1\); and if \(r=2\), then \(c\le6\). Indeed, \(r=2,c=7\) would saturate \(D_s=7\), leave \(H_{2,s}=0\), and force \(\sigma_s=25-14=11\), contradicting \(\sigma_s\ge13\). These are necessary conditions, not a classification. There is a further exclusion: if every repeated component through \(p\) were a transverse line, let \(M_1\) be their number and let \(E=\sum_R(r_R-1)\) over these lines. Each is a flex tangent to \(L_i\), as are the \(N_1\) simple lines, so the sharpened polar bound gives \(N_1+M_1\le4\). Also \(E\le D_s\le7\). The total contact would then satisfy \(16=N_1+\sum_Rr_R=N_1+M_1+E\le11\), a contradiction. Hence at least one repeated component through \(p\) is either a line with contact four at \(p\) (a common hyperflex tangent) or has degree at least two.

The full \(k=16\) partition identity also gives a short list of possible budget profiles. We have \(4\le D_s\le7\), \(0\le H_{2,s}\le2\), \(13\le\sigma_s\le17\), and
\[
 \sigma_s=25+H_{2,s}-2D_s.
\]
Thus the only possible triples \((H_{2,s},D_s,\sigma_s)\) are
\[
 (0,4,17),(0,5,15),(0,6,13),
 (1,5,16),(1,6,14),
 (2,5,17),(2,6,15),(2,7,13).
\]
In particular, the distinct repeated-support degree \(D_s-H_{2,s}\) is between \(3\) and \(6\). The multiplicity structure is now explicit: \(H_{2,s}=0\) means all repeated factors are double; \(H_{2,s}=1\) means exactly one triple line and all other repeated factors are double; \(H_{2,s}=2\) means either one triple conic, two triple lines, or one quadruple line, with all remaining repeated factors double. Two arithmetically admissible local patterns illustrate the remaining issue: a double sextic through \(p\) with contact \(6\) to each quartic and four simple flex lines gives \((H_{2,s},D_s,\sigma_s)=(0,6,13)\); a double quartic with contact \(7\) and two simple flex lines gives \((0,4,17)\). These are budget-compatible possibilities only, not constructions or existence claims. The supporting script \`sims/enumerate_k16_local_patterns51.py\` exhaustively enumerates the finite multiplicity factorizations and through-\(p\) contact assignments under these necessary arithmetic constraints, including the joint flex-line cap \(N_1+M_1\le4\), and the Python regression asserts that every one of the eight profiles has at least one arithmetic pattern that the single-through-\(p\)-component candidates are exactly the eight triples displayed above, and that no surviving local pattern has only transverse repeated lines through \(p\). This enumeration does not test geometric realizability.


## What remains open

The no-repeated-through-\(p\) case is now excluded for every \(k=12,\ldots,16\), so a repeated component of the high-contact pair sum must pass through \(p\) throughout this long-chain range. The repeated component's local degree, multiplicity, branch structure, and contact with \(L_i,L_j\) are not yet classified. At \(k=16\), its total weighted contact is at least \(12\), every component of degree \(c\) and multiplicity \(r\) satisfies \((r-1)c\le7\) and \((r-2)c\le2\), and its two coefficient-quartic contact orders are congruent to \(c\) modulo \(3\). For \(k=12,\ldots,15\), the residual common-intersection support away from \(p\) can modify the componentwise congruence; the line-count argument controls simple lines but not the repeated component.

A promising geometric route is to normalize a repeated component \(R\). The restricted syzygy gives
\[
 \frac{L_i}{L_j}=-\left(\frac{A_j}{A_i}\right)^3
 \quad\text{in }k(R).
\]
If \(R\) is smooth, the two contact orders at \(p\) coincide at \(m\), and there are no other common zeros on \(R\), then the cube-root map has degree \(d_R=(4c-m)/3\). In the budget-compatible range, the minimal-degree cases \(d_R=c-1\) are \((c,m)=(2,5),(3,6),(4,7),(5,8)\); the next cases \((6,9)\) and \((7,10)\) are excluded because \(r m>16\) for a repeated component. These minimal pencils are automatically projection pencils: for a conic, a degree-one map is an isomorphism; for a smooth cubic, every degree-two line bundle is \(H(-p)\) for a point \(p\); and for smooth plane curves of degree \(c\ge4\), Noether's gonality theorem says every degree-\((c-1)\) morphism to \(\mathbf P^1\) is projection from a point. A modern account is Bastianelli--Cortini--De Poi, *The gonality theorem of Noether for hypersurfaces*, arXiv:1102.4550v2, Theorem 1.1 and Remark 4.5; it notes the gap in Noether's original proof and cites corrected proofs. Hence in all four minimal cases \(A_j/A_i=\ell_1/\ell_2\) on \(R\) for suitable linear forms, so \(R\) divides both \(A_j\ell_2-A_i\ell_1\) (degree \(8\)) and \(L_i\ell_2^3+L_j\ell_1^3\) (degree \(7\)), using the restricted syzygy. The corresponding low-degree divisibilities are therefore unconditional under the stated smoothness, equal-contact, and no-extra-common-zero hypotheses. There is also a first-order consequence of the double factor: write \(A_j\ell_2-A_i\ell_1=RB\) and \(L_i\ell_2^3+L_j\ell_1^3=RC\). Expanding \(P_{ij}\ell_2^3\) and using \(R^2\mid P_{ij}\) gives
\[
 R\mid A_iC+3L_j\ell_1^2B
\]
in characteristic different from \(3\). For \(c=4,5\), this is a further divisibility by \(R\) of a polynomial of degree \(14-c\), potentially constraining the cubic or quadratic quotients \(B,C\). If \(r\ge3\), write \(A_iC+3L_j\ell_1^2B=RD\); the same expansion and \(R^3\mid P_{ij}\) force the additional relation
\[
 R\mid A_iD+3L_j\ell_1B^2.
\]
If \(r=4\), write \(A_iD+3L_j\ell_1B^2=RE\); one further iteration yields
\[
 R\mid A_iE+L_jB^3.
\]
These higher-order conditions are natural tests for the triple- and quadruple-factor profiles. Thus the elementary gonality bound does not itself rule out these candidates, but it may interact with the global pair-partition constraints. Singular \(R\), multiple branches above \(p\), and unequal contact orders require separate treatment.

The next proof obligation is to combine these local constraints with the remaining pair-partition degree identities and the residual Jacobian factor, either to rule out the long-chain configuration or to derive a contradiction from the forced repeated component. This is a substantial partial reduction, not a complete proof of the original Dao four-cubes membership statement.

## Reproducibility

- Pair-only chain contact note: im-results/pair-only-chain-rigidity-agent51.md.
- Strict scalar arithmetic: sims/PairOnlyChain51.lean.
- New exact budget arithmetic: sims/PairOnlyDegreeBudget51.lean and sims/check_pair_only_degree_budget51.py.

The prior PairOnlyChain51.lean source had two incomplete Lean proof steps (the excluded-contact arithmetic and the residual-zero equivalence). They are repaired in the current revision; the corrected file compiles under Lean 4.36.0-rc2 with --trust=0 --error=hasSorry -DwarningAsError=true. The scalar checks formalize arithmetic consequences only, not the geometric inputs or the BMY theorem.
