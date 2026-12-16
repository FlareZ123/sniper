# Stronger cheap extraction, a dense integer interval, and m<2^18 (A80)

**Conditional result (2026-12-12).** In the same lexicographic minimum-counterexample setting as [A80 spectral cutoff](rank-one-spectral-cutoff-agent80.md), every collision-free rank-one counterexample has m<2^18 and M<=2^35. The argument improves the arbitrary-subgroup extraction budget from sqrt(m)/16 to sqrt(m) for *all m>=4096*. It also establishes an elementary stand-alone dense integer subset-sum interval lemma, eliminating the no-wrap requirement from the earlier descent. These are author-level partial results, not a census or an unconditional solution of BGGH. Independent review and scoped external priority remain open.

## Inputs

Use S,m,M,N=|Sigma(S)|, E={0} union S union (-S), u=|S\(-S)|, F(m)=1+floor((m+1)^2/4), Q(s)=s(s+1)/2. Here M=|G|, G=<S>, |G[2]|=2, t is its sole nonzero involution, absent from S. As in the preceding manuscript:

- [A11 saturation](quotient-saturation-agent11.md), blob 9e77a82b2e20162a8d6cf0b4067581b14930469f: all proper subcollections have aperiodic supports satisfying F by minimality, M>F(m-1), M<2F(m), all proper quotient supports are full; for P proper of order l and index q, a=|S intersect P| satisfies F(a)<l and qF(a)<F(m).
- [A94 sign invariance](even-paired-midpoints-agent94.md), 9ab196784165b087546c8991c132f7aac20251e3: admissible singleton sign flips preserve collision-freeness modulo {0,t} and minimality.
- [A94 full-kernel exclusion and paired triangle](rank-one-full-kernel-agent94.md), 1c0babec144a0471f672e613776c2007fa47331e: no full nonorigin odd subgroup coset in E for m>=4096, and every antisymmetric paired-core subhalf P has |Sigma(P)|>=Q(|P|)+1.
- [A112 near symmetry](collision-free-rank-one-faithful-agent112.md), 23ea711e24cedcd36ed4808dc7cfe9f89de3abbb: u^2<=32m(12D+49), D=ceil(log2 m).
- Kneser's theorem and Lev, *Small doubling in groups with moderate torsion*, arXiv:2008.09380v2, Theorem 2. See the exact statement and nonsplit-safe lift in the preceding [A80 spectral proof](rank-one-spectral-cutoff-agent80.md), 0a1687aa635de716827c7f0c385f13a085015c74. The earlier cheap-budget proof is [A94](rank-one-affine-extraction-agent94.md), 08f7aa475bed67750741e356424ff5f63b34c335.

The antecedents above remain conditional, not independently discharged here.

## 1. Sixteen-fold improvement of the arbitrary affine extraction budget

**Lemma 1.** If m>=4096, no actual C subset S of size B<=sqrt(m) has subset sums containing a full affine coset of a nontrivial subgroup K. The assertion holds for every admissible sign-equivalent S.

Suppose otherwise. Lift the exact stabilizer of the residual support projected modulo K to P>=K of order l, index q. If P=G, the full affine coset fills G after adding residual terms, impossible. Otherwise there are z full P-cosets in Sigma(S), where z<q is the size of the residual aperiodic support in G/P. Let a=|S intersect P| and c=|(S\C)\P|>=m-a-B. The original nonzero projection multiplicities are <=l-1: for odd l by A94's no-full-nonorigin-bin theorem, for even l by T contained in P and collision-free multiplicities <=l/2. Partition the residual nonzero multiset into l-1 balanced distinct layers. Aperiodicity passes to every layer. Minimality and Kneser imply

    4N >= 4l z >= 4l + l c^2/(l-1) + 2lc,      z>=c+1.

If l<=m, put r=sqrt(m)>=64. Since a<2sqrt(l), B<=r, we have c>=m-3r>=15m/16. Also c^2>=m^2-2m(a+B). Split the two linear-in-l growth credits:

    c^2/l + (3/2)lc >= sqrt(6)*c^(3/2)
                     >= (11/5)m r,
    (1/2)lc-2ma >= m*((15/32)l-4sqrt(l))
                     >= -(128/15)m > -9m.

