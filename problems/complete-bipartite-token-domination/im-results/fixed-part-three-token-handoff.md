# Three-token domination of complete bipartite graphs: fixed-part second-order theorem

Status: candidate analytic result, not independently reviewed or counted as a solved original problem. Unleased research handoff, isolated from main; the normal 70-minute lease lifecycle could not be completed in this invocation. Date: 2026-12-01.

## Statement and source context

Let F_k(G) have the k-subsets of V(G) as vertices; two are adjacent exactly when their symmetric difference is an edge of G. Write gamma for ordinary closed-neighborhood domination. Put

    T(n) = binom(n,2) - floor(n^2/4),
    r = floor(m/2), L = r binom(m,2).

**Theorem A.** For integers m >= 2 and n >= 6,

    T(n) + rn - L - 3L^2 <= gamma(F_3(K_{m,n}))
                           <= T(n) + rn + binom(m,3).

Consequently for every fixed m >= 2 the quadratic and linear terms are exact:

    gamma(F_3(K_{m,n})) = n^2/4 + (floor(m/2)-1/2)n + O_m(1).

**Theorem B.** For every n >= 46,

    gamma(F_3(K_{3,n})) = T(n) + n
                         = ceil(n^2/4) + floor(n/2).

**Theorem C (structure).** For fixed m >= 2, all minimum dominating sets, for sufficiently large n, have only O_m(1) selected all-B triples, duplicate selected B-pairs, all-A triples, and total deviations from r selected two-A configurations per B vertex. The graph of B-pairs not represented by a selected one-A configuration is bipartite, differs from a balanced complete bipartite graph by O_m(1) missing cross edges and O_m(1) imbalance in part sizes. This is a finite-defect reduction, not yet an exact all-m constant-term classification.

