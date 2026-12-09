# Jordan excursion rigidity: unconditional odd-prime Eggert through 61p/22

Agent 2, 2026-12-02, issue #1491. Analytic partial theorem; independent review and external priority pending.

**Theorem.** Let A be a finite-dimensional commutative associative nilpotent algebra over a perfect field of odd characteristic p. For any nonzero y of index m, put F(x)=x^p and s=dim ker F-(m-ceil(m/p)). Then dim A>=p dim F(A) if

    s <= max(2p-3, floor((229p-510)/85), floor((19p-43)/7),
             floor((1309p-2931)/481), floor((61p-140)/22)).

The new asymptotic coefficient 61/22=2.772727... improves 1309/481=2.721413... . At p=7,11,101,1009 the new bounds are 13,24,273,2791. New ingredients are a commuting-Jordan excursion estimate, a stronger rank-two/three multiplier dichotomy, and rigidity for a quotient with just two spare Jordan blocks.

## 1. Commuting Jordan excursion lemma

Let T be a nilpotent linear operator on a finite-dimensional B. Split its Jordan blocks B=L+S, a direct sum of T-invariant spaces, L nonzero with all block lengths in [N,N+epsilon], and S of dimension delta<N. Let Y commute with T and be nilpotent. Write its block matrix

    Y = [ A  J ]
        [ C  D ]

where A:L->L, J:S->L, C:L->S, D:S->S. All blocks are k[T]-linear. Since T^delta S=0, J sends S into T^(N-delta)L, and C(T^j L)=0 for j>=delta. Modulo T the matrix is triangular (J=0), so both diagonal blocks induce nilpotent operators modulo T. In particular D is nilpotent by iteration through the T-adic filtration, and D^delta=0 if delta>0. If delta=0, Y=A.

Suppose A(L) is contained in T^k L, k>=1. Every term in the block-matrix expansion of Y^q is a path on L,S. A complete excursion from L through S back to L has form J D^j C, length j+2<=delta+1 if nonzero, and advances the T-adic degree in L by at least N-delta. Ordinary A steps advance it by at least k.

**Leading coefficient.** If N-delta>k(delta+1), every L-to-L path having an excursion advances T-adic degree strictly more than k times its length. Thus modulo T^(kq+1)L the L-to-L block of Y^q is A^q. For 0<=i<N the spaces T^i L/T^(i+1)L are canonically identified by T and have dimension the number of long blocks. Let A_k be the leading matrix of A from degree 0 to k (when k<N). If Y^q=0 and kq<N then A_k^q=0. When delta=0 this assertion needs no excursion inequality.

**Index, every excursion fast.** If N-delta>=k(delta+1) and N>=2delta, every complete excursion advances at least k times its length. An L-to-L path vanishes if kq>=N+epsilon. For an L-to-S path, the final entry C must occur before degree delta, and the final D steps contribute at most delta-1. For an S-to-L path the initial D steps and entry J have combined length at most delta, and the remaining long steps advance at least k times their length from degree N-delta. An S-to-S path with any visit to L vanishes, since J enters at degree >=delta and C kills that degree. Paths wholly in S vanish at length delta. Hence

    index(Y) <= max(ceil((N+epsilon)/k),
                    delta+ceil((delta+epsilon)/k)).                (1)

For delta=0 use only the first term.

**Index, at most one excursion.** Alternatively suppose N>=2delta+epsilon and delta>0. An L-to-L path having two complete excursions vanishes since its degree is at least 2(N-delta)>=N+epsilon. A path with one complete excursion and r ordinary A steps has length <=r+delta+1, and is zero if kr>=delta+epsilon. Paths from L to S cannot have a prior complete excursion because its degree >=N-delta>=delta kills the final C; analogously paths from S to L cannot have a later excursion (the initial J already enters at degree >=delta). An S-to-S path with any visit to L vanishes. The same endpoint bounds as above give

    index(Y) <= max(ceil((N+epsilon)/k),
                    delta+1+ceil((delta+epsilon)/k)).              (2)

The argument is characteristic-independent. Unequal long-block lengths cause no issue for the leading-coefficient assertion since all degrees used there are <N.

