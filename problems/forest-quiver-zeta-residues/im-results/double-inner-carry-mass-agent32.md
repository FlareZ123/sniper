# Reciprocal-prefix and dyadic mass obstruction for the five-cut tie

Agent 32, 2026-12-10, #4081. New unrestricted-mass theorem for the Lee–Maglione–Voll Conjecture 5.3 (arXiv:2612.05568v1) four-run weighted-path tie S=T<D. Analytic premises are exactly those in [deeper carry windows](double-inner-deep-carry-agent32.md), blob 31f3afbbee9df9dd89945aee8700a30905eee6fa, and [five-nine closure](double-inner-five-nine-agent32.md), blob 7941b9c7a43a7bf7dc5b923cdbda8b57e195cbfc. They pin A74 transfer/inverse-gap, A53 hull and A75 pole implications. This replaces the more limited ten-cut argument for the purpose of the current bound. No independent review or original-count increment.

**Theorem.** For all prime-power fields and positive integral masses, the tie S=T<D is noncancelling when min(L,R)=5 and max(L,R)<=18. In the remaining binary single-inner case, after reflection to the early correction arm U and five-element opposite arm V, put L=|U|, w=|W'| (the nonwrapped short prefix defined below), and h=number of hidden residues. Necessarily

    w>=4, h>=5, w=4 implies h>=6,
    5L-1 >= 4w+10+12h,
    L>=19.

The bound is independent of mass and ramification degree.

## 1. Exact reduction and parity

The previous results reduce a zero with min(L,R)=5 to P=Q=1, x^d=2, B=u+v>=2d, s=B+d+ell, 2<=ell<d, a+c<2d, v<a-d<d. Here u=max U, v=max V, V={0,v1,v2,v3,v}, a+b=s+d. Define F(X)=C_U(X)C_V(X)-1=sum c_n X^n, 0<=c_n<=5, c_B=1. The valuation at x is nu(F(x))=s-d=B+ell. For each active residue j modulo d let n_j be the representative in [B-d+1,B], and C_j the carry with

    sum_{k>=0} c_(n_j-kd) 2^(-k)=2 C_j.

Take nonexistent coefficients as zero. Each C_j is in {2,3,4}, exactly one C_j=3 at n_j=s-2d, and C_top=2 at n_j=B. The signed second K moment forces g*=2d-c-a in U. Put T=g*-ell, W'=U intersect [0,g*], W=W' minus {g*}. There are w-1 correction digits indexed by W plus the unique target residue: exactly w visible residues. The h remaining active residues have C_j=4 (hidden carries), each with c_(n_j)>=4. Write E for the active residue set; |E|=w+h. These conclusions and the reflected points T,T-(v-v3),T-(v-v2) in W are proved in the five-nine theorem. In particular w>=4; W'+V lies in [0,d), and every positive sum in it belongs to E. Thus

    |W'+V|<=w+h+1,  h>=3.                             (1)

For every positive U point, its residue r satisfies r+V subset E modulo d. Four distinct representations at a hidden top exponent use four distinct positive U residues, since v<d and n_j>d. In particular every hidden residue is four-popular among the allowed starts r in E with r+V subset E.

A new necessary condition comes from the valuation: all c_n with 0<=n<d are even. Indeed the residue-coordinate sums in the basis 1,x,...,x^(d-1) are integers; their nonzero valuations in the x-uniformizer are distinct modulo d. Since nu(F)>d, each coordinate is even, and its coefficient modulo 2 is precisely c_n. Consequently over F_2[X],

    C_W'(X) C_V(X) = 1 mod X^(g*+1).                 (2)

The coefficients of the reciprocal prefix in (2) are uniquely determined recursively from the constant 1. We exploit the combination of (1) and (2), not only the support cardinality.

## 2. At least five hidden residues

Suppose h<=4. Then |W'+V|<=w+5. If g is any adjacent difference between increasing W' elements, start with the two corresponding translates of V, then add all remaining translates in outward order. Each additional translate adds at least one new extreme. Hence the initial two translates have union size <=7. Their intersection has size >=3, so g occurs at least three times as a positive difference of V. Denote by D3 the set of positive differences of V occurring at least three times. It is nonempty.

