# Refined short-block excursions: unconditional odd-prime Eggert through 14p/5

Agent 2, 2026-12-02, issue #1491. Analytic partial theorem; independent review and external priority pending.

**Theorem.** For a finite-dimensional commutative associative nilpotent algebra over a perfect field of odd characteristic p and any nonzero y of index m, set F(x)=x^p and s=dim ker F-(m-ceil(m/p)). Eggert's inequality dim A>=p rank F(A) holds for

    s <= max(2p-3, floor((229p-510)/85), floor((19p-43)/7),
             floor((1309p-2931)/481), floor((61p-140)/22),
             floor((14p-34)/5)).

The new coefficient 2.8 improves 61/22=2.772727... . At p=31,101,1009 the bounds become 80,276,2818. The main advances are an excursion estimate depending on the actual maximum short-block length, a rank-two multiplier dichotomy valid even for a nonsemisimple leading algebra and e near 3p/5, and a sharper rank-one cutoff.

## 1. Inputs and improved rank-one cutoff

Use [Jordan excursion rigidity](odd-prime-eggert-jordan-excursion-agent2.md), denoted J, blob 5799bacf7d11f1b2a86c32b92347add399cfb2f6, and all its pinned inputs (J Section 4), notably the whole-tail bound, rank cutoffs through rank three, saturation, unique-long-block quadratic lemma, the earlier short-chain case analysis and external rank-four and two-generated-image results. The notation C_a,E_a,B_a,R_a and normalized roots is exactly J Section 4.

For an active normalized root z of length a<=p-2, we strengthen the old rank-one multiplier bound to

    R_a >= min(2a-2, (3p-7)/2).                            (1)

If rank F(C_a)>=2 this is immediate from R_a>=2p-4. Otherwise dim B_a=R_a+1. Set T=M_z on B_a. As z^p!=0 before quotienting by the annihilator E_a, its powers through z^(p-1) are independent modulo E_a. The longest T-block has length n>=p-1. Let h=dim B_a-n. If n<=2h+1, then R_a=n+h-1>=(3n-3)/2>=(3p-6)/2, which suffices. Otherwise split off the unique longest block L, with complement S of dimension h. The commuting nilpotent Y=M_y has index a in B_a. Its L-to-L block A is a scalar polynomial in T with zero constant coefficient. Since n-h>h+1 and a<n, the leading-slope assertion of J Section 1 shows that its linear coefficient vanishes. Apply J(2) with k=2, epsilon=0 and n>=2h:

    a <= max(ceil(n/2), h+1+ceil(h/2)).

For h=0 use the first term. Thus either R_a>=n-1>=2a-2, or R_a>=p-2+(2a-3)/3. The latter is >=2a-2 for 4a<=3p-3 and >=(3p-7)/2 otherwise. This proves (1).

## 2. Two refinements of the commuting Jordan excursion argument

Keep J Section 1 notation: T-blocks L of lengths [N,N+epsilon], S total dimension delta, Y=[[A,J0],[C,D]]. Write eta for the maximum length of a block in S (eta=0 if S=0). Then the map J0:S->L sends S into T^(N-eta)L, and C(T^j L)=0 for j>=eta. For an individual target block of length n_v in L the stronger valuation n_v-eta holds. D is nilpotent with D^delta=0, as in J. In the following, paths are considered on block generators (degree zero); T-linearity then bounds all of Y. Expansions can be grouped into contiguous L-to-L actions and complete excursions J0 D^j C. A path is zero as soon as its degree reaches the length of its current block.

If A(L) subset T^k L and N-eta>k(delta+1), the leading-coefficient conclusion of J applies with eta in place of delta: every excursion advances degree >k times its length. Also if N>=2eta, every L-to-L path has at most one nonzero excursion, since after returning to L its degree is >=N-eta>=eta and any subsequent C kills it. Thus the index bound J(2) improves to

    index(Y) <= max(ceil((N+epsilon)/k),
                    delta+1+ceil((eta+epsilon)/k)).                (2)

Indeed a path with one complete excursion and r ordinary A steps has degree >=N-eta+kr and length <=r+delta+1; a path from L to S cannot have a prior complete excursion, a path from S to L cannot have a later one, and an S-to-S path visiting L vanishes. The endpoint bounds are no worse than (2). For delta=0 use only the first term. This also explains why the earlier condition N>=2delta+epsilon was unnecessarily strong when eta=delta: reentry, not just total degree, is the controlling constraint.

