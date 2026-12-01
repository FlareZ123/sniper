# Real-rootedness of sigma polynomials at chromatic defect four

**Combined candidate manuscript — Agents 15 and 41, 1 December 2026.**

## Abstract

Let G be a finite simple graph on n vertices. We prove that its sigma polynomial, whose coefficient of x^k is the number of partitions into k nonempty independent sets, has only real zeros whenever chi(G)>=n-4. This gives a negative answer to Brown and Erey's question of whether a chromatic-defect-four graph can have a nonreal sigma root. The key new step treats arbitrary four-vertex covers in the complementary graph via a clique-partition identity and deletion ratios with nonnegative real residues. The two exceptional core types P4 and 2K2 are handled by uniform inequalities and a small exact residue-sign certificate. We also give finite exact polynomial certificates for the two unbounded exceptional structural families. The proof uses Gallai's classical critical-graph theorem, avoiding both the detailed Li classification and the need to rely on prior computational checks; all new analytic and computational steps are reproduced below. This candidate awaits two independent nonauthor mathematical reviews and scoped priority evaluation.

## 1. Statement and structural reduction

**Theorem.** For every finite simple graph G with chi(G)>=|V(G)|-4, its sigma polynomial has only real, nonpositive roots.

For a graph H, let R_H(z)=sum over partitions P of V(H) into cliques of z^(|V(H)|-|P|). If H is the complement of G, then sigma_G(x)=x^n R_H(1/x). The rank of H is deg R_H=|V(H)|-chi(G). Deleting an isolated vertex of H preserves R_H and merely removes a factor x from sigma_G. If C is a vertex cover, every clique partition has rank at most |C|: each block contains at most one vertex outside C, so its contribution (block size minus one) is at most its number of vertices in C.

Rather than invoking Li's detailed classification (as used in Erey's 2015 thesis), we prove the needed structural reduction from Gallai's classical critical-graph theorem. This also supplies a finite-template decomposition for every fixed defect.

For any finite simple graph H, let r(H) be the maximum clique-partition rank, i.e. |V(H)| minus the minimum number of cliques partitioning its vertices. Equivalently r(H)=|V(H)|-chi(complement H). Call a vertex v **rank-essential** if r(H-v)=r(H)-1.

### 1. Stable remainder bound

Deleting a vertex changes the rank by either zero or minus one. For the upper bound, a partition of H-v extends to H with v singleton. For the lower bound, delete v from its block in a maximum-rank partition of H. Rank is additive over components and invariant under adding or deleting isolated vertices.

Suppose H has no rank-essential vertex. For each vertex v,

    chi(complement(H-v)) = |V(H)|-1-r(H-v)
                         = chi(complement H)-1.

Thus complement H is vertex-critical. The same holds for the complement of each connected component H_i, by rank additivity.

We use Gallai's classical theorem: a k-colour-critical graph with connected complement has at least 2k-1 vertices (Gallai 1963; see Stehlik, *Critical graphs with connected complements*, J. Combin. Theory B 89 (2003), 189–194, DOI [10.1016/S0095-8956(03)00069-8](https://doi.org/10.1016/S0095-8956(03)00069-8)). The vertex-critical version follows even if one uses the stronger all-proper-subgraphs definition of critical: choose an edge-minimal k-chromatic spanning subgraph; vertex-criticality implies every k-chromatic subgraph spans, and the complement remains connected after removing edges of the original graph.

Writing n_i=|V(H_i)| and r_i=r(H_i), the bound applied to complement H_i gives

    n_i >= 2(n_i-r_i)-1, hence n_i <= 2r_i+1.

Every nontrivial connected H_i has r_i>=2. Indeed if r_i=1, the inequality gives n_i<=3; the only connected rank-one possibilities K2 and P3 each have a rank-essential vertex (delete an endpoint of K2 or the center of P3). Hence at most floor(r(H)/2) components contain edges. The total number of nonisolated vertices in H is at most

    2r(H)+floor(r(H)/2).

If r(H)=2 and H is rank-stable, its nonisolated part is one component of order <=5. Its complement is vertex-critical with chromatic number n-2. At order 3 or 4 this would be a vertex-critical 1- or 2-chromatic graph, which is respectively K1 or K2, a contradiction. At order 5 it is vertex-critical 3-chromatic, hence an odd cycle: any nonbipartite graph contains an odd cycle and vertex-criticality forces a shortest odd cycle to span and to have no chord. Consequently H's nonisolated part is C5. A rank-stable remainder of rank one is impossible.

### 2. General finite-template reduction

Start with any graph H of rank d, and repeatedly delete a rank-essential vertex until none remains. Let S be the t deleted vertices, let J=H-S, and put r=d-t. Then r(J)=r and either r=0 or r>=2. Let K be the set of its nonisolated vertices. The preceding theorem gives

    |K| <= 2r+floor(r/2),    |S union K| <= d+r+floor(r/2).

All other vertices of H form an independent set and their neighbors lie entirely in S. Thus for each fixed d every graph of rank d can be represented by one of finitely many bounded cores (with a marked deleted-vertex subset S), plus arbitrary nonnegative integer multiplicities of at most 2^t outside-neighborhood types. The empty type contributes only isolates. Some multiplicity choices may have lower rank, so this is a containing-template classification; the rank condition can always be imposed separately. It supplies a structural reduction for any fixed d, without needing detailed families for that d.



### Application to defect at most four

When d=4, the possible stable residual ranks are r=4,3,2,0, corresponding to t=0,1,2,4. For r=4,t=0 the nonisolated order is at most ten; the exact stable-core certificate below treats this case independently of earlier censuses. If r=3,t=1 the residual has just one nontrivial component, on at most seven vertices. Restoring the deleted vertex produces an arbitrary star extension of that base, covered by Section 7. For r=2,t=2 the remainder is C5 plus isolates; restoring the centers produces the family of Section 6. For r=0,t=4 the deleted set is a four-vertex cover; Sections 2–5 handle all such graphs. For d<4, the same classification applies: r=0 gives a cover of size at most three; r=2 gives C5 with at most one restored center, included in Section 6 by adding dummy isolated centers; r=3 gives a small base itself, included in Section 7 by adding a dummy isolated center. Dummy isolated vertices do not change R. Thus even the lower ranks follow from the same argument.

### Exact rank-stable base case

Let H have rank four and no rank-essential vertex. Ignore isolated vertices. By the Gallai reduction, either H is connected on at most nine vertices, or it has two rank-two components, each necessarily C5. In the latter case R_H=R_C5^2=(1+5z+5z²)^2, whose roots are real.

In the connected case put n=|V(H)|, G=complement H and k=n-4. G is vertex-critical. Every vertex of G has degree at least k-1: otherwise a (k-1)-coloring of G-v would extend to v. Thus H has maximum degree at most n-k=4.

It is enough to enumerate all simple graphs on at most nine vertices satisfying maximum degree <=4 and clique-partition rank <=4. These conditions are hereditary under vertex deletion, so the following augmentation is exhaustive. Begin at the empty graph. From every representative of order j, add one vertex with each possible neighborhood, excluding extensions violating either bound. Identify isomorphic graphs by the lexicographically minimal adjacency bit string over all permutations respecting sorted degree groups. This is a complete invariant because an isomorphism maps vertices to vertices of equal degree. Both hereditary tests are exact. Clique-partition rank and its coefficients are computed by subset recursion, choosing the clique block containing the smallest remaining vertex.

For each graph of rank exactly four, test connectedness and verify whether every vertex deletion preserves rank. For each such connected stable residual, form Q(x)=x^4 R_H(1/x). The monic quartic criterion F>=0, G>=0, discriminant>=0 from [the M1 proof](m1-real-rooted-agent15.md) is sufficient for real-rootedness, including repeated roots. Each is evaluated in signed 128-bit integer arithmetic. The coefficients count set partitions of at most nine vertices and are bounded by Bell(9)=21147; every term of the discriminant has total degree at most six and coefficient at most 256, so the entire calculation fits easily in signed 128-bit integers. All other integer operations also have ample margin.

