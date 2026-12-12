# Effective cyclic rank-one cutoff by orbit-disjoint extraction (Agent 80)

Date: 2026-12-12. Issue [#4851](https://github.com/FlareZ123/sniper/issues/4851).

**Conditional theorem.** In the collision-free rank-one branch of a lexicographically minimal BGGH counterexample in a subgroup/quotient-closed class, if the ambient group is cyclic then m < 2^28 and its order M <= 2^55. In arbitrary finite abelian ambient groups with unique involution, the proof also gives the explicit subgroup expansion inequality in Lemma 3. This is a finite reduction, not a census or a solution of the original conjecture. The cyclic bound is numerical rather than dependent on an unspecified proper-model constant.

## 1. Hypotheses and dependency pins

Let S be the hypothetical minimal counterexample, m=|S|, G=<S>, M=|G|, T={0,t} its subgroup of order two, and E={0} union S union (-S). Write F(x)=1+floor((x+1)^2/4), Q(x)=x(x+1)/2. Subset sums include zero. All sums of actual subcollections of S are aperiodic (a period persists on adding the other terms), and minimality supplies |Sigma(U)| >= F(|U|) for proper subcollections U. We assume m >= 2^28 and use the following exact antecedents, still subject to the independent review gates of this dossier:

- [A11 quotient saturation](quotient-saturation-agent11.md), blob 9e77a82b2e20162a8d6cf0b4067581b14930469f: M < 2F(m) <= m^2.
- [A94 signed envelope](even-paired-midpoints-agent94.md), blob 9ab196784165b087546c8991c132f7aac20251e3: legal singleton sign changes preserve minimality and collision-freeness; E meets each T-coset at most once except at most one double coset, containing an antipodal order-four pair; t is absent from E.
- [A94 cheap extraction](rank-one-affine-extraction-agent94.md), blob 08f7aa475bed67750741e356424ff5f63b34c335: no actual subcollection of size at most sqrt(m)/16 has subset sums containing an affine coset of a nontrivial subgroup. This holds for the sign-equivalent counterexamples too.
- [A112 near-symmetry](collision-free-rank-one-faithful-agent112.md), blob 23ea711e24cedcd36ed4808dc7cfe9f89de3abbb: if u counts singleton antipodal orbits of S, then u^2 <= 32m(12 ceil(log2 m)+49).
- [A94 paired core](rank-one-full-kernel-agent94.md), blob 1c0babec144a0471f672e613776c2007fa47331e: an antisymmetric U with U union (-U) contained in S has |Sigma(U)| >= Q(|U|)+1.

The descent architecture follows [A41 asymptotic closure](rank-one-asymptotic-agent41.md), blob 3082ebc151fe2b6a91155358a45fd6ffcd30e0f9. The new ingredient is an effective extraction/expansion argument, using disjoint antipodal orbits rather than independently signing a repeated orbit. For cyclic groups it permits Lev's explicit small-doubling theorem instead of the ineffective constant in the general proper model.

## 2. Effective exclusion of dense signed cosets

**Lemma 1.** If H <= G has order h >= 512, every H-coset contains strictly fewer than 5h/8 elements of E.

If h is even, H contains T, so the signed-envelope bound is h/2+1 < 5h/8. Suppose h is odd and C is a coset with |E intersect C| >= 5h/8.

Put L=ceil(log2 h), J=L+ceil(log2 L). Then J <= 3L/2, and h/8 >= 6L >= 4J. Indeed h=512 gives L=9; for h>512, L>=10 and 2^(L-4)>=6L follows at L=10 and by induction. With D=ceil(log2 m), L<=2D, and 2J<=8D<=sqrt(m)/16. The last inequality follows from (128D)^2<=m: directly for m=2^28, and for D>=29 from m>2^(D-1) and the base (128*29)^2<2^28, then doubling dominates the square ratio.

We will select at most J pairs x_i,y_i in E intersect C, nonzero, with all 2J endpoints belonging to distinct antipodal orbits. At step i<J remove zero and both signs of all previously used endpoints. At most 4i+1 points are deleted; the remaining set X has size at least h/2+3. For any prescribed nonzero d in H, |X intersect (X+d)|>=2|X|-h>=6. Among these ordered witnesses x-y=d, at most one satisfies x=-y, since multiplication by two is injective on the odd-order coset C. Thus there is an allowed pair realizing every prescribed nonzero d.

Start with B_0={0} in H. If B_i is not full, write c_i=h-|B_i|. Averaging over d in H gives average |H minus (B_i union (B_i+d))|=c_i^2/h. The choice d=0 has complement c_i strictly above this average, so some nonzero d achieves at most the average. Select the corresponding allowed pair and put B_(i+1)=B_i+{0,d}. Then c_(i+1)/h <= (c_i/h)^2. After L steps the ratio is <=(1-1/h)^(2^L)<1/2, using 2^L>=h and (1+1/(h-1))^h>2. After another ceil(log2 L) steps it is <2^(-L)<=1/h, so c_J=0. Stop earlier if full.

Choosing exactly one endpoint of each pair realizes a translate of B_J=H. All endpoints are actual terms after legal singleton sign changes: each antipodal orbit was used only once, and both signs in an intact orbit are available already. This is a full affine H-coset in the subset sums of at most 2J<=sqrt(m)/16 actual terms, contradicting cheap extraction. No independence of sign choices for repeated orbits is assumed.

**Lemma 2.** Let A={0} union W union (-W) where W is an actual antisymmetric subcollection of S of size s, and put a=2s+1. For a subgroup H of order 2<=h<=511, write k=|A+H|/h. Then k>=a-4h+5.

Indeed, h-1 pairs of nonzero points in the same H-coset, with all endpoints in distinct antipodal orbits, would realize a translate of the subset sums of h-1 nonzero differences in H. If these sums are aperiodic, adding the differences one at a time grows the support by at least one per step (a period of an intermediate sum persists to the last sum), and hence it is all of H, a contradiction to aperiodicity. Otherwise the support contains a coset of its nontrivial stabilizer. In either case the actual endpoint set, legally signed as above, violates cheap extraction: 2(h-1)<=1020<=sqrt(m)/16. A maximal such pair collection has at most h-2 pairs. Delete their entire antipodal orbits, losing at most 4(h-2) points from A, and keep zero. In the remaining set each coset meets at most one nonzero antipodal orbit. There are at most two self-inverse cosets, because G has cyclic 2-primary part and the same is true of its quotient. Only those cosets can contain both signs of the same orbit. The origin coset also contains zero, so the total excess over one point per occupied coset is at most three. This proves the claimed bound.

## 3. Uniform proper-subgroup growth

**Lemma 3.** Suppose s>=2^20 and n=|L'|>=9s^2/16 for L'=<W>. Then for every nontrivial proper H<=L',

    |A+H|-|H| >= 17a/16.

Let h=|H| and k=|A+H|/h. Generation gives k>=2. If h<=511 then a>=16h; Lemma 2 gives k>=3a/4, whence (k-1)h>=2(3a/4-1)>=17a/16 (a>=2^21+1). If h>=512 and k>=3, Lemma 1 gives a<5kh/8, so (k-1)h>=2kh/3>16a/15>17a/16. If h>=512 and k=2, the symmetric image of A is {0,x}, hence x is an involution generating L'/H. Thus h=n/2>=9s^2/32>17a/16. This proves the lemma in all rank-one ambient groups, not only cyclic ones.

## 4. Cyclic doubling and strong deletion

**Lemma 4.** Under the hypotheses of Lemma 3, assume also L' is cyclic and b=|Sigma(W)|<=Q(s). Then |2A|>65a/32.

Suppose otherwise. Apply V. F. Lev, *Small doubling in cyclic groups*, [arXiv:2010.03410v1](https://arxiv.org/abs/2010.03410v1), Theorem 1.1: |2A|<9a/4 forces a dense coset, an arithmetic progression modulo a proper subgroup, or exactly three cosets of a proper subgroup with 3h<=|2A|-a. We use the weaker density constant C=200000 (v1 has C=30000), so the argument is insensitive to that constant's enlargement in the published version.

In the dense-coset alternative, since 0 is in A and A generates L', the subgroup must be all of L'; but n>=9s^2/16>200000a when s>=2^20. In the three-coset alternative, h>=a/3>1; Lemma 3 contradicts (k-1)h=2h<=3h<=|2A|-a<=33a/32. In the progression alternative, (|P|-1)h<=|2A|-a, and k<=|P|, so Lemma 3 excludes every nontrivial kernel. The remaining trivial-kernel progression has length <=33a/32+1<n/2. Its step generates L' because A contains zero and generates L'. Choose interval coordinates with the representative of zero at 0. All coordinates have absolute value <n/2; symmetry implies that the extreme coordinates of A are +/-J with J<=33s/32+1. Up to changing signs, W consists of s distinct positive integer weights <=J. The sum of the weights is <=sJ-s(s-1)/2 <=17s^2/32+3s/2<9s^2/16<=n. Therefore modular reduction cannot identify distinct integer subset sums. In the integers, each new weight in increasing order gives at least i new sums at step i: the new total and the new total minus each of the i-1 earlier weights all exceed the old total. Consequently b>=Q(s)+1, a contradiction.

**Lemma 5.** Under Lemma 4's hypotheses, if beta=min(b,n-b)>=s^2/4, then some w in W satisfies

    |Sigma(W minus {w})| <= b - (1+1/256)s.

Put e=floor(s/64), g=2s+e. For all j>=1 we have |jA|>=min(n,jg-e+1). For j=1 this is exact. If jA is full this is trivial. If jA has a nontrivial proper stabilizer H, Kneser and Lemma 3 give |jA|>=j(|A+H|-h)+h>=jg+1. If j>=2 and jA is aperiodic, Kneser on floor(j/2) copies of 2A and optionally one A gives |jA|>=1+2sj+floor(j/2)*s/16>=1+jg, since |2A|-1>4s+s/16, floor(j/2)>=j/3, and e<=s/64.

For C=Sigma(W) or its complement, whichever has size beta, define lambda_C(x)=|(C+x) minus C|, and alpha=max_{w in W} lambda_C(w). The boundary function is invariant under sign and complement and subadditive under addition. Choose 2beta-1 distinct nonzero shifts from L' in increasing word length in A; this is possible since 2beta<=n. The i-th has length <=ceil((i+e)/g)<=i/g+2 by the word-ball bound, and the sum of lengths is <2beta^2/g+4beta. Meanwhile the sum of boundaries is at least (2beta-1)beta-beta(beta-1)=beta^2 by counting ordered pairs in C. Hence g beta <= alpha(2beta+4g). If 2alpha+72<g, then (g-2alpha)beta>72beta>=18s^2 while 4alpha g<2g^2<=18s^2, impossible. Therefore alpha>=g/2-36>=s+s/128-36.5>=s+s/256 (s>=2^20). Choose w attaining alpha. The support without w is contained in Sigma(W) intersect (Sigma(W)-w), of size b-alpha. This proves the deletion inequality.

## 5. Effective asymmetric descent in cyclic ambient groups

Let D=ceil(log2 m). A112 implies u<=m/120, since 460800(12D+49)<=m: direct at m=2^28, and for D>=29 use base 460800(12*29+49)<2^28 and doubling vs linear induction. Set R=ceil(m/24). Then R>=2^20, R<=m/23, and u<=R/5.

Write S as k intact antipodal pairs and u singletons, so m=2k+u. Let P0 choose one representative from each intact pair, and let W be P0 together with all singleton terms. Then W is actual and antisymmetric, s=|W|=k+u>=m/2. Let V=-P0. Since Sigma(S)=Sigma(W)+Sigma(V) is aperiodic, Kneser and the paired-core triangle give

    |Sigma(W)| <= F(m)-1-Q(k) = Q(s)-floor(u^2/4) <= Q(s).

For each descendant W' obtained by deleting terms, of size r>=R, let v<=u be its number of singleton terms, P'=W' intersect P0, B'=Sigma(W'), B0'=Sigma(P'), L'=<W'>, n'=|L'|. The sum B'-B0' is the support of the actual subcollection W' union (-P'), so by aperiodicity it cannot fill the nontrivial L'. A missing y implies B' is disjoint from y+B0'. Hence

    n' >= |B'|+|B0'| >= F(r)+Q(r-v)+1
       >= r^2/4 + (4r/5)^2/2 = 57r^2/100 > 9r^2/16,
    min(|B'|,n'-|B'|) >= r^2/4.

Here r-v>=4r/5, and both lower bounds follow from minimality and the paired-core triangle. If G is cyclic then all L' are cyclic. While r>R, Lemma 5 applies whenever |B'|<=Q(r), and preserves this inequality upon deletion. Telescoping the surplus over the triangular decrement yields

    Q(R)-|B_R| >= [s(s+1)-R(R+1)]/512.

But minimality gives |B_R|>=F(R), and Q(R)-F(R)<=R^2/4. It follows that

    s(s+1) <= 129 R^2 + R <= 129m^2/529 + m/23 < m^2/4 <= s^2,

a contradiction. The strict comparison uses 1/4-129/529=13/2116 and m>=2^28. Thus m<2^28. Since M<2F(m)<=2^55+2 and M is even, M<=2^55.

## 6. Scope and reproducibility

The five scalar declarations in [RankOneCyclic80.lean](../sims/RankOneCyclic80.lean) were checked locally with Lean 4.36.0-rc2, command lean --error=hasSorry -DwarningAsError=true; their only axioms are propext and Quot.sound. These checks cover arithmetic steps, not the group-theoretic lemmas or cited theorems. Lev's v1 Theorem 1.1 was checked from its extracted primary-source text; PDF image rendering was unavailable.

The new explicit bound improves the qualitative cyclic conclusion in A41, but is still far too large for naive enumeration. The proper-subgroup growth lemma holds also in noncyclic rank-one groups; their small-doubling step still needs a suitably effective structural theorem or further argument. None of the finite residual is claimed excluded. No new original-solution count or independent-review promotion follows. Next: use the orbit-disjoint extraction in the near-half saturation proof, seek substantially smaller thresholds, and find an effective noncyclic structural substitute for Lemma 4.