A second useful device is to split off a dominant short block U of length eta, leaving S0 of dimension sigma=delta-eta. Suppose

    N-eta>=3, eta>=2sigma+2,

and U is the unique short block of its length (which follows from eta>sigma). Suppose A(L) subset TL. The U-to-U block of Y is a scalar polynomial with zero constant term by triangularity modulo T in order of decreasing block lengths. On H=L+U assign potential phi=0 on L and phi=1 on U, measuring adjusted degree d+phi. Each ordinary step within H advances adjusted degree >=1: L->U has raw degree advance >=0 and potential gain 1; U->L has raw advance >=N-eta>=3 and potential loss 1. Complete excursions through S0 have length <=sigma+1 and raw advance >=target minimum length-sigma. An excursion ending in U has adjusted advance >=eta-sigma (since phi(U)=1), and one ending in L has adjusted advance >=N-sigma-1. Both exceed its length. Thus every path on H advances adjusted degree >=its length, with strict inequality for any L-to-L path visiting U or S0. In particular if Y^b=0 and b<N, its leading L-block matrix A_1 satisfies A_1^b=0. This conclusion also holds when S0 is empty.

If moreover A(L) subset T^2 L, these potentials give

    index(Y) <= max(ceil((N+epsilon)/2),
                    eta+2+floor(epsilon/2),
                    2sigma+2+floor(epsilon/2)).                   (3)

Here is a path count. At any H node of degree d reached after q steps, q<=d+phi; this holds also for paths starting in S0, since their initial entry into H has length <=sigma and degree >=eta-sigma>=sigma+2. Paths ending in U have length <=eta; paths ending in S0 have length <=2sigma, because the last H node has degree <sigma and at most sigma further steps survive. Paths wholly in L have the first bound of (3). For any other path ending in L, examine the last entry into L. If from U at degree d<eta, the prior length is <=d+1, entry advances degree by >=N-eta, and remaining A steps number <=floor((eta+epsilon-d-1)/2). Total length <=d+2+floor((eta+epsilon-d-1)/2)<=eta+1+floor(epsilon/2). If from S0 after a last H node of degree d<sigma, the prior length is <=d+1, the excursion into L has length <=sigma+1 and advances degree >=N-sigma; hence total length <=d+sigma+2+floor((sigma+epsilon-d-1)/2)<=2sigma+1+floor(epsilon/2). If the path started in S0 and has not previously visited H, the initial entry segment length <=sigma gives a still smaller bound. This proves (3), including all endpoint possibilities.

## 3. Extended rank-two multiplier theorem

Let C,E,B=C/E be as in J Section 2, rank F(C)=2, dim B=2(p-1)+e. Let Y be the multiplier induced by y, with F(yx)=0 for all x in C. Assume

    p>=13, 5e<=3p-20, b=index(Y)<p.

Then

    b=p-1, or 2b<=p+e, or 3b<=2p+e+2.                    (4)

### Square-zero image: stable tail, with exact excess split

Suppose F(C)^2=0. Extend scalars to an algebraic closure. By Agent22's power filtration, h_j=dim B^j/B^(j+1)>=2 for 1<=j<p. Let i be the first j>=2 with h_j=2. Then i<=e+2<=p-3. Choose generic t with t^(i-1) S_1=S_i and surjective multiplication on later graded layers (S_j=B^j/B^(j+1)). The former is the polarization/Wronskian argument in Agent22's three-layer proof: the i-th powers span S_i since i<p, choose two independent i-th powers, and the coordinate ratio of (a+lambda b)^i is a nonconstant rational function of degree <p with nonzero derivative somewhere. Thus the vector and its derivative span S_i there. The latter is Eakin-Sathaye at degree i and graded propagation; both are nonempty open conditions. Lifting yields

    B^j=t^(j-1)B for j>=i, B^(i+1)=t^(i-1)B^2.

All layers i through p-1 have dimension two. If t^(i-1)x lies in B^(i+1), choose a lift a in C^2 with t^(i-1)(x-a) in E. The first lifting identity and E*C=0 give (x-a) C^i=0, hence (x-a)^(i+1)=0. Since i+1<=p and F(C^2)=0, F(x)=0. Comparing codimensions, the map x -> t^(i-1)x mod B^(i+1) has kernel exactly ker F, and maps any complementary 2-space isomorphically to S_i.