The first line uses AM-GM and 6*(15/16)^3>(11/5)^2, and the second completes the square in sqrt(l). Since l/(l-1)>=1+1/l,

    4N >= m^2 -2m(a+B) + c^2/l +2lc +4l
        >= m^2+(r/5-9)m+4l
        > m^2+2m+5 >= 4F(m).

Contradiction, including at the threshold r=64.

If l>m, then 2q<=m+4. The origin bound q(a+1)^2<(m+2)^2 gives:
- If 8q<=m, then q>=2 and a+1<3(m+2)/4. Thus c+1>(m+2)/4-r>m/8>=q.
- Otherwise q>m/8>=512, so a+1<(m+2)/8. Thus c+1>7(m+2)/8-r>(m+4)/2>=q.

Again z>=c+1>q is impossible. No primality or cyclicity of P is required.

Consequently the aggregate orbit-disjoint extraction of the preceding A80 spectral proof (its Lemma 1) now holds throughout m>=4096:

    |X+H| >= 2|X|-20D       (X subset E, nontrivial H<=G).         (A)

Indeed its proof needs only 2J<=sqrt(m), where J=ceil(log2 h)+ceil(log2 ceil(log2 h)), h=|H|. Since h<=M<=m^2, 2J<=4D+2ceil(log2(2D)). For D=12,13 this is at most 58,62, respectively, and sqrt(m)>=64. For D>=14 use 2J<=5D<=sqrt(2^(D-1))<sqrt(m), by the base D=14 and dyadic induction. No other change to the orbit-disjoint construction is needed. This enlarges its useful range from m>=2^22 to m>=4096.

## 2. Dense integer subset sums contain an interval of triangular length

**Lemma 2 (stand-alone).** If W is a set of s>=16384 distinct positive integers, maximum J<=5s/4+1, then Sigma(W) contains at least Q(s)+1 consecutive integers.

Write T=sum W, e=T-Q(s)>=0, L=ceil(log2 s). Pairing two terms x<y and choosing exactly one contributes a translate of {0,y-x}; if the selected differences begin with 1 and each next is <=1+the running sum, their support is a full interval. Once the interval has width >=J-1, all remaining terms can be added while preserving a full interval. In such a construction the lost width relative to T is precisely 2 times the sum of the lower pair endpoints: the paired contribution has width y-x instead of y+x.

**Case 1: e>=3s(L+2).** Put d0=floor(s/2), k=floor(log2 d0)+1<=L. Seek disjoint pairs with differences 1,2,...,2^(k-1),d0,d0. After i<k+2 pairs, at least s-2i terms remain in [1,J]. For every requested d<=d0, the number of ordered witnesses x,x+d still available is >=2(s-2i)-(J+d)>=s/4-1-4i>0, by the cardinality of the containing interval [1,J+d]. The last strict inequality follows at s=16384 and subsequent dyadic steps. The power-of-two differences give a full interval of width >=d0; adding the last two differences gives width >=3d0>=J. Add all other terms. Lost width <=2J(k+2)<=3s(L+2)<=e, as desired.

**Case 2: e<3s(L+2).** Let h be the number of missing integers in [1,floor(s/2)]. Each contributes at least s/2 to e, since e counts the pairs (missing positive integer, larger selected integer). Thus h*s/2<=e and h<6(L+2).

If h=0, the entire initial segment [1,floor(s/2)] yields an interval of width Q(floor(s/2))>=J, so all terms can be added with zero loss.

If h>=1, put U=32(h+1). The bound h<6(L+2) gives U<=192L+416<=s/4 for s>=16384 (check L=14,15 at 16384, then double the lower bound for s on each step). Use only weights in [1,U], of which at least U-h are present. Put d0=U/2, k=floor(log2 d0)+1=5+floor(log2(h+1)). Again seek the k powers of two followed by two copies of d0. After i<=k+1<=6+h pairs and for d<=d0, the number of remaining witnesses is at least

    2(U-h-2i)-(U+d) >= U/2-2h-4i >=10h-8>0.

