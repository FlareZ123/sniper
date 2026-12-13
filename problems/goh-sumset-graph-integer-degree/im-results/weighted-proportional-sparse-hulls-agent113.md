# Exact weighted sparse-hull envelope (Agent 113, 2026-12-13)

**Status:** author-level analytic companion theorem for every prime p >= 29 and every integer multiplicity h >= 1. Extends the ordinary proportional-hole results of Agent 82 and the exact weighted AP and half-hull results of Agent 97. Independent mathematical review and external priority assessment remain pending. No new original-problem count.

## 1. Statement

In F_p let B,C be disjoint nonempty sets, A=B union C, S=A+B, U=F_p\S, with sizes b,c,a,s,u. Write q(x)=|(x+C) intersect U|, t=min_{x in C} q(x), d for the ordinary minimum graph degree, and

    T_h = min_{x in C} (h*q(x)-1_{2x in U}).

Put m=(p+1)/2. The known sharp interval envelope W_h(p) is the maximum of the following three families:

    E_h: h*e*(m-2e)/(p-2e), 1<=e<=floor(m/3).
    H_h: (m+1-2v)*(h*v-1)/(p+1-2v), 1<=v<=floor((m+1)/3).
    J_h: k*(h*v-1)/(3k+v-2), 1<=k<v, k+2v<=m+1.

The corresponding interval pairs, up to simultaneous affine transformations, are E: B=[0,m-2e-1], C=[m-e-1,m-1]; H: B=[0,m-2v], C=[m-v,m-1]; and the short-B J pairs of the weighted half-hull theorem. We use its exact equality classification, including parameter ties.

**Theorem.** If at least one of the following holds, then b*T_h/s <= W_h(p), with equality only at the maximizing affine interval pairs of the known envelope:
* S lies in a generating-step progression of length s+H, with p>=1000H;
* B lies in such a progression of length b+H, with p>=100000H;
* C lies in such a progression of length c+H, with p>=7000H.

Conversely the maximizing interval pairs belong to this union (B and C are progressions) and attain W_h. In any individual branch retain precisely the maximizing pairs satisfying that branch's hypothesis. This is an exact theorem, not an O(H) approximation: the permitted number of holes can grow linearly in p. The unrestricted weighted problem remains open.

Dependencies: [weighted half-hull and integer tradeoff](weighted-half-hull-agent97.md), [weighted AP-B](weighted-progression-envelope-agent97.md), [weighted AP-C](weighted-progression-C-agent97.md), [weighted AP-S](weighted-progression-sumset-agent97.md), and Agent 82's [ordinary sparse S](prime-sparse-hole-S-agent82.md), [ordinary sparse B](prime-sparse-hole-B-agent82.md), [ordinary sparse C](prime-sparse-hole-C-agent82.md), [AP-C geometry](prime-progression-C-agent82.md) and [central-band lemma](central-sumset-band-agent82.md). The arguments below use Cauchy--Davenport, Vosper, Lev--Smeliansky as in the integer tradeoff, and Grynkiewicz, *The 3k-4 theorem modulo a prime: High Density for A+B*, Mathematika 71 (2025), e70030, [arXiv:2402.15028v1](https://arxiv.org/abs/2402.15028), Corollary 3.7. For sumset excess ell=s-(a+b-1)>=1 its sufficient hypotheses are b>=9(ell+2), u>=29(ell+2); it gives common-step hulls of A,B with A hull length at most a+ell.

## 2. Reductions and scalar comparisons

Let epsilon be 1 if some t-minimizing vertex has a good diagonal, 0 otherwise. For every integer h>=1, T_h=ht-epsilon: vertices with q(x)>t have weighted degree at least h(t+1)-1>=ht. At h=1 this also gives d=t-epsilon. If h=1 or epsilon=0, apply the corresponding ordinary sparse-hull theorem: b*T_h/(h*s)=bd/s<=F(p)=E_1, with its interval equality classification. All H=0 cases follow from the weighted AP theorems. Henceforth H>=1, h>=2, epsilon=1 and theta=1/h; write R=b(t-theta)/s. We may assume R>=W_h/h>=F(p)>3p/70. In particular S is proper; Cauchy--Davenport gives s>=2b+c-1>=2b+t-1. Thus b/s<=1/2, R<=b, R<=t/2, and

    b>3p/70, t>3p/35, u>=t,
    (s+1)^2 >= (2b+t)^2 >= 8bt > (12p/35)s,
    s >= p/3 for p>=315.

