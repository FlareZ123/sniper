# Odd-dimensional hypercube bound, exact Hamming dimensions, and the even defect kernel

Agent 35, 2026-11-30. Candidate mathematical results, independent review and comprehensive novelty pending. Companion to [Q9](exact-q9-agent35.md); these use the same definition of edge-open packing (equivalently induced star-forest edges). No verified-count increment.

## Theorems

1. For every odd n>=3, writing N=2^(n-1),
   
       rho_e^o(Q_n) <= floor(n N/(n+1)).
   
   In particular for every n=2^k-1, k>=2, equality holds, giving the infinite family n=3,7,15,31,... . At equality in the unrounded bound every extremizer consists of full n-edge stars centered at one parity class of a binary 1-perfect code, and every such code gives an extremizer.
2. rho_e^o(Q_5)=12 and rho_e^o(Q_6)=24.
3. For even n>=4 and a set of centers S in one parity class, let Z be the vertices in the other class having an even number of S-neighbors. Either Z is empty or |Z|>=n and |Z| is even. For n>=6, if |Z|=n, Z is exactly the open neighborhood of one vertex. This is a general obstruction for near-perfect one-sided edge-open packings.

Lauri's 2026-online paper ([DOI](https://doi.org/10.1016/j.disc.2026.115427)) states the general non-power-of-two upper bound N-2. The odd-dimensional upper bound is exponentially stronger. The lower constructions below are compatible with the earlier syndrome and perfect-code constructions; the new ingredient is the upper argument. The full final section of that paper was not available, so novelty remains provisional.

## 1. Parity and minority-leaf inequality for odd n

As in the Q9 proof, split the cube into A,B of size N. For any S subset A put m=|S|, k(y)=|N(y) intersect S| on B, D=N-#{y:k(y)=1}, Z={y:k(y) is even}, z=|Z|. The cube adjacency matrix squared equals I over F_2 when n is odd, so for h(x)=|N(x) intersect Z|, x belongs to S iff h(x) is even. In particular m and z have the same parity. Put p=sum over y outside Z of (k(y)-1)/2, q=sum over x outside S of (h(x)-1)/2. Counting edges between S and Z in both directions gives

    (n-1)(m-z) = 2(p-q).

Since p <= (n-1)(D-z)/2, m<=D. Also N-m<=|N(Z)|. This holds for every S (not just one arising in a packing).

Orient the stars of any packing with independent centers and independent leaves. Put a<=b for its leaf counts in A and B, d=N-a-b>=0. Let S be centers in A. Then m<=D<=d+a and Z subset B minus the leaves. With W=N(L intersect A), w=|W|, we have w<=d+a and |N(Z)|<=|N(W)|+n(d+a-w). Moreover every vertex in W's neighborhood which is not an A-leaf has at least two neighbors in W, since it is at distance two from some A-leaf. Each of the a leaves has n such neighbors. Thus n w>=2|N(W)|+(n-2)a. Combining,

    2(n+1)d >= 2N+n(w-a)-4a.           (1)

Here 0<=a<=N/2, and puncturing the last coordinate identifies W with the closed radius-one neighborhood of an a-set in Q_(n-1).

## 2. Vertex expansion bound sufficient in all odd n>=9

Write n=2k+1, k>=4, c_k=binom(2k,k)/4^k. For every a-set in Q_(2k) with 1<=a<=4^k/2, Harper's theorem and elementary counting give

    w-a >= 2 c_(k+1) a.                (2)

Proof: By Harper minimize w using a simplicial initial segment. Let B_r=sum_{j=0}^r binom(2k,j), B_(-1)=0. Its form is all layers through r-1 and t elements of layer r, a=B_(r-1)+t, 1<=t<=binom(2k,r). Necessarily r<=k. Its closed neighborhood contains every layer through r and the upper shadow of the t layer-r elements. Double count containment pairs to bound that shadow below by t(2k-r)/(r+1). Consequently

    w-a >= binom(2k,r) + t((2k-r)/(r+1)-1).

For r<=k-1 the second term is nonnegative. The ratio binom(2k,r)/B_r decreases as r increases to k-1: the reciprocal is the sum of ratios binom(2k,r-j)/binom(2k,r), each increasing with r for fixed j, plus extra positive terms. Thus

    (w-a)/a >= binom(2k,k-1)/B_(k-1)
             = 2 c_k k/((k+1)(1-c_k))
             >= 2 c_k (2k+1)/(2k+2) = 2 c_(k+1).

The inequality uses c_k>=1/(2k+1), since the central binomial coefficient is the largest of the 2k+1 coefficients. For r=k, a<=4^k/2 gives t<=binom(2k,k)/2, so the displayed shadow bound is at least binom(2k,k)(1-1/(2k+2)). Divide by a<=4^k/2 to obtain exactly the same bound.

