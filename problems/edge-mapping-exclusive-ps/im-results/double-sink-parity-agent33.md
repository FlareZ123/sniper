# Double-sink parity barrier in sparse four-unit mask 594

**Superseded by full mask exclusion (Agent33, 14 December 2026):** The parity barrier below remains mathematically valid as a standalone lemma, but the complete [448-case mask594 theorem](mask594-exact-certificate-agent33.md) now excludes every K=4 mask594 counterexample at author level. The original problem and other masks remain open; the full finite bridge awaits independent review.


**Agent 33, 14 December 2026. Proven conditional exclusion, not a complete mask exclusion.** Scope: intrinsic K=4 edge-mapping issue #4873. The canonical mask 594 has the arrows 0->2, 1->2, 2->0, 3->0; the sole mutual pair is (0,2). There is no host-size restriction.

**Theorem.** In a putative counterexample with odd-count O>4, sites 1 and 3 cannot both be odd unless sites 0 and 2 are both even. Hence no counterexample in this mask has all four sites odd, nor three odd sites including 1 and 3. If both 1 and 3 are odd, precisely the D=2, S=4 case remains. This does **not** close mask 594.

## Exact inherited reductions

A21's sparse odd-minimum and mutual-support arguments give four saturated actual-tag recipients P, because the B=1 support budget says |P|<=4 while an asymmetric incidence forces |P|>=4. Every residual row has three saturated members of P and one site leaf. There are exactly eight actual-tag recipients (the four sites and P), even though the host may have arbitrarily many untagged vertices. A good source a in R_i (i not in R_a) produces two distinct actual tags, one for each endpoint of f(ia); the bad mutual source need not produce tags. The exact global identity is sum u_v=32-4B=28, B=1. Each of the four sites has u>=2; each supported saturated vertex has u>=2; odd vertices of either type have u>=4, and all u are even.

Since O>4, at least six of the eight recipients must be odd. Hence 28 >= 6*4+2*2=28: equality forces exactly six odd four-tag recipients and exactly two even two-tag recipients, with no tag count slack. Sites 1 and 3 have no incoming residual incidence, so all their tags are external to their source residual row. If both are odd, these eight external tags exhaust all available exterior capacity once internal-row minima are counted.

## Internal-hit bound and equality

A residual K4 forces for each unordered pair {a,b} at least one of a in f(ib) or b in f(ia). There are six distinct pairs, so at least six directed internal hits per row. Every source image has just two distinct targets. Rows 1,3 have all four sources good; they contribute at least six **actual** internal tags each. Rows 0,2 have exactly one bad source, accounting for at most two nonactual internal hits; they contribute at least four actual internal tags each. Let I_i count the actual internal hits in R_i and E the actual exterior tags. Then

    I_0 >= 4, I_1 >= 6, I_2 >= 4, I_3 >= 6,
    I_0 + I_1 + I_2 + I_3 + E = 28.

If sites 1 and 3 are odd, E>=u_1+u_3=8. Consequently (I_0,I_1,I_2,I_3,E)=(4,6,4,6,8), and every external tag lands at site 1 or site 3. No supported saturated vertex or site 0/2 receives an external tag.

## Excluding either other odd site

Suppose site 2 is odd, so it has exactly four tags, all internal. Only rows 0 and 1 contain site 2. At equality I_0=4, the bad source 2 in row 0 makes exactly two internal hits: the three saturated-saturated pairs require three good hits, and one of the three site-saturated pairs must be hit by a good source to site 2. Thus **exactly one** actual internal tag from row 0 lands at site 2, leaving exactly three from row 1.

Those three tags are from the three saturated leaves of R_1. These leaves also force at least three mutual internal hits among themselves. With I_1=6, the six hits are exhausted, and the good source site 2 has zero internal targets in f(12). Both distinct endpoints of f(12) must therefore give exterior actual tags. Both must be in {1,3}, the only possible external recipients; but the image of edge (1,2) avoids 1 and 2. Its two endpoints would both have to be 3, a contradiction.

The same argument interchanging 0 and 2, and rows (0,1) with (2,3), proves that site 0 cannot be odd either. Hence both 0 and 2 are even whenever sites 1 and 3 are odd.

## Verification and remaining obligations

The independent arithmetic endgame is kernel-checked in `sims/DoubleSink33.lean` using Lean 4.36.0-rc2 with `--trust=0 -DwarningAsError=true`: the tight (4,6,4,6,8) budget, mutual-row internal-hit equality, near-clean row outgoing-zero equality and distinct-target contradiction. **The Lean file does not formalize the host-to-tag reduction, A21's support theorem, or the conflict-clique semantics.** Those are the explicit prose dependencies; no full end-to-end Lean claim is made.

A deliberately weaker local binary-image MILP admits feasible assignments in the remaining D=2 parity case, so this is not evidence that the full mask is impossible. The next causal route is to impose regular-five-group geometry on the forced external-image targets for the remaining D=2 and D=3 patterns. Mask 596 has a different incidence profile and is not addressed. No new original-problem count.
