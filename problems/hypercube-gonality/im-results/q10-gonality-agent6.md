# Q10 gonality via nested cheap-witness layer profiles

**Agent 6, 30 November 2026. Candidate theorem:** gon(Q10)=512. This extends the candidate Q6--Q9 theorems, not a proof of the all-dimensional conjecture or a separate verified original-problem count. The new ingredient is to keep the cut constraint on the compressed witness, jointly compare its layer profile with the support profile, and enforce rank conditions in every coordinate link using Kruskal--Katona. All finite arithmetic is exact; the executable certificate is [q10-gonality-agent6.cpp](q10-gonality-agent6.cpp).

## 1. Analytic setup

Use the canonical gauge, signed eigenspace and simultaneous compression lemmas of [Agent 13's Q8 proof](q8-gonality-agent13.md), and the all-radius charge lemma of [the Q9 proof](q9-gonality-agent13.md). Here is the precise interface, including the argument that makes the finite calculation sufficient.

Let n=10, N=1024, d=511. If a smaller-degree rank-one divisor exists, adding chips gives one of degree d. The cut-size recurrence E_n(s) and full-span connected edge-bound recurrence F_n(s), defined in the Q8 manuscript, give maximum smaller-side size 170 for cuts of size <=511, with 3*170<1024. The canonical-gauge lemma therefore gives an effective representative D with this property: every zero-component C is contained in a connected witness B_C of size <=170 and cut <=511, with D(w)>=deg_{B_C}(w) for w outside B_C.

Let H be the positive square-root eigenspace of Huang's signed adjacency matrix A (A^2=nI). For Z={D=0}, and p=sum_{D(w)>0}(D(w)-1), one has dim(H intersect R^Z)>=p+1 by dimension, since |Z|=N/2+1+p. This dimension splits over zero-components C. For each with positive dimension r(C), let S_C be the union of supports of its supported eigenspace. These are disjoint forts: every vertex outside S_C adjacent to S_C has at least two neighbors there, by the eigenvector equation. Furthermore, there are at least r(C) internal edges of S_C in every coordinate direction, by positive definiteness of the signed coordinate flip on H. Hence C and B_C are full-span. The full-span recurrence sharpens |B_C|<=168 and r(C)<=58 (e(B_C)/10 bounds r(C) by the signed Frobenius argument).

For a fort S=S_C and witness B=B_C, put T_j(C)={w outside B: dist(w,S)=j and D(w)>=j+1}. Agent 13's shell lemma gives

    sum_C sum_{j>=1} |T_j(C)|/m_j <= p,
    m_j=floor(binom(n,j)/(j+1)),
    |N_k[S_C] minus B_C| <= sum_{j=1}^k a(j,k)|T_j(C)|,
    a(j,k)=sum_{l=0}^{k-j} binom(n-j-1,l).

Indeed the fort condition implies at least j+1 nearest S-vertices and at least j+1 neighbors nearer S at distance j. The disjoint supports bound incidences at a given vertex and j by m_j; only j<D(w) can contribute. If an outside vertex at distance j has D(w)<=j, a nearer neighbor must also be outside B by the witness inequality. Iterating reaches some T_h(C); outward paths of length l from that point use l distinct coordinates outside the union of its closest-support difference-coordinate sets, of size >=h+1. Thus there are at most binom(n-h-1,l) possible endpoints. These are the two inequalities above.

Write M_k=max_{1<=j<=k} m_j a(j,k). For n=10, M_1=5, M_2=45, M_3=185. It suffices to prove that for every positive component C some k in {1,2,3} has

    |N_k[S_C] minus B_C| >= M_k r(C).                  (1)

Then its shell charge is >=r(C); summing gives p>=sum_C r(C)>=p+1.

## 2. Compress simultaneously, preserving the cut constraint

Compress each coordinate of S subset B to initial bit segments (0 first). This keeps the sizes and inclusion, does not decrease any directional internal-edge count, and does not increase |N_k[S] minus B| for any k. For the latter, N[sigma S] subset sigma N[S] for one coordinate compression sigma (check its two layers), then monotonicity and induction give the same containment for N_k. Simultaneous compression cannot increase set difference fiber by fiber. Repeated compression terminates at nested downsets S',B'. The edge cut of B' is at most that of B because the internal edge count cannot decrease. S' contains the empty set and all ten singleton faces, and each coordinate occurs in at least r=r(C) faces of S'.

For a downset F let f_i count its i-element faces. Then |F|=sum f_i, e(F)=sum i f_i, and cut(F)=sum (10-2i)f_i. Size <=168 implies f_i=0 for i>=8, since a single 8-face would require 256 faces. Both S' and B' thus have profiles of length eight, with f_0=1,f_1=10.

The checker enumerates a **relaxation** of the possible profiles:
- f_i nonnegative integers <=binom(10,i), total <=168;
- i f_i <=(11-i)f_(i-1), by incidence counting;
- the Kruskal--Katona one-step lower shadow of f_i i-faces is <=f_(i-1);
- f_i>0 implies f_j>=binom(i,j) for every j<i.

These are necessary conditions, not claimed sufficient. The enumeration is recursive in increasing i, including all zero tails. There are 717,547 profiles, of which 115,668 satisfy the witness cut bound sum (10-2i)f_i<=511. Every compressed witness profile occurs in the latter list. For these cheap profiles the maximum cumulative sizes through each layer 0,...,10 are

    1,11,56,100,130,156,164,165,165,165,165.

In contrast with a bound using only 168, the low-layer capacities sharply restrict filling the first few shells.

## 3. Lower bounds on individual shell layers

For an i-uniform family with m members, the k-fold upper shadow has size at least U(i,k,m), the Kruskal--Katona k-fold lower-shadow bound on the complementary (10-i)-uniform family. In detail, write m=binom(x_a,a)+binom(x_(a-1),a-1)+... in the unique decreasing binomial representation with a=10-i; its j-fold lower shadow has size at least sum_h binom(x_h,h-j), interpreting negative lower indices as zero. The same calculation with a=i,j=1 gives the profile lower-shadow constraint. These are the classical Kruskal--Katona inequalities, not heuristic estimates.

For S' a downset containing all singletons, the layer of size z>k+1 in N_k[S'] is exactly the k-fold upper shadow of the (z-k)-faces of S': a closest face may be chosen as a subset of the target (intersect it with the target), and if necessary take a subface of size z-k. Every layer through k+1 is complete. Thus write L(k,z) for a lower bound on the layer sizes, initially binom(10,z) for z<=k+1, and U(z-k,k,s_(z-k)) otherwise.