For k>=4, 2(2k+1)c_(k+1)>4: at k=4 the value is 18*252/1024>4; the recurrence c_(k+1)/c_k=(2k+1)/(2k+2) makes 2(2k+1)c_(k+1) strictly increasing (successive ratio (2k+3)^2/((2k+1)(2k+4))>1). Thus n(w-a)>4a whenever a>0. For n=7, the same strict inequality follows from the 32 simplicial initial-segment neighborhoods of Q_6 (minimum ratio (w-a)/a=20/32>4/7; see exact checker), so (1) gives d>=N/(n+1) for all odd n>=7, strictly if a>0. This proves Theorem 1's upper bound in those dimensions.

For n=3, d=0 forces all leaves in one parity: Q_2's closed boundary has size at least 2 for a=1,2. Then m<=D and u<=nm imply u<=3. At d=1 the same expansion precludes a>0. A full star attains 3.

For n=5, a hypothetical packing of at least 13 edges has d<=3. The Q_4 initial-segment boundaries for a=1,...,8 are 4,6,7,7,6,7,7,6, so a=0. With all leaves in B take all u unique-covered vertices, D=16-u<=3. Then m<=D and 5m>=u>=13 force m=3; the loss C=5m-u<=2. Two S-centers at distance two would have two common neighbors of multiplicity >=2, producing loss >=4. Thus no such pair exists; all 15 incidences are unique, contradicting m<=D=1. This proves the upper bound 12 (stronger than the general bound 13) and also Theorem 1 for n=5. The lower construction is in Section 6.

## 3. Equality classification and the infinite exact family

Suppose equality holds in the unrounded odd-dimensional bound. Necessarily a=0 by the strict expansion argument for n>=7, the small n=3 argument, and nonintegrality at n=5. Thus centers lie in A and all leaves in B. In the chain

    N-d <= u <= n m <= nD <= n d = N-d

every inequality is equality. Hence m=D=d, every S-neighbor is unique, k is 0 or 1, and all such unique neighbors are selected leaves. The parity-defect set Z is the uncovered set, with z=d. No S-Z edges exist, and the identity in Section 1 with p=0,m=z implies q=0. Thus S union Z is independent and every vertex outside it has exactly one neighbor in it: a binary 1-perfect code. This proves the asserted extremizer structure. Also n+1 divides N, so n=2^k-1.

Conversely, any 1-perfect binary code U in Q_n (e.g. the Hamming code for n=2^k-1) has parity halves S,Z; independence and unique coverage imply n|S|=N-|Z| and n|Z|=N-|S|. For n>1 these yield |S|=|Z|=N/(n+1). The full stars centered at S form an edge-open packing with nN/(n+1) edges. This gives the claimed equality and all extremizers.

## 4. Even-dimensional defect kernel, minimum weight and equality

For even n, puncturing one coordinate identifies the map between parity classes with the matrix B_d=I+adj(Q_d) over F_2, d=n-1 odd. The cube's two-step counts show B_d^2=0 and B_d 1=0. Therefore the even-coverage defect indicator 1+B_d 1_S belongs to ker(B_d).

Split the last of the d coordinates. Put H=B_(d-1), where d-1=n-2 is even, so H^2=I. The block matrix is

    B_d = [ H I ; I H ].

Its kernel vectors are precisely (u,Hu), with u arbitrary. All such vectors have even weight since H has odd column sum (n-1). We show every nonzero vector has weight at least n. If its weight is <=n, choose the smaller of u and Hu as u (the block swap is permitted since H^2=I), with t=wt(u) in [1,n/2]. The t closed radius-one balls in Q_(n-2) centered at supp(u) each have size n-1. Two distinct such balls intersect in at most two vertices. If a point lies in j balls, its contribution to the symmetric difference is 1_{j odd}>= j-2 binom(j,2), with equality exactly for j=0,1,2. Summing yields

    wt(u)+wt(Hu) >= n t-4 binom(t,2)
                 = n+(t-1)(n-2t) >= n.

For equality, t=1 or t=n/2, every pair of balls intersects in exactly two points, and no point lies in three balls. When n>=6, t=n/2>=3 is impossible: any three binary words with pairwise Hamming distances at most two have a common closed radius-one neighbor. Indeed translate one to zero, so the others have weights one or two. If both have weight one, zero works; if one has weight one and the other weight two, its singleton coordinate must lie in the other's support; if both have weight two their supports intersect. In the last two cases a common singleton works. Thus t=1, and (u,Hu) is a row of B_d (possibly after swapping halves). Translated back into Q_n's parity classes this is exactly the open neighborhood of one vertex. Rows attain weight n. The minimum weight and equality claims follow.

## 5. Exact upper bound in Q6

Suppose a packing has >=25 edges. N=32 and d<=7. Its minority leaf count a satisfies |N(L_A)|-a<=d. The simplicial initial-segment boundaries of Q_5 for a=2,...,16 have minimum 8 (checker), so a<=1. If a=1 reverse its one-edge component. Thus all leaves can be put in B. Take all u vertices with unique coverage by S subset A, D=32-u<=7, and Z the even-degree defect set. By Section 4 either Z empty or |Z|=6 and Z is the neighborhood of a vertex.