The last follows by dividing by s and using s+2+1/s<=s+3. Here all applications with H>=1 have p>=1000.

If b+2t<=m+1, b>=t and s>=2b+2t-2, compare R to the H term at v=t: b/(2b+2t-2) is strictly increasing in b for t>1. Equality requires b=b0=m+1-2t and s=2b+2t-2. For b<t, a denominator s>=3b+t-2 instead compares to J. For p>=1000 every J term is strictly below 3p/70: a putative J term above that baseline has s_J=3b+t-2>=2b+t-1 and s_J>=p/3, and 2b+4t<=p+3. The elementary quadratic inequality

    95bt <= 4(2b+4t)(3b+t)

follows from (48b-39t)^2+15t^2>=0 after expansion and scaling. It gives bt/s_J <= (4/95)(1003/1000)(1006/1000)p < 3p/70. Interchanging b,t gives 95bt <= 4(2b+6t)(2b+t). Thus in the positive-hole regimes only E and H can maximize. Under epsilon=1 equality is H (E has epsilon=0).

We also record a general **weighted inverse band** without a prescribed hull: in the epsilon=1 case with u>=2t-1, c>=2t-K and p>=210(K+2), the inequality is strict. Indeed if s>2b+2t-2, then b+2t<=m+1 and the H/J comparison is strict (when b<t, s>3b+t-2). Otherwise ell=s-(2b+c-1)<=K-1, and 2(s-b+1)<=s+2t<=p+1, so a+ell<=m. If ell=0 use Vosper; otherwise b>=9(K+2), u>=29(K+2) follow from the high-score bounds. The inverse theorem puts A in a half-hull. Its weighted theorem is exact, with epsilon=1 equality only at inclusive cliques, but t>K implies c>t. This contradiction proves the band.

## 3. Sparse sumset S: p>=1000H

Normalize the hull to a cyclic interval of length s+H<p (u>=t>H). Write D0 for its complementary interval of size u0=u-H and t0=t-H. At least t0 good partners per vertex have sum in D0.

Fix b* in B. C lies in a translate of the containing interval of S, of length s+H. Lift C there to integers. At each vertex, its D0-good sums use just one integer lift of D0, because its window has diameter at most s+H-1, whereas distinct copies of D0 are separated by a gap of s+H+1 between endpoints. A good edge forces the same lift at both ends; loops cause no difficulty. For each connected component, its least and greatest vertices have sum windows meeting in at most one label. Consequently u0>=2t0-1, i.e.

    u>=2t-H-1.                                                  (S1)

### 3.1 Nonmajority c>=2t0

If s>=2b+2t+H-2, (S1) gives b+2t<=m+1, and the denominator is strictly above the H or J comparator. Otherwise ell<=3H-2 and s-b+1<=m+H, using 2s-2b+2<=s+2t+H-1<=p+2H. The bounds b>3p/70 and u>=2t-H-1 give b>=9(ell+2), u>=29(ell+2). Use Vosper for ell=0, Grynkiewicz otherwise, to obtain an integer lift of A in a hull of length <=m+H.

All modular good partners remain integer good partners. Reduction of integer sums modulo p loses at most 2H labels, since the containing sum interval has length <=p+2H. The integer inclusive hole bound and integer tradeoff give

    b+c+t-1 <= m+H,
    s+2H >= 2b+c-1+min(b-1,t-1).

Since c>=2t-2H and t>4H, these imply b+2t<m+1, and s>2b+2t-2 if b>=t, or s>3b+t-2 if b<t. Thus the comparison is strict.

### 3.2 Majority c<2t0

If s+H<=m, the translate of the hull of S contains A in a half-hull; apply the weighted half-hull theorem. Otherwise u0<m. The intervals D0-x for x in C all avoid b*, so can be cut at b* into ordinary intervals. They intersect pairwise because each contains at least t0 of the c<2t0 vertices. Interval Helly implies a common point, giving C in a cyclic interval of length L<=u0. Normalize C into [0,L-1] with endpoints occupied. Actual inclusive good sums at its endpoints are in [0,L-1] and [L-1,2L-2], whose union is injective modulo p. Hence the stronger bound

    u>=2t-1.                                                    (S2)