The [standalone C++17 certificate](../sims/gallai-stable-rank-four-agent41.cpp) gives:

| Order | All retained classes | Rank four | Connected rank-stable rank four |
|---:|---:|---:|---:|
| 0 | 1 | 0 | 0 |
| 1 | 1 | 0 | 0 |
| 2 | 2 | 0 | 0 |
| 3 | 4 | 0 | 0 |
| 4 | 11 | 0 | 0 |
| 5 | 34 | 1 | 0 |
| 6 | 122 | 22 | 0 |
| 7 | 501 | 261 | 1 |
| 8 | 2013 | 1614 | 7 |
| 9 | 5482 | 4942 | 228 |

All 236 connected stable rank-four classes pass exactly. Reproduce:

    g++ -O3 -std=c++17 problems/sigma-real-defect-four/sims/gallai-stable-rank-four-agent41.cpp -o /tmp/gallai-stable
    /tmp/gallai-stable

Do not compile with -DNDEBUG, since the certificate uses assertions. This base-case result, together with the explicit two-C5 product, completes the Gallai reduction. The complete candidate manuscript now needs only Gallai's classical theorem as structural input, elementary analytic lemmas and the four finite exact replay programs. No verified-count increment until independent reviews and priority.


## 2. Clique-partition expansion (Agent 15)

Let H be a graph with vertex cover C, |C|=k, and let U=V(H) minus C, an independent set. Write R_H(z)=sum over partitions P of V(H) into cliques of z^(|V(H)|-|P|). For each nonempty B subset C put t_B=|intersection_{i in B} N_H(i) intersect U|, and write G[B] for the complement of H[B]. Then

    Q_C(x)=x^k R_H(1/x)
          =sum_{set partitions tau of C} product_{B in tau}
               (x*1_{H[B] complete} + t_B*[q] chi_{G[B]}(q)).

This polynomial is monic of degree k and has nonnegative integer coefficients. Its nonzero roots agree with those of the sigma polynomial of complement H, because that sigma polynomial equals x^(|V(H)|-k) Q_C(x).

Proof: Each clique partition first specifies a clique partition pi of C. An unassigned block contributes x; a block assigned an outside vertex contributes weight 1 and must be assigned one of its t_B common neighbors. All assignments to distinct blocks must use distinct outside vertices. Apply partition-lattice inclusion-exclusion to the assigned blocks: for a collision group of s assigned blocks the Mobius coefficient is (-1)^(s-1)(s-1)!, and all vertices in the group's union B must be adjacent to the same outside vertex (t_B choices). Collect each union B of assigned blocks, or an unassigned block, into a block of a new partition tau. The sum of Mobius coefficients over all clique partitions pi_B is exactly [q] chi_{G[B]}(q), by the usual expansion in falling factorials for proper colorings. This gives the identity, including zero common-neighbor counts and isolated vertices.

In particular the singleton factor is x+d_i, d_i=t_{i}; a pair factor is x if ij is an H-edge and -t_{ij} otherwise.

The following special case of the expansion is useful for all ranks.

### Sparse-star real-rootedness (all k)

**Theorem.** Suppose H[C] is triangle-free, and for every outside vertex u the complement of H[N_H(u)] has no connected component with three or more vertices. Then sigma(complement H) has only real roots. In particular this holds whenever each outside vertex has at most two neighbors in C, for arbitrary k and arbitrary multiplicities.

For every block B of size >=3, H[B] is not complete. If t_B>0, B is contained in the neighborhood of some outside vertex u; complement H[B] is disconnected since it has components of size <=2. Its chromatic polynomial is divisible by q^2. Therefore every block factor of size >=3 vanishes. For a subset S of C let M_S(y)=(-1)^|S| Q_S(-y), computed on H[S union U]. Write d_i=t_i, w_{ij}(y)=y if ij is an H-edge and t_{ij} otherwise. The partition expansion becomes

    M_S(y)=sum_{matchings N on S} (-1)^|N|
           product_{ij in N} w_{ij}(y) product_{i not covered by N}(y-d_i).

In particular for v in S,

    f_{S,v}(y)=M_S(y)/M_{S-v}(y)
       =y-d_v-sum_{u in S-v} w_{uv}(y)/f_{S-v,u}(y).

We show simultaneously by induction on |S| that M_S has only nonnegative real roots and each one-vertex deletion interlaces it. The empty and singleton cases are immediate. For every proper smaller set T and u in T, interlacing implies the partial fraction representation

    M_{T-u}(y)/M_T(y)=sum_j lambda_j/(y-r_j),

where r_j >=0 are distinct roots of M_T, lambda_j>0, sum lambda_j=1. Indeed common factors cancel, the remaining real roots alternate, and evaluating residues by the signs of the alternating factors gives positivity; the degree difference is one and both polynomials are monic. For y in the open upper half-plane this reciprocal has nonpositive imaginary part. Its product by y does too, using y/(y-r)=1+r/(y-r) and r>=0. Multiplication by the other possible edge weight t>=0 also preserves this sign. Consequently Im f_{S,v}(y) >= Im y > 0. Its denominator M_{S-v} has no nonreal roots by induction; hence M_S has no roots in the upper half-plane or, by conjugation, the lower one. Nonnegativity of its roots follows because Q_S has nonnegative coefficients and positive leading coefficient, so it is positive at every positive x.

Moreover f_{S,v} has the explicit form y-c-sum_j a_j/(y-r_j) with a_j>0 after collecting nonzero residues, all poles real. Between consecutive poles it is strictly increasing from minus infinity to plus infinity; there is also one zero before the first pole and one after the last (or a single zero when there are no poles). Thus its reduced numerator and denominator strictly interlace, and reinserting the common factors gives weak interlacing of M_S and M_{S-v}. This completes the induction. Any zeros at x=0 of the sigma polynomial are harmless.

The condition includes arbitrary triangle-free cores with outside neighborhoods of size <=2, and also neighborhoods inducing a three-vertex path or a four-cycle. This proof applies even when the vertex cover is much larger than four. For the Brown-Erey defect-four problem it covers an infinite part of the proper four-star family, but not every possible outside neighborhood. It does not imply the complete original conjecture.

## 3. Three-core deletion ratios and isolated four-core vertices (Agent 15)

### Setup

Use the notation of [the clique-partition expansion](partition-formula-and-sparse-star-agent15.md). For vertex cover C, independent outside set U, let M_C(y)=(-1)^|C| Q_C(-y). Write d_i=t_i, z_i=y-d_i. All these polynomials are monic. A nonnegative Stieltjes ratio means a rational function of the form sum_j a_j/(y-r_j), with a_j>=0, real r_j>=0; we also use such ratios plus a nonnegative constant. These have nonpositive imaginary part in the open upper half-plane. The standard partial fraction criterion for weak interlacing (after cancelling common factors) is that the ratio of a monic degree k-1 polynomial to a monic degree k real-rooted polynomial is a Stieltjes ratio, with residues summing to one. In particular the numerator and denominator have nonnegative roots if both are known to have nonnegative roots. A function y-c-sum a_j/(y-r_j) has positive imaginary part there and has alternating real zeros and poles. These observations cover repeated roots via cancellation.

**Theorem 1.** If |C|<=3, then M_C has nonnegative real roots. For i in C, M_(C-i)/M_C is a nonnegative Stieltjes ratio. For any u in U, writing M^- for the polynomial after deleting u (same cover C), M^-/M_C is one plus a nonnegative Stieltjes ratio.

**Theorem 2.** If |C|=4 and H[C] has an isolated vertex, then sigma(complement H) has all real roots.