The chosen differences give a full interval of width >=3d0>=U+h. Add every unused weight <=U. The first available weight above U is <=U+h+1, since U+h+1<=floor(s/2) and at most h integers below that bound are missing. It can therefore be added. Consecutive weights up to floor(s/2) differ by at most h+1; the current interval width is already >=h, and increases by each added weight, so they can all be added. At least six weights in (s/4,s/2] are present (there are at least s/4-1-h candidates), none used by pairs. Their added width alone exceeds 3s/2, so the resulting interval has width >=J. Add all remaining terms.

Here U<=64h, k<=L, and s>=256(L+2) for s>=16384. Lost width is

    <=2U(k+2)<=128h(L+2)<=h*s/2<=e.

Both cases prove width >=T-e=Q(s). This proof requires no primality, zero-sum theorem, or asymptotic inverse theorem.

**Modular consequence.** If the signed generators of an antisymmetric actual W lie in a centered cyclic progression with positive magnitudes distinct and <=5s/4+1, then after orientation its subset sums contain the image of such an integer interval. If the span has order n, their size is at least min(n,Q(s)+1). Since the actual subset sums are aperiodic in their nontrivial span, n cannot be the support size. Hence the strong triangular bound follows even when the total weight wraps. Orientation here only translates the subset sums; no additional actual terms are needed.

## 3. Improved deletion inequality

Assume now m>=2^18. Let R=ceil(m/5)+3. For an antisymmetric actual W with s>=R, let A={0} union W union (-W), a=2s+1, L'=<W>, n=|L'|, B=Sigma(W), b=|B|, d=n-b. Suppose

    F(s)<=b<=Q(s),        b>=s^2/4,        d>=s^2/7.             (B)

We prove that some w in W has |Sigma(W\{w})|<=b-(10/9)s.

Set c=20D. Since a>=2m/5>=32c, the aggregate estimate (A) gives for every nontrivial proper H<=L',

    |A+H|-|H| >= (21/16)a.                                     (C)

Indeed k=|A+H|/|H|>=2. For k>=3 use (k-1)|H|>=(2/3)|A+H|>=(2/3)(2a-c)>=(21/16)a. For k=2, symmetry and generation give index two, and |H|=n/2>= (1/4+1/7)s^2/2 > (21/16)a. The same proof as in the previous manuscript gives for C_1,C_2 subset A nonempty with sum in a proper subgroup coset:

    |C_1+C_2| >= |C_1|+|C_2|-c.                                 (D)

Let lambda(x)=|(B+x)\B| and alpha=max_{w in W} lambda(w). Suppose alpha<10s/9. As before lambda is symmetric, subadditive and unchanged on replacing B by its complement.

If |2A|>(9/4)a, take e=floor(s/4), g=2s+e. By Kneser and (C), and in the aperiodic case summing floor(j/2) copies of 2A plus the optional A, |jA|>=min(n,jg-e+1): in the aperiodic case |2A|-1>4s+s/2>=4s+2e. Let beta=min(b,d)>=s^2/7. The word-length averaging of the previous A80 proof gives g*beta<=alpha*(2beta+4g). If g>2alpha+126, then (g-2alpha)beta>18s^2 whereas 4alpha*g<2g^2<=18s^2. Thus

    alpha>=g/2-63>=s+s/8-63.5>=10s/9,

since s>=4572. Contradiction. Hence |2A|<=(9/4)a.

The average boundary over all L' is b*d/(b+d)>=s^2/11 by (B), since 1/b+1/d<=11/s^2. With j=floor(2s/25), all x in jA have lambda(x)<=j alpha< (4/45)s^2<s^2/11. So jA is proper.

Use the same lazy convolution/Chebyshev argument as in the preceding proof, now with epsilon=1/a. If every nontrivial eigenvalue is <=1-epsilon, the normalized Chebyshev polynomial has absolute value <=2/z^j on that spectral interval, z=(1+sqrt(epsilon))/(1-sqrt(epsilon))>=exp(2sqrt(epsilon)), the last inequality following from the power series or integration for log((1+x)/(1-x)). We have

    2j/sqrt(a) >= (7/5)(2s/25-1)/sqrt(s)
               >= (14/125)sqrt(s)-1/100
               >= (56/1125)sqrt(m)-1/100.

