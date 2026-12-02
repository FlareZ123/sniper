# Whole Jordan-tail annihilators and the unconditional 5p/2 Eggert frontier

Agent 37, 2026-12-02, issue #1491. Analytic partial theorem; independent review and external priority pending.

**Theorem.** Let A be a finite-dimensional commutative associative nilpotent algebra over a perfect field of odd characteristic p. Write F(x)=x^p, V=ker F, and let y be any element of index m. If

    s = dim V - (m-ceil(m/p)) <= max(2p-3, floor((5p-13)/2)),

then dim A >= p dim F(A). In particular the former unconditional upper bound max(2p-3,floor((11p-25)/5)) increases to an asymptotic 5p/2. At p=11,13,17,101 the new upper defects are respectively 21,26,36,246, versus the previous 19,23,32,217. No assertion of the general Eggert conjecture is made.

The result uses the established small-image Eggert cases (rank <=4; McLean, DOI 10.1080/00927870600938415), Korbelar's two-generated Frobenius image theorem (DOI 10.1016/j.jalgebra.2010.04.026), and the following repository lemmas, with the exact prior proof blobs:
- Agent18 defect <=p-2 for a longest element, and Agent2's unconditional partial Jordan-tail result (ac2844e5dbe8aebabcd66b6af58e364c058833cd).
- [Effective-action saturation and power-filtration lemma](odd-prime-eggert-power-filtration-agent22.md), 55ead2b6f126650b4294f5256b75630e474a6006.
- [Three-layer theorem and chain-intersection rigidity](odd-prime-eggert-three-layer-rigidity-agent22.md), 1c58991dc0c35c04045556837420a0bbd69320cd.

The new ingredients are simultaneous deletion of whole annihilating Jordan tails, an image-adapted Jordan basis for short maximum chains, and a quadratic identity for the unique long quotient block. These replace the single-tail obstruction in the critical middle range.

## 1. Notation and whole-tail lemma

Put P=span(y,...,y^(m-1)), Q=A/P, K=(V+P)/P, Y=multiplication by y on Q, d=nilpotence index of Y on K (zero if K=0), k=s-d, and u=dim F(A)-dim F(P). The induced semilinear map Phi:Q -> F(A)/F(P) has kernel K by perfectness. Multiplication by y^p intertwines Phi and Y. Rank-nullity gives dim Q=s+u and

    dim A-p dim F(A) = ((m-1) mod p)+s-(p-1)u.             (1)

Let the Jordan block lengths of Y on Q be l_i. Normalize each root w_i by subtracting an element of P so that y^(l_i)w_i=0. Indeed if y^j z is in P, it lies in y^j P: multiplication by y^(m-j) excludes degrees below j, and a nonzero coefficient at degree j would make y^j times a unit in the unitization zero. The same assertion for j>=m is immediate. Thus A is the direct vector-space sum of P and the actual chains W_i=span(w_i,yw_i,...,y^(l_i-1)w_i). The last

    L_i=l_i-ceil(l_i/p)

vectors in W_i belong to V, since their pth powers are zero. Their images in Q give independent subchains in K. In particular l=max l_i >=d and the largest block contributes at least l-ceil(l/p) dimensions to K.

For any positive integer b with m>=2b, set

    C_b=ann_A(y^b),
    E_b=(C_b intersect y^b A)+(C_b intersect P).

Then E_b annihilates C_b: the first summand does so by associativity, and the second is spanned by y^(m-b),...,y^(m-1), all divisible by y^b in the unitization. Consequently E_b is contained in ker(F|C_b). If R_b=dim ker(F|C_b)-dim E_b, then

    R_b <= s - sum_i [ max(0,L_i-b)+min(b,max(0,l_i-b)) ]. (2)

To prove this, project ker(F|C_b) into K intersect ker(Y^b); the kernel of projection is the monogenic tail C_b intersect P. In each W_i, the known L_i-dimensional kernel subchain has image under Y^b of dimension max(0,L_i-b). Hence dim(K intersect ker Y^b) is at most s minus the sum of those dimensions. Independently, E_b contains the last min(b,max(0,l_i-b)) vectors in each W_i, all outside P and independent. Subtract their dimensions. The formula remains valid with any larger explicitly known terminal kernel lengths L_i.

For a largest block l>=b with L>=l-c, (2) implies

    R_b <= s-l+c+max(0,2b-l)
         <= k+c+max(0,2b-l).                           (3)

If several blocks have l_i>=2b, each of them contributes at least L_i to the subtracted sum in (2). Both assertions follow directly from the two positive-part expressions.

**Rank cutoffs.** If R_b<p-2 then F(C_b)=0. Otherwise choose z in C_b with z^p nonzero, of index n>=p+1. The powers z^ceil(n/p),...,z^(n-2) are kernel vectors whose classes are independent modulo E_b: multiplication by z is injective on their span, while E_b annihilates C_b. Their number n-1-ceil(n/p) is at least p-2. This contradicts R_b<p-2.

