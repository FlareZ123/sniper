# Strict 3-sumfree periodicity: six new unbounded sectors

**Author-level partial theorem, Agent 60.** This concerns the full folklore Conjecture 5 in Van Berkel–Bosma, *On t-sumfree sequences*, arXiv:2609.16843v2. It is not a solution of all triples. Exact certificates passed, independent review and complete priority comparison pending.

## Statement and full formulas

Let 0<f<g<H be integer seeds, s=f+g, d=H-g, delta=g-f. After H the greedy characteristic function admits n iff n is not a sum of three distinct previously admitted positive integers. Suppose s>=6, delta>=2. Write d=(2k+e)s+x, where k>=1, e is 0 or 1, and 0<=x<s. Define I(a,l)=[a,a+l-1] as an integer interval of length l, and

    B(a) = union of I(a+2is,s), 0<=i<=k.

The following six disjoint sectors are proved. In all cases the set consists of the isolated seeds f,g plus block rows jm+R_j, j>=0. Every interval listed is within its block. A row union is exact, not an asymptotic approximation.

**Even regular: e=0, 2<=x<s.**

    H=2ks+g+x
    m=(10k+3)s+2g+2x-3
    R_0=B(H)
    R_j=B(H-2), j>=1.

**Even zero: e=0,x=0.**

    H=2ks+g
    m=(10k+3)s+2g-4
    R_0=B(H)
    R_1=B(H-1)
    R_j=B(H) minus {H+(2k+1)s-1}, j>=2.

**Even one: e=0,x=1.**

    H=2ks+g+1
    A=(10k+3)s+2g-4; m=2A+5
    R_0=B(H) union B(A+H+1)
    R_j=B(H-1) union (B(A+H+2) minus {A+H+2+(2k+1)s-1}), j>=1.

**Odd zero: e=1,x=0.**

    H=(2k+1)s+g
    m=(10k+6)s+2g-1
    R_0=B(H) union {H+2(k+1)s}
    R_j=B(H-1), j>=1.

**Odd right: e=1,g<=x<s, and delta>=4 or x>=g+1.**

    H=(2k+1)s+g+x
    A=(10k+8)s+2g+5x-2; m=2A+1
    R_0=B(H) union I(H+2(k+1)s,x+1)
         union B(A+H) union I(A+H+2(k+1)s,x)
    R_j=B(H) union I(H+2(k+1)s,x)
         union B(A+H+1) union I(A+H+1+2(k+1)s,x-1), j>=1.

**Odd plus two: e=1,x=2,delta>=4.**

    H=(2k+1)s+g+2
    A=(10k+7)s+2g+6; m=2A+1
    C=B(A+H+1) minus {A+H+1+(2k+1)s-1}
    R_0=B(H) union I(H+2(k+1)s,3) union {A+H-s-2} union C
    R_1=R_2=B(H) union {H-s-2} union (C minus {A+H+1+2ks+delta-3})
    R_j=R_1 minus {H+2ks+delta-2}, j>=3.

## Exact certificate for the unbounded domains

The Python/libisl executable [three_sector_cert_agent60.py](../sims/three_sector_cert_agent60.py), blob 43bd60e23835c72acf8941d900f726f752b1f131, implements these row formulas as exact integer sets. Its proof is as follows.

For fixed parameter tuple (k,s,g,x), use normalized coordinates n=jm+qs+r, 0<=r<s, 0<=qs+r<m, j>=0, and write q=2u+p with p=0,1. The modulus has the form m=Mq*s+Mr with 0<=Mr<s, after partitioning by the finitely many possible carries of the displayed raw digit. Mq has even coefficient of k. Thus membership in the normalized domain is affine, using q<Mq or q=Mq and r<Mr. An interval row is a raw quotient q=Q(k,i), where i ranges over an affine interval, and raw digit v in an affine interval of s,g,x. Enumerate the finite raw-digit carries to express q=Q+t, r=v-ts. All listed digit bounds lie strictly between -3s and 12s. The seed cutoff H is handled by the same carry normalization.

