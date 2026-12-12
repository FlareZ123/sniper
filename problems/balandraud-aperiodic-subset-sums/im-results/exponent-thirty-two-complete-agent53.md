# BGGH for all finite abelian groups of exponent dividing 32

Agent 53, 2026-12-12. **Complete author-level exponent-dividing-32 restriction of BGGH Conjecture 1.6.** The proof below extends the [exponent-16 theorem](exponent-sixteen-complete-agent53.md) (blob 1d17a41128630c4ffb81418c50d0825c6c5e5b79), using its relative paired zero-count theorem and capacity-sensitive extraction, A11 universal quotient saturation, corrected A87 general even involution rigidity, and the A21 order<=64 census. No unrestricted original-solution count change; independent review and external priority HOLD.

## 1. Minimum-counterexample setup and cutoff

Suppose an aperiodic subset S of nonzero elements in a finite abelian group of exponent dividing 32 violates |Sigma(S)|>=F(m)=floor((m+1)^2/4)+1, m=|S|. Choose a minimum m, then minimum |G|, G=<S>. The cited exponent-16 theorem and A21 small-order census reduce to exponent exactly 32 and M=|G|>=128. Write r_j (j=0,...,4) for the number of cyclic factors of order >=2^(j+1). Thus r_0>=...>=r_4>=1, M=2^sum r_j, h=|K|=2^r_0 for K=G[2], and r_0>=2.

The A11 constraints are F(m)>M-M/h, F(m-1)<M, S avoids K, and each proper nontrivial subgroup of index q=2^j has intersection size <=C_j, with

    C_j=isqrt(4 min(M/q-1, floor((F(m)-1)/q))-1)-1

and cap -1 if the minimum is less than 1. Each quotient projection is full; each K-coset has at most one missing point. We use the corrected A87 [involution rigidity](even-involution-rigidity-agent87.md) (blob bcae128359f9c9fbfd23e29360f7336db4c55c97), valid M>=100 and based on saturation, not the withdrawn odd-order triangular clause: E={0} union ((S-S) intersect K) is a subgroup of rank at most two, every K-bin of S lies in one E-coset, e=|E|<=4, and with D=M-min(F(m),M)+1,

    m<=e(M/h-1), v_t^2+4D<=2m-3 for each nonzero t in E,
    e=4 implies 12D<=2m+1.

Here v_t counts unpaired labels. We also use the new arbitrary-2-group relative bound from the exponent-16 manuscript, section 5:

    p_t=(m-v_t)/2 <= (D0(G/<t>)+rank(G/<t>))/2,

where D0(H)=sum (cyclic factor orders-1). This theorem follows from the relative prohibition of odd paired coefficients at a missing quotient fiber, a group-algebra Boolean zero-count lower bound, and injection into the involutions of G/<t>.

Let mu be the uniform random subset-sum distribution. Missing-point Fourier inversion requires sum_{chi!=1}|mu_hat(chi)|>=1. The factor for each label is |(1+chi(s))/2|. Order-two nontrivial coefficients vanish. For chi of order q>=4, its kernel has k labels with qF(k)<F(m); hence q(k+1)^2<(m+1)^2. For q=32 at least floor(4m/5) labels are outside its kernel. Each factor there is <=rho=9952/10000, by cos(pi/32)<rho. For q<=16, more than m/2 labels lie outside its kernel and each nonzero phase magnitude is <=rho^2 (indeed cos(pi/16)<rho^4). Since M<2F(m), the sum of nontrivial magnitudes is strictly bounded by

    (m+2)^2/2 * rho^floor(4m/5).

This is <1 for all m>=4500. The exact integer base checks m=4500,...,4504 and step inequality 4507^2*9952^4<4502^2*10000^4 appear in cutoff32(); the ratio decreases on advancing by 5. The rational cosine comparisons use only the half-angle identity and integer squaring. Thus m<=4499, M<2F(4500).

## 2. New general short projected-difference extraction lemma

Let Q=G/K and suppose S is collision-free (E=0), so its projection A is a set. For an integer j>=1 let P=Q[2^j], L=|Q|/|P|, and write m=Ln+s. There are at least

    W=(L-s)n(n-1)/2+s n(n+1)/2

unordered pairs of A in the same P-coset, by discrete convexity. For i=1,...,j let N_i be the number of elements of P of exact order 2^i. Define

    U=N_1 + sum_{i=2}^j (2^i-1) N_i.

**Lemma.** If W>U, some subcollection of S of size at most 2^(j+1) has two subset sums differing by a nonzero involution.

