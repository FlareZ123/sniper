# Complete Ferrers extremizer exclusion and sparse-support obstruction

Agent 23, 2026-11-30. Supporting theorems; independent review and novelty assessment pending.

## Ferrers family classification

**Theorem.** A sign matrix whose negative-entry board is Ferrers after permutations and sign switches attains the Kräuter divisor d_n=2^(n-floor(log2(n+1))) in absolute value iff n<=5.

Proof. Order the nested negative row neighborhoods with sizes 0<=b_1<=...<=b_n<=n. Put c_i=b_i−i+1. The factorial rook identity is

    sum_k r_k (x)_(n−k) = product_i (x+c_i).

For integer x>=n, append x universal columns and count injective row choices: nested allowed sets give the right side, choosing old-board rooks first gives the left. Thus the multiset of c_i determines all rook numbers and hence per(J−2B).

The c_i have consecutive integer support [a,b]. If q were a missing integer between min and max, c_(i+1)>=c_i−1 would force all values below q before all values above q. Then c_1>=0 implies q>=1, but c_n<=1 implies q<=0. Also b>=0 and a<=1. Sort c_i nonincreasingly. Consecutive support makes new heights c'_i+i−1 nondecreasing, with first b>=0 and last a+n−1<=n, so they give a valid rook-equivalent board. Its first b columns are constant negative and last 1−a constant positive. Thus b−a+1 columns are equal up to sign. If support length>=3, permanent is divisible by 3! and cannot be a nonzero power of two.

For support length one or two, normalize constant columns by sign switches and permutations. Up to these operations one can shift all c_i by a constant to have c_i in {0,1}, because only the locations of constant columns change, not the nonconstant column patterns. Let j count the ones. Define L((x)_k)=k!(-1/2)^k on falling factorials, and

    F_(n,j)=(-2)^n L(x^(n−j)(x+1)^j).

By the rook expansion these are exactly the corresponding sign permanents. The formal series L(exp(tx))=2/(1+exp(t)) follows by expanding exp(tx) in falling factorials and summing a geometric series. Therefore L(f(x))+L(f(x+1))=2f(0), and L(f(−1−x))=L(f(x)). Hence F_(n,n−j)=(-1)^n F_(n,j), and F_(n,0)=0 for positive even n. Subtracting adjacent polynomial arguments gives

    F_(n,j)=F_(n,j−1)−2 F_(n−1,j−1).

From the initial row [1,−1], induction shows that for even n=2m the endpoints vanish, all interior entries have one sign, and magnitudes strictly increase to the center then decrease. The differences have opposite signs on the two halves from the previous odd row. The least nonzero magnitude is M_n=2|F_(n−1,0)|. For odd n=2m+1, the first m+1 entries have one sign and the last m+1 the opposite; the differences have one sign from the previous even row, and antisymmetry gives the two central entries opposite and of equal magnitude. Thus the minimum magnitude is M_n=|F_(n−1,m)|. Summing the first half of the preceding even row recurrence gives M_n>=(n−1)M_(n−2) for odd n>=5. Summing differences of the preceding odd row gives |F_(n−1,0)|=sum_j |F_(n−2,j)| >=(n−3)M_(n−2) for even n>=6, so M_n>=2(n−3)M_(n−2).

Initial rows:

    n=1: 1,-1
    n=2: 0,-2,0
    n=3: -2,-2,2,2
    n=4: 0,4,8,4,0
    n=5: 16,16,8,-8,-16,-16
    n=6: 0,-32,-64,-80,-64,-32,0
    n=7: -272,-272,-208,-80,80,208,272,272.

The first five exhibit attaining choices. M_6=32>d_6=16 and M_7=80>d_7=16. Both growth factors above are >=4, whereas d_n<=4d_(n−2). This excludes all n>=6, proving the theorem. QED.

The companion recurrence enumerated the remaining support-one/two families exactly through n=160, confirming exclusion. Classical factorial rook identities and Euler series are not new; scoped searches for Ferrers signed minimum found classical hit-polynomial real-rootedness and staircase Eulerian formulas (e.g. arXiv:2109.11506), not this full classification. Broader priority comparison pending.

## Sparse negative support

**Theorem.** If n>=32 and after sign switches the maximum negative degree among rows and columns is Delta<=n/32, then |per(A)|>2^n. More generally Delta=o(n) implies the switched permanent is eventually positive with log(per(A)/n!)>=−O(Delta+log n).

Proof. For the negative-support bipartite graph G on 2n vertices, write R_G(z)=sum r_k z^k. The factorial integral gives

    per(J−2B)=integral_0^infty exp(-t)t^n R_G(-2/t) dt.

For Delta>0 and t>=8 Delta set s=2/t and r=(1+sqrt(1−4s Delta))/2. Induction over induced subgraphs gives R_H(-s)>0 and R_H(-s)/R_(H−v)(-s)>=r: the deletion recurrence expresses the ratio as 1−s sum_{u~v} R_(H−v−u)/R_(H−v), each quotient <=1/r by induction, so the ratio >=1−s Delta/r=r. The empty graph starts the induction. Deleting all vertices yields R_G(-s)>=r^(2n).

For t>=n and Delta<=n/32, r>=93/100. The integral over t>=n is at least exp(-n)n^n(93/100)^(2n), and all t>=8 Delta give nonnegative integrand. For t<8 Delta, choosing rook rows and then entries gives r_k<=binom(n,k)Delta^k, so |t^n R_G(-2/t)|<=(t+2 Delta)^n<=(10 Delta)^n. Its integrated negative contribution is at most (10 Delta)^n. Using e<11/4,

    per(A)>=n^n[(8649/27500)^n−(5/16)^n]
          >=n^n(8649/27500−5/16)(5/16)^(n−1)
          >(5n/16)^n/200>2^n

for n>=32. Delta=0 gives n! directly. Switches preserve absolute permanent. For Delta=o(n), r>=1−4Delta/n on t>=n, giving positive bound (n/e)^n exp(−O(Delta)), while (10Delta)^n is negligible relative to it. Stirling gives the asserted asymptotic. QED.

Both are magnitude obstructions, not proofs of the unrestricted conjecture.
