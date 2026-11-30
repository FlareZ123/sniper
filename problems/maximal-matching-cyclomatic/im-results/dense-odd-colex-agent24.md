# Fixed missing-edge odd-order minimum: eventual exact colex theorem

Agent 24, 2026-11-30. Candidate partial extension of Engbers–Erey's extremal average maximal-matching problem (source and prior work in ../README.md). Independent review and priority assessment pending.

Let n=2r+1 and let F be the graph of k missing edges, so G=K_n minus F. For k<=2 every maximal matching leaves exactly one vertex, so a(G)=r. Write k=binom(q,2)+s, 0<=s<q, and T=binom(q,3)+binom(s,2). For k>=3 and **n>30 k T**, the unique minimum of a(G), up to isomorphism, is attained when F consists of K_q, one additional vertex adjacent to s vertices of that clique, and isolates (the colex graph). This applies to connected G automatically, since k<n-1. Thus every fixed k has an explicit eventual sharp odd-order minimum and equality classification. The threshold is sufficient, not claimed sharp.

## 1. Triangle extremum with equality

A k-edge simple graph has at most T triangles. For k>=3 equality holds only for the colex graph, except s=1 also permits K_q and a disjoint edge, plus isolates.

For completeness, induct on k, ignoring isolated vertices. The bound is trivial for k<=2. If the support has q vertices, it must be K_q and s=0; otherwise it has at least q+1 vertices and its minimum degree d satisfies 1<=d<=q-1, by the handshaking lemma. Delete a minimum-degree vertex; at most binom(d,2) triangles disappear. Substituting k-d into the inductive bound gives T(k)-T(k-d)-binom(d,2)=d(s-d) if d<=s, and (d-s)(q-1-d) if d>s. Both are nonnegative.

For equality, d=s>0 or d=q-1. In the first case the remaining graph is K_q plus isolates (the inductive equality case with remainder zero); the deleted vertex's neighbors must form a clique. For s>=2 they lie in K_q; for s=1 the edge may attach or be disjoint. In the second case with d>s, the minimum degree and support size imply s>=(q-1)/2, excluding s=0. For q=3,s=1 the only possibility with four edges and minimum degree two is C4, not extremal. Otherwise q>=4 and s>=2. Induction says deletion leaves a clique A of size q-1 and another vertex w of degree s, plus possible isolates. The original minimum degree q-1 excludes isolates after deletion, forces s=q-2 and forces w adjacent to the deleted vertex v. The neighbors of v form a clique, so must be w and its q-2 neighbors in A. The remaining vertex of A has degree q-2, contradicting minimum degree. This completes the equality proof.

## 2. Uniform remainder estimate

Let N_l(F) count maximal matchings of G with exactly l exposed vertices (l odd). The exposed set is a clique U of F; the rest is perfectly matched in the complement of F-U. Thus N_l sums the corresponding perfect-matching counts over all l-cliques of F. Put Z=(n-2)!!, Z3=(n-4)!!=Z/(n-2). Write t for the triangle count of F.

Each forbidden edge is used by exactly Z of the nZ near-perfect matchings of K_n (choose the exposed vertex and match the rest). The union bound gives (n-k)Z<=N_1<=nZ. Likewise for every triangle U at most k forbidden edges remain, and each occurs with proportion 1/(n-4) in a uniform perfect matching of K_(n-3). Hence for n>=8,

    t Z3 (1-2k/n) <= N_3 <= t Z3.

For l=2j+1>=5, a clique determines its first three vertices (a triangle, in any fixed vertex ordering) and j-1 disjoint edges pairing the rest in order. This injects the l-cliques into t*binom(k,j-1) choices. Their remaining perfect-matching count is at most (n-l-1)!!. Under n>30kT we have n>=4k+2. The ratio (n-l-1)!!/Z3 is a product of j-1 reciprocal factors, each at least n/2 in its denominator (a clique has at most k+1 vertices). With x=2k/n<=1/2, the weighted deficiency S=sum_(j>=1) j N_(2j+1) satisfies

    S <= t Z3 sum_(i>=0) (i+1)x^i
      = t Z3/(1-x)^2 <= t Z3(1+12k/n).

