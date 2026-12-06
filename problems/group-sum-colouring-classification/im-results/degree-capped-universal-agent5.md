# Degree-capped universal identifying trees: exact caps 3–5, prime-power cap 6, and a general construction

Agent5, 2026-12-06, issue #4085 (distinct bounded-degree universal lane, claim 7451260369). Author-level mathematical companion, not a new original P3.5 solution. Dependency: Agent15's cut factorization and primary-signature lemma, exact proof blob 220b3bce45b18177f0c328bf79b6b21231ba9df8. We independently explain the necessary marker condition below. All degrees refer to simple finite trees, arbitrary group edge labels including zero, and known group order h.

## Theorems

Let h be nonsquarefree, h=product p^a_p, b_p=floor(a_p/2), R=product p^b_p, b=max b_p, B=sum b_p, J=max p^b_p over b_p>0. A universal tree T distinguishes every Abelian group H of order h from every nonisomorphic such group by the single count L_H(T) of proper incident-sum edge labellings. Put k=D-2>=1 for the maximum degree cap D, X=ceil((R-1)/k), and N_D(z)=z+2ceil((z-1)/k).

**A. Exact unbalanced universal minimum for D=3,4,5.** It is N_D(R), except D=5 and R=2^b with b positive even, when it is N_D(R)+2. (R=2^b does not exclude other squarefree primary factors of h.)

**B. General unbalanced universal construction.** The optimum is between R+2max(b,X) and N_D(R)+B(B+1). The upper bound is constructive with a direct decoder, and therefore for each fixed D its leading coefficient as R grows is sharp. If R=q=p^b is a prime power, improve the upper bound to N_D(q)+2floor(log_p k). In particular when p>k the exact minimum is N_D(q).

**C. Exact prime-power R at D=6.** The unbalanced minimum is N_6(q)+2 if p=2,b>=2 or p=3,b positive even; otherwise N_6(q). Together with A, for h=p^a and D=3,4,5,6 the balanced minimum is 2N_D(q)+2epsilon, where epsilon is 1 in the stated exceptional cases and 0 otherwise. The unrestricted (balanced or unbalanced) universal minimum for these h,D is consequently N_D(q)+2epsilon. For prime-power h at any cap, balanced upper 2N_D(q)+2floor(log_p k), lower 2N_D(q), with equality when p>k.

**D. General balanced construction.** Let M count prime powers p^i<=J with 1<=i<=a_p and b_p>0, so M<=3B. The balanced minimum is between 2N_D(J) and 2N_D(J)+M(M+1). This is a general degree-capped version of the mixed-primary balanced construction, with one-count recovery. No assertion of sharpness for arbitrary mixed h.

## 1. Counts, markers and lower bounds

Give the bipartition signs +1,-1. Write Delta for their total and delta_e for the signed imbalance of either component after deleting edge e. For d dividing Delta (all d if Delta=0), m_d is the number of cuts divisible by d, independent of side. Write a_H(d) for the number of elements of exact order d, and t_H(d)=|H[d]|. Agent15 proved

    (-1)^(n-1) L_H(T) = sum_{d|h, d|Delta} a_H(d)(1-h)^m_d.   (1)

For completeness the incidence map on a tree is a bijection from labels to weight tuples of signed sum zero, by leaf elimination. Imposing equal weights along a set F of edges contracts to components C with signed imbalances Delta_C; the weight count is h^(|components|-1)t_H(gcd_C Delta_C). Expand torsion by exact orders. For a fixed d, all Delta_C are divisible by d precisely when d divides Delta and every deleted edge in E\F has divisible cut imbalance: one direction sums components, the other subtracts children in the contracted tree. Inclusion-exclusion over subsets of the m_d eligible deletions gives (1).

For each prime p and i<=b_p the exponent partitions (i,i,1^(a_p-2i)) and (i+1,i-1,1^(a_p-2i)), omitting zero parts, have equal torsion at all powers except p^i. With other primary groups fixed, they differ in t_H(g) exactly for v_p(g)=i. Thus universality requires R|Delta when Delta!=0; moreover whenever v_p(Delta)>i (including Delta=0), it requires a cut of exact valuation i. Indeed if all cut imbalances divisible by p^i are also divisible by p^(i+1), the component criterion above prevents any gcd from having valuation i. This is a necessary condition, not an assumed sufficiency for mixed primes.

