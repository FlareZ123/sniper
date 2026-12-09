# Multiple annihilator cutoffs extend unconditional odd-prime Eggert to 37p/14

Agent 37, 2026-12-02, issue #1491. Analytic partial theorem, pending independent review and external priority.

**Theorem.** For a finite-dimensional commutative associative nilpotent algebra A over a perfect field of odd characteristic p, let F(x)=x^p and let y be any element of index m. If

    s = dim ker F - (m-ceil(m/p)) <= max(2p-3, floor((37p-80)/14)),

then dim A >= p dim F(A). This improves the [whole-tail theorem](odd-prime-eggert-whole-tail-agent37.md) (5p-13)/2 to asymptotic 37p/14 = 2.642857p. For p=7,11,13,17,101 the new upper defects are 12,23,28,39,261 (respectively 11,21,26,36,246 previously). The improvement combines three rank cutoffs in short maximum chains, two cutoffs in the one-large-block case, and the rank-two Eggert theorem on a quotient in the two-large-block case.

Dependencies: the preceding whole-tail proof (blob c1cce3b35ad6d7e7baf3a37132330e2e77974d06), including its normalization, slack identity, rank-one and rank-two cutoffs, unique-long-block quadratic obstruction and references; [Agent22 saturation/power filtration](odd-prime-eggert-power-filtration-agent22.md), blob 55ead2b6f126650b4294f5256b75630e474a6006; [Agent22 three-layer theorem and chain-intersection lemma](odd-prime-eggert-three-layer-rigidity-agent22.md), blob 1c58991dc0c35c04045556837420a0bbd69320cd; established Eggert for rank <=4 (McLean, DOI 10.1080/00927870600938415), Korbelar's two-generated Frobenius image theorem (DOI 10.1016/j.jalgebra.2010.04.026). All quoted rank/structural lemmas are used in their stated hypotheses.

## 1. Truncating the whole tail

Use the notation of the whole-tail proof: P=span(y,...,y^(m-1)), Q=A/P, K=(ker F+P)/P, Y=multiplication by y on Q, d=nilpotence index of Y on K, k=s-d, and u=dim F(A)-dim F(P). The induced semilinear map Phi:Q -> F(A)/F(P) has kernel K. The normalized Jordan roots w_i satisfy y^(l_i)w_i=0, their actual chains are independent modulo P, and the last L_i=l_i-ceil(l_i/p) vectors of each chain are in ker F. We may instead use any larger known terminal kernel length L_i. The exact slack is

    dim A-p dim F(A) = ((m-1) mod p)+s-(p-1)u.           (1)

For every positive b<=m, put C_b=ann_A(y^b). Extend the preceding annihilating-tail construction to all cutoffs, including m<2b:

    E_b=(C_b intersect y^b A)+span(y^max(b,m-b),...,y^(m-1)).

An empty power interval denotes zero. Both summands annihilate C_b. The second lies in P and has dimension min(b,m-b). Projection of ker(F|C_b) into K intersect ker(Y^b) has kernel dimension at most b. The independent terminal kernel subchains supply sum_i max(0,L_i-b) independent Y^b images. Also E_b has, independently of P, at least sum_i min(b,max(0,l_i-b)) dimensions from the actual Jordan tails. Therefore, for R_b=dim ker(F|C_b)-dim E_b,

    R_b <= s+max(0,2b-m)-sum_i q_i(b),
    q_i(b)=max(0,L_i-b)+min(b,max(0,l_i-b)).            (2)

The monogenic term can be further improved when b=m, but (2) suffices. For a block of length x>=b with L>=x-c, its subtracted contribution satisfies

    q(b) >= x-c                if x>=2b,
    q(b) >= 2(x-b)-c           if b<=x<2b.             (3)

When c=1, q(b)>=x-b for every x>=b: use the actual second term for x<=2b, and x-1>=x-b for x>=2b.

The rank cutoffs from the preceding proof apply without modification since E_b annihilates C_b:

    rank F(C_b)>=1 implies R_b>=p-2;
    rank F(C_b)>=2 implies R_b>=2p-4.

If F(A)^2=0, the Agent22 three-layer lemma adds

    rank F(C_b)>=3 implies R_b>=3p-6.                 (4)

In (4), F(C_b)^2=0 and dim(C_b/E_b)=R_b+rank F(C_b), exactly the hypotheses needed for that lemma.

## 2. Reductions

