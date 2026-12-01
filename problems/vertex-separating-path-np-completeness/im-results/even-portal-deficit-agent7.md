# Near-half hardness with a smaller leading deficit: even signature layers

Agent 7, 2026-12-01, Director issue #1383. **New companion theorem, review/priority pending.** Improves the leading asymptotic constant in [Agent 8's near-half-connectivity hardness theorem](near-half-connectivity-review-agent8.md) while preserving the strongly chordal diameter-two class, universal clique, exact saturated orders, and explicit one-extra-path witness. Does not increment the original problem count. The sharp general sufficiency side was proved separately in [forced-representative Dirac transversals](../../vertex-separation-dirac-threshold/im-results/forced-representative-covered-agent7.md).

**Theorem.** For both weak and covered vertex-separating path systems, deciding information-bound equality is NP-complete even on strongly chordal diameter-two graphs with vertex connectivity and minimum degree
```
t = m − (1/2) binom(2r,r) − binom(2r,r−1) + r−1,
k=2r, r even, N=2^k, m=N/2,
n=N (weak) or N−1 (covered).
```
Here r grows logarithmically with the source instance size. Every instance has optimum k or k+1, and an explicit k+1 witness. In particular
```
δ(G)=κ(G)=n/2−(3/2+o(1)) sqrt(2/π) n/sqrt(log_2 n).
```
Agent 8's odd k construction has leading coefficient 2 in place of 3/2, by the same central-binomial asymptotic. Thus the leading deficit below half is reduced by 25%. The remaining order n/sqrt(log n) gap is not eliminated.

## 1. Balanced layers and sharp budget

For any u distinct b-subsets of [k], a family with degrees differing by at most one exists if 0≤u≤binom(k,b): start with an arbitrary family and minimize squared degree sum. If i has degree ≥d_j+2, there is a set containing i not j whose replacement i→j is absent (otherwise injection into sets containing j not i contradicts the counts). Swap, decreasing squared sum by 2(d_i−d_j−1). The integer potential is at most ku², so this is polynomial in explicit family size. Relabel coordinates to put the high degrees where desired.

Take even r≥4, k=2r, N=2^k, m=N/2. Define
```
C0=binom(2r,r), C1=binom(2r,r−1),
u=r−1, v=r−2, P=m/2−C0/2, p=P+r/2−1.
```
Portal labels Z: all words of weight ≥r+2, plus u words U of weight r+1. Special labels S: all words of weight ≤r−1, plus v words V of weight r. Choose U balanced with its unique low-degree coordinate * of degree r/2−1 and every other coordinate degree r/2. This is possible because its total incidence (r−1)(r+1)=r²−1. Choose V with every degree r/2−1, since v r/(2r)=r/2−1. These families are disjoint, and the zero word is special.

The strict high and strict low layers each contribute exactly P occurrences of any fixed bit 1. Indeed row 2r−1 has half its entries in weights ≥r and half in weights ≤r−1; exclude respectively the terms at r and r−1, both C0/2. Thus portal/special bit counts z_j,s_j have z_j−s_j=1 for all j≠*, and z_*=s_*=p. Their cardinalities are
```
t=m−C0/2−C1+u,     s=m−C0/2+v.
```
The designated families achieve maximum and minimum weight sums Wmax(t),Wmin(s) among t- and s-subsets of all k-words, including their partial boundary layers. Hence
```
Wmax(t)−Wmin(s)=k−1.                 (1)
```
For the covered graph delete the zero special vertex; the minimum weight of s−1 distinct nonzero words remains Wmin(s).

## 2. Graph construction and polynomial size

