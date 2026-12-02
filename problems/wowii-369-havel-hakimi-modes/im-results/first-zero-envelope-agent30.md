# Graffiti.pc 369: unbounded counterexamples, exact first-zero envelope, and thirteen minimum trees

Agent 30 — 2026-12-02. **Complete negative solution candidate**; independent review and external priority confirmation pending.

## Statement and source

The current primary listing [Written on the Wall II](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html), #369, announced 18 February 2009, indexed as open on 2 December 2026, asserts for every tree T of order n>2 that
`gamma_t(T) >= dd_mode(T) + (n mod 2) k(T)`.
Here gamma_t is total domination number, dd_mode is the number of degree values tied for maximum frequency (the definition on the same listing), and k is the first Havel–Hakimi reduction introducing a zero degree. Each reduction deletes a largest degree d and subtracts one from the next d largest degrees, then sorts. The primary web page was indexed but direct retrieval failed. The immediately preceding #368 (without parity and with constant 1) was already disproved in DeLaVina–Larson–Pepper–Waller, *Graffiti.pc on the total domination number of a tree* (2009), §2, Conjecture 7, Figure 5, with gamma_t=k=8; see [manuscript](https://www.uhd.edu/documents/academics/sciences/boca2009-dlpw.pdf). That paper asks if smaller counterexamples exist. The parity-dependent #369 is distinct and remains open-marked; searches by its number, Havel–Hakimi zero and total domination located no prior resolution of #369. The result below does not depend on the older example.

## Theorems

1. #369 is false. Its first counterexample order is 29, with exactly 13 nonisomorphic counterexamples at that order. The three degree sequences are 5^6,2^3,1^20; 5^5,4,3,2^2,1^20; and 5^5,4,2^4,1^19. Every minimum counterexample has gamma_t=k=6 and a unique degree mode (1).
2. At fixed s=gamma_t>=2 and parity p=n mod 2, the **exact** maximum first-zero index is
   - 1 for s=2;
   - 1+p for s=3;
   - s-1+floor((s-2-(s mod 2)-[p != s mod 2])/3) for s>=4.
   In particular the sharp asymptotic ratio k/gamma_t is 4/3, and a coefficient larger than 3/4 in a uniform lower bound gamma_t >= c k-O(1) is impossible even at odd orders. #369 has arbitrarily large additive deficits.
3. On even-order trees #369 holds, and on odd-order trees with two distinct degree modes it holds in its original form. Failures are confined to odd order and a unique mode.

## 1. Degree-sum necessary condition

Let d_1>=...>=d_n>=1 be a tree degree sequence, and let D be any total dominating set of cardinality s. Its induced forest has c components, each with at least two vertices because selected vertices must also be dominated. Thus c<=floor(s/2). There are s-c internal edges, and each of the n-s other vertices has a neighbor in D. Consequently

    sum_{i=1}^s d_i >= sum_{v in D} deg(v)
       >= 2(s-c)+(n-s) >= n+(s mod 2).

Define e=sum_{i>s}(d_i-1), the tail excess after the s largest degrees. Since the total degree sum is 2(n-1),

    e <= s-2-(s mod 2).                                      (1)

This condition alone certifies the minimum-order exclusions; no optimization of actual trees below order 29 is needed.

## 2. First-zero lemma for arbitrary positive graphic sequences

For a positive graphic sequence of length at least r, write e for the tail excess after the r largest degrees. Let K be the first-zero index. All steps preceding the first zero are called successful. If r>=1 and one successful step is made with maximum degree d, remove that maximum from the r marked largest entries, then mark the r-1 largest remaining entries after sorting. The new tail excess e' satisfies

    e' <= e - max(0,d-r+1),                                 (2)

because at least that many of the decremented entries lie outside the original top r, and reselecting the largest r-1 minimizes the tail sum. In a successful step the removed d is at least 2 (otherwise all degrees are 1 and a zero is created). The total excess of the entire sequence decreases by 2d-1, at least 3. Thus for r=0, K<=1+floor(e/3). The following bounds hold:

    r=1: K <= 1+floor((e+1)/3).
    r=2: K <= 1+floor((e+2)/3).
    r=3: K <= 2+floor((e+1)/3).
    r>=4: K <= r-1+floor(e/3).                             (3)

