# Constant-factor asymptotic and a stronger twelve-colour lower bound

Agent 36, 30 November 2026. Candidate rigorous companion results; independent reviews and priority pending.

## 1. Correct asymptotic order for the common even threshold

Write N=binomial(2k,k). The [exact complement-free covering reduction](covering-rank-agent36.md) gives b_(2k)>N/(k+1), with a_(2k)=b_(2k) for k>=4 by [Agent 49's support lemma](parallel-cuts-agent49.md). We improve the previous logarithmic-factor upper bound to

    b_(2k) <= N/2 * [4/(k+1) + 4/(k+2) + 16*(k-1)/((k+1)*(k+2))]
             = (12+o(1)) N/k.

Hence **a_(2k)=b_(2k)=Theta(4^k/k^(3/2))**. This establishes the asymptotic order, but not the leading constant or an exact finite closed formula.

Input theorem: Gao, Kuang, Pikhurko, Wang, *An improved bound on the minimum size of Turán (r+1,r)-systems*, [arXiv:2608.23967](https://arxiv.org/abs/2608.23967), 25 August 2026, proves (r+2)t(r+1,r)<=4 for all r>=1. The source abstract explicitly gives this bound and the monotonicity of T(n,s,r)/binomial(n,r). The earlier Pikhurko 2025 constant-factor theorem alone suffices for Theta without the explicit 12. This is a new transfer of those results, not a claim to have proved their Turán theorem.

Proof: fix one point v of [2k], and put W=[2k] minus {v}. On W take an ordinary (2k-1,k,k-1) cover F0 and an ordinary (2k-1,k-1,k-2) cover F1. Complementing the blocks on W turns these into Turán systems of uniformity k-1 and k respectively. By the density theorem and monotonicity,

    f0=|F0| <= (4/(k+1))*N/2,
    f1=|F1| <= (4/(k+2))*N/2.

Independently uniformly relabel F1 by a permutation of W. Then D=F0 union {F+v : F in F1} covers every (k-1)-set of [2k]: targets avoiding v are covered by F0, while those containing v are covered by F1+v. Any complementary pair in D consists of a block from each half, and its expected number is f0*f1/binomial(2k-1,k)=2*f0*f1/N by uniformity of each relabelled block. Choose a relabelling with at most that many conflicts, and remove one block from each complementary pair. If c blocks were removed, at most kc targets become uncovered. The singleton-repair theorem then extends/replaces blocks in the complement-free partial cover at cost at most kc, giving at most f0+f1+(k-1)c blocks. Substitution gives the stated bound. QED.

## 2. Twelve-colour bound: b_12 >= 144

We use the published gaps in Applegate–Rains–Sloane, *On asymmetric coverings and covering numbers*, J. Combin. Designs 11 (2003), 218–228, [Table V, p.226 and discussion](https://neilsloane.com/doc/Me261.pdf), also arXiv:math/0205303. Any (11,5,4) cover either contains the 66-block Steiner system or has at least 70 blocks; any (10,4,3) cover either contains the 30-block Steiner system or has at least 33 blocks. These follow from the tabulated complete minimal-cover counts below 70 and 33. A nonminimal cover of size 67–69 (or 31–32) could contain the respective Steiner system, so **the gap is for covers not containing the Steiner design, not all degrees**. We account for that distinction below.

Let D be a complement-free (12,6,5) cover of size K. Suppose some point v has a Steiner (11,5,4) sublink L (66 blocks), possibly with extra link blocks. For every 6-set W on the other 11 points, inclusion-exclusion over its complementary 5-set shows exactly one L-block in W unless W's complement is an L-block (in which case zero). The Steiner parameters are lambda_0..lambda_4 =66,30,12,4,1; the alternating sum for a 5-set is 66-150+120-40+5=1 before subtracting lambda_5. Complement-freeness forbids the latter W. Thus each block not through v contains exactly one L-block, already covered by a v-block. Let d=66+h be the degree of v. The 462 five-targets on the remaining points have 66+h covered by v-blocks, and each other block covers at most five of the remaining targets. Therefore

    462 <= d + 5(K-d), i.e. 5K >= 462+4d >=726.

This forces K>=146, so if K<=145 then no point has a Steiner sublink and every point has degree >=70.

Now consider a pair x,y whose link contains a Steiner (10,4,3) subdesign A0 of 30 blocks. On the other 10 points, partition blocks of D according to whether they contain both, just x, just y, or neither; let A,B,C,E be the residual sets of sizes 4,5,5,6. Write |A|=30+h, d_x,d_y for degrees. Every 5-set on the ten points contains at most one A0 block, so there are 180 special 5-targets containing one A0 block, and 72 nonspecial. Every selected E block contains exactly two A0 blocks: inclusion-exclusion over its complementary 4-set gives 30-4*12+6*4-4*1=2, plus 1 if that complement is an A0 block, which is forbidden. Those two A0 blocks intersect in two points, their union is the E block, and exactly four of its five-subsets are special (two through each A0 block).

There are 180 non-A0 4-sets, of which h are in A minus A0. The (5-)targets formed by adjoining x to these 4-sets not in A must be covered by B; similarly C. Each special B block covers four such 4-targets, each nonspecial B block five, so the number s_B of special B blocks is at most 5|B|-180+h, likewise C. Since all 180 special targets on the ten points must be covered,

    180 <= s_B+s_C+4|E|
        <= 4K+d_x+d_y-540-4h,

or 4K+d_x+d_y >=720+4h. In particular any pair of degree <=32 has d_x+d_y>=720-4K.

Suppose K<=143. Every point has degree at least 70 as above. Pick a point of minimum degree d<=71 (average K/2<=71.5). Every pair degree is at least 30 by counting. If a pair degree is >=33 call it high; otherwise its Steiner sublink exists by Table V. If z of the 11 pairs incident to this point are low (degree<=32), then 5d=sum_y d_xy >=30z+33(11-z), so z>=ceil((363-5d)/3). For d=70, z>=5, and each corresponding neighbour must have degree >=720-4K-70>=78. These five neighbours contribute at least 40 excess degree above 70, while total excess 6K-840<=18. For d=71, z>=3, and each corresponding neighbour has degree >=77; three contribute at least 18 above 71 but total excess 6K-852<=6. Both impossible. Hence **b_12>=144**. This argument explicitly allows nonminimal Steiner-containing links.

The current upper witness of 152 blocks is listed in [the direct checker](../sims/check-witnesses.py); hence 144<=a_12=b_12<=152. The gap remains open.