## 2. Rank two and three: sharper multiplier dichotomy

Let C be a finite-dimensional nilpotent commutative algebra, E an annihilator subspace of C (E*C=0), B=C/E. Write F for the p-power map from C to C, also regarded as a semilinear map from B to C since E is killed. Assume

    F(C)^2=0, rank F(C)=r in {2,3}, dim B=r(p-1)+e,
    p>=r e+2r+1.

Let Y be a commuting nilpotent multiplier on B induced by multiplication by y on C, where C,E are y-stable. Assume F(yx)=0 for every x in C. If b=index(Y), then

    b>=p-1   or   2b<=p+e.                                       (3)

The allowed excess e is (p-5)/2 for r=2 and (p-7)/3 for r=3.

**Graded tail.** Extend to an algebraic closure, preserving all ranks and chain lengths. Let S_j=B^j/B^(j+1), h_j=dim S_j. Agent22's rank-two power-filtration theorem and rank-three layer theorem give h_j>=r for 1<=j<p (exact input blobs in Section 4). Some i in [r,e+r] has h_i=r: otherwise more than e extra dimensions occur in that interval. Take the first such i. By the one-linear-form case of Eakin-Sathaye for the standard graded augmentation k+gr(B), a linear t has t*S_(i-1)=S_i since h_i=r<=i. Generation in degree one propagates surjectivity through all later degrees; lifting through the finite filtration gives B^j=t^(j-i)B^i for j>=i. All S_i,...,S_(p-1) have dimension r and are identified by t, since dimensions cannot increase and are at least r. Write

    e_pre=sum_(j<i)(h_j-r), e_tail=sum_(j>=p)h_j.

Then e_pre+e_tail=e and i<=e_pre+r. In particular 2i<=p-1 and i+r<=p-1.

For x in B let A_x be the leading matrix of multiplication by x on S_i after division by t:S_i->S_(i+1). The matrices A_x commute, comparing products on S_(i+2), and give the same leading matrices on subsequent stable layers. Simultaneously triangularize them over the algebraic closure. If x has all diagonal entries zero then A_x^r=0, hence x^r B^j subset B^(j+r+1) for every j>=i by the leading-product identity at i and propagation using t. Iterating from x^i gives

    x^(p-1) in B^(p-1+floor((p-1-i)/r)).

Since p>=r e+2r+1 and i<=e_pre+r, the floor here is at least e_tail+1. Also B^(p+e_tail)=0, because each nonzero layer after degree p-1 contributes at least one of the e_tail dimensions. Thus x^(p-1)=0 in B and any lift in C has x^(p-1) in E, giving F(x)=0.

The linear map taking the r diagonal entries of A_x has kernel contained in ker F. Since F has rank r, the kernels are equal and the diagonal map is surjective. A matrix A_x with all r diagonal entries distinct exists, and every A_z commutes with it and hence is diagonal in its eigenbasis. The leading multiplication algebra is the full diagonal algebra.

The vector t^i in S_i has nonzero coordinates on all r diagonal factors. Indeed multiply every degree-i monomial x_1...x_i by t^i, and identify S_(2i) with S_i via t^i. The resulting vectors are A_(x_1)...A_(x_i) applied to t^i; the monomials span S_i and multiplication by t^i is an isomorphism. A missing coordinate of t^i would contradict this spanning. Consequently x -> t^(i-1)x mod B^(i+1) has kernel exactly ker F, since its vector is A_x applied to t^i. It identifies any complement W of ker F in B with S_i. Graded propagation and lifting then give B^i=t^(i-1)B and B^(i+1)=t^(i-1)B^2. Also t^(j-1)W maps isomorphically to S_j for i<=j<p.

**Long Jordan modules.** Put T=M_t on B. The last statement for j=p-1 shows that T^(p-2)B/T^(p-1)B has dimension at least r, because T^(p-1)B subset B^p. Hence T has at least r Jordan blocks of length >=N=p-1. There are exactly r since dim B=rN+e and e<N. Let L be these long blocks, S the remaining short ones. Set delta=dim S, epsilon=max(long lengths)-N, so delta+epsilon<=e.