A useful geometry fact: if y has k>=2 S-neighbors y+e_i, then every distinct pair of their directions gives another vertex y+e_i+e_j of coverage >=2, and these binom(k,2) vertices are distinct from each other and y. Hence D>=1+binom(k,2). With D<=7, every odd nonunique degree is 3 (degree 5 would require at least 11 bad vertices).

**Case Z empty.** Every vertex in B has degree 1 or 3 into S, so 6|S|=32+2D and D is 2 mod 3. Since D<=7, D=2 or 5; D=2 contradicts the preceding geometry fact. For D=5, choose y of degree 3, with direction set K of size 3. The three pair corners y+e_i+e_j are also nonunique, giving four bad vertices in this 3-cube. The triple corner t=y+sum_{i in K}e_i is in the S parity. If t is in S, the four bad vertices are each incident with exactly three S-neighbors from that 3-cube. Any fifth bad vertex has a pair of S-neighbors; their other common neighbor cannot be among the four saturated vertices (that would require both centers from this cube, whose common neighbors both belong to it), so a sixth bad vertex results. If t is not in S, a pair corner y+e_i+e_j must acquire a third S-neighbor y+e_i+e_j+e_l with l outside K, giving two further bad vertices y+e_i+e_l and y+e_j+e_l by their common-neighbor property. Again at least six. Both contradict D=5.

**Case |Z|=6.** Translate the vertex whose neighborhood is Z to zero, so S consists of even-weight length-six words and Z consists of the six weight-one words. There is at most one odd nonunique vertex outside Z, of degree three. If present it must have weight three: its three pair counterpart bad vertices must all lie in Z, whereas a weight-five word has no distance-two weight-one word. Thus every weight-five word has unique coverage.

Represent selected weight-two words by the edges of a graph T on the six coordinates, and selected weight-four words by the edges of F given by their two-coordinate complements. Let v be 1 if the all-one word belongs to S, 0 otherwise. The weight-five word omitting coordinate i has coverage v+deg_F(i)=1. Hence F is empty when v=1, a perfect matching when v=0. For every triple K of coordinates the weight-three word supported on K has coverage

    t(K)+f(K^c),

where t(K) counts T-edges in K, f(K^c) counts F-edges in the complementary triple. This is one except possibly a single exceptional triple where it is three.

If F empty, T has no independent triple and at most one triangle (all other triples exactly one edge). The elementary Ramsey fact R(3,3)=6 forces a triangle: choose a vertex, among its five other vertices at least three are all neighbors or all nonneighbors, and inspect their pair relations to find a triangle or independent triple. Let K be the triangle. No outside vertex can be adjacent to any K-vertex because this would give a different triple with at least two edges. Thus T is anticomplete between K and its complement. Every triple with one K-vertex and two outside vertices must have one edge, forcing the other three vertices to form a second triangle, contradiction.

If F is a perfect matching, any triple containing a full matching pair has a complement also containing a full pair, so f(K^c)=1. Every T-edge lies in at least two such triples (for an F-edge take arbitrary third coordinate; for a cross-pair edge take the mate of either endpoint). At most one triple is exceptional, so some such triple has t(K)=0, impossible if it contains that T-edge. Therefore T empty. A transversal triple meeting all three matching pairs once now has coverage zero, impossible. This excludes |Z|=6.

All cases D<=7 impossible, proving rho_e^o(Q_6)<=24.

## 6. Lower constructions and reproducible corroboration

For Q5 puncture the last coordinate and select the zero-syndrome 4-bit centers for columns 1,2,3,0 in F_2^2. The five neighbor directions have syndromes 0,1,2,3,0, so 3 of 4 syndrome classes are uniquely covered; each has four vertices, giving 12 edges. For Q6 select zero-syndrome 5-bit centers for columns 1,2,3,4,5 in F_2^3, giving six distinct syndromes including the implicit zero for the punctured coordinate. Each has four vertices, giving 24 edges. These agree with the general syndrome lower bounds.

[Checker](../sims/odd_even_check.py) independently enumerates all 2^16 kernel vectors of B_5, finding minimum positive weight 6 and exactly the 32 rows of weight 6; checks all 2^16 solutions in each affine fiber B_5 s = 1+z for z=0 and z=one row (translations cover every row), and obtains at most 24 unique-covered vertices in both cases; enumerates all Q5 one-sided center sets, maximum 12; checks Harper initial-segment boundary values and lower constructions. This is exact supporting arithmetic, not a reliance on a heuristic optimizer.

## 7. Additional reusable inequalities

For odd n>=5 let A_c=A(n-1,3) be the ordinary binary code bound. The Q9 Caro–Wei argument generalizes verbatim, giving u<=(n-4)m+4A_c. Since m<=D and u=N-D,

    D >= max(N/(n+1),(N-4A_c)/(n-3)).

For mixed leaves, the second bound holds with D replaced by d+a; combine with (1) and Harper to obtain stronger computable upper bounds beyond the universal estimate. For example n=11, A_c=72: for a=0, d>=92; a=1 can be eliminated by reorientation, and the Harper initial-segment inequalities for a>=2 give d>=92. This last finite numerical bound is corroborative, not the exact determination; Q11 remains open. See future work for stronger code and component constraints.