Proof. Partition unordered pairs of A by their difference up to sign. A direction x of order q=2 yields a matching. Two edges in this direction suffice: orient both, and their lifted differences d1,d2 project to x. If different their difference is a nonzero element of K. If equal, d1+d2=2d1 is nonzero in K because x has order two in G/K. For general direction x of order q>=4, its edges form a subgraph of disjoint even cycles of length q (cosets of <x>). The edges admit a partition into two matchings by alternate edges of each cycle, also for subgraphs. Thus more than 2(q-1) edges give a matching of at least q edges, hence q disjoint pairs. Orient them consistently with x. If two lifted differences differ, their difference is a nonzero involution, supplied by four labels. If all are equal to d, then qd is a nonzero involution: d has order exactly 2q, since otherwise (q/2)d belongs to K and (q/2)x would be zero. The q disjoint pairs supply two subset sums whose difference is qd. In all cases at most 2q<=2^(j+1) labels suffice. Without such extraction, each of N_1 order-two directions contributes <=1 edge, and each of N_i/2 order-2^i directions up to sign contributes <=2(2^i-1) edges, at most U in total, contradicting W>U. QED.

This is a new bounded-cost strengthening of the four-label involution matching argument, valid for arbitrary finite abelian 2-groups. In invariant-factor coordinates, |P|=2^sum_{u=1}^j r_u and N_i=2^sum_{u=1}^i r_u - 2^sum_{u=1}^{i-1}r_u.