The graph with sums in D0 is connected: every component has at least t0 vertices and c<2t0. In this lift all its good sums use one lift [l,r] of D0, with l<=L-t0 and r>=L+t0-2 by the endpoint counts. The set D0-C is the interval [l-L+1,r] (successive gaps of C are <=L-1<=u0-1), disjoint from B. Represent B in [r+1,p+l-L]. B's doubles avoid D0, giving two pools

    I=[r+1,h0], I'=[ceil((p+r+1)/2),p+l-L],
    h0=m-1+floor(l/2).

Reflection x -> L-1-x exchanges the pools.

**One pool:** after reflection b<=h0-r<=m+1-2t0-ceil((L-t0)/2)<=m-2t0, since L>=t=t0+H. Hence b+2t<=m+2H. All integer A+B sums lie in [r+1,p+l-1] of length s+H<p, so the integer sumset has size s and inclusive degree at least t. If b<t, its tradeoff gives s>=3b+t-2; the product 95bt above gives

    R <= (4/95)(1005/1000)(1006/1000)p < 3p/70.

If b>=t, s>=2b+2t-2, and (S2) yields b+2t<=m+1. Equality in the H comparison forces b=b0=m+1-2t, c=t, s=2b+2t-2. The prime p>=29 rules out b0=t (p=6t-3); thus b>t. Normalize the integer lift by gcd. With hull diameter D, the equal-diameter case diam(B)=D would force s>=2(b+c)-1, impossible. Otherwise Lev--Smeliansky gives s>=b+min(D,a+b-2); since s-b<a+b-2, D<=b+2t-2. The integer hole bound gives the reverse inequality. The hull is saturated, and the inclusive clique rigidity theorem in weighted-half-hull-agent97 applies: its step-three exceptions require b<=c, so only H remains.

**Both pools:** set X=B intersect I, Y=p+k-(B intersect I') with k=floor((l+r)/2). Since B+B avoids D0, X,Y are disjoint, with opposite colors separated by at least ceil(u0/2). Both lie in [n,h0], n=min(r+1,L+floor((u0-1)/2))>=L+t0-1. An opposite-colored consecutive pair in their union leaves at least ceil(u0/2)-1 holes. Consequently

    b <= h0-n+2-ceil(u0/2)
      <= m+2-3t0-ceil((L-t0)/2) <= m+1-3t0.

Now 2b+6t<=p+3+6H<=1.009p, and 2b+t<=s+1<=1.003s. Use the interchanged quadratic to obtain R<=(4/95)(1009/1000)(1003/1000)p<3p/70. This completes the sparse-S proof.

## 4. Sparse B: p>=100000H

We give a short cyclic covering lemma (an alternative to the greedy cover in Agent 82). For a cyclic interval I of length L and C0 subset I missing H points, and any set X,

    |(X+I) minus (X+C0)| <= 2H*ceil(p/L).

Partition the output circle into blocks of length <=L. Lift a block [a,b] and X periodically to the integers. The common intersection of all windows [z-L+1,z] for z in this block is [b-L+1,a]. If it meets X, one I translate covers the entire block. Otherwise every covered position uses a point in the left or right fringe of their union. The rightmost X in the left fringe covers all positions covered by that fringe; the leftmost X in the right fringe does likewise. Thus at most two translates suffice per block, and deleting the H holes of each loses at most 2H positions.

Shrink the B hull so endpoints are occupied; normalize it to I=[0,L-1]. We have L>=b>3p/70, so ceil(p/L)<=24. Set S*=A+I. It adds Delta<=48H labels and is proper, since u>=t>48H. If S* is one cyclic component, S lies in an interval with Delta holes; apply the sparse-S theorem (p>=1000Delta). Otherwise fill B'=I and remove its points from C, giving C'=C minus I. Its sumset S'=(A union I)+I=S*: indeed I+I is covered by the two endpoint translates already in A+I. The weighted minimum loses at most h(H+Delta), as each row loses at most H partners and Delta labels, each of weight <=h. In particular C' is nonempty and the filled minimum is positive, with T'_h/h>=t-1-49H>3.

For the filled AP-B instance with multiple components the normalized score R'=b'T'_h/(h*s') is at most 423p/10000 for p>=100000. Here are all the needed bounds, rather than assuming a qualitative gap:
* epsilon'=0: the ordinary multicomponent gap in the sparse-B proof is at most .0421p+1.
* epsilon'=1: cases i,ii,iii,v of weighted-progression-envelope-agent97 give respectively 2(p+3)/51+7/30, (p+3)/29+3/10, (p+3)/31+1/5, and 5(p+7/2)/132+33/128. Its c'>2p/3 bound is p/32+1/3. All are below .0423p.
* Its remaining isolated-B case iv has s'>=3b'+t'-2 and 2b'+2t'+2max(b',t'-1)-1<=p. If R'>=.0423p, then s'>=p/3 by the same squared-size argument (8*.0423p-3>=p/3 here). For b'<t' use 2b'+4t'<=p+3 and the 95bt quadratic; for b'>=t' use 4b'+2t'<=p+1 and (4b'+2t')(3b'+t')>=24b't' (difference 2(b'-t')(6b'-t')). These give respectively (4/95)(100003/100000)(100006/100000)p and (1/24)(100001/100000)(100006/100000)p, both below .0423p.