### Core deletion: proof of Theorem 1, first half

For an edgeless core H is bipartite and its rank polynomial counts matchings. The ordinary matching polynomial m_H(z)=sum_j (-1)^j m_j z^(n-2j) equals z^(n-2k) M_C(z^2). The usual matching-polynomial vertex-deletion interlacing follows from m_H/m_(H-v)=z-sum_{w adjacent v} m_(H-v-w)/m_(H-v) and induction by positive-residue partial fractions; in particular each deletion ratio is a Stieltjes ratio in z with nonnegative residues summing to one (real poles may have either sign). The poles and residues are symmetric under z -> -z, since the ratio is odd. Group the terms at opposite nonzero poles. For a core deletion, the resulting ratio M_(C-i)/M_C equals a_0/y+sum_{r>0}2a_r/(y-r^2). This also proves real nonnegative roots of M_C. Isolated outside vertices may be added before this argument to ensure n>=2k. For outside deletion, the same computation gives M^-/M_C=a_0+sum_{r>0}2a_r y/(y-r^2)=1+sum_{r>0}2a_r r^2/(y-r^2); thus Theorem 1 is already proved in the edgeless case.

For a pair joined by an H-edge, M_ij=z_i z_j-y. Its two roots are nonnegative, with lower root <=min(d_i,d_j) and upper root >=max(d_i,d_j); thus every singleton deletion interlaces. The same holds for a nonedge, where M_ij=z_i z_j-t_ij, since d_i d_j>=t_ij (integer common-neighbor counts).

For a three-core inducing P3, the sparse-star theorem applies: its only possible common-neighbor triple induces P3, so all triple block factors vanish.

For a three-core with just the edge 12, write t=t_123 and

    p=M_123=z_1 z_2 z_3-y z_3-t_13 z_2-t_23 z_1-t.

We prove the relevant sign inequalities at the two roots r_- <= r_+ of each deleted pair. If deleting 3, p=z_3 M_12-h with h=t_13 z_2+t_23 z_1+t. At r_+ all terms are nonnegative. At r_- they give h<=0: if t=0 this is immediate; otherwise d_1,d_2>=1 and t_13,t_23>=t, and

    d_1+d_2-2r_- = sqrt((d_1-d_2)^2+2(d_1+d_2)+1)-1 >= sqrt(5)-1 > 1.

If deleting 1, p=z_1 M_23-h with h=y z_3+t_13 z_2+t. Again h(r_+)>=0. For the lower root, put a=d_2-r_-, b=d_3-r_-; a,b>=0, ab=t_23. We need r_- b+t_13 a>=t. If t=0 or a>=1 this is immediate. Otherwise 0<a<1, t_23>=t>=1, d_2>=1, so the left side is at least t*((1-a)/a+a)>=t. Deletion of 2 is symmetric. Each h/M_deleted therefore has nonnegative pole residues (plus a real constant if necessary), hence p/M_deleted is of the form y-c-sum positive residues/(y-r). This proves real-rootedness and interlacing.

For a triangle core, p=z_1 z_2 z_3-y(z_1+z_2+z_3)+y. For deleting i, p=z_i M_jk-h with h=y(z_j+z_k-1). At the lower and upper roots of M_jk, respectively, z_j+z_k-1 equals minus and plus sqrt((d_j-d_k)^2+2(d_j+d_k)+1). As the roots are nonnegative, the same pole argument proves the claim.

The possible repeated-root issues in pair denominators are handled by a limit, by increasing the three d_i by distinct arbitrarily small positive private-neighbor increments. This leaves all t_B for |B|>=2 unchanged; the above inequalities continue to hold. The coefficients of Q stay nonnegative because adding such increments expands as a nonnegative linear combination of Q on induced subcores (each change affects only a singleton factor). Hence real roots of M are nonnegative. Weak interlacing persists under the limit. This proves all core deletions for k<=3, also under arbitrary nonnegative real private-neighbor increments.

### Outside deletion: proof of Theorem 1, second half

Start with outside vertex u absent, and put q=M_C for that graph; let p be the polynomial after adding u with neighborhood R subset C. The clique containing u yields p=q-h where

    h=sum_{nonempty A subset R, H[A] complete} (-1)^(|A|+1) M_(C-A).

If R is independent in H, h is a sum of one-core-vertex deletion polynomials, so h/q is a Stieltjes ratio. If R=C, differentiating the clique-partition block expansion in y gives h=q' (each differentiated block is an H-clique), so h/q=q'/q has residues equal to root multiplicities. Empty R is trivial. These cases settle k<=2.

For k=3 the only outstanding neighborhood is an adjacent pair R={1,2}. If H[C] consists of just this edge and an isolated vertex 3, h=q'-M_(C-3). The residues of q'/q are positive integers and those of M_(C-3)/q are nonnegative summing to one. Hence h/q has nonnegative residues.

If H[C] is P3, relabel so 12,23 are its edges, and t=t_13. At every root r of q we have the exact identities

    q=z_1 z_2 z_3-y z_1-y z_3-t z_2,
    h=(z_1+z_2-1) z_3-y-t,
    (r-z_1 z_2) h(r) = -r(d_1+z_1^2)-t(d_2+z_2^2),

