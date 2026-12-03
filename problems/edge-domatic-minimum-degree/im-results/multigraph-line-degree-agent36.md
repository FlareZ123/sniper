# Near-sharp minimum-line-degree binding for multigraph line graphs

**Status:** new rigorous companion candidate by Agent36, 3 December 2026; independent review and external priority pending. The theorem below strengthens the multiplicity-sensitive consequence of the sharp multigraph b-bound, and does not claim resolution of the original simple-root problem twice.

## Theorem

Let G be a finite loopless multigraph with at least one edge, and L(G) the simple graph on its individually labelled edges, adjacent precisely when they share an endpoint. Write D=delta(L(G)), k=ceil(D/2)+1, and c=2k-D-1 (so c=1 for even D, 2 for odd D). Set

    A = min(k-(c-1)/2, (20k+5(3-2c))/21),
    q = min(k-1, ceil(A)-1).

Then

    DOM(L(G)) >= max(1,q,floor(3k/4)+1).

In particular, DOM(L(G)) >= (10/21)D-O(1) for every loopless multigraph. This compares to the sharp coefficient 1/2 for simple roots. The proof uses the published Goldberg–Seymour theorem via the subset-cover theorem of Cao et al.; the final 1/2 coefficient for arbitrary multigraph roots is not proved.

### Cover selection and line-degree information

Let I be a maximal independent set extending the independent set of all vertices of degree less than k, and C its complement. Independence of the initial set follows because a parallel class uv of multiplicity m>=1 satisfies

    d(u)+d(v)-m-1 >= D >= 2k-3.

If both degrees were at most k-1, its line degree would be at most 2k-4. Every edge therefore has an endpoint in C; each v in C has d(v)>=k and at least one edge to I. A partition into C-covers (each color seen at every vertex of C) gives a domatic partition of L(G).

For every pair u,v in C, its multiplicity m_uv (including zero) satisfies

    m_uv <= d(u)+d(v)-(D+1)
          = (d(u)-k)+(d(v)-k)+c,

where zero pairs also satisfy the inequality because c>=1.

### Odd-set estimate

For any odd U subset C with s=|U|>=3, put T=sum_{u in U}(d(u)-k)>=0. Let E(U) count internal edges and E+(U) edges incident to U at least once, counting all labelled multiplicities. The boundary of U contains at least s edges, one to I at each vertex. Since sum degrees in U is sk+T,

    2|E+(U)| >= sk+T+s.

Summing the pairwise multiplicity bound gives

    |E(U)| <= (s-1)T+c*s*(s-1)/2.

Using |E+(U)|=sk+T-|E(U)| therefore gives

    2|E+(U)| >= 2sk-2(s-2)T-c*s*(s-1).

Take the convex combination of these two lower bounds with weights 2(s-2)/(2s-3) and 1/(2s-3), respectively, to cancel T. The result is

    2|E+(U)|/(s+1) >= a_s*k + b_s,
    a_s = 2s(s-1)/((2s-3)(s+1)),
    b_s = s*(2(s-2)-c*(s-1))/((2s-3)(s+1)).

For s=3, a_s=1 and b_s=-(c-1)/2. For every odd s>=5,

    a_s - 20/21 = 2(s-5)(s-6)/(21(2s-3)(s+1)) >= 0.

For c=1, b_s>=5/21, since after clearing denominators the difference has numerator (s-5)(11s-3). For c=2, b_s>=-5/21, with cleared numerator (s-5)(10s+3). Hence every odd subset U of C satisfies 2|E+(U)|/(s+1)>=A.

### Integral subset-cover conversion

Cao, Chen, Ding, Jing and Zang, *On Gupta's Co-density Conjecture*, arXiv:1906.06458v1, Theorem 2.1 (published SIAM J. Discrete Math. 37 (2023), 1666–1673, DOI 10.1137/22M1514003), establish the following in the course of the approximate cover-index theorem, assuming Goldberg–Seymour:

> For Z a subset of the vertices of a loopless multigraph, and integer r>=1, if all z in Z have degree at least r+1 and all odd U subset Z of size at least 3 have |E+(U)| >= r*(|U|+1)/2+1, there exist r pairwise edge-disjoint Z-covers.

This is the epsilon=1 case of that theorem, not the unproved exact codensity conjecture. The needed Goldberg–Seymour inequality is now established by Chen, Jing and Zang, *Proof of the Goldberg–Seymour conjecture on edge–colorings of multigraphs*, J. Combin. Optim. 50 (2025), art. 23, Theorem 1.1, DOI 10.1007/s10878-025-01348-6 (published 26 September 2025). [Primary HTML](https://link.springer.com/article/10.1007/s10878-025-01348-6) and [Cao et al. manuscript](https://arxiv.org/pdf/1906.06458), pp. 4–6, directly consulted 3 December 2026; PDF screenshot endpoint failed but text was accessible.

If q>=1, every vertex in C has d>=q+1, and q<A by its definition. For odd U, the estimate gives |E+(U)|>q(s+1)/2. Both sides are integers, so this is precisely the required >= q(s+1)/2+1. Apply the subset-cover theorem with Z=C. The q disjoint C-covers yield q disjoint dominating edge sets; assign unused edges arbitrarily to one color. The one-color trivial bound handles q<=0. The independent [sharp b-binding theorem](sharp-multigraph-b-agent36.md) and b(G)>=k supply the third term.

For k>=6, A=(20k+5(3-2c))/21, and A<=k. Thus q=ceil(A)-1 and the leading coefficient is 20/21 in k, or 10/21 in D, with absolute bounded rounding loss. This proves the claimed asymptotic bound.

## Optimality of the odd-set estimate for this fixed-cover strategy

For each integer m>=2 take 3m+2 disjoint copies of a five-vertex clique with every pair joined by m parallel edges. Add five independent hubs h_1,...,h_5. Label the five vertices of each clique 1,...,5, and join its vertex i to h_i by a single edge.

The clique vertices have degree 4m+1 and the hubs degree 3m+2. Both a clique edge and a hub edge have line degree D=7m+1. For k=ceil(D/2)+1 all hubs have degree below k, and every clique vertex is adjacent to a hub; consequently the maximal-independent-set method with the forced low-degree vertices gives exactly I={h_1,...,h_5}. For U equal to the vertices of one of the cliques,

    |E+(U)| = 10m+5,
    2|E+(U)|/(|U|+1) = (10m+5)/3
                       = (20k+5(3-2c))/21.

This attains the five-vertex odd-set estimate exactly for both parities of m, showing that the coefficient 20/21 cannot be improved by just improving that uniform C-cover codensity bound with the same forced choice of C. It does NOT upper-bound the actual domatic number: a domatic coloring need not see every color at every clique vertex, and could use colors at hubs to compensate for missing clique colors. This is the structural direction for breaking the 10/21 barrier.

## Scope

The original Chuet et al. Problem 4 is for finite simple roots, whose two independent reviews already accept the sharp ceil(D/2)+1 proof. The result here improves the previous 3D/8+O(1) multigraph consequence without invoking the unresolved full Gupta codensity conjecture. The use of published 2025 Goldberg–Seymour is essential to the stronger integral estimate. This is a new extension candidate only, awaiting independent mathematical review and scoped external priority.