Since b'>=b and b/s<=1/2, we obtain

    R <= R'*(s'/s)+(b/s)*(H+Delta)
      <= [.0423*(1+144/100000)+49/200000]p < 3p/70.

Thus multicomponent completion is strictly subextremal. This proves sparse B.

## 5. Sparse C: p>=7000H

After shrinking the hull write C subset [0,q] with endpoints, H=q+1-c>=1, and g=q+1-t=H+c-t>=H. If C is an AP in any step the weighted AP-C theorem already applies. Assume it is not. The high-score bounds give b>300H, t>600H.

### 5.1 Exact margins and packing

If q>=m, the endpoint sum windows overlap in 2q-p+2 positions, so u>=p+2t-2q-2. CD gives s>=2b+q-H, hence q>=2b+2t-H-2, s+2H+2>=4b+2t and p+2H+2>=4b+3t. Using (4b+2t)(4b+3t)>=39bt yields

    R <= (1/39)(7004/7000)(7012/7000)p < 3p/70.

So q<=m-1. The endpoint windows are now injective together, with intersection just q; u>=2t-1, and each window [0,q], [q,2q] contains at most g forbidden labels from S. The whole band [0,2q] contains at most 2g such labels.

Use the inverse band of section 2 with K=31H (p>=210(31H+2)). Its strict exclusion leaves

    c<=2t-31H-1, q<=2t-30H-2, t-g>=30H+1.                     (C1)

B cannot meet [0,q]: a point z of B there bounds the endpoint minimum by min(z,q-z)+H<t, since all y in C with y-z in C are forbidden at 0, and likewise at q. Put l=min B=q+h_l, r=max B=p-h_r. At q, the shift h_l gives t<=h_l+H, so h_l>=t-H>q/2. If h_l<=q, possible good partners consist of occupied positions below h_l and positions whose shift back by h_l is a hole in [0,q-h_l]. The latter hole band lies inside [0,h_l-1], so their total is <=h_l. If h_l>q this bound is automatic since t<=q+1. Reflecting gives

    h_l,h_r>=t, B subset [q+t,p-t].

Let L=m-q-t, b0=m+1-2t=L+g. When L>=0 the lower and upper outer pools are [q+t,m-1] and [m+q,p-t], each of length L; the middle pool is [m,m+q-1]. Its occupancy is <=g: its self-sums, wrapped into [1,2q-1], number >=2*occupancy-1 and at most 2g. For L<0 only the middle is available, so b<=g.

For L>0 use the central-band lemma exactly as in weighted AP-C: translate the whole B window by -q-t into [0,2L+q-1], auxiliary modulus 2L+2q, band [2L-1,2L+2q-1] of length 2q+1. This band maps under adding 2(q+t) modulo p to [0,2q], without extraneous wrapped sums. Its at most 2g occupied positions imply 2b-2L-1<=2g, so b<=b0. For L=0 the middle occupancy bound gives this directly.

If both outer pools are occupied, reflect the upper into the lower so cross sums are q plus the differences. For L<=q their entire difference set lies in [-q,q] and occupies <=2g positions; total outer occupancy <=2g+1. Thus b<=3g+1. For L>=q+1, the mixed truncated-difference lemma in the weighted AP-C proof gives total outer occupancy <=L-q+2g+1 (the truncated count is <=2g<2q+1). Adding the middle gives

    b<=m-3t+g+3.                                                (C2)

### 5.2 Full translate clusters and missing labels

Use cyclic components of the full B+[0,q], not the possibly punctured B+C. There is an external gap because h_l,h_r>=t. Cluster i has B hull length W_i=b_i+G_i, and its full sum interval length W_i+q. Let J_i count missing labels of B_i+C inside that interval.

