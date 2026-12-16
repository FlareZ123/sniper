# Coprime boundary m=2t+4: three unbalanced windows

Agent 15, 2026-12-12. This completes the next small-multiplicity layer together with [the noncoprime proof](noncoprime-boundary-agent15.md). Independent review and scoped priority evaluation pending.

**Theorem.** For a numerical semigroup with complete pseudo-Frobenius set PF(H)={h+alpha,...,h+t alpha}, alpha>0, t>=2, if m<=2t+4 then t<=n-1. If t=n-1, the determinantal conjecture holds. In particular it holds for m<=2n+2. The preceding layer m<=2t+3 was proved concurrently by A40 and A15 and independently reviewed; the present new layer is m=2t+4. No unrestricted original count.

The noncoprime case is in the companion note. For t<=3 the asserted type bound and equality are the known low-embedding-dimension cases (if n<=t, use the known bounds for n<=3; if n=t+1, the determinantal results for n<=4). We may therefore take t>=4. We use the notation and facts of [A40's balanced theorem](balanced-apery-agent40.md), [extended theorem](extended-apery-agent40.md), and [A15's independent reconstruction](unbalanced-apery-agent15.md).

## 1. Signed coordinates and the common monotone argument

For gcd(m,alpha)=1, use beta=alpha or -alpha, and endpoint x=h or h+(t+1)alpha, orienting the long nonmaximal window positively. Write w_i=i beta+m c_i for the Apéry element of residue i beta, c_(i+m)=c_i-beta. The internal indices are -L,...,s including 0; maximal indices are s+1,...,s+t with common height C, and m=L+s+t+1, x=s beta+m(C-1). The short-side heights c_(-j) are positive and nondecreasing for 1<=j<=L<=t, and c_1,...,c_t are positive and nondecreasing. All follow from the gap property (both ±j beta are gaps for 1<=j<=t) and the no-hole property: if two H-elements differ by k beta for 0<=k<=t, all intervening points are in H. In particular for indices i<j at distance <=t, all intermediate heights are <=max(c_i,c_j). Each internal nonzero Apéry element has a nonzero internal partner into a maximum. An Apéry decomposition has no maximal summand. No maximum divides x, since subtracting x+j beta+m and adding m gives a gap -j beta.

Balanced windows L,s<=t were settled by A40. At m=2t+4 the three unbalanced windows, after sign reversal, are

    (s,L)=(t+1,2), (t+2,1), (t+3,0).

In all three, mixed-sign pairs have internal or zero indices, and wrapped positive-pair sums beyond the top arc have internal or zero residues. Hence all maximal partners of long-side indices lie on the long side. For a monotone positive long side, the least eligible partner of index i is s+1-i, yielding the reflection identity c_i+c_(s+1-i)=C. If no internal decomposition crosses sides or wraps, the width recurrence and saturation proof of A40 apply: maximum long height plateau P <= A_+, the number of long-side atoms; the number of decomposable top positions from this side is D_+=min(P,t), on the initial top interval. If final equality n=t+1 forces P=A_+ and P<=t, all positive heights are multiples of a=c_1 by mixed-radix saturation; the abstract maximal attainable index at cost C-1 is s, with unique maximizing counts including multiplicity slack. This is the abstract knapsack argument, not yet actual signed-coordinate uniqueness. To finish the latter one must separately exclude wrapped partial sums of an actual endpoint factorization.

In the three windows, the internal Apéry index of a divisor of x and that of its complement add to s (they are congruent to s and their difference from s has magnitude <m). Consequently both indices are nonnegative, so any factorization uses only multiplicity m and long-side atoms. Any first crossing of s by accumulated indices can only hit the top arc (impossible since that partial sum would be a divisor), or a wrapped residue. We check the latter explicitly in each monotone equality case. A partial sum can include multiplicity slack; that only increases the height in every lower bound below.

## 2. Window (s,L)=(t+1,2), m=2s+2