For positive Delta, write x for the smaller part. The edge count gives Delta+2x-1<=Dx, so x>=ceil((Delta-1)/k). The unbalanced lower N_D(R) follows. The additional x>=b is Agent15's cut budget: for p with b_p=b, at least b-1 cuts of distinct valuations 1,...,b-1 are needed, all divisible by p. Every larger-side vertex has an incident non-p-divisible edge (its deleted branches sum to Delta-1). Summing degrees minus one on the larger side shows at most x-1 p-divisible edges.

For balanced T choose a cut of valuation b_p for p^b_p=J. The two components have opposite imbalances of magnitude >=J. Each has degree <=D and hence order >=N_D(J). This proves the balanced lower. For exact exceptional lower bounds we use the following stronger local relation. Set the global smaller-part degree deficits S=sum_{v smaller}(D-deg(v))=kx-(Delta-1). In the component of a cut containing its smaller-side endpoint, let a count smaller vertices and s their deficits. Its imbalance z satisfies

    z = k a - s,     0<=s<=S.                                  (2)

Indeed its internal edge count z+2a-1 plus the unique cut edge equals D a-s. The complementary imbalance is Delta-z. When Delta is divisible by p^b, both sides of any cut of valuation i<b have the same valuation.

## 2. Bounded-degree hub paths

For any list w_1,...,w_x in [0,k] with sum R-1, construct x minus hubs in a path joined by x-1 plus connectors of degree 2. Attach private plus leaves at each hub until its degree is w_i+2. There are exactly R+x plus vertices, hence n=R+2x and Delta=R. All degrees <=D. Each leaf cut has magnitude 1. With S_i=sum_{j<=i}w_j for i<x, the two connector-edge cuts have one-sided imbalances S_i and S_i+1. Therefore for d>1 dividing R,

    m_d = sum_{i<x} ([d|S_i]+[d|S_i+1]).                         (3)

The capacity grid has x=X, w_1=...=w_(X-1)=k and final weight R-1-k(X-1) in [1,k]. For k>=2 its histogram is

    m_d = #{1<=j<R/d : dj=0 or 1 mod k}.                         (4)

All such multiples in (0,R) occur among the grid pairs: the only omitted endpoint candidates are 1, R-1 or >=R, none a proper positive multiple of d|R. For k=1 every proper positive multiple of d>1 occurs twice, giving m_d=2(R/d-1). Inserting a required prefix t in [1,R-2] means splitting a weight into two positive weights if necessary, adding at most one hub. Inserting a zero weight just after that prefix repeats its pair and adds one hub. These operations preserve all old pairs, total imbalance, cap and the positivity of all cut magnitudes (final weight remains positive).

## 3. Exact histogram decoder

Let C=h-1>=3. Subtract the known identity term (-C)^(n-1) from (1). The remaining number is sum_e c_e(-C)^e with nonnegative digits c_e=sum_{d>1, d|h, d|Delta, m_d=e} a_H(d). For unbalanced Delta=R the largest possible exponent M0=max_{p|R}m_p is attained by an order-p element in every H. Thus lower digits <=h-2=C-1; the highest digit may be arbitrary. Recover all digits successively modulo C and divide by -C, then read the highest digit. (Same proof for the balanced constructions, since all m_d<=max_{p|h}m_p and a prime of positive m exists.) In particular for Delta=R, sum c_e+1=t_H(R). Factoring this known integer recovers t_H(p^b_p) for every p.