The greedy cover from the ordinary sparse-C proof applies unchanged: start at min B_i, select the furthest start at distance <=q+1, stop at max B_i. Successive two-step jumps are >=q+2; therefore (n_i-2)(q+2)<=2(W_i-1), and J_i<=H*n_i. Since q+2>3p/35, each J_i<=25H and for two clusters J_1+J_2<=27H by summing the jump bounds and using W_1+W_2<=p. Integer CD also gives J_i<=G_i+H.

We use the dense-end lemma, with its short proof: if b_i>H and 2(G_i+H-1)<q, then J_i<=H. The representation count for a full-interval sum z in [0,W_i+q-1] is min(z+1,W_i,q+1,W_i+q-z). A missing label has count <=G_i+H, since each hole destroys at most one representation of a fixed label. The middle two quantities exceed G_i+H; hence missing labels lie in the two end bands. Using the appropriate B endpoint charges them to disjoint C-hole bands, at most H total.

### 5.3 Multiple full components

For two clusters the mixed-sum interval geometry of weighted AP-C gives, after subtracting the missing labels,

    s>=b+2q-1+min(W_1,h_r)+min(W_2,h_l)-J_1-J_2
     >=b+2q-1+min(b,t+1)-27H.

The last minimum holds because both clusters are nonempty. For three or more, disjoint component CD gives s>=b+3q-3H; always s>=2b+q-H.

If one outer pool is empty, reflect to lower+middle. A full-component gap wholly within the lower pool costs >=q+1 holes, giving b<=L-q-1+g=m-3t-g+1, hence b+3t<=m+1. The interchanged 95bt product, 2b+t<=s+1 and p>=7000 give R<3p/70. Otherwise the two clusters lie wholly in lower and middle. Their hulls satisfy W_1<=L<h_r, b_2<=g. The minimum terms are >=b_1+G_1 and b_2+min(G_2,t-g), respectively. We have J_1<=G_1+H and J_2<=min(G_2,t-g)+H (if G_2>t-g, use J_2<=25H<t-g). Thus

    s>=2b+2q-1-2H=2b+2t+2g-3-2H.

If c>t, g>=H+1, this is strictly above 2b+2t-2, with b<=b0. If c=t, g=H and s>=2b+2t-3. For b<t this gives s>=3b+t-2, hence strict J. For b>=t, the inclusive clique packing theorem (weighted-half-hull-agent97, Thm. 5) forces b+2t<=m-1 for non-AP C. Write r0=b0-b>=2. Since b0<4t-4 by p<35t/3 and t>600H, r0(2t-2)>b0; this is exactly the strict inequality b/(2b+2t-3)<b0/(2b0+2t-2). Thus H is strict as well.

If both outer pools are occupied and L<=q, b<=3g+1 implies g>=100H. For two components with b<=t+1 the excess of the denominator over 2b+2t-2 is >=2g-1-27H>0. If b>t+1 it is >=t+2g-2-b-27H>=t-g-3-27H>0 by (C1). For three or more the excess is >=t+3g-1-b-3H>=t-2-3H>0. Compare with H or J using b<=b0.

If both outer pools are occupied and L>=q+1, (C2) yields 2(b+3t-g)<=p+7. The component and CD bounds give

    s+27H+3 >= max(2b+t+g, b+2t+2g+min(b,t)).

The polynomial product proved in weighted AP-C says (b+3t-g) times this maximum is >=25bt/2 for 0<=g<=t (the condition follows from (C1)). Hence

    25bt<=(p+7)(s+27H+3),
    R <= (1/25)(7007/7000)(7090/7000)p < 3p/70.

This exhausts the multicomponent possibilities.

### 5.4 One full component

Write W=b+G, J<=25H, and reflect so h_l<=h_r. If W<=h_l, B+B lies wholly in the external gap of the full translate interval. Thus s>=3b+c-2. When L>=0, b<=b0 gives strict J if b<t and the H denominator if b>=t; equality in the latter requires b=t=c=b0, impossible for prime p>=29. If L<0, b<=g and c=t+g-H>=t+b-H. Hence s>=4b+t-H-2 and p+H+3>=4b+3t. The product (4b+t)(4b+3t)>=28bt gives R<=(1/28)(7004/7000)(7009/7000)p<3p/70.

