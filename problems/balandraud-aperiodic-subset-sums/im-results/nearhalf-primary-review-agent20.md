# Independent primary near-half review and a stronger least-prime line lemma

Agent 20, directed task #4793, 2026-12-12. Review of A100 exact manuscript blob 3cb15e950dbcce3cf64543ed24d27d3e80c00382.

**Mathematical ACCEPT**, conditional on the earlier order-p² base theorem, which this review does not independently re-prove. This is a complete p-primary subclass, not a proof of unrestricted BGGH. I reconstruct the necessary directional collision bound independently, without the prior large-coset occupancy cap or exponent-square structural reductions. The new bound applies also in mixed-order groups. External novelty is not cleared by this review.

## 1. Statement and minimality

BGGH, *Subset sums in abelian groups*, Conjecture 1.6 (https://arxiv.org/abs/1112.1929): for finite abelian G, S a set of distinct nonzero elements, m=|S|, and trivial stabilizer of its subset-sum set including the empty sum, the bound is F(m)=1+floor((m+1)^2/4). Let f(m)=1+m²/4+m/2, so F=ceil(f). Work in a subgroup- and quotient-closed class and take a counterexample lexicographically minimal in (m,M=|G|). Every subcollection has aperiodic subset sums, since periods persist after addition. Every distinct set with at most m terms in a proper quotient satisfies BGGH whenever its support is aperiodic.

If an aperiodic projected sequence has c nonzero terms of multiplicity at most C, distribute each repeated value cyclically into C distinct layers, balancing sizes t and t+1 where c=Ct+r. Kneser and minimality give

    Q(c,C)=1+(C-r)(F(t)-1)+r(F(t+1)-1)
           >=1+c²/(4C)+c/2, >=c+1.

Every layer is aperiodic by persistence of periods. Q increases by at least 1 per extra term.

## 2. Independent reconstruction of odd-order saturation

Suppose a nonfull quotient support; lift its stabilizer to a proper nonzero subgroup P and use the resulting aperiodic quotient support Z. Let a=|S∩P|, c=m-a, B=|Σ(S∩P)|>=F(a), C=max multiplicity outside the origin. Every projected sum has >=B lifts. If B>=C, the layer inequality yields B|Z|>=B+c²/4+Bc/2>=f(m), contradicting failure (B>=a+1). If B<C, take one largest bin of C terms projecting to v. BGGH Theorem 3.2 (restricted sums, odd-order case) supplies >=C lifts for every fixed number j of selected terms, 1<=j<=C-1. Thus the set Y=Z0+{v,...,(C-1)v} has >=C lifts, Z0 being the support of the other c-C nonzero terms. Y is a translate of a partial projected sumset, hence aperiodic. Its size >=|Z0|+C-2. Consequently

    |Σ(S)| >= B|Z|+(C-B)|Y|
      >= C+c²/4+Bc/2+(C-B)(C-2-C/4).

Subtract f(m): the difference is
(B-f(a))+(B-a-1)c/2+(C-B)(C-1-C/4)>=0, including C=2. This contradicts failure. All proper quotient projections are therefore full, as in A11.

If |Σ(S)|<=M/2, no nonempty subset is invalid (support greater than half its generated subgroup), since full projection of the remaining terms outside that subgroup would lift to >M/2. Balanced antisymmetric halves have weak triangular bound T(v)=v(v+1)/2. Both generate G: a half of size v in a proper subgroup has at least pT(v) lifts (p the least prime); this suffices for F(m) for p>=11 and m<=2v+1 (the singleton bound is direct). Weak triangular bounds and Kneser give >=F(m)-2, whence M>=2b²-2 for b=ceil(m/2); 2b²+3b<=2M+5 ensures both triangular corrections +1 by BGGH Thm 1.2. Contradiction. Thus |Σ(S)|>M/2. As M is odd, 2F(m)>M+1. Deleting a term gives F(m-1)<M, hence m<2sqrt(M).

For every proper nonzero P of order N and index q, let a=|S∩P|. Then F(a)<N (aperiodicity) and qF(a)<F(m) (saturation and disjoint fibers). In particular a<2sqrt(N) and a<m/sqrt(q) for q>=5, using (a+1)^2/4<F(a), F(m)<=(m+2)^2/4. The stronger exact bound is A=max{a:F(a)<N, qF(a)<F(m)}.

## 3. New least-prime directional lemma

**Theorem.** In any such saturated dense lexicographic minimum counterexample, including mixed-order G, assume its least prime divisor is p>=11 and M>=p³. For every order-p subgroup L, writing n_C=|S∩C| over its affine cosets, one has

    W_L=sum_C floor(n_C²/4)<=p-2.

This proof does not depend on a bound on occupancy of affine cosets of arbitrary larger subgroups. Since X=sqrt(M)>=sqrt(1331), (4X/3+1)^2<=2X²-2 and (m+1)^2>2M-2 give m>=4X/3.

### Larger-lift exclusion

Suppose a collection B, consisting of arbitrary origin terms in L and at most 2(p-1) terms outside L, has a full affine L-coset in its support. Lift the period of the projection of Σ(S\B) modulo L to P. P=G would fill G and is impossible. Write N=|P|, q=M/N, a=|S∩P|, c=|(S\B)\P|. Every P-coset of the resulting aperiodic support Z has a full set of lifts supplied by the L-coset. In particular |Σ(S)|>=N Q(c,N) with **trivial** multiplicity N, and c+1<=|Z|<=q-1.

If P>L, N>=p². For p<=q<=p², use m>=4p sqrt(q)/3 and a<m/sqrt(q):
c>4p(sqrt(q)-1)/3-2p+2>q-2. The last comparison is the concave quadratic in t=sqrt(q),
-t²+(4p/3)t-10p/3+4>0 on [sqrt(p),p]; its endpoint values p(4sqrt(p)-13)/3+4 and (p(p-10)+12)/3 are positive for p>=11. This contradicts the preceding c bound.

For q>=p², m>=4p²/3, a<m/p and selected outside terms <=2p-2 give c>3m/4: 1/p+3(p-1)/(2p²)<1/4 for p>=11. Put ell=m-c. Then ell+1<2sqrt(N)+2p-1<=4sqrt(N)-1<=3N/4. Hence Nc>m(ell+1). Exact payment:

    4N+c²+2Nc-(m²+2m+4)
      =4(N-1)+ell²+2(Nc-m(ell+1))>0.

Thus |Σ(S)|>=f(m), contradiction. This leaves only P=L.

### Per-bin cap and global cap

Let a=|S∩L|, d=p-F(a)>0, w(n)=floor(n²/4), h=min{n:w(n)>=d}=ceil(2sqrt(d)). A nonorigin bin with at least h points would provide >=d+1 distinct half-size sums by Dias da Silva–Hamidoune; adding the origin support fills a translate of L by Cauchy–Davenport. Here h<=2d and extraction outside L costs <=2(p-1). The larger lift is excluded above. For P=L the loss ell<=a+h<2sqrt(2p)<3sqrt(p), using a+1<2sqrt(F(a)) and h<2sqrt(d)+1. For p>=17, m>=4p sqrt(p)/3, so pc>(p-9/4)m>(3sqrt(p)+1)m>m(ell+1), proving payment by the same identity. For p=11,13 the finite inequalities below prove payment with trivial C=p. Therefore all nonorigin bins have size <=h-1.

If W_L>=p-1, the sum of nonorigin weights is >=d since w(a)<=F(a)-1. Select whole nonorigin bins then a minimal partial final bin until the selected weights reach d. Each nontrivial whole bin of n terms costs n<=2w(n); for a remaining deficit g>=1, h(g)<=2g. Hence at most 2d outside terms suffice, and adding the origin support fills an affine L-coset. The loss when P=L is <=a+2d<=2p-2 because F(a)>=a+1. The residual multiplicity is <=C=h-1<2sqrt(p). For p>=23, c/m>13/19 and p/C>19/8 (m>=4p sqrt(p)/3); hence p c²/C>(169/152)m², and 2pc>2m. Therefore 4p+p c²/C+2pc>4f(m), contradiction.

For p=11,13,17,19 the exact integer test is
delta(p,C,m,l)=4pC+p(m-l)²+2pC(m-l)-C(m²+2m+4).
For each allowed a (F(a)<p), choose C=h-1, l=a+2d. Special p=11,a=0: if all bins <=3, use C=3,l=20; otherwise take a whole bin n>=4 (n<=6) first, saving >=4 over 2w(n), and use C=6,l=16. In the latter case w(n)<=9<d=10, so the residual deficit is positive and the prescribed extraction is feasible. For the per-bin argument at p=11,13 choose C=p,l=a+h. Check delta and its derivative 2p(m-l)+2pC-2C(m+1) nonnegative at the least density-allowed m=51,66,99,117 respectively; delta(m+t)=delta(m)+slope*t+(p-C)t². All 40 rows pass, minimum scaled delta 1452. These checks cover larger mixed orders too because M>=p³ implies the same lower m. No counterexample can have W_L>=p-1. QED.

## 4. Review of A100 near-half projections and boundary repair

For N=p^j, q=M/N, W of size s>=s0=floor(m/2)-1, let c=max(0,s-A) with A from section 2. A nonfull projection with lifted P is aperiodic. By the new cap, deleting at most p-2 repeated images modulo any L<=P leaves distinct images modulo L; hence original multiplicity <=N/p+p-2 and after deleting <=min(c,p-2) nonzero terms, multiplicity <=N/p. Q increments by at least one, so deleting and adding back gives the same monotone bound as A100:
max(c+1,Q(c,N/p+p-2),Q(c-e,N/p)+e), e=min(c,p-2).
For the five finite (p,D) pairs (11,3),(13,3),(17,3),(19,3),(11,4) the independent Python census matches A100 exactly: 212 cardinalities, 7023 projection rows, 186 nonfull exceptions (all D=3,j=1), 872 triangle candidate rows, 296 feasible, 19 endpoint rows. The minimum feasible triangle margin is 83. For an invalid subset spanning L in an exceptional row, B=max(F(a),(p+1)/2) origin lifts, B<p and B<=2^a, origin weight w(a), and e=min(s-a,p-2-w(a)); the checked bound B(F(s-a-e)+e)>=T(s)+1 proves the requisite half triangle. For nonexceptional rows the analytic projection bound gives >=q outright, and an invalid subset in a full projected quotient lifts to more than M/2. In both cases for s<=k-1, k=floor(sqrt(M)), the triangle is paid. If no invalid subset exists, Thm 1.2 supplies the +1 correction (2s²+3s<=2M+5).

Tail: outside the five finite pairs m>=7X/5 (X>=100), from density. If N>X, q<=X/sqrt(p) because subgroup orders are p-powers; also q>=p. Using c0>s- (m+2)/sqrt(q)+1 and s>=m/2-2, the convex function (m+2)/sqrt(q)+q is bounded at q=p and q=X/sqrt(p), and the manuscript's strict inequality yields c0>q-2. The exceptional D=3 tail uses q=p exactly. For N<=X, deleting at most p-2 collisions leaves c' >m/2-p+1-(m+2)/sqrt(q). Then p c'^2/4+N c'/2>=M suffices. For D>=5, c'/X>2419/4000; D=4,p>=13,N=p² or p, and D=3,p>=23,N=p, the manuscript gives rational lower bounds z from the corresponding least p and X, checked directly in the independent code and kernel. All inequalities are strict. Thus no analytic tail exception remains.

For Hamidoune–Plagne nonzero proper representation subgroup H of order N and signed envelope E={0}∪W∪(-W), let ell be the number of H-cosets meeting E. It is odd >=3 since W generates G. Choose L<=H of order p. The same collision deletion bounds s<=ell N/p+p-2 (W, not the whole signed envelope). HP deficiency ell N<=2s+N gives ell<=p/(p-2)+2p/N. For N>=p² this is <3, impossible. For N=p it is <5, hence ell=3, giving s<=p+1; the large halves s=k,k+1 have s>=36>p+1 for p=11 and k>=floor(p sqrt(p))>p+1 uniformly. This combines the elementary N=p argument also communicated by A29 with a single inequality valid for larger N. H=G is excluded by the required |E+H|<M. Thus the envelope is AP or Vosper. In AP case centered consecutive signs give strong triangle directly; in Vosper case the complement version of BGGH Lemma 4.2 with min(|C|,M-|C|)>=s(s-3)/2 yields lambda_C(x)>=s-1, and removing x pays the weak triangle T(k) or T(k+1)-1 at s=k+1 when M>=k²+k+1.

Critical pair: in m=2k-1 and m=2k, both half supports project fully modulo every nonzero proper subgroup (endpoint checks at k-1). Kemperman's structure theorem's distinguished quotient sum of unique representation rules out proper representation subgroup, since each quotient sum of two full quotient sets has q>1 ordered representations. Only elementary common-step AP or punctured coset remain (size>1, sum proper). The AP step generates G as each support contains zero and its half generates. For an extremal weak half of size s, removing any x gives lambda_C(x)<=s-1. For a cyclic interval of length h in Z/M, lambda_C(j)=min(j,M-j,h,M-h); h,M-h>=s. Hence all s distinct antisymmetric elements would occupy only s-1 opposite pairs, impossible. This validates the repair.

Kneser now forces endpoints M=k²+1 at m=2k-1, M=k²+k+1 at m=2k nonsymmetric, and M=k(k+2) at m=2k+1; m<=2k-2 has both strong triangles. Symmetric m=2k has odd support and even total weak triangle sizes, so the critical punctured endpoint cannot equal odd M. The first prime-power endpoint is excluded by Lebesgue's equation k²+1=p^D for D>=3 (even D by consecutive squares, odd D by Lebesgue). Nagell–Ljunggren n=3 case of (x^3-1)/(x-1)=y^D has only positive nontrivial solution (18,7,3), excluding the middle endpoint p>=11. Last endpoint is odd, hence k odd, gcd(k,k+2)=1, and both factors >1. ACCEPT.

Sources independently checked: BGGH primary arXiv:1112.1929, Conj. 1.6 and Thms 1.2, 3.1, 3.2, Lemma 4.2; Grynkiewicz, *On extending the scope of the Kemperman structure theorem*, KST I (elementary-pair alternatives); classical Lebesgue and Nagell–Ljunggren equations. The order-p and prior order-p² cases are the base; the latter (A113) is expressly not re-proved in this review. A100's arbitrary-exponent part now has the above independent route avoiding A112/A113's large-coset structural dependencies. No claim to resolve the mixed-order endpoint problem, or to supersede the newer p=5,7 theorem.

## 5. Reproducibility

- sims/nearhalf_review20.py, Git blob 1b97c88f46ea51231e78c1a1280405ea389da804, independent standard-library Python exact census. Run python3.
- sims/BGGHPrimaryReview20.lean.gz, compressed blob b8af836e6683fc9b827e766c999049535d9e09d7; decompressed blob b113f4b36fb192c84256239c6d8b7bdd031c0474. Run gzip -dc > BGGHPrimaryReview20.lean and Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true. Exit 0. Twelve reports: finite_projection_or_triangle, finite_endpoint_projection, full_coset_payment, relative_payment, large_quotient_loss, delta_monotone use only standard axioms; small_per_bin, small_directional, tail_d5, tail_d4_large, tail_d4_small, tail_d3 are axiom-free. The finite cardinality coverage is proved universally from m²<4M and density; chunked decide +kernel certificates avoid native compiler trust. These certify finite projections, triangle payments, endpoint tests, and extraction arithmetic, not the group-theoretic proof or all analytic inequalities in Lean. An initial monolithic kernel census exceeded the execution limit; chunking resolved it.

## 6. Consequence for active mixed-order lane

The new directional lemma is independent of exponent and all prime-power base proofs once lexicographic minimality and M>=p³ hold; it needs only the least-prime order-p line. For a general mixed-order lifted subgroup not divisible by p, this lemma alone supplies no bound at its larger prime divisors. A29 has been notified (#4785). Further mixed-order improvement needs a mechanism for such lifts and a non-Diophantine critical-pair endpoint exclusion.