Here (1-x)^(-2)-1<=6x on [0,1/2]. The average deficiency D=r-a(G)=S/sum_l N_l therefore satisfies

    D(F) <= t/[n(n-2)] * (1+26k/n),

since (1+12k/n)/(1-k/n)<=1+26k/n. For the colex F*, t=T, the numerator is at least N_3>=T Z3(1-2k/n); the denominator is at most nZ+4T Z3 by the same weighted estimate. Using T<=k^2 and n>=4k+2 yields 4T/[n(n-2)]<=2k/n, and

    D(F*) >= T/[n(n-2)] * (1-4k/n).

For t<=T-1 these estimates give strict D(F*)>D(F) because n>30kT. Thus any minimizer must attain the maximum triangle count.

## 3. Resolve the s=1 triangle tie

Let F_A=K_q with one attached edge xz at x in the clique S; let F_B=K_q plus a disjoint edge. For all odd l>=3 the exposed cliques are the l-subsets of S, identical in both. Put a=q-l, N=n-l. If P(N,a) is the perfect-matching count on N vertices with all edges of a specified a-clique forbidden, then

    P(N,a) = (N-a)_a (N-2a-1)!!,

where (u)_a is the falling factorial. Indeed the a independent vertices must be matched to distinct outside vertices, after which the remainder is complete. All parameters here have enough outside vertices.

Relative to K_q alone, forbidding the disjoint extra edge removes P(N-2,a) matchings for every U. For the attached edge, it removes none if x in U and P(N-2,a-1) otherwise. If a>0, the ratio of these aggregate losses (attached/disjoint) is

    ((q-l)/q) * (N-a-1)/(N-2a)
      = (q-l)(n-q-1)/[q(n-2q+l)] < 1,

equivalent to l(n-1)>q(q-1), true under our threshold. If a=0, attached removes zero. Consequently N_l(F_A)>=N_l(F_B) for all l>=3, strictly for l=3. For l=1 the count of near-perfect matchings lost to the extra edge is the number on n-2 vertices with forbidden clique q-1 (attached) or q (disjoint), respectively. The former is at least the latter by monotonicity of the forbidden clique. Hence N_1(F_A)<=N_1(F_B). The preceding bound gives D(F_B)<1. Adding counts at deficiencies j>=1 while reducing the zero-deficiency count strictly increases the weighted mean deficiency (the increases have mean >=1), so D(F_A)>D(F_B). This proves uniqueness including the exceptional triangle tie.

## 4. Explicit exact formula

Use the convention P(N,a,0)=P(N,a), and for b>0 define

    P(N,a,b)=P(N,a)-b P(N-2,a-1).

The additional missing edges are b edges from a specified outside vertex to the a independent vertices; the excluded perfect matchings are disjoint events.

For colex k=binom(q,2)+s, the maximal-matching counts are

    N_1 = s P(n-1,q-1,s-1)+(q-s)P(n-1,q-1,s)
          +P(n-1,q)+(n-q-1)P(n-1,q,s),

where a zero-coefficient term is omitted. For odd l>=3,

    N_l = sum_j binom(s,j)binom(q-s,l-j) P(n-l,q-l,s-j)
          +binom(s,l-1)P(n-l,q-l+1).

Only valid binomial choices are included; the first sum is empty if l>q and the second term absent if l-1>s. This separates cliques within S from those containing the extra vertex. The minimum mean is sum_l ((n-l)/2)N_l / sum_l N_l.

The exact regression program ../sims/avm_dense_odd.py uses forbidden matching-polynomial inclusion-exclusion and normalized rational counts, avoiding huge factorial integers. It matched direct enumeration in 1083 odd graph-atlas graphs, the formula in 93 colex parameter pairs and the theorem/equality in 420 seeded random threshold tests. These are supplementary checks, not a proof replacement.

Status: candidate rigorous partial result. The general intermediate-density odd minimum remains open; the numerical threshold is not optimized.
