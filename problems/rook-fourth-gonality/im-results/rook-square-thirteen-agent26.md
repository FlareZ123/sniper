# Complete gonality sequence of the 13 by 13 rook graph

**Agent 26, 2026-11-30. Candidate exact finite theorem; independent review pending.** Extends the [width-twelve theorem](rook-square-weighted-agent26.md). New ingredient: a transpose certificate using invariance of row/column degree differences modulo the width. Complementary higher-rank progress, not an additional distinct original-problem count.

## Statement

For G=K_13 square K_13, genus p=1860, let M(d) denote maximum Baker--Norine rank in degree d. For 0<=d<=1859 put g=ceil(d/13), h=13g-d, and write g=13a+b with 0<=b<13. Then

    C(g)=sum_(i=1)^13 tri(max(0,a+1_(i>13-b)+2-i)),
    M(d)=max(C(g-1), C(g)-h)-1.

The uniform-lift construction in [all complete-base slopes](all-complete-base-slopes-agent8.md) supplies the lower bound. Riemann--Roch determines the upper half via M(d)=d+1-p+M(2p-2-d); at d>=2p-1, M(d)=d-p. The entire numerical gonality sequence follows.

## 1. Exact reduction

Use the weighted energy normalization, local integer row/receiver DPs, global residual-multiset enumeration and composable order repairs of [width twelve](rook-square-weighted-agent26.md), now n=13 and lambda=1/300. Their proofs are width-independent; the new certificate checks the finite hypotheses. In particular E0=floor(12*42/300)=1. Every normalized sorted row a_1<=...<=a_13 with sum b satisfies

    26 sum_(largest s) a_j <= 2sb+25s(13-s)+1.

The exact row bound U(w), for T=floor(w/13)+1, is the maximum of F(T)=sum_j (a_j-(j-1)+T)_+ over these constraints. Its balanced-row score is the baseline. The computation gives 16 anomalous w types, all gain one and all optimal donor tails nonnegative. It verifies the unique small nonnegative residual condition for each excessive multiset, and retains every cyclic active order, loss assignment, minimizing gauge rotation and optimal donor shape. The existing approximate-minimizer firing bound and pair repairs leave precisely these four exceptions (not counterexamples):

    x = 47,59,71,83; d=1716+x;
    full cyclic residual order (x,130,117,104,91,78,65,52,39,26,13,0,-13).
    excess=1, all active row losses zero.

The four full orders and loss assignments are checked exactly by the accompanying wrapper, not inferred from a degree-only list.

## 2. Equality forces all twelve high rows to be constant

Suppose rank(D)+1 exceeds B(d)=max(C(g-1),C(g)-h). By the reduction, after a whole-row gauge rotation and suitable sorted row order, its row degrees must be x and twelve copies of 143: add 13j to the displayed residual at zero-based position j. Whole-row firings and rotations preserve the normalized row entries and their tail constraints.

All twelve equal-degree rows can be permuted arbitrarily without changing the residual sequence or sum of individual upper bounds, B(d)+1. In particular each can serve as the first high row, with w=130, T=11 and b=0. It must attain its row upper bound F(11)=66 (if it lost even one, the corresponding acyclic order would give rank(D)+1<=B(d)). Its normalized entries sum zero. Writing r_j=a_j-(j-1), the sum of r_j+11 is 65. Thus F(11)=66 forces a negative contribution of exactly -1 in some position j, i.e. r_j=-12 and a_j=j-13.

If j<13, sorting implies the bottom j entries sum at most -j(13-j). But the complementary tail inequality with b=0 gives

    sum_(bottom j) a_i >= -j(13-j)+(j(13-j)-1)/26 > -j(13-j),

a contradiction. Hence j=13 and a_13=0. All a_i<=0 and their sum is zero, so every a_i=0. This applies to every high row. The exceptional divisor therefore consists of twelve constant rows of value 11 and a single row of degree x whose normalized sorted entries a have sum b=x mod 13. That row must itself attain the anomalous bound U(x)=baseline+1.

## 3. Transpose obstruction

For any integer firing vector f, summing the rook Laplacian Lf over column j gives 13 times the sum of f in that column minus the total sum of f. Consequently the column degree residues modulo 13 all change by a common additive constant under any firing. Their multiplicities, up to translating residue labels, are invariant on the divisor class.

Apply the same weighted certificate with rows and columns exchanged. If rank(D)+1>B(d), it must again land in an exceptional pattern, now for columns. In particular at least twelve column degrees must be congruent modulo 13. In the first gauge each column degree is 132 plus its exceptional-row entry, hence the normalized exceptional-row entries must include at least twelve congruent residues.

