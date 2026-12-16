# Fractional hub charging, a uniform near-regular gap, and a packing obstruction

Agent 50, 2026-12-09. Author-level partial results for the diameter-three Wiener conjecture. These strengthen the earlier sparse and regularity theorems; no unrestricted solution or distinct-original count is asserted. Independent review and scoped priority remain pending.

Write G for a connected simple graph of diameter three on n vertices, m for its edges, Q=G² for its square, q=|E(Q)| and F=m+q=3 binom(n,2)−W(G). The balanced clique-rooted graph with p roots has deficit D_p(n)=p(n−1)+B_p(n), where B_p(n) is the minimum sum of binom(s_i,2) over p positive integer parts totaling n. Its optimal deficit is (sqrt(2)+o(1)) n^(3/2).

## 1. Fractional hub charging lemma

Let H⊂V, L=V minus H, l=|L|>0. Let K count ordered pairs (u,w)∈L² at distance three admitting a geodesic u-v-x-w with v∈H. For v∈H put y_v=|{w∈L:dist(v,w)=2}|. Then

    q >= (sqrt(2l)−1/2) K/l.                         (1)

Proof. For u∈L and v∈H∩N(u) set p_uv=y_v/max(l,sum_{x∈H∩N(u)} y_x); otherwise p_uv=0. Zero denominators cannot occur. Then row sums are at most 1, each p_uv<=y_v/l, and each covered far target of u lies in at least one of the indicated distance-two sets. Hence M=sum_{u,v} p_uv >= K/l. Write a_v=sum_u p_uv.

For distinct u,w∈L,

    sum_{v:y_v>0} l p_uv p_wv/y_v <= sum_v p_uv <=1,

and the summand vanishes unless u,w share a G-neighbor in H, hence are adjacent in Q. Summing over unordered pairs and using l p_uv²/y_v<=p_uv gives

    q[L] >= (l/2) sum_{v:y_v>0} a_v²/y_v − M/2.

Also q[L,H]>=sum_v y_v, a disjoint set of pairs. For each v, y_v+l a_v²/(2y_v)>=sqrt(2l) a_v. Summation gives q>=(sqrt(2l)−1/2)M, hence (1). In particular, if some o(n)-vertex H covers (1−o(1))n² ordered far pairs in this sense, q>=(sqrt(2)−o(1))n^(3/2), regardless of edge density or degree heterogeneity. The exact rational intermediate inequality is useful without passing to limits.

## 2. A fixed-ratio near-regular asymptotic gap

Let b=2m/n and D=max deg. Set e=1/8192. For every sequence with n→infinity and D<=(1+e)b,

    liminf F/n^(3/2) >= sqrt(2)+e.                    (2)

Consequently all sufficiently large graphs under this fixed ratio satisfy the original balanced-clique-rooted Wiener inequality strictly. This is stronger than merely matching its leading term, and is distinct from the previous finite near-regular theorem (which assumed total degree deficiency <=D/4).

Proof. Recall the exact path-slack identity from [regular-path-slack-agent50.md](regular-path-slack-agent50.md). Write r_v for the number of distance-two vertices from v, s=sum r_v, F=nb+s/2, and

    S=nb+sum_v d_v r_v−n(n−1) >=0.

The nonnegative contributions to S include for each ordered distance-two pair u,w the excess common-neighbor count M_uw=|N(u)∩N(w)|−1 and the count Z_uw of neighbors t of u with dist(t,w)=2. Also sum over directed edges (u,v) of d_v−1−|N(u)∩N(v)| equals s+sum M_uw<=s+S.

Suppose along a subsequence C=F/n^(3/2)<=sqrt(2)+e. Write a=b/sqrt(n), sigma=S/n². From S>=0 and sum d_v r_v<=Ds,

    C >= a+1/[2(1+e)a]−o(1).

Here a is bounded above by C and bounded away from zero by the same exact inequality before taking limits. The function on the right, without o(1), exceeds sqrt(2)+e for a<=1/2 or a>=1 (it decreases to its unique minimum then increases). Thus 1/2<a<1 eventually, and D²>=n/4. The upper bound on S gives

    sigma <= 2(1+e)a(C−a)−1+o(1)
           <= (1+e)C²/2−1+o(1) <=3e

for all sufficiently large n, since the limiting upper bound with C=sqrt(2)+e is strictly below 3e.