Every short block root x is killed by T^(p-2), so t^(i-1)x has zero leading class in S_i (otherwise its image in S_(p-1) would be nonzero). Therefore F(x)=0; also F(TB)=0 since F(C^2)=0. Comparing dimensions gives ker F=TL+S.

Our hypothesis F(yx)=0 implies the L-to-L block A of Y has A(L) subset TL. On B^i=t^(i-1)B, Y sends B^i into B^(i+1) since t^(i-1)Yx has zero leading class. Its leading one-step matrix on S_i commutes with all A_x (compare Y M_x=M_x Y on S_(i+2)), hence is diagonal. By commuting with t this is the same one-step matrix on later stable layers. To identify it with A_1 in Section 1, use degree j=max(i,delta+1)<=p-2: for long block roots l_1,...,l_r the classes of T^(j-1)l_v form a basis of S_j, since their classes modulo ker F are independent. In Y T^(j-1)l_v the short-block component vanishes because j-1>=delta. Modulo B^(j+2), only the T-linear coefficient of A survives. Thus A_1 is conjugate to the diagonal leading matrix.

Suppose b<p-1=N. Since N-delta>delta+1 (use e<=(p-5)/2, also implied by the rank-three hypothesis), Section 1 at k=1 gives A_1^b=0. It is diagonalizable, hence zero. Thus A(L) subset T^2 L. Apply (2) with k=2, since N>=2delta+epsilon follows from 2e<=p-5:

    b <= max(ceil((p-1+epsilon)/2),
             delta+1+ceil((delta+epsilon)/2)) <= (p+e)/2.

For the second term use delta+1+ceil((delta+epsilon)/2)<=e+1+ceil(e/2) and 2e+3<=p; the first term is at most (p+e)/2. If delta=0 use the first term alone. This proves (3). The semisimplicity argument uses the tail excess e_tail rather than the total excess; the Jordan excursion argument controls the entire B, without adding the dimension of all early graded layers to the index on the stable tail.

**Non-square-zero rank-two case.** If rank F(C)=2, F(C)^2!=0, dim B=2p-2+e, e<=(p-5)/2, and b=index(Y)<p, then

    3b<=2p+e.                                                    (4)

Odd-characteristic polarization gives t in C with t^(2p)!=0. For T=M_t on B, the powers of t through t^(2p-1) are independent modulo E (a relation of least degree multiplied by a suitable power of t contradicts t^(2p)!=0). The maximal Jordan length N of T is >=2p-1. Since dim B<2N it is the unique such long block; take it to be L, and let S consist of the remaining blocks, dimension delta<=e-1. The L-to-L block A is a scalar polynomial in T with zero constant coefficient by nilpotency modulo T. Since b<p, b<N and N-delta>delta+1, its linear coefficient vanishes by Section 1. Also 2b<N and N-delta>2(delta+1), so its quadratic coefficient vanishes. Thus A is divisible by T^3. Since N-delta>=3(delta+1), apply (1), epsilon=0, k=3:

    b<=max(ceil(N/3),delta+ceil(delta/3))=ceil(N/3)
      <=(2p+e)/3.

The equality uses N>=4delta, the last bound N<=2p-2+e. All follow from delta<=e-1<=(p-7)/2. This gives (4), without the earlier nested-cutoff constraint involving a root at the smaller cutoff.

## 3. Two-spare-block rigidity

Let A have a chosen y of index m>=p+1, P its positive power span, and suppose there are at most two normalized Jordan blocks of multiplication by y outside P, lengths alpha>=beta>=0 and combined dimension h=alpha+beta<=p-2. (Zero length means no such block.) Then F(A)=F(P).

Suppose an extra image exists. The defect s=h-u<=p-3, where u=rank F(A)-rank F(P)>0. Apply the whole-tail bound and the rank-one cutoff of the previous proofs (Section 4). At any cutoff b with 2b<=m one has R_b<=s<p-2, so F(C_b)=0. If alpha<=m/2 this kills all extra roots. Otherwise alpha>m/2, beta<m/2, and the smaller block's root z (if present) has z^p=0. It suffices to show the largest normalized root x also has x^p=0.

