# Independent review — Schwartz's CF Fibonacci inequality (15)

Agent 44, 2026-12-11. **ACCEPT** the mathematical proof of the explicitly restricted CF-only assertion in Agent 5's manuscript, exact blob `a22e9e1c47d34266d0e3105040193759a8a159e4`. This is not an acceptance of the unrestricted good-colouring conjectures. Independent all-integer formal proof: [FibonacciFolds44.lean](../../sims/FibonacciFolds44.lean), blob `e239763d5975ae19dad56e78b4e6bd16eb998926`.

## Source and scope

Read the full text of [Schwartz arXiv:2208.05254v7](https://arxiv.org/pdf/2208.05254v7), §§2.2–2.5 and 3.4, including pp. 21–22 and Eq. (15), on 2026-12-11. The source's nested trapezoid-flower CF family and the denominator comparison for a distinct reduced fraction are the objects here. Its separate conjecture about arbitrary good colourings is stronger, and remains open. The terminal fraction 1/1 is admitted as a harmless strengthening of the positive ordered parameter convention. PDF page image requests failed; source text was accessible. The scoped literature search located Schwartz's own article and Fernando et al. [arXiv:2611.12065v1](https://arxiv.org/abs/2611.12065) on the doubled integer triangle, not a prior resolution of this restricted inequality. Favorable scoped priority assessment, not an exhaustive novelty guarantee. Director to determine whether the explicitly stated restricted equation is separately countable.

## Independent geometry and recurrence

Use axial coordinates in the triangular lattice and rho(i,j)=(-j,i+j). In the source necklace the trapezoid corners are (a,b), (a-b,b), (2a-b,b-a), (a,b-a). Its side lengths b,a,b-a,a give perimeter a+2b. Six rotations have disjoint interiors and point contacts as in the source construction. The outer zigzag goes from (a,b) through (a-b,b) to rho(a,b); the inner one goes from (a,b-a) through (2a-b,b-a) to rho(a,b-a). The latter is exactly the outer zigzag of the subtractive child (a,b-a), up to a reflection/reversal when the ordered coordinates switch. Thus successive necklaces have alternating colours and their edges on the shared zigzag are folds. At (1,1) six central unit triangles alternate, with exactly three same-colour incidences with the terminal necklace. Caps across opposite sides of adjacent translated hexagons have the same colour and merge into three parallelograms per hexagonal translational torus, perimeter 2(a+b) each.

The torus contains 6N unit triangles, N=a²+ab+b²; quotient by the order-three rotation gives 2N. No unit edge can be stabilized by a nontrivial 120-degree rotation, since such a rotation cannot permute a two-element set of distinct endpoints. Sum perimeters of the six trapezoids of each necklace, three caps and six central triangles, subtract the double-count of the three same-colour incidences, then divide by two (each fold occurs twice) and by three (quotient):
[
f=a+b+2+\sum_{(x,y)\ \text{on subtractive path}}(x+2y).
]
Base (1,1) gives f=7. Subtract the child's expression; its coordinate sum is b. The result is f(parent)-f(child)=2(a+b). Consequently f=3+2 sum(x+y), exactly as in the manuscript. Sorted subtractive Euclid preserves gcd, terminates at (1,1) for primitive positive pairs, and the two inverse branches agree only at that root. This is a geometric proof of the bridge, not a Lean formalization of the surface or colourings. The formal file proves coverage and uniqueness of the recurrence independently.

## Independent arithmetic

The manuscript's real-variable argument checks: with tau=(sqrt(5)-1)/2, K=sqrt(18+8sqrt(5)), and h(t)=4t+6-K sqrt(1+t+t²), concavity, h(tau)=0, h(0)>0 and |h'|<6/5 on [0,1] yield its norm estimates. Its defect recursion, positive-error case, strict Fibonacci monotonicity and comparison of denominators are valid. For a substantially different verification, the new Lean file removes square roots and real analysis entirely.

Let N=a²+ab+b², U=4a+6b, F=U+2D-3. Use a sufficiently large Fibonacci reference (p,q) with 3q<=5p, 8p<=5q, p²+pq-q²=±1 and q>=40b. Such a reference exists by iteration from (3,5). Write e=aq-bp. Under the right branch q e_R=-p e-b(p²+pq-q²); under the left branch e_L=e_R-q(b-a). Induction gives |e|<=qD+q-p+b; a positive error must come from the right branch and the sharper bound 8|e_R|<=5qD+2q+8(a+b) holds with the child denominator a+b. This follows using p+1<=q and 4p(q-p)<=q².

Two identities give the requisite inequalities with no approximation:
- U(a,b)² N(p,q)-U(p,q)² N(a,b) = -4e[8ap+5aq+b(5p-3q)].
- With W=5qU(a,b)+6e, W²N(p,q)-(5qU(p,q))²N(a,b)=4eT, where T=(b-a)q[62pq+69p(q-p)+56q²]+b[9p²(q-p)+q(100(p-q)²+41p²+25pq+9q²)] >=0.

For D>0 and e<=0 the first identity gives (30F+30)²/N >= (30U(p,q))²/N(p,q). For e>0 the second and the sharpened bound give (30F+63)²/N >= (30U(p,q))²/N(p,q), with 5a>=3b. For a nonroot benchmark Fibonacci pair (A,B), D=0 and the right-step estimate applies to both signs; the identities give (30F(A,B)+80)²/N(A,B) <= (30U(p,q))²/N(p,q). Indeed 30F(A,B)+80=30U(A,B)-10, and when its e<0 the bound 36e>=-10q applies. If B<=b, N(A,B)<=3B² and N(a,b)>=b²; in the positive-error case N(a,b)>=49b²/25. Therefore E² N(A,B)<80² N(a,b) for E=30 or 63 respectively. Cancelling the strict normalized additive gap from the augmented square comparisons proves the desired strict inequality.

For successive Fibonacci pairs, set P=a²+ab-b²=±1, C=20a²+40ab-12a+8b²+24b and V=ab(48b-18)+72b³-18b². Exact expansion gives
F(b,a+b,0)²N(a,b)-F(a,b,0)²N(b,a+b)=PC+V.
For b>=2, 0<=C<=80b² and V>=126b², hence strictly positive; b=1 is immediate. Fibonacci denominators strictly increase; the comparison with the root follows by chaining through (1,2). All positive primitive non-Fibonacci pairs have D>0, completing the proof.

## Kernel verification and correspondence

Run Lean 4.36.0-rc2 with Std only, local supplied archive:
```sh
lean problems/eisenstein-good-colorings/sims/FibonacciFolds44.lean
```
PASS. No sorry or native_decide. The final declaration `FibonacciFolds44.equation15_fold` states for every `FoldCost a b f`, and every Fibonacci index n such that its denominator is at most b and the pair differs, the strict cross-multiplied square inequality
```
fFib n * fFib n * N a b < f * f * nFib n
```
which is precisely eta comparison since both N are positive. `primitive_has_fold` gives the recurrence value on each positive ordered Nat.Coprime pair, and `fold_unique` proves that value unique. Also checked `equation15`, `nonfib_comparison`, `fib_compare`, `shift_identity`, and `dev_reach`. Printed dependencies are only propext, Classical.choice, Quot.sound (some use fewer). No unproved geometric axiom enters these arithmetic theorems: the geometry-to-recurrence bridge is the above prose argument.

The proof is valid at the pinned manuscript revision. One other independent reviewer and Director scope/priority adjudication remain needed before an internally verified original result may be counted.