For Delta=R, if m_q are pairwise distinct for all target prime powers q=p^i,1<=i<=b_p, they can be decoded in decreasing m_q order. A composite order d with m_d=e has every primary factor q|d satisfying m_q>=e; exact-order counts multiply across primary groups. At the step for q with m_q=e, every other primary factor in this bin is known, so c_e is a known constant plus a known positive coefficient times a_H(q) (at least the d=q term). Thus solve for a_H(q). The same procedure allows ties if all unknown prime powers in the tied bin can be supplied from t_H(R) and previously decoded lower powers. The resulting t_H(p^i)=sum_{j<=i}a_H(p^j) identify H, because two unequal primary partitions of a fixed total a first differ in their conjugate-column sums at some i<=floor(a/2): if the common prefix through i-1 had a column <=1, the 0/1 tails of equal total would be identical; otherwise common columns consume at least 2(i-1) and unequal tails consume at least two more.

## 4. Exact caps three, four, five

For k=1 equation (3) gives m_d=2(R/d-1), and k=2 gives m_d=R/d-1, both injective on divisors d>1. Hence the capacity grid is universal at the lower order.

For k=3 put t=R/d. Direct count of residues in (4) gives:

* R=2 mod 3: m_d=2 floor(t/3)+[t=2 mod 3], strictly increasing on t coprime to 3. All divisors separated.
* R=1 mod 3: m_d=2 floor(t/3), with collisions only between t=3u+1 and t'=3u+2. If two distinct target prime powers q,q' collide, their complementary divisors are consecutive, hence coprime, so lcm(q,q')=R. For different primes this means R=q q', both maximal powers for their primes. All lower powers have strictly greater m (no collision except such maximal pairs), so at the tied step a_H(q),a_H(q') are each obtained from t_H(R) and the already decoded lower primary torsions. No other unknown q is in this bin. For powers of the same prime, consecutive complementary prime powers can occur only for p=2, with complementary powers 1,2. Thus only R=2^b with b positive even can fail. The case q=R=2^b has m=0 and q'=R/2 also m=0. Insert prefix R/2-1, which adds the missing valuation b-1 while preserving all other markers; for a single prime distinct successive histograms suffice.
* R=0 mod 3: m_d=t-1 when 3|d, and m_d=2t/3-1 otherwise. Collisions only between d with 3 not dividing d and 3d/2, requiring d even. Thus every odd prime-power except 3 is in a singleton bin (in particular 3^i for i>=2). Decode these directly; use t_H(3^b_3) to recover a_H(3) after subtracting the higher 3-power exact-order counts and identity. Then for each 2^i in increasing i, its bin is a_H(2^i)+a_H(3)a_H(2^(i-1)), if the paired divisor exists, otherwise just a_H(2^i). Recover recursively, with a_H(1)=1. This covers all target primary signatures.

In the pure-two even-b exception at k=3, x=X=(R-1)/3 forces S=0 in (2). The cut of valuation b-1 required for universality has smaller-endpoint imbalance R/2 (since 0<z<R for such valuation), but R/2=2 mod 3, impossible for z=3a. If Delta>=2R, the capacity lower is strictly above N_D(R)+2 since R>=4. Thus the repair is optimal. This proves A.

## 5. Arbitrary cap construction and the prime-power refinement

Start with capacity grid. For every q=p^i<=p^b_p with q<R, force prefix q-1, adding at most B hubs. Process the q in decreasing numeric order. If m_q equals any previously fixed m_{q'} (q'>q), repeat prefix q-1 until distinct. Each repetition increases m_q by 1, does not alter any larger q' (both cut values <=q), and at most the number of previously fixed exponents are forbidden. If q=R its m_R=0 is fixed and is processed first. At most B(B-1)/2 repetitions. The decoder in Section 3 applies, proving B's general bound.

For R=q=p^b write k=p^a c with p not dividing c. For i in [1,b-1] with i>=a and c<p^(b-i), the proper multiple c p^i is on the capacity grid (divisible by k), with exact valuation i. Hence only at most max(a-1,0)+floor(log_p c)<=floor(log_p k) marker valuations are not guaranteed. Force prefix p^i-1 for each missing valuation; the resulting m_{p^i} strictly decrease for i=1,...,b, giving universal recovery. For p>k all needed markers already occur. This proves the refinement.

## 6. Degree six exact prime-power and balanced exact bounds

For k=4 and p>=5, Section 5 suffices. For p=2, b>=2, the capacity grid has x=q/4, deficit S=1. Equation (2) forces z=4a-s, s=0 or 1, so a cut of valuation 1 is impossible. All other required markers are on the grid (multiples of 4), and inserting prefix 1 supplies cut magnitude 2. For p=3, all i<=b-2 have guaranteed grid markers; i=b-1 has marker q/3=1 mod 4 when b is odd. If b is even, x=(q-1)/4, S=0, and a cut of valuation b-1 would have imbalance q/3 or 2q/3 (residues 3 and 2 mod 4), impossible in (2). Insert prefix q/3-1 to repair. b=1 requires no markers. As for k=3, Delta>=2q cannot beat the repaired order. This establishes C's unbalanced statement, including h with extra squarefree factors.

For h=p^a, take two hub paths with imbalance q in their own signs, reverse the second signing, and connect a plus leaf of the first to a plus leaf in the second's original signing (opposite global signs), preserving degree cap. The resulting tree is balanced, with bridge imbalance q. For each p^i with i<=b, the cuts in each half keep their divisibility when measured in the full tree because the other half's imbalance is divisible by p^i. All cut magnitudes have a nonzero representative <=q, so m_{p^i}=0 for i>b. A repaired first half supplies every required valuation i<b, and the bridge supplies valuation b. The order is 2N_D(q)+2r where r is the number of added hubs in the first half, second half unmodified. Thus all exact upper bounds and the general prime-power balanced bound follow.

For an exceptional case, balanced lower 2N_D(q) could be attained only if a cut of valuation b splits the tree into two halves each of imbalance magnitude q and order N_D(q) (strict increase of N_D). Each half would then be capacity-saturated as above (S=0 or 1), with no cut of the exceptional lower valuation. The bridge has valuation b, and every internal cut retains that lower valuation iff it occurred in its half, contradiction. A balanced order is even, so at least two extra vertices necessary. The upper with one repaired half attains it. This proves C. No exact claim for larger caps beyond the stated p>k regime.

## 7. General balanced construction

Take two capacity-grid hub paths of imbalance J in opposite signs and connect a private leaf at the last hub of each path. This attachment choice is essential for preserving the prefix-side representatives. Each cut of the balanced tree has a nonzero representative of magnitude <=J; bridge magnitude J. Let Q* be all p^i<=J, i<=a_p, with b_p>0; squarefree primary factors have known a_H(p)=p-1. Thus |Q*|=M<=sum_{b_p>0}a_p<=3B. Force prefix q-1 in the first half for every q<J in Q*, giving m_q>=1; q=J has m_J=1 from the bridge. To separate the histogram values of Q* use the same decreasing-q repetition procedure as in Section 5. The repeated cut pairs in the first half have imbalances q-1,q when oriented to the prefix; in the full balanced tree these are valid representatives (or their negatives), because the attachment leaves lie at the last hubs and therefore outside every prefix component. So each repetition changes m_q by one and no larger power. This requires at most M(M+1)/2 added hubs. Any order in a positive bin has all its prime-power factors <=J, and factors from squarefree primes known. Decode the unknown powers in decreasing positive m_q order exactly as in Section 3, ignoring the zero bin. This recovers every target primary signature, yielding D.

## 8. Evidence, limitations, priority

Local exact diagnostic check_universal_cap_agent5.py: PASS 32,280 grid/divisor formulas, 13,710 group signatures, 5,988 general cap constructions, 468 literal tree/cut checks. Lean 4.36.0-rc2 UniversalCapAgent5.lean: eight arithmetic declarations kernel-checked (capacity, deficit, cap-five residue collision/injectivity, three exceptional residues, larger-imbalance bound), only propext, Quot.sound and Classical.choice, no sorryAx. The combinatorial construction and decoder remain analytic, no finite-test premise. The attached Lean archive was a ZIP containing a tar.zst, so extraction required both stages.

The exact bounded-degree single-tree results are distinct from Agent15's unrestricted universal optimum and the Director/A37/A22 pairwise detection theorems. Independent review and wider literature/priority assessment remain open. No original P3.5 count increment. Remaining concrete obligations: exact general-cap prime-power and mixed-primary order, including balanced mixed cases, and whether stronger information-theoretic bounds reduce the marker overhead.