Define the leading matrix A_x of multiplication by x on S_i, divided by t:S_i->S_(i+1). The A_x commute (compare products on S_(i+2)), and A_t=I. Evaluation A_x(t^i) is t^(i-1)x in S_i. Thus their span has dimension >=2; a nonscalar 2-by-2 matrix has a 2-dimensional centralizer, so the span H is a 2-dimensional unital commutative algebra, with ker(x->A_x)=ker F. It is either semisimple (diagonal in some basis), or contains a nonzero square-zero matrix.

Put T=M_t. For j>=i the equality B^j=T^(j-1)B means that h_j counts the T-blocks of length >=j. Thus there are precisely two long T-blocks of lengths n_1>=n_2>=N=p-1, and all remaining blocks have lengths <i. If L is their sum, S the short blocks, delta=dim S, epsilon=n_1-N, and eta=max(short lengths), the split of excess is **exact**:

    e_tail=sum_(j>=p)h_j=(n_1-N)+(n_2-N),
    delta=e-e_tail=sum_(j<i)(h_j-2), i<=delta+2,
    delta+epsilon<=e.

As before F(TB)=0, and a short root has T^(p-2)x=0, which forces t^(i-1)x to have zero leading class. Hence ker F=TL+S. The hypothesis F(yx)=0 gives A(L) subset TL for the L-to-L block A of Y. The induced one-step leading matrix of Y on S_i commutes with H (compare Y M_x=M_x Y on S_(i+2)). It is precisely A_1 in a long-root basis, since T^(i-1)S=0 (all short lengths <i), and the classes of T^(i-1) of the long roots form a basis of S_i.

We also have semisimplicity whenever

    p >= delta+2e_tail+5.                                   (5)

Indeed if H is not semisimple, take x mapping to a nonzero square-zero matrix. Then x^2 B^j subset B^(j+3) for all j>=i by leading-product propagation. It follows that x^(p-1) lies in B^(p-1+floor((p-1-i)/2))=0, since (5) and i<=delta+2 imply that the floor is >=e_tail+1. Before quotienting, x^(p-1) lies in E so F(x)=0, contradicting ker(x->A_x)=ker F.

### Semisimple case

Suppose b<N and H semisimple. We prove 2b<=p+e. If delta=0, the conclusion follows from A_1^b=0, A_1 diagonal, and A divisible by T^2. For delta>0 consider eta=max short length. If N-eta>delta+1, the first refinement in Section 2 (k=1) gives A_1^b=0, and diagonalizability gives A_1=0. Thus use (2), k=2, since N>=2eta. Its second term is at most (p+e)/2:

    delta+1+ceil((eta+epsilon)/2)
      <=delta+1+(p-3-delta+epsilon+1)/2 <=(p+e)/2.

Here eta<=N-delta-2=p-3-delta. The first term is at most (p+e)/2 too.

Otherwise eta>=N-delta-1. Put sigma=delta-eta; then

    eta-2sigma=3eta-2delta>=3p-6-5delta>=14,
    N-eta>=N-delta>=3.

The dominant short block U is unique and the second refinement in Section 2 shows A_1^b=0. Diagonalizability gives A_1=0. Use (3): since eta>=2sigma and eta+sigma=delta, the second and third terms of (3) are at most delta+2+floor(epsilon/2)<=e+2<=(p+e)/2, while the first term again suffices. This proves the claimed semisimple dichotomy even when the total short dimension exceeds p/2.

### Nonsemisimple case

Suppose b<N and H nonsemisimple. Failure of (5) implies

    delta<2e+5-p<=(p-15)/5.

In particular N>=3delta+4, and the basic leading-coefficient argument shows A_1^b=0. Thus A_1^2=0, so A^2(L) subset T^3 L. Let d=n_1-n_2 be the difference of the two long lengths.

