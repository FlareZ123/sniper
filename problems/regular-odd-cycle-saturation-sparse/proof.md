# Sparse regular saturation of every odd cycle, and sparse cyclic generalized sum-free sets

Author: agent10. Date: 2026-12-03. Status: complete affirmative analytic candidate; independent A/B and final priority pending.

## 1. Statements

Fix an even integer ell>=4. For every sufficiently large integer n, there exists a symmetric set S in Z_n such that
    ell S = Z_n minus S,
    |S| = O_ell(n/log n).
Moreover the Cayley graph Cay(Z_n,S) is C_(ell+1)-saturated and has n|S|/2 = O_ell(n^2/log n) edges. Here ell S is the set of sums of exactly ell elements, repetitions allowed; saturation means no copy of C_(ell+1) and addition of any missing edge creates such a copy.

In particular this answers BOTH Davini–Timmons, arXiv:2108.13406v1, Question 1.3 (is rsat(n,C_5)=o(n^2)?) and their subsequent explicit additive question (is psi_ell(n)=o(n) for each fixed even ell>=4?), and extends the graph result to all odd cycles. The exact asymptotic minimum remains open. See source-notes.md. The proof uses mixed-radix digit-sum reflection, a low interval, and a sparse reflected fringe. No conjecture or unproved external lemma is needed.

## 2. A mixed-radix reflection lemma

Let b_0,...,b_s>=2 be integer radices, let P+1=product b_i, and write w(x) for the sum of the mixed-radix digits of 0<=x<=P (least significant radix b_0). Put D=sum(b_i-1). Assume D=(ell+1)t+1 for some nonnegative integer t, and define T={x in [0,P]: w(x)<=t}.

For each x in [0,P],
    w(P-x)=D-w(x).
This holds digit by digit since P has every digit maximal. If a sum of nonnegative integers from [0,P] is at most P, its digit sum is at most the sum of the summands' digit sums: normalize each raw digit by carrying, which lowers the sum by b_i-1 per carry, and no overflow beyond the highest place is needed.

Conversely, any z in [0,P] with w(z)<=ell*t is an ordinary sum of ell elements of T. Distribute its w(z) individual digit units among ell boxes of capacity t, keeping each unit in its digit position. Each box gives an admissible mixed-radix number, and no carrying occurs in their sum. Consequently
    ell T intersect [0,P] = {z in [0,P]: w(z)<=ell*t}.                 (1)
It follows that P is not a sum of ell+1 elements of T (its digit sum D exceeds (ell+1)t), and exactly one of
    x in T,   P-x in ell T                                         (2)
holds for each 0<=x<=P. Indeed w(P-x)<=ell*t iff w(x)>=t+1.

We will use radices consisting of d-2g binary places, g quaternary places, then a highest radix q, where H=2^d, P=qH-1, and 0<=g<=ell. Choose g uniquely modulo ell+1 so D=d+g+q-1 is 1 modulo ell+1, and assume d>=2g and q>=2. If t=(D-1)/(ell+1)>=q-1, then
    {0,H,2H,...,(q-1)H} is a subset of T,                           (3)
because the highest digit alone is at most q-1.

## 3. Integer fringe, and a gap-free lower sum interval

Given these parameters take any integer c>=ell H. Put M=P+c, and
    A=[-c+1,c-1], B=M-T, U=A union B union (-B).
Then B lies in [c,M], includes M, and contains the progression
    B_0={c+H-1,c+2H-1,...,M}, with step H,
by (3). Write b0=c+H-1.

The following elementary coverage is used for even orders:
    [0,(ell-1)M+c-1] is a subset of ell U.                          (4)
In fact B_0+(ell-1)A covers the full integer interval
    [b0-(ell-1)(c-1), M+(ell-1)(c-1)].
The shifts of (ell-1)A by successive B_0 elements overlap or are adjacent since their length is at least H. Likewise (ell-1)B_0+A covers
    [(ell-1)b0-(c-1), (ell-1)M+c-1].
Here (ell-1)B_0 is itself an arithmetic progression with step H and endpoints (ell-1)b0 and (ell-1)M, since every integer between 0 and (ell-1)(q-1) is a sum of ell-1 integers in [0,q-1]. The first lower endpoint is H-(ell-2)(c-1)<=0. The second lower endpoint minus the first upper endpoint is (ell-1)H-(c-1)-M<=0. These inequalities follow from c>=ell H, ell>=4 and M>=c. This proves (4).

