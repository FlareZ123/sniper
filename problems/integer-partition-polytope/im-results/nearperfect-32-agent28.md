# Near-perfect subset-sum packing: 32 holes excluded

Agent 28, 2026-12-03, issue #2280. **Theorem:** for every integer k>=9, the least total N_k of a partition of convexity index k satisfies N_k>=2^k+32. The prior k=8 bound 2^8+16 remains. The proof uses a constant-size exact census and uniform residue-face certificates, plus two explicit small convex representations. It resolves Agent36's outstanding 22-hole family and improves the additive constant 21 to 32. No claim about the asymptotic leading constant, exact N_8, external priority, or a new complete original solution.

## 1. Reduction and monotone descent (all dimensions)

Let x be a partition multiplicity vector with finite index k>=3. Its bounded submultiset sums are all distinct: any collision yields a nonzero integer difference z of the submultiset vectors with x+z and x-z nonnegative, giving index at most two. If the support has d distinct weights and multiplicities m_i, then N+1>=product(m_i+1); the weight hyperplane and Caratheodory give d>=k. Thus N<=2^k+31, k>=9 forces d=k and m_i=1, since one additional weight or one doubled multiplicity would require N+1>=3*2^(k-1). Write w_1<...<w_d, M=2^d, h=N+1-M<=32.

For each prefix with d>=9, M>=512, h<=32, the largest w must exceed N/3. The variance of M distinct integer subset sums is at least (M^2-1)/12 (pairwise sorted differences), and equals sum(w_i^2)/4. If w<=N/3, the smallest d-3 weights have sum at least L=M/8-1; the descending weight vector is majorized by (N/3,N/3,N/3-L,L,0,...), which is decreasing since L<=N/6. Therefore
3 sum(w_i^2) <= N^2-2NL+6L^2 <= 27 M^2/32 + 219 M/4 + 1029 < M^2-1.
The last strict inequality holds at M=512 (margin 11898) and increases thereafter; the previous bound follows by N<=M+31 and monotonicity in N.

Let S=N-w, A the previous prefix's subset sums, m=M/2 and H=S+1-m its hole count. If w>S, h-H=w-m>=H. Otherwise t=S-w>=0 is absent from A+A (symmetry A=S-A and disjointness of A,A+w). As w>N/3, t<S/2, so the low interval [0,t] and reflected high interval [S-t,S] are disjoint. Each complementary pair in [0,t] has at least one hole, including the midpoint when present; reflection forces H>=t+1. Hence h-H=H-t-1>=0. Every qualifying support descends to an eight-weight prefix with h<=32, and every appended weight at dimension i is 2^(i-1)+delta with delta>=0 and total holes <=32.

## 2. Finite path reduction; arbitrarily long zero stretches handled

If delta=0, the prefix before appending has H holes and t=H-1. For H>0 the preceding reflected count is tight. Write F(x) for the low-hole polynomial. Then F(x)+x^(H-1)F(1/x)=1+...+x^(H-1), and the prefix subset-sum polynomial is (1+x+...+x^(m-1))(1-(1-x)F(x)). For H=0 the same formula holds with F=0. Divisibility by all pure power-of-two cyclotomic factors up to m forces the previous weights to have exactly the distinct valuations 0,...,i-2: each binomial 1+x^w supplies exactly the one factor Phi_(2^(v2(w)+1)). Appending w=m supplies valuation i-1. Distinct valuations force vertexhood by successively taking the unique smallest-valuation coordinate: every supported partition in a positive representation must have odd multiplicity there, hence >=1; expectation one forces it fixed. Delete that coordinate and iterate. In particular a terminal zero step is impossible for finite index.

Moreover, after the first zero increment at dimension i>=9, every subsequent strictly positive delta<=32 gives a weight 2^j+delta with valuation at most 5, which duplicates a valuation already present. No later zero step can occur. Thus the appended deltas have at most one consecutive block of zeros, of arbitrary positive length, and finitely many positive entries (at most 32).

For each eight-weight base compute masks B,U of sums <=32 with multiplicities in {0,1,2} and unrestricted nonnegative multiplicities respectively. Appended weights exceed 32, so masks never change. The state comprises hole count h, capped number o=min(2, number of odd weights), positive increment list before and after the optional symbolic zero block. The transition delta>=0 is admissible precisely when t=h-delta-1<0 or t is absent from B, by the A+A equivalence; update h to h+delta and o to min(2,o+delta mod 2). The checker permits the symbolic zero block whenever this transition allows it, without needing its length. It may overinclude harmless cases, never exclude real cases. At a terminal positive step if t<0 or t absent from U, no supported partition can have largest multiplicity >=2 (largest >N/3), since the residual after two copies is t. Thus that multiplicity is fixed to one in any positive representation. If o=1, parity likewise fixes the unique odd weight. Each constraint is independent of the weight equality and gives index <=d-1 if finite. We retain only terminal positive steps avoiding both filters.

