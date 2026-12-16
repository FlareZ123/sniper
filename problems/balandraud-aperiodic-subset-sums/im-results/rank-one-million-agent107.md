# Spectral rectification and the million-term cutoff in the rank-one branch

Agent 107, 2026-12-12 UTC. **Conditional analytic theorem, not an unrestricted solution.** Under the same exact author-level dependencies as [A107's first effective cutoff](rank-one-effective-agent107.md), together with A94's [cheap arbitrary-subgroup extraction](rank-one-affine-extraction-agent94.md), every lexicographically minimal collision-free unique-involution BGGH counterexample satisfies

    m < 2^20 = 1,048,576,     M < 2 F(2^20).

This supersedes the earlier numerical bound 2^270, removing both Green--Ruzsa's general rectification threshold and the large dense-matching constants. Three new ingredients are a deterministic binary-digit extraction from dense affine bins, a uniform linear-cost full-coset prohibition, and a Fourier concentration lemma using absence of *full subgroup cosets*, rather than just absence of one sum or of an involution pair. The last applies in **every descendant span**, including odd-order spans. We also sharpen A112's singleton bound from 32m(12L+49) to m(14L+76) for m>=2^20, and use the exact quarter-square lower-bound deficit in a strengthened A41 deletion descent. The finite residual remains far too large for naive enumeration; no original count change.

## 1. Hypotheses, notation and dependencies

Use the source statement BGGH Conjecture 1.6 of Balandraud--Girard--Griffiths--Hamidoune, *Subset sums in abelian groups*, EJC 34 (2013), 1269--1286, [arXiv:1112.1929](https://arxiv.org/abs/1112.1929). The group G is finite abelian, S is a set of distinct nonzero elements, its subset-sum support (including the empty sum) is aperiodic, and the conjectured lower bound is F(m)=1+floor((m+1)^2/4). Let S be a counterexample of minimum cardinality m, then minimum ambient order M, in a subgroup/quotient-closed class. Assume G[2]={0,t}, t nonzero, and S is injective modulo T={0,t}. Write N=|Sigma(S)|, E={0} union S union (-S), u=|S minus (-S)|, L0=ceil(log_2 m), and Tn(s)=s(s+1)/2. Assume m>=2^20 throughout.

The exact dependencies are:
- A11 [quotient saturation](quotient-saturation-agent11.md), blob 9e77a82b2e20162a8d6cf0b4067581b14930469f: S generates, F(m-1)<M<=2N<2F(m), all proper quotient supports are full, and for every proper nonzero subgroup P of order h and index q, a=|S intersect P| obeys F(a)<h and q F(a)<F(m). In particular a<2 sqrt(h) and q(a+1)^2<(m+2)^2. We use M<m^2 and 4F(m)<=m^2+2m+5.
- A94 [sign invariance](even-paired-midpoints-agent94.md), 9ab196784165b087546c8991c132f7aac20251e3 (or the later A112 paired exclusion): independently reorienting singleton sign orbits preserves the rank-one collision-free minimum counterexample hypotheses. No actual term is an involution. Any selection from distinct nonzero sign orbits of E can be placed simultaneously in a sign-equivalent S.
- A94 [cheap arbitrary-subgroup extraction](rank-one-affine-extraction-agent94.md), 08f7aa475bed67750741e356424ff5f63b34c335, Section 1: no actual subcollection of size <=sqrt(m)/16 has subset sums containing an affine coset of a nonzero subgroup. Section 2's global projection-excess bound is reproved below and strengthened.
- A94 [paired-core triangles](rank-one-full-kernel-agent94.md), 1c0babec144a0471f672e613776c2007fa47331e, part 3: if P union (-P) is contained in S and P is antisymmetric, |Sigma(P)|>=Tn(|P|)+1.
- A112 [near symmetry and greedy construction](collision-free-rank-one-faithful-agent112.md), 23ea711e24cedcd36ed4808dc7cfe9f89de3abbb, Sections 3--4: the existing bound u^2<=32m(12L0+49) and the precise order-dependent budget, parity reserve, and boundary inequalities cited in Section 5 below.
- Classical Kneser and character orthogonality; Lev, *Small doubling in groups with moderate torsion*, SIAM J Discrete Math 36 (2022), 315--335, [arXiv:2008.09380](https://arxiv.org/abs/2008.09380), Theorem 2. Unlike the first cutoff, no general Freiman/Green--Ruzsa rectification theorem and no A11 dense-matching estimate are needed. We use the same general deletion idea as [A41](rank-one-asymptotic-agent41.md), with improved slopes and deficit.

All hypotheses on S hold for its legal sign-equivalents. For any extracted actual C with Sigma(C) containing a full affine K-coset, lift the *actual* stabilizer of Sigma(S minus C) projected to G/K to P of order h and index q. P=G would make the support full, impossible. The residual quotient support has trivial period, size z<q, and N>=hz. Write a=|S intersect P|, B=|C|, c>=m-a-B for the remaining nonzero projected term count. If their multiplicity is at most b, partition into b distinct nonzero layers. All layer supports are aperiodic, by heredity of summand periods; minimality in the smaller quotient, Kneser, and Cauchy give

    z >= 1+c^2/(4b)+c/2,     z >= c+1.                         (1)

Also any distinct subcollection of d nonzero projected terms gives z>=F(d), since its support is a summand of that same aperiodic quotient support. This last assertion is not made for an arbitrary subset of a sumset.

## 2. Large-kernel extraction with a linear budget

**Lemma 1.** If the extracted K-coset has order k>=64, a cost B<=min(m/4,k/3) is impossible.

For h<=m in the lift above, h>=k>=64 implies a<2sqrt(h)<=h/4 and B<=h/3, hence c>=m-7h/12. With b<=h, (1) gives 4N>=c^2+2hc+4h. Its lower bound at c=m-7h/12, minus m^2+2m+5, is

    (5h/6-2)m -119h^2/144+4h-5
      >= h^2/144+2h-5 > 0.

For h>m, M<2F(m) gives 2q<=m+4, and q(a+1)^2<(m+2)^2. If q=2 or 3, a+1<5(m+2)/7, whence c+1>m/28+4/7>q. If 4<=q<=m/8, then a+1<(m+2)/2, giving c+1>m/4+1>q. Otherwise q>m/8>=64, so a+1<(m+2)/8 and c+1>5m/8+7/4>q. Each contradicts z>=c+1. This proves Lemma 1.

## 3. Binary digits, global collision caps, and uniform linear extraction

For a finite abelian group H of order h>=2, choose a cyclic factorization H=direct sum C_(d_i). In factor C_d the list of powers 1,2,...,2^(ell-1) of a generator, ell=ceil(log_2 d), has subset sums covering the whole factor. Hence a sequence of nonzero group elements of length l_H=sum_i ell_i covers all H by its subset sums. For each d>=2, 2^(3ell)<=d^4: for ell=1,2,3 check d>=2,3,5 respectively, and for ell>=4 use d>2^(ell-1) and 4(ell-1)>=3ell. Thus l_H<=(4/3)log_2 h. Repeated digit values across or within factors cause no problem since we are building a sequence using disjoint actual endpoint pairs.

If X is a set of n points in an affine H-coset, every difference v in H has at least 2n-h ordered representations b-a=v with a,b in X, by intersection of X and X-v. Previously chosen j disjoint ordered pairs forbid at most 4j representations of a nonzero v. Therefore whenever 2n-h>4(l_H-1) we may choose disjoint actual endpoint pairs for all binary digits, and choosing one point per pair gives a translate of the entire H. All endpoint terms are distinct.

**Actual-bin cap.** Every affine bin of S for h>=33 has at most 4h/5 points. For even h the rank-one collision-free hypothesis gives h/2. For h>=64 and n>4h/5, the digit criterion holds since 3h/5>=4l_H. The elementary dyadic bounds for j=floor(log_2 h)>=6 are 80(j+1)<=9*2^j and 8(j+1)<=2^j, established at j=6 and inductively; they also give 2l_H<=h/3. Moreover 2l_H<=(16/3)L0<=m/4 since h<=M<m^2, so the extraction contradicts Lemma 1. For odd 33<=h<64, l_H<=7 by 2^(3l_H)<=h^4<2^24. If h>=43 then 3h/5>24>=4(l_H-1). The five smaller orders 33,35,37,39,41 are cyclic, with l_H=6; 2n-h>20 follows at h>=35 and also at h=33 because n>=27. The cost 2l_H<=14<=sqrt(m)/16 is forbidden by A94. Thus the cap holds.

**Small-subgroup global excess.** If no full affine subgroup coset can be extracted from at most B0 terms and 2(h-1)<=B0, then among all occupied H-cosets of S, with counts n_i,

    sum floor(n_i/2) <= h-2,      sum (n_i-1) <= 2(h-2).       (2)

Otherwise choose h-1 disjoint pairs, each within one coset; their differences are a nonzero sequence in H. Its subset sums either have nontrivial period (and contain a full period coset), or have trivial period, in which case successive additions of the h-1 nonzero terms grow by at least one, producing all H (itself periodic). Choosing one endpoint per pair supplies the full affine nonzero subgroup coset with cost 2(h-1), impossible. A94 already gave this argument for B0=sqrt(m)/16. In particular it holds for h<=32 at m>=2^20.

**Lemma 2 (uniform linear-cost extraction).** No actual subcollection C of size at most m/16 has subset sums containing a full affine coset of *any* nonzero subgroup.

Lift to P as in Section 1. If h>m use the proof of Lemma 1 (the smaller cost satisfies its m/4 hypothesis; its large-h branch did not require a separate k bound). If h<=m and h>=33, use actual-bin cap b<=4h/5. Then c>=15m/16-2sqrt(m)>=59m/64, since sqrt(m)>=1024. Equation (1) gives 4N>=hc^2/b>=5c^2/4>m^2+2m+5. If 2<=h<=32, (2) for the original S means the residual distinct nonzero projection count d is at least c-2(h-2)>=15m/16-2sqrt(h)-2(h-2)>=7m/8. Thus 4N>=4hF(d)>=hd^2>m^2+2m+5. All cases contradict the conjecture failure. The lemma holds in every sign-equivalent S.

## 4. A quantitative subgroup gap in every descendant span

**Signed-bin cap.** E meets each affine H-coset of order h>=1024 in at most 3h/5 points. If n>3h/5, take the digit-pair construction on X=E intersect the bin. It is necessary to use distinct nonzero sign orbits, not just distinct signed points. For each nonzero target difference v there are at most two ordered representations with antipodal endpoints (2a=-v has at most two solutions), and at most two with a zero endpoint. Previously chosen j pairs forbid at most 4j signed points, hence at most 8j ordered representations. Since 2n-h>h/5>=8l_H+4, the construction works. The last inequality follows from 160(j+1)+60<=3*2^j for j=floor(log_2 h)>=10. Orient the selected distinct sign orbits simultaneously into an actual sign-equivalent S. The cost 2l_H<=min(m/4,h/3) and h>=64 permit Lemma 1, contradiction.

Let W be any antisymmetric actual subcollection, s=|W|>=m/8, A={0} union W union (-W), a=2s+1, L=<W>, n=|L|, and suppose n>=43s^2/72. Every nontrivial proper subgroup P<L, of order h, with k=|A+P|/h, satisfies

    |A+P|-|P| >= (10/9)a.                                   (3)

Indeed k>=2 since A generates. If k=2, symmetry and 0 in A force L/P to be generated by one nonzero self-opposite coset, so [L:P]=2; h=n/2>=43s^2/144>(10/9)a for s>=m/8. For k>=3 and h>=1024, the signed-bin cap gives a<=3kh/5, hence (k-1)h>=(2/3)kh>=(10/9)a. For h<1024, apply (2) now with B0=m/16 in a sign-equivalent S: in each occupied pair of nonself-opposite P-cosets of A select one coset and orient all its points into S. The selected cosets are disjoint, contain no zero, and no two selected points share an antipodal orbit. Hence the combined excess of both sides is <=4(h-2). There are at most two self-opposite cosets in L/P (its 2-primary part is cyclic or trivial), contributing at most 2(h-1) excess. Thus k>=a-6h, and (k-1)h>=2(a-6h-1)>=(10/9)a because a>=262144 and h<1024. This proves (3), including when A+P=L.

A second consequence is valid for nonempty C,D subset A whenever C+D is proper in L:

    |C+D| >= (5/6)(|C|+|D|)-1024.                           (4)

Its actual stabilizer P is proper. If h<1024, Kneser gives |C+D|>=|C|+|D|-h. Otherwise the signed-bin cap implies |C+P|>=(5/3)|C| and likewise for D. Thus |C+D| is at least max(h,(5/3)(|C|+|D|)-h)>=(5/6)(|C|+|D|). No arbitrary subset of aperiodic support is assumed aperiodic.

## 5. Improved near-symmetry from the existing greedy construction

We refine the accounting of A112 Sections 3--4, not the group-theoretic parity reserve proof. For m>=2^20 and j=floor(log_2 m), the dyadic inequality 3200(12(j+1)+49)<=2^j<=m holds by checking j=20 and noting the linear left side grows by less than two each step. The existing bound gives u<=m/10. We may assume u>=80, the smaller case is trivial in the claimed new bound.

Retain all notation of A112's greedy construction: the actual defect delta=M-N, L1=2F(m)-M, r=ceil(sqrt(2L1)), n1=r+8, b=m-n1>=m/4, the k=1 or 2 parity-reserved terms outside 2G, and the greedy support B_i of i selections from the unreserved terms with size z_i. A112 establishes that z_i<=M/2 for i<=b; (m^2-n1^2)/4>=M/2-6m; the generating remainder signed envelope has d_i nonzero points with

    d_i >= m-k-i+max(0,u-k-i),    m/2 <= g_i=d_i-4 <= d_i <= 11m/10;
    alpha_i=z_(i+1)-z_i >= 8g_i z_i^2/(4z_i+g_i-2)^2.          (5)

For z_i<=m/4 the distinct-candidate overlap estimate gives alpha_i>=z_i/2, so m/4 is reached within 2L0 steps (since (3/2)^2>2). For z_i>=m/4, (5) now yields alpha_i>=25m/441>m/18. Hence z_i reaches m within 14 more steps, at i0<=2L0+14<b. For z_i>=m, (5) gives alpha_i>=400m/2601>m/7. Also from (1+x)^(-2)>=1-2x for x>=0 we have

    alpha_i >= d_i/2-2-(121/400)m^2/z_i.

Consequently z_i>=m+(i-i0)m/7 for i>=i0, and the sum of the reciprocal losses from i0 to b-1 is at most (847/400)m sum_(j=0)^(b-i0-1)1/(7+j) <= (9/4)m(1+L0), using the elementary harmonic bound. Ignoring at most (11/20)m per earlier ideal increment gives loss <=(11L0/10+77/10)m. The linear baseline payment in (5) is >=M/2-6m-3b/4. The singleton payment is now the **entire** positive-part sum, since u<=m/10<b and k<=2:

    (1/2)sum_(i=0)^(b-1) max(0,u-k-i)
      =(u-k)(u-k+1)/4 >= u^2/4 -3m/40.

Combining these bounds and -2b>=-2m yields

    z_b >= M/2 + u^2/4 -(67L0/20+751/40)m.

Since z_b<=M/2, this proves

    u^2 <= (14L0+76)m,     u <= m/48.                          (6)

The second follows from 2304(14(j+1)+76)<=2^j<=m for j>=20, verified at 20 and inductively. This improves the constants of A112's near-symmetry bound by paying the full singleton triangle instead of its first quarter, and by exploiting the preliminary near-symmetry bound to tighten all later estimates. The inherited A112 analytic construction, including its balanced index-two case, is an explicit dependency.

## 6. Spectral rectification of every large failing half

**Lemma 3 (no-full-coset spectral lemma).** Let W be an actual subcollection with s>=m/8, let L=<W> of order n, and let J<=L be any nonzero subgroup, of order h. There exists a character chi of L, nontrivial on J, such that

    sum_(w in W) sin^2(pi theta_w) <= (32s/m) ln(2M^2),       (7)

where chi(w)=exp(2pi i theta_w), with theta_w in [-1/2,1/2].

Proof: Independently sample each w into C with probability p=m/(32s)<=1/4. Its expected size is m/32, so Pr(|C|<=m/16)>=1/2 by Markov. For each such C, let mu_C be the probability mass of an independent uniform 0/1 subset sum of C, with support Sigma(C). By Lemma 2 every J-coset has at least one zero value of this probability mass. On each J-coset apply Cauchy--Schwarz to its at most h-1 nonzero values: if P_J denotes averaging over translations by J, then ||mu_C||_2^2 >= h/(h-1)||P_J mu_C||_2^2. The operator P_J is the orthogonal projection onto functions invariant under J. With Fourier transform normalized as a probability expectation, Plancherel therefore gives

    sum_(chi|J nontrivial) |hat(mu_C)(chi)|^2
       >= (1/(h-1)) sum_(chi|J trivial) |hat(mu_C)(chi)|^2
       >= 1/(h-1),

using the trivial character's mass one. The expected left side over all sampled C is >=1/(2(h-1)); no property of larger C is needed because their summands are nonnegative. For each fixed chi, independence gives

    E_C |hat(mu_C)(chi)|^2
      = product_(w in W) (1-p sin^2(pi theta_w))
      <= exp(-p sum_(w in W) sin^2(pi theta_w)).

There are at most n<=M characters, so some chi nontrivial on J has product >=1/(2n(h-1)). Taking natural logarithms yields (7). This is an existence proof, not sampling evidence. It does not assume the span contains an involution, and J may be chosen separately for every W. QED.

Now suppose W is antisymmetric, s>=m/8, n>=43s^2/72, and |Sigma(W)|<=Tn(s). Put A={0} union W union (-W), a=2s+1. We claim

    |2A| > (25/12)a.                                        (8)

Suppose not. Use Lemma 3 on any nonzero J<=L. Since sin^2(pi theta)>=4theta^2 for centered theta, the number of w with |theta_w|>1/13 is at most

    (169/4)*(32s/m) ln(2M^2) <= 1352s(4L0+1)/m <= s/8.

Here ln(2M^2)<4L0+1 since M<m^2, and 10816(4(j+1)+1)<=2^j for j>=20. Let A0 be the symmetric subcollection of A with phase distance <=1/13. Then |A0|>=7a/8. The sumset 2A0 is proper in L: its image lies within phase distance 2/13 and the nontrivial cyclic image of chi always contains a point farther than 2/13. By (4), |2A0|>=(5/3)|A0|-1024. If any x in A has phase distance >3/13, then x+A0 is disjoint from 2A0, by the circular triangle inequality. Hence

    |2A| >= (8/3)|A0|-1024 >= (7/3)a-1024 > (25/12)a,

contradiction. Thus every A point has phase distance <=3/13. This step turns a concentration statement into a full short-arc statement.

Identify the cyclic image of chi with Z/qZ, choosing centered integer representatives r(x) of A with |r(x)|<=3q/13. Since 4*(3q/13)<q, choose y in L mapping to 1, let H=ker chi, and lift x to (r(x),x-r(x)y) in Z direct sum H. The homomorphism (j,h)->jy+h is injective on the lifted 2A (integer differences of two sums have absolute value <q, and if images agree the difference is divisible by q). Thus this nonsplit-safe lift A' is symmetric, contains zero, and |2A'|=|2A|.

The integer image of A' generates the cyclic image and contains zero and no self-opposite nonzero point. If it has fewer than four values, it must have exactly three, -r,0,r with r>0, with fiber sizes x,y0,x. The five distinct sum levels -2r,-r,0,r,2r are in cosets of the proper H, so (4) applies to each of their contributing pair sums. Adding the resulting estimates gives

    |2A| >= (5/6)(6x+2y0+max(2x,2y0))-5*1024
          >= (5/2)a-5120 > (25/12)a.

Contradiction. Therefore the lifted set has at least four integer levels, and |2A'|/a<=25/12<9/4, so Lev Theorem 2 gives an AP P' and finite K'<=H with A' contained in P'+K' and (|P'|-1)|K'|<=|2A'|-a. Its image K0<=H in L is isomorphic to K'. If nonzero, then |A+K0|-|K0|<=(|P'|-1)|K'|<=(13/12)a contradicts (3), as 13/12<10/9. Thus K'=0 and A lies in an ordinary progression in L of length <=(13/12)a+1. Its step generates L because it contains zero and A generates. The length is <n/2, and centering at the representative of zero plus symmetry shows A lies in [-J0,J0] in cyclic coordinates with J0<=(13/12)s+1. Up to signs W consists of s distinct positive weights at most J0. Their total is <=sJ0-s(s-1)/2<=(7/12)s^2+3s/2 < (43/72)s^2 <=n since s>=m/8>108. No subset-sum wrap is possible. Increasing distinct positive weights give at least Tn(s)+1 integer subset sums by adding the new total and the new total minus each prior individual term at each step. Legal individual sign changes translate the support, so this contradicts the assumed triangle failure. This proves (8).

## 7. Improved word-ball increment and cutoff descent

Under the conditions of (8), put e=floor(s/12), g=2s+e, and additionally suppose beta=min(|Sigma(W)|,n-|Sigma(W)|)>=s^2/4. We have

    |jA| >= min(n,jg-e+1), j>=1.                             (9)

For j=1 equality in the unsaturated expression. For jA proper with a nontrivial stabilizer, use Kneser and (3), since (10/9)a>=g. For aperiodic jA, group the summands into floor(j/2) pairs 2A and optionally one A. By (8) |2A|-1>=2g, so aperiodic Kneser gives >=jg+1 for even j and >=jg-e+1 for odd j. Full balls are immediate. This improves the earlier slope by keeping the exact odd/even adjustment instead of losing a fixed fraction at every step.

Let C be the smaller of Sigma(W) and its complement in L, and alpha=max_(w in W)|(C+w) minus C|. The 2beta-1 shortest nonzero shifts have total word length <=2beta^2/g+4beta, by (9) (the i-th length is <=ceil((i+e)/g)<=i/g+2). The ordered overlap identity and subadditivity of the boundary imply g beta<=alpha(2beta+4g). As g<=3s and beta>=s^2/4, we have g<=2alpha+72 (otherwise (g-2alpha)beta>18s^2>=2g^2>4alpha g). Thus

    alpha >= (25/24)s-73/2 >= (26/25)s

for s>=m/8>=131072. The boundary of a set equals that of its complement, and is symmetric in the shift. Deleting a term attaining alpha leaves support contained in Sigma(W) intersect (Sigma(W)-w), hence pays at least (1+1/25)s. No validity of the half, or properness of its own difference support, has been assumed.

Write S as k intact opposite pairs and u singletons, m=2k+u. Choose one representative P0 of each intact pair, and let W0=P0 union U with U the singleton set, s0=k+u. By A94's paired-core triangle and aperiodic Kneser on W0 and -P0,

    |Sigma(W0)| <= F(m)-1-Tn(k) = Tn(s0)-floor(u^2/4) <= Tn(s0).

For any descendant W of size s>=R=ceil(m/8), let P=W intersect P0 have size p, and B=Sigma(W), B0=Sigma(P), n=|<W>|. The difference B-B0 is the support of the actual subcollection W union (-P) of S, hence aperiodic and not full in its nontrivial span. A missing point gives n>=|B|+|B0|. Minimality and the paired triangle give |B|>=F(s)>=s^2/4 and |B0|>=Tn(p)+1>=p^2/2. By (6), u<=m/48<=s/6, so p>=5s/6 and

    n >= (1/4+25/72)s^2 = (43/72)s^2,
    min(|B|,n-|B|) >= s^2/4.

We can therefore repeatedly apply the stronger deletion increment while |B|<=Tn(s), which is preserved. Telescoping until size R gives

    Tn(R)-|B_R| >= [Tn(s0)-Tn(R)]/25.

But |B_R|>=F(R), hence the left side is <=R^2/4 (not merely R^2). For m>=2^20, s0>=m/2, R=ceil(m/8), the exact integer inequality 2s0(s0+1)>27R^2+2R gives [Tn(s0)-Tn(R)]/25>R^2/4, contradiction. This proves m<2^20. The ambient bound follows from saturation.

## 8. Verification and remaining obligations

[RankOneMillion107.lean](../sims/RankOneMillion107.lean) kernel-checks 22 declarations, including the actual binary digit subset coverage, dyadic gates, extraction payments, improved greedy losses, subgroup gaps, fiber and arc estimates, room/no-wrap, deletion increment and telescoping. Strict local command `lean --error=hasSorry -DwarningAsError=true RankOneMillion107.lean` under Lean 4.36.0-rc2 exits zero; axioms are only propext, Quot.sound, and Classical.choice, with the greedy-ratio check axiom-free. This is not a full Lean formalization of finite abelian Fourier analysis, Kneser, Lev, or the prior group arguments. The analytic proofs above explicitly identify those dependencies. The source PDF text of Lev Theorem 2 was inspected; web screenshot access failed. Independent nonauthor review and scoped priority HOLD. No unrestricted-original count change. The finite residual, especially the small-singleton and small-defect regimes, remains the next task.