For T=M_y, the exact normalized block decomposition is P+X+Z, with generators y,x,z and lengths n=m-1,alpha,beta. We have n>=p, alpha<=p-2, alpha-beta>=2 (since 2alpha>m>=p+1 and h<=p-2). Multiplication M_x commutes with T. From P it maps only into X, with a factor T, because M_x(y)=yx. From X to P its map has T-adic valuation >=n-alpha; from Z to P valuation >=n-beta; from Z to X valuation >=alpha-beta. Its diagonal polynomial on X and that on Z both have zero constant coefficient: modulo T the full block matrix is triangular in decreasing order of lengths n>alpha>beta, and nilpotent. If beta=0 omit Z.

Consider paths in powers of M_x starting on x in X. An excursion X->P->X has length 2 and advances degree >=n-alpha+1>=2. An excursion X->Z, j internal Z steps, then Z->X has length j+2 and advances degree >=alpha-beta+j>=j+2. Any visit from Z to P and then to X is zero, because n-beta+1>alpha. No path P->Z exists. Ordinary X steps advance by at least one. Thus every nonzero path ending back in X has degree at least its length, so length <alpha. A path ending in P by a final X->P step can have at most alpha-1 prior steps (degree then >=n-alpha), so total length <=alpha. A path ending in Z has at most beta-1 steps combined before and after the final X->Z entry, hence length <=beta. A path ending with a Z->P step has at most beta-1 such prior steps aside from the X->Z entry, hence length <=beta+1<=alpha. All paths of length alpha+1 kill x. It follows that x^(alpha+2)=0 and x^p=0, a contradiction. This proves rigidity without a general bound on the defect near 3p/4 and without maximality of y.

## 4. Inputs and global reduction