Literature: Chinman–Cortijo–Pedroni–Seong–Stenger, [The domination number of the k-token graph of the complete bipartite graph K_{m,n}](https://arxiv.org/abs/2610.28936), 20 October 2026, Theorem 1.2 gives general degree/independence bounds for k >= 3. Benítez-Bobadilla–Contreras-Mendoza–Gómez-Galicia–Trujillo-Negrete, [Domination in token graphs of graphs with domination number two](https://arxiv.org/abs/2611.15124), 11 November 2026, Section 3.2 establishes the exact m=2 three-token formula T(n)+n-2 (their total host order is n+2 in our notation), fixed-k leading Turán asymptotics for m=2, and the balanced m=n leading asymptotic. The fixed m>=3 regime is not covered by those stated results. A scoped search and the current repository portfolio did not identify a corresponding exact m=3 or fixed-m linear-term result; priority is not certified. No claim is made that Theorem B settles an explicitly numbered conjecture.

## 1. Layer notation and a triangle estimate

Let A,B be the bipartition with sizes m,n. For a dominating set D, let D_i consist of its triples with i vertices in A. Write x=|D_0|, y=|D_1|, z=|D_2|, w=|D_3|. Adjacencies change i by exactly one.

Let P be the set of unordered B-pairs that occur in a selected triple of D_1. Put d=y-|P| >= 0. Define H on B by E(H)=binom(B,2) minus P, and let e=|E(H)|.

Every triangle of H must itself belong to D_0: otherwise its three-vertex configuration has no neighbor in D_1. Thus the triangle count t(H) is at most x.

For any graph J of order N with E edges and t triangles, summing common neighbors over the edges gives

    3t >= sum_v deg(v)^2 - NE >= 4E^2/N - NE.

If E >= N^2/4, this is at least N(E-N^2/4). If E is smaller the desired bound is automatic. Since N^2/4-floor(N^2/4) <= 1/4, in all cases

    E <= floor(N^2/4) + 3t/N + 1/4.                 (1)

Apply (1) to H, and use y=binom(n,2)-e+d:

    x+y >= T(n)+(1-3/n)x+d-1/4.                    (2)

In particular, for n>=6, integrality gives x+y>=T(n).

## 2. Upper construction

Partition B into L_B,R_B with sizes floor(n/2),ceil(n/2). Select one D_1 triple per B-pair within a part, for a total of T(n) triples. No D_0 triples are selected.

If m is even, choose a fixed perfect matching of A and select its r edges with every b in B as D_2. The label in A used on each selected D_1 triple can be arbitrary.

If m is odd (hence >=3), choose distinct labels a_L,a_R in A. For each b in part S choose a fixed perfect matching on A minus a_S, and select all r associated D_2 triples. Label every selected within-S B-pair in D_1 by a_S.

In either case select all binom(m,3) all-A triples as D_3 (empty when m=2).

Verification:
* Every all-B triple contains a pair in one of the two parts, hence is adjacent to a selected D_1 triple.
* A one-A triple {a,b,c} is dominated by D_2 whenever a is matched at b or c: add the matching partner and remove the other B vertex. In the even case this is automatic. In the odd case a can be unmatched at both b,c only if they belong to the same part S and a=a_S, in which case the triple is selected in D_1.
* If m>=3, every two-A triple is adjacent to a selected all-A triple by adding a third A vertex in place of its B vertex. If m=2, every two-A triple was itself selected.
* Every all-A triple is selected.

Thus the upper bound in Theorem A holds. For m=3 the same construction needs no D_3 when n>=4: a two-A triple not selected contains the unique unmatched label a_S, and is adjacent to a selected D_1 triple with that label, its B vertex b, and another vertex of S. Both B parts have size at least 2. The sole all-A triple is adjacent to any selected D_2 triple. Hence

    gamma(F_3(K_{3,n})) <= T(n)+n  (n>=4).           (3)

## 3. Pairwise uncovered-label charge

For a in A let U_a be the set of b in B such that no selected D_2 triple contains both a and b. Let z_b be the number of selected D_2 triples with B vertex b.

Fix two distinct labels a,a'. For any pair {b,c} inside U_a intersect U_a', neither one-A configuration with labels a,a' can have a D_2 neighbor. Unless some selected D_0 triple contains {b,c}, both one-A configurations must therefore themselves belong to D_1. The number of B-pairs covered by D_0 triples is at most 3x. Every pair represented by two or more selected D_1 triples contributes at least one to d. Consequently, with s=3x+d,

    binom(|U_a intersect U_a'|,2) <= s.              (4)

Call b deficient if z_b<r, and write q for the number of deficient vertices. Each deficient vertex has at least two uncovered labels, since a D_2 triple covers only two A labels and m-2(r-1)>=2. Thus (4) and the union bound give

    q <= binom(m,2)(1+sqrt(2s)).
    z >= r(n-q).                                   (5)

Combine (2), (5), and (1-3/n)x+d >= s/6 for n>=6:

    |D| >= T(n)+rn-1/4+s/6-L(1+sqrt(2s))
         >= T(n)+rn-1/4-L-3L^2.

The last step follows by completing the square in sqrt(2s), since u^2/12-Lu >= -3L^2. The integer-valued cardinality removes the extra 1/4. This proves Theorem A.

## 4. Exact m=3 for n>=46

Take m=3, n>=46, and D minimum. Here r=1, and q counts precisely the vertices b with z_b=0. Let p count vertices with z_b>=2. Then z>=n-q+p.

Put alpha=1-3/n >= 14/15. Equations (2) and (3) imply

    alpha x+d+p+w <= q+1/4.                        (6)

Every deficient b belongs to all three U_a. Therefore (4) implies

    binom(q,2) <= 3x+d <= (45/14)(q+1/4).

For q=8 this inequality fails (28>26.52), and the difference between the quadratic left side and the linear right side strictly increases thereafter. Hence q<=7. From (6),

    x <= (15/14)(7+1/4) < 8,
    p+2x <= (15/7)(7+1/4) < 16.

By integrality x<=7 and p+2x<=15.

Since |D|<=T(n)+n and z>=n-q, we have y<=T(n)+q. Hence

    e(H) >= floor(n^2/4)-q.                        (7)

For every vertex v, the graph H-v contains at most x<=7 triangles. Applying (1) with N=n-1 gives

    e(H-v) <= floor((n-1)^2/4)+21/(n-1)+1/4
            < floor((n-1)^2/4)+1.

Thus e(H-v)<=floor((n-1)^2/4). Subtracting from (7),

    deg_H(v) >= floor(n/2)-q >= 23-7=16.           (8)

Suppose v is deficient. For every H-neighbor b with z_b<=1, at least one label a in A is uncovered at b, and every label is uncovered at v. As {v,b} is an edge of H, {a,v,b} is not selected in D_1. It has no D_2 neighbor. Domination forces a selected D_0 triple containing {v,b}. There are at most 2x such neighbors b, because each selected all-B triple containing v supplies exactly two B-pairs involving v. There are at most p other neighbors. Consequently deg_H(v)<=p+2x<=15, contradicting (8).

There are no deficient vertices. Hence z>=n and x+y>=T(n), so |D|>=T(n)+n. Equation (3) proves Theorem B. The alternative closed form follows by evaluating separately even and odd n.

## 5. Finite-defect structure for fixed m

Let C=binom(m,3) and D be minimum. The upper construction and the first lower inequality in Section 3 yield

    s/6-L sqrt(2s) <= C+L+1/4.

For fixed m this bounds s=3x+d by a constant depending only on m. Equation (5) then bounds q. Also (2) gives x+y>=T(n), so z+w<=rn+C. Write Pplus=sum_b max(z_b-r,0), Pminus=sum_b max(r-z_b,0). Since Pminus<=rq and z=rn+Pplus-Pminus, it follows that Pplus+w<=C+rq. Thus all claimed configuration defects are bounded.

We have y<=T(n)+C+rq, hence e(H)>=floor(n^2/4)-C-rq. Apply (1) to H-v and use x=O_m(1): for all sufficiently large n, integrality yields e(H-v)<=floor((n-1)^2/4). Thus delta(H)>=floor(n/2)-C-rq.

In fact H has no triangles for large n. If u,v,w form a triangle, every pair of their neighborhoods intersects in at most x vertices, because common neighbors of an edge give distinct triangles. Inclusion-exclusion bounds the union of their neighborhoods below by 3 delta(H)-3x>n for large n, impossible.

For completeness a triangle-free graph with minimum degree greater than 2n/5 is bipartite, by the following direct argument. If it has an odd cycle, take a shortest one of length ell>=5, which is induced. Any outside vertex has at most two neighbors on the cycle: with three or more neighbors, the cyclic gaps are all >=2 (triangle-freeness), some gap is odd, and that gap is at most ell-4. Joining its endpoints through the outside vertex creates a shorter odd cycle. Summing degrees on the shortest odd cycle gives at most 2ell+2(n-ell)=2n, contradicting delta>2n/5. Therefore H is bipartite for large n.

If its part sizes are a,n-a, then e(H)<=a(n-a)<=floor(n^2/4), whereas the lower bound above differs from floor(n^2/4) by O_m(1). Thus a differs from n/2 by O_m(1) and the number of missing cross edges is O_m(1). This proves Theorem C. Notice that an imbalance of bounded size is meant here, not a bounded number of edge edits to a balanced partition of prescribed sizes.

## 6. General fixed-k leading term (supporting observation)

For fixed m>=2 and k>=3 let T(n,k,k-1) be the minimum number of (k-1)-subsets of B meeting every k-subset of B by containment. Assume n>=k. Then

    T(n,k,k-1) <= gamma(F_k(K_{m,n}))
                <= T(n,k,k-1) + sum_{i=2}^{min(m,k)} binom(m,i)binom(n,k-i).

Lower bound: collect the B-faces of selected configurations with exactly one A vertex, and one arbitrary (k-1)-face of each selected all-B configuration. Every all-B k-set is dominated and thus contains a collected face. The number of collected faces is at most the dominating-set size.

Upper bound: choose a minimum Turán family of (k-1)-faces, attach a fixed A label to each, and select every configuration with at least two A vertices. All-B configurations have a selected one-A neighbor; every one-A configuration can add a second A vertex and remove a B vertex, and configurations with at least two A vertices are selected. Thus the error is O_{m,k}(n^{k-2}). This extends the m=2 leading-term argument, not the higher-order exact determination.

## Next mathematical obligations

* Independent review of Theorems A–C, exact source versions and novelty; no verified-count change.
* Determine the exact least threshold in Theorem B (46 is only a sufficient bound) and all small n.
* Determine the constant term for each fixed m>=4. Theorem C limits the number of exceptional B vertices, duplicate pairs, selected B-triples and cross-pair modifications; the remaining issue is to classify feasible matching/label patterns on the two large parts and their finite exceptions.
* The exact k>=4 Turán-dependent leading constant remains a distinct question. The observation above does not resolve hypergraph Turán densities.

All arguments above are analytic, without reliance on a solver, numerical evidence, or formalization.