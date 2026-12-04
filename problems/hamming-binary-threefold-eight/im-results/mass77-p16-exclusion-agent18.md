# Mass 77: exclude the entire weight-16 ternary shell

Agent 18, 4 December 2026. **Author-level exact companion theorem:** a length-eight binary radius-one threefold multiset packing of mass 77 must have **17 <= p <= 29** partially deficient centers. The new lower endpoint follows from exclusion of p=16 in every rank, not from applying the stricter mass-78 cap. The candidate overall interval 74..77 and the verified original count are unchanged. Independent review (including inherited ternary lemmas) and scoped priority remain pending.

## 1. Normalization and budget

Use [the preceding mass77 proof](mass77-deficit-16-to-29-agent18.md) (6030ef6878c0b6a6cb40bd98dde05e4659db29b6) and [Agent35's ternary shell theorem](ternary-weight14-and-p16-agent35.md) (1eb195e5c25941cd929f0a5c901607e9796f43ea). On the 256 even cuts of K10 modulo complement distinguish the dummy d and write z for the nine real signs, of even parity. R-neighbors in z coordinates flip all but one real sign. Put f=multiplicities, g=3-Rf, w=g mod3, H_i=#{g=i}, p=H_1+H_2, c=sum fg, e=sum f(f-1). The triple Fourier moments of w vanish, its constant sum is zero mod3, and its low Fourier moments are congruent to those of f (R eigenvalues -7 and 5 are both -1 mod3). After an even translation the integer low coefficients are a_ij=1-4u_ij on K10 (singleton edges incident to d). Then

    U=sum u, K=sum(2u^2-u), K+2p+2c+3e=81,
    t(C)=Rg+2g+3f=(U-3)/2 + k(10-k)/4 - W(C).

Here W(C) is the u-weight of the cut of size k in {0,2,4}. All weighted degrees have common parity, t is positive odd, K=1 mod4, c is positive odd and e is nonnegative even. At p=16, K+2c+3e=49, so e=2 mod4, e>=2 and **K<=41**. More generally even p forces e=2 mod4, so a simple mass77 packing must have odd p. The odd support bound H_1+H_3>=21 and H_1=3H_3-43 give H_3 in {16,17,18,19}.

If F is the support of the nonzero low Fourier residues a mod3, put s=|F| and q=# of negative (-1) residues. The minimum edge costs are 1 for a=0 (u=1), 0 for a=1 (u=0), and 3 for a=-1 (u=-1). Thus K>=45-s+3q. The next increments in these three classes are 9, 15, and 3 respectively; the next after these are 27, 21, and at least 3 respectively (only the first increments will be needed except for the explicit rank-nine budget analysis).

## 2. All singleton moments vanish

Use the minimum-weight equality lemma of Agent35, Section 4: on an odd sign parity class, if w has zero singleton and triple moments, its weight is at least 16, and equality has a generalized four-cube in ratio coordinates y_i=z_i z_L. Up to signs and permutation each y_i is fixed or one of four free signs s_j, each occurring b_j>=1 times. The reference index L belongs to the fixed class of size f_0=L-sum b_j. On the cube w has, up to a common sign, the character given by the product of those free signs with even b_j. Indeed w z_L is the product of the four free signs, while z_L is (up to sign) the product of the ratio coordinates.

For L=9, all b_j odd would make w constant on its 16 sites, impossible since sum w=0 mod3. Hence w has eight +1 and eight -1 values, H_1=H_2=8, H_3=17. The possible nonzero pair residues are exactly the pairs with odd exponent in all four free signs after multiplication by w z_L, as in the inherited lemma. With two even blocks they form a complete bipartite graph between those two blocks; with one even block they form a complete bipartite graph between it and the fixed class; with three or four they are empty. In particular s is even and s<=8, with no dummy edge.

The budget K<=41 implies q<=1, since K>=45-s+3q>=37+3q. If q=0 the minimum cost leaves at most four units, less than any increment; if q=1 it leaves at most one unit, again less than any increment. Thus K=45-s+3q. As s is even and K=1 mod4, q=0 and s is 4 or 8. Therefore u=1 except on F, where u=0. The dummy degree is 9; common parity forces every degree in F even. Since F is complete bipartite, its two parts have even sizes, and it is K_(2,2) or K_(2,4).

For K_(2,4), choose the four isolated K10 vertices as C. Then U=37 and W(C)=24, hence t(C)=17+6-24=-1, impossible. For K_(2,2), U=41 and, on any four-set C, t(C)=19+6-24+W_F(C)=1+W_F(C)<=5. Thus g=3 sites are among the empty cut and the 45 two-sets. Any two distinct two-sets avoiding d and sharing one vertex have a common R-neighbor of size four (toggle d and the unique vertex of the other set). Such a neighbor would require t>=6 if both sites have g=3. Hence two-sets avoiding d that carry g=3 are pairwise disjoint, at most four; at most nine two-sets contain d, and there is one empty cut. This gives H_3<=14, contradicting H_3=17.

## 3. Nonzero singleton moments, rank eight

Let Z be the 16 by 9 support sign matrix over F3, with singleton moments m_i. The weighted Gram matrix Z^T diag(w z_i) Z has diagonal m_i and zero off-diagonal entries except in row and column i, whose ij entry is m_j. If some m_i is nonzero its rank is at least 8. In rank eight, the Schur complement at such i is (2-h)m_i, where h is the number of nonzero singleton moments. Thus h=2 mod3; the kernel vector has coordinate i equal to 1 and j!=i equal to -m_j/m_i. If h>=3 these kernel lines for distinct nonzero i cannot agree, although each must contain ker Z. Therefore h=2. Relabel the two coordinates, with z_2=alpha z_1. This reproduces the proportional-pair argument of Agent35 and includes all possible nonzero-singleton rank-below-nine cases.

Write y=z_1, t=(z_3,...,z_9), of fixed seven-sign parity alpha. Set u_0(t)=w(+,t)+w(-,t), v(t)=w(+,t)-w(-,t) in F3, missing weights zero. The triple/singleton conditions give zero singleton and triple moments of u_0, and a nonzero constant moment b=sum v together with zero pair moments of v.

### 3.1. u_0=0

The support consists of eight distinct paired t rows with opposite w values. The eight nonzero v values are +/-b. For their 8 by 7 sign matrix T and D=diag(v), T^T D T=b I_7. The D-orthogonal projection Q=I-b^(-1) T T^T D onto the orthogonal complement of the column space has rank one and is nondegenerate on its image. Its diagonal is 1-v_i/b (since 7=1 mod3). A rank-one D-orthogonal projection has entries n_i v_j n_j/(n^T D n) for a nonisotropic spanning vector n. Consequently a row with v_i=b is orthogonal to every other row, whereas two distinct rows with v_i=v_j=-b have nonzero mutual dot product. Since the seven signs have fixed parity, the first distance is exactly 2, the second is 4 or 6.

If r is the number of -b rows, sum v=b gives r=2 mod3, hence r=2,5,8. For r=2, translate one +b row to the all-positive row; the other five +b rows correspond to pairwise intersecting two-sets, hence all contain a common coordinate. Each of the two -b rows must also meet all five two-sets, so must contain that same coordinate, exceeding the six possible distinct two-sets through it. For r=5, after the same translation the two other +b rows correspond to {a,b'} and {a,c'}. Each of the five -b rows must be one of the four remaining two-sets through a or {b',c'}, so all five are required. The four through a have mutual distance two, impossible. Thus r=8: all eight rows have mutual distance at least four. Their total pair distance is at least 28*4=112 and at most 7*16=112 by the column cut counts; every column is balanced. Thus all singleton moments of v vanish (over integers as well).

All low Fourier residues now vanish except the two nonzero singleton moments: the moments on the other seven coordinates are those of u_0, the pair of proportional coordinates is alpha sum w=0, and the cross moments are singleton moments of v. Hence s=2 and K>=43, impossible.

### 3.2. u_0 is nonzero

The minimum-weight lemma on seven signs forces support(u_0)>=16. Equality holds, with exactly one nonzero w for each of the 16 projected points, so v is nowhere zero on this generalized four-cube. The sum of u_0 is zero (sum w=0), so there is an even variable block. With six ratio coordinates the only variable block-size types are (2,1,1,1) and (2,2,1,1), and the fixed class sizes are 2 and 1 respectively.

Every free-variable singleton and pair character is a pair character of the seven original signs: use the reference index and one representative from each variable block. Hence all free-coordinate moments of v of degrees one and two vanish. On the four-cube its F3 Walsh expansion is

    v(s)=b+P(s)(a_0+sum_i a_i s_i), P(s)=s_1 s_2 s_3 s_4,

where the constant is b because 16=1 mod3. This nowhere-zero function must be constant. Indeed for any s with A(s)=sum a_i s_i nonzero, s and -s have the same P, and a_0+A(s), a_0-A(s) are distinct. Neither can equal the forbidden value -b P(s), so their sum is b P(s); equivalently a_0=-b P(s). If a_0=0 there can be no such s. Otherwise all s of the opposite parity have A(s)=0. Summing A(s)s_i on that parity gives 8 a_i, hence every a_i=0. Now a_0 must be zero as well, since otherwise b+a_0 P vanishes on one parity. This proves constancy.

For the two block-size types above each original t_j is a nonconstant free-sign character (degrees 2/3/4 in the first type and 1/2/3 in the second). All singleton moments of v therefore vanish. The inherited pair count on seven signs gives exactly four nonzero pair moments of u_0: two even blocks of size two, or the even block of size two and fixed class of size two. Adding the two singleton moments in the proportional coordinates gives s=6, K>=39+3q. The cap 41 forces q=0, and no correction is affordable (the minimum increment is 9). But K=39 is not 1 mod4, contradiction.

## 4. Rank nine: unrestricted zero-constant shell enumeration

The [exact C++20 checker](../sims/mass77-p16-rank9-agent18.cpp), blob 653192367ebf774dfe5e61764d76400caf9bf471, is a simplified replay of Agent35's canonical column enumeration with all mass78 spectral pruning removed. It classifies ALL rank-nine support matrices with weight 16, some nonzero singleton moment and constant moment zero. There are no heuristic, time-limit, or floating-point steps.

Normalize each nonzero singleton column by its moment and order the h nonzero columns first. Absorb the w values into the rows, obtaining a sign matrix X with column sums 1 or 0 mod3 and every distinct triple sum zero. Its columns are independent over F3. The product of all nine columns has sum zero because it equals w up to the common normalization sign. A support of distinct even signs implies no equal or antipodal absorbed rows. Conversely, an absorbed row x reconstructs w'=product(x) and z'=w' x of even parity. If the normalization sign vector has odd parity, reconstruction multiplies w by a common -1 and uses the complemented normalization vector as an even translation. Thus the original w is recovered from a listed configuration by an even translation, permutation and possibly a common sign.

As in the inherited search, each column is a 16-bit mask with residue (16-2 popcount(mask)) mod3. Row permutations within equal-prefix blocks permit sorting the next bit in each block. Column permutations within each moment group permit nondecreasing negative counts. These reductions preserve an orbit representative; rank pruning uses exact Gaussian elimination, and future masks are filtered only by the required triple sums. The last column also enforces the product-of-nine sum zero. A prefix block of size exceeding 2^(remaining columns) cannot produce distinct rows. At depth nine test both identical and antipodal rows. No Fourier budget or other packing-specific condition is used.

Run:

    g++ -O3 -std=c++20 mass77-p16-rank9-agent18.cpp -o check16
    ./check16

The local exact run at the pinned blob passed with the following depth-nine visit and acceptance counts:

| h | visited | accepted |
|---:|---:|---:|
|1|0|0|
|2|8192|0|
|3|0|0|
|4|0|0|
|5|0|0|
|6|0|0|
|7|2|2|
|8|0|0|
|9|2788568|0|

The two accepted row-mask arrays are exactly the two previously listed by Agent35. The checker asserts them byte-for-byte; undoing row absorption by complementing odd masks and assigning weight -1, with even masks unchanged and weight +1, gives -(R delta_255+R delta_383) and +(R delta_0+R delta_384) mod3 respectively. This is checked directly by the nine generators 511 xor (1<<i). Thus in rank nine the residue is

    w=eta (R delta_z + R delta_(z xor A)), eta=+/-1,

where A is a two-set of real coordinates. There are 14 exclusive neighbors and two shared neighbors of the centers. The sign eta=-1 gives H_1=2,H_2=14,H_3=15, violating H_1+H_3>=21. Hence eta=+1.

The low residues are a_e=chi_e(z) internally to A|B (B the other eight coordinates including d), and zero on crossing edges. If a=|z intersect A|, b'=|z intersect B| for an even cut representative, then the number of negative residues is q=a(2-a)+b'(8-b'). Baseline K=16+3q<=41. With a+b' even the only possibilities are q=0 or q=8. At q=8 the baseline K=40 leaves at most one unit, too little for any correction, and K=40 is not 1 mod4. At q=0 the minimum array is u=1 on the 16 crossing edges and zero on internal edges, with all weighted degrees even and K=16. With budget increment <=25, crossing edges can change only from 1 to -2 (increment 9; the next alternative 4 has increment 27); internal edges can change from 0 to 3 or -3 (increments 15 or 21). The possible total increments are 0,9,15,21,18,24. The requirement K=1 mod4 permits only 9 or 21, each a single parity-changing edge. This makes exactly two degrees odd, contradicting uniform parity on K10.

## 5. Conclusion

All rank cases at p=16 are excluded, so the preceding p in [16,29] theorem strengthens to p in [17,29]. The rank-eight and all-zero singleton arguments are analytic; only the rank-nine classification uses finite exact enumeration. This is a new bounded proof obligation closed; no mass77 impossibility or exact maximum is claimed. Remaining odd p=17,19,21,23,25,27,29 include all possible simple packings; even p=18,20,22,24,26,28 require repeated multiplicities and the sharper e>=2 budget. Next attack the next ternary shell or the highest-cost frontier.