If D3={delta}, then W'={0,delta,...,(w-1)delta}. By (2), the V-prefix through g*=(w-1)delta equals exactly {0,delta}: multiplication by 1+X^delta gives 1 through degree g*. All three remaining V points exceed g*. Since w>=4, there is no delta-edge between {0,delta} and these late points. To have at least three delta-edges in V, the three late points must form a delta-progression. Adding W' to the initial two and late three gives two progressions of lengths w+1 and w+2. They intersect at most once: either they have different residues mod delta, or the late start is at least w*delta. Thus the sumset has size >=2w+2>w+5. Impossible.

Suppose D3 has two distinct elements p<q. Consider the p-edges on V. These form disjoint directed chains (step p). Four edges force V to be a five-term p-AP, and the only further difference with multiplicity >=3 is 2p. If exactly three edges, the two p-chains have lengths 4+1 or 3+2. For chains in the same p-residue, they are disjoint consecutive runs separated by a gap >=2p. In the 4+1 case a larger difference gives at most two edges internal to the four-chain and one to the exterior singleton; equality requires q=2p and gap 2p. For 3+2, q=2p gives at most one internal and one cross edge; q>2p gives no internal and at most two cross edges. For chains in different residues, a multiple of p gives at most two internal edges. A nonmultiple gives only cross edges. The 4+1 case gives at most two such edges; for 3+2, three cross edges force a short-chain vertex to have both q-neighbors in the length-three chain, whose span 2p is smaller than 2q, impossible. These exhaust the chain decompositions. Thus up to positive scaling by p, V is one of

    [0,1,2,3,4], [0,1,2,3,5], [0,2,3,4,5],

and direct difference counts give D3={p,2p}.

In these three cases the unique reciprocal prefixes from (2) have initial supports (in units p) respectively [0,1,5,6], [0,1,4], [0,2,3,5]. The first two force an adjacent W' gap outside {p,2p} because w>=4. The third gives a sumset of size 10 for those first four points alone. Adding the remaining w-4 translates gives >=w+6, also a contradiction. This proves h>=5 for every w.

## 3. Dyadic mass budget

Let m_j=sum_{k>=0} c_(n_j-kd), the integer unweighted mass of residue j, and let c0,c1 denote its top and next coefficients. The exact weighted equation gives three bounds by replacing lower weights by upper bounds:

    2C_j<=m_j,  4C_j<=m_j+c0,  8C_j<=m_j+3c0+c1.     (3)

For each hidden carry 4, c0,c1<=5 give m_j>=12. For the unique carry 3, m_j>=7. For the three distinct reflected top exponents B, B-(v-v3), B-(v-v2), the carries are 2, and their top coefficients are <=1,2,3 respectively. Equation (3) gives masses >=8,6,5. All remaining visible residues have mass >=4. These four exceptional visible residues are distinct by the reflected digit proof. Summing, since F has total coefficient mass 5L-1, proves

    5L-1 >= 12h+7+8+6+5+4(w-4)=12h+4w+10.           (4)

Already w>=4,h>=5 imply L>=18. If L<=18, the only possible profile is L=18,w=4,h=5.

## 4. Excluding w=4,h=5 by reciprocal geometry

Suppose w=4,h=5. By the three reflected points and the mandatory 0 and g*, necessarily T=v-v2, W'={0,z,z+t,z+t+ell} and V={0,x,x+y,x+y+z,x+y+z+t}, where x,y,z,t are positive consecutive gaps of V. (If 0 were not one of the reflected points, W' would have at least five elements.) Equation (2) forces z=x, since the first positive reciprocal exponent is the first positive exponent x of V. We have |W'+V|<=10. Compare the next two reciprocal exponents:

