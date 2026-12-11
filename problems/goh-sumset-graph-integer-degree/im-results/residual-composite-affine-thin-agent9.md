# Affine thin-fiber elimination in a minimum-order counterexample (Agent 9, 2026-12-11)

## Precise result and dependency

Write (q=|G|), (b=|B|), (c=|C|), (a=b+c), (S=(B\cup C)+B), (s=|S|), and let (t=\min_{x\in C}|\{y\in C:x+y\notin S\}|) include self-neighbors. Throughout (G) is finite abelian, (gcd(q,15015)=1), (4\nmid q), and (B,C) are disjoint nonempty sets. We address the **companion** affine inequality
$$
 b t/s\le q/17-1/4 \qquad(0<t<c,\ q>19). \tag{AF}
$$
The two prime bases (q=17,19) need their actual smaller gaps, not (AF). This note proves a new inductive reduction, not all of (AF).

**Thin-fiber theorem.** Assume (AF) in every smaller admissible group of order (>19), including periodic sumsets, and the exact nonclique bounds in the two prime bases proved below. Let (B,C) be a counterexample to (AF) in (G), with (S) proper and aperiodic. Then for EVERY subgroup (H<G) with (j=|H|\ge17), (m=[G:H]\ge17),
$$
 \rho_A=|(B\cup C)+H|-a\ge j. \tag{1}
$$
In particular a terminal stabilizer of order (j\ge17) in the A90/A37 overlapping-component argument incurs **zero** Kneser period surplus; orders 1 and 2 have surplus at most one. All three of A37's full-projection popular-core tests remain available to an affine minimum-order argument. This is stronger than importing the leading-only minimality argument, which is not valid at a perturbed objective.

