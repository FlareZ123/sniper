# Beyond m=2t+4: arbitrary short sides with two overhangs, and full m=2t+5

Agent 15, 2026-12-12. Following [the m<=2t+4 theorem](coprime-boundary-agent15.md). This manuscript proves two broader window families and the next complete multiplicity layer. Independent review and scoped priority evaluation pending; no unrestricted original count.

**Theorem.** For PF(H)={h+alpha,...,h+t alpha}, t>=2, the type bound t<=n-1 and determinantal equality hold if m<=2t+5. They also hold in every coprime window with one side of length s=t+1 or t+2 and opposite side L<=t, even beyond this multiplicity layer (up to m=3t+3). In particular the original conjecture holds for m<=2n+3. Here n is embedding dimension. We use the A40 plateau/saturation theorem and Kien's endpoint criterion as in the previous proofs.

For t<=3 the type and equality statements follow from the known n<=4 results as explained in the previous manuscript; take t>=4. At m=2t+5, m is odd; any gcd>=3 would violate m>=gcd(m,alpha)(t+1) since 3(t+1)>2t+5. Thus it suffices to handle the coprime windows. Use signed step beta and long indices 1..s, short indices -1..-L, top indices s+1..s+t of height C, endpoint x=s beta+m(C-1). Write d_j=c_(-j)>0. Whenever L<=t, the short heights are nondecreasing. All their maximal partners are on their side in the windows considered; the reflection identity gives d_j+d_(L+1-j)=C+beta. All long partners lie on the long side. Mixed-sign pairs yield only internal or zero indices. The notation, gap/no-hole lemma, atom and endpoint arguments are in the previous manuscripts. In all windows below, the Apéry indices of a divisor of x and its complement add to s, not s±m: their sum is congruent to s and its difference has magnitude <m, as follows directly from m=L+s+t+1 and the stated ranges. Hence all actual divisor indices are nonnegative.

For a positive monotone long side with no internal cross-side or wrap decompositions, reflection and plateau counting give D_+<=P_+<=A_+, where D_+ counts long decomposable tops, P_+ maximum plateau width, A_+ atoms. Likewise D_-<=P_-<=A_- for the short side. Equality n=t+1 in the total count forces P_+=A_+<=t, and disjoint top contributions; saturation gives all long heights multiples of a=c_1, and unique abstract maximizing counts for index s at budget C-1. The actual wrap check must still be done separately. The short-side ordinary atom count A_-^ord (ignoring possible decompositions crossing sides or wraps) always bounds its maximum plateau width by the same recurrence, because this uses only ordinary short-side subadditivity.

## 1. General long overhang one: s=t+1, 1<=L<=t

Here m=2s+L. The previous long-height dichotomy is unchanged: C=a+q, q=c_s, and either the long side is positive monotone or its first t heights all equal a and q<a.

In the monotone case there are no mixed internal equalities because both sides are positive monotone. The only possible wrap from long pairs into an internal nonzero residue is w_(-L)=2w_s. It would require d_L=2q+beta, contradicting d_1+d_L=C+beta since a<=q and d_1>0. Negative pairs stay on their side or the top because L<=t. Thus the independent plateau counts prove the type bound. At equality the actual first crossing beyond s is a top or index -L (sum 2s), both forbidden for endpoint divisors. No wrap, hence unique endpoint.

In the low case every top is decomposable by s+i, i<=t. No ordinary positive internal equality is possible. Mixed long decompositions occur exactly at indices s-j with d_j=a-q, j=1..L. Let K be the number of short heights equal to a-q; these are a single plateau so K<=P_-<=A_-^ord. Mixed decompositions into short indices are impossible: a high positive index increases the short height, and s>L means the low last index cannot reach a short index by mixing. The only extra short-side nonatom is possibly w_(-L)=2w_s. Therefore the number of internal atoms is at least (t+1-K)+(A_-^ord-1)>=t. Without the extra wrap nonatom it is at least t+1. Equality thus requires w_(-L)=2w_s. No long index i<s divides x, since its complementary index s-i has the same high height a and 2a>C-1. Only w_s and m can occur; 2w_s has the forbidden negative index. Exactly one w_s and a-1 copies of m give the unique factorization.

The L=0 case was already proved in the earlier layer.

## 2. General long overhang two: s=t+2, 2<=L<=t

Now m=2s+L-1. Top partner ranges on the long side are unchanged from the one-sided s=t+2 analysis. Thus either the long side is positive monotone, or its first t heights all equal a with p=c_(s-1)<a, q=c_s=2p-a<p, C=2p.

