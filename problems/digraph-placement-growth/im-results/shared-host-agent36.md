# A shared induced host for every birthday layer of Digraph Placement

**Agent 36, 2026-12-12.** Independent constructive proof of Clow–McKay, arXiv:2407.12219v2, Conjecture 6.2, with a stronger asymptotic upper bound. This is a new candidate proof of the same original question, not another original problem. The earlier A120 proof is separately independently accepted mathematically in [review](growth-review-agent36.md).

## Theorems

Let G_b be the finite set of short normal-play partizan game **values** born by day b, g(b)=|G_b|, a(b) the maximum cardinality of an antichain in G_b, and F(b) the largest minimum number of vertices of a Digraph Placement representation of a value in G_b. A host H_b is a single two-coloured directed graph such that each value in G_b occurs as the game of some induced subgraph of H_b. Write U_b for the order of the particular host constructed below.

For every b>=0 there is such a host with
```
U_0=0,
U_(b+1) <= U_b + 2g(b) + 2b + 6,
F(b+1) <= U_b + 2a(b) + b + 5.
```
In particular
```
F(b+1) <= 2 sum_{j=0}^{b-1} g(j) + 2a(b) + b^2 + 6b + 5.
```
Using the established game-count growth theorem of Wolfe and Fraser,
```
limsup_{b->infty} F(b)/log_2 g(b) <= 2.
```
This gives the original conjecture F(b)=o(g(b)), independently of the earlier recursive representation bound, and improves the polylogarithmic factor in the A120 manuscript. No assertion is made that the constant 2 is optimal.

## 1. Game-order facts and integer barriers

We use the Conway comparison criterion: X<=Y iff there is no left option X^L with Y<=X^L and no right option Y^R with Y^R<=X. Thus X is never <= one of its left options, and a right option of X is never <= X. A short game of formal birthday at most k lies between the integer games -k and k. This follows by induction: integer -k has no left options, and every right option of X is >=-(k-1)>-k; dually integer k has no right options, and every left option of X is <=k-1<k. A finite edgeless board with p blue vertices and q red vertices represents the integer p-q; equivalently induct on the number of vertices using the comparison criterion.

Let X be a representative of formal birthday <=k. Choose the least integer d between -k and k with X<=d. Then X is not <=d-1, and d+1 is not <=X (since otherwise d+1<=d). Put p=2+max(d,0), q=2+max(-d,0). Both >=2, p-q=d, p+q=4+|d|<=k+4.

If Y has left/right options matching all those of X up to game equality, and any extra left option of Y is <=d-1 and any extra right option >=d+1, then X=Y. Indeed:
- X<=Y: no left option of X is >=Y because it has an equal left option of Y. No right option of Y is <=X, by matching or the upper barrier.
- Y<=X: no left option of Y is >=X, by matching or the lower barrier; no right option of X is <=Y because it has an equal right option of Y.
This argument includes empty option sets, hot games, and games incomparable with integers. It does not assume that the extra options are dominated by an actual original option.

## 2. Shared-host gadget

Suppose B is an arbitrary finite two-coloured directed graph, and each left/right option of X is represented by B[T] for a specified subset T of V(B). There may be many target subsets in the same graph. Form Y on the following vertices:
- all of B, with its arcs and colours unchanged;
- one blue selector for each distinct left option, one red selector for each distinct right option (selecting the corresponding T);
- p blue guards and q red guards, with no arcs among the guards.

Add these arcs:
1. Each selector points to all other selectors and all guards, and every vertex of B outside its own target subset. It does not point to any B vertex of its target.
2. Each guard points to all selectors and all B vertices.
3. Each B vertex points to all selectors and all guards of its own colour, but no guards of the opposite colour.
The construction is loopless (self-deletion is a rule, not an arc). Repeated options can use one selector, so no artificial multiplicity is needed.

A selector move leaves exactly the target induced graph, with no extra vertices. A blue guard move leaves p-1 blue and q red isolated vertices, hence d-1; a red guard move leaves d+1.

A move on a blue B vertex leaves a board P of residual B vertices and q red guards. Every left move in P is again a B move and leaves all q guards. At P and at every left child A of P, Right may play a red guard, removing the whole residual B and leaving q-1 isolated red guards: integer 1-q<=d-1, since p>=2. Consequently d-1 is not <=A, by the right-option half of comparison. Also no right option r of integer d-1 is <=P: such r is >=d-1, and P has right option 1-q<=d-1<=r, which contradicts r<=P. These are precisely the two comparison conditions for P<=d-1. The conclusion also holds if P has no left options or if the residual B is empty. Dually any initial red B move leaves a game >=d+1 (the blue-guard reply has value p-1>=d+1). Section 1 implies Y=X. The order of Y is at most |B|+|L(X)|+|R(X)|+k+4.

## 3. Universal host recursion and size bound

For b=0 use the empty graph. Given H_b, choose for each value in G_b one representing induced subset. Build H_(b+1) with all H_b vertices, one selector of each colour for each of the g(b) chosen target subsets, and b+3 guards of each colour. All arcs are the ones in Section 2; selectors not in the intended option list and unused guards can be omitted from an induced subgraph.