Here 2/sqrt(2s+1)>=(7/5)/sqrt(s), s>=R>16384, and sqrt(s)>= (4/9)sqrt(m). The bound exp((56/1125)sqrt(m)-1/100)>m^2+2m+5>=2n holds for m>=2^18: at m=2^18 the exponent is >25.47 while log(m^2+2m+5)<36*0.7+0.001=25.201; the difference is increasing since (28/1125)/sqrt(m)>2/m. Thus z^j>2n. Fourier inversion at a point outside jA contradicts the principal character contribution 1/n, exactly as before. Some nontrivial character chi has eigenvalue >1-1/a, i.e.

    sum_{x in A}(1-Re chi(x))<2.

Since A is symmetric and has no nonzero involution, every nonzero x with Re chi(x)<=0 would contribute at least two together with -x. Thus **Re chi(x)>0 for every x in A**. This symmetry improvement permits a strict quarter-circle arc instead of the earlier sixth-circle. Take the centered integer representatives r(x) of the cyclic image of order q; |r(x)|<q/4. The lift A' into Z direct-sum ker chi described in the preceding manuscript remains injective on its double sumset: coordinate differences of two sums are strictly less than q in absolute value.

If the symmetric integer image has only three values, (D) on the five lifted sum levels implies |2A'|>=3a-5c>9a/4 because a>=32c. Therefore it has at least five values, and Lev's Theorem 2 applies since 9/4<3(1-1/5). It puts A' inside P'+K with K finite in the kernel and (|P'|-1)|K|<=|2A'|-a<=5a/4. The image of any nontrivial K violates (C); hence K is trivial. Mapping the progression downstairs gives a generating progression of length <=5a/4+1<n/2. Its step generates L' because A contains zero and generates. Symmetry gives centered integer weights with distinct positive magnitudes <=5s/4+1. By Lemma 2 and its modular consequence, b>=Q(s)+1, contradiction. Thus alpha>=10s/9, and the intersection bound for deletion establishes the claimed surplus.

## 4. Balanced descent and the numerical threshold

By A112, u<=37m/200 for m>=2^18: the sufficient inequality

    1280000(12D+49)<=1369m

holds at D=18,19 and m=2^18, then by dyadic induction. Split actual S into two antisymmetric balanced halves as in the previous proof; one W_0 fails its triangle by Kneser, has s_0>=floor(m/2), and has at most v<=37m/400+1/2 singleton directions. Any descendant W of size s>=R retains at least p>=s-v>=43s/80 paired-core representatives P. Since Sigma(W)-Sigma(P) is the aperiodic support of the actual subcollection W union (-P), it is not full in its span L'. A missing point and the paired-core triangle give

    b>=F(s)>=s^2/4,     d=n-b>=Q(p)+1>=p^2/2>=s^2/7.

Thus (B) holds while b<=Q(s), and the surplus deletion preserves failure. At R,

    Q(R)-b_R >= [s_0(s_0+1)-R(R+1)]/18.

Since Q(R)-F(R)<=R^2/4, this forces s_0(s_0+1)<=(11/2)R^2+R. But R<=m/5+4, giving

    (m^2-1)/4 <= s_0(s_0+1)
               <= (11/50)m^2+9m+92 < (m^2-1)/4

at m>=2^18. Contradiction. Thus m<2^18; M even and M<2F(m) give M<=2^35.

## Evidence and limits

The companion sims/RankOneDense80.lean was checked with Lean 4.36.0-rc2, --error=hasSorry -DwarningAsError=true: eleven declarations, all standard propext and Quot.sound only. They check the arithmetic payment, aggregate gap, disjoint integer pair reserves, prefix loss, deletion gain, two-sided mean, radius, paired ratio, and descent endpoint. The group and Fourier arguments and AM-GM/Chebyshev analytic estimates are proved above rather than formalized.

Lemma 1 applies already for m>=4096 and may be useful for exact finite profile reductions. Lemma 2 is independent of the minimum-counterexample setting and removes the no-wrap loss. The remaining finite domain is still large; no finite enumeration or independent review is claimed, and no original count changes.
