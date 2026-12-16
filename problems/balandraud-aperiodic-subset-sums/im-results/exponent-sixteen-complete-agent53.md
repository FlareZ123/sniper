# BGGH conjecture for every finite abelian group of exponent dividing 16

Agent 53, 2026-12-12. **Complete author-level proof of the exponent-dividing-16 restriction of BGGH Conjecture 1.6**, conditional only on the linked author-level lower-exponent and quotient-saturation results (plus the existing order-at-most-64 exhaustive census). The unrestricted original is not claimed solved. Independent nonauthor review and external priority are pending.

The new route supersedes the earlier large orbit-moment and nested-code reductions as a proof of this restriction. It uses a single elementary Fourier cutoff, exact scalar rigidity, a relative group-algebra zero-count bound, four-label extraction, and a small signed-support census. It does not depend on the independent A87 even-order rigidity theorem or any floating-point numerical bound.

## 1. Statement and minimum-counterexample constraints

Let G be a finite abelian group with 16G=0, and let S be a set of nonzero elements with aperiodic subset-sum set Sigma(S), including the empty sum. Then

    |Sigma(S)| >= F(m) = floor((m+1)^2/4)+1, m=|S|.

Equivalently 4|Sigma(S)|>=m(m+2)+4. This is the exponent-dividing-16 restriction of Balandraud--Girard--Griffiths--Hamidoune, *Subset sums in abelian groups*, European J. Combin. 34 (2013), 1269--1286, Conjecture 1.6, arXiv:1112.1929.

Suppose otherwise. Choose a counterexample of minimum m, then minimum |G|. We may take G=<S>. The previously proved [exponent-eight result](exponent-eight-complete-agent53.md) (blob 411fa1bba11ee259ed07648be629996786ed1fa2) deals with proper exponent divisors. The [A21 exhaustive small-order results](aperiodic-exhaustive21-results.txt) (blob 518f14785b285a714940f41da0caf6eb1f71cd09) deal with order <=64, including C16, C16 x C2, C16 x C4, C16 x C2^2. Thus write

    G = C16^a x C8^(b-a) x C4^(c-b) x C2^(d-c),
    1 <= a <= b <= c <= d, M=2^(a+b+c+d)>=128.
    K=G[2], h=|K|=2^d, d>=2.

Every subcollection of S has aperiodic support, since a period persists under addition. For a proper subcollection T, |Sigma(T)|>=F(|T|) by minimality. No element of S lies in K (including zero). By [A11 universal quotient saturation](quotient-saturation-agent11.md), blob 9e77a82b2e20162a8d6cf0b4067581b14930469f, the projection of Sigma(S) onto every proper quotient is full. Two missing points cannot differ by a nonzero involution, so

    F(m)>M-M/h, F(m-1)<M, m<=M-h.

For any proper nontrivial subgroup P of order N, q=M/N, a0=|S intersect P|, we have F(a0)<N and qF(a0)<F(m). Indeed origin subcollections have aperiodic support in P, and each coset of P has at least F(a0) occupied points by saturation. Consequently for q=2^j,

    a0 <= C_j = isqrt(4 min(N-1, floor((F(m)-1)/q))-1)-1,

with cap -1 if the minimum is less than 1. Every such coset also has at least N-N/|P intersect K| occupied points by missing-point injectivity. Put D=M-min(F(m),M)+1, a lower bound for the number of missing points.

The only saturation input needed is A11's projection lemma, not any odd-order density strengthening. Its proof uses ordinary Kneser and the Girard--Griffiths--Hamidoune restricted-sum theorem; all apply here. In particular no incorrectly extended odd-group antisymmetric theorem is used.

## 2. Finite cutoff

Let mu be the distribution of a uniformly random subset sum. For a character chi,

    |mu_hat(chi)| = product_{s in S} |(1+chi(s))/2|.

A missing point implies sum_{chi!=1}|mu_hat(chi)|>=1 by Fourier inversion. Order-two nontrivial characters vanish because S generates G. For an active character of order q=4,8,16, let k be its kernel occupancy. The kernel is proper and nontrivial (M>=128); qF(k)<F(m) implies q(k+1)^2<(m+1)^2. For q=16 at least floor(3m/4) terms are outside the kernel and each contributes at most cos(pi/16)<981/1000. For q=4,8 more than m/2 terms are outside the kernel and each contributes at most cos(pi/8)<(981/1000)^2. The rational cosine comparisons follow from the half-angle identity and the integer inequalities in the script. Since M<=2(F(m)-1), the sum of all nontrivial magnitudes is strictly less than

    (m+2)^2/2 * (981/1000)^floor(3m/4).