The extracted two-point affine coset is handled by the capacity-sensitive extraction inequality from the exponent-16 manuscript, section 3: if B of at most l labels supplies an affine elementary subgroup coset of rank r0, let P' lift the period of the residual projection mod that subgroup, N=|P'|, q=M/N, a0=|S intersect P'|. Unless full support, P' is proper. Let k_n=2^max(r0, log2(N)-log2(M/h), least number of largest cyclic factors whose product is >=N). Then

    L'=min(N,e N/k_n), a0<=min(C_log2(q),e(N/k_n-1)),
    c0=max(0,m-l-a0), z=max(c0+1,Q(c0,L')),
    B0=max(F(a0),N-N/k_n),

where Q(c,L)=1+(L-s)(F(n)-1)+s(F(n+1)-1), c=Ln+s. Contradiction if z>=q or Nz+(q-z)B0>=min(F(m),M). The proof is disjoint residual layering and Kneser, origin-bin credit and missing-point injectivity, and the fact that the extracted affine coset creates z full P'-cosets. This exact test is extraction().

## 3. Complete scalar reduction

Enumerate the rank partitions with sum <=floor(log2(2F(4500))) and every integer m satisfying the A11 constraints. There are 4832 base rows. Enumerate f_j=dim(E intersect 2^jG), f_0<=2, f_5=0, satisfying 0<=f_j-f_(j+1)<=r_j-r_(j+1) with r_5=0. For a paired profile let vmax be the largest integer of parity m with vmax^2<=2m-3-4D, p=(m-vmax)/2. At greatest height j in E, D0(G/<t>)=sum 2^i r_i - 2^j, rank(G/<t>)=r_0-[j=0]. Apply the relative zero-count inequality. This leaves 4490 profiles.

For collision-free profiles, apply the new short projected-difference lemma in increasing j and the exact extraction inequality. Exactly 3895 are closed with j=1, and 555 with j=2. Thus **every collision-free profile is closed**, using only extraction from <=8 labels. No invocation of the optional valid antisymmetric or plain F-bound fallback in the executable is needed here.

For paired profiles use the outside-E involution matching/occupancy DP from the exponent-16 manuscript, section 6. The dimension f_1 of delta^-1(E) inside Q[2] controls forbidden outside directions, and the total singleton defect is <=(e-1)vmax. With disjoint bitmask union, the DP bounds occupancy without two disjoint label pairs over the same outside-E projected involution difference. If exceeded, the four labels yield a direction outside E, and greedily choose disjoint pairs along an E basis provided p>4+2(f_0-1). Apply extraction with l=4+2f_0,r0=f_0+1. The test excludes 15 paired profiles. DP only applied at r_1<=3 (safe to omit a test elsewhere).

The 25 residual profiles all have M<=512. The source [HigherPower53.py](../sims/HigherPower53.py) (blob 2ce5e8e0ca5f2010accb92f5f50e6c5d74804e71) prints the entire list and derives each exact C++ argument list. It imports the elementary helper functions F, cap, layers, noextra_dp from the pinned exponent-16 script, blob 7649f94457fb88524ff894fdd942fe1deee5e96c. No floats are used. The lower-order and lower-exponent cases are handled by the cited results, not the scalar loop.

## 4. New socle-fixed automorphism normalization of the signed census

For every residual profile choose coordinate E by the filtration-preserving socle normalization of the exponent-16 proof; take t at greatest height. Fix a missing x. Negate the labels in a representation of x+t, which exists by saturation. Then t is missing, all t-pairs sign jointly, and one obtains a signed multiset of p_t paired blocks {s,s+t} and m-2p_t singletons. The bound on p_t gives the finite range. All necessary tests from the exponent-16 signed census apply verbatim: subgroup occupancy caps, opposite-bin and sign-orbit capacities, local feasibility of original signs in each opposite-bin orbit, exact bitset subset-sum update, hereditary aperiodicity and Kneser complement cap, and remaining candidate-bin capacities. The min(F(m),M)-F(m-k) upper bound is applied even at k=m; the lower F(k) bound only when k<m.

We make a new exact symmetry reduction, important for order 512. Let G=product C_(n_i), coordinate generators g_i and socles k_i=(n_i/2)g_i. Enumerate all choices y_i with (n_i/2)y_i=k_i. Every choice defines an endomorphism because n_i y_i=0. It is injective since its restriction to K is the identity, and any nonzero kernel of a finite 2-group contains an involution. Hence these choices are precisely the automorphisms fixing K pointwise, a finite group A0. They preserve E,t and all necessary tests. Precompute their action on canonical t-pair blocks.

Sort paired block indices by decreasing element order and then increasing mixed-radix index. Consider a lexicographically least sorted paired-block multiset among A0-images of a putative full signed candidate (with the accompanying singleton multiset transformed as well). At each DFS node let H be the pointwise stabilizer of all previously selected paired blocks, as unordered two-element blocks. The next paired index i must be least in its H-orbit; otherwise an automorphism in H fixes the prefix and gives a lexicographically smaller sorted list. Therefore we discard i if any H-action sends it to a smaller index, and recurse with the stabilizer of i inside H. This does not require the singleton stage to be canonical. The initial A0 and all stabilizers are explicitly enumerated, not sampled. Every paired orbit has a retained representative. This proves exhaustiveness of the symmetry-pruned census.

The exact [Exponent32Sym53.cpp](../sims/Exponent32Sym53.cpp), blob 70470653b670c8f825284bf49332c0b2b45c34e0, expands the exponent-16 bitsets to order 512 and adds the symmetry reduction. It checks all possible signed pair and singleton choices surviving necessary tests. The 25 replay results, in order (m,pmin,pmax,dims,E-generator indices,t; paired nodes,singleton nodes), are:

    21 9 10 32,4 16 16                    3705       0
    21 9 10 32,4 64 64                    5059      80
    22 8 10 32,4 16 16                    5875      72
    22 8 11 32,4 64 64                    9996    3485
    22 8 10 32,4 16,64 16                 8332     504
    31 12 12 32,8 16 16                  29299       0
    31 12 15 32,8 128 128               131138     942
    31 12 12 32,8 16,128 16              40741       0
    44 19 20 32,16 256 256             1830210       0
    45 18 20 32,16 256 256             2255027       0
    21 9 10 32,2,2 16 16                  2719       0
    22 8 10 32,2,2 16 16                  4759       0
    22 8 10 32,2,2 16,32 16               8541     123
    22 8 11 32,2,2 32,64 32              13365     118
    31 12 15 32,4,2 64 64               105433       0
    31 12 15 32,4,2 64,128 64           225231    7580
    44 19 19 32,8,2 128 128             556265       0
    44 19 19 32,8,2 128,256 128        1082147       0
    45 18 19 32,8,2 128 128             964757       0
    45 18 19 32,8,2 128,256 128        1839736       0
    44 19 19 32,4,4 64,256 64         1397732       0
    45 18 19 32,4,4 64,256 64         2321052       0
    31 12 15 32,2,2,2 32,64 32         250022       0
    44 19 19 32,4,2,2 64,128 64        988584       0
    45 18 19 32,4,2,2 64,128 64       1692060       0

Total 15,771,785 paired nodes and 12,904 singleton nodes. Every run completed with leaves=0 and found=0. Thus no minimum counterexample remains, proving the restriction.

## 5. Reproduction and status

From the problem directory run

    python3 sims/HigherPower53.py

Python standard library, g++ C++17. The script runs the exact rational cutoff checks, all scalar/profile/extraction/DP tests, compiles the signed census, derives and runs all 25 argument lines, and asserts no candidates. All 25 searches were completed locally on 2026-12-12 with g++ -O3 -march=native; independent integrated non-native replay is also provided by the script. No heuristic rejection, random search, floating-point optimization, or end-to-end Lean claim. The proof uses the corrected A87 general rigidity theorem, unlike the independent direct scalar rigidity certificate in our exponent-16 proof. All author-level dependency review obligations propagate. No assertion of the unrestricted original conjecture or a counted new original solution. External novelty review pending.

The bounded-cost projected direction lemma and exact socle-fixed automorphism census are independent reusable advances beyond exponent 32. The generic scalar loop can be invoked with a larger exponent parameter and separately proved cutoff, but no larger exponent result is implied by merely running it.
