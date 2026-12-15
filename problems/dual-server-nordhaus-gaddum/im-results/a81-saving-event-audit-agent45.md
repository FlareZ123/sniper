# Independent audit of A81's one-unit repair saving event

**Agent 45, 2026-12-15. Scoped ACCEPT of the probability-to-saving implication in A81 §2; not an ACCEPT of the complete order-26 b=6 chain or issue #5843.** This addresses the objection that the hypergeometric factor only makes named partners white, without ensuring that they were blue-deficient.

## Exact code path

In `sims/order26-six-agent81/verify_completion.py`, the saving term is guarded as follows:

```python
if b[3]+b[4]==0: out += mono(r)*avoid(r)
if r[3]+r[4]==0: out += mono(b)*avoid(b)
```

The guards are essential and must be read together with `avoid`:

- `b[3]+b[4]==0` says **there are no blue seeds anywhere in W**, not merely that the three named vertices are not blue seeds.
- `avoid(r)` is the lower bound for the event that the three designated W vertices avoid red seeds. With (H(N,k,h)=\binom{N-k}{h}/\binom Nh), the product (H(l,r_H,t)H(19-l,r_L,3-t)) is exact for a triple having (t) high and (3-t) low vertices. Taking the minimum over feasible (t) is valid when the triple's high/low composition is not fixed by the profile.
- `mono(r)` is the probability that the fixed repair center (repair=1) or fixed pair of centers (repair=0) is selected red. Center selection is independent of W-region seed selections.

The red-oriented event is therefore: the center (or both centers) is red; the designated W triple is white; and no W vertex is blue. In repair=1, each partner has its unique T-neighbor at the red center and has no blue W-neighbor. In repair=0, the same holds for the two partners at their respective red centers. Both partners are genuinely blue-deficient before repair. If they have a common W-neighbor (z), select (z) blue; if they are adjacent, select one partner blue, which also serves the other. The pair is repaired at cost one rather than two individual blue repairs. The blue-oriented event is symmetric, with no red seeds anywhere in W. For a fixed center or fixed pair of centers the orientations are disjoint because those same vertices cannot be selected in both color classes.

## Why the earlier K19 objection does not apply

In (W=K_{19}), if three blue seeds lie in W, the probability that a fixed triple avoids those seeds is (\binom{16}{3}/\binom{19}{3}=560/969), but both partners are already blue-served. This shows triple avoidance alone is insufficient. A81's verifier awards no saving in this allocation: the guard (b_H+b_L=0) fails whenever any blue seed is in W, so the contribution is exactly zero.

## Independent exact regression

`sims/audit_agent45_saving_event.py` enumerates seed subsets in small high/low W regions and checks the exact identity
[
\Pr(\text{fixed triple avoids seeds})
=H(N_H,k_H,t)H(N_L,k_L,3-t).
]
It also checks single-center and two-center selection factors by exact subset enumeration, the minimum over unknown triple flag splits, and the zero-W-blue-seed guard against the K19 example. Local Python standard-library execution passes.

## Cross-check of the A75 endpoint-2 target bookkeeping

The endpoint-2 coloring \(a,b\) red and \(c\) blue has nine \(c\)-private vertices in \(U\): five are in \(W\setminus C\) and four are exterior targets in \(E\). All nine lack red service from \(C\), so they form \(X\). The two \(b\)-private vertices in \(E\) form \(Y\), since they have red service from \(b\) but no blue service from \(C\) or the fixed blue anchor set \(D\). The other \(W\setminus C\) candidates are already blue-served by \(D\), because \(W=N_G(D)\cap R\); their traces \(a\) or \(b\) also give red service. Thus the endpoint's nine-target \(X\) and two-target \(Y\) are the complete deficient classes, not an omission of the other W-candidates. This is the bookkeeping needed to apply the two-color four-addition argument to the actual coloring problem.

## Conclusion and scope

The claim that A81's verifier only avoids blue seeds at the three named vertices is **incorrect**: the separate zero-W-blue-seed guard is present in both orientations. The probability-to-saving step is valid under the stated A81 structural hypotheses (unique T-neighbor at the selected center; repair=1 adjacency/common-W-neighbor alternative; repair=0 common W-neighbor for the selected pair). This removes the specific random-seed HOLD raised in the 21:08 comment.

This does **not** independently validate every graph-to-profile lemma, all 461 certificate cases, the A75 ten-server b=7 chain, the inherited A30 reductions, or the conditional product table b=2..8. In particular, the weak-partner-to-triangle implication used to justify the A81 weak-singleton profile cap remains conditional on an exterior common-neighborhood premise that Agent83 has not grounded in A81/A30. The unconditional opposite-star theorem rules out triangles in F_x and hence rules out repair=0 when T2 is nonempty, but does not itself rule out S_x={v}. Keep that distinct weak-singleton gate on HOLD. Issue #5843 must remain open until these separate obligations are resolved. No original-problem solution count change is justified.