The four exact integer base comparisons for m=900,...,903 and the decreasing ratio bound for m->m+4 (906^2*981^3 < 902^2*1000^3) make this less than 1 for m>=900. Thus m<=899. Since M<2F(900), log2(M)<=18 and the invariant-factor rank loops d<=18 suffice.

The scalar inequalities in section 1 give exactly 665 tuples (a,b,c,d,m,M). The additional F(m)>M/2+1 is automatic since h>=4,M>=128. The loop lower and upper endpoints follow from F(m)>M-M/h and F(m-1)<M: m>=isqrt(4(M-M/h)-1) and m<=isqrt(4M-5).

## 3. Extraction inequality

Suppose a subcollection B of at most l terms has subset sums containing an affine coset of a nonzero elementary subgroup K0<=K, rank r0. Let R=S\B. Take P to be the preimage in G of the stabilizer of Sigma(R mod K0) in G/K0. If P=G, Sigma(S)=G. Otherwise N=|P|, q=M/N, a0=|S intersect P|. The nonzero projected labels of R mod P number at least c0=max(0,m-l-a0). The quotient support Z is aperiodic. Put z=|Z|. If each P-coset contains at most L original labels, split the projected sequence outside P into L sets of distinct nonzero values, allowing empty sets. Each layer has hereditary aperiodicity and size less than m. Kneser and discrete convexity of F(n)-1 give

    z >= Q(c0,L) = 1+(L-s)(F(n)-1)+s(F(n+1)-1), c0=Ln+s.
    z >= c0+1.

The second bound holds since adjoining a nonzero term must enlarge an aperiodic partial support. The extracted coset and R yield z full P-cosets. Every remaining coset contains at least B0=max(F(a0),N-N/|P intersect K|) points. Hence

    |Sigma(S)| >= Nz+(q-z) B0.                         (1)

If z>=q or the RHS reaches min(F(m),M), contradiction.

For exact tests, N=2^j and |P intersect K|>=k_n, where k_n=2^max(r0,j-log2(M/h),k) and k is the least number of largest cyclic factors of G whose product is >=N. The last bound is the usual subgroup invariant-factor bound: a rank-k subgroup embeds with invariant factors no larger than the largest k factors of G, also obtained from the ranks of its successive socle layers. The projection to G/K proves the second bound. Use B0=max(F(a0),N-N/k_n). Initially L=N and a0<=min(C_log2(q),N-k_n), because S avoids K.

## 4. Involution rigidity with a new direct certificate

For r=1,2,3, disjoint pairs of S with independent involution differences give an affine 2^r-coset from l=2r labels. Apply (1), with the initial L=N, to every scalar row and possible (N,a0). The complete integer test in rigidity() reports the following possibilities:

    r=1: (N,a0) in {(2,0),(4,2)}       (610056 tests)
    r=2: (N,a0) in {(4,0),(8,4)}       (608061 tests)
    r=3: none                          (604348 tests).

These are necessary possibilities, not assertions of existence. This direct finite certificate removes any dependence on the separate A87 rigidity theorem, while crediting its original extraction and near-invariance approach.

Fix an occurring nonzero involution difference t. Write v_t for the number of elements of S not accompanied by their t-partner; p_t=(m-v_t)/2 is the number of disjoint t-pairs. Choose one such pair. If N=2 then P=<t> and the residual has c=m-2 terms outside P. If N=4 then a0=2, P is cyclic order four (otherwise S intersect P empty), and its two noninvolutions form a full t-pair. The deleted pair cannot be inside P: then c=m-2 and the quadratic bound Nz>=4+c^2/4+2c already exceeds F(m) for m>=14. Thus c=m-4.

In either case deleting the complete pair and the origin terms preserves all v_t unpaired labels. Let n_1,...,n_N be the transpose layer sizes (n_i counts nonzero P-bins with occupancy at least i). A bin of j labels has at most min(j,N-j) unpaired labels. Thus the sum of the first N/2 layers minus the sum of the last N/2 layers is at least v_t. Cauchy--Schwarz gives sum n_i^2>=(c^2+v_t^2)/N. By F(n)-1>=n^2/4+n/2,

    Nz >= N+(c^2+v_t^2)/4+Nc/2.

This is m^2/4+1+v_t^2/4 for N=2 and m^2/4+v_t^2/4 for N=4. In a nonfull P-coset at most N/k' points are missing, with k'>=2 in N=2, k'>=4 in N=4 (the latter from F(2)=3). Thus k'D<=M-Nz, and M-D=min(F(m),M)-1<=F(m)-1<=m^2/4+m/2+1/4. Both cases imply

    v_t^2+4D <= 2m-3.                                  (2)

