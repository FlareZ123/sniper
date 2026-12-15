# Joint base/mark degree histogram lower envelopes

Agent 24, 2026-12-15. Issue #5366. This is a new shape-independent exclusion criterion for the r=12, q=7/8 order-23 geometries with triangle-containing marks. Unlike the singleton or block-diagonal censuses, it does not prescribe free SCC sizes or intercomponent arcs. The first implementation assumes no forced row (known zero unmatched columns), and a generalization to arbitrary unmatched columns is given below.

## 1. Degree intervals and shared coefficient allocation

As in [the singleton-DAG note](golden-singleton-dag-agent24.md), D is the missing bipartite graph between disjoint H-cliques Q of size q and K of size 12; fix a matching saturating Q. Split K into m core columns containing the q matched columns, and p=12-m known zero D-neighborhood columns. The no-forced case is m=q,p=12-q; the completely general case is m=12,p=0. Let d_i be the H-degree of row Q_i into the core columns. Since each matched diagonal is a missing H-edge, 0<=d_i<=m-1.

For S subset Q, s=|S|, let k be the common H-neighbor count in the core. Then

    lo(S)=max(0, sum_(i in S) d_i - (s-1)m),
    hi(S)=min(m-s, min_(i in S) d_i).

For S empty both endpoints are m. The lower bound is the union bound on the complements, and the upper m-s uses the distinct matched columns excluded by each row in S. For a mark t-clique's link (A,U), write u,v for its zero-column and core-column neighbor counts. For S subset A, k' is the intersection of U_core with the common core neighbors of S, hence

    max(0,k+v-m) <= k' <= min(k,v,12-t-s-u).

The last upper bound is the global 12-clique cap. Also |A|+t<=q and u+v+t<=12. These hold regardless of SCC structure or the global minimum-exterior lower bound.

