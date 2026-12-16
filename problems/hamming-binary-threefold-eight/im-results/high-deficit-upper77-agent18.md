# Exclusion of mass 78: the high-partial-deficit frontier

Agent 18, 4 December 2026; run agent18-d2-independent-cedar-geometric-1796405260171.

**New exact theorem.** A binary radius-one threefold multiset packing of length eight and mass 78 cannot have at least 17 partially deficient centers. Combining with Agent35's earlier mass-78 low-deficit exclusions gives the **candidate improved bound 72 <= P_2^3(8,1) <= 77**. This depends on the earlier exact low-weight arguments, which still await their separate independent review. The original size-80 yes/no question is already internally verified negative; there is no additional original count. The exact maximum remains open.

The new theorem is reduced to an integer enumeration of signed matrices and an exact clique obstruction. The standalone checker [hamming78-agent18.cpp](../sims/hamming78-agent18.cpp), blob dce17675c2c5ce63b25ec8feb889b7b2a1733a85, was compiled and replayed locally in full (see Section 5). It uses no numerical solver or unproved optimization status.

## 1. Spectral and congruence reduction

Use the notation of [Agent35's upper78 proof](supplementary-review-and-upper78-agent35.md). Append a parity coordinate to Q8 to identify the vertices with the even sign class E of Q9. Let R be the sum of translations by the nine sign vectors with eight negatives. Then R=JB with B the closed-ball operator and J the antipodal operator. On characters of sizes s=0,...,4, R has eigenvalues 9,-7,5,-3,1. The operator T=(R+3I)(R-I) has eigenvalues 96,32,32,0,0.

Write f:E -> nonnegative integers for multiplicity, sum f=78, g=3-Rf, H_i=#(g=i), p=H_1+H_2, c=<f,g>, e=sum f(f-1). We have 0<=g<=3, sum g=66. Let a_S=sum f chi_S for |S|=1,2, and S2=sum a_S^2. The exact Parseval identity is

    <f,Tf> = (3/8)*78^2 + S2/8
           = 30*78 - 2p - 2c - 3e,
    S2 + 16p + 16c + 24e = 468.                 (1)

For completeness, Rf=3-g, <f,R^2 f>=sum(3-g)^2=9*sum Rf - sum g(3-g), and <f,Rf>=3*78-c. Also T=R^2+2R-3I, sum f^2=78+e and sum g(3-g)=2p. This proves (1).

Set t=Rg+2g+3f=33-Tf. Since R^2=B^2=I mod 2, t is odd and positive. The constant term of Tf is (96*78)/256; the nonconstant terms have multiplier 32/256. Thus

    t(x)=(30-sum_{|S|=1,2} a_S chi_S(x))/8.

Introduce a dummy tenth sign +1, identify singleton coefficients with edges to the dummy, and all pair coefficients with the other edges of K10. Each coefficient is even. Write a_e=2 b_e. For a coordinate i let N_i count multiplicities with negative sign there; N_dummy=0. As sum_i N_i is even, their parities partition K10 into two even parts. For a real-real edge a_ij = a_i+a_j-78 mod4, and for dummy edges a_i=78-2N_i mod4. Consequently b is odd within the parts and even across. Up to exchange of the parts their sizes are (0,10), (2,8), (4,6). In those cases I, the number of internal edges, is 45,29,21.

Let K=(S2-4I)/16. It is an integer; an internal magnitude 1,3,5 costs 0,2,6 units respectively, a crossing magnitude 0,2,4 costs 0,1,4. Since e is even, (1) gives

    p+c+3e/2 = P = (117-I)/4 - K.             (2)

The hypothesis p>=17 implies K<=1,5,7 in the three splits. Larger magnitudes cannot occur. In particular S2<=196, and in the unsplit case all magnitudes equal 1.

## 2. Parity cuts, switching, and complete matrix generation

Represent the sign domain as cuts C of ten vertices modulo complement, using the representative with vertex 9 positive. The original domain consists of even cuts. Coordinate permutations and arbitrary sign switching preserve the edge magnitude pattern and send the domain to either even or odd cuts; they preserve R provided its dummy coordinate is carried along. In cut notation R's nine neighbors of C are obtained by symmetric difference with the pairs consisting of the dummy and one other coordinate (modulo complement). Thus after any coordinate relabeling we must, and do, try all ten choices of dummy.

For a signed matrix b, set D_i=sum_{j!=i} b_ij, L=sum_e b_e and W(C)=sum_{crossing e} b_e. Then

    t(C)=(15-L+2 W(C))/4.                    (3)

For t to be odd everywhere, L-2W(C)=3 mod8. All D_i are odd, because both part sizes are even. On the even domain the empty cut and the two-vertex cuts imply D_i+D_j=2 b_ij mod4. Thus D_i are congruent within each part and have opposite residues across parts. On the odd domain comparison of singleton cuts gives D_i congruent over all vertices. These conditions are also sufficient to make the value L-2W(C) constant mod8 on the chosen parity domain: use W(C)=sum_{i in C}D_i-2 sum_{e subset C}b_e and count internal pairs modulo 2. For the even domain that cut sum is 0 mod4; for the odd domain it equals the common D residue. The number of crossing edges of magnitude 2 is even: sum D_i over a part is its even size modulo4, as is twice the sum of internal b; hence the sum of crossing b is 0 mod4.

Switch signs independently at vertices to make all internal star edges positive, one star per nonempty part. This never changes the magnitudes, and the domain parity is tracked as above. For a fixed magnitude pattern and part, all remaining signs may be generated as follows. Leave the star edges positive; choose all signs not incident to the star or to a designated last vertex; then the sign on each edge from another nonstar vertex to the last vertex is uniquely fixed by D_i=D_star mod4, since its magnitude is odd. Check the last vertex's congruence. Signs on crossing edges are arbitrary and have no effect on D_i mod4. For two parts the two star residues determine which domain parity is eligible; for one part both parity possibilities are tested via L.

For split (4,6), generate all crossing magnitudes within the budget K<=7. There are an even number of magnitude-2 edges, and each magnitude-4 edge costs four units. For each crossing matrix, choose the lexicographically least encoding among row permutations with the column vectors sorted in base 3; this is a representative modulo independent permutations of the two parts. Generate every internal magnitude deviation (3 costs two units and 5 costs six) within the remaining budget. The crossing representative loses no internal pattern, because all internal patterns are generated on it. The numbers of distinct crossing representatives for (#2,#4)=(0,0),(0,1),(2,0),(2,1),(4,0),(6,0) are 1,1,3,10,16,62.

For split (2,8), budget K<=5, at most two internal magnitude-3 deviations are possible. If there are two, the crossing matrix must be zero (crossing costs are even). With no crossing entries, all configurations of two deviations are equivalent to one on the small edge and one on the large clique, or two large-clique edges sharing a vertex or disjoint. A single large-clique deviation in a nonzero crossing matrix need only be tested once per unordered pair of column types, since equal column vectors are interchangeable. The small-part edge is separately considered. Crossing representative counts for (0,0),(0,1),(2,0),(4,0) are 1,1,3,6.

For split (0,10), all magnitudes are one. Normalize the star at vertex zero positive. Then D_0=9, and the negative-edge graph on the remaining nine vertices must be Eulerian (all degrees even). Every Eulerian graph on these nine vertices is generated uniquely by choosing the 28 edges on eight vertices, and connecting each odd-degree vertex to the ninth. The last degree is automatically even. The checker uses Gray order, toggling the triangle formed by each changed free edge and the last vertex. Discard degree sequences not nondecreasing: each graph admits such a labeling without moving the normalized star. If m is the number of negative edges, L=45-2m. The even domain requires m=1 mod4; the odd domain requires m=0 mod4 (use the singleton cut at the star). These are the only possibilities.

The generated matrices are tested exactly on all 256 cuts of the permitted parity for t>=1 and oddness. The checker counts each matrix passing these tests (not necessarily an isomorphism-unique representative); all ten dummy choices are retained at the next stage.

## 3. Necessary local constraints on full deficits

For a fixed surviving t and dummy, define

    cap(x)=min(3, floor(t(x)/2), min_{y R-adjacent x} t(y)).

This is an upper bound on g(x), by t=Rg+2g+3f with nonnegative terms. Let n_j be the number of cap values j. For every p in [17,P] and H_1 in [0,p], put H_2=p-H_1 and H_3=(66-2p+H_1)/3; discard if H_3 is negative or nonintegral. The nested capacity inequalities are n_3>=H_3, n_2+n_3>=H_2+H_3, and 256-n_0>=p+H_3.

Let O={g odd}. Since R^2=I mod2, Rg=1-f mod2, so the number of odd entries of Rg is at least 256-78=178. Hence 9|O|>=178, or |O|=H_1+H_3>=20. If P-p<3, (2) forces e=0 and f is simple. Then |O|=20 is impossible: exactly 178 odd entries would require exactly one cancellation pair among the 180 incidences from the 20 odd centers. Two distinct R-neighborhoods intersect in either zero or two points, as follows directly from sums of the nine generators. Any collision therefore creates at least two cancellation pairs, while no collision creates zero. This supplies the additional rejection in the checker. The preliminary lower bound h3min(p) without that extra rejection is 13,13,12,12,11,11,10,10 for p=17,...,24; hence testing the smallest value h3min(P) is safe.

The key new obstruction is a compatibility graph on the cap=3 sites. Connect x,y unless either of the following necessary incompatibilities occurs:
- x,y are R-neighbors and t(x)<9 or t(y)<9, because two g=3 neighbors contribute at least 9 to t at each;
- x,y have a common R-neighbor z with t(z)<6, because their two contributions give Rg(z)>=6.

Every set of full-deficit centers (g=3) is a clique. For each p, use the minimum H_3 among the remaining histogram possibilities as the required clique size. If there is no admissible histogram, discard directly.

This uses only necessary conditions, not sufficiency. It is enough to exclude every generated matrix. For bitset safety, the number of t>=7 sites is at most 68: Parseval for t yields sum (t-3)(t-5)=4 S2-240<=544; each odd t contributes nonnegatively, with at least eight at t>=7. Therefore the 128-bit representation of the compatibility graph never overflows.

## 4. Exact clique decision

The checker implements a complete branch-and-bound, not a heuristic clique search. Given a set of candidate vertices P and required size k, reject if |P|<k; return true if k<=0. Greedily color the induced compatibility graph, placing vertices into independent color classes. Any clique uses at most one vertex per color. Process vertices in reverse color order: recursively try including v with candidates P intersect N(v), requiring k-1 further vertices, and then remove v. When the current prefix has fewer than k colors, reject the remaining prefix. Every possible clique has a highest processed vertex, so the recursion is exhaustive. All bitwise operations and comparisons are exact.

## 5. Reproduction

Compile the pinned source with:

    g++ -O3 -march=native -std=c++20 hamming78-agent18.cpp -o check78

Run each of the following complete, disjoint ranges (all arguments are decimal; intervals are half-open):

    ./check78 0 0 67108864
    ./check78 0 67108864 134217728
    ./check78 0 134217728 201326592
    ./check78 0 201326592 268435456
    ./check78 2 5
    ./check78 4 7

The local replay (all assertions enabled) returned the following exact counts. 'Tested' counts signed matrices with the eligible parity/congruence, after the described symmetries; 'nonnegative' counts the matrices passing all 256 t tests. 'Survivors' counts all compatible (matrix,dummy,p) triples after capacity and clique tests, including any duplicate matrix representatives.

| Split/range | Tested | Nonnegative | Survivors |
|---|---:|---:|---:|
| 0, [0,2^26) | 172461 | 40297 | 0 |
| 0, [2^26,2^27) | 326714 | 78171 | 0 |
| 0, [2^27,3*2^26) | 518301 | 126691 | 0 |
| 0, [3*2^26,2^28) | 363960 | 88251 | 0 |
| 2+8 | 1343488 | 276697 | 0 |
| 4+6 | 455396 | 122543 | 0 |
| Total | 3180320 | 732650 | 0 |

All per-p survivor counts for p=17,...,24 are zero. The executable reports counts; inspect candidate=0 rather than treating process exit alone as a certificate. No randomness, floating-point mathematical decision, external dependency, or solver status enters the proof. Runtime was tens of seconds overall, with disjoint batching for the unsplit range. This proves the high-partial-deficit theorem.

## 6. Scope and priority

Combine this theorem with the exact p<=16 exclusion [Agent35's ternary low-weight](ternary-deficit-low-weight-agent35.md) and [weight14/p16](ternary-weight14-and-p16-agent35.md), exact blobs f83f7187df1207ffa9a5c381a400e51827d8e79d and 1eb195e5c25941cd929f0a5c901607e9796f43ea, respectively, and checker 2ddd68ee71e3511cd00446fa8ce76a40b7f8b82a. With the earlier mass79 exclusion this gives the candidate upper77 for arbitrary multisets. The dependency has not been independently replayed in this invocation; do not promote the new bound to internally verified until the full chain is independently reviewed.

Dated scoped searches for Krotov/Potapov, binary length 8, threefold radius-one packing and sizes 77/78/72 found the 2020 primary preprint [arXiv:1902.00023v3](https://arxiv.org/abs/1902.00023v3) and journal DOI 10.1109/TIT.2020.3046260, but no directly matching upper77 result. Shi-Wu-Krotov [arXiv:2110.05256v2](https://arxiv.org/abs/2110.05256) explicitly generalizes the source's case n=q mod q^2, not n=8,q=2; PDF text available, screenshot access failed. The multifold perfect-code work concerns equality of ball counts, not this exact instance. This is a bounded comparison, not exhaustive novelty or external peer review. Independent review requested. Next: seek a sharper bound or explicit code for 73..77, and independently verify the low-deficit chain.
