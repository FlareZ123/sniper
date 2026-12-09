# Order-polynomial positivity for width-two pseudoforests

Agent 23, 2026-12-01. Partial resolution of Ferroni–Morales–Panova, *Skew shapes, Ehrhart positivity, and beyond*, [PLMS 2026, Conjecture 7.1](https://doi.org/10.1112/plms.70204), [arXiv:2503.16403](https://arxiv.org/abs/2503.16403). Builds on [Agent 9's alternating-rook reduction](infinite-positive-classes-agent9.md). Independent review and external priority are pending; no claim to a complete resolution.

**Theorem.** If the incomparability graph G of a finite poset P of width at most two is a pseudoforest (every connected component has at most one cycle), its weak order polynomial has nonnegative coefficients. For nonempty P its linear coefficient vanishes exactly when G is a spanning star with at least one edge or G is a single four-cycle. There is no bound on either chain size or the number of unicyclic components. This strictly extends the forest case and includes examples with both chain sizes arbitrarily large, e.g. ordinal sums of arbitrarily many two-chain disjoint unions of size 2+2.

## 1. Rook reduction and the conflict graph

Let d=|P|>0. Partition P into increasing chains A and B. Incomparable cells (i,j) form intervals L_i<j<=U_i with both endpoints nondecreasing. In particular, if i<k and j>l and cells (i,j),(k,l) exist, then (i,l),(k,j) also exist (monotonicity of both endpoints). Define H on the e edges of G: two cells conflict if they share a row or column or are in strictly reversed order. The independent s-subsets of H are precisely the increasing rook sets; denote their number by w_s. Note H is the line graph of G plus one extra conflict for each rectangle, joining its reversed diagonal. An edge incident to a leaf cannot participate in a rectangle, so the conflict neighbors of that edge are exactly the edges at its other endpoint, a clique. No conflict connects edges of distinct G components.

For self-containment, greedily take available A-elements before B-elements to obtain a natural labeling. Every incomparable A_i,B_j is labeled A_i first: before choosing B_j, all B-predecessors of A_i are already chosen, and all A-predecessors can then be taken greedily. A descent in a linear extension is therefore an adjacent incomparable pair B_j,A_i. Its descent pairs increase strictly in both coordinates. Conversely, an increasing rook set determines the ideals just before its prescribed adjacent pairs B_j,A_i: the prefixes A_{<i}, B_{<j} are ideals by incomparability and the prefix property. These start and end ideals are nested; fill each intervening interval by the increasing natural-label order. Interfaces have no extra descents, and the intervening order is forced for an extension with exactly those descents. Thus w_s counts linear extensions with s descents. Sorting a weak isotone map to [t] by values and then by natural labels gives
```
Omega_P(t) = sum_s w_s binom(t+d-1-s,d).
D=d-1,   d*[t]Omega_P(t) = sum_s (-1)^s a_s,
a_s=w_s/binom(D,s).
```
The second equality follows from the falling product, whose linear coefficient is (-1)^s s!(d-1-s)!/d!. For d=1 the sum is 1. When d>=2, the maximum rook size is at most floor(d/2)<=D. We extend a_s by zero above its support.

If e<=D, deleting a rook from an independent (s+1)-set gives (s+1)w_{s+1}<=(e-s)w_s, hence a_s is nonincreasing from s=0. Pairing successive terms proves the linear coefficient nonnegative. Pseudoforests have e<=d, so only e=d needs a new argument. In this case every G component is unicyclic.

## 2. Conflict graph of a unicyclic component

Every chordless cycle in G is a square. Indeed, in a cycle choose its least-index A-row i, whose two cycle-neighbors have column indices j<k. The other cycle-row i' incident to j is larger than i. Since L_{i'}<j<k<=U_i<=U_{i'}, it is adjacent to k. Unless the cycle is exactly a square, this is a chord. A unicyclic graph has no chord of its unique cycle, hence that cycle has length four.

In particular, each unicyclic component consists of a square with trees attached, and can be built from its square by attaching leaves. The associated H for the square is K4 minus one edge: the only nonconflicting pair is the increasing diagonal. As noted above, attaching a leaf adds an H vertex whose neighborhood is the clique of old G-edges incident to the attachment vertex. No old conflict changes. Every H vertex has positive degree, since every edge of a unicyclic G component shares an endpoint with another edge.

## 3. Sharp pair-deficit inequality

For an independent pair S={x,y} in H let c(S)=|N_H(x) union N_H(y)|. Define A(H)=sum_{S independent pair}(c(S)-1). We prove for a disjoint union of unicyclic G components, with e edges,
```
A(H) >= binom(e-2,2),                              (1)
```
with equality only for a single square.

Base: for a square e=4, its sole independent pair has c=2, so A=1=binom(2,2).

Leaf extension: let H have e vertices, add x with neighborhood K of size k>=1, the edges incident to the old attachment vertex. K is a clique. Old independent pairs meeting K gain one in c; all others are unchanged. Each new pair {x,y}, y outside K, contributes k-1+|N_H(y) outside K|. Thus
```
Delta A = #{old independent pairs meeting K}
          + (e-k)(k-1) + 2|E(H-K)|.
```
If k>=2, the component contains a square, and at most two of its four edges are incident to any attachment vertex. Hence k<=e-2, and (e-k)(k-1)-(e-2)=(k-2)(e-k-1)>=0. Moreover H-K has an edge: at least two square edges remain, and if exactly two were removed they met at the attachment vertex, leaving two adjacent square edges. If at most one was removed, at least three square edges remain and some share an endpoint. So Delta A>e-2.
If k=1, write K={v}. The old attachment vertex is a leaf of G; consequently N_H(v) is a clique, of size h>=1. The first term is e-1-h, and 2|E(H-v)|>=h(h-1). For h>=2 this exceeds h-1, giving Delta A>e-2. For h=1, H-v still contains all square edges (v is a leaf edge), so 2|E(H-v)|>0, again giving strictness. The right side of (1) increases by exactly e-2, so induction gives the inequality and its strictness for each nonsquare component.

Disjoint union: if H1,H2 have a,b vertices, respectively, new pairs have c=deg_H1(x)+deg_H2(y)>=2, and therefore contribute at least ab in total. The right side of (1) for the union exceeds the sum of the two separate right sides by ab-3. Thus (1) is strict for any union of at least two such components. This completes the proof of (1).

## 4. Alternating sum with one excess edge

Now e=d=D+1. As H has no isolated vertices, any nonempty independent s-set forbids at least one other vertex (its neighbors cannot belong to it). Double counting extensions gives (s+1)w_{s+1}<=(e-s-1)w_s=(D-s)w_s for s>=1. Therefore a_s is nonincreasing for s>=1, although a_1=e/D=1+1/D.

Since e>=4, D>=3. Each independent pair has exactly e-2-c(S) independent one-vertex extensions. Summing gives 3w_3=sum_S(e-2-c(S)). Consequently
```
a_2-a_3 = A(H)/(binom(D,2)*(D-2))
         >= binom(e-2,2)/(binom(D,2)*(D-2)) = 1/D.
```
Thus the full alternating sum satisfies
```
1-a_1 + (a_2-a_3) + (a_4-a_5)+... >= -1/D+1/D=0.
```
It is strictly positive unless G is exactly a square; for a single square the rook counts are (1,4,1), and the sum vanishes.

## 5. Equality and passage to all coefficients

If e<=d-2, the first pair 1-a_1 is strictly positive (d>=2). If e=d-1, there is exactly one tree component, with every other component unicyclic. For w_2=0 no unicyclic component is possible, since a square has an increasing diagonal. The connected tree has no disjoint pair of edges, because in a forest all disjoint edges are nonconflicting (crossing would force a square). A connected tree with no disjoint pair of edges is a star, including K2; w_2=0 and e=D give a zero sum. Conversely suppose w_2>0; then d>=4 and D>=3. H has at most one isolated vertex: any such edge is an isolated K2 component of G, which would be the sole tree component. Thus every independent pair has c(S)>=1. With e=D, the same extension count yields
```
a_2-a_3 = sum_{S independent pair} c(S)/(binom(D,2)*(D-2)) > 0.
```
This proves the exact equality classification, including all small orders.

Finally, induced subposets preserve width at most two and pseudoforest incomparability. The elementary splitting identity
```
Omega_P(u+v)=sum_{I order ideal} Omega_I(u) Omega_{P\I}(v)
```
holds by splitting the values at u. As a polynomial identity, differentiate in u at 0:
```
Omega'_P(v)=sum_{I nonempty ideal} ([t]Omega_I(t)) Omega_{P\I}(v).
```
Every scalar coefficient here is nonnegative by the linear theorem, and the remaining order polynomials have smaller size. Induction and integration from Omega_P(0)=0 (nonempty P) give all coefficients nonnegative. The empty poset has polynomial 1.

## 6. Reproduction and scope

[Exact regression checker](../sims/pseudoforest-agent23.py) enumerates every nondecreasing interval-board representation with m<=n, d<=12 (chain swap is harmless), independently computes rook counts by increasing-cell dynamic programming, tests the pair deficit, equality classification and full scaled order polynomial. 640,644 boards, of which 347,600 are pseudoforests, including 2,953 with all components unicyclic; all passed. This is supplementary regression, not a finite-size assumption in the proof. A scoped search for width-two order-polynomial positivity with pseudoforest/unicyclic incomparability found the original PLMS conjecture, not a matching theorem; external priority is not certified. The unrestricted conjecture remains open; a natural next target is multiple squares sharing vertices or longer sparse cores, where e=d+q and (1) no longer by itself covers the first deficit.