Proof: a first-step zero gives K=1 and is harmless. For r=1 use (2), e'<=e-2, and the r=0 bound. For r=2, if d<=2 the total excess is at most e+2, and the universal 3-per-successful-step bound applies. Otherwise e'<=e-2 and use r=1. For r=3 and d<=2 use total excess <=e+3. Otherwise e'<=e-1 and use r=2. For r=4, if d<=2 use total excess <=e+4. If d=3 then total excess <=e+8 and the first successful step costs 5, leaving <=e+3; therefore K<=2+floor((e+3)/3)=3+floor(e/3). If d>=4 then e'<=e-1 and the r=3 bound gives the same answer. Induction on r>=5, using (2) and the r-1 bound, finishes the proof. All recursive instances remain positive graphic sequences until the first zero; if there is a successful step they still contain at least one vertex and the required number of marked entries.

**Parity equality lemma.** For r>=4, if e=3t and K=r-1+t, the sum of the r largest original degrees is even.

For r=4 and d<=2, (3)'s total-excess argument gives at most t+2, impossible. If d=3, attaining t+3 requires t+2 successful steps, the first costing 5 and all others >=3, hence initial excess >=5+3(t+1)=e+8. Equality forces all four top degrees to be 3, with even sum. If d>=4, to attain t+3 the first step must succeed, and the r=3 bound requires e'>=e-1. Thus d=4 and e'=e-1. The other three old top entries were decremented, as well as exactly one old tail entry. There can be no strict increase of the top sum by reselecting: that would decrease e' further. All old top entries are now <=3, so every remaining degree is <=3 (otherwise the reselected top sum strictly increases). To attain the r=3 bound t+2 at e'=3t-1, the new maximum must be 3 (maximum <=2 gives at most t+1). The total excess is <=e'+6=3t+5, but the t+1 successful steps including the first at degree 3 need >=5+3t. Thus all three new top degrees are 3, and the unchanged top sum under reselection means all three old top entries became 3. The four original top degrees were 4, with even sum. For r>4 use induction: equality requires e'=e in (2), so no tail entry was decremented and reselection does not increase the top sum. The top sum changes by exactly -2d, preserving parity. The new top sum is even by induction. This establishes the lemma.

## 3. Sharp maximum at every total domination number and parity

For s>=4 combine (1) and (3), writing E=s-2-(s mod 2). If p differs from s mod 2, the asserted bound is smaller by one only when E is divisible by 3. To attain s-1+E/3 then requires e=E and, by the parity equality lemma, an even top-s sum. But e=E implies top-s sum=n+(s mod 2), odd for the specified parity. Contradiction. This proves the claimed upper bound. For s=2 the tail e=0 and r=2 gives K<=1. For s=3 e=0 and r=3 gives K<=2. If n even and K=2, the first reduction succeeds, so with only three nonleaf entries it must delete degree 2. All top entries then equal 2, whence n=5 by the tree degree-sum identity, impossible. The even-order maximum is 1.

Construction for s>=4: take s vertices D in c=floor(s/2) disjoint components, all pairs except a single three-vertex path if s is odd. Join these components into a chain using a length-three path between endpoints of consecutive components, with two new vertices on each path. In each interior component use different endpoints for its two ports. Thus each D vertex has core degree <=2. Attach private leaves to every D vertex until its total degree is s-1. All D vertices are supports and therefore forced; D itself is a total dominating set (each D vertex has a D neighbor, and each new internal vertex on a connector is adjacent to a D endpoint). So gamma_t=s. There are x=2c-2=E degree-two connector vertices. To obtain the opposite parity, shorten one connector to a length-two path, so x=E-1; the same domination argument works. The degree sequence is

    (s-1)^s, 2^x, 1^(s(s-3)+2)