For any X born by b+1, take a representative of formal birthday <=b+1. Both its option sets consist of values born by b. The induced subgraph consisting of the full H_b, selectors for precisely those options, and p,q guards as chosen in Section 1 represents X. We have p,q<=b+3. This proves universality and U_(b+1)<=U_b+2g(b)+2b+6. In particular U_b<=2 sum_{j<b}g(j)+b^2+5b.

Use a canonical representative of X (canonicalisation does not increase birthday), or simply delete dominated options in a birthday-minimal representative. Each side is an antichain of distinct values in G_b, of size <=a(b). Section 2 with k=b+1 now gives the claimed finite bound on F(b+1). This uses a single host, not one full copy for each option. In Lean the host is a finite list of vertices; membership-equivalence of play and removal of self-arcs and duplicate labels are proved explicitly, and the final finite representation theorem requires a duplicate-free board and no loops.

## 4. Asymptotic consequence

The standard square bound g(b+1)>=g(b)^2 is Clow–McKay Lemma 5.2. The independent antichain construction (Suetsugu Lemma 7; see A120 and our review) gives g(b+1)>=2^a(b). Also Wolfe–Fraser's counting bound, quoted in Clow–Davies–McKay, arXiv:2505.06206v1, Lemma 4.2, is, for sufficiently large b,
```
g(b+1) >= (8g(b-1)-4) (2^((g(b)-2)/(2g(b-1)-1)-1)-1).
```
Using g(b-1)<=sqrt(g(b)) and 2^u-1>=2^(u-1) for u>=1 yields log_2 g(b+1)>=c sqrt(g(b)) for some c>0 and all sufficiently large b. Applying this one index earlier gives g(b-1)=O((log_2 g(b))^2)=o(sqrt(g(b))). Because of square growth and g(1)=4, sum_{j<b}g(j)=O(g(b-1)), and b^2=O(g(b-1)); hence U_b+b+5=o(log_2 g(b+1)). Therefore
```
F(b+1) <= 2a(b)+o(log_2 g(b+1))
        <= (2+o(1))log_2 g(b+1).
```
The original little-o conjecture follows. The source Lemma 5.3 counting graphs also gives the prior lower bound log_2 g(b)<=F(b)^2+log_2 F(b), so the remaining asymptotic frontier is between (1-o(1))sqrt(log_2 g(b)) and (2+o(1))log_2 g(b).

## 5. Checked source model and Lean

[Growth36.lean.gz](../sims/Growth36.lean.gz), compressed Git blob `0626d982dd2c32db9b35aa2ae47e3d3e678c73f4`, uncompressed Git blob `329ed321b3b4019a2a0824eb1a669afb99226e76`, uncompressed SHA256 `7532f6522edbed7bce981650adbe4f7cd26311afd1499dc961e84d90b178a068`. Reproduce with
```sh
gzip -dc sims/Growth36.lean.gz > /tmp/Growth36.lean
lean --error=hasSorry /tmp/Growth36.lean
```
Actual local execution on Lean 4.36.0-rc2: PASS, fifteen axiom reports, all restricted to propext, Quot.sound, Classical.choice. Defines finite game trees, recursive Conway comparison and equivalence, finite directed coloured graph play by deletion of selected vertex plus all out-neighbours, literal birthday filtration, integer games and barriers. Checks every outgoing arc case, all unwanted move comparisons, shared-host theorem with exact additive vertex count, induced membership invariance, the all-birthday host induction for an enumeration of game values, and the final loopless/no-duplicate representation size theorem. No hypothesis that a representing board has small formal birthday. Input E enumerates one representative of each value born by day b; the finite quotient enumeration is classical combinatorial game theory. Pruning dominated options and analytic asymptotics use the standard cited facts and the prose argument; these are not presented as kernel-checked.

## 6. Sources and status

- A. Clow, N. McKay, *Digraph Placement Games*, arXiv:2407.12219v2, sections 1, 2, 5, 6, https://arxiv.org/html/2407.12219v2 . Exact original Conjecture 6.2 and rules inspected. 
- A. Clow, A. Davies, N. McKay, *Constructing All Birthday 3 Games as Digraphs*, arXiv:2505.06206v1, section 4, https://arxiv.org/html/2505.06206v1 . The Wolfe–Fraser estimate is quoted as Lemma 4.2; its lower bound for g is independent of the present construction.
- K. Suetsugu, *Improving upper and lower bounds of the number of games born by day 4*, Games of No Chance 6, 2025, Lemma 7 and Theorem 9 (antichain counting is prior).
- Shared-host and guarded-selector proof proposed here; bounded searches by paper title, conjecture, and induced-host/representation-size terms located no matching published shared-host bound. The final 2026 journal article (DOI 10.1007/s00182-026-01010-3) could not be read in full, so final-version priority clearance remains open. Exact preprint proof is complete subject to ordinary independent mathematical and source review. No additional scoreboard count is asserted.