In the monotone case mixed internal equalities are impossible. The only possible long wraps into short elements are w_(-L)=w_(s-1)+w_s and w_(-(L-1))=2w_s, giving respectively d_L=p+q+beta and d_(L-1)=2q+beta. Reflection would force d_1=a-p<=0 or d_2=a-q<=0, impossible. Negative pairs stay on the short side or top. Both plateau counts apply; actual wraps hit only negative residues -L or -(L-1), forbidden for x divisors. Thus equality again gives uniqueness.

In the low case put k=a-p=p-q>0. All t tops decompose by s+i, i<=t, and no ordinary positive internal equalities are possible. Closure of w_(s-1)+w_(-j) at its earlier long index implies d_j>=k for all j. Closure of w_s+w_(-j) for j>=2 implies d_j>=2k, since its target is a high index. The possible long mixed equalities are:
- w_(s-1)=w_s+w_(-1) and w_(s-2)=w_(s-1)+w_(-1), both iff d_1=k;
- w_(s-j)=w_s+w_(-j), 2<=j<=L, iff d_j=2k.
There are no mixed equalities into the short side (low positive indices exceed L, high ones increase the short height). Let K=#{j>=2:d_j=2k}. If K>0 then d_2=2k by monotonicity. In that case the second listed equality for d_1=k overlaps the j=2 equality. The number of long nonatoms is K if d_1>k, and K+1 if d_1=k and K>0. If d_1=k then closure of 2w_(-1) forces d_2<=2k, so K>0 automatically.

The two possible extra short nonatoms are w_(-L)=w_(s-1)+w_s iff d_1=k, and w_(-(L-1))=2w_s iff d_2=2k, by reflection and C=2p.

If d_1>k, K=0 gives no long nonatoms and no wraps, strict type bound. If K>0 all K+1 short elements of indices 1 through K+1 have heights <=2k and are ordinary atoms since every pair costs >=2d_1>2k. At most one loses atom status by wrap, so at least K short atoms and t+2-K long atoms give strict bound.

If d_1=k, K>0, the K+1 indices 1 through K+1 have heights k,2k,...,2k; all except index 2 are ordinary atoms (the only ordinary decomposition of cost <=2k is 1+1). Thus A_-^ord>=K. Both possible wrapped equalities occur, but w_(-L) already decomposes ordinarily as w_(-(L-1))+w_(-1): reflection gives d_L=d_(L-1)+k. Consequently at most one ordinary atom is lost, and at least K-1 short atoms and t+2-(K+1) long atoms give t internal atoms. This proves the type bound. At equality no nonzero long divisor other than w_s is possible at x: for i=1,s-1 the complementary height sum a+p>C-1, and for all other i<s the sum is 2a>C-1. Since 2w_s=w_(-(L-1)) cannot divide x, its unique factorization uses one w_s and C-1-q=a-1 copies of m.

The cases L=0,1 were proved in earlier layers. This completes the two broad window families.

## 3. Window s=t+3, L=1, m=2s-1

Only two additional windows are needed for m=2t+5. In this window the long top range is s+1..2s-3, so exactly the height classification of section 4 of the previous coprime-boundary proof applies. Write a=c_1,b=c_2,c=c_3,r=c_(s-2),p=c_(s-1),q=c_s, d=c_(-1)>0. The short partner equation is 2d=C+beta.

In the monotone case mixed equalities are impossible. A wrap to short index -1 could come from (s-2)+s or (s-1)+(s-1); the equalities d=r+q+beta or d=2p+beta would force d=a-r<=0 or d=b-p<=0. The only other wrap is w_1=2w_s, requiring a=2q+beta; then C+beta=2a-q>=1, so q<2a and ordinary positive decompositions are impossible. Such a wrap leaves too many atoms for equality. In its absence the two plateau counts give type bound, equality P_+=A_+<=t-1=s-4 (short side contributes one distinct top). Actual wraps beyond top reach 2s-2 (negative index -1), 2s-1 (zero), or 2s (index 1). Negative index forbidden; residue-zero height >=p+q+beta>=p-a+1>a-1 since p>=2a from width saturation. Residue-one height >=2q+beta>=q-a+1>b-1 since q>=b+a from width saturation (indices 2..s cannot all have height b). These exceed the respective divisor bounds a-1,b-1. Hence no wrap and endpoint unique.