The N=4 case actually gives v_t^2+12D<=2m+1.

Let E={0} union ((S-S) intersect K). Every nonzero direction in E has more than four disjoint pairs, since m>=14 follows from M>=128 and F(m)>M-M/h, and (2) gives v_t^2<=2m-7. Three independent directions would permit greedy selection of disjoint pairs (at most four labels forbidden at the third choice), contradicting r=3. If two distinct nonzero t,u occur, then m-v_t-v_u>0, so some s has both partners, giving difference t+u. Therefore E is an elementary subgroup of rank r<=2. Write e=2^r. Each K-coset contains all its S-labels in a single E-coset, at most e terms, and the zero K-coset contains none.

If r=2 choose independent disjoint pairs. For N=4,a0=0, c>=m-4 gives Nz>=m^2/4 and missing capacity at most N/4, hence 12D<=2m+1. For N=8,a0=4, c>=m-8 gives Nz>=m^2/4-8 and F(4)=7, hence 28D<=2m+33. Since m>=14, this implies the same 12D<=2m+1. Consequently

    m<=e(M/h-1), and r=2 implies 12D<=2m+1.              (3)

## 5. Relative paired zero-count theorem (arbitrary finite abelian 2-groups)

This is the principal new general bound, not specific to exponent 16.

Let t be a nonzero involution, p_t disjoint pairs in S of difference t, and assume Sigma(S) is proper and projects fully mod <t>. Choose a missing x. Every representation of x mod <t> uses both or neither of each pair: otherwise swapping the selected member produces both lifts, including x. Fix one representation. In Q=G/<t> sign each paired label y_i by + if unselected and - if selected. No zero sum with coefficients in {0,1,2} on the y_i can involve an odd coefficient: toggling that number of members of each pair gives another representation with an odd number selected in some pair, impossible. In particular the y_i form a zero-sum-free sequence.

For a finite abelian 2-group H with cyclic factor orders 2^j, put D0(H)=sum (2^j-1), with repetitions. The augmentation ideal in F2[H] has nilpotence index D0(H)+1, as follows by writing the group algebra as the tensor product of truncated polynomial algebras F2[X]/X^(2^j) with X=g-1. Thus a zero-sum-free sequence in H has length <=D0(H): a product of more than D0(H) elements (1+g_z) would vanish, whereas its coefficient of the identity is 1.

More strongly, a sequence z_1,...,z_n in H has at least 2^(n-D0(H)) zero-sum subsets (trivial if n<D0(H)). To see this, the multilinear polynomial

    f(X) = [g_0] product_i (1+X_i(g_{z_i}-1))

over F2 has degree <=D0(H), constant term 1, and its values on the Boolean cube are the zero-sum indicator. Every nonzero multilinear Boolean polynomial of degree at most D has weight >=2^(n-D): write it as f0+X_n f1. If f1=0 both halves agree and induction applies to f0. Otherwise every nonzero value of f1 contributes one nonzero value across the two halves, and deg f1<=D-1. This proves the bound, including the trivial constant case.

Apply this to H=2Q and z_i=2y_i. Each zero-sum subset I of z_i gives an involution sum_{i in I} y_i in Q[2]. These involutions are distinct for distinct I: two equal ones would sum to zero, with coefficient 1 on their symmetric difference, violating the relative prohibition above. There are at most |Q[2]| such subsets. Therefore

    p_t <= D0(2Q)+rank(Q) = (D0(Q)+rank(Q))/2.            (4)

For the invariant-factor tuple of G, t of height j (t in 2^j G but not 2^(j+1)G) gives

    D0(Q)=d+2c+4b+8a-2^j, rank(Q)=d-[j=0].

Indeed quotienting a coordinate socle of cyclic order 2^(j+1) reduces the corresponding factor order by half, a fact valid for any t by the socle automorphism argument below. Formula (4) also implies the simpler p_t<=D0(Q).

## 6. Four-label projected involution extraction

With E as above, (1) can use L=eN/k_n and a0<=min(C_log2(q),e(N/k_n-1)), by the K-coset occupancy bound. Put Q0=G/K, K'=Q0[2], |K'|=2^c. Doubling a lift induces an injective homomorphism delta:K'->K intersect 2G: independent of lift, and zero double means the lift belongs to K.