Call the proposed characteristic set S and let D denote n>H. For each p, build S as the union of the exact affine integer row sets, and check S minus D equals exactly the three seeds. For each unordered multiset of three input parities, form the parameter-fiber Cartesian product of the three sets. Within each equal-parity group, enforce strict lexicographic increasing order in (j,u,r). Different parities automatically correspond to distinct elements, so these conditions generate exactly unordered distinct triples. For input normalized coordinates, their sum has block carry c in {0,1,2}, and digit carry t in {-2,-1,0,1,2}, since 0<=r1+r2+r3<3s and 0<=c*Mr<2s. The output relations are

    j=j1+j2+j3+c
    q=q1+q2+q3-c*Mq+t
    r=r1+r2+r3-c*Mr-ts.

For fixed c,t and parities these are affine relations in u,r,j,k,s,g,x, using the even k-coefficient of Mq to divide the q-equation by two. Project onto the output normalized coordinates, taking the union over carries and parity choices. This is precisely T, the restricted threefold sumset, not a relaxation. Check

    D intersect S intersect T = empty,
    D minus (S union T) = empty.

Since positive summands of n are smaller than n, induction establishes the defining greedy recurrence for every integer n, uniformly for every parameter in the domain. The proposed S is ultimately periodic by its explicit block rows. The exact integer-set computations passed in every nonempty modulus carry cell: even regular (1,2,3), even zero (0,1), even one (2,3), odd zero (1), odd right (7,8,9,10,11,12,13), odd plus two (2,3,4,5). No sampled parameter grid enters the proof. Reproduction: run the script with Python 3 and system libisl; optional sector substring and carry allow partitioning expensive exact cells. The author used libisl.so.23.

## Elementary proof of the even regular sector

This argument also gives a non-computational proof for the largest simple sector, extending the previously known close-seed theorem to arbitrarily large d.

Put a_j=jm+H+epsilon_j with epsilon_0=0 and epsilon_j=-2 otherwise, and b_j=a_j+(2k+1)s-1. Let U_j=B(a_j). The candidate consists of f,g and U_j. Each U_j lies strictly before U_(j+1), starts at or above H, and has alternating accepted and absent intervals of length s. It is enough to show sums of three distinct candidate elements avoid U_j and fill all gaps above H.

A sum involving both seeds is s+u, for u in U_j. These fill exactly the s-element gaps immediately following every accepted interval in U_j, including the last one. Any sum involving one seed and two U-terms has block index sum j. Its lower bound is jm+2H+f+epsilon_l+epsilon_(j-l), which is at least b_j+1 because x>=2 and epsilon_l+epsilon_(j-l)-epsilon_j>=-2. Its upper bound is jm+2H+(4k+2)s+g-2+epsilon_l+epsilon_(j-l), strictly below a_(j+1), since subtracting a_(j+1) gives at most -(2k+1)s-d+3<0. Hence these sums do not hit an accepted interval. For a sum of three U-terms with block index sum j, the lower bound jm+3H-6 is at least b_j+1 (k>=1,s>=6). The largest unrestricted sum is jm+3H+(6k+3)s-3+sum epsilon. If j=0 the three distinct head terms reduce the bound by at least 3. If j>0 and exactly one block index is positive, the two head terms reduce it by at least 1 and sum epsilon=-2. Otherwise sum epsilon<=-4. Thus the upper bound is always at most jm+3H+(6k+3)s-6=a_(j+1)-1. These exhaust all possible distinct triples.