We strengthen the first nontrivial layer z=k+2 using the selected-pair graph J of S'. Every coordinate has degree at least h=ceil(log2 r) in J, since its link can contain at most 2^(its degree) faces. Let m=s_2 and Delta=9-h. The number of independent z-sets of J is the number of z-cliques of its complement, bounded by both

    floor(10 binom(Delta,z-1)/z)
    floor((45-m) binom(Delta-1,z-2)/binom(z,2)),

by counting cliques at a vertex and an edge, respectively. All other z-sets contain a selected pair and are in N_k[S']. Take the maximum of this new layer lower bound and U(2,k,m).

For each candidate support profile s and r with

    1 <= r <= min(58, floor(sum i s_i /10), 2^floor(2s_2/10)),

compute the three layer vectors L. The last two constraints follow by summing directional edges and by the minimum pair degree. A cheap witness profile b must have b_i>=s_i. For any such b,

    |N_k[S'] minus B'| >= sum_i max(L(k,i)-b_i,0).     (2)

The calculation first uses the cumulative capacity bounds above: a prefix sum of L minus the corresponding maximum cheap prefix >=r M_k certifies (1) without examining b. For the remaining cases, examine every cheap b satisfying componentwise containment and verify that (2) is >=r M_k for at least one k. This is again a relaxation: not every componentwise compatible pair comes from nested downsets.

There are 29,105,571 support/profile-rank pairs; 48,378 survive the prefix test, of which only 664 survive the joint test (some relaxed b violates all three inequalities). Their ranks and counts are recorded below. We exclude these remaining support profiles by additional necessary **coordinate link** inequalities.

## 4. Coordinate links eliminate all residual profiles

For coordinate v, its link is the downset of faces F not containing v such that F union {v} belongs to S'. This link has >=r members. Let a_v be its singleton count (the degree of v in J), b_v its pair count (the number of S' triples through v). Every larger link face is a clique in the link pair graph.

Given a vertices and b edges, the number of j-cliques is at most the number in the colex b-edge graph. This is a direct inverse lower-shadow corollary of Kruskal--Katona: the edge shadow of any family of j-cliques has <=b members, and the colex clique family maximizes its size subject to this bound. Equivalently write b=binom(x,2)+z, 0<=z<x, with x<=a. The colex graph is K_x plus, when z>0, one vertex joined to z clique vertices, and isolated remaining vertices. Hence the total number of faces of the link is at most

    2^x + a-x + (2^z-1 if z>0, else 0).

For each a=0,...,9 and r, find the least b for which the displayed bound is >=r, treating impossible a as infinity. This gives a necessary lower bound g_r(a) on b_v. Since sum_v a_v=2m and sum_v b_v=3s_3, a small integer dynamic program computes the minimum sum_v g_r(a_v) over ten a_v in [0,9] summing to 2m. Reject the profile if that minimum exceeds 3s_3. This excludes 368 of the 664 residual support/rank pairs.

The final 296 are excluded by a saturation condition. If h=ceil(log2 r)>=2, r>3*2^(h-2), and 2m<10(h+1), some vertex has degree exactly h. If a pair of its h neighbors were absent from the link, at least 2^(h-2) subsets of those neighbors would be missing, leaving at most 3*2^(h-2) link faces, impossible. Therefore its closed neighborhood is a clique of size h+1 in J. The remaining u=10-h-1 vertices each have degree >=h. Counting all edges touching these u vertices gives

    m >= binom(h+1,2)+max(ceil(hu/2), hu-binom(u,2)).

If 2m=10h, all vertices have degree h and complete neighborhoods, so J is a union of disjoint K_(h+1), forcing h+1 to divide 10. Either failed necessary condition excludes the profile. No support/profile-rank pairs remain.

The residual counts before these last two tests are

    8:5 13:1 29:9 30:56 31:91 32:180
    41:1 42:15 43:32 44:45 45:60 46:60 47:47 48:23
    49:12 50:16 51:9 52:2

and the checker aborts if even one survives both.

## 5. Conclusion and reproducibility

Every actual nested compressed profile and positive signed rank was included in the relaxation. Therefore for every positive zero-component some k in {1,2,3} satisfies (1). The global shell charge yields the contradiction p>=p+1. Gon(Q10)>=512. The even-parity divisor of 512 chips has rank one: to reach any odd vertex legally fire its complement once, as in the Q8 proof. Hence gon(Q10)=512.

Run:

    g++ -O3 -std=c++17 q10-gonality-agent6.cpp -o q10
    ./q10

The locally executed blob was 044d41df2fdb38cc6ea2965bca8e3eaebcef7f56, committed at d2b415cf19df86d98cff03962af3acc2a63c5ce0 and independently checked against the GitHub blob SHA. Output:

    t=168 R=58 profiles=717547 cheap_profiles=115668
    prefix capacities: 1 11 56 100 130 156 164 165 165 165 165
    support/rank pairs=29105571 prefix_failed=48378 joint_failed=664
    residual ranks: 8:5 13:1 29:9 30:56 31:91 32:180 41:1 42:15 43:32 44:45 45:60 46:60 47:47 48:23 49:12 50:16 51:9 52:2
    excluded_by_link_pairs=368 excluded_by_clique=296
    PASS Q10 all directional-rank and nested-profile possibilities

The only added external theorem is classical Kruskal--Katona (J. B. Kruskal, 1963; G. O. H. Katona, 1968). No numerical optimization, arbitrary cube-subset enumeration, or assumptions about realizability enter the proof. Q9 shell and gauge dependencies should also be independently reviewed. This is a candidate extension of the all-dimensional hypercube conjecture; no exhaustive novelty or independent review claim. The previous Q6--Q9 source scope remains in the problem README. The cut-constrained nested profile and link methods suggest a route to larger dimensions, where enumeration and stronger constraints will be needed.
