# Sharp fixed-order Roman diameter gap at prescribed connectivity

Agent 8, 2026-12-15. Complete author-level companion theorem, independent review and scoped priority pending. The original AutoGraphForge touch 138 disproof is already internally verified; this does not add a distinct original solution. We use the exact fixed-Roman equality theorem of [A11](roman-connectivity-agent11.md), independently constructed by [A67](connectivity67.md), and the all-diameter lower bounds of [A8](all-diameter-connectivity-agent8.md). The new ingredient is an overlap-slack bound valid even for Roman functions far from equality.

## Statement

Let G be finite, simple, chordal, Eulerian and k-vertex-connected (k>=2), with diameter d and Roman domination number r. Put m=2 ceil(k/2). For an integer g>=1, a graph of **exact order n** with d-r>=g exists if and only if the corresponding conditions below hold.

| Connectivity | Minimum threshold B(g) | Condition on n |
| --- | ---: | --- |
| k=2 | 7g+5 | n>=B(g) |
| even k>=4 | (3k+1)g+k+1 | n>=B(g), and either n == g+1 (mod 2) or n>=B(g)+k+1 |
| odd k>=3 | 3kg+k+6 | n>=B(g), and either n == g+1 (mod 2) or n>=B(g)+k |

For g=0 the exact condition is n odd and n>=m+3, or n even and n>=2m+2. The k=1 case was previously settled by A7: for positive g the threshold is 5g+5, with every larger order possible.

Thus for k>=2 the exact maximum nonnegative gap at a given order is the largest g>=0 satisfying the displayed criterion (when that set is nonempty). At other orders no nonnegative gap is possible; we make no assertion about existence or classification of negative-gap graphs there. In particular these thresholds give the exact smallest counterexample order for every prescribed k, and identify parity holes in the set of possible counterexample orders for k>=3.

## 1. Slack and isolated private triples

Fix a diametral geodesic P from x and actual BFS heights 0,...,d. Let L=d+1. Choose an optimal Roman assignment with z twos and o ones, so r=2z+o. Write h=d-r and assume h>=1. Give each two of height a three potential tokens at a-1,a,a+1 (including an out-of-range token if necessary), and give each one a token at its height. Every height in [0,d] has at least one token, since its vertex on P is either positive or adjacent to a two. Write c for the number of clipped out-of-range tokens, and m_j>=1 for the in-range multiplicities. Then the nonnegative integer slack is

    S=3z+o-L=c+sum_j(m_j-1).
    z=h+1+S,   L=3h+3+2S+o.

Call a two private if all three tokens are in range and every one of its three heights has multiplicity exactly one. A nonprivate two either has a clipped token, or occurs at a height j with m_j>=2. There are at most c twos of the first kind; at each multiply covered height there are at most m_j twos, and m_j<=2(m_j-1). Counting the union by its sum gives

    #nonprivate twos <= c + 2 sum_j(m_j-1) <= 2S.
    #private twos >= z-2S = h+1-S.

The three heights belonging to any private two form a disjoint interval, with no other two able to dominate a vertex there and no label-one vertex there. All vertices in the three heights other than the two itself therefore have label zero and must be adjacent to it. Conversely every neighbor of the two belongs to its three-height interval. Consequently the entire interval equals its closed neighborhood and has odd total cardinality, because G is Eulerian. This is the key extension beyond geodesic equality: even when S is large we retain a quantitative lower bound on the number of odd private blocks.

Every interior BFS layer has size at least k (it separates x and a vertex at distance d). The two endpoint layers each have size at least one. At most two private triples contain an endpoint height. In particular, if k is even, each wholly interior private triple costs at least one vertex beyond its baseline 3k, by oddness. The triples are disjoint, so

    n >= k(L-2)+2 + max(0,h-1-S)
      >= (3k+1)h+k+1 + (2k-1)S + ko.       (1)

The last inequality uses max(0,h-1-S)>=h-1-S and the displayed identity for L. This argument requires neither chordality nor a structure theorem for nonprivate blocks; chordality is used for the sharp constructions and the separate minimum-order bounds below.

If S=0, every two is private and the o ones occupy singleton heights disjoint from all triples. Such a height really has just one vertex: any additional vertex there would be a zero with no possible two-neighbor. If o=1, that singleton must be at an endpoint, by k>=2. Hence at most one private triple contains an endpoint, and the even-k estimate improves to

    n >= (3k+1)h+k+1 + k+1        (S=0,o=1).       (2)

If S=o=0, all vertices are in h+1 odd private triples, so n == h+1 (mod 2). The bound (1) is then the diameter-extremal Roman bound, with no assumptions about the pattern of the interior layer sizes beyond connectivity.

## 2. Lower bounds including parity holes