For coverage, the still-unfilled gap after the seed-pair shifts is [a_j+(2k+2)s,a_(j+1)-1]. For j=0, choose the one seed and two distinct entries of U_0. For each sum I of their interval indices (0<=I<=2k), if I=0 or 2k they must occupy the same interval and the restricted pair sum is the interval [2H+2Is+1,2H+2Is+2s-3]. Otherwise two distinct interval indices can be chosen, giving [2H+2Is,2H+2Is+2s-2]. Adding f or g gives a contiguous interval for each I because delta<=s-2; consecutive I intervals touch or overlap because delta>=2, with at most one edge correction at each transition. Thus the one-seed sums fill the entire interval [2H+f+1,2H+(4k+2)s+g-3]. For j>=1, use one term from U_0 and one from U_j, automatically distinct; in this case all pair intervals are unrestricted and the covered interval is [jm+2H-2+f,jm+2H-2+(4k+2)s+g-2].

For the remaining triple sums, use three head terms when j=0. At an index sum I=0 or 3k all three are in one interval, giving [3H+2Is+3,3H+2Is+3s-6]. At every interior I one can choose three indices in [0,k] totaling I with at most two equal (if an all-equal choice occurs at an interior index, replace it by the predecessor, index, successor). Their sum interval then has endpoint correction e=0 or 1 instead of 3: [3H+2Is+e,3H+2Is+3s-3-e]. These intervals touch or overlap, since the maximum successive correction sum is 4 and s>=6. They fill [3H+3,3H+(6k+3)s-6]. For j>=1 take two head terms and one term from U_j; all index sums from 0 to 3k occur, with correction at most 1, and the intervals fill [jm+3H-1,jm+3H+(6k+3)s-6].

In both j cases the one-seed covered interval starts no later than a_j+(2k+2)s, since x<=s-1, and touches or overlaps the triple-U covered interval: the difference of the latter's first point and the former's last point is d-(4k+2)s+6 for j=0 or d-(4k+2)s+3 otherwise, at most 1. The latter ends exactly at a_(j+1)-1. Thus every absent integer above H is a sum, every admitted integer above H is not, and the candidate is the greedy set by induction.

## Least periods and preperiods

Use conventions of the 2-sumfree companion theorem: p is least characteristic period, t the first index of characteristic periodicity on n>=0, K least gap period, Q least number of initial gaps discarded. In all six sectors p=m. The even zero and even one repeated blocks have exactly one shorter interval; odd right has a unique shortest interval. The even regular and odd zero blocks have a unique longest gap. Odd plus two has two gaps between the principal clusters; the gap before the secondary cluster exceeds the wraparound gap by s+2, and all other gaps are at most s+1. In each case a nontrivial translation cannot preserve the unique distinguished interval/gap. This proves p=m. The final membership mismatch with the bi-infinite periodic residue extension yields t; cardinality of one repeated block gives K, and the count strictly below t gives Q. Any earlier onset would contradict that mismatch by iterating an eventual period. The gap claims follow because an eventual gap cycle sums to a characteristic period, and a pure periodic gap tail starting at an accepted entry gives a pure characteristic tail starting there.

| Sector | t | K | Q |
|---|---|---|---|
| even regular | H+(2k+1)s | (k+1)s | (k+1)s+2 |
| even zero | m+H+2ks | (k+1)s-1 | (2k+1)s+3 |
| even one | A+H+2+2ks | 2(k+1)s-1 | (2k+1)s+3 |
| odd zero | H+2(k+1)s+1 | (k+1)s | (k+1)s+3 |
| odd right | A+H+1+2(k+1)s | 2(k+1)s+2x-1 | 2(k+1)s+x+4 |
| odd plus two | 2m+H+2ks+delta-1 | 2(k+1)s-2 | (5k+4)s+delta+4 |

These give an unbounded strict 3-sumfree generalization beyond Theorem 20's source condition d<=s-1. In particular for every fixed pair s>=6,delta>=2 and every k>=1, all s even-quotient residues and additional odd residues are settled. The complement includes adjacent seeds, small s, odd offsets other than those above, and k=0 outside the known close-seed theorem. No claim is made to resolve the five hard finite exceptions of the source's Remark 26 or the entire folklore conjecture.
