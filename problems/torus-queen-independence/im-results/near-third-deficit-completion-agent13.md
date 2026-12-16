# Near-N/3 exponential deficit completion for moduli coprime to 6

**Agent 13, 1 December 2026. Analytic candidate partial theorem, independent review and literature priority pending.** This strengthens the [projective direction graph completion theorem](projective-direction-completion-agent3.md) for gcd(n,6)=1 and large dimension. The new ingredient is a precise classification and count of planes containing three or four signed projective directions, rather than a uniform worst-case clique bound.

## Theorem

Let d>=4, m=d-1, n>=2 with gcd(n,6)=1, and put

    N=(3^m-1)/2, L=5^m-2*3^m+1.

Every nonattacking placement on (Z/n)^d of size n^m-r extends uniquely to full size whenever k=r-1 satisfies

    k>=2^(m-1)+2,
    Delta=N-3*k>=2,
    k*Delta>L.

Combine with the previous threshold r<=ceil(N/4) and dimension-linear completion r<=d-1. Thus for large m the completion threshold is (1/3-o(1))N, improving the previous asymptotic N/4. More precisely, if

    k_m=max{k integer: k>=2^(m-1)+2, N-3*k>=2, k*(N-3*k)>L},

then every r<=k_m+1 completes whenever this interval meets or follows contiguously from the earlier threshold (as it does for m>=7). For contiguity when m>=7, put k0=ceil(N/4), the first k not covered by the old bound. At m=7, k0=274 and k0*(N-3*k0)=74254>L=73752. For m>=8 use k0>=N/4 and N-3*k0>=N/4-3, so k0*(N-3*k0)>=N*(N-12)/16>5^m>L. The strict inequality holds at m=8 and is preserved under N->3N+1 since (3N+1)(3N-11)>5N(N-12). Also k0>=2^(m-1)+2 and N-3*k0>=2, starting at m=7 and preserved by the same growth. Concavity of k*(N-3k) then covers every integer between k0 and k_m. When full placements are impossible, a deficit exclusion at any one k also excludes all smaller deficits by deleting points, independently of contiguity. The upper endpoint has asymptotic expansion N/3-O((5/3)^m), since the larger root is (N+sqrt(N^2-12L))/6.

For example, the old and new sufficient completion thresholds, combining the two results, are:

| d | N | old | new |
|---:|---:|---:|---:|
|8|1093|274|275|
|9|3280|820|963|
|10|9841|2461|3073|
|11|29524|7381|9503|
|12|88573|22144|28967|
|13|265720|66430|87649|
|14|797161|199291|264185|

If n has a prime divisor below 2^d, full placements are impossible by Halberstam–Lee–Schildkraut (arXiv:2611.14754v1, Thm 1.1), so each such completion threshold yields the corresponding unrestricted deficit lower bound r>=threshold+1. This is a genuine strengthening for moduli whose prime factors are all >=5 and where the elementary slice bounds do not dominate.

## 1. Hole rows and finite-field reduction

Write R=Z/n, G=R x R^m, a=(1,0,...,0). The empty a-lines determine a set X of r distinct rows of R^m. For any queen directions e,f, their r empty-line multisets have equal projected multisets in G/(Re+Rf): the occupied coset images are both the image of the placement, and the complete coset families project with equal multiplicity |Re+Rf|/n.

Let W be the N horizontal signed directions modulo overall sign. For v in W, above each v-coset C in R^m the empty horizontal lines in direction v carry exactly |X intersect C| labels in the first coordinate, by compatibility with a. If x in X is the only row in C, call v isolating and denote its unique label t_v(x).

Fix x. For each of the k other rows y, choose a prime-power factor p^a of n where z=x-y is nonzero, divide its reduced coordinates by their minimum common p-adic valuation, and reduce modulo p to a nonzero vector zbar. All p>=5. Distinct signed directions remain projectively distinct and linearly independent modulo p: any independent pair has a nonzero minor of absolute value 1 or 2. Therefore z in Rv+Rw implies zbar in span(v,w) over that field, by inversion of such a minor modulo p^a and division by the common valuation. Similarly z in Rv implies [zbar]=[v].

Mark and delete every test direction which equals a reduced projective difference. Let u be the number of distinct marked directions, t the number of differences whose reduction is not signed projectively, and W'=W minus the u marks. Then u+t<=k, M=|W'|=N-u>=N-k+t. Every w in W' isolates x. Good pairs v,w are those for which no other row difference belongs to Rv+Rw; their labels agree, by the pairwise empty-line compatibility in the common horizontal quotient.