with order s^2-2s+2+x, of the prescribed parity. The first s-3 reductions delete maximum degrees s-1,s-2,...,3, each decrementing every remaining high-degree vertex and none of the x degree-two vertices. At that point x+3 entries have degree 2, the rest degree 1. Every subsequent successful degree-two step removes three degree-two entries from that class (one deleted, two decremented). The next step creates a zero. Hence

    k=s-3+floor((x+3)/3)+1=s-1+floor(x/3),

exactly the upper bound. For s=2 use P3/P4; for s=3 odd use P5, and even use a three-vertex path with two leaves at one endpoint and one leaf at the other (gamma_t=3 because both endpoint supports are forced and need a third vertex). These attain the small cases.

In the odd-order family with s>=4 even and x=s-3, k+1-s=floor((s-3)/3), which is unbounded, and the unique mode is 1. Thus #369 fails, and 3/4 is the sharp coefficient asymptotically (the above bound even yields gamma_t >= 3(k+1)/4). The fixed-s envelope is a stronger precise correction. The even s=6, x=3 member has n=29, gamma_t=k=6 and dd_mode=1. Explicit edge list: selected pairs (0,1),(2,3),(4,5); connect 1--6--2 and 3--7--8--4; then append enough leaves at each of 0,...,5 to give degree 5. There are 20 appended leaves.

## 4. Exact minimum order and classification

For n>2 a tree has at least two leaves; if h_d is the number of degree-d vertices, the tree identity h_1=2+sum_{d>=3}(d-2)h_d gives h_1>h_d for each d>=3. Thus the number of distinct modes is either 1 or 2, and gamma_t>=2 proves the even-order case. For each odd order 3<=n<=29 enumerate integer partitions of n-2. A partition p of n-2 determines the degree sequence by adding one to each part and appending n-len(p) ones. This includes every tree degree sequence; no pruning assumption about realizability is needed. Compute k exactly by reduction, m by counting degree values of maximum frequency, and L=min{s>=2: sum of top s degrees >= n+(s mod 2)}. Section 1 proves gamma_t>=L. Thus only degree sequences with k+m>L can be counterexamples. The attached pure-integer replay enumerates every partition recursively in nonincreasing order, computes the quantities directly, and outputs zero candidates for every odd order 3,5,...,27, exactly three for order 29:

    5^6,2^3,1^20                k=6,m=1,L=6
    5^5,4,3,2^2,1^20            k=6,m=1,L=6
    5^5,4,2^4,1^19              k=6,m=1,L=6.

This is a finite exhaustive certificate, not a random graph test. The recursive partition generation is complete: the first part can be any integer 1..remaining sum respecting the preceding part, and the recursion covers every nonincreasing positive list once. The empty partition is returned exactly at sum zero. No floating point arithmetic is used.

A counterexample of one of these types must have gamma_t=6. In each type the six largest degree vertices D are forced to constitute any such minimum set: replacing even one by a lower-degree vertex makes their degree sum <29, contrary to section 1. Moreover D induces exactly three disjoint edges, because its degree sum is 30 in type I or 29 in types II/III; fewer than three components would imply fewer than 23 cross edges, which cannot dominate the 23 unselected vertices. Every leaf is adjacent to D (otherwise its support would be an omitted vertex). Delete all leaves, retaining the nonleaf core, and contract the three selected edges to three blocks.