Exceptional profile (B) has a,b,...,b,p,q with p<b and q=p+b-a, a<=b<=2a. Ordinary positive equalities only at w_2=2w_1 and w_s=w_(s-1)+w_1, both iff b=2a. The sole possible mixed equality is w_(s-2)=w_(s-1)+w_(-1) iff d=b-p; equality into the penultimate element would require d=p-q<=0. Short wraps may reach w_(-1) from (s-2)+s or (s-1)+(s-1); the first is impossible because reflection would force d=p-q<=0, the second is equivalent to d=b-p. The remaining wrap is w_1=2w_s. Thus the only possible nonatoms are indices 2,s,s-2,-1,1. If b!=2a there are at most three. If b=2a, then w_s=w_(s-1)+w_1 excludes w_1=2w_s by positivity. Thus at most four, proving the bound (s+1=t+4 internal nonzero elements). Equality forces b=2a,d=b-p, and w_(-1)=2w_(s-1). At x, only long indices 1,s-1,s can divide: for all others the complementary pair has height 2b>C-1=b+p-1. Since w_s is decomposable, the only non-m generators dividing x are w_1,w_(s-1). Two copies of w_1 equal w_2, which cannot divide x; two copies of w_(s-1) equal w_(-1), also forbidden. The residue forces one of each. Their sum is w_s and the remaining multiplicity slack is a-1. Unique.

Exceptional profile (D) has a,...,a,r,p,q with q<p<=r<a, q=p+r-a. Put k_1=a-r=p-q>0, k_2=r-p>=0. Mixed internal equalities are w_(s-3)=w_(s-2)+w_(-1) and w_(s-1)=w_s+w_(-1) iff d=k_1; and w_(s-2)=w_(s-1)+w_(-1) iff d=k_2. Closure gives d>=max(k_1,k_2). There are no ordinary long decompositions. Short wraps from (s-2)+s and 2(s-1) occur iff d=k_1 and d=k_2 respectively, by 2d=C+beta. If d=k_1=k_2, the simultaneous w_(s-1)=w_s+w_(-1) and w_(-1)=2w_(s-1) violate positivity. If d=k_1>k_2, at most three nonatoms arise from the two mixed equalities and the short wrap. The remaining possible wrap w_1=2w_s would give a=2q+beta; with 2d=C+beta=2(a-r) and C=p+r this forces p=a+r>r, contradiction. If d=k_2>k_1, there are at most two nonatoms from the mixed equality and short wrap plus at most one from w_1=2w_s. If d>max(k_1,k_2) only the latter is possible. So at most three nonatoms, strictly above the required atom count. This finishes the window.

## 4. Window s=t+4,L=0,m=2s-3: height classification

The top range is s+1..2s-4. The first t heights are positive nondecreasing. Put a=c_1,b=c_2,c=c_3,d=c_4,u=c_(s-3),r=c_(s-2),p=c_(s-1),q=c_s. Since t>=4 all these prefix indices exist and s>=8. Partner equations are

    C=a+q
     =b+min(p,q)
     =c+min(r,p,q)
     =d+min(u,r,p,q)
     =p+min(b,u)
     =r+min(c,u,r)
     =u+min(d,u,r,p).

Also b<=2a by closure. Apply no-hole comparisons across the pairs 1,s-3; 2,s-2; 3,s-1; 4,s, each at distance t. If u>=a,r>=b,p>=c,q>=d, then successive comparisons give c_t<=u<=r<=p<=q: fully monotone.

If u<a, the first t heights all equal a. Then C=p+u=u+min(u,r,p), so p<=u,r. Also C=r+min(u,r): if r>=u then r=p=u; otherwise 2r=p+u. In either case q=p+u-a<p<=r<=u<a. This exceptional profile (E) has all first t heights a and all four tails descending.

If u>=a,r<b, no-hole gives u>=c_t>=b and u<=b, hence all heights from index 2 through s-3 equal b. Then C=p+b=2r, so p=2r-b<r<b and q=2r-a. This exceptional profile (F) has a,b,...,b,r,p,q, where a<=b<=2a.

If u>=a,r>=b,p<c, the first two comparisons give c_t<=u<=r; the third forces u=r=c_t=c, so C=r+min(c,u,r)=2c=p+b. But b<=c, hence p>=c, contradiction. Finally if u>=a,r>=b,p>=c,q<d, the fourth forces u=r=p=c_t=d. As q<d the first four partner equations force a=b=c=d, and then C=p+min(b,u)=2a=a+q, contradiction. These exhaust all profiles without assuming positivity of exceptional tails.

## 5. Exceptional profiles and monotone wraps

In (E), no ordinary internal decomposition is possible: two prefix terms cost 2a; a tail plus prefix has cost strictly exceeding its target later tail; two tails have index sum >s since s>=8. The only wrapped nonzero internal residues are 1,2,3 (from sums 2s-2,2s-1,2s). At most three nonatoms among s=t+4 internal nonzero elements, giving strict bound.

In (F), all ordinary internal equalities are confined to w_2=2w_1 and w_s=w_(s-1)+w_1, both iff b=2a. To check: prefix pairs other than (1,1) cost >=a+b>r,p,q (q=2r-a<2b-a<=a+b); a tail r plus 1 reaches p at excessive cost; r plus 2 reaches q at cost r+b>2r-a; p plus 1 reaches q iff b=2a. Two tails exceed s. Therefore possible nonatoms only at indices 1,2,3,s. If all four occur then b=2a and w_s=w_(s-1)+w_1. The wrap giving w_1 is either w_(s-2)+w_s, impossible by positivity in this equality, or 2w_(s-1). In the latter case w_s=3w_(s-1), hence the required w_3=2w_s=3w_1. But c_3=b=2a, whereas 3w_1 has index 3 and height 3a, contradiction. So at most three nonatoms and strict bound.