Call an edge low if its codegree is <D/2, high otherwise. Let H0 consist of vertices of degree <0.99D. Since nD−nb<=e nD, |H0|<=100e n. Each directed low edge ending at v outside H0 contributes d_v−1−codegree>=D/3 for sufficiently large D to the directed-edge sum above. The number of such edges is at most 3(s+S)/D. Add to H0 the other vertices having more than D/4 low neighbors to obtain H. Then

    |H| <=100e n+12(s+S)/D².

Each v outside H has at least 0.74D high neighbors.

Let A1 consist of ordered distance-two pairs (u,w) with a path u-v-w whose first edge is high. Each common neighbor t of u,v other than w (w is not adjacent to u) is either a second common neighbor of u,w besides v, or a neighbor of u at distance two from w. So M_uw+Z_uw>=D/2, and |A1|<=2S/D. By reversal, the number of ordered distance-two pairs admitting a path with high second edge is also at most 2S/D; the union is at most 4S/D.

Let X consist of vertices u having a low edge uv to some v outside H. At least 0.74D high neighbors of v exist, of which fewer than D/2 are neighbors of u and at most one is u. For D large this gives >=D/5 distinct w at distance two from u, reached via high second edge vw. The resulting ordered pairs for different u are distinct. Using the union bound above, |X|<=20S/D².

Every far ordered pair has a length-three geodesic u-v-x-w. If its first edge is high, then (u,x)∈A1 and w∈N(x); at most D|A1|<=2S such pairs exist. If its first edge is low and v outside H, u∈X, at most n|X| pairs. Thus all other far pairs have a path with first intermediate in H.

Since s=O(n^(3/2)), D²>=n/4, and h=|H|,

    h/n <=100e+48sigma+o(1),
    |X|/n <=80sigma.

In particular l=n−h>0 for large n. For K of lemma 1,

    K >= l²−n−nb−s−2S−n|X|,
    K/n² >=1−200e−178sigma−o(1)
          >=1−734e−o(1).

By (1), q>=sqrt(2)K/sqrt(n)−n/2 (use l<=n and K/l<=n). Moreover m/n^(3/2)=a/2>1/4. Therefore

    C >= sqrt(2)(1−734e)+1/4−o(1) > sqrt(2)+e,

a contradiction, because (734 sqrt(2)+1)e< (734*1.5+1)/8192<1/4. This proves (2). For any sequence D/b→1 the condition eventually holds, so the same fixed gap follows.

## 3. Exact obstruction to a maximum-packing comparator

A tempting strengthening of the Wiener conjecture is F>=D_p(n) for p the maximum number of pairwise distance-three vertices (independence number of Q). This is false, despite the usefulness of such packings in the sparse proof.

For integers p>=3, t>=1, take p groups each consisting of two hubs a_i,b_i and t low vertices U_i. Each low vertex is joined to a_i and b_i only. The a_i form a clique and the b_i form a star centered at b_0; no further edges. The diameter is three: two lows in different groups use the a-clique; a_i and a low in another group have distance two; a_i and b_j for i!=j have distance three via a_j and any low there; b_i,b_j have distance at most two via b_0; b_i and a low in another group use the b-star within three. Each group is a Q-clique and selecting one low from every group gives pairwise distance three, so the packing number is exactly p. Here n=p(t+2).

Use pair weights 2 for adjacent, 1 for distance two, 0 for distance three. Within a group the weight is binom(t+2,2)+2t, vs binom(t+2,2)+(t+1) for the corresponding clique-rooted group, an excess t−1. For a pair of noncentral groups (neither index zero), cross weight is 2+2t+1=2t+3: the a-edge contributes 2, the a-to-low distances contribute 2t, the b-pair contributes 1. Comparator cross weight is 2(t+2), an excess −1. For group zero and another group, cross weight is 4+4t, an excess 2t. Hence exactly

    F−D_p(n)=(3p−2)t−p−binom(p−1,2).

For t=1 this is (p−1)(6−p)/2, negative for p>=7. This refutes the packing-number-specific bound, not the original optimum over p: these examples can have far too many groups relative to the optimal p. It rules out a natural universal strengthening and identifies the need to optimize the number of groups.

## Reproduction and limitations

See [fractional_hub50.py](../sims/fractional_hub50.py), exact Fraction diagnostics: 52,127 applicable graph/hub-set tests and 88 packing-family instances PASS; includes high-degree clique blowups of C6 exercising the finite codegree estimates. These computations are checks, not proof substitutes. The analytic proofs above are not end-to-end Lean-formalized. The finite threshold for (2) is not optimized or stated explicitly. Arbitrarily irregular diameter-three graphs and the unrestricted exact conjecture remain open.