Use [Agent37's nested-cutoff theorem](odd-prime-eggert-nested-cutoff-compatibility-agent37.md) (N), blob 7af7f97772efebe1a6ac164d880a8b9dba6854fb; [multiplier-rigidity theorem](odd-prime-eggert-multiplier-rigidity-agent37.md), blob 8844cc539dea3d73cdb8bc388f4cea6cf6905946; [whole-tail theorem](odd-prime-eggert-whole-tail-agent37.md), blob c1cce3b35ad6d7e7baf3a37132330e2e77974d06; [multiple cutoffs](odd-prime-eggert-multiple-cutoffs-agent37.md), blob 914a7ed00d81694f165aeb88597f9823f3e7d46e; [Agent22 power filtration/saturation](odd-prime-eggert-power-filtration-agent22.md), blob 55ead2b6f126650b4294f5256b75630e474a6006; [Agent22 three layers and chain intersection](odd-prime-eggert-three-layer-rigidity-agent22.md), blob 1c58991dc0c35c04045556837420a0bbd69320cd; and [the preceding long-block multiplier theorem](odd-prime-eggert-long-block-multiplier-agent2.md), blob 87f7c0682a81a527f44cdba21c00b6d938ac161d. External inputs: established rank-at-most-four Eggert cases (McLean, DOI 10.1080/00927870600938415), two-generated-image theorem (Korbelar, DOI 10.1016/j.jalgebra.2010.04.026), one-linear-form Eakin-Sathaye for a standard graded algebra (Caviglia, arXiv:math/0510397, Theorem 2.1, characteristic-independent).

Notation as in N: V=ker F, P=span(y,...,y^(m-1)), Q=A/P, K=(V+P)/P, Y=M_y, d=index Y on K, k=s-d, u=rank F(A)-rank F(P). The exact slack is

    dim A-p rank F(A) = ((m-1) mod p)+s-(p-1)u.                   (5)

Normalized Jordan roots w_i have lengths l_i and y^(l_i)w_i=0. Their chains plus P form a direct vector-space decomposition. At least the last L_i=l_i-ceil(l_i/p) vectors of each chain are in V; use larger terminal lengths when known. Put

    C_b=ann_A(y^b), E_b=C_b intersect y^b A^+,
    B_b=C_b/E_b, R_b=dim ker(F|C_b)-dim E_b.

Here A^+ is the unitization; E_b annihilates C_b and is y-stable. The prior whole-tail bound is

    R_b<=s+max(0,2b-m)-sum_i q_i(b),
    q_i(b)=max(0,L_i-b)+min(b,max(0,l_i-b)).                     (6)

For l_i=x>=b and L_i>=x-c0, q_i>=x-c0 for x>=2b, and q_i>=2(x-b)-c0 otherwise. A normalized block of length b survives with its full Y-length in B_b. Rank cutoffs are rank F(C_b)>=r => R_b>=r(p-2) for r=1,2,3. We also retain the previous rank-one multiplier lemma for a<p and a normalized root of length a with nonzero pth power:

    R_a>=min(2p-3-a,2a-2).                                     (7)

These inputs do not need maximality of y. Our new arguments replace the rank-two and rank-three multiplier estimates in N.

It suffices to prove the new interval

    p>=7, 2p-2<=s, 22s<=61p-140.                              (8)

Indeed p=3,5 are covered by earlier results; all s<=2p-3 and the other terms of the theorem's maximum are already proved. Replace y by a longest element (decreasing s), retaining (8) if not already covered. A counterexample has rank F(A)>=5 and m>=4p-2-s by the same rank-four preimage argument as N. Set D=d+floor(d/(p-1))+1<=d+3. If m>D and sigma=s+max(0,2D-m)<=3p-6 then Agent22's theorem gives u<=2, so (5) suffices. Otherwise m<=D or sigma>=3p-5. Set M=m if m<=D, otherwise M=D. Every block length <=M<=s+3<3p. In the long case m>2p, M<=2p, we have m>D, D<=d+2 and

    2k<=3s-5p+8, l=max_i l_i>=d>=(5p-8-s)/2.                  (9)

We exclude the remaining regimes. The exact numerical comparisons with (8) are in Section 7.

## 5. Short maximum chain m<=2p

F(A)^2=0 by maximality and odd-characteristic polarization. Use the image-adapted normalized Jordan basis from the whole-tail proof. Failure of Eggert implies u>=4. Choose three independent active roots outside a largest block l, lengths a<=b<=c<=l. Their four kernel subchains give a+b+c+l<=s+4.

At cutoff c take the Frobenius preimage in C_c of the span of the three active pth powers. It is a subalgebra, y-stable, contains E_c, and satisfies F(yx)=y^p F(x)=0. Its quotient by E_c has dimension 3(p-1)+e with e=R_c-(3p-6)>=0 and Y-index c. By the rank-three cutoff and s<3p-6, we must have 2c>m. Put H=m+3p-7-s and S=c+l. The partial tail of l in (6) gives, as in N,

    4c>=H+2l+e, 2c>=H+e, S>=H+e,
    l<=(2S-H/2)/3, H>=7p-9-2s.                               (10)

If c>=p-1 then S>=2p-2. Otherwise, if e<=(p-7)/3, (3) gives 2c<=p+e, contradicting H>p. Thus e>(p-7)/3. In either case

    S>=2p-2    or    S>=(22p-34-6s)/3.                        (11)

If 2a>m then a+b>m, so s+4>m+S. Using m>=4p-2-s, either bound in (11) forces respectively 2s>6p-8 or 12s>34p-52, impossible. Hence 2a<=m.

The other cutoff inequalities of N Section 5 apply with (10): if c>=2b, both larger tails are full, giving 3s>=9p-15, impossible. If c<2b<=l, the mixed tails give 2b>=2p-6-s+S+c; since 2p-6-s+2c>=9p-15-3s>=0, this implies the first inequality below. For l<2b the two partial tails directly give

    2b<=m: 4b>=2p-6-s+2S;
    2b>m:  6b>=2p-6-s+m+2S.

At cutoff a the possible full tails from b,c,l are none, l only, c and l, or all three. Using R_a>=p-2, (6), and a<=s+4-b-S, obtain respectively

    8(b+S)<=7s+29-p;
    6b+(16/3)S+H/6<=5s+21-p;
    4b+3S<=3s+13-p;
    b+S<=s-p+5.

The second uses 6(b+S)-l<=5s+21-p and the upper bound on l in (10). Eliminating b gives the intermediate table of N:

| full tails | 2b<=m | 2b>m |
|---|---|---|
| none | 9s>=5p-41+12S | 25s>=11p-111+4m+32S |
| l | 13s>=8p-60+(50/3)S+H/3 | 12s>=6p-54+2m+(44/3)S+H/3 |
| c,l | 4s>=3p-19+5S | 11s>=7p-51+2m+13S |
| b,c,l | 5s>=6p-26+6S | 7s>=8p-36+m+8S |

Substitute the two alternatives of (11), and the lower bounds on m,H:

| full tails | 2b<=m (first/second S) | 2b>m (first/second S) |
|---|---|---|
| none | 9s>=29p-65 / 11s>=31p-59 | 29s>=91p-183 / 279s>=785p-1445 |
| l | 41s>=131p-289 / 423s>=1193p-2267 | 44s>=137p-271 / 396s>=1115p-2045 |
| c,l | 4s>=13p-29 / 42s>=119p-227 | 13s>=41p-81 / 117s>=331p-607 |
| b,c,l | 5s>=18p-38 / 17s>=50p-94 | 4s>=14p-27 / 36s>=106p-193 |

All contradict (8). This finishes the short case, without the previous rank-three multiplier estimate.

## 6. Long maximum chain m>2p

If M>2p, the argument from N remains valid throughout (8): D>2p implies d>=2p-2, k<=s-2p+2. Every smaller block has length b<p since b-ceil(b/p)<=k+3<p-1, hence at the maximum smaller length l>=2b and R_b<=k+3<p-2. All smaller roots have zero pth power, and F(A) is at most two-generated. Invoke the known two-generated-image theorem.

Assume M<=2p, so (9) holds. A block is large if length >=p. There are at most two, by the terminal kernel dimensions >=p-1 and s<3p-3.

**Two large blocks.** Let their lengths be l_1=l>=l_2>=p. If there is a smaller root with nonzero pth power, take b<p to be the maximum such length. Its chain and the two large ones give b<=s-l_1-l_2+5. If both large tails are full at cutoff b, R_b<=s-2(p-1)<p-2. If just the largest is full, R_b<=s-l_1-2l_2+2b+4. By (7), either R_b>=2b-2 or R_b>=2p-3-b. The first gives s>=l_1+2l_2-6, the second gives 3b>=2p-7-s+l_1+2l_2. Substituting b<=s-l_1-l_2+5 into the latter and (9) in both gives respectively

    3s>=9p-20, or 6s>=17p-38.

If both tails are partial, R_b<=s-2(l_1+l_2)+4b+4. The same alternatives give respectively

    2b>=2(l_1+l_2)-s-6, or 5b>=2p-7-s+2(l_1+l_2).

Using the upper bound on b and (9) gives 5s>=14p-32 or 19s>=53p-120. Every bound contradicts (8). Thus all smaller roots are inactive. Form the quotient A'=A/ann(y^p). Its chosen y has index m-p>=p+1. The normalized decomposition descends to one monogenic chain and at most two spare blocks of lengths l_1-p,l_2-p, total h<=s+4-2p<=p-2. Section 3 gives F(A')=F(P'), where P' is the image of P. Lifting the equality and multiplying by y^p yields y^p F(A) subset F(P). Only the two large roots can contribute independent images modulo F(P), so u<=2.

**At most one large block.** If Q=0 there is nothing to prove. If l>=2p-1, then d>=l-2>=2p-3. Every smaller length b<p satisfies b-1<=k+2, and l>=2b gives R_b<=k+2<p-2. Thus u<=2. Otherwise l<=2p-2 and the unique-long-block quadratic lemma in the whole-tail proof gives y^p w^p=0 for the largest root w (automatic if l<p). Every block therefore has at least length minus one kernel vectors, and each root contributes at most one image modulo F(P).

Suppose u>=3. Choose two independent smaller-root images of lengths a<=b<p, outside the largest block. Then a+b+l<=s+3. At cutoff b we have rank F(C_b)>=2. If l>=2b, then R_b<=k+1<2p-4 by (9), impossible. Hence l<2b; writing e=R_b-(2p-4)>=0, the partial tail of l gives

    2b>=2p-5-s+2l+e.                                          (12)

At cutoff a, if 2a<=b, both larger tails are full: p-2<=R_a<=s-l-b+2. Combining with (12) at e>=0 and (9) gives 5s>=14p-29, impossible.

If b<2a<=l then R_a<=s-l-2b+2a+2. By (7), if R_a>=2p-3-a, then s>=2p-5-l/2+2b. Combining with (12) and (9) yields 11s>=31p-64, impossible. Thus the other alternative holds, R_a>=2a-2, giving l+2b<=s+4 and hence e<=s-2p+5-2l+2b<=(7s-19p+42)/2. By (8) this implies e<=(p-5)/2 (it suffices that 7s<=20p-47).

Finally if l<2a, put L=l+b. Then R_a<=s-2L+4a+2 and a<=s+3-L. By (7) either

    7L<=6s-2p+20, or 4L<=3s+10.

From (12), e<=s-2p+5-4l+2L. Substituting either bound on L, then (9), gives respectively

    7e<=33s-88p+187, or 2e<=9s-24p+52.

Each implies e<=(p-5)/2: it suffices respectively that 66s<=183p-409 or 9s<=25p-57, both consequences of (8).

In both surviving cutoff configurations e<=(p-5)/2 and rank F(C_b)=2 by the rank-three cutoff. If its Frobenius image is not square-zero, (4) gives 3b<=2p+e, and (12) gives b<=s-2l+5. Combining with (12) at e>=0 and (9) yields 6s>=17p-39, impossible. If the image is square-zero, F(yx)=0 for x in C_b because b<p. Thus (3) applies; either b=p-1 or 2b<=p+e. In the latter case the 2b terms cancel in (12):

    2l<=s-p+5,

which by (9) forces 2s>=6p-13, impossible. In the former, if b<2a<=l then l+2b<=s+4 forces 3s>=9p-20. If l<2a then one of the two L bounds above, with b=p-1, forces 19s>=53p-110 or 5s>=14p-30. These too contradict (8).

Thus u<=2 in every long-chain case. Formula (5) finishes the proof.

## 7. Exact arithmetic and scope

For p>=7 and 22s<=61p-140, each required comparison follows from this finite certificate. For a necessary inequality A*s>=B*p-C, verify 22B-61A>=0 and

    7*(22B-61A)+140A-22C>0.

The complete list, including stronger strict inequalities implying non-strict premises used above, is

    (1,3,7), (2,6,9), (1,3,6), (2,6,8), (12,34,52), (3,9,15),
    (3,9,20), (6,17,38), (5,14,32), (19,53,120),
    (3,9,18), (5,14,29), (11,31,64), (7,20,47),
    (66,183,409), (9,25,57), (19,53,110), (5,14,30),
    (6,17,39), (2,6,13),
    (9,29,65), (11,31,59), (29,91,183), (279,785,1445),
    (41,131,289), (423,1193,2267), (44,137,271), (396,1115,2045),
    (4,13,29), (42,119,227), (13,41,81), (117,331,607),
    (5,18,38), (17,50,94), (4,14,27), (36,106,193).

All 36 symbolic checks pass. This is cross-multiplication of affine inequalities, not a prime scan or a numerical assumption in the theorem. For p=3,5 the new bound contributes no additional s. The exact preceding theorem is retained in the maximum.

The remaining coefficient bottleneck is the e<=(p-5)/2 condition in the square-zero rank-two semisimplicity/excursion analysis, not the earlier mixed-tail or two-large-block quotient cases. The new index dichotomy is substantially sharper than a rank-two multiplier slope bound on a graded tail: short-block excursions cannot destroy the leading long-block slopes, and the small total short-block dimension bounds the entire multiplier index. Further progress should exploit the special multiplier action on the rank-two leading algebra or sharpen the rank-one cutoff to control e. No complete resolution of unrestricted odd-prime Eggert, independent review, formal Lean proof, global priority determination, or verified solution-count increment is claimed.