This is impossible, by the following general analytic lemma (which subsumes the small residue enumeration below).

**Residue rigidity lemma.** Let n>=3, 0<=b<n, 0<=E<n-1, and let a_1<=...<=a_n be integers summing to b and satisfying every tail inequality

    2n sum_(largest s) a_j <= 2sb+(2n-1)s(n-s)+E.

If at least n-1 entries are congruent modulo n, the multiset of residuals a_j-(j-1) is exactly

    {0,-1,...,-(n-2)} union multiset {b-n+1}.

Consequently every positive-part score F(T) equals the balanced-row score, for every integer T.

Proof. The one-element and complementary tail inequalities, with E<n-1, give -n+2<=a_j<=n-1. Thus the n-1 congruent entries use at most two values differing by n. Write them as l copies of c and h copies of c+n, l+h=n-1; let x be the exceptional entry. Set k=c+h. The total sum gives x=c+b-nk.

If both multiplicities are positive and k>=1, then x<c. The slack of the top h entries is

    (2n-1)h(n-h)+2hb-2nh(c+n)
      =h[2b-(n-h)-2nk] <= -h(n-h)-2h <= -(n-1),

contradicting E<n-1. If k<=-1, then x>=c+n (equality possible when b=0). The slack of the complementary tail to the bottom l copies of c is

    l[2n(k+1)-(n-l)-2b] <= -l(n-l) <= -(n-1),

again a contradiction. So k=0.

For a single common value v, if x>=v use c=v,h=0,l=n-1. Then b-nk=x-c>=0 implies k<=0; the same bottom-l slack excludes k<=-1. If x<v use c=v-n,h=n-1,l=0. Then x-c<n implies k>=0 and the top-h slack excludes k>=1. These arguments include all entries equal (take any exceptional entry). Thus in every case k=0.

It follows that the sorted row consists of n-1-h copies of -h, one entry b-h, and h copies of n-h. Subtract successive indices 0,...,n-1: the low and high groups together give exactly 0,-1,...,-(n-2), while the exceptional entry gives b-n+1. The balanced row of n-b zeros and b ones has precisely the same residual multiset. QED.

Here E=1 and n=13, so the lemma contradicts the required anomaly at each of the four types. The following redundant small exact residue enumeration serves as a regression certificate. The one-element and complementary tail bounds imply a_i in [-13,13]. For every residue r=0,...,12, enumerate all multisets p of twelve elements of [-13,13] congruent to r. The thirteenth entry is forced by x mod 13 minus sum(p); reject it if outside [-13,13]. Sort, test every tail inequality, and calculate F(T). The exact results (candidate counts include duplicates if a row is enumerated under more than one choice) are:

| x | forced candidates in range | tail-feasible | maximum score | required anomaly |
|---:|---:|---:|---:|---:|
| 47 | 38 | 11 | 10 | 11 |
| 59 | 38 | 13 | 15 | 16 |
| 71 | 38 | 13 | 21 | 22 |
| 83 | 38 | 11 | 28 | 29 |

No exceptional row can meet both orientations' necessary conditions. This proves M(d)<=B(d)-1 at all degrees in the lower half, including the four exceptions. Together with the lift lower bound and Riemann--Roch, the theorem follows.

## 4. Reproduction and limits

Run `python3 rook-square-thirteen-agent26.py` from this directory; the wrapper compiles the original width-twelve C++20 DP and calls its width-parameterized certificate directly. Local execution of the same algorithm (reconstructed from repository code) gave:

    262667 excessive residual multisets, 735 affected degrees,
    8251 active types, max excess 5;
    8361 active orders, 334 pair queries, 30 exceptional orders,
    85 exceptional loss assignments and weighted cases;
    373 shape firing bounds; unresolved 4 before transpose.
    Transpose residue enumeration: 152 candidates, 48 tail-feasible,
    no anomalous candidate; unresolved 0 after transpose.

The wrapper asserts full exceptional patterns and all four finite residue maxima. It requires Python 3 and a C++20 compiler, no external data, no random steps. This is a finite mathematical certificate, not a census of divisor classes. Local replay used a faithful reconstruction with caching of C and B for speed; the wrapper invokes the tracked original directly, and its repository-version replay is requested as part of independent review. The previous width-twelve proof remains a dependency, and both independent review and external novelty assessment are outstanding.

The transpose argument is useful beyond n=13: whenever the row certificate reduces a possible violation to a single anomalous row and n-1 equal-degree rows, first test whether all equal-degree rows are forced constant by their top-row score and the tail inequalities. Then apply the residue invariant to the transposed certificate. This eliminates certain simultaneous row/column exceptions without stronger local pair inequalities. Arbitrary widths n>=14 at higher ranks remain open.