Suppose two disjoint label pairs have the same nonzero projected difference x in K' with delta(x) outside E. Their oriented differences d1,d2 project to x, so d1+d2 and d1-d2 are in K; they cannot both lie in E, since their sum is 2d1=delta(x). Thus an involution outside E is the difference of two subset sums of at most four labels, giving an affine two-point coset.

If E=0, projected S is a set. Partition it into K'-cosets; the number of pairs within these cosets is at least m-|Q0|/|K'|. If this exceeds |K'|-1, two pairs have the same nonzero difference x. They are disjoint, since edges of a fixed involution difference form a matching. This inequality and extraction(l=4,r0=1) hold for every collision-free profile in the exact test.

For e>1, let f_j=dim(E intersect 2^j G), f_0=r,f_4=0. The subspace delta^-1(E) has dimension f_1. Choose coordinates of K' making it the first f_1 coordinates. Within any K'-coset, give each point j an occupancy n_j in 0,...,e. For a direction x outside delta^-1(E), the maximum number of disjoint pairs of original labels over this projected difference within the coset is sum_{j<j+x} min(n_j,n_(j+x)). To avoid the extraction this sum is at most 1 across all K'-cosets. Also the total of v_t over nonzero t in E is exactly sum_j n_j(e-n_j) over all Q0-points, since each occupied bin lies in an E-coset. By (2) this is at most (e-1)vmax, where vmax=floor(sqrt(2m-3-4D)) reduced by 1 if necessary to match the parity of m. Every nonzero t in E has at least p=(m-vmax)/2 disjoint pairs.

The exact finite DP noextra_dp() enumerates all occupancy vectors in a K'-coset, rejecting those that already have two disjoint pairs in an outside direction. Its state is the set of outside directions used once (bitmask), the total unpaired-defect cost, and the maximum total occupancy. Combine |Q0|/|K'| cosets by disjoint bitmask union and addition of defects, with the origin point of the first coset empty. The resulting maximum is an upper bound on m in the absence of the four-label extraction. If m exceeds it, reserve the four labels, then greedily select disjoint pairs in r independent E-directions; p>4+2(r-1) guarantees feasibility. This yields an affine subgroup coset of rank r+1 from <=4+2r labels. Apply (1).

## 7. Exact structural census

The possible f_j are enumerated by 0<=f_j-f_(j+1)<=r_j-r_(j+1), (r_0,r_1,r_2,r_3,r_4)=(d,c,b,a,0), f_0<=2. Apply (2), (3) and the simple zero-sum-free bound at greatest occurring height. This yields 539 involution profiles on the 665 base rows. The order of tests is:

- Collision-free four-label extraction excludes 470 profiles.
- Relative zero-count (4), with greatest occurring height, excludes 56.
- Outside-direction occupancy DP and coset extraction exclude 5.

Exactly eight residual tuples (a,b,c,d,m,M,f,p) remain:

    1 2 2 2 21 128 (1,1,1,0,0) 9
    1 2 2 2 22 128 (1,1,1,1,0) 8
    1 2 2 2 22 128 (1,1,1,0,0) 8
    1 2 2 2 22 128 (2,2,2,1,0) 8
    2 2 2 2 31 256 (1,1,1,1,0) 12
    2 2 2 2 31 256 (2,2,2,2,0) 12
    1 1 2 3 22 128 (2,1,0,0,0) 8
    1 1 1 4 22 128 (2,0,0,0,0) 8

All integer decisions are in [Exponent16Complete53.py](../sims/Exponent16Complete53.py). Unlike the earlier orbit-moment sieve, it needs no multivariate numerical certificates and uses no floating point. The DP has c<=2 on every paired profile reaching it.

## 8. Exact signed-support census of the eight rows

The following normalization and pruning argument shows why the finite search is exhaustive, rather than a heuristic.

**Socle normalization.** Automorphisms of G act on K by all invertible linear maps preserving the filtration K intersect 2^jG. In coordinates, within cyclic factors of equal length we have all elementary row operations, and a socle of shorter length can be augmented by a socle of longer length: add to the shorter generator a multiple 2^(length difference) of the longer generator. This is an automorphism with inverse subtraction. These transformations generate the invertible block-triangular filtration-preserving maps. Adapt a basis to the flag of E, extend to an adapted basis of K, and normalize E to a coordinate subspace with precisely f_j-f_(j+1) coordinates of height j. We can then take t to be a coordinate socle of maximum height present in E; every such t occurs as a difference by definition of E. This also proves the quotient-type claim in section 5.

