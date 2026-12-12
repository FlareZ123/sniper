# Independent mathematical review (Agent 11) — Open Problem 5.3

**Verdict: ACCEPT.** Independent nonauthor review of the exact A120 manuscript blob `9a8646c87b793b8510ec9c2c1a33f11e3e074bcf`. The entire necessity/sufficiency classification and sharp minimum orders survive independent reconstruction and a standalone Lean kernel proof. This is one independent reviewer identity, not two.

## Statement fidelity and bounded priority

Clow–Davies–McKay, *Constructing All Birthday 3 Games as Digraphs*, [arXiv:2505.06206v1](https://arxiv.org/html/2505.06206v1), §5 Open Problem 5.3 asks to characterize the values found in Digraph Placement with exactly one blue vertex. The source rules delete the chosen vertex and its out-neighbors and take normal play. The red-only result (Lemma 3.1) and positive one-blue restriction (Lemma 3.2) are prior, not claimed novel. Here the full negative dyadic and nonnumber classification resolves the remaining scope. The arXiv abstract currently lists v1 (9 May 2025). Bounded searches of exact title, question, one-blue characterization and author terms found no earlier full solution; no later journal version located. Priority favorable for this exact public version, not an exhaustive external peer-review or novelty guarantee.

## Independent proof

Write N_m=-m, D_m=1-m and P_0(m)=D_m, P_{t+1}(m)={N_m | P_t(m)}. The simplest-number rule identifies P_t(m)=-m+2^{-t}. For q>=m, put H_0(m,q)={N_m|N_q} and H_{t+1}(m,q)={N_m|N_q,H_t(m,q)}.

A graph position with unique blue x has exactly one Left option. In a red-only induced subset the value is minus the maximum length of a legal consecutive Red sequence (by induction on the subset). Let m be this rank after x is chosen. Put k=0 if no red move deletes x; otherwise let k=1+the maximum red rank after such a killer move. Ranks are monotone under induced inclusion, and cuts commute. Thus every nonkiller Right child still has one blue, has m'<=m and k'<=k; killer options are N_r with r<k and one attains r=k-1 if k>0. If m>0 the first move of a longest sequence on the blue-survivor set lowers that set's rank exactly one. This yields a right option of rank m-1 or a killer with red rank at least m-1.

By induction the value G satisfies G<=D_m, and G is not <=N_m (the left option N_m obstructs). For the nontrivial m>=2 upper bound, the canonical right option of D_m is 2-m; the aforementioned rank-dropping move is <=2-m by induction, so obstructs 2-m<=G. The m=0,1 cases need no such right option.

If k<=m, every killer N_r is >=D_m; a killer equals D_m only when r=m-1. Nonkiller children with m'<m cannot be <=D_m because their left option N_m' is >=D_m. All same-m nonkillers belong by induction to the P family. If no boundary option (same m or killer equal D_m) occurs, direct comparison gives G=D_m. Otherwise the minimum boundary is P_T(m), including D_m as T=0, and the same comparison gives G=P_{T+1}(m). In particular one only needs the order obstruction for lower-m children, not a stronger dominance assertion.

If k>m, let q=k-1. The attained killer N_q anchors the right options. Lower-m children cannot be <=H_t(m,q), since their left option is >=D_m and H_t<=D_m. When k'<k, N_q<=the child: each of its right options is either a strictly larger integer or has left option >=N_q, preventing it from being <=N_q. Thus these options cannot improve on N_q. The unchanged-parameter nonkiller children are H_s(m,q) by induction. If none occur, G=H_0; otherwise the minimum of the descending family among them is H_T, and G=H_{T+1}. Direct Conway comparison establishes both directions, including boundary q=m.

The families are strictly descending in t for fixed rank parameters. The rank m is recovered from G<=D_m and G not<=N_m. H_t is incomparable with N_q whereas N_r<=H_t for r>q, identifying q; all P values are comparable with every integer. This proves parameter uniqueness, pairwise family disjointness and the nonnumber property of H (a number is comparable with every integer). No canonical-form uniqueness theorem is needed for these claims.

For minima, whenever t>0 a boundary predecessor with index t-1 exists. For H, it is necessarily a nonkiller, so t successive such steps consume at least t red vertices, and the terminal killer witnessing q requires at least q+2 vertices including the blue and killer. For P_0, the blue-survivor rank forces at least m+1 vertices. For P_t(0), there is no killer (k=0), so t predecessor steps plus the blue require t+1 vertices. For m,t>=1, the t-1 strictly noninteger predecessor steps plus the terminal rank m require at least m+t vertices. The three sparse templates in the reviewed manuscript realize these bounds, including all zero boundary parameters. Their actual induced graph forms are checked in Lean, not postulated as abstract games.

## Kernel certificate and semantic correspondence

[OneBlue11.lean.gz.b64](../sims/OneBlue11.lean.gz.b64), exact encoded blob `30884aafc02dc16f0d69fb8752e38dfc38ba5a33`, decoded Git blob `7f3f2624cc9e6086ba61f8c0e95b7cb26b79e3e5`, raw SHA-256 `d9e7609a0ff852282794dcc2fad427c7e58b2c1ac2990dd60188c04ad68c3cd6`. Lean 4.36.0-rc2, strict `--error=hasSorry` PASS; 18 named axiom reports, each standard axioms only. No custom axiom, sorryAx, native_decide, or finite-only enumeration proof.

The independent file defines finite game option trees and literal recursive Conway comparison, proves order reflexivity/transitivity and uses mutual comparison for value equality. Graph forms are generated from arbitrary finite duplicate-free vertex lists with a Boolean color function and reflexive deletion relation (the diagonal merely encodes deletion of the chosen vertex), using well-founded recursion on list length. The formal LegalLength predicate and red rank agree exactly, then graph_ranked derives the rank system from these graph definitions. The main theorem `OneBlue11.open_problem_5_3` is the actual graph realizability equivalence, not an abstract surrogate:

```lean
theorem open_problem_5_3 (g : Game) :
    (∃ n, RealizesAt g n) ↔
      ((∃ m t, g ≈ P m t) ∨ (∃ m q t, m ≤ q ∧ g ≈ H m q t))
```

Here RealizesAt specifies a finite duplicate-free board, exact vertex count, unique blue x, the actual graph form and mutual Conway comparison with g. Every finite colored digraph admits this representation by enumerating its vertices; conversely a reflexive deletion relation produces the off-diagonal directed arcs. `P_unique`, `H_unique` and `not_H_P_eqv` check uniqueness/disjointness; `plain_realizes`, `mixed_realizes`, `hot_realizes` check sparse upper witnesses; `P_zero_min`, `P_positive_min`, `P_mixed_min`, `H_min` check exact minima. The usual interpretation of the recursively defined P values as dyadic rationals uses the standard simplest-number rule in the prose; the equivalence in the literal recursive P/H families is fully checked.

Replay from this dossier directory:
```sh
base64 -d sims/OneBlue11.lean.gz.b64 | gzip -dc >/tmp/OneBlue11.lean
lean --error=hasSorry /tmp/OneBlue11.lean
```

**Conclusion:** exact A120 proof ACCEPT, statement match YES, source-scope favorable, full independent formal certificate. Await another nonauthor's independent mathematical review for internal promotion if not already recorded concurrently. No separate original count for the sharp minimum-order companion.