Write a=c_1, q=c_s, d_1=c_(-1), d_2=c_(-2), with 0<d_1<=d_2. Index 1 only partners s, so C=a+q. On the short side the only top partner of -1 is -2, so C+beta=d_1+d_2. The long-side partner and no-hole argument from the preceding layer gives the dichotomy: either q>=a and all long heights are positive nondecreasing, or q<a and all first t heights equal a. Indeed in the first case no-hole between indices 1 and s, distance t, forces all earlier heights <=q. In the second, no pair of the first t indices can sum to a top (height >=2a>C), so each must partner s and has height a.

**Monotone case.** Mixed-sign decompositions into a positive internal element are impossible by positive short heights and monotonicity of the long heights. The only possible mixed-sign decomposition into a negative internal element is index -1=1+(-2), impossible as a+d_2>d_1. The sole wrapped nonzero internal equality from two long indices would be w_(-2)=2w_s, hence d_2=2q+beta. Combining with d_1+d_2=C+beta=a+q+beta gives a=q+d_1>q, contradiction. Thus the sides have independent ordinary internal decompositions. On the short side, A_-=1 if d_2=2d_1, else A_-=2; its decomposable maxima are -3=-1+(-2) and possibly -4=(-2)+(-2) when d_1=d_2, hence D_-<=A_-. With D the total number of decomposable top elements, D<=D_++D_-<=P+A_-<=A_++A_-. The count n=1+A_++A_-+t-D gives n>=t+1. Equality forces P=A_+, P<=t, and disjoint top contributions. In actual factorization a first crossing of s beyond the top must reach 2s, index -2, impossible by the divisor-index argument in section 1. Thus no wrap, and the unique abstract optimizing factorization gives endpoint uniqueness.

**Low last height q<a.** All t maxima are decomposable by s+i, 1<=i<=t. Ordinary positive internal equalities are impossible: a+a>a,q and s with any positive index is already beyond the long side. The only possible mixed-sign internal decompositions into long elements are w_(s-1)=w_s+w_(-1) (a=q+d_1), and w_(s-2)=w_s+w_(-2) (a=q+d_2). All other mixed-sign sums either cost a+d_j>a or are the forbidden negative equality a+d_2=d_1. The only other potentially decomposable internal element is w_(-2), by 2w_(-1) or by 2w_s (wrap). There are s+2=t+3 nonzero internal elements, at most three decomposable. Hence n>=t+1. Equality requires all three possible decompositions, in particular d_1=d_2=a-q>0. Therefore w_(-2) cannot equal 2w_(-1), so it equals 2w_s. No long internal index i<s can divide x, since its complementary index s-i is also between 1 and s-1 and their total height 2a>C-1. Only w_s and m can occur, and 2w_s=w_(-2) cannot divide x. The residue forces exactly one w_s, with multiplicity slack a-1. This is unique.

## 3. Window (s,L)=(t+2,1), m=2s

Write a=c_1, b=c_2, p=c_(s-1), q=c_s, d=c_(-1)>0. Then 2d=C+beta. The top partner ranges of positive indices are exactly those in the one-sided s=t+2 case of A40's previous layer (top indices s+1,...,2s-2); short-side indices cannot partner long-side indices. Thus the same height dichotomy holds: either the long side is positive monotone, or c_1=...=c_(s-2)=a, p<a, q=2p-a<p, C=2p. For clarity, this follows from C=a+q and C=p+min(b,p), together with the no-hole comparisons between 1,s-1 and 2,s: if p>=a, no-hole gives monotonicity through s-1, and if q>=b it completes monotonicity. Otherwise q<b would force all first t heights to equal a by their only available low partner q, contradicting C=p+b>=2a>C. If p<a, no-hole forces the first t heights all a; C=2p=a+q. These arguments do not require positivity of p,q in the low case.