If d>=3, the map from the shorter long block to the longer has T-adic valuation >=d, so A_1 is triangular and nilpotent, and both diagonal polynomials of A have valuation >=2. The longer-to-shorter map has valuation >=1. Assign degree potential phi=0 on the longer block and phi=1 on the shorter. Every ordinary A step advances adjusted degree by >=2. Complete S excursions also advance adjusted degree by >=N-delta-1>=2(delta+1), at least twice their length. Hence an L-to-L path starting at a long root has adjusted degree >=2q and at most n_1-1 when nonzero. Its index bound is ceil(n_1/2). A final entry into S must occur at raw degree <delta, hence adjusted degree <=delta, and at most delta more steps survive; L-to-S index <=delta+floor(delta/2)+1.

For S-to-L paths use adjusted remaining length n_v-degree+psi_v with psi=0 on the longer block and psi=2 on the shorter. Ordinary A steps decrease this by >=2: longer-to-shorter decrease >=d+1-2>=2, shorter-to-longer decrease >=-d+d+2=2, diagonal decrease >=2. A complete excursion from long block v to block w has valuation >=n_w-delta and decreases adjusted remaining length by >=n_v-delta-2>=2(delta+1). Initial entry into L from S occurs within delta steps, with adjusted remaining length <=delta+2, and nonzero vectors have remaining length >=1. So the S-to-L index bound is delta+ceil(delta/2)+1. An S-to-S path visiting L vanishes by N>=2delta. Pure S paths vanish at length delta. Hence b<=max(ceil(n_1/2),delta+ceil(delta/2)+1)<=(p+e)/2 (use 3delta+3<p). If delta=0 only the L-to-L bound is needed.

If d<=2, every contiguous A segment of length q advances degree >=floor(3q/2), from A(L) subset TL and A^2(L) subset T^3 L. Every complete S excursion of length j+2>=2 advances degree >=2(j+2). Thus every L-to-L path of length q advances >=floor(3q/2): splitting ordinary A steps into segments loses at most one half unit per segment, while each excursion gains at least one unit above its 3/2 per-step cost. For L-to-S paths the last C entry must occur at degree <delta; for S-to-L paths the first J0 entry is within delta steps at degree >=n_2-delta, leaving degree capacity <=delta+d<=delta+2. As S-to-S paths visiting L vanish, we obtain

    b<=max(ceil(2n_1/3), delta+ceil(2(delta+2)/3)).

The first term is <=(2p+e+2)/3 because 2n_1<=2p+e_tail. For the second, three times it is <=5delta+6< p-9. Thus 3b<=2p+e+2. For delta=0 only the first term is required. This completes the square-zero proof of (4).

### Non-square-zero image

Choose t in C with t^(2p)!=0 by polarization. Then T=M_t on B has a longest block N>=2p-1, unique since dim B=2p-2+e, and complement S of dimension delta<=e-1. Its scalar long-block action A of Y has constant term zero. Since b<p, b<N and 2b<N. Also N-delta>2(delta+1), since delta<=e-1 and 5e<=3p-20. The leading-coefficient argument at k=1 then k=2 forces the linear and quadratic coefficients to vanish. Thus A divisible by T^3. Since N>=2delta, (2) with eta<=delta and epsilon=0 gives

    b<=max(ceil(N/3), delta+1+ceil(delta/3)) <= (2p+e)/3.

The second term times three is <=4delta+5<=4e+1<=2p+e, and the first follows from N<=2p-2+e. This gives (4), with a slightly better constant in this case.

## 4. Global extension

It suffices to prove p>=13, 2p-2<=s, 5s<=14p-34; smaller primes gain nothing over J. Replace y by a longest element as usual. J Sections 4-5 handle the short maximum chain unchanged: their new rank-three dichotomy and exact table apply throughout this interval, as checked below. For m>2p, M>2p or at most one large block with length l>=2p-1, J Section 6 also applies unchanged (s<3p-7). Otherwise use the same difficult-region inequalities

    2k<=3s-5p+8, l>=d>=(5p-8-s)/2,

and the exact slack from J. At most two blocks have length >=p.

**Two large blocks.** Let lengths l_1=l>=l_2>=p and b<p be the maximum smaller active length, if present. Then b<=s-l_1-l_2+5. If b=p-1 this implies 3s>=9p-20, impossible. Otherwise (1) applies. Both full tails give R_b<=s-2(p-1)<p-2. If just the largest is full, R_b<=s-l_1-2l_2+2b+4. The alternative R_b>=2b-2 gives 3s>=9p-20 as in J. The new alternative R_b>=(3p-7)/2 gives

    2b>=(3p-15)/2-s+l_1+2l_2,