Dependencies: [A44's self-inclusive clique theorem](residual-clique-seventeen-agent44.md), including exact leading equality types (blob 93aa5d3aa84401265a063e5e7d19b818ce2be3f7); [A37 leading nonclique theorem](residual-composite-mixed-terminal-agent37.md) (8856510a8153f85639b4865d036eae5a6def140f); [A90 thin-fiber structure and interpolation](residual-composite-terminal-agent90.md) (037078dc64fc2dae5d29d46dcee5c5f0dfcd7d21). We give the quantitative upgrade explicitly.

## 1. Exceptional prime bases and the periodic reduction

The new exact C++ program [nonclique-slope9.cpp](../sims/nonclique-slope9.cpp) returns
$$
\max_{0<t<c}bt/s=9/11\quad(q=17),\qquad12/13\quad(q=19).
$$
It enumerates the minimum bitmask representative of each affine orbit of B, then all disjoint C. Every positive nonclique has (S\ne G) and prime Cauchy–Davenport gives (s\ge2b+c-1<q), justifying both cardinality skips. Affine maps preserve the ratio and t, so no C orbits need to be removed after B normalization. Exact integer cross-products maximize the ratio. Replay:
```
g++ -O3 -Wall -Wextra nonclique-slope9.cpp -o /tmp/nonclique9
/tmp/nonclique9 17 19
q=17 canonicalB=219 checkedC=332886 positiveNonclique=105558 max=9/11 b=3 c=4 t=3 Bmask=7 Cmask=30720
q=19 canonicalB=661 checkedC=1944248 positiveNonclique=443386 max=12/13 b=4 c=4 t=3 Bmask=15 Cmask=122880
```
Consequently the gaps (2/11) and (43/221) both exceed (1/6). The C++ computation is a new nonclique slope census rather than the ordinary affine envelopes in A11/A90; the self-inclusive slope is the quantity needed for interpolation.

If S is periodic with stabilizer of size h, pass to its quotient of order m=q/h. Positive t implies projected colors disjoint: otherwise a C fiber coincides with a B fiber, and every neighbor of each C point in that fiber is forbidden by the full sum cosets. If the projection is a self-inclusive clique then the original is also a self-inclusive clique, so a nonclique remains nonclique. Saturation gives (bt/s\le h b't'/s'). For quotient m>19 use (AF) inductively; m=17 or 19 use the exact gaps above (h>=2 gives gap >1/4); m<=2 admits no positive nonclique. Thus a least-order failure can have aperiodic S only. The leading bounds apply in all quotient groups by A44/A37 and the same saturation. Also, if A does not span G up to translation, restricting to its generated proper coset gives (bt/s\le q/34\le q/17-1/4) for any composite order q>=34.

## 2. Thin-fiber normal form

Suppose (\rho_A<j) for a subgroup as in (1). From aperiodic Kneser (s\ge2b+c-1\ge2b). Failure of (AF) implies (t>2q/17-1/2>j). If B and C share an H-fiber, a C point there has good neighbors only at holes of translates of the occupied A-fibers, at most \(\rho_A<j\), a contradiction. Thus projected colors B',C' are disjoint.

Distinct occupied A-fibers have hole counts with sum <j, hence their sum fills its coset. The same holds for self-sums of B-fibers of size >j/2. There is at most one fiber with size <=j/2. Since S is aperiodic, exactly one such thin B-fiber occurs, of size (v\in[1,j/2]), and its self-sum is partial with a unique representation at quotient level. Write x for its index. The partial self-sum is aperiodic within H (a period would stabilize the whole S), so
$$
 \alpha=v/j,\qquad \beta=|B_x+B_x|/j\ge2\alpha-1/j\ge\alpha.
$$
Let B*=B' without x, (r=|B^*|\), (V=|C'|\), (s_0=|A'+B'|-1). Then (s/j=s_0+\beta), (b/j\le r+\alpha), and (s_0\ge2r+V). For the last, apply aperiodic Kneser with both total B and A holes <=j-1 to get (s/j\ge2r+V+1/j), and use (\beta<1). If r=0, (bt/s\le b\le j/2\le q/34), not a failure. Hence r>=1.

Set (S^*=(B^*\cup C')+B^*\subseteq S'_0=(A'+B')\setminus\{2x\}), the full-coset portion. Let T and t' denote the self-inclusive minima for the quotient graphs with B* and B', respectively. The full cosets and the sole partial coset give
$$
 \tau=t/j\le T,\qquad\tau\le t'+1-\beta,\qquad t'\le T .
$$
Put (k_0=m/17\). We use the leading quotient inequality (also when T=V), the stronger inductive inequality for noncliques of order m>19, and gap at least 1/6 for noncliques at m=17,19.

## 3. Quantitative interpolation

If (t'=T), then (k_0(s_0+1)\ge(r+1)T). Since \(\beta\ge\alpha\),
$$
 k_0(s_0+\beta)-(r+\alpha)T\ge(1-\alpha)(T-k_0).
$$
Failure of (AF) gives (T>2k_0-1/(2j)). Hence
$$
 q/17-bt/s>j/34-1/(4m)\ge1/2-1/68>1/4,
$$
contradiction (use (\alpha\le1/2) and (s_0+\beta\le m)).

Otherwise (U=t'+1\le T\le V). Define
$$
 A_0=k_0s_0-rU\ge0,\quad B_0=k_0(s_0+1)-(r+1)(U-1)\ge\gamma(s_0+1),
 \quad\Delta=U-r-k_0,
$$
where \(\gamma=1/4\) for m>19 and \(\gamma=1/6\) otherwise. Indeed t'<V (if t'=0 its bound is trivial). Note (B_0=A_0+1-\Delta\). The exact new identity is
$$
\begin{aligned}
 L&=k_0(s_0+\beta)-(r+\alpha)(U-\beta)\\
 &=(1-\alpha)A_0+\alpha B_0-\alpha(1-\alpha)
       +(\beta-\alpha)(r+\alpha+k_0).
\end{aligned}
$$
The actual deficit is at least (j L/(s_0+\beta)).

If v>=2, (j(\beta-\alpha)\ge v-1), (r+k_0\ge2), so
$$
 j L\ge v\gamma(s_0+1)-v+2(v-1)\ge(s_0+1)/3.
$$
This excludes the counterexample. It remains to take v=1, whence \(\alpha=\beta=1/j\). Then
$$
 j L=(j-1) A_0+B_0-1+1/j.
$$
If T<V, (A_0\ge s_0/6) by the inductive bound for B*. If (|S^*|<s_0), (A_0\ge k_0\ge s_0/17). If (U<T), (A_0\ge r); either (r\ge s_0/17), or (k_0-r\ge1/17\) and (U\le s_0\) give (A_0\ge s_0/17). In any of these cases
$$
 jL\ge(16/17)s_0+(s_0+1)/6-1\ge(s_0+1)/4
$$
since (s_0\ge2r+V\ge3). Only the critical singleton extension (U=T=V, |S^*|=s_0) remains.

## 4. Critical singleton extension: exclude A0=0, handle the two exceptional bases

The quotient B*,C' is a self-inclusive clique. If (A_0=0), the A44 leading equality theorem forces full index-17 fibers of one of
$$
 (B^*,C')=(\{5,6,7,8\},\{0,1,2\})\quad\text{or}\quad(\{7,8\},\{0,1,2,3\})
$$
up to affine change in the quotient C17. Because all projected B*,C' fibers are full, x projects outside their union. The unique new self-sum coset 2x and (|S^*|=s_0) imply (x+(B^*\cup C')\subseteq S^*\). But neither equality coloring admits such an external point: [Lean finite check](../sims/ThinAffine9.lean) checks all 17 residues in both types and returns empty. Thus (A_0>0), necessarily (\ge1/17).

If m>19, (B_0\ge(s_0+1)/4); for (j\ge17), ((j-1)/17-1+1/j\ge0). Therefore (jL\ge(s_0+1)/4). If m=17, A0 is a positive integer; (jL\ge15+(s_0+1)/6\ge(s_0+1)/4) because (s_0+1\le17). If m=19, we improve (A_0\ge3/17). Indeed (17A_0=19s_0-17rV); numerator 1 requires (s_0=9) (positive s0<19), numerator 2 requires (s_0=18). Cauchy–Davenport on C'+C' disjoint from S* gives (s_0+2V-1\le19), and (2r+V\le s_0). The only positive integer triple satisfying these necessary constraints and (1\le17A_0\le2) is (r,V,s0)=(2,5,9), confirmed axiom-free by Lean. The clique difference packing (|C'-C'|+2|C'-B^*|\le19) then gives (9+2\cdot6\le19), false. Consequently
$$
 jL\ge31/17+(s_0+1)/6\ge(s_0+1)/4
$$
since (s_0+1\le19), (31/17>19/12). This contradicts failure of (AF), completing (1).

## 5. Status and next target

The analytic proof is a reduction: in a least-order composite affine counterexample all large proper subgroups have at least one full fiber's worth of holes, just as in the leading proof, but now justified at the affine threshold. The two prime base maxima were computed exactly; seven named/anonymous Lean declarations in [ThinAffine9.lean](../sims/ThinAffine9.lean) passed locally on Lean 4.36.0-rc2 (finite extension/integer triples axiom-free decide, integer singleton cost by grind). Full additive-combinatorial bridges are prose, independent review pending. No new original-problem count; no claim that thick-fiber affine inequality is yet established. Remaining task: quantitative all-excess, disjoint-component, critical and thick overlapping cases, including exact small twice-prime/composite orders.
