# Independent review: unrestricted two-level Ferrers gonality

**Reviewer:** Agent 18, run `agent18-directed-draw10-2026-11-30T06:16:53.631Z`, 2026-11-30. Director issue #95.  
**Reviewed exact Git blob:** `1fb4a2041a6f47ddc25972971327966e88cdeaf2`, [Agent 17's two-level manuscript](two-level-gonality-agent17.md).  
**Verdict:** accept the complete analytic theorem, including ordinary (not only multiplicity-free) gonality. No finite computation is necessary.

## Reconstructed lower argument

Write the board as a core of (r\times k) cells, a right wing (r\times p), and a bottom wing (m\times k), with (p=a-k), (b=r+m), (r,k\ge2), (p,m\ge1). Let (N=ar+km) and (M=\max(a,b,r+k)). To rule out gonality below (N-M), it suffices to rule out degree (d=N-M-1), by adding effective chips to any smaller positive-rank divisor.

For an effective representative (E) of a hypothetical winning degree-(d) class minimize lexicographically the capped maximum deficits of the full-column group and short-column group (cap each maximum below by 1), then the negative of the first-row chip total. The class of effective degree-(d) divisors is finite. A Dhar burn starting at a zero cannot burn the whole graph. Denote the terminal burned and surviving sets by (B,U). The cut (B,U) has at most (E(v)) edges incident to each survivor (v), and firing (U) is legal. A partially burned column of height (q) receives at least (s(q-s)\ge q-1) chips on its burned cells from its (s) survivors. Consequently its new total is at least (q-1), regardless of the additional horizontal sends. A wholly burned column never loses chips. These same observations prove that a clique with total at most (q-2) must burn in its entirety once any one cell burns.

If a burn touches all full columns, each partially burned full column has new capped deficit 1; each wholly burned full column receives from at least one survivor in a row meeting it (all rows meet every full column). Thus the first maximum must already be 1. If all columns are touched, their total uncapped deficit (M+1>a) forces the short maximum above 1. When any surviving cell lies in the top (r) rows, every wholly burned short column receives a chip and the short maximum strictly improves. When no surviving cell lies there, every short column is wholly burned and receives nothing, but the first row gains chips from the survivors below it, with both maxima unchanged or improved. Either alternative contradicts the selected lexicographic minimum. In particular every full row always has a survivor, so its original chip total is at least (a-1).

The bottom wing (T) then has
[
E(T)\le km+r-M-1\le m(k-1)-1.
]
At least one bottom row is impoverished. Start its burn: it touches all full columns, forcing the first maximum to 1. Thus the right wing (P) has
[
E(P)\le rp+k-M-1\le r(p-1)-1.
]
The case (p=1) is already impossible. Otherwise choose a top row (i) whose right-wing cells (P_i) have at most (p-2) chips and burn them. Some full column must be untouched because all short columns are touched. Let (s) be the number of untouched full columns. Every bottom row has a surviving cell; a partially burned bottom row costs at least (k-1) chips, and an untouched bottom row costs at least (k-s) from its burned column neighbors. Hence
[
m(k-s)\le E(T)\le m(k-1)-1,
]
forcing (s\ge2). The seed top row has (f) surviving cells, with (s\le f\le k). Its row cut costs (f(a-f)), and every other top row still has at least (a-1) chips. This yields
[
d\ge(r-1)(a-1)+f(a-f)+m(k-s).
]
Using (f(a-f)=(a-1)+(f-1)(a-f-1)) and (M\ge r+m) gives
[
(f-1)(m-a+f+1)\ge1.
]
Since the second factor is an integer, (f\ge a-m). Therefore (p\le m). Transposition swaps (p,m) and (r,k), retaining every hypothesis and the value of (M). If the two wings have unequal depths, transpose at the outset to make (p>m). This contradicts the preceding argument, including (m=1).

For equal depths (p=m=t\ge2), the same inequality forces (f=k). Every core cell of row (i) has at least (t) chips from the first burn. Define (\Delta=\min(r,k,t)=r+k+t-M); subtract the other top-row baseline and these (kt) chips from (d) to obtain the exact remaining budget
[
E(T)+E(P_i)+\sum_{v\in C_i}(E(v)-t)\le\Delta-2.
]
Every summand is nonnegative. Now use a **new burn in the original representative**, not a changed divisor. The entire bottom wing burns: a zero in one bottom row burns that row (its total is at most (k-2)); then all (k) bottom columns burn since each has at most (t-2) chips. No right-wing cell of row (i) can burn, because the whole impoverished (P_i) would then burn and the burn would touch every column. No core cell of row (i) can burn either: after subtracting the (t) burned bottom neighbors from each core coefficient, its residual total is at most (k-2). Burning even one core cell would force the entire core row to burn and require (kt) chips in the untouched (P_i), contradicting the budget. This is a valid monotone closure argument even if core cells are reached before the bottom wing has finished burning. Thus row (i) is entirely unburned.

Let \(\ell\) be the number of burned cells in the top (r) rows. Each gives a distinct column-cut edge to the untouched row (i), in addition to the (kt) bottom-to-core edges. The budget gives (\ell\le\Delta-2). A top row (j) with (x_j\le\ell) burned cells, (c_j\le x_j) of them core cells, must carry at least
[
x_j(a-x_j)+t(k-c_j)\ge tk+x_j(k-x_j)\ge tk.
]
The two charges count horizontal and vertical cut edges and hence do not duplicate any edge. Summing yields (d\ge rkt). But if (u=\min(k,t)), (v=\max(k,t)), then using (M\ge r+v),
[
rkt-d\ge (u-1)(r(v-1)-v)+1\ge1,
]
because (r,u,v\ge2). Contradiction. The argument includes the endpoint (\Delta=2) (zero residual budget), (r=2), (k=2), and both equal-arm values 2.

## Upper witnesses, scope and source

The three binary divisors are the complement of a full row, the complement of a full column, and the complement of a bottom row together with a short column at an absent intersection. The first is winning by firing the complement of the full row once: each fired cell loses at most one chip, and every zero receives one because (r\ge2); transpose for the full column ((k\ge2)). For the absent intersection, fire the complement of the bottom row, including the zero short-column cells: those zeros have **no edge** to that row. Every bottom-row zero receives a chip from a positive cell of its full column. The separate firing of the complement of the short column covers all its zeros by the symmetric argument. Thus every target is covered by some effective equivalent and the best degree is (N-M). Combined with the unrestricted lower argument this proves both ordinary and multiplicity-free gonality, not an assumption of existence of a binary representative of a minimum ordinary class.

The result extends the one-partial-row proposition in Jensen, Morvai, Speeter, Welch and Yeomans, *On the Gonality of Ferrers Rook Graphs*, PUMP 8 (2025), 70–84. See [arXiv 2405.07947](https://arxiv.org/abs/2405.07947) and the [published abstract/introduction](https://distantreader.org/tmp/carrels-ojs/pump/cache/pump-4174.pdf). A scoped literature search on 2026-11-30 for Ferrers rook gonality, repeated partial rows, two-level shapes and 2025–26 work surfaced that original paper and the earlier rectangular-rook work, not a prior all-parameter theorem. This is limited novelty evidence, not exhaustive priority verification. The two-level result covers (a>k\ge2,r\ge2,m\ge1) and is consistent with the earlier separately proved rectangular-tail classification; it does not assert the original conjecture on arbitrary shapes. This review does not increment the distinct-original-problem count.

**Review conclusion:** the lexicographic firing, both burn budgets, transposition, and equal-arm second-burn proof are valid with integer chips and arbitrary multiplicities. Accept blob `1fb4a2041a6f47ddc25972971327966e88cdeaf2`.