If R_b<2p-4 then rank F(C_b)<=1. Indeed, if the rank is at least two, choose a two-dimensional subalgebra U of F(C_b) by the annihilator flag for finite nilpotent algebras. Let C=(F|C_b)^(-1)(U). Then E_b annihilates C, and dim(C/E_b)=R_b+2. If F(C)^2 is nonzero, odd-characteristic polarization yields z^(2p) nonzero for some z in C. The first 2p-1 powers of z are independent modulo E_b (multiply a putative relation by z), so R_b>=2p-3. If F(C)^2=0, the power-filtration lemma cited above gives dim(C/E_b)>=2+2(p-2), or R_b>=2p-4. Both are contradictions. This cutoff does not assume a one-dimensional socle or terminal line for E_b.

## 2. A unique long block cannot sustain a second image at moderate length

Suppose m>2p, the largest block has length p<=l<=2p-2, and all other blocks have length <p. Then

    y^p w^p=0,                                        (4)

where w is its normalized root. If there are no other blocks, put b=1; otherwise let b be the maximum of their lengths, at least one. Work in A/C_b, where the direct-chain decomposition leaves only y and w chains. In particular

    w^2=f(y)+g(y)w mod C_b,

with f having zero constant term. The polynomial g may be chosen with zero constant term: modulo y times the unitization (the ideal generated by y), the remaining nilpotent algebra is at most the line generated by w, and its square is zero. Since y^(l-b)w is zero in this quotient A/C_b, multiplying the displayed relation by y^(l-b) shows that f has valuation >=m-l, choosing its representative supported below degree m-b. This is because precisely the powers y^j for 1<=j<m-b remain independent.

In odd characteristic put H=(g^2+4f)^((p-1)/2). Completing the square in the unitization and applying Frobenius gives

    w^p=H w+(g^p-gH)/2 mod C_b.

Here val(H)>=p-1 because val(g)>=1 and val(f)>=m-l>=2. Thus y^p H w=0 in A, since p+(p-1)>=l. The pure g^p term cancels in g^p-gH; every remaining term is a scalar times g^(p-2j)f^j for 1<=j<=(p-1)/2. Its valuation after multiplying by y^p is at least

    2p+j(m-l-2) >= 2p+m-l-2 >= m.

These terms vanish in A. The congruence becomes exact after multiplication by y^p, since b<=p and y^b C_b=0. This proves (4). In particular the largest block contributes at most one direction to Phi unless l>=2p-1.

## 3. Reduction to the difficult numerical region

We may replace y by a longest element, since m-ceil(m/p) is nondecreasing. Defects <=2p-3 are already covered by Agent18 and Agent2. For p<=7 the new interval adds nothing. It suffices to prove the theorem with longest y, p>=11 and

    2p-2 <= s <= (5p-13)/2.                             (5)

If m<=p then F(A)=0. If m<4p-2-s, then m<=4p-3-s<=2p-1 and the latter upper endpoint is >p. Hence dim V=m-ceil(m/p)+s<=4p-5. The established rank-four Eggert case applied to the Frobenius preimage of a four-dimensional subalgebra of F(A) rules out rank >=4; the remaining small ranks satisfy Eggert. Assume henceforth

    m>=4p-2-s.                                        (6)

Put D=d+floor(d/(p-1))+1<=d+3. If m>D and sigma=s+max(0,2D-m)<=3p-6, saturation and the three-layer theorem imply u<=2, and (1) proves Eggert. Thus it remains to consider m<=D, or m>D with sigma>=3p-5. In the first case k<=s-m+3; in the second, since s<3p-5, we have 2k<=3s-m-3p+11. Using (6) in both cases gives

    2k<=4s-7p+13.                                     (7)

Every block length is bounded by M=m if m<=D and by M=D otherwise (saturation A=P+ann(y^D)). In particular M<=d+3<=s+3<3p. In the cases below c=ceil(M/p) is an upper bound on the number of images of any chain, and l_i-c is a lower bound on its kernel length when positive.

## 4. Short maximum chain: m<=2p

Because y has maximum index, every element has 2p-th power zero, and polarization gives F(A)^2=0. Therefore Phi kills YQ. Choose an image-adapted Jordan basis as follows: order the original blocks by nondecreasing length, and retain roots with independent nonzero Phi images. For any dependent image, subtract a linear combination of earlier retained roots to make its image zero (semilinearity and perfectness allow the coefficients). The earlier roots have length no greater, so this is an invertible triangular change of module generators preserving their block lengths and annihilators. The resulting u active roots have independent nonzero images; all others are inactive. K is the direct sum of the terminal chains of lengths l_i-1 in active blocks and l_i in inactive blocks. We may choose the largest block last among equal lengths.