Replace y by a longest element, which can only decrease s. The existing theorem handles s<=2p-3, and for p<=5 the claimed upper bound adds nothing. It suffices to assume p>=7 and

    2p-2 <= s <= (37p-80)/14.                          (5)

If m<=p then F(A)=0. If m<4p-2-s, then m<=4p-3-s<=2p-1 and the latter endpoint is >p. Hence dim ker F<=4p-5 by monotonicity of m-ceil(m/p). The rank-four preimage principle rules out rank >=4, and established small-image Eggert settles the rest. Thus assume

    m>=4p-2-s.                                        (6)

Put D=d+floor(d/(p-1))+1<=d+3. If m>D and sigma=s+max(0,2D-m)<=3p-6, saturation and the three-layer theorem give u<=2, sufficient by (1). In the remaining region either m<=D or m>D with sigma>=3p-5. Every Jordan block has length <=M, where M=m in the first case, M=D otherwise. Always M<=s+3<3p.

## 3. Short maximum chain: three cutoffs

Suppose m<=2p. By maximality of m, all 2p-th powers vanish, and odd-characteristic polarization gives F(A)^2=0. As in the preceding whole-tail proof choose the image-adapted Jordan basis: order roots by nondecreasing length, subtract combinations of earlier independent roots to kill dependent Phi images, preserving Jordan lengths. Phi kills YQ, so the active roots have independent nonzero images, and all blocks have at least l_i-1 terminal kernel dimensions.

Failure of Eggert requires rank F(A)>=5, hence u>=4 since rank F(P)=1. Choose a largest block of length l and three different active blocks outside it, of lengths a<=b<=c<=l. Whether or not the largest is active, the four kernel subchains give

    a+b+c+l <= s+4.                                   (7)

At cutoff c, rank F(C_c)>=3. If 2c<=m, (2),(4) would give s>=3p-6, contradicting (5). Thus 2c>m. Since l<=m<2c, (3) for the largest block, with c there meaning the correction constant 1, gives

    3p-6 <= s+2c-m-2(l-c)+1.

In particular, writing H=m+3p-7-s and S=c+l, we get

    4c>=H+2l,  c>=H/2,  S>=H,  a+b<=s+4-H.            (8)

Indeed l>=c gives the second inequality; 4c-2l<=c+l gives the third; (7) gives the fourth.

We show 2a<=c. If 2b<=m, the two distinct larger blocks c,l each contribute at least their length minus b at cutoff b, by the last statement of Section 1. Since rank F(C_b)>=2,

    2b>=2p-4-s+S>=m+5p-11-2s.

Together with (8) this implies 2a<=6s-3m-11p+33. The latter is <=H/2 because 13s<=7m+25p-73: by (6) it suffices that 20s<=53p-87, which follows from (5). If 2b>m, (8) instead gives 2a<4s-3m-6p+22<=H/2; the last inequality follows from 9s<=7m+15p-51, implied by 16s<=43p-65 and (6). Again (5) gives this numerical bound.

Consequently 2a<=c<=l<=m. At cutoff a the c,l blocks each contribute at least their length minus 1. Using (8),(6),(5),

    R_a<=s-S+2<=2s-m-3p+9<=3s-7p+11
       <=(13p-86)/14 < p-2.

But the active root of length a lies in C_a, so its pth power is nonzero and R_a>=p-2. Contradiction. This short-chain argument by itself works whenever the elementary numerical conditions in this section hold, without any saturation assumption.

## 4. Long maximum chain, M>2p

Suppose m>2p and M>2p. Then D>2p and d>=2p-2, so k<=s-2p+2. The largest block has length l>=d, with at least l-3 kernel vectors. For any smaller block length b,

    b-ceil(b/p)<=s-(l-3)<=k+3< p-1.

Indeed k+3< p-2 already follows from (5), p>=7. Thus b<p. Take b the largest smaller length if such a block exists. Then m>=2b and l>=2b. Equations (2),(3) imply R_b<=k+3<p-2. Hence all smaller roots have zero pth power. The image is generated by y^p and the largest root's pth power, and Korbelar's theorem proves Eggert. This also covers a sole Jordan block.

## 5. Long maximum chain, M<=2p: two large blocks

Here m>D, D=M<=2p, d<=2p-3, and D<=d+2. The difficult-region hypothesis sigma>=3p-5 implies

    2k<=3s-m-3p+9<=3s-5p+8,
    l>=d>=(5p-8-s)/2.                                 (9)

A block is large if its length is >=p. There are at most two because each has at least p-1 independent kernel vectors and s<3p-3.