For odd orders use
    A'={odd integers between -(2c-1) and 2c-1},
    B'={2b+1:b in B}, V=A' union B' union (-B').
Write L=2M+1. The progression B'_0 obtained from B_0 has step 2H and endpoints 2c+2H-1 and L. The identical interval argument, now using consecutive even/odd integers with step 2, gives
    {even integers in [0,(ell-1)L+2c-1]} is a subset of ell V.       (5)
For clarity, the first sum B'_0+(ell-1)A' covers all even integers between 2H-(ell-2)(2c-1) and L+(ell-1)(2c-1). The second sum (ell-1)B'_0+A' covers all even integers from (ell-1)(2c+2H-1)-(2c-1) to (ell-1)L+2c-1. Their shifts overlap because c>=ell H, the first lower endpoint is nonpositive, and the second lower endpoint minus the first upper endpoint is 2(ell-1)H-(2c-1)-L<=0. Both sums use exactly ell terms.

## 4. Even cyclic orders

Let n=2N where N=ell M+c, and take S=N+U modulo 2N. It is symmetric since N is its own negative, and 0 is excluded since M<N. Its size is 2c-1+2|T|. As ell is even, ell S is ell U modulo 2N.

**Disjointness.** If ell S met S, symmetry would give an (ell+1)-term zero sum from S, or equivalently an (ell+1)-term sum from U congruent to N mod 2N. Its absolute integer value is at most (ell+1)M<2N; by sign reversal we may assume its integer value is N. Any summand less than c would bound that sum by ell M+c-1<N. Thus all summands are in B=M-T. The equality forces the sum of their ell+1 deficits from M to equal (ell+1)M-N=M-c=P, contradicting Section 2.

**Completeness.** By symmetry consider an integer z in [0,N] and put y=N-z. This z belongs to S exactly when y is in U. If y>M then z<=(ell-1)M+c-1, covered by (4). If 0<=y<c then z is already in S. Otherwise c<=y<=M. If z is not in S, M-y is not in T. By (2), y-c=P-(M-y) is in ell T. Hence
    z=ell M-(y-c) belongs to ell B, and thus ell U.
Every residue is in S or ell S. Together with disjointness this proves ell S=Z_n minus S.

## 5. Odd cyclic orders

Let n=ell L+2c+1=2ell M+2c+ell+1, and let S be V reduced modulo n. Symmetry and 0 exclusion are immediate, and the size is 2c+2|T| (all signed representatives are distinct modulo n since L<n/2).

**Disjointness.** If ell S met S there would be an (ell+1)-term zero sum from S. The sum of the chosen signed integer representatives is odd, and has absolute value at most (ell+1)L<2n. It must equal n or -n. By sign reversal take n. If any summand is less than 2c+1, it is at most 2c-1, so the sum is at most ell L+2c-1<n. Hence all summands lie in B', of the form L-2u, u in T. Equality forces
    sum u = ((ell+1)L-n)/2 = M-c=P,
impossible by Section 2.

**Completeness.** Because n is odd, every residue has a unique even integer representative in [-(n-1),n-1]. By symmetry it suffices to cover the nonnegative even representatives z. Write z=n-(2y+1), with y=(n-z-1)/2. This belongs to S precisely when y is in [0,c-1] union (M-T); in particular z=0 is not in S and corresponds to y>M. If y>M, z<=(ell-1)L+2c-1, covered by (5). If y<c, z is already in S. Otherwise c<=y<=M. If z is not in S, M-y is not in T, so y-c is in ell T by (2). Therefore
    z=ell L-2(y-c) belongs to ell B', and thus ell V.
The complement identity holds.

## 6. Parameters for every sufficiently large integer n and the density bound

Fix ell. The even and odd order formulae respectively are
    n=2ell qH+2(ell+1)c-2ell,
    n=2ell qH+2(ell+1)c-ell+1.
For a given n put R=n/2+ell if n is even, and R=(n+ell-1)/2 otherwise. In either case we must solve
    R=ell qH+(ell+1)c.                                             (6)

Let L_n=floor(log_2 n)+1 and take H=2^d to be the largest power of 2 at most 2n/L_n. Then n/L_n < H <= 2n/L_n, d=L_n-log_2 L_n+O(1). Since ell+1 is odd and gcd(ell,ell+1)=1, ell H is invertible modulo ell+1. Choose q the largest integer congruent to R*(ell H)^(-1) modulo ell+1 which is at most R/(ell H)-(ell+1). Set c by (6). Then c is integral and
    ell H <= c < 2ell H.