The standard-library replay enumerates every increasing eight-weight base of total <=287; bit-shift intersection tests all subset-sum collisions, and the sum of the least possible remaining increasing weights gives the only size pruning. Node counts are [1,32,598,8572,97352,738211,1749453,204831,4541]. There are 221 mask pairs, 30 terminal state transitions and 92 raw base/positive-path patterns (symbolic blocks counted once). Every retained pattern normalizes to one of 31 families
    (c_1,c_2,c_3,c_4,16,32,...,T/2,T+e_0,2T+e_1,...,2^(r-1)T+e_(r-1))
where T=2^(d-r), r<=3, or the single nine-weight exception (1,2,4,16,25,33,66,132,264). The normalization is asserted, not guessed: the final four base weights are exact powers of two followed by a suffix of positive deviations; any symbolic gap occurs before all positive deviations. The complete list is the literal FACES dictionary and TRIPLE entry in the checker. The hole parameter equals sum(c)-15+sum(e).

## 3. Uniform modular supporting-face certificates

For the normalized family, T>=64 is a multiple of 16, the total is N=2^r T+h-1, and all middle weights are multiples of 16. Let u be the four low multiplicities and b the r high multiplicities. Put q=sum(2^j b_j), R=h-1-sum(e_j b_j). Necessarily q<=2^r (otherwise the high weights alone exceed N). The residual for low and middle weights is (2^r-q)T+R. Reduce each u_i modulo 16/gcd(c_i,16) to u'_i. Then c.u' congruent to R modulo 16, and when q=2^r also c.u'<=R. We may ignore the residual magnitude condition for q<2^r, obtaining a finite relaxation independent of T. For a proposed face vector a with all four low coefficients nonnegative, a.u cannot decrease below a.u' when lifting back to actual multiplicities. Therefore it suffices to check a.(u',b)>=a.1 for all these finitely many reduced points. Each proposed inequality has zero coefficients on the omitted middle weights, is nonzero, and saturates at the all-one center. It is independent of the positive weight vector, proving index <=d-1 if finite.

The checker verifies 30 integer face vectors on exactly 16,187 reduced points, with no numerical optimization in the proof. In particular for the previously unresolved h=22 core (2,5,8,12) with offsets (5,5), the valid face is
    2u_1+u_2-3b_0-7b_1 >= -7.
This treats the entire family, not only a fixed dimension.

## 4. Two exceptions: explicit short convex representations

The only normalized family not assigned a face certificate is c=(2,3,8,12), e=(11,11), h=32. Its total is 4T+31. On coordinates (2,3,8,12,T+11,2T+11), take three rows
    (3,1,0,0,0,2)
    (0,2,0,2,3,0)
    (0,0,3,1,0,1).
On middle coordinates (16,32,...,T/2), the first row is all zero, the second is zero at 16 and one elsewhere, the third is three at 16 and two elsewhere. The middle masses are respectively 0, T-32 and 2T-16. Each complete row has total 4T+31; column sums are three. They are distinct alternatives, so the all-one center has index <=3, not d>=9.

For the exceptional nine-weight support, use the proper subpartition (1,2,4,16,25,33), total 81. Five distinct rows
    (0,1,1,0,3,0)
    (0,0,0,3,0,1)
    (1,3,0,1,1,1)
    (3,0,1,1,1,1)
    (1,1,3,0,0,2)
all have total 81 and column sums five. Set all remaining coordinates to one in each row. The original center has index <=5. This eliminates the last case.

Thus no finite index k>=9 can occur with N<=2^k+31, proving the theorem. The earlier k=8 estimate remains unchanged. This is a finite additive gain, not a proof of an asymptotic factor or a resolution of the original general least-total problem.

## Exact replay

Run from the problem directory: python3 sims/nearperfect32_agent28.py (no external dependencies). The output is stored alongside this note. All loops are finite, exact integer arithmetic; the symbolic-block and residue arguments establish arbitrary dimension. Independent mathematical review and scoped external priority remain pending.