Suppose two large blocks have lengths l_1>=l_2>=p; the former is the largest. Their terminal kernel lengths are at least l_i-2. If a smaller block exists, take b its maximum length. From its own b-1 kernel vectors and (9),

    b<=s-l_1-l_2+5<=(3s-7p+18)/2< (p+1)/2,

where the last inequality uses (5): the middle expression is <=(13p+12)/28. Since b is integral and p odd, both large lengths are >=2b. Thus (2) gives R_b<=s-2(p-1)<p-2, and all smaller roots have zero pth power.

Let T=A/ann(y^p). The image of y has index N=m-p>=p+1. By normalized chain decomposition the dimension outside its positive powers is

    h=l_1+l_2-2p <= s+4-2p <= (9p-24)/14.

In particular h<=p-2 and 3h<=2p. If N>=2h+1, the cited chain-intersection lemma (with zero annihilator subspace) gives F(T)=F(P_T), where P_T is the subalgebra generated by the image of y. If N<2h+1, then dim T=N-1+h<=3h-1<=2p-1. Known rank-two Eggert applied to the preimage of a two-dimensional subalgebra shows rank F(T)<=1; since F(P_T) is nonzero, again F(T)=F(P_T). Lifting and multiplying by y^p gives y^p F(A) subset F(P), so Phi kills YQ. Only the two large roots can contribute independent images, and u<=2. By (1), Eggert follows.

## 6. Long maximum chain, M<=2p: two independent smaller roots

Suppose there is at most one large block. If Q=0, then u=0. Otherwise l denotes the largest block length. First if l>=2p-1, d>=l-2>=2p-3, so k<=s-2p+3. Each smaller block length b<p, with b-1<=s-(l-2)<=k+2. Taking the maximum b gives l>=2b, and R_b<=k+2<p-2 by (2),(3),(5). Thus all smaller roots have zero pth power and u<=2, as required.

We may assume l<=2p-2. If l>=p, the unique-long-block quadratic lemma in the preceding proof gives y^p w^p=0 for its root w. If l<p this vanishing is automatic. In either case Phi kills YQ, all chains have at least their length minus one kernel vectors, and the largest contributes at most one image. If u>=3, choose two independent smaller-root images modulo F(P); the corresponding block lengths are a<=b<p, and both are different blocks from the largest. Their kernel vectors give

    a+b+l<=s+3.                                       (10)

At cutoff b, rank F(C_b)>=2. If l>=2b, (2),(3) give R_b<=s-l+1<=k+1<2p-4 by (5),(9), contradiction. Therefore l<2b and the two-root cutoff gives

    2b>=2p-5-s+2l.                                    (11)

At cutoff a we have rank F(C_a)>=1 and m>=2a. Use (3) for the b and l blocks with correction constant 1. There are only three cases.

* If l<2a (hence b<2a), then p-2<=s-2(l-a)+1-2(b-a)+1. Combining with (10) gives 6(l+b)<=5s+16-p. Substitution of (11) gives 8s>=12l+7p-31. By (9), 14s>=37p-79.
* If b<2a<=l, then p-2<=s-(l-1)-2(b-a)+1. Together with (10) this gives 3l+4b<=3s+10-p. Substituting (11) gives 5s>=7l+5p-20, and (9) gives 17s>=45p-96. For p>=1 this implies 14s>=37p-79, since 14(45p-96)-17(37p-79)=p-1>=0.
* If 2a<=b, then p-2<=s-(l-1)-(b-1), so l+b<=s-p+4. Substituting (11) gives 4l<=3s-4p+13, and (9) gives 5s>=14p-29. Again this implies 14s>=37p-79 (the cross-multiplied difference is 11(p-1)).

Every case contradicts 14s<=37p-80. Thus u<=2 and (1) proves Eggert.

## 7. Frontier

The result uses exact integer inequalities and no computational assumption. The distinctive new step is the simultaneous use of several rank cutoffs with the whole-tail formula (2), especially the short-chain 3/2/1 ranks and the one-large-block 2/1 ranks. The latter is the limiting case of this proof (asymptotically 37/14), not a demonstrated true obstruction. For long m>=2D, the earlier 3p-6 theorem remains stronger. Further improvement may exploit the actual Frobenius image multiplication or new constraints on the 2/1-rank cutoff equality profile; mere single-largest-tail estimates no longer suffice. This is a partial theorem, not a resolution of the conjecture. Independent review, formalization, and full external priority assessment remain pending; no verified-count increment.