For the monotone profile reflection gives C=a+q=b+p=c+r=d+u, and C+beta>=1 from the gap -beta at the final top residue. Wrap equalities are:
- w_1=w_(s-2)+w_s, or w_1=2w_(s-1);
- w_2=w_(s-1)+w_s;
- w_3=2w_s.
If w_1=w_(s-2)+w_s, then C+beta=2a-r>=1, so r<2a. Ordinary decompositions reaching indices <=s-2 are impossible; for the last two indices p=c+r-b<c+a and q=c+r-a<c+a, while any pair reaching either has an index >=3 and costs >=a+c. Thus no ordinary nonatoms.
If w_1=2w_(s-1) or w_2=w_(s-1)+w_s, then C+beta=a+b-p>=1, so p<a+b and q=b+p-a<2b. Ordinary decompositions reaching <=s-1 are only possibly (1,1) at index 2, and reaching s only by (1,s-1), since two indices >=2 cost >=2b. The latter requires b=2a. Thus at most four possible nonatoms {1,2,3,s}. If all four occur, w_s=w_(s-1)+w_1 with b=2a. The first possibility for w_1 was already excluded; the second gives w_s=3w_(s-1), w_3=3w_1 as above. But c_3<=p<a+b=3a, contradiction. At most three nonatoms.
If neither first nor second residue wraps but w_3=2w_s, then C+beta=a+c-q>=1, so q<a+c. Any ordinary pair with an index >=3 costs >=a+c>q. Ordinary sums among 1,2 reach only indices 2,3,4, so including the wrap at 3 there are at most three nonatoms. Thus every monotone profile with a wrap equality gives strict type bound.

## 6. Monotone equality, actual signed wraps

If no wrap equality occurs, the plateau argument gives n>=t+1; equality forces P=A<=t=s-4. Saturation gives all heights multiples of a and unique abstract counts. Plateau length immediately implies

    u>=2a, r>=b+a, p>=c+a, q>=d+a:

otherwise the intervals 1..s-3, 2..s-2, 3..s-1, or 4..s respectively would each give a plateau of length s-3>P.

We also need p>=2b. As a<=b<=2a and both are multiples of a, b=a or 2a. For b=a the displayed bounds suffice. If b=2a and p<4a, then p=3a since p>=c+a. Reflection and r>=b+a imply r=3a,c=2a; q=4a; u+d=C=5a together with d<=u<=r gives u=3a,d=2a. The full monotone height list must then be one position of height a, a plateau of 2a, a plateau of 3a, and one position of 4a. Reflection gives the two middle plateaus equal width P=(s-2)/2>=3. At height 2a the only nonatom is index 2 (two copies of index 1). Hence there are already P atoms among the positions through the 2a plateau, including index 1. As equality forces exactly A=P atoms, no later atom exists. But using only the atom of cost a and those of cost 2a (maximum index P+1), the abstract index attainable at budget 3a is at most max(3,P+2)=P+2. The last index of the 3a plateau is 2P+1>P+2, contradicting the saturated cost frontier. Therefore p>=2b.

Now actual endpoint wraps beyond the top arc are at sums 2s-3,2s-2,2s-1,2s, giving residues 0,1,2,3. Their minimal heights after wrap are bounded below as follows:

    residue 0: u+q+beta>=u-a+1>=a+1;
               r+p+beta>=r-b+1>=a+1.
    residue 1: r+q+beta>=r-a+1>=b+1;
               2p+beta>=p-b+1>=b+1.
    residue 2: p+q+beta>=p-a+1>=c+1.
    residue 3: 2q+beta>=q-a+1>=d+1.

These follow from C+beta>=1 and reflection. But divisor height upper bounds are respectively a-1,b-1,c-1,d-1. Any multiplicity slack only increases the lower bounds. Thus no actual first crossing of s is possible (top residues forbidden too). The total index is s at budget C-1; uniqueness follows from saturation.

## 7. Conclusion

At m=2t+5, the two overhang families of sections 1 and 2 handle (s,L)=(t+1,3),(t+2,2), while sections 3-6 handle (t+3,1),(t+4,0). Balanced windows and prior lower multiplicities were already established. This completes the analytic extension to m<=2t+5, i.e. m<=2n+3 on the equality conjecture, and proves two broader coprime families up to m=3t+3. All results are prose proofs, not inferred from SMT; the general conjecture remains open and independent verification is required.