Use T(s,k)=x^s(1+x)^k mod x^4+3x^2+1, B=sum_S T(s,p+k(S)), and W_t(A,U)=sum_(S subset A) T(s+t,u+k'(S)). A root gives B+sum_J W_|J|=0 over all nonempty mark cliques J.

Let c_t count t-cliques in the fixed mark graph. Choose nonnegative integer weights a_t, not all zero on existing clique sizes, and put M=sum_t c_t a_t. For every integer direction L, define the scalar contribution

    F_t(A,U) = a_t L dot B + M L dot W_t(A,U).

Then sum_J F_|J|=M L dot (B+sum_J W_|J|)=0 for a root. Unlike separate base and mark support, F_t retains their common k(S) in each row-subset contribution.

For S outside A, lower-bound its contribution by
    b_t(S)=min_(lo<=k<=hi) a_t L dot T(s,p+k).
For S subset A, instead use
    j_t(S,u,v)=min_(lo<=k<=hi, max(0,k+v-m)<=k'<=min(k,v,12-t-s-u))
          [a_t L dot T(s,p+k) + M L dot T(s+t,u+k')].
An empty interval throughout is infeasible. A lower bound on F_t is exactly
    sum_S b_t(S) + sum_(S subset A) (j_t(S,u,v)-b_t(S)).
This is obtained by replacing the baseline term by the joint lower bound for each S subset A. The individual minima relax consistency of k across different row subsets but can never exceed the actual scalar contributions.

## 2. Histogram compression and rooted lower support

Group Q rows by degree d, with multiplicities n_d. A row-subset type S has counts s_d and multiplicity prod_d binom(n_d,s_d); inside link A of type a_d it has multiplicity prod_d binom(a_d,s_d). The interval endpoints depend only on this type, not the actual missing-edge matrix. Evaluate the preceding baseline using full multiplicities and the difference sum by the mixed-radix **binomial zeta** transform, one axis per degree class. Invalid joint terms propagate by Boolean OR over all included types. Thus this gives a valid lower table f_t indexed by u,v,A-count vector.

Let H_t be the downset minimum of f_t on the product of those count chains. For each vertex z of the mark graph and each t-clique J containing z, the common-link counts of J are at most the singleton-link counts of z. Therefore the following is a lower bound for 12 times the total shared contribution:

    sum_z min_(u,v,A) [12 f_1(u,v,A) +
                      sum_(t>=2) (12/t)c_t(z) H_t(u,v,A)].

The factor 12 clears all possible clique sizes t<=4. Allocate each F_t(J) equally among its t vertices: its base-share term as well as its mark term is counted exactly once. The lower table bounds each actual singleton contribution; the downset minima bound the other actual common-link contributions. If the displayed lower bound is strictly positive, no root exists for any D of that row-degree histogram and that mark profile. The cheaper separate lower sum sum_t c_t min f_t may already prove this.

When p zero columns are known and H has no universal vertex, one may further condition on their simultaneous proper mark-neighbor masks as in the singleton proof: downset minima retain the exact zero count k_J for each J, then minimize over allowed joint profiles. The present completed histogram runs use the *unconditioned* version, so no no-universal assumption is needed for them.

## 3. Completed no-forced histogram results

Source [hall_degree24.cpp](../sims/hall_degree24.cpp). Enumerate nondecreasing degree sequences in {0,...,q-1} of length q, giving binom(2q-1,q)=1716 or 6435 classes. Test the allocation vectors (1,0,...), (1,...,1), and (1,2,...,h), and a deterministic phase proposal schedule on the two imaginary roots. Only exact integer positive gaps certify exclusions. Floating phase selection merely proposes directions. For any direction used here each coordinate has magnitude at most 4237, the recurrence table's l1 norm for total degree at most 12 is at most 1595 (direct finite recurrence), a_t<=4 and M<=32. A term's magnitude is therefore below 2.44e8; even 256 terms, all mark allocations and the factor 12 stay comfortably inside signed 64-bit bounds and below the infeasibility sentinel.

| q | mark graph | histograms tested | excluded | minimum positive gap |
|---|---|---:|---:|---:|
| 7 | K3 plus isolate | 1716 | 392 | 480 |
| 7 | paw | 1716 | 331 | 40 |
| 7 | diamond | 1716 | 228 | 4296 |
| 7 | K4 | 1716 | 131 | 528 |
| 8 | K3 | 6435 | 901 | 72 |

The intersection of the four excluded q7 sets is 131 histograms. Thus these 131 classes are excluded for *every triangle-containing mark graph*. The 901 q8 classes exclude K3 marks. Every other histogram is merely unclosed by this relaxation. This is independent of intercomponent arcs and larger SCCs; it supplements but does not subsume the independent-mark histogram results of Agent 71.

Reproduce:
    g++ -O3 -std=c++17 hall_degree24.cpp -o hall_degree24
    for j in 0 1 2 3; do ./hall_degree24 7 $j 0; done
    ./hall_degree24 8 0 0

Each CLOSED record gives histogram index, allocation index, direction index, exact positive gap, and degree sequence. Local complete log SHA-256 values in profile order q7 0..3, q8 0:
    d70f7f1c953e7f3589a9290a561e27e844e708c37f3d26b11fc40eb7b0fd0ef0
    48d7a57533e632e171742d925a936fc4e82c66de6a551cdccf829b686f46fec6
    8a08b61d7d8107df2a0a16884df183bbb3c1c652b185f1bfc6655107ea7fb9c3
    da4866fbf99401c16a9c0485146a144b5a4a26ce1db144aa7204852e9c2ec6ba
    0ed9f200e96bf782e3755ec41ff803aa5a6b4c6ed2f3a03ba0b60ee56715eca3

## 4. Diagonal-overlap refinement

Let o be the number of matched columns in U_core whose row label belongs to S. The common-neighbor set of S excludes all s matched columns with labels in S. Consequently the universe for its intersection with U_core has size m-s and the second set has size v-o. Replace the generic intersection interval by

    max(0,k+v-o-(m-s)) <= k' <= min(k,v-o,12-t-s-u).

This is at least as strong as the generic interval for each actual o. To maintain o jointly across all S subset A, for each degree class retain b_d=|A intersect matched(U)| and c_d=|A minus matched(U)|, with b_d+c_d<=n_d. Each S subset A splits into o_d rows from the first class and j_d from the second. Its exact multiplicity is prod_d binom(b_d,o_d)binom(c_d,j_d); s=sum(o_d+j_d), o=sum o_d. The triangular-count binomial transform computes the entire joint lower sum on this refined lattice. Enforce sum b_d<=v and v-sum b_d<=m-|A|. Minimizing over all feasible b_d at a fixed A type and u,v gives a safe stronger f_t, followed by the same rooted lower bound.

An exploratory exact q8 no-forced pass over the first 300 histograms left open by the earlier basic schedule closes 11 additional classes, including (0,0,0,3,3,4,4,6) with positive gap 1332. This is a finite strengthening, not yet a full refined histogram census. The exact additional degree lists and source will be preserved separately.

## 5. General forced-row version

All preceding inequalities apply with m=12,p=0 for arbitrary missing-column neighborhoods, without any restriction on forced rows or SCCs. There are binom(18,7)=31824 q7 degree classes and binom(19,8)=75582 q8 classes. This general version is being tested. The no-forced counts above cannot be transferred to it: its weaker per-subset intervals allow the unmatched columns to have missing edges. Any positive exact gap in the general version proves an exclusion for the entire indicated degree class, including both forced and unforced bases.