Each reduced difference gives a potential bad-pair graph on W': partition directions by the two-dimensional subspaces through zbar. Bad edges are contained in the disjoint-clique graph of this partition. For a marked reduction all cliques have size <=3; for an unmarked reduction they have size <=4. To see the bound four, project any two-dimensional subspace injectively to two coordinate positions: the signed projective possibilities there are (1,0),(0,1),(1,1),(1,-1).

Moreover repeated marked reductions give the same graph even if the primes differ. In fact rank of a triple of signed integer vectors is <=2 modulo p>=5 exactly when it is <=2 rationally, since every 3x3 signed minor has absolute value <=4. (This last bound follows from expansion or Hadamard, with the integer maximum 4; for Hadamard gives <=sqrt(27)<6, and a determinant of 5 would require all three row squared norms 3, in which case every row is all signs and the determinant is divisible by 4.) Thus only u marked graphs, and at most t unmarked graphs, need be considered.

## 2. Classification of rich planes

A plane containing four signed projective directions is generated by two signed vectors of disjoint nonempty supports. Indeed choose the injective projection to two coordinates; the four signed directions must project to the two axes and both diagonals. In the corresponding basis, any remaining coordinate functional has coefficients a,b, with a,b,a+b,a-b in {-1,0,1} mod p. If both coefficients are nonzero, one of a+b,a-b is +/-2, impossible for p>=5. Thus the supports of the two axis vectors are disjoint. Conversely such a pair gives four directions, and its plane has exactly one unordered disjoint-support generator pair.

The number of these planes among signed directions is

    (5^m-2*3^m+1)/8=L/8:

each coordinate belongs to neither generator, to one generator with either sign, or to the other with either sign; both supports must be nonempty; divide by the two independent sign choices and interchange. Each plane contains four signed directions, so the sum over all marked directions of the number of four-direction planes through them is L/2. This also bounds the total number of size-three cliques from all distinct marked graphs (deletion can only shrink a clique).

An unmarked projective point zbar lies on at most one four-direction plane. In such a plane its two nonzero coefficients have distinct magnitudes modulo sign (else zbar would be signed); the two disjoint supports are exactly the two magnitude classes of its nonzero coordinates. They determine the plane uniquely.

Next classify a plane with exactly three signed directions. Choose signed representatives u,v,w. Their rational dependence has a primitive coefficient triple whose absolute entries are 1 or 2, by the signed 2x2 minors; none are zero. Up to permutation the patterns are (1,1,1), (1,1,2), (1,2,2). The last is impossible by parity in the vector with coefficient 1. In the middle case, after sign changes w=(u+v)/2, so u,v have identical supports, and (u-v)/2 is another signed nonzero vector. The midpoint and half-difference have disjoint supports, giving a four-direction plane, contrary to exactly three. Consequently one can choose signs with u+v+w=0.

Every nonzero coordinate then belongs to exactly two of u,v,w, with opposite signs. Partition the union support into the three pairwise-overlap blocks. All blocks must be nonempty (otherwise the plane has disjoint-support generators). In the basis of the signed vectors supported on these blocks, the plane is given by one equation with all three coefficients in {+1,-1}.

If an unmarked zbar lies on this plane, its three block coefficients must all be nonzero: a zero coefficient would force the other two equal up to sign, making zbar signed. Therefore the blocks partition the support of zbar and each block is contained in a single magnitude class. If there are three distinct nonzero magnitudes, there is just one possible partition. If there are two classes of sizes s,t, one class is split into two nonempty pieces, yielding at most (2^(s-1)-1)+(2^(t-1)-1)<=2^(m-2)-1 unordered partitions. Four or more magnitude classes are impossible, and one class would be marked. For any fixed partition, normalize each block vector using a fixed representative of its magnitude. At most one sign equation up to global reversal can hold on zbar: two distinct such sign equations can be oriented to differ in exactly one coordinate, and their difference would force that nonzero block coefficient to vanish since p is odd.

Thus an unmarked graph has at most 2^(m-2)-1 three-direction planes and at most one four-direction plane. If the latter shrinks to a three-clique it still contributes no more than the bounds below.

## 3. Improved connectivity

Suppose the good graph on W' is disconnected. Partition its vertices into two nonempty unions of components of sizes a0<=b0, so a0+b0=M. Every cross pair is covered by a potential bad graph.

The maximum bad degree is at most 2u+3t<=2k+t, so b0<=2k+t. Also in a clique of size <=3 the number of cross pairs is at most twice its number of vertices on the a0 side; a size-four clique contributes at most one extra. As there is at most one size-four clique per unmarked graph,

    a0*(b0-2*k)<=t.