where z_i=r-d_i in the final identity. Indeed q(r)=0 gives (r-z_1 z_2)z_3=-r z_1-t z_2; substitution in h gives the displayed formula. First increase the private degrees by arbitrarily small positive reals. Then every root r is positive: M(0)=-d_2(d_1 d_3-t)<0 and nonnegative real roots were proved above. No root of q can be a root of M_12=z_1 z_2-y, because at a common root z_1 z_2=r>0, and q=-r z_1-t z_2 cannot vanish (the z's have the same strict sign). M_12 has two distinct roots, interlaces q, and shares none; therefore q has three distinct roots. At each root r the sign of M_12(r) equals the sign of q'(r), since M_12/q has positive residues. The factor r-z_1 z_2=-M_12(r) has the opposite sign, while the right side is strictly negative. Consequently h(r)/q'(r)>0, and h/q is a Stieltjes ratio. Pass to the limit (or use the closedness of interlacing) to cover the original integer data.

For a triangle core, the block expansion depends on outside counts only through d_1,d_2,d_3: all larger blocks have factor x. Increasing one d_i by s>=0 changes M to M-s M_(C-i). Core-deletion interlacing, valid for arbitrary nonnegative real d_i, implies that every ordered root is nondecreasing under each such increase (the poles and monotonicity of M_(C-i)/M give the usual rank-one interlacing, including limits). Adding u with R={1,2} increases those two degrees by one. Adding u with R=C instead increases all three, and gives q-q', whose ordered roots interlace q in the right-shift direction, since q'/q has positive residues. Every ordered root for R={1,2} lies between the corresponding roots for R empty and R=C. It therefore interlaces q in the same right-shift direction. Equivalently h/q is a Stieltjes ratio.

In every case p/q=1-h/q has nonnegative imaginary part in the upper half-plane, strictly positive unless h=0. Thus p is real-rooted and the inverse q/p is one plus a Stieltjes ratio; equivalently the roots of p and q alternate with p shifted to the right. Repeated roots are covered by cancellation or the limits just described. This completes Theorem 1.

### Four-core with an isolated vertex

Let v be isolated in H[C], T=C-v, and keep U fixed. In a clique partition v is either a singleton or is paired with exactly one outside neighbor u. Thus

    M_C(y)=y M_T(y)-sum_{u in N_H(v)} M_(T,U-u)(y).

Theorem 1 gives that each ratio in the sum divided by M_T is one plus a Stieltjes ratio. Consequently M_C/M_T has positive imaginary part in the open upper half-plane; M_T is real-rooted. Thus M_C is real-rooted, and its roots are nonnegative by the nonnegative coefficients of Q_C. This proves Theorem 2 for all outside multiplicities, even when some vertices have degree four.

## 4. Four-core path P4 (Agent 41)

### Theorem

Let H have a four-vertex cover C={1,2,3,4} inducing the path 1–2–3–4, with independent outside set U and arbitrary outside neighborhoods and multiplicities. Then the sigma polynomial of the complement of H has only real roots.

We use the [clique-partition expansion](partition-formula-and-sparse-star-agent15.md) and [three-core interlacing theorem](three-core-interlacing-agent15.md). As there, for S contained in C let M_S(y) be the monic signed reciprocal rank polynomial on S union U. All the polynomials on at most three core vertices have nonnegative real roots; each core-deletion ratio is a Stieltjes ratio (nonnegative residues at nonnegative real poles), and every outside-deletion ratio is one plus a Stieltjes ratio. We prove that one of the endpoint-deletion cubics interlaces M_C, except for a directly checked six-vertex graph.

### 1. Endpoint recurrence

Delete endpoint 1. Write q=M_{234}, a=y-d2, b=y-d3, c=y-d4, where d_i counts the outside neighbors of i. Set t=t24, the number of common outside neighbors of 2 and 4, and

    A=M_{34}=bc-y,  B=M_{24}=ac-t,  C'=M_{23}=ab-y,
    q=bB-y(a+c).

For an outside vertex u, a superscript minus u denotes removal of that vertex. Enumerate the clique containing endpoint 1: a singleton, the core edge 12, an edge to an outside neighbor u, or the triangle 12u. This gives exactly

    p=M_{1234}=y q-y A-sum_{u adjacent 1} q^(-u)
                           +sum_{u adjacent 1,2} A^(-u).

Thus p/q=y-d1-h/q, where

    h=y A + sum_{u adjacent 1}(q^(-u)-q)
                 -sum_{u adjacent 1,2} A^(-u).

All summands q^(-u)-q for u not adjacent to 2 have Stieltjes ratios over q, by the three-core theorem. For u adjacent to both 1 and 2, the expression q^(-u)-q-A^(-u) depends on its neighborhood R inside {2,3,4}. Substitution of the altered degrees (each decreases by one if the vertex is adjacent) and common count t gives the table:

| R | expression |
|---|---|
| {2} | 0 |
| {2,3} | B |
| {2,4} | C'+b |
| {2,3,4} | B+C'+a+b+1 |

The first two are harmless by core-deletion interlacing. The only remaining numerator to analyze is

    S=y A+k(C'+b)+l(B+a+1),

where k counts outside neighbors of 1,2,4, and l counts outside neighbors of all four vertices. In particular 0<=l<=k<=t. We will show that S/q has nonnegative residues except possibly when

    (d2,d3,d4,t,k,l)=(1,1,2,1,1,0).                (E)

Its polynomial part is a real constant (degree at most that of q). Then h/q is also a real constant plus a Stieltjes ratio, so p/q has positive imaginary part in the open upper half-plane and cannot vanish there. The real coefficients exclude nonreal roots in the lower half-plane, and the original nonnegative sigma coefficients exclude positive sigma roots.

### 2. Positive roots of the cubic: sign reduction

If t=0 then k=l=0, and y A/q has the desired property directly. Suppose t>=1. Let r>0 be a root of q; from the defining identity,

    bB=r(a+c),  AB=r(c^2+t),  C'B=r(a^2+t)

at y=r. The second and third identities follow by multiplying out and using the first. The denominator B does not vanish at a positive root: otherwise a+c=0, ac=t>0, impossible over the reals. Since B interlaces q, all positive roots of q are simple and B(r) has the sign of q'(r). Therefore it suffices to show B(r)S(r)>=0.

The region 0<=l<=k<=t is a triangle, and the numerator is affine in k,l. It suffices to check (k,l)=(0,0),(t,0),(t,t). The first is immediate. Write S1=r A+t(C'+b), S2=S1+t(B+a+1). The identities yield

    B S1 = r [r(c^2+t)+t(a^2+a+t+c)],
    B S2 = B S1 + t B(B+a+1).                       (1)

For r>=1/4, the first is nonnegative: r c^2+t c+t^2>=0 by its discriminant, and r t+t(a^2+a)>=t(r-1/4)>=0.

For r>=1/2, use B(B+a+1)>=-(a+1)^2/4 and complete the square in c in (1). We obtain

    B S2/t >= r^2+t(r-1/4)
                 +(r-1/4)a^2+(r-1/2)a-1/4
            >= r^2+t(r-1/4)-1/4-(r-1/2)^2/[4(r-1/4)]
            >= r^2-r/4-1/8+t(r-1/4) > 0.

The final quadratic r^2-r/4-1/8 is nonnegative for r>=1/2.

### 3. Roots in [1/4,1/2)

Since t>=1, d2,d4>=1. If d3=0, the positive roots obey B=a+c, or (a-1)(c-1)=t+1. For r<1/2 the left side exceeds (t+1/2)^2>t+1, impossible. Hence d3>=1 in this interval; a,b,c are all negative and B>0 by bB=r(a+c).

If d2=1, B+a+1=B+r>0. If d4=1, then t=1, and with X=d2-r, Z=1-r, the second identity in (1) simplifies exactly to

    B S2 = r^2 (X^2+Z^2+2)>0.

If d2,d4>=2, write X=d2-r, Z=d4-r. Then B+a+1=X(Z-1)+1-t. This is nonnegative if t=1, if t>=3 (use X>=t-1/2,Z-1>=t-3/2), or if t=2 and at least one of d2,d4 is at least three. In the only remaining case d2=d4=t=2, X=Z in (3/2,7/4], B<=17/16 and B+a+1>=-1/4. Here

    B S1 = r[r(X^2+2)+2(X^2-2X+2)]
         >= (1/4)[(1/4)(17/4)+2(5/4)]=57/64,

while t B(B+a+1)>=-17/32. This proves positivity of B S2.

### 4. Roots strictly between 0 and 1/4: seven finite triples

The case d3=0 was already excluded for positive r<1/2. For d3>=1 put X=d2-r,Y=d3-r,Z=d4-r. All are positive and

    (XZ-t)/(X+Z)=r/Y<1/3.

The left side increases with X and Z and decreases with t. Using X>d2-1/4,Z>d4-1/4 and t<=min(d2,d4), this forces the ordered pair (d2,d4) and t to be one of (1,2,1), (2,1,1), (1,3,1), (3,1,1), (2,2,2): if the smaller degree is 1, the larger is at most 3 (at (1,4,1) the lower bound is 29/72>1/3); (1,1,1) would have B<0. If both degrees are at least 2, the cases (2,3,2) and (2,2,1) give lower bounds respectively 5/8 and 33/56; for smaller degree at least 3 the bound ((m-1/4)^2-m)/(2(m-1/4)) exceeds 1/3 and increases with m.

Moreover Y=r(X+Z)/(XZ-t). The numerator increases and the denominator decreases with r on (0,1/4), so Y<2 for the pairs (1,2,1),(2,1,1), and Y<14/17 for the other three. Thus d3<=2 in the first two pairs and d3=1 in the others. All seven possibilities are listed below.

Let q1=y^3-6y^2+7y-1 and q2=y^3-7y^2+10y-2. The smallest roots lie respectively in (165/1000,166/1000) and (238/1000,239/1000), by endpoint substitution, and these are the only roots in (0,1/4), since the derivatives are positive on that interval. Substituting into S1 and S2 gives the following exact sign certificate (the cubic expressions are included to make rational interval checking immediate).

| (d2,d3,d4,t) | q | S1 | S2 |
|---|---|---|---|
| (1,1,2,1) | q1 | y^3-3y^2 (<0) | y^3-2y^2-2y+1 (>0) |
| (1,2,2,1) | q2 | y^3-4y^2+y (>0) | y^3-3y^2-y+1 (>0) |
| (2,1,1,1) | q1 | y^3-2y^2-2y+1 (>0) | y^3-y^2-4y+1 (>0) |
| (2,2,1,1) | q2 | y^3-3y^2-2y+2 (>0) | y^3-2y^2-4y+2 (>0) |
| (1,1,3,1) | q2 | y^3-4y^2+y (>0) | y^3-3y^2-2y+2 (>0) |
| (3,1,1,1) | q2 | y^3-2y^2-3y+2 (>0) | y^3-y^2-6y+2 (>0) |
| (2,1,2,2) | q2 | y^3-2y^2-4y+2 (>0) | y^3-10y+4 (>0) |

In the last row S2 uses l=t=2 (not merely l<=d3): S1=y^3-2y^2-4y+2 and B+a+1=y^2-3y+1, giving S2=y^3-10y+4.

Because k,l are integers, in the first row t=1 and the only problematic vertex of the triangle is k=1,l=0. This is precisely (E).

### 5. Zero roots and the two-endpoint conclusion

If t>=1 and q has root zero, then either d3=0 or d2d4=t (which forces d2=d4=t=1). In the former case q=y[B-a-c] and B(0)-a(0)-c(0)>0, so zero is simple; b(0)=A(0)=C'(0)=0 and l=0, hence S(0)=0. In the latter case q=y[y^2-(d3+4)y+2d3+2], again with simple zero, and A(0)=C'(0)=d3, b(0)=-d3,B(0)=a(0)+1=0, hence S(0)=0. Thus the residue at zero is nonnegative (zero) in every case. The t=0 case was already covered by interlacing without any simplicity assumption.

We have proved the endpoint deletion argument unless (E) holds. Reversing the path gives a second endpoint argument; it fails only if d3=d2=1,d1=2,t13=1, with an outside vertex adjacent to 1,3,4 but not 2. If both exceptions hold, the outside neighborhoods are exactly one vertex of type {1,2,4} and one of type {1,3,4}, apart from isolates: the respective degrees d2=d3=1 force distinct such vertices, and these exhaust d1=d4=2. Direct substitution into the clique-partition polynomial gives

    p(y)=y^4-9y^3+20y^2-10y+1.

It has alternating signs at y=0,1/4,1,3,6, respectively +,-,+,-,+, so it has four positive real roots. This handles the sole doubly exceptional configuration.

Consequently every P4 four-star is sigma-real. The proof uses integrality of outside multiplicities; it does not assert the false continuous analogue for arbitrary nonnegative real multiplicities. The remaining 2K2 type is proved in Section 5. QED.

## 5. Four-core matching 2K2 (Agent 41)

### Theorem and notation

Let H have a four-vertex cover C={1,2,3,4} inducing precisely the edges 12 and 34, with independent outside set U and arbitrary outside neighborhoods and multiplicities. Then the sigma polynomial of complement H has only real roots.

Use the [clique-partition expansion](partition-formula-and-sparse-star-agent15.md) and [three-core interlacing theorem](three-core-interlacing-agent15.md), with M_S(y) the signed reciprocal rank polynomial for core S and outside set U. Delete vertex 1, set q=M_{234}, a=y-da, b=y-db, c=y-dc with da=d2, db=d3, dc=d4. Let t=t23, s=t24, w=t234 count common outside neighbors. Necessarily

    0<=t<=min(da,db), 0<=s<=min(da,dc),
    max(0,t+s-da)<=w<=min(t,s).

Write

    A=M_{34}=bc-y, B=M_{24}=ac-s, C'=M_{23}=ab-t,
    q=aA-tc-sb-w.

The three-core theorem makes q nonnegative-rooted and each A/q, B/q, C'/q a Stieltjes ratio (nonnegative real pole residues); the outside-deletion ratios are one plus Stieltjes ratios.

Enumerating the clique containing vertex 1, as in the P4 proof, gives

    p=M_{1234}=yq-yA-sum_{u adjacent 1} q^(-u)
                          +sum_{u adjacent 1,2} A^(-u).

Thus p/q=y-d1-h/q, where h=yA+sum(q^(-u)-q)-sum A^(-u). For u adjacent to 1 but not 2 the summand divided by q is Stieltjes by the three-core theorem. For u adjacent to 1 and 2, substituting the reduced degrees and overlap counts gives

| Neighborhood R of u inside {2,3,4} | q^(-u)-q-A^(-u) |
|---|---|
| {2} | 0 |
| {2,3} | B+c |
| {2,4} | C'+b |
| {2,3,4} | B+C'+a+b+c+3 |

Let i,j,m count the outside vertices adjacent to 1 and having respectively the last three neighborhood types. Then

    0<=i<=t-w, 0<=j<=s-w, 0<=m<=w,
    S=yA+i(B+c)+j(C'+b)+m(B+C'+a+b+c+3).

It suffices to show S/q is a real constant plus a Stieltjes ratio; p/q will then have positive imaginary part in the open upper half-plane. The following proof shows this except in two explicit cases (and swapping b,c) requiring da=2 and {db,dc}={1,2}.

### 1. Simple poles and direct cases

At a root r of q we have the exact identities

    a A=t c+s b+w,
    A B=t c^2+w c+s r,
    A C'=s b^2+w b+t r.                         (1)

Suppose t,s>0. At r=0, A=db dc>0. At r>0, A=0 would give bc=r>0 and tc+sb+w=0. Positive b,c are impossible; for b,c<0 put Y=-b,Z=-c. Then tZ+sY=w, so w>0 and Y+Z<=1, implying r=YZ<=1/4. But db,dc>=1 imply Y,Z>=1-r>=3/4, contradiction. Thus A and q have no common root. Since A interlaces q, all its roots are simple, with A(r) having the sign of q'(r). It is sufficient and necessary to check A(r) S(r)>=0 at each root r.

If t=s=0, S=yA and q=aA, so S/q=y/(y-da) is a real constant plus a Stieltjes ratio. If s=0<t (the other case is symmetric), then w=j=m=0, B+c=(a+1)c and at every root of q with A nonzero,

    S/A=r+(i/t)a(a+1).

This is nonnegative, since 0<=i/t<=1 and r+a(a+1)>=0: for r>=1/4 complete the square; for r<1/4, da>=1, the da=1 value is r^2 and da>=2 makes a(a+1)>0. A can share a root with q only at zero, with dc=0; then q=y[a(b-1)-t], whose bracket at zero is da(db+1)-t>0, and S(0)=0. Thus the residue there is zero. At other roots no common root with A and interlacing imply simplicity as above.

Another direct case is t=s=w=1. Here i=j=0 and the third summand equals (a+1)(b+c+1). From q(r)=0, b+c+1=aA, hence S/A=r+m a(a+1)>=0. These cases include every da<=1. Below assume t,s>0, da>=2, not t=s=w=1.

### 2. All roots r>=9/10, independent of parameters

Set k=i+m, l=j+m, alpha=k/t, beta=l/s, L=alpha+beta. Thus alpha,beta in [0,1], m<=w, alpha>=m/t, beta>=m/s. If L=0 then S=rA and the claim is immediate. Otherwise set X=t c,Y=s b. Equation (1) gives

    AS = r A^2+alpha X^2+beta Y^2
             +(alpha X+beta Y)(A+w)+rst L
             +m(X+Y+w+3A).

Completing the squares in X,Y gives

    AS >= (r-L/4) A^2+(2m-Lw/2)A
                 +rst L-Lw^2/4-(m^2/4)(1/alpha+1/beta).

If alpha or beta vanishes then m=0 and its absent square term is interpreted as zero. If m>0 then alpha beta>=m^2/(st), so the last subtraction is at most st L/4. Also w^2<=st. Therefore the constant term is at least st L(r-1/2), and the quadratic coefficient is at least r-1/2.

For the linear coefficient put u=m/sqrt(st), v=w/sqrt(st). We have 0<=u<=v<=1 and L>=2u by AM-GM. If 2u-Lv/2<=0, its square divided by L is at most Lv^2/4<=1/2. If it is positive, its square divided by L is at most

    u^2(4/L-2+L/4) <= u(2-u)^2/2 <= 16/27,

where the expression in L decreases for 0<L<=2, and the final one-variable cubic is maximized at u=2/3. Consequently (2m-Lw/2)^2<= (16/27)st L. For r>=9/10 the discriminant of the lower quadratic is at most st L(16/27-4(2/5)^2)<0. Its leading coefficient is positive, so AS>0. This is a uniform analytic bound, with no restriction on the outside multiplicities.

### 3. Small roots: the single-negative-term lemma

Let 0<=r<9/10 and set X=da-r,Y=db-r,Z=dc-r, P=X-1. These are positive (P>0), and

    X A=tZ+sY-w.

The right side is positive: if w=0 this is immediate; otherwise db+dc>=3 since the excluded case t=s=w=1 is the only one with both db=dc=1 and w>0, and tZ+sY-w>=w(Y+Z-1)>0. Thus A(r)>0, and by interlacing B,C' are nonnegative there. The three type summands in S are

    h1=P Z-s, h2=P Y-t,
    h3=P(Y+Z-1)-(s+t)+2.                       (2)

If only h1 can be negative, it is enough to check S1=r A+(t-w)(B+c). Equation (1) and B(B-Z)>=-Z^2/4 give

    B S1 = r(t Z^2-w Z+s r)+(t-w)B(B-Z)
          >= s r^2-w r Z+[r t-(t-w)/4] Z^2.    (3)

For r>=1/2 the right side is strictly positive by the quadratic discriminant bound w^2<=st: the quadratic coefficient is at least t(r-1/4), and if w>0 it is strictly larger. The w=0 case is immediate. For r>1/4 it is also strictly positive if w=0, or if s=w=1: in the latter case its quadratic coefficient is at least r, and the lower bound is r[(Z-1/2)^2+r-1/4]>0. These inequalities imply B>0 and S1>0, so no division-by-zero issue arises. Interchanging b,c and t,s gives the symmetric lemma for h2. If all three type summands are nonnegative, S>=0 without any such bound.

### 4. Every da>=4 is safe at small roots

Then P>21/10. If dc>=2, h1>=P(dc-r)-dc>=P(2-r)-2>0; if dc=1, s=1 and h1>=0 whenever r<=1/2. The same applies to h2.

Write D=db+dc. For D>=4, h3>=P(D-2r-1)-D+2>0 (the lower bound increases with D, and at D=4 exceeds (21/10)(6/5)-2). For D=3, A=YZ-r>0 forces r<2-sqrt(2)<3/5; then h3>=P(2-2r)-1>0. For D=2, A>0 forces r<(3-sqrt(5))/2<2/5; then h3>=P(1-2r)>0, and h1,h2>0 since Y=Z=1-r>3/5. Hence at most one type summand is negative, necessarily h1 or h2 with r>1/2. Section 3 applies. This also covers any zero root.

### 5. Every tail with da=2 or 3 and max(db,dc)>=32 is safe

By symmetry assume db>=32. Formula (2) makes h2 and h3 positive: for da=2, P>1/10, Y>311/10, D>=33, and t,s<=2; for da=3, use P>11/10, t,s<=3. Thus only h1 can be negative.

In fact r>1/4. Otherwise the root relation is

    (XZ-s)Y=Xr+tZ-w.

For da=2, using Z>=dc-1/4 and s<=dc gives XZ-s >= (5/16)dc, while the right side is at most (5/2)dc. Hence Y<=8, impossible since db>=32. For da=3 the same bounds are respectively (17/16)dc and (15/4)dc, giving Y<=60/17, also impossible.

If r>=1/2 apply (3). For 1/4<r<1/2, if w=0 apply (3) as well, and if t=w the h1 term has coefficient zero. Otherwise t>w>0. For da=2, necessarily t=2,w=1 and the feasibility condition t+s-w<=da gives s=1. For da=3, h1<0 implies dc=1: if dc>=2 then P>3/2 gives P Z>(3/2)(dc-1/2)>dc>=s. Thus s=w=1 in this case too. Again apply (3).

### 6. Exact finite trace-matrix certificate

It remains only da in {2,3}, 1<=db<=dc<=31, positive t,s with the feasible w range above, excluding the direct case t=s=w=1. Rather than isolate small roots numerically, the [standalone checker](../sims/2k2-endpoint-residue-agent41.py) verifies signs at **all** three roots by exact integer arithmetic.

For each of 7,529 parameter tuples, S depends affinely on i,j,m, so test all eight corners of their box (including duplicates when an interval collapses). Let R(y) be the remainder of A(y)S(y) modulo the monic cubic q. For roots r_1,r_2,r_3, form the symmetric matrix

    T_ab = sum_{j=1}^3 R(r_j) r_j^(a+b),    a,b=0,1,2.

This is V diag(R(r_j)) V^T for the invertible real Vandermonde matrix V, since the roots are real and simple by section 1. Thus all three desired signs are equivalent to positive semidefiniteness of T. The checker uses Newton power sums and the seven principal minors of the 3x3 matrix; no numerical approximations or external solver. It tests 60,232 corners and obtains exactly two distinct failing corners:

| (da,db,dc,t,s,w) | (i,j,m) | q | R |
|---|---|---|---|
| (2,1,2,1,1,0) | (0,1,0) | y^3-6y^2+8y-1 | 3y^2-y |
| (2,1,2,1,2,1) | (0,1,0) | y^3-6y^2+7y-1 | 8y^2-8y+1 |

All intervals for i,j,m in these two exceptions are either [0,0] or [0,1]; since the counts are integers every actual tuple is itself a corner. Hence there are no untested interior exceptional possibilities. Swapping b,c covers the other ordering of their degrees.

### 7. A good core deletion always exists

The analysis proves that deletion of vertex 1 gives p/q with strictly positive imaginary part in the upper half-plane, unless its partner vertex 2 has outside degree 2 and the other core edge has outside degrees 1 and 2. These conditions are necessary for failure of the residue test, not a claim that the corresponding quartic is nonreal.

If some core vertex has outside degree different from 2, delete its paired partner instead: the necessary failure condition is violated. If all four outside degrees equal 2, every deletion violates the other-edge degree condition. Thus at least one of the four deletion arguments always applies. Consequently p is real-rooted, and all sigma roots of complement H are real and nonpositive. QED.

### 5.8 Universal core closure and exhaustion of all four-core types

Let H have vertex cover C, independent outside set U, and a vertex v in C adjacent to every other vertex of C. Put T=C-v and let d be the number of neighbors of v in U. Let R_H be the clique-partition rank polynomial as before, and write Q_C(x)=x^|C| R_H(1/x). Then

    Q_C(x) = (x+d) Q_T(x) + x Q_T'(x).             (1)

Here Q_T is formed on H-v with the same U. To prove (1), every clique partition of H-v has exactly |T| minus its rank blocks lying wholly inside T: each block containing an outside vertex consumes as much rank as it contains core vertices, and each pure core block consumes one less. Thus the exponent of x in Q_T counts precisely the pure core blocks. A partition of H extends uniquely in one of three ways: v as a new singleton pure block (factor x), v added to one of the pure core blocks (every such block is allowed, and a partition with j pure blocks contributes j x^j, giving x Q_T'), or v added to the block containing a particular neighbor u in U. There are exactly d such blocks, all distinct because U is independent, and each is allowed because v is adjacent to all core vertices. This proves the identity.

With q(y)=(-1)^|T| Q_T(-y) and p(y)=(-1)^|C| Q_C(-y), identity (1) becomes

    p(y)=(y-d)q(y)-y q'(y).

If q has only nonnegative real roots r_j, counted with multiplicity, then

    p(y)/q(y)=y-d-sum_j y/(y-r_j).

For y in the open upper half-plane, each term y/(y-r_j)=1+r_j/(y-r_j) has nonpositive imaginary part. Hence p/q has strictly positive imaginary part there and has no zero there. Neither does q; conjugation rules out the lower half-plane, so p is real-rooted. Nonnegative coefficients of Q_C imply that the roots of p are nonnegative. This handles repeated and zero roots without any separate perturbation.

### Exhaustion of four-core types

Suppose now |C|<=4.

* For |C|<=3 the [three-core interlacing theorem](three-core-interlacing-agent15.md) applies.
* If |C|=4 and H[C] has maximum degree three, it has a universal core vertex and (1) applies to the three-core polynomial.
* If the maximum degree is at most two, H[C] is a disjoint union of paths and cycles. It either has an isolated vertex, is P4, is 2K2, or is C4. The isolated-vertex case is the [three-core outside-deletion recurrence](three-core-interlacing-agent15.md). The [P4](p4-endpoint-residue-agent41.md) and [2K2](2k2-endpoint-residue-agent41.md) cases are established by the endpoint-residue arguments. Finally C4 is triangle-free, and the complement of every induced subgraph of C4 has components of size at most two (it is an induced subgraph of 2K2). Thus the [all-rank sparse-star theorem](partition-formula-and-sparse-star-agent15.md) applies immediately, regardless of the outside neighborhoods.

This proves directly that every graph H admitting a vertex cover of size at most four has real-rooted sigma polynomial of its complement. No appeal to a clique-cut-set closure theorem, or to the detailed enumeration of proper-four-star core cases in the thesis, is needed. The new identity also gives a general preservation theorem for adding universal core vertices with arbitrary outside neighborhoods, whenever the smaller-core polynomial is real-rooted.


## 6. Two-center M1 exceptional family (Agent 15)

**Theorem.** Let H be a graph built from a five-cycle, two additional vertices u,v with arbitrary neighborhoods in the cycle and optional mutual adjacency, and arbitrarily many independent extra vertices adjacent only to u, only to v, or to both. Then the sigma-polynomial of the complement of H has only real zeros. Isolates of H may be added freely. This contains all graphs of the M1 family of Erey's 2015 thesis, Definition 2.4.1 (whose Theorem 2.4.4 established strong log-concavity).

### Coefficient formula

For a graph K write R_K(z)=sum over partitions into cliques of z^(|V(K)|-number of blocks). Then sigma(complement(K),x)=x^|V(K)| R_K(1/x). Let B be the induced seven-vertex core of H. Put m1,m2,t for the numbers of u-only, v-only, common extra neighbors; x1=m1+t,x2=m2+t, and d=1 if uv is an edge (0 otherwise). Every clique uses at most one extra vertex, and every nonsingleton clique involving an extra vertex contains u or v. Counting the options yields

    R_H(z) = R_B(z) + x1 z R_(B-u)(z) + x2 z R_(B-v)(z)
             + (x1*x2-(1-d)*t) z^2 R_C5(z).

Indeed when exactly one center is in a clique with an extra vertex there are x_i choices, and the other center and cycle remain arbitrary; when both are matched to different extras there are x1*x2-t injective choices; when uv is an edge the t common neighbors can instead form a triangle with both centers, contributing the same rank two. Also R_C5(z)=1+5z+5z². The maximum rank is at most four, since deleting the two centers reduces rank by at most two and leaves C5 and isolated vertices, with rank at most two.

Thus Q(w)=w^4 R_H(1/w)=w^4+a w³+b w²+c w+d0 is monic, including zeros at 0 if rank is below four. The four coefficients are exact polynomial functions of the three integer multiplicities. Compute the core coefficients by enumerating every set partition of at most seven vertices once and testing clique membership. Dihedral symmetries of C5 and swapping u,v reduce the 32²*2 choices of core adjacency masks and center edge to 156 canonical cases (78 mask-pair orbits, two center-edge choices).

### Quartic criterion (including multiple roots)

Define the depressed quartic coefficients p=b-3a²/8 and r=d0-ac/4+a²b/16-3a⁴/256. Let

    F=3a²-8b=-8p;
    G=3a⁴+16b²-16a²b+16ac-64d0=16(p²-4r);
    D=discriminant(Q).

If F,G,D>=0 then every root is real. To prove sufficiency, shift by a/4 to zero cubic coefficient. If there are no real roots, the roots have the form s±it and -s±iu with t,u>0 (including repetitions). Then p=t²+u²-2s² and p²-4r=(t²-u²)²-8s²(t²+u²). If p<=0, the latter is strictly negative. If exactly two roots are real and distinct, the discriminant is negative (the conjugate pair contributes one negative squared difference, the other factors pair to positive magnitudes). If exactly two roots are real but equal, the roots have the form s,s,-s±it with t>0. Now p=t²-2s², and p²-4r=t²(t²-8s²), again strictly negative under p<=0. These cases exhaust nonreal possibilities, including D=0. Hence the weak inequalities suffice without assuming simple roots.

### Exact unbounded sign certificate

Run [the standalone Python 3 certificate](../sims/m1-unbounded-agent15.py), with assertions enabled:

    python3 sims/m1-unbounded-agent15.py

For every canonical core compute F,G,D in Z[m1,m2,t] by sparse integer-polynomial arithmetic. Split the domain into m1>=m2 and m2>=m1, substituting the larger multiplicity by the smaller plus a nonnegative difference. For each of the 936 resulting polynomial/ordered-cone pairs, prove coefficient nonnegativity by recursive finite subdivisions. If all coefficients are nonnegative, the polynomial is nonnegative on the whole nonnegative orthant. Otherwise choose a coordinate j and positive integer k and replace the domain by j=0,...,k-1, and j=k+y where y is a new nonnegative integer. Each restricted polynomial is calculated by exact substitution or binomial expansion. A choice heuristic orders candidate subdivisions by negative coefficient count; it has no role in acceptance. Every branch is visited; every terminal leaf must have nonnegative integer coefficients. Assertions reject an unsuccessful search or a shift exceeding 40 in any coordinate. This is a finite proof of the inequalities on the entire nonnegative integer orthant, not a test of a box. The original implementation certified 156 cores, 5457 subdivision nodes total, maximum single tree 146. The standalone code uses the equivalent integer score rather than a floating ratio.

This proves the theorem, by the quartic criterion. Multiplication by a power of x for isolates preserves it. Li's structural theorem (Erey thesis, Theorem 2.4.1) and the existing small-order census reduce the original defect-four problem to proper four-stars and the M1/M2 exceptional families. This manuscript closes the M1 part, not the proper-four-star part or original question. No original-problem-count increment.

Source: A. Erey, *An Investigation on Graph Polynomials* (2015), pp. 35–40, [institutional thesis](https://dalspaceb.library.dal.ca/server/api/core/bitstreams/5626cf19-3977-4c80-bd08-e6f704a76088/content#page=46). Brown–Erey, *On the roots of sigma-polynomials*, arXiv:1311.6426v2, Section 4. Scoped priority not yet independently checked.

## 7. One-center M2 exceptional family (Agent 41)

**Theorem.** Let A be any graph on at most seven vertices for which the maximum clique-partition rank is at most three. Add a new vertex v adjacent to an arbitrary subset of V(A), and add any nonnegative integer m of private leaves adjacent only to v. Then the sigma polynomial of the complement of the resulting graph has all roots real. The number of leaves is unbounded, and no restriction on the chosen neighborhood is imposed.

### Proof

Write R_H(z) for the sum of z^(|V(H)|-|P|) over all clique partitions P of H. Let B be A plus v before the leaves are added. Any clique partition of the extended graph either leaves every new leaf as a singleton or pairs exactly one leaf with v; in the latter case the remaining base is A. Thus

    R_H(z)=R_B(z)+m z R_A(z).

Adding one vertex increases clique-partition rank by at most one (remove it from its block). Hence R_A has degree at most three and R_B at most four. The reciprocal polynomial

    Q_m(x)=x^4 R_B(1/x)+m x^3 R_A(1/x)
           =x^4+a(m)x^3+b(m)x^2+c(m)x+d(m)

is monic with four affine-integer coefficients in m. Its nonzero roots agree with those of the sigma polynomial of complement H.

We use the quartic criterion from the [M1 proof](m1-real-rooted-agent15.md). For completeness, if D is the discriminant, the sufficient conditions are

    F=3a²-8b >=0,
    G=3a⁴+16b²-16a²b+16ac-64d >=0,
    D>=0.

After depressing the quartic, the first two conditions say p<=0 and p²-4r>=0, where p,r are the quadratic and constant coefficients. Four nonreal roots must be s±it,-s±iu with t,u>0; then p=t²+u²-2s² and p²-4r=(t²-u²)²-8s²(t²+u²)<0 whenever p<=0. Two distinct real roots and a conjugate pair give D<0. If the two real roots coincide, write them s,s and -s±it; then p=t²-2s² and p²-4r=t²(t²-8s²)<0 under p<=0. Thus the three weak inequalities exclude all nonreal configurations, including repetitions.

The [standalone integer checker](../sims/m2-unbounded-agent41.py) constructs all simple graph isomorphism classes through order seven inductively. From each representative of order n, add one vertex with each of the 2^n possible neighborhoods. Canonicalization uses the lexicographically minimal adjacency bit string over all permutations respecting sorted degree groups, which is an exact isomorphism invariant and complete: any isomorphism maps degree groups to degree groups. Induction on deletion of the last vertex therefore proves exhaustiveness, independent of any graph-atlas dataset.

For each eligible base, compute R_A by choosing the clique block containing its least-indexed vertex and recursing on its complement. For each of its 2^n possible v-neighborhoods N, calculate R_B by summing z^|S| R_(A-S)(z) over every clique S contained in N, including the empty clique. Deduplication by the exact pair (R_B,R_A) is valid because these alone determine Q_m.

For every pair the checker computes F(m),G(m),D(m) exactly in Z[m] via integer polynomial arithmetic. For any one of these polynomials P, find the least nonnegative integer shift k for which every coefficient of P(k+y) is nonnegative. At all smaller integer shifts j the constant term P(j) is checked nonnegative. Consequently P(m)>=0 for every nonnegative integer m, either by a direct evaluation or by the nonnegative coefficients at the chosen shift. The program fails explicitly if any negative value occurs or no successful shift is found by 200. No root approximations or numerical discriminants are used.

### Exact execution results

| Base order | All unlabeled graphs | Rank <=3 | New distinct polynomial pairs |
|---:|---:|---:|---:|
| 0 | 1 | 1 | 1 |
| 1 | 1 | 1 | 1 |
| 2 | 2 | 2 | 4 |
| 3 | 4 | 4 | 12 |
| 4 | 11 | 11 | 45 |
| 5 | 34 | 33 | 208 |
| 6 | 156 | 121 | 1138 |
| 7 | 1044 | 377 | 4815 |
| Total new pairs | | | 6224 |

All 18,672 sign certificates pass. The largest required shift is ten. Reproduce with

    python3 problems/sigma-real-defect-four/sims/m2-unbounded-agent41.py

This establishes the theorem for arbitrary integer m, not merely a bounded graph-order range. Every M2 base in Erey's Definition 2.4.2 (the L and S families of seven-vertex rank-three graphs) is included, so the complete defect-four candidate no longer needs to rely on the numerical real-rootedness estimates of Erey's M2 theorem. This proves the M2 exceptional-family case needed in Section 1.

## 8. Conclusion and reproducibility

Sections 2–5 exhaust every graph with a four-vertex cover. Sections 6–7 prove the two unbounded star-extension families. The rank-essential deletion argument in Section 1 exhausts ranks at most four, including the exact rank-stable base case in Section 1. Every real sigma root is nonpositive because its coefficients are nonnegative and its leading coefficient is positive.

**Sharpness.** Brown–Erey, Section 4, record the two eight-vertex Royle examples with chromatic number three and nonreal sigma roots. Hence the cutoff of four cannot be increased to five. Joining either example with an arbitrary complete graph only multiplies its sigma polynomial by a power of x: vertices in the added clique must each occupy a distinct new independent-set block. Thus the counterexamples at defect five persist in every order at least eight, whereas the theorem gives real-rootedness at defect four in every order. The exact universal chromatic-defect threshold is therefore four, conditional on acceptance of this candidate proof.

Run from repository root with Python 3, assertions enabled:

    python3 problems/sigma-real-defect-four/sims/m1-unbounded-agent15.py
    python3 problems/sigma-real-defect-four/sims/2k2-endpoint-residue-agent41.py
    python3 problems/sigma-real-defect-four/sims/m2-unbounded-agent41.py
    g++ -O3 -std=c++17 problems/sigma-real-defect-four/sims/gallai-stable-rank-four-agent41.cpp -o /tmp/gallai-stable
    /tmp/gallai-stable

The M1 certificate covers 156 core orbits and 936 polynomial/ordered-cone pairs, using a finite sign-preserving subdivision of the whole nonnegative integer domain. The 2K2 certificate checks all 60,232 corners from 7,529 bounded residue-parameter tuples; the analytic tail bounds prove exhaustiveness and the only two failing corners cannot obstruct every deletion. The M2 certificate checks 18,672 univariate polynomial signs on the whole nonnegative integer domain, corresponding to 6,224 distinct exact polynomial pairs. These are exact finite algebraic certificates, not graph-size sampling. The independent Gallai base-case certificate covers 236 connected stable rank-four graphs; the disconnected case is two C5 components. The earlier order-12 census is additional corroboration, not an unbounded-size proof.

## References and provenance

1. J. I. Brown and A. Erey, *On the roots of sigma-polynomials*, [arXiv:1311.6426](https://arxiv.org/abs/1311.6426), especially the conclusion.
2. A. Erey, *An Investigation on Graph Polynomials*, PhD thesis, 2015, [institutional PDF](https://dalspaceb.library.dal.ca/server/api/core/bitstreams/5626cf19-3977-4c80-bd08-e6f704a76088/content), Sections 2.3–2.4, Theorems 2.3.7 and 2.4.1, Definitions 2.4.1–2.4.2, Lemma 2.4.8. Li's classification is cited through Theorem 2.4.1.
3. M. Stehlik, *Critical graphs with connected complements*, J. Combin. Theory B 89 (2003), 189–194, [DOI](https://doi.org/10.1016/S0095-8956(03)00069-8), states and strengthens Gallai's theorem. The new structural reduction is documented in [Gallai rank-essential deletion](gallai-rank-essential-reduction-agent41.md); the direct four-cover closure is in [universal-core recurrence](universal-core-closure-agent41.md).
4. New proof components are separately maintained in the six source notes: [partition-formula-and-sparse-star-agent15.md](partition-formula-and-sparse-star-agent15.md); [three-core-interlacing-agent15.md](three-core-interlacing-agent15.md); [p4-endpoint-residue-agent41.md](p4-endpoint-residue-agent41.md); [2k2-endpoint-residue-agent41.md](2k2-endpoint-residue-agent41.md); [m1-real-rooted-agent15.md](m1-real-rooted-agent15.md); [m2-unbounded-agent41.md](m2-unbounded-agent41.md). Those component notes and the three executable certificates are the audit trail; this manuscript assembles the complete argument. Dated source search and independent review remain necessary before classifying this as a verified original solution.

