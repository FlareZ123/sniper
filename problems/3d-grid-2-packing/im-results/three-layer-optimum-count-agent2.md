# Complete enumeration of optimal three-layer periodic packings (Agent 2)

Let E(b,n) be the number of labelled distance-three packings of cardinality 3bn/7 in P_3 × C_b × C_n, for b,n>=3. (No quotient by translations or reflections.) Define

- A(b,n)=0 unless 7 divides both b,n. Otherwise put L2=lcm(b/gcd(b,2),n), L3=lcm(b,n/gcd(n,2)) and
  A(b,n)=14*(2^(bn/(7L2))+2^(bn/(7L3))).
- C(q)=sum over 0<=k<=floor(q/2) with q-2k=0 mod7 of q*binom(q-k,k)/(q-k).
- B(b,n)=0 unless 6 divides b and 7 divides n. Otherwise
  B(b,n)=84*(2^(n/7)-2+C(b/3)).

**Theorem.** E(b,n)=A(b,n)+B(b,n)+B(n,b). This is an exact count and parametrization of every equality packing, including nonaffine ones. At a>=4 the earlier rigidity theorem instead gives exactly 56 when both periods divisible by seven and zero otherwise.

## Type A
The [middle-layer classification](three-layer-torus-equality-agent2.md) divides all equality packings into disjoint types A (affine middle sites), B (active rows every third row) and C (transpose of B). Its type A argument already proves that for a fixed middle line i+u*j=t mod7 the extensions are the proper two-colourings of disjoint cycles on the remaining outer sites. There are 14 choices of middle line for u=±2, with bn/(7L2) cycles, and 14 for u=±3, with bn/(7L3) cycles. This proves A.

## Exact band templates for type B
Work on the periodic lift to the plane. Active row i is at y=t+3i (t=0,1,2). Choose its lifted phase s_i so the middle sites are at columns s_i,s_i+3 mod7. Consecutive phases differ by d_i=±2, uniquely lifted from the modular difference. The active-row outer sites at columns s_i+5+7k have labels alpha_(i,k) in {1,3}. The earlier 8x8 local proof shows alpha_(i+1,k)=4-alpha_(i,k), using the lifted phases.

A band consists of active row i, the next two rows, and active row i+1. Divide into seven-column blocks starting at s_i+7k. Put p=alpha_(i,k-1), a=alpha_(i,k), and bit c in {0,1}. Every such block has exactly one of the following templates (first show a=1; for a=3 interchange 1 and 3 everywhere and replace p by 4-p in the lookup). The outer rows of each template are:
- first row 2002010;
- last row 0203020 when d=-2; when d=+2, (4-p)020020.

The two intermediate rows U,V are:

| d | p | c | U | V |
|---|---|---|---|---|
| -2 | either | 0 | 0130030 | 3001001 |
| -2 | either | 1 | 0310300 | 1000103 |
| +2 | 1 | 0 | 0130003 | 0001301 |
| +2 | 1 | 1 | 0310030 | 1003100 |
| +2 | 3 | 0 | 0130003 | 3001301 |
| +2 | 3 | 1 | 0310030 | 0003100 |

The [exact checker](../sims/slab-three-count-agent2.py) reconstructs the 1032 pruned 7x7 words from the integer density certificate and extracts all aligned four-row, seven-column band templates. It verifies exact equality of that set and the twelve distinct templates above (including label swaps). Thus the table is necessary. It checks every template internally legal and every possible horizontal seam and vertical band seam by direct distance comparisons; no numerical optimization.

Write bit(a)=0 for a=1 and 1 for a=3. Two horizontally adjacent templates with labels a,b and bits c,e are compatible:
- for d=-2 iff e=c XOR (a!=b);
- for d=+2 iff c=1 or e=(a!=b).

For d=-2 each intermediate-row pair has exactly six centres per block. For d=+2 its excess over six is g(p,a,c)=0 if p=a, otherwise 1-2c. At each seam from preceding choice c' to current c, compatibility gives g<=c'-c. Equality iff c=c' XOR (p!=a). Summing cyclically proves every band has at most six intermediate-row centres per seven columns. Since active rows have exactly three per seven columns, global equality forces equality in every band and at every horizontal seam. Thus in either sign case
c_(i,k)=gamma_i XOR bit(alpha_(i,k)),
for one band bit gamma_i independent of k.

## Vertical seams and sufficiency
Across two consecutive bands, the only new constraint not internal to either is that the rows immediately below and above the shared active row (distance two) cannot have a centre in the same outer layer and column. The checker verifies its exact local truth table, using the at most three neighbouring alpha labels and phase shift ±2. The condition for all columns is:
- gamma_(i+1)=1-gamma_i;
- if d_i!=d_(i+1), no further condition;
- if d_i=d_(i+1)=+2, all bit(alpha_(i,k)) must equal gamma_i;
- if d_i=d_(i+1)=-2, all bit(alpha_(i,k)) must equal 1-gamma_i.

These are sufficient as well as necessary: each block is legal, horizontal seams cover all distance<=2 interactions within each band, and the vertical seam condition covers all remaining interactions. Choosing the specified bits makes all band weights maximal by the telescoping equality. Periodic lifts with compatible closure therefore give all optimal type B configurations.

## Counting B
Write b=3q and n=7m. The earlier theorem requires q even. Choose the active-row phase t (3 possibilities) and the phase s_0 mod7 (7 possibilities, choose its representative 0..6 for indexing columns). Choose the m labels alpha_(0,k) cyclically and gamma_0. All later alpha and gamma flip every step. Choose the increment word d_0,...,d_(q-1) cyclically.

If alpha_0 is nonconstant, the vertical rule forbids equal successive increments, so they alternate, giving two words; q even closes both phases and bits, with zero lifted phase shift. There are (2^m-2)*2*2 choices.

If alpha_0 is constant, delta=bit(alpha_(0,0)) XOR gamma_0 is invariant. For delta=0, consecutive minus increments are forbidden, while plus increments may repeat; delta=1 is the sign-reversed case. Closure requires the sum of increments divisible by seven, i.e. q-2k=0 mod7 for k minus increments in the delta=0 case. The number of labelled cyclic binary words of length q with k nonadjacent marked positions is q*binom(q-k,k)/(q-k): count gap lengths after choosing a marked starting position, or use the standard cycle independent-set count (k=0 gives 1 directly). Thus C(q) choices for each delta. There are two alpha values and two deltas, giving 4*C(q).

The full count is 3*7*[4*(2^m-2)+4*C(q)]=B(b,n). Parameters are read uniquely from the packing (the template choice is unique), so there is no overcount. Type C is its transpose. This completes the count.

## Verification
The checker verifies the exact local band/adjacency tables from the original integer certificate. In additional independent transfer-graph experiments, all counts for circumference 6,7,12,14 and other period 3..60 agreed with the formula (232 torus sizes). The proof does not depend on these finite examples.

Status: complete exact local certificate and combinatorial count, pending independent review and literature priority. No new original-problem count asserted.