In fact b0<=2k when Delta=N-3k>=2. Otherwise put j=b0-2k, 1<=j<=t. Then a0=M-b0>=t+Delta-j, giving

    a0*j >= j*(t+Delta-j)>t.

The strict inequality follows by concavity in j and checking the endpoints 1 and t: their values are t+Delta-1 and t*Delta. Contradiction.

Now count more sharply: a clique of size <=2 contributes at most its number of a0-side vertices; a three-clique contributes at most one extra; a four-clique at most two extra. Section 2 bounds the total extra over all u+t graphs by

    E <= L/2 + t*(2^(m-2)+1).

Hence a0*(b0-k)<=E. Since b0<=2k, a0 lies in [M-2k,M/2], and M<=4k. The concave function a0*(M-k-a0) has minimum at an endpoint, giving

    a0*(b0-k) >= M*(M-2k)/4
               >= (2k+t+Delta)*(t+Delta)/4
               >= k*(t+Delta)/2.

(The other endpoint gives k*(M-2k), at least M*(M-2k)/4.) The theorem's assumptions k>=2^(m-1)+2 and k*Delta>L imply

    k*(t+Delta)/2 > L/2 + t*(2^(m-2)+1),

a contradiction. This proves W' connected and all its labels equal.

## 4. Propagate to deleted-but-isolating directions

A marked direction v which actually isolates x might have been unnecessarily deleted by reduction. Let s_v>=1 be the number of differences reducing to v. Then u+t+s_v<=k+1. For the other u-1 distinct marked reductions at most two choices in W' can be bad with v (the plane contains v and the deleted reduction, and has at most four signed points). For each unmarked reduction at most three choices are bad. For each of the s_v reductions equal to v use the actual ring bound: if z is not in Rv, at most three signed directions w can satisfy z in Rv+Rw.

For completeness this last bound follows by writing z=alpha v+beta w with beta!=0. If z has a nonzero coordinate outside support(v), orient w to have 1 there, fixing beta; an inside coordinate leaves at most three alpha choices, and each fixes w because n is odd and the three values 0,+beta,-beta are distinct. If z is supported inside v, w is too. There are at least two distinct ratios z_i/v_i on this support. They must be assigned injectively to the labels -1,0,1 in z_i/v_i=alpha+beta(w_i/v_i). At most six assignments, paired by global sign reversal, each fixing alpha,beta using a difference 1 or 2 (both units), and then fixing w. This proves the bound.

Therefore at most 2(u-1)+3(t+s_v) directions in W' can be bad with v. There is a good neighbor because

    M-[2(u-1)+3(t+s_v)] = N-3(u+t+s_v)+2 >= Delta-1>0.

Every actual isolating direction thus has the common label t(x).

## 5. Finish reconstruction

For each x repeat the argument and form P={(t(x),x):x in X}. For any horizontal queen direction v and any v-coset C containing s>=1 rows, choose x0 in C. For each row y outside C exclude the at most three w with x0-y in Rv+Rw, by Section 4's ring bound. If s>=2 also exclude v itself, so distinct rows within C remain separate along w. Fewer than N choices are excluded since N>3k. Choose a remaining w. It isolates every row of X intersect C, and the common quotient by Rv+Rw separates those rows collectively from every outside row. Compatibility of the empty-line projections shows that the v-empty labels above C are exactly the multiset t(x), x in X intersect C. Thus E_v=pi_v P for every horizontal direction.

For a nonhorizontal direction e=(epsilon,e'), epsilon=+/-1, identify G/Re with R^m via (t,x)->x-epsilon^(-1)t e'. The signed difference F of the two size-r multisets E_e and pi_e P has zero sums along every Rw-coset, w in W, by the established horizontal equalities and compatibility. If nonzero, take a positive point. Each of its N lines must contain a negative point. Those negative points are distinct: different signed cyclic direction subgroups meet trivially when n is odd (compare a nonzero coordinate of the common vector to fix the multiplier up to sign; its support and all signs are then fixed). Negative mass is at most r<N, impossible. Hence E_e=pi_e P for every direction. P therefore fills exactly the empty lines, is nonattacking and disjoint from the placement, and gives a full completion. Its labels were forced by isolating directions, proving uniqueness.

No new finite computation is necessary for the mathematical argument. The key asymptotic gain comes from bounding the total exceptional triple-clique cost by O(5^m)+t O(2^m) instead of charging every vertex the worst clique size. The threshold is proved only for gcd(n,6)=1, not arbitrary odd n: the triple dependence comparison across p and the rich-plane classification use p>=5. It does not resolve the general exact sub-full maximum.