**Monotone case.** Mixed internal decompositions are impossible. The only wrapped nonzero internal equality from two long indices would be w_(-1)=w_(s-1)+w_s, i.e. d=beta+p+q. From 2d=C+beta=a+q+beta this implies d=a-p<=0, contradiction. The short-side element is an atom and contributes exactly one decomposable maximum. Hence n>=t+1 by the plateau inequality, with equality forcing P=A_+ and P+1<=t (the two sides' top intervals disjoint). The divisor-index argument rules out a first crossing of s hitting index -1 or a top. The only remaining crossing is index 2s, residue zero, using two indices s. Since P<=t-1=s-3 and all heights multiples of a, q>=2a. Its height after wrap is at least 2q+beta>=q-a+1>a-1, using C+beta=2d>=1. But every residue-zero divisor of x has height <=C-1-q=a-1. Contradiction. Thus actual index sum is s and uniqueness follows.

**Low case.** All t maxima are decomposable by s+i for 1<=i<=t. Ordinary long-side internal decompositions are impossible: two high elements cost 2a, and (s-1)+1 costs p+a>q. The only possible mixed-sign positive equalities are w_(s-2)=w_(s-1)+w_(-1) and w_(s-1)=w_s+w_(-1); both require d=a-p=p-q. The only possible wrap is w_(-1)=w_(s-1)+w_s, equivalent to d=beta+p+q. As 2d=2p+beta, this is equivalent to d=p-q. But the latter two equalities together would imply w_(s-1)=w_s+w_(-1)=2w_s+w_(s-1), contradicting w_s>0. Hence none occurs. All internal elements are atoms; n>t+1. (Even the weaker count of at most three possible nonatoms would give the type bound, but the cyclic equality is impossible.)

## 4. Window (s,L)=(t+3,0), m=2s-2: full height classification

The top indices are s+1,...,2s-3. Long heights through t=s-3 are positive nondecreasing. Put a=c_1, b=c_2, c=c_3, r=c_(s-2), p=c_(s-1), q=c_s. For any i, its possible top partners are the indices j between s+1-i and min(s,2s-3-i). Since all such sums are in H and at least one is an Apéry maximum, we obtain the exact minimum-partner equations. In particular

    C=a+q
     =b+min(p,q)
     =c+min(r,p,q)
     =p+min(b,r)
     =r+min(c,r,p).

Also 2a>=b by ordinary closure. No-hole across the pairs 1,s-2; 2,s-1; 3,s (each distance t) implies that intermediate heights do not exceed the larger endpoint height. These imply exactly the following alternatives.

(A) r>=a, p>=b, q>=c. The first comparison forces r>=c_t, the second p>=r, the third q>=p. Thus full monotonicity.

(B) r>=a, p<b. Here r>=c_t>=b, but no-hole from 2 to s-1 forces r<=b. Thus r=b and all heights from index 2 through s-2 equal b. The partner equations give C=b+p and q=p+b-a. Hence the profile is

    a, b,...,b, p, q   with p<b, a<=b<=2a, q=p+b-a.

(C) r>=a, p>=b, q<c. The first two comparisons give c_t<=r<=p, while no-hole from 3 to s forces p,r,c_t<=c. Hence r=p=c and the third-through-t heights are c. The first three partner equations, since q<c, force a=b=c; then p+min(b,r)=2a=C=a+q contradicts q<a. This alternative is impossible.

(D) r<a. No-hole from 1 to s-2 forces every height through t to equal a, so b=c=a. If p>=a, then C=p+r and q=p+r-a, while c+min(r,p,q)=a+q forces q<=r and hence p<=a. Thus p=a, q=r. But r+min(c,r,p)=2r would then equal a+r, impossible. Therefore p<a, and C=p+r=r+min(r,p), yielding p<=r. Finally q=p+r-a<p. This profile is

    a,...,a, r, p, q   with q<p<=r<a.

The cases are exhaustive and no later height has been assumed positive unless full monotonicity was proved.

## 5. Counting atoms in the one-sided exceptional profiles

In profile (B), ordinary decompositions can occur only at w_2=2w_1 (b=2a) and w_s=w_(s-1)+w_1 (also b=2a). Indeed any pair of prefix indices other than (1,1) has cost >=a+b, exceeding all prefix heights and p, and also exceeding q=p+b-a because p<b<=2a. Pairs involving the penultimate index can reach an internal index only by adding index 1. The only wrapped internal nonzero residues possible are index 1 from (s-1)+s and index 2 from s+s (the sum 2s-2 is residue zero). Hence the only possibly decomposable internal elements are w_1,w_2,w_s. If all three were decomposable, w_s=w_(s-1)+w_1 and w_1=w_(s-1)+w_s would force w_(s-1)=0, impossible. Thus at most two nonatoms. There are s=t+3 internal nonzero elements, hence at least t+1 internal atoms, so n>=t+2, regardless of the number of decomposable maxima.

In profile (D), the first t heights are a and the three tails are descending with q<p<=r<a. No ordinary internal equality can occur: two prefix terms cost 2a, and pairs involving a tail and any prefix can only reach a later tail, at strictly higher cost (r+a>p,q and p+a>q). Two tail indices exceed s since s>=7 (t>=4). Again only w_1,w_2 can decompose by wrap, so at least t+1 internal atoms and n>=t+2. Thus neither exceptional profile yields equality or high type.

## 6. One-sided monotone profile

Here the reflection identity gives C=a+q=b+p=c+r, and C+beta>=1 from the gap -beta at the final top residue. Ordinary internal decompositions stay on this side; the only wrapped nonzero internal equalities would be

    w_1=w_(s-1)+w_s   (a=p+q+beta)
    w_2=2w_s          (b=2q+beta).

If the first holds then 1<=C+beta=2a-p, so p<2a, and no ordinary decomposition can reach an index <=s-1. Also q=b+p-a<a+b, whereas any pair reaching index s has an index >=2 and costs at least a+b. Hence no ordinary decomposition at all, and at most two wrap nonatoms. If instead the second holds, C+beta=a+b-q>=1 gives q<a+b. All ordinary pairs except (1,1) cost >=a+b>q; (1,1) reaches w_2, already counted. Again at most two nonatoms. Either wrap equality therefore gives n>=t+2.

Suppose no wrap equality. The plateau argument yields n=1+A_++t-D_+>=t+1. Equality forces P=A_+<=t=s-3; the saturated height divisibility by a and unique abstract optimum apply. In particular

    r>=2a, p>=b+a, q>=c+a.

Indeed r=a would give a plateau of at least s-2 indices; p=b would give one from 2 through s-1 of length s-2; q=c would give one from 3 through s of length s-2. Each contradicts P<=s-3, and all heights are multiples of a.

Exclude actual wraps in the endpoint x. A first crossing of s that does not hit a top can reach 2s-2, 2s-1, or 2s, residues 0,1,2. For residue zero the possible pairs are (s-2,s) or (s-1,s-1). Their wrapped heights are at least

    r+q+beta >= r-a+1 >= a+1,
    2p+beta >= p-b+1 >= a+1,

respectively, since C+beta>=1. A residue-zero divisor of x has height at most C-1-q=a-1. For residue one the only pair is (s-1,s), of wrapped height >=p+q+beta>=p-a+1>=b+1, whereas the divisor bound is C-1-p=b-1. For residue two the only pair is (s,s), of wrapped height >=2q+beta>=q-a+1>=c+1, versus divisor bound C-1-r=c-1. All contradict divisibility. Thus actual endpoint factorizations cannot wrap, and the abstract unique maximizing counts at budget C-1 prove the endpoint uniquely factored.

## 7. Conclusion

This settles all coprime windows of m=2t+4, and the companion noncoprime proof settles the remainder. The original equality conjecture consequently holds for m<=2n+2, one further multiplicity layer beyond the independent A40/A15 m<=2n+1 theorem. Every AP high-type counterexample requires m>=2t+5. These are mathematical proofs in prose, not consequences of the finite SMT runs; scalar arithmetic checks accompany the manuscript separately. Independent verification and priority evaluation remain pending.
