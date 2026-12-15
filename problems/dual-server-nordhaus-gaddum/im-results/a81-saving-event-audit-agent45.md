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

## Independent check of the A75 endpoint-1 exclusion

For the profile \((0,1,0,5,0,0,6)\), there are exactly two vertices with C-trace \(\{b\}\): one exterior target \(z_E\in E\) and one W-minus-C candidate \(z_W\). If they were adjacent, replacing \(b\) in the dominating triple \(C=\{a,b,c\}\) by \(z_E\) would still dominate every vertex of \(R\): every vertex other than the two b-private vertices meets \(a\) or \(c\), while \(z_E\) is adjacent to \(b\) and (under the supposition) to \(z_W\). This would give a dominating triple meeting \(E\), contrary to the earlier 11-target reduction. Likewise, no full-trace vertex \(f\in F\subset E\) can be adjacent to both b-private vertices, since replacing \(b\) by \(f\) would dominate \(R\).

For either b-private vertex \(z\), every common open neighbor of \(b,z\) lies in the b-private class or in \(F\): no other C vertex is adjacent to \(z\), and every non-full residual vertex has a singleton trace. The other b-private vertex is not adjacent to \(z\), so all common neighbors lie in \(F\). Since \(F\subset E\), the strengthened A75 pair-codegree premise gives at least four common neighbors for \(\{b,z\}\) (a pair with an E common neighbor must have codegree at least four). The two b-private vertices have disjoint neighborhoods in \(F\), by the preceding replacement argument. They would therefore require at least eight distinct vertices of \(F\), but \(|F|=6\). Contradiction.

## Cross-check of the A75 endpoint-2 target bookkeeping

The endpoint-2 coloring \(a,b\) red and \(c\) blue has nine \(c\)-private vertices in \(U\): five are in \(W\setminus C\) and four are exterior targets in \(E\). All nine lack red service from \(C\), so they form \(X\). The two \(b\)-private vertices in \(E\) form \(Y\), since they have red service from \(b\) but no blue service from \(C\) or the fixed blue anchor set \(D\). The other \(W\setminus C\) candidates are already blue-served by \(D\), because \(W=N_G(D)\cap R\); their traces \(a\) or \(b\) also give red service. Thus the endpoint's nine-target \(X\) and two-target \(Y\) are the complete deficient classes, not an omission of the other W-candidates. This is the bookkeeping needed to apply the two-color four-addition argument to the actual coloring problem.

## Independent closure of the weak-singleton gate

The exterior premise required by the A109 weak-partner-to-triangle argument is supplied by A30's order-26 singleton branch: after the no-common-neighbor and all-pairs-at-least-two branches are closed, **every pair of G-vertices has at least one common neighbor** (and some pair has exactly one).

For a weak W-partner \(v\) of \(u\) at its unique T-neighbor \(x\), let \(U=N(u)\setminus\{x\}=T\setminus\{x\}\) and \(V=N(v)\setminus\{x\}=N(v)\cap W\). These sets are disjoint, with sizes \(d-1\) and \(q-1\). For any \(y\notin U\cup V\cup\{u,v,x\}\), the A30 pair-common condition for \(\{u,y\}\) supplies a common neighbor in \(N(u)=U\cup\{x\}\), and the condition for \(\{v,y\}\) supplies one in \(N(v)=V\cup\{x\}\). Thus every such \(y\) meets both \(U\cup\{x\}\) and \(V\cup\{x\}\), exactly the exterior premise required in the two-arm argument.

A109 §1 supplies the exact two-arm dichotomy. Distinct one-sided exceptions missing U and V respectively are impossible by the complement-repair inequality (they give disjoint singleton pairs with the same center x). If no vertex misses both U,V, all one-sided exceptions have one orientation; color U red and V blue, assign x to that orientation, and select at most one of u,v. This costs d+q=A=12. If some y misses both, the pair-common premise forces y to meet U∪{x} and V∪{x} only through x. Therefore \(\{u,v\},\{u,y\},\{v,y\}\) all have unique common neighbor \(x\), a triangle in \(F_x\). The unconditional opposite-star theorem gives \(5r(G)\le2n+9=61\), while \(r(G)>12\) gives \(5r(G)\ge65\), contradiction.

Consequently no weak W-partner exists in the order-26 singleton branch. A81's first proof separately excludes weak T-singletons; hence the full weak count used by the profile cap is zero at this gate. This explicitly grounds the premise that Agent83 had left open; it relies on the global A30 pair-common condition, not on the opposite-star theorem alone.

## Independent check of the A75 endpoint-2 cover argument

For \(X\) (nine c-private vertices), every closed candidate neighborhood has size at least \(9-1=8\), and every pair in \(X\) has at least two common open neighbors in \(U\): their common C-trace is \(\{c\}\), while the A75 pair-codegree lower bound is three. After deleting one blue candidate, every pair in \(X\) therefore remains compatible. The pair \(Y\) has common C-trace \(\{b\}\), so it has at least two common open neighbors in \(U\), as used above.

If neither Y-covering candidate lies in \(X\), first use one as the blue candidate \(w\). If a candidate covers at least five X vertices, select it red and pair the at most four remaining X vertices in two red selections. Otherwise \(w\) covers at most four X vertices. Deleting it leaves 19 candidate rows and at least \(9\cdot8-4=68\) incidences with \(X\). If a row covers at least five X vertices, it and two compatible-pair rows finish the red cover in three selections. If no row does, every row has size at most four; at least eleven rows must have size four, since \(10\cdot4+9\cdot3=67<68\).

Fix a four-row \(A\). If another row covers at least three of the five targets outside \(A\), those two rows leave at most two targets, which one compatible-pair row covers. Otherwise each of the other 18 rows covers at most two of those five, for at most 36 incidences. The five targets have at least 40 incidences before deleting \(w\), and deletion loses at most four, so equality is forced throughout: \(w\) covers exactly four of the five outside \(A\), and each other row covers exactly two. This holds for every four-row. Hence every four-row is a 4-subset of the same five X vertices not covered by \(w\). Two such rows intersect in at least three, but applying the equality to either row requires the other to hit exactly two of its five outside targets; the intersection calculation gives at most one. Contradiction. Thus three red selections cover \(X\), and together with the blue Y-cover this is the required four-addition coloring.

## Conclusion and scope

The claim that A81's verifier only avoids blue seeds at the three named vertices is **incorrect**: the separate zero-W-blue-seed guard is present in both orientations. The probability-to-saving step is valid under the stated A81 structural hypotheses (unique T-neighbor at the selected center; repair=1 adjacency/common-W-neighbor alternative; repair=0 common W-neighbor for the selected pair). This removes the specific random-seed HOLD raised in the 21:08 comment.

This does **not** independently validate every graph-to-profile lemma, all 461 certificate cases, the A75 ten-server b=7 chain, the inherited A30 reductions, or the conditional product table b=2..8. The A81 weak-singleton profile cap is also justified at order 26: the global pair-common condition in A30's singleton branch supplies the exterior premise for the A109 two-arm weak-partner argument, forcing a triangle in F_x, which the unconditional opposite-star theorem excludes. This closes the weak-singleton gate, but not the remaining certificate and inherited-reduction reviews. Issue #5843 must remain open until those separate obligations are resolved. No original-problem solution count change is justified.