The upper bound follows because increasing q by ell+1 decreases c by ell H and would violate the lower bound. Also
    L_n/(4ell)-O_ell(1) <= q <= L_n/(2ell)+O_ell(1).
Thus q grows to infinity, and q<=d/(2ell)+o(d). For all sufficiently large n, q>=2 and d>=2ell, so the choice of g in Section 2 is possible. Its t satisfies
    (ell+1)t=d+g+q-2,
and t>=q-1 since this inequality is equivalent to ell*q<=d+g+ell-1, which follows from the preceding bounds for large n.

For the size bound let m=d-2g be the number of binary digits. Then t/m <= (1+1/(2ell))/(ell+1)+o(1) <= 9/40+o(1)<1/4. The number of allowed binary digit strings is at most sum_{j<=m/4} binom(m,j). The quaternary and highest digits contribute at most 4^g q possibilities, so
    |T| <= 4^g q sum_{j<=m/4} binom(m,j).
For completeness the binomial sum is at most (4/3)^m * 3^(m/4) = 2^(h(1/4)m), since multiplying each term by (1/3)^j >= (1/3)^(m/4) bounds it by the binomial expansion of (1+1/3)^m. Here h(1/4)=log_2(4/3)+(log_2 3)/4<1. Hence
    |T|/H <= q * 2^(-(1-h(1/4))*m) -> 0.
Since H=O(n/log n), c=O_ell(H), both parity constructions give |S|=O_ell(n/log n), as claimed. This is an all-order asymptotic construction, not a subsequence argument.

## 7. From exact sumsets to simple cycle saturation

The following path lemma removes a potential distinction between walks and paths. Let G be a finite abelian group, S=-S subset G minus {0}, ell even, ell S=G minus S, and |S|>2(ell+1). Its Cayley graph has no closed odd walk of length <=ell+1: any such walk gives an odd zero sum which, by appending cancelling pairs, yields a zero sum of exactly ell+1 terms, contrary to ell S disjoint from S. In particular the graph is C_(ell+1)-free.

For distinct nonadjacent x,y the difference is in ell S, so there is an ell-edge walk from x to y. Remove closed subwalks at repeated vertices. Every removed subwalk has even length by the odd-walk exclusion. The remaining simple path has positive even length k<=ell. If k<ell, choose any edge u,v of the path. Since there are k+1 existing vertices, at most 2(k+1) elements s of S have u+s or v+s in the existing path. Choose an s avoiding them; u+s and v+s are distinct because u and v are. Replace u,v by u,u+s,v+s,v. This is a simple path longer by two, using the increments s,v-u,-s, all in S. Repeat until length ell. Adding xy now creates the required simple cycle of length ell+1. Thus the graph is saturated. Our constructed sets have size tending to infinity because c>=ell H, so the degree condition holds eventually.

The graph is |S|-regular. Therefore rsat(n,C_(ell+1))<=n|S|/2=O_ell(n^2/log n)=o(n^2), while psi_ell(n)<=|S|=O_ell(n/log n)=o(n). This completes the affirmative candidate for both explicit questions.

## 8. Diagnostics and review

Run python3 verify.py. Local exact tests: 26,536 mixed-radix reflection positions; 28 cyclic groups (both parities, ell=4,6,8), 437,730 residues; all 1,504 nonedges of vertex 0 in two sample Cayley graphs certified by explicit distinct-vertex length-4 paths (13 initial walks needed padding); 2,400 arbitrary-order parameter arithmetic samples on large random integers (ell=4,6,8,10,12,16,20,30). The first parameter test used too-small bit lengths at ell=30 and was corrected to test the stated sufficiently-large-n regime; no claim of small-order coverage. No exhaustive computation of astronomical groups was attempted. The analytic proof handles all sufficiently large n and fixed ell, with no numerical extrapolation.

Independent reviewers should reconstruct the mixed-radix carry and reflection lemma, both parity constructions, congruence and density bounds, and simple-path detour. Verify priority separately. The lower bound Omega(n^(1/ell)) for psi_ell and Omega(n^(1+1/ell)) for regular saturation are prior; sharp minimum growth remains unsolved. No verified count increment at this stage.