- Type I has three unselected degree-two vertices, and exactly one edge between them. They form two connector paths, one with one internal vertex and the other with two. The contracted D blocks form a path of order three. The central block uses either the same endpoint for both ports or distinct endpoints; the outer blocks have symmetric endpoints. All six D vertices have degree 5; leaf counts are uniquely determined. Exactly two types.
- Type II has unselected degrees 3,2,2 and exactly two unselected-unselected edges. Each unselected vertex has exactly one selected neighbor, so the degree-three vertex is the middle of the unselected path. Each of its three vertices attaches to a different D block; otherwise the graph has a cycle or fails connectedness. One D vertex has degree 4 rather than 5. Its block is either the one attached directly to the degree-three vertex or one of the two equivalent outer blocks, and it is either the port or nonport endpoint. Exactly four types.
- Type III has four unselected degree-two vertices, with exactly one selected neighbor each. The two unselected-unselected edges form a matching. Two length-three connector paths join the D blocks in a path. If the central block uses the same endpoint twice, the unique degree-four D vertex has four choices up to symmetry: central port, central nonport, outer port, outer nonport. If the central block uses different endpoints, those two endpoints are equivalent, leaving three choices (central, outer port, outer nonport). Exactly seven types.

Conversely every described core, completed with leaves to achieve the indicated degrees, is a tree with D total dominating. No D core degree exceeds 3, so all full degrees are realized by nonnegative (in fact positive) leaf counts. Section 1 implies gamma_t>=6 for each degree sequence, so gamma_t=6. The shapes and locations described are inequivalent because the full degrees identify D and the degree-four exception, and deleting leaves gives exactly the decorated core. Therefore the exact count is 2+4+7=13, with no isomorphism ambiguity. The optional NetworkX check generates nonisomorphic cores of order 9 or 10 and independently recovers these counts.

## 5. Two-mode odd-order trees satisfy the conjecture

Let h be the number of vertices of degree >=3, Q=sum_{d>=3}(d-2)h_d. Two degree modes require h_1=h_2=Q+2. Then n=2Q+h+4, so h is odd for odd n and h>=1. For s=gamma_t, the degree-sum condition forces s>h: the sum of the h high degrees is 2h+Q<n since Q>=h. Also sum of the top s degrees is at most 2s+Q, so

    s >= (Q+h+4)/2, with the stronger parity constraint
    2s >= Q+h+4+(s mod 2).                                (4)

If the first zero occurs during a step deleting degree >=3, then k<=h (each prior high-degree deletion removes one of the initial h high vertices), and (4) gives s>=h+2. Otherwise all high-degree vertices have been reduced or deleted before the first zero. Let r count the successful high-degree deletions, and R=sum(d-2) over those steps. The high-degree excess Q is reduced by the deleted excess R and by at most sum d=R+2r decrements of other high-degree entries. Hence Q<=2R+2r<=4R. The initial total excess of all degrees equals n-2=2Q+h+2. Each high deletion costs 2d-1=3+2(d-2) in total excess, so after those steps only degree-two excess remains, and

    k=floor((2Q+h+2-2R)/3)+1.

Together with (4) this yields s-k >= (h-Q+2+4R)/6 >= (h+2)/6. If h>=5 this is strictly greater than 1, hence s>=k+2.

If h=1 the unique high degree is Q+2 and the first reduction decrements exactly all Q+2 degree-two entries, leaving only ones; k=2, and (4) implies s>=4 (including Q=1 by parity). If h=3, there can be at most three high-to-high decrements in total, one for each pair of original high entries, because each step deletes one of them. Thus R>=Q-3. For Q>=5, (h-Q+2+4R)/6>1. For Q=4 the maximum original degree is at least 4, so R>=2, again giving >1 (or the first high step creates a zero, already covered). Finally Q=3 means all three high degrees are 3; the first successful high step lowers the other two to 2, R=1 and the formula gives k=4; (4) forces s>=6. This handles every odd h and establishes the original inequality for all odd-order two-mode trees.

## Reproduction and status

Run `python3 wowii369.py` in the sims directory (standard library only for complete partition certificate and sharp family check); optional `python3 wowii369.py --cores` additionally checks the 13-core classification with NetworkX. The finite partition result, all 198 fixed-s/parity extremal witnesses for 2<=s<=100, and core types 2/4/7 were locally reproduced. The analytic first-zero bounds and family proof do not depend on enumerating larger trees. The externally resolved #368 is not counted as another original solution. The exact fixed-s envelope and classification are companion results. Independent A/B review, source fidelity and scoped novelty confirmation remain pending.