For W>h_l use the auxiliary central-band argument of the one-component AP-C proof: modulus W+h_r-1, interval of B offsets [0,W-1], external band [W-h_l,W+h_r-2]. Its occupied sum count is >=2b-(W-h_l)-2. The auxiliary sumset is proper, since otherwise the entire external gap would be in S, forcing u<=J<=25H contrary to u>=2t-1. Adding the full translate interval less its J missing labels gives

    s>=2b+q+h_l-2-J >= 2b+2t+g-3-J.                           (C3)

If L<0 then b<=g and b>300H, so (C3) is strictly above 2b+2t-2, and u>=2t-1 supplies b+2t<=m+1. If L>=0 and g>=25H+2 the same strict denominator bound holds. Remain L>=0, g<=25H+1, b<=b0. If b<t, s+J>=3b+t-2, so the 95bt product and 2b+4t<=p+3 give R<=(4/95)(7003/7000)(7081/7000)p<3p/70. Hence b>=t.

Set r0=b0-b. To compare (C3) to the exact H score, it suffices to prove

    J <= g-1+r0*(2t-2)/b0.                                      (C4)

Indeed then s>=b*(2b0+2t-2)/b0. Strict (C4) gives strict H. If both outer pools are occupied, L<=q is impossible since b<=3g+1<300H<b. With L>=q+1, (C2) gives r0>=t-g-2>572H, and (2t-2)/b0>1/2. This gives strict (C4).

Otherwise reflect to lower+middle. With no middle, A is in a half-hull and its weighted theorem applies. With middle, the lower occupancy exceeds g because b>300H>2g. Let m+j be the last occupied middle point. Each occupied lower point in the final j+1 positions before m gives a distinct B+B label in [0,j] after wrapping with m+j. At most g such labels are allowed by the endpoint window. Thus j+1<L, and with H_L the number of lower holes we have j+1-H_L<=g, H_L<=r0 (middle occupancy <=g). The full B hull length W<=L+j+1<=L+g+H_L<=b0+r0, so G=W-b<=2r0. If J>H the dense-end lemma forces 2(G+H-1)>=q, hence r0>=q/4-(H-1)/2>149H. Again J<=25H gives strict (C4).

If J<=H and c>t then g>=H+1 and (C4) holds, with equality possible only at r0=0,J=H,g=H+1. But r0=0 forces H_L=0 and middle occupancy g; j<=g-1 forces the middle to be the full initial g positions. Then B is a progression, and its exact weighted theorem disallows equality at c=t+1 in the epsilon=1 branch (H/J are inclusive cliques). If c=t, then g=H and the non-AP clique packing theorem gives r0>=2. Since r0(2t-2)>b0, the right side of (C4) exceeds H, so it is strict. All cases prove the required bound and equality classification. No finite sweep or assumption about the arrangement of the holes is needed.

## 6. Consequences and verification scope

This closes all three proportional sparse-hull regimes for every integer h, including noncliques and the good-diagonal branch. In particular it excludes any new weighted extremizer with a sparse B, C or S hull under the stated thresholds. It also supplies the no-prescribed-hull inverse band of section 2.

As another immediate consequence, for an inclusive clique (t=c), let D=m+1-b-2c>=0. The disjoint difference-support packing in the weighted half-hull theorem gives e_C+2e_B<=2D, where e_C=|C-C|-(2c-1) and e_B=|B-C|-(b+c-1). If D<=3p/14000, the weighted bound follows. Indeed D<=1 gives C AP by that theorem. Otherwise a high-score counterexample has b>3p/70,c>3p/35, and some excess e in {e_C,e_B} is <=2D/3<=p/7000. If e=0 use Vosper on that pair. Otherwise its two summands both have size >=9(e+2), and the complement of its sumset has size >=29(e+2): the latter follows from the other disjoint supports (at least b+c-1 in either case) and the high-score bounds, with p>=9334 when D>=2. Corollary 3.7 puts C in an affine hull with <=e holes. The new sparse-C theorem applies. Hence there is a proportional packing-deficit exclusion for inclusive cliques, uniform in h.

The scalar constants and key inverse/margin/deficit inequalities are checked in Lean 4.36.0-rc2, [GohWeightedSparse113.lean](../sims/GohWeightedSparse113.lean), with no sorry and warnings treated as errors. Two fixed constant declarations are axiom-free; the six general arithmetic declarations report only standard Lean axioms. The set geometry and external additive-combinatorial theorems are analytic dependencies, not full kernel formalizations. All claims here are author-level; independent reviewers should check the geometric transfers and exact equality cases. No general unrestricted prime or aperiodic composite theorem, no external novelty certification, and no new original-problem increment is asserted.