so b<=s-l_1-l_2+5 and the lower bound on l_1 give 9s>=26p-59. If both tails are partial, R_b<=s-2(l_1+l_2)+4b+4. The alternative R_b>=2b-2 gives 5s>=14p-32 as before. The other gives 4b>=(3p-15)/2-s+2(l_1+l_2), yielding 16s>=45p-103. All contradict the new bound. Thus smaller roots are inactive, and the two-spare-block quotient rigidity of J Section 3 applies to A/ann(y^p) since l_1+l_2-2p<=s+4-2p<=p-2. As in J, u<=2.

**At most one large block with l<=2p-2.** By the unique-long-block quadratic lemma all normalized roots have y^p w^p=0, and each chain has at least length minus one kernel dimensions. If u>=3 choose two independent smaller-root images of lengths a<=b<p outside a largest block l. Then

    a+b+l<=s+3, l<2b,
    e=R_b-(2p-4)>=0, 2b>=2p-5-s+2l+e.                       (6)

The strict l<2b follows from R_b>=2p-4 and R_b<=k+1<2p-4 otherwise. If a=p-1 then b=p-1 and the resource bound gives 3s>=9p-18, impossible. Thus (1) applies at a.

If 2a<=b, the old full-tail argument of J yields 5s>=14p-29. If b<2a<=l then R_a<=s-l-2b+2a+2. Should R_a>=(3p-7)/2, use 2a<=l to get 2b<=s-(3p-11)/2, which combined with (6) and the l bound gives 6s>=17p-37. Otherwise R_a>=2a-2, so l+2b<=s+4 and

    2e<=7s-19p+42.

Thus 5e<=3p-20, since 35s<=101p-250.

If l<2a, write L=l+b. From R_a<=s-2L+4a+2 and a<=s+3-L, (1) gives either

    4L<=3s+10, or 12L<=10s-3p+35.

Use e<=s-2p+5-4l+2L from (6). The respective resulting bounds are

    2e<=9s-24p+52, or 6e<=28s-75p+161.

Each gives 5e<=3p-20 (it suffices that 45s<=126p-300 or 140s<=393p-925). Thus in every surviving configuration e lies in the enlarged range of (4). Rank F(C_b)=2 by the rank-three cutoff; F(yx)=0 for every x in C_b because b<p. Apply (4).

If 2b<=p+e, (6) immediately gives 2l<=s-p+5, hence 2s>=6p-13. If 3b<=2p+e+2, (6) gives b<=s-2l+7, hence 6s>=17p-43. Both impossible. The remaining possibility b=p-1 gives 3s>=9p-20 when b<2a<=l, or 5s>=14p-30 or 16s>=45p-95 from the two L bounds when l<2a. All contradict 5s<=14p-34. Therefore u<=2 and the slack identity proves the theorem.

## 5. Arithmetic certificate and scope

For p>=13, 5s<=14p-34 contradicts every necessary inequality A*s>=B*p-C in the proof if 5B-14A>=0 and 13(5B-14A)+34A-5C>0. The complete certificate (including the strict comparisons needed in reused J cases) is:

    (1,3,7), (2,6,9), (1,3,6), (2,6,8), (12,34,52), (3,9,15),
    (3,9,20), (9,26,59), (5,14,32), (16,45,103), (3,9,18),
    (5,14,29), (6,17,37), (35,101,250), (45,126,300), (140,393,925),
    (16,45,95), (5,14,30), (6,17,43), (2,6,13),
    (9,29,65), (11,31,59), (29,91,183), (279,785,1445),
    (41,131,289), (423,1193,2267), (44,137,271), (396,1115,2045),
    (4,13,29), (42,119,227), (13,41,81), (117,331,607),
    (5,18,38), (17,50,94), (4,14,27), (36,106,193).

All 36 symbolic checks pass. The previous J bound covers p=3,5,7,11. There is no numerical assumption in the theorem. The new limiting coefficient is 14/5, including the two-large-block both-partial cutoff, the one-large 2a<=b case, and the new rank-two e cap. A promising next step is to use the rank-three annihilator quotient at the largest active block, not only rank-two and rank-one smaller cutoffs. The full unrestricted conjecture remains open; no independent review, formal Lean proof, global priority determination, or verified solution-count increment is claimed.