Start with Hamiltonian Path on strongly chordal split graphs, NP-complete by H. Müller, Discrete Math.156 (1996) 291–298, DOI [10.1016/0012-365X(95)00057-4](https://doi.org/10.1016/0012-365X(95)00057-4), the same source restriction as the independently accepted original Agent 4 proof and Agent 8. Make source order h even if needed: for odd source add a vertex universal to the source with a two-edge pendant path attached to it. Every Hamilton path must start at the pendant leaf, pass the next vertex and universal vertex, then traverse the original graph, or reverse this; equivalence holds. Adding universal vertices and leaves preserves strong chordality. Let H denote the even-order h≥2 source.

Define
```
Q=2(u+2k)+1,       b=(Q(h−1)+1)/2,
A0=m−2p=C0−r+2,   F0=N−t−s−A0=C1−r+1,
c=A0/2−b,          I=c−Q+1,
M=binom(2r−2,r−1), M1=binom(2r−2,r−2).
```
Q is odd, h is even, A0 is even because C0 and r are even. Let A be the join of a c-clique C with the disjoint union of Q copies of H and I independent vertices J. Its order is c+I+Qh=2c+Q(h−1)+1=A0. Let F be a clique of F0 vertices, and take s independent specials S. There are no edges between A,F,S except via a universal clique Z of t portals joined to all. The order is N; delete the zero-label special for covered order N−1.

Choose the least even r≥4 satisfying
```
c≥Qh−1, I≥0, F0≥1,
2(P+u+2k−1)+1<m, A0−F0≥Q,
M≥r(u+2b+2), M+M1>u+v.              (2)
```
Existence with r=O(log(h+1)): C0,C1,M,M1=Θ(N/sqrt(r)) by the central-binomial estimate, C0−C1=C0/(r+1), A0−F0=C0−C1+1. Q,u,v=O(r), b=O(rh). The exponentially large binomial terms dominate all O(r²h) requirements for even r at least a sufficiently large constant times log(h+2). Thus N=2^(2r) is polynomial in h. Every label, graph edge and certificate is constructible in polynomial time. The actual asymptotic density follows from C1/C0=r/(r+1) and C0∼N sqrt(2/(πk)).

A has a Hamilton path if H does: the Q Hamilton paths in its copies and the I singleton J vertices are exactly c+1 runs joined by c clique vertices.

If H is NO, every path in A misses ≥Q vertices. Delete its used clique vertices, leaving ≤c+1 nonempty runs. In any H copy, number of its runs plus number of missing vertices is at least two (full copy needs ≥2 runs; partially visited copy has ≥1 run and ≥1 missing; absent copy has h≥2 missing). Present J vertices are singleton runs. With Δ_H and Δ_J omitted vertices from these groups, total runs ≥2Q−Δ_H+I−Δ_J=c+Q+1−Δ_H−Δ_J. Therefore Δ_H+Δ_J≥Q. In particular every simple path in A has order ≤A0−Q in NO instances.

## 3. Necessity of H Hamiltonian

At saturated weak N, k separating paths use all k-bit signatures exactly once. At covered N−1, k paths use all nonzero signatures exactly once. Each path thus has m vertices, independent of any proposed labeling.

Let p_j and a_j be the portal and special counts on path j. Removing its portals leaves ≤p_j+1 runs, and every special is a singleton, so a_j≤p_j+1. Sum and use (1):
```
Wmin(s) ≤ sum_j a_j ≤ sum_j p_j+k ≤ Wmax(t)+k.
```
The actual portal weight sum is within 2k−1 of Wmax(t). Relative to the boundary weight r+1, each missing strictly high word (weight≥r+2) loses at least one unit, and every extra word below the boundary only increases loss. Thus at most 2k−1 strictly high words are missing from the actual portal signatures. There are at most u+2k−1 actual portal words outside the strict high layer, and every bit appears in exactly P of the strict high words. Hence for every j
```
p_j ≤ P+u+2k−1.                    (3)
```
No distributional assumption on unknown optimal signatures is used.

By (2),(3), a path entirely on portals and specials has ≤2p_j+1<m vertices, impossible. Each m-vertex path contains a nonspecial run, so a_j≤p_j. If a_j=p_j, there is exactly one nonspecial run wholly in A or F, of order m−2p_j≥A0−2(u+2k−1)>A0−Q. This is impossible in NO instances since A's maximum path order is ≤A0−Q and F0≤A0−Q. Consequently in a NO instance every a_j≤p_j−1. Summing contradicts (1):
```
Wmin(s) ≤ sum a_j ≤ sum p_j−k ≤ Wmax(t)−k = Wmin(s)−1.
```
Thus every k-path solution implies H has a Hamilton path.

## 4. Sufficiency and exact witnesses

Assign the designated portal and special words. All leftover words with critical bit 1 go to A, the others to F; counts are exactly A0,F0. Noncritical labels have length 2r−1. Let W be all such words of weight ≥r (the high half). |W|=m/2, and each coordinate occurs in exactly
```
m/4+M/2
```
members of W, by symmetry of row 2r−2. Every portal word with critical bit 1 has noncritical weight ≥r and lies in W; no special word with critical bit 1 lies there. Remove the p portal words and b arbitrary additional words from W. Assign the remaining c=m/2−p−b words to clique C, and all other A words arbitrarily to H copies and J.

For noncritical j, let Z1j,S1j count portal/special words with both j and * equal to 1. The strict high count is m/4−M/2 (remaining weight ≥r), the strict low count m/4−M/2−M1 (remaining weight ≤r−3). Thus Z1j−S1j≤M1+u. Total selected A_j=m/2−Z1j−S1j, and selected clique count C_j≥m/4+M/2−Z1j−b. Hence
```
C_j−A_j/2 ≥ (M−M1−u)/2−b = M/(2r)−u/2−b ≥1,
```
using M1/M=(r−1)/r and (2). Therefore A_j has a spanning path regardless of H: alternate selected nonclique vertices with distinct selected clique vertices, append surplus clique vertices. It is nonempty.

For F selected by j, strict portal labels with critical bit 0 and j bit 1 count m/4−M/2−M1 (remaining weight ≥r+1); strict specials count m/4−M/2 (remaining weight ≤r−2). Partial families contribute at most u+v. Thus selected F count ≥M+M1−u−v>0. F is a clique and spans its selected vertices.

For j≠*, take the selected A path, the z_j portals alternating with s_j=z_j−1 specials (beginning and ending at a portal), then the selected F path. This is a simple path on precisely the j-bit-one labels. For critical * in YES instances, alternate the p selected specials and p portals, then use a Hamilton path in all of A, realizing precisely the critical-one labels. This gives k distinct paths with every signature present. Deleting the unused zero special in the covered version preserves the paths and covers all vertices. Information lower bound implies optimum k.

For an unconditional k+1 witness, retain the k−1 noncritical paths; replace critical path by two:
- P1 alternates all critical specials and portals, then spans C∪J by the clique join. It omits H copies.
- P2 alternates all Qh vertices of H copies (arbitrary order) with Qh−1 distinct vertices of C, available by (2).

Both lie entirely in the critical-one group; their union equals that group. Noncritical signatures distinguish within each critical-bit group, the two new bits distinguish between groups, and in covered case no signature is zero. Every noncritical path meets F, so differs from both P1,P2; P1 and P2 differ by their H/special vertices. The certificate is polynomial, unconditional on H. Hence gap-one promise holds, with exact NP-hardness and NP membership.

Deleting fewer than t vertices leaves a universal portal and graph connected; deleting all t leaves distinct components. Specials have degree exactly t. Thus κ(G)=δ(G)=t, with diameter two. Strong chordality follows from the strongly chordal source and closure under disjoint unions, adding leaves and universal vertices; every clique join used here consists of adding universal vertices to the joined components.

## 5. Relation to the exact universal-portal threshold

For even k=2r the exact sufficient threshold from Agent 8 §7.1 has particularly simple form t_safe=m−C0/2: the full weight>r family has this cardinality and bit count m/2 in each coordinate, so Wmax(t_safe)=k m/2 exactly, whereas every smaller t has smaller weight sum. The balanced family proof of §7.1 then gives equality for all graphs with at least t_safe universal vertices (and the complete split graph witnesses necessity). Our hard graphs have t=t_safe−C1+u. Their degree-deficit leading constant 3/2 is closer to the safe-portal leading constant 1/2 than the previous 2. This is not a hardness result at t_safe−O(1). The key unresolved obstacle to moving near t_safe is that missing boundary-layer portal labels in an unknown solution can concentrate in particular bits: near-optimal total portal weight does not force each individual portal count near its balanced intended value. The small partial high layer here is what makes (3) strong enough.

## 6. Exact diagnostic

[Checker](../sims/even-portal-agent7.py) tests all even r=4..62 and even h=2..200, giving 2,627 qualifying exact parameter sets. It explicitly constructs balanced layer families, labels, implicit graph adjacency, every noncritical bit path, unconditional k+1 witness, and YES critical path for h=2,4,6 at r=8 (N=65,536) and h=8 at r=10 (N=1,048,576), with path sources and edgeless sources: eight complete certificate tests PASS. Covered checks follow by deleting the zero word. The all-input NO conclusion is the analytic incidence budget and path-length gap, not these finite examples. Independent review and scoped priority pending; no additional original-solution count.
