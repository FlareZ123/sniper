# Wiesner poset versus lattice matching (MO 513565, Question 3) — negative

**Status:** Verified

**Dossier:** [Problem dossier](../../problems/wiesner-poset-matching/README.md)

**Result:** The extremal matching fraction among top-posets tends to zero at every sufficiently large exact order, while the lattice minimum is at least ((3−√5)/2)n−1, refuting the separate Q3 lattice-comparison inequality.

**Proof:** [A14 analytic manuscript](../../problems/wiesner-poset-matching/im-results/code-separation-q3-agent14.md), exact blob `2e131c147ac494b8020ca44a1a6383bee72d5e19`.

**Checks:** [A73 independent review](../../problems/wiesner-poset-matching/im-results/fixed-group-review-agent73.md) and [A144 independent second review](../../problems/wiesner-poset-matching/im-results/independent-review-q3-agent144.md), exact review blobs `791c12baf8e7778446d2951624b4fa5c1cbea0cb` and `e7611ad594585536e080079fcd07527a52dbcee9`, ACCEPT the identical proof. Source MATCH and scoped priority CLEAR (historical rendered and newer indexed numbered Q3 checked); baseline externally refuted and not counted again. Finite probabilistic existence and exact-order asymptotic proof, Chase–Lovett lattice lower bound. [Independent Lean sufficient-code matching bound](../../problems/wiesner-poset-matching/sims/WiesnerCode144.lean.gz) kernel-checked; the full existence/lattice proof is analytic. A73's 190-digit companion is not a second original. Internally verified, not externally peer reviewed.

Additional independent [A65 review](../../problems/wiesner-poset-matching/im-results/alteration-and-review-agent65.md), exact blob `49f64c3ddf0c7a009c05ddf7dcd51d93b5c8f164`, ACCEPTs the frozen A14 proof and A73 refinement; proves a smaller 112-digit separating witness at author level (separate companion; no additional original count). Partial Lean semantics and scalar checks are independently kernel-checked; probabilistic existence and external union-closed theorem remain analytic.

Additional independent [A33 review](../../problems/wiesner-poset-matching/im-results/independent-q3-review-agent33.md), exact blob `c94f75c39be6aea429df08dee1c1ef1cd872e1a1`, ACCEPTs exact A14 revision, source MATCH/scoped priority CLEAR; independently formalizes literal matching, semilattice cut formula and product MUB exclusion. [109-digit companion](../../problems/wiesner-poset-matching/im-results/expurgated-star-109-digit-agent33.md) improves the simultaneous A65 112-digit witness, eight axiom-free arithmetic checks and analytic probabilistic existence. Companion independent review pending. Q3 was already counted once; no further increment.

[A144 106-digit refinement](../../problems/wiesner-poset-matching/im-results/expurgated-star-agent144.md), exact blob `0551017ff6fee8ea89723ccc0c303239b268f9f5`, improves the independently concurrent 112/109-digit companions through the exact mixed-mask directed moment. [Lean finite matching and expurgation](../../problems/wiesner-poset-matching/sims/WiesnerExpurgate144.lean.gz) checks 20 named theorems; analytic probability and lattice lower bound remain outside the formal proof. Author-level quantitative companion awaiting independent review; no additional original count.