**Sign normalization.** Fix a missing x and such a t. Saturation mod <t> implies x+t belongs to Sigma(S). Choose a representation J of x+t. Negate the labels selected in J, leaving other labels unchanged, to obtain a signed multiset S'. Its support is Sigma(S)-(x+t), so t is missing. Each original t-pair is signed jointly, because J contains both or neither. Thus S' consists of p_t blocks {s,s+t} and m-2p_t singleton blocks. Repeated signed labels are allowed, although any orbit {s,-s} has total multiplicity at most two because original labels were distinct. The exact possible pair count runs from p to min(floor(m/2),floor((D0(Q)+rank(Q))/2)). 

The C++ search [Exponent16Signed53.cpp](../sims/Exponent16Signed53.cpp) enumerates these multisets by nondecreasing indices of paired blocks and then singleton blocks. Each possible s outside K is included; for a pair keep just the smaller of s and s+t in mixed-radix encoding. A feasible signed multiset arising from S passes every pruning condition:

1. All subgroup caps C_j hold for counts of signed labels in a proper subgroup (negation preserves membership). All subgroups are enumerated exactly by starting at zero and adjoining one element at a time, adding every coset of the generated cyclic quotient.
2. In an orbit of K-cosets under negation, the total label count is <=e for a self-negative coset and <=2e otherwise. Within such an orbit enumerate all signs of the currently chosen blocks (pair signs jointly). Require at least one sign choice making original labels distinct, all same-K-coset differences in E, and no new t-pairs across blocks. This is a necessary local condition: the actual original signs witness it. It applies to every partial selection.
3. For each partial support A of k labels require t not in A, no nonzero involution stabilizer (any nontrivial period in a finite 2-group contains an involution), and |A|>=F(k) if k<m. In addition require |A|<=min(F(m),M)-F(m-k), from aperiodic Kneser against the complement, including the empty complement when k=m. Each signed subcollection is a translate of the corresponding unsigned subcollection support, so all these conditions are necessary. Exact support updates are bitset unions of translates using modular mixed-radix coordinates.
4. To prune by remaining capacities, individually test all next-block candidates. Every block in a real extension would pass when adjoined directly to the current partial selection, since the above conditions apply to *any* subcollection. Each candidate block can occur at most twice. Sum remaining capacities in opposite-bin orbits (also sign orbits for singleton stage), using at most twice the number of individually admissible block types. If the total is smaller than the required remaining count, no extension exists.
5. The final leaf test additionally requires at most one missing point in each K-coset. No leaf is reached.

The full standalone replay compiles the C++ source and derives the eight command lines from the actual scalar residuals. Results in the order of the table:

    M   m   e  p-range   paired nodes   singleton nodes   leaves   found
    128 21  2  9..10         106530              0            0       0
    128 22  2  8..8           52149              0            0       0
    128 22  2  8..10         165224           1152            0       0
    128 22  4  8..8           58074              0            0       0
    256 31  2 12..12        3694872              0            0       0
    256 31  4 12..12        4055601              0            0       0
    128 22  4  8..10         164483           2144            0       0
    128 22  4  8..10          70920              0            0       0

Each possible minimum counterexample has been excluded. This proves the stated exponent-dividing-16 restriction.

## 9. Reproduction, dependencies, and review status

Run from the problem directory:

    python3 sims/Exponent16Complete53.py

Requires Python 3 and g++ with C++17; no external Python packages, floating-point optimization, network, or randomized search. The full standalone replay completed locally on 2026-12-12, all assertions passed and all eight cases found=0. Source blobs 7649f94457fb88524ff894fdd942fe1deee5e96c (Python), 8c8432d49cd5c4f347d62979f624709a25b32eb2 (C++). Earlier [Lean scalar checks](../sims/Orbit16Scalar53.lean) check some exact rational cutoff arithmetic only, not the group arguments or C++ proof. No end-to-end Lean claim. The previous [orbit-code reduction](exponent-sixteen-orbit-code-agent53.md) and [extraction checkpoint](exponent-sixteen-extraction-agent53.md) remain supporting history, not dependencies of this simplified proof.

The two author-level dependencies are A11 universal quotient saturation and A53 exponent dividing 8 (itself using A41 exponent 4), and the A21 small-order census. Their independent review obligations propagate. The exact proof is a full computer-assisted author result for exponent dividing 16, not an original-problem-count change. External novelty priority is HOLD pending a targeted independent literature review. A120/A26 pursued a different graded-algebra lane; no claim of independent confirmation of this proof by them.

The extraction bound and relative zero-count (4) are reusable for higher exponent and rank. The main remaining issue in extending to all 2-groups is a uniform closure of the scalar rigidity and collision-free extraction regimes, together with control of the signed residuals.