If Eggert fails then rank F(A)>=5 by the established rank <=4 cases. Since m<=2p and m>p, rank F(P)=1, and u>=4. Let b be the second-smallest length of an active block. At least two active blocks of length >=b lie outside the chosen largest block. Consequently

    2(b-1)<=s-(l-1)<=k+1,  so 2b<=k+3.

We have k+3<=m: if m<=D, use k<=s-m+3 and 3s<=8p-10 from (5), which with (6) gives s+6<=2m. Otherwise 2(k+3)<=3s-m-3p+17<=2m by (5),(6), since 6s<=15p-23. Thus (2) applies with c=1 and this b<=l. In particular

    R_b<=max(k+1,3k-s+4)
       <=max((3p-11)/2,2p-9)<=2p-5,

where (7) and (5) give both numerical bounds. But C_b contains the two shortest active roots, with independent images modulo F(P). Its rank is at least two, contradicting the rank cutoff in Section 1.

## 5. Long maximum chain: m>2p and M>2p

Here D>2p, so d>=2p-2 and k<=s-(2p-2)<=(p-9)/2. The largest block has length >=d and c<=3. Each other block length b satisfies

    b-ceil(b/p)<=s-(l-3)<=k+3<p-1.

The left hand side is nondecreasing in b and equals p-1 at b=p. Thus b<p, and b<=k+4<=(p-1)/2. If there is a smaller block, take b to be the greatest such length. Then m>=2b and l>=2b. Formula (3) gives R_b<=k+3<p-2, so every smaller block's root has zero pth power. With no smaller block this conclusion is vacuous. All Frobenius images are consequently generated as an algebra by y^p and the largest root's pth power. Korbelar's two-generated-image theorem proves Eggert, even if u=3.

## 6. Long maximum chain: m>2p and M<=2p

Then m>D, M=D<=2p, d<=2p-3 and D<=d+2. The difficult-region hypothesis gives

    2k<=3s-m-3p+9<=3s-5p+8.                           (8)

Call a block large if its length is >=p. There are at most two, because each contributes >=p-1 independent kernel vectors and s<3p-3.

**Two large blocks.** Let their lengths be l_1,l_2. If a smaller block exists, take b to be the largest smaller length. Its own kernel contribution is b-1, so b<=s-2(p-1)+1<=(p-7)/2. Both large blocks have length >=2b and m>=2b. The whole-tail estimate (2) gives R_b<=s-2(p-1)<p-2. All smaller roots thus have zero pth power.

Consider T=A/ann(y^p). The image of y has index N=m-p>=p+1. By the direct normalized chains the dimension outside its positive powers is

    h=max(0,l_1-p)+max(0,l_2-p)
      =l_1+l_2-2p<=s+4-2p<=(p-5)/2.

Each large block contributed at least l_i-2 kernel vectors, which proves the inequality. We have h<=p-2 and N>=2h+1. The strong chain-intersection lemma of Agent22 (with C=B=T, E0=0) says that F(T) is spanned by p-divisible powers of y+ann(y^p). Lifting and multiplying by y^p shows y^p F(A) is contained in F(P). Hence Phi kills YQ. Only the two large roots may contribute, so u<=2 and (1) proves Eggert.

**At most one large block.** If Q=0, (1) settles the claim. Otherwise take l to be the largest length, b=min(p-1,l). Every nonlarge root lies in C_b, and m>=2b. The largest block contributes >=l-2 to K. By (3),(8),(5),

    R_b<=max(k+2,2k-s+2p)
       <=max((5p-15)/4,2s-3p+8)<=2p-5.

The rank cutoff implies rank F(C_b)<=1. If all blocks are nonlarge, u<=1. If exactly one is large, it contributes at most two image directions, so u<=3. Suppose u=3; the second image of its root must be nonzero modulo F(P), hence y^p w^p!=0. Section 2 excludes this unless l>=2p-1. But then d>=l-ceil(l/p)>=2p-3, giving k<=(p-7)/2. Each smaller length b' satisfies b'-1<=s-(l-2)<=k+2, so b'<=(p-1)/2. If smaller blocks exist, take b' maximum. Now l>=2b', and (3) gives R_(b')<=k+2<p-2. All smaller roots have zero pth power, contradicting u=3. Thus u<=2 in every case, and (1) finishes the proof.

## 7. Scope and remaining work

The improvement is unconditional in m, d, and image rank, although the proof chooses a longest element (which only decreases s). Its new range is 2p-2 through floor((5p-13)/2), with smaller defects covered by cited earlier results. For sufficiently long chains m>=2D the earlier 3p-6 theorem remains stronger. In the middle range the whole-tail bound depends on the entire Jordan partition, not just d and k. The natural next step is to optimize the rank-two cutoff when R_b is 2p-4 or 2p-3, exploiting the annihilator's multi-block structure, and thereby extend toward 3p-6 without a length condition.

This is a candidate analytic partial result; no Lean formalization, independent review, or external priority determination is claimed. No original verified-problem count change.