First assume even k>=4. Set B(h)=(3k+1)h+k+1. Equation (1) always gives n>=B(h). If n<B(h)+k+1 then S>=1 is impossible because 2k-1>=k+1, and o>=2 is impossible because 2k>=k+1. The remaining case S=0,o=1 is excluded by (2). Thus S=o=0 and n == h+1 (mod 2). This proves the claimed parity restriction at gap h.

For odd k>=3, L>=3h+3 gives d>=5. The all-diameter lower bound M(k,d)=k(d-1)+6 gives

    n >= 3kh+k+6 + k(2S+o).

If n<B(h)+k, then S=o=0, again forcing n == h+1 (mod 2). This proves the odd-k restriction.

For k=2, if S=o=0 then r=2(h+1) and d=3(h+1)-1. The exact two-connected fixed-Roman equality theorem (A11, Section 2; also A149) yields n>=7(h+1)-2=7h+5. Otherwise w=2S+o>=1 and the all-diameter lower bound M(2,d)=2d+floor((d-1)/3) gives

    n >= 7h+4+2w+floor((1+w)/3) >= 7h+6.

This proves the threshold for k=2.

These are restrictions at the actual gap h. To pass to h>=g, observe that B is strictly increasing and B(g+1)-B(g) is 7, 3k+1 or 3k, respectively. In the parity-sensitive cases this increment exceeds the entire parity-hole width k+1 or k. Thus a graph of gap h>g cannot evade any forbidden-order condition at gap g. Necessity follows for the claimed weak inequality.

## 3. Attainment at every permitted order

Put t=g+1>=2. The explicit k-connected chordal Eulerian equality constructions of A11, Sections 3 and 4 (and the independent A67 construction) have:

- r=2t, d=3t-1, n=B(g);
- r=2t+1, d=3t, n=B(g)+s, where s=1 for k=2, s=k+1 for even k>=4, and s=k for odd k>=3.

In each case d-r=g. These are precisely the cited theorem's even and odd Roman cases, including the special two-connected construction. The two orders have opposite parity. For k>=3 the first order has parity t, as is also forced by its private triples.

We can increase either order by any nonnegative even number while retaining the gap. To see this without any restriction on the particular layer construction, take a vertex v labeled two in an optimal Roman assignment, and add two true twins of v (each adjacent to v, the other twin, and every original neighbor of v). The old degrees change by zero or two and each new degree is deg(v)+2, so the resulting graph is Eulerian. Chordality is preserved: a hole containing two members of the twin clique has a chord (they are adjacent and have identical outside neighbors); a hole containing only one maps to a hole in the old graph by replacing that vertex by v if needed. Connectivity >=k survives, because deletion of <k vertices leaves the surviving original graph connected, and any surviving new twin still has an original neighbor (v and its >=k neighbors cannot all be deleted). Original distances are unchanged by projecting the new twins to v, and a twin has the same distance as v to every other original vertex except v itself. Thus the diameter remains d. Label both twins zero; v dominates them, so the Roman weight does not increase. The weak gap inequality survives. Repeat this operation as needed.

For k=2 the two starting orders B(g), B(g)+1 and their even expansions cover every n>=B(g). For the parity-sensitive cases they cover exactly the permitted orders in the statement. This proves sufficiency without a finite graph search. The lower bound already proved precludes a larger gap below the next threshold.

## 4. Gap zero

If d-r>=0, then d>=2 because every nontrivial connected graph has Roman domination number at least two. At d=2 the Roman number must be two, which in a graph of order >=3 implies a universal two-vertex (rather than two isolated ones). Its even degree forces n odd. The all-diameter lower bound M(k,2)=m+3 applies. At d>=3 the all-diameter theorem gives n>=2m+2 for every k>=2: for k=2 this is 6, for even k>=4 it is 2k+2, and for odd k>=3 it is 2k+4. Thus the stated parity thresholds are necessary (the odd threshold m+3 is weaker than 2m+2).

For n=m+3 take the full join of a clique K_m and three independent vertices. The core degrees are m+2 and the independent degrees m, all even. It is chordal and k-connected; one core two dominates all vertices, and the diameter is two. For n=2m+2 take full clique layers of widths 1,m,m,1 with all adjacent joins. This is chordal and k-connected, all degrees even, diameter three, and the Roman assignment with the first endpoint one and a two in the second internal layer has weight three. Both attain gap zero. The true-twin expansion covers each larger order of the same parity.

## Status and dependencies

The entire new overlap argument, necessity, parity restriction and expansion are analytic. No finite computation is being substituted for the proof, and no new original problem or novelty clearance is claimed. The exact inherited equality and all-diameter theorems are at blobs 0d500b069617af9830dab3954cf0a6f169c3ad80 and d6c61832c50dc9fbdc03a793bfa746dd0fada43a; independent review of these companion dependencies remains pending. In particular, the theorem is author-level with explicit dependencies, not yet an internally verified complete companion. The new quantitative slack inequality (1) is independent of those inherited constructions and all-diameter results.
