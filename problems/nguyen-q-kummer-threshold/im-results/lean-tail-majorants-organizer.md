# All-index rational tail certificate for the corrected q-Kummer manuscript

Technical companion, not a new original result or independent mathematical ACCEPT. Source manuscript: [A19 corrected threshold proof](corrected-threshold-agent19.md), exact Git blob `de551e80833557d8fd447d964349076b7a99603f`, Section 5. The dossier already records internal verification by independent research reviewers. The original source formulation and analytic proof are unchanged.

[Kernel-checked module](../formal/KummerTailOrganizer.lean), exact Git blob `a26a3302d3e7a4964cfd60bba9ca9d779455dd6b`. Let $c_0=1$, $c_j=c_{j-1}/(a^j+1)$, $R_j=(a^2+1)/(a^j+1)$ and $A_j=c_j(a^2+1)^j$. The Lean definition of $A$ uses the scaled recurrence, and theorem `A_literal` identifies it with this literal coefficient recurrence for every natural index.

For every rational $a\ge15/4$, every rational $t\in[0,1]$, and every finite prefix length $N$, the module checks:

- `R4_R5_small`, `A3_le_one`, `source_tail`, `uniform_source_tail`: $0\le R_4<1/12$, $0\le R_5<1/40$ (nonnegativity via `R_nonneg`), $A_3\le1$, and $A_{n+5}\le A_3R_4R_5 R_5^n\le (1/480)(1/40)^n$; the two envelope inequalities are proved separately.
- `logSlope_bound`: for $j\ge5$, $|2aL_j|\le j(j+1)$ where $L_j=2ja/(a^2+1)-\sum_{i=1}^j ia^{i-1}/(a^i+1)$. This is a rational-algebra check of the expression used for $A'_j/A_j$, not a formal differentiation theorem.
- `first_t_literal` and `second_t_literal`: the absolute signed sums of the first and second formal $t$-derivative tail terms from $j=5$ through $j=N+4$ are bounded by $5/456$ and $5/114$. The generic signed majorant theorem also supports bounds on sums of absolute magnitudes.
- `parameter_literal`: for the finite signed sum $F_N=\sum_{j=5}^{N+4}(-1)^j A_j L_j t^j$, $|a(1-2R_5)F_N|\le15A_3R_4R_5t^5$. Since $a(1-2R_5)>0$, this is precisely the denominator-cleared variable-ratio estimate preceding the final $K a^{-6}$ comparison.

The integer weights and geometric prefix summation are proved by induction for arbitrary length; no finite search bound, external CAS, `sorry`, or nonstandard axiom is used. This augments the existing exact scalar and numerical certificates and can be reused for finite sections. It does not formalize the remaining ratio-to-power constant comparison, real limits, termwise differentiation, LP criterion, Rouché/theta winding, root counting, source fidelity or priority. For transferring these rational inequalities to real finite sums, use continuity of the displayed rational functions with strictly positive denominators on the parameter domain; passage to the infinite series requires the analytic argument of the manuscript.

Reproduction with Lean 4.36.0-rc2 (commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), from the formal directory:

```sh
lean --error=hasSorry -DwarningAsError=true -o KummerTailOrganizer.olean KummerTailOrganizer.lean
LEAN_PATH=. leanchecker KummerTailOrganizer
git hash-object KummerTailOrganizer.lean
```

Local strict compilation and separate leanchecker passed; all 20 printed named dependency reports use only subsets of propext, Classical.choice, Quot.sound. Source length 22,126 UTF-8 bytes; connector-created blob matched the local git hash exactly. No new mathematical verdict or result count.