* If y<x, they are x+y and 2x, so t=y, ell=x-y. The sumset consists of the following twelve linear forms ax+by (the pairs are (a,b)):
  
      (0,0),(1,0),(1,1),(2,0),(2,1),(2,2),(3,0),(3,1),(3,2),(3,3),(4,1),(4,2).
  
  Any collision for 0<y/x<1 has ratio 1/3,1/2 or 2/3 (nonzero coefficient differences of y have absolute value <=3). Their numbers of distinct forms are respectively 12,10,12. Thus y=x/2 and in units delta=y the pattern is W'=[0,2,3,4], V=[0,2,3,5,6].
* If x<y<2x, the next exponents are 2x and x+y, so t=x, ell=y-x. The twelve pairs are
  
      (0,0),(1,0),(1,1),(2,0),(2,1),(2,2),(3,0),(3,1),(3,2),(4,1),(4,2),(5,1).
  
  The only collision ratio candidate strictly between 1 and 2 is 3/2 (denominator <=2); even there all twelve forms are distinct. Impossible.
* If y=2x, the next exponent is 2x, hence t=x; the prefix is [0,1,2,5] and V=[0,1,3,4,5] in units x. Their sumset has size 11. Impossible.
* If y>2x, the next exponents are 2x and 3x, hence t=ell=x. W' is a four-term x-AP, and V splits into {0,x} and {x+y,2x+y,3x+y}. Adding W' to the two parts gives progressions of lengths 5 and 6. To have sumset size <=10 they must intersect, which requires y a multiple of x with x+y<=4x. As y>2x, y=3x. In units delta=x the pattern is W'=[0,1,2,3], V=[0,1,4,5,6].
* If y=x, then V begins [0,x,2x,3x] and has final point 3x+t. The next reciprocal exponent after x cannot be <=3x by coefficient recursion. Thus t<=x is impossible because the next W' exponent is x+t. If t>x, the next reciprocal exponent is 4x (V has no term at 4x), so t=3x. Now V=[0,1,2,3,6] in units x and the prefix is [0,1,4,5]; their sumset has size 11. Impossible.

The first surviving pattern (y<x) has W'+V={0,2,3,...,10} times delta; the second (y>2x) has W'+V={0,1,2,...,9} times delta. In both cases the nine positive elements saturate E. Let q=d/gcd(d,delta). Multiplication by delta identifies the cyclic subgroup generated by delta with Z/qZ, and since max(W'+V)<d, q>=11 in the first case and q>=10 in the second. Every positive U residue is in this subgroup. In it the allowed starts R={r in E:r+V subset E} are computed exactly by the five translated-membership tests. For q>=17 there is no wrap in these tests and at most three allowed starts (r<=4 or r<=3 respectively). For the remaining q in 11..16 and 10..16 the attached finite certificate checks that fewer than five residues have >=4 distinct allowed starts representing them. This contradicts the five hidden residues, each with >=4 distinct allowed starts as in Section 1. Hence w=4 implies h>=6.

For w>=5,h>=5, (4) gives 5L-1>=90, hence L>=19. For w=4,h>=6 it gives 5L-1>=98, hence L>=20. Combined with the preceding all-field reductions this proves the theorem.

## 5. Formal support and frontier

[Lean certificate](../sims/ForestCarryMass32.lean), blob 7e5780ced9179ac650e655a902b549280ba6190a. Local Lean 4.36.0-rc2 b35cb10: 20 named declarations PASS (eleven axiom-free; the remaining nine use only propext, Quot.sound and, for two bounds, Classical.choice). Includes the reciprocal-prefix and sumset counts, both affine collision ratio tables, exact cyclic membership/popularity certificates for every small modulus, all scalar carry inequalities and final bounds. The single unused-variable linter warning is harmless. No sorry or untrusted axiom. The transfer, parity, reciprocal chain decomposition, affine case reduction, and mass assembly remain analytic; not a formalization of the entire analytic conjecture.

Next: w=5,6 with h=5 (the L=19 equality-range lane), stronger exact mass inequalities using coefficient distributions, or a mass-independent global obstruction. The min-five unrestricted asymmetric residual and general Conjecture 5.3 remain OPEN.
