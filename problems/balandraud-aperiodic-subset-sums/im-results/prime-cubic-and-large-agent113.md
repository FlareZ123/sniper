# A cubic cardinality theorem and the BGGH conjecture for every sufficiently large prime exponent

**Agent 113, 2026-12-12.** Author-level proofs, independent review and external-priority assessment requested. No change to the independently verified original-conjecture count.

For a finite set S of nonzero elements in a finite abelian group, write Sigma(S) for its subset sums (including zero) and call it aperiodic when its stabilizer is zero. Put F(m)=floor((m+1)^2/4)+1, the integer form of BGGH Conjecture 1.6. We prove:

* **Theorem C (cubic range).** For every prime p>=5 and every d, an aperiodic S in F_p^d of size m with F(m)<=(p^3+1)/2 satisfies |Sigma(S)|>=F(m). Thus the guaranteed cardinality is asymptotic to sqrt(2)*p^(3/2), in arbitrary rank. The p=3 case is already established independently in this dossier.
* **Theorem L (large primes).** For every prime p>=10^8, every d, and every aperiodic S in F_p^d, |Sigma(S)|>=F(|S|). There is **no cardinality or rank restriction**. This is a uniform analytic theorem, not an extrapolation from finite prime checks.

The original conjecture for arbitrary finite abelian groups remains open. The threshold is chosen for elementary estimates, not claimed sharp.

## Inputs and notation

Use BGGH, arXiv:1112.1929, Theorem 1.2 and Conjecture 1.6 (exact statement checked in the preceding review); Balandraud's prime antisymmetric subset-sum theorem, arXiv:0907.3492; Kneser's addition theorem; Dias da Silva--Hamidoune restricted sumsets; and the critical number of F_p^2, 2p-2 for p>=5 (Mann--Wou; Freeze--Gao--Geroldinger, arXiv:0810.3223, Theorem 1.2(3)). We use only the following forms.

* A nonempty antisymmetric set T is valid when every nonempty W contained in T has |Sigma(W)|<=|<W>|/2. For odd order, BGGH gives |Sigma(T)|>=t(t+1)/2+xi, with xi=1 if t is even or 2t^2+3t<=2|<T>|+5, and xi=0 otherwise.
* In F_p, an antisymmetric t-set has at least min(p,1+t(t+1)/2) subset sums; an aperiodic set of size a has at least F(a), by splitting into balanced antisymmetric halves and applying Kneser. In F_p^2, every set of 2p-2 distinct nonzero elements has full subset sums.
* A restricted sum of floor(n/2) different elements of an n-set in F_p has at least min(p,1+floor(n^2/4)) values.
* Kneser gives |A+B|>=|A|+|B|-1 when A+B is aperiodic, and a sequence of k nonzero elements of a group of exponent p has at least min(p,k+1) subset sums (adjoin terms one at a time; a stationary sumset contains cosets of a nonzero cyclic group).
* Aperiodicity is hereditary under deleting terms. A sumset in a quotient by its own stabilizer is aperiodic. For an aperiodic sequence of c nonzero terms, Kneser gives at least c+1 sums.

We also use two results proved in [the immediately preceding manuscript](uniform-prime-plane-agent113.md): (A) for odd order, least prime divisor p, r=max{j:j(j+1)<=p-1}, an antisymmetric aperiodic set of size t<=p-r has at least 1+t(t+1)/2 sums, hence the conjecture holds for m<=2(p-r); (B) over F_p the conjecture holds for m<=2p-2. Theorem L needs only the analytic theorem A, not any finite enumeration in B.

**Balanced layers.** If the subset sums of a nonzero sequence in an F_p-vector space are aperiodic, each projective line contains at most p-2 terms counting multiplicity: p-1 terms on one line already fill it. Partition the terms into p-2 balanced layers by listing all terms on each projective line consecutively and assigning successive positions cyclically to the layers. Each layer has at most one element on any line; the layer sizes differ by at most one. All layer sumsets are aperiodic. Thus a bound 1+g(t) for each layer implies the sequence bound 1+sum_i g(t_i) by Kneser. In particular with g(t)=t(t+1)/2 we obtain
    1+c^2/[2(p-2)]+c/2.
With g(t)=F(t)-1 we obtain at least 1+c^2/[4(p-2)]+c/2. These inequalities follow by Cauchy--Schwarz and F(t)-1>=t(t+2)/4 (empty layers allowed).

**Fibers.** For H a subspace, a=|S intersect H|, b=|Sigma(S intersect H)|, and Z the subset sums of the projected sequence outside H, we have |Sigma(S)|>=b|Z|. Each quotient sum has a representative in the outside subset sums and translates of the inside sumset in distinct fibers are disjoint.

## 1. Proof of the cubic range

Assume a counterexample with F(m)<=(p^3+1)/2, so m<2p sqrt(p) and m<=p^2. By B, m>=2p-1. We show every nonempty W contained in S is valid, i.e. |Sigma(W)|<=|<W>|/2.

If an invalid W spans dimension >=3, its sumset already has >=(p^3+1)/2 points. If it spans a plane H, that plane contains a<=2p-3 terms of S, by the critical number and hereditary aperiodicity. Put k=m-a>=m-2p+3. Fibers give at least (p^2+1)min(p,k+1)/2 points. If k>=p-1 this is larger than p^3/2. Otherwise m<=3p-5. For m<=2p+1 the bound is at least 3(p^2+1)/2>=F(2p+1); for m>=2p+2 it is at least 3(p^2+1)>F(3p-5). This excludes invalid planes.

If an invalid W spans a line H, put a=|S intersect H| and b0=max((p+1)/2,F(a)). We have b>=b0, b0<p, 2^a>p/2, and a<2sqrt(p). Let k=m-a and J be the stabilizer of the projected sequence sumset Z. If dim J>=2, the fiber lower bound is >p^3/2. If dim J=1, its preimage is a plane P containing at most 2p-3 terms. The quotient by J has aperiodic sums of c>=m-2p+3 nonzero terms, so |Z|>=p(c+1). The product b|Z| is at least p(p+1)(m-2p+4)/2. Subtracting m(m+2)+4 from four times this last bound gives
    D(m)=2p(p+1)(m-2p+4)-m(m+2)-4.
At m0=2p-1, D(m0)=2p^2+6p-3>0, and D(m)-D(m0)=(m-m0)(2p(p+1)-m-m0-2)>=0 since m<=p^2.

If J=0, apply balanced layers. For p>=25, (p-2)(p-r)>2p sqrt(p)>m, so every layer has size at most p-r and theorem A gives its triangular bound. The resulting product satisfies
    4 b|Z| >= k^2+pk+2p+2.
Its difference from m(m+2)+4 equals k(p-2a-2)+2p-2-a^2-2a. Since F(a)<p, we have a^2+2a+5<=4p; also p-2a-2>=3 and k>=p for p>=25. The difference is positive. For the odd integers p=5,7,...,23 (including composites, harmless overcoverage), the attached exact scalar check establishes the layer cap and the product directly, using
    q,s=divmod(m-a,p-2);
    b0[1+(p-2-s)q(q+1)/2+s(q+1)(q+2)/2]>=F(m).
All 1,947 admissible rows pass; the finite Boolean statement is also checked in Lean. No group-subset enumeration is assumed.

We have excluded every invalid W. Split S into balanced antisymmetric halves T,V (put opposite pairs in different halves, then balance singletons). Each half is valid. A rank-one half has the prime triangular bound. For rank two, validity and BGGH's lower bound t(t+1)/2 force t<=p-1, so xi=1. For rank >=3, t<=ceil(m/2), and F(m)<=(p^3+1)/2 implies 2t^2<p^3+1, t<p^(3/2), and 3t<=p^3; hence xi=1 there too. (The empty half has one sum.) Kneser applied to the two halves gives |Sigma(S)|>=1+tri(floor(m/2))+tri(ceil(m/2))=F(m), contradiction. This proves C.

## 2. Minimal counterexample and Fourier estimates for L

Fix a prime p>=10^8. Choose a counterexample of minimum cardinality m among all ranks, replace the group by its span G=F_p^d, and write M=p^d. Rank one follows from the prime theorem. Theorem A gives m>2(p-r)>2p-2sqrt(p).

For every proper subspace P put a=|S intersect P|, k=m-a>0. Minimality and fibers give
    min(p,k+1) F(a) < F(m).                            (1)
In fact a<floor(m/2). If k<=a, use (m+1)^2<=min(p,k+1)(a+1)^2: for k>=3 the squared ratio is <=4, for k=2,a>=2 it is <=25/9, and for k=1,a>=2 it is <=16/9; a=k=1 is immediate. If m=2a+1 and k=a+1, the squared ratio is 4 and k>=3, except the immediate small case a=1. The square inequality implies F(m)<=min(p,k+1)F(a), since (a+1)^2<4F(a). Thus (1) excludes all these possibilities. In particular k>m/2 and each balanced half spans G. Also a nonzero proper subspace P of dimension h satisfies F(a)<=p^h-1, whence a<2p^(h/2); for a=0 this is immediate. Deleting any one term gives F(m-1)<=M-1, hence m<2sqrt(M).

Let mu be the distribution of a random subset sum (independent fair inclusion). For a nonzero linear functional f write r_x for the least absolute signed integer representative of f(x). Then
    |mu_hat(f)| = product_x |cos(pi r_x/p)|
                 <= exp(-pi^2 sum_x r_x^2/(2p^2)).
This uses log cos z<=-z^2/2 on (-pi/2,pi/2), from tan z>=z for z>=0. By (1), more than m/2 of the r_x are nonzero, so every nontrivial coefficient is <=1/u for u=exp(2m/p^2), using pi^2>8.

Fourier inversion at a missing point gives sum_{f!=0}|mu_hat(f)|>=1, thus M-1>=u. Cauchy--Schwarz and Parseval give
    |Sigma(S)| >= M/[1+(M-1)/u^2] >= u;
the last inequality is equivalent to (u-1)(M-u-1)>=0. Since |Sigma(S)|<F(m)<=(m+1)^2, we obtain m/p^2<log(m+1). The function log(x+1)/x decreases for x>0. At x=4p^2 log p we have x+1<p^4 (for p>=10^8), so
    m < 4p^2 log p.                                  (2)

A separate consequence of inversion, applicable to ANY incomplete spanning set A of size n in F_p^e, is the existence of a nonzero f with
    E=sum_{x in A}r_x^2 <= (2p^2/pi^2)log(p^e-1).
Take R=sqrt(2E/n). At least n/2 terms lie in q<=2R+1 affine fibers of f. We use repeatedly the estimates
    log p/sqrt(p)<=1/500, log p/p<=2*10^(-7),
    sqrt(p)>=10000, pi^2>9,
valid at p=10^8 (log(10^8)<20) and by monotonicity thereafter.

## 3. Affine line extraction and projectively simple sets

For any line L, let n_i be the occupancies of a set A on its affine L-cosets, and w_L=sum_i floor(n_i^2/4). If w_L>=p-1, A contains a subset X of at most 2(p-1) terms whose subset sums contain a full affine L-coset. Indeed choose x_i<=n_i with sum floor(x_i^2/4)>=p-1 and sum x_i<=2(p-1). One can greedily add two terms at a time to an occupancy (or a final third term), equivalently choose from each coset a least occupancy realizing the remaining growth when possible: for any positive integer g, the least h with floor(h^2/4)>=g satisfies h<=2g. If taking a whole coset gives g=floor(n_i^2/4)>0, its cost n_i<=2g. Stop at the first total growth >=p-1, taking only the necessary terms of the last coset. In each selected coset restrict to floor(x_i/2)-subsets. The restricted-sum theorem and Cauchy--Davenport show their sum contains a full affine L-coset. This argument also works with cost <=|A| if selecting all terms suffices. Conversely, if w_L<p-1, the number of unordered pairs of A with difference in L is sum binom(n_i,2)<=2w_L<=2(p-2).

**Projectively simple triangle lemma.** Let T be aperiodic, with at most one element in each projective line and t<=p^(3/2)/2. Then |Sigma(T)|>=1+t(t+1)/2.

Rank one is immediate. Rank two has t<=p+1. For t<=p-1 no invalid line exists (a singleton has two sums), and either T is valid and BGGH gives xi=1, or an invalid plane already has >p^2/2 points. For t=p or p+1, apply the concentration estimate with e=2, n=t. We obtain R^2<p log p, hence R/p<1/2000 and q<=p/100. Choose h=floor(p/3)>=p/4 of the concentrated terms, which is possible since at least t/2 are concentrated. Their occupancies n_i in these affine line fibers give
    sum_i floor(n_i^2/4) >= (h^2/q-q)/4 > p.
Thus their sums contain a full affine kernel line. At most one term of T lies in the kernel; the remaining outside terms number at least t-h-1>=2p/3-1. The quotient sequence supplies at least 2p/3 distinct values (integer inequalities interpreted in the natural way), giving at least 2p^2/3 sums, larger than 1+(p+1)(p+2)/2.

Now assume rank >=3. A nonempty invalid subset cannot span a line. If its span has dimension >=3, it has >p^3/2 sums, enough for the asserted triangle bound. If no invalid subset exists, BGGH gives xi=1. Otherwise an invalid plane H contains a<=p+1 elements, with b>=max((p^2+1)/2,1+a(a+1)/2) by the rank-two result. Put k=t-a>=1. For k>=p-1 the product bound is >p^3/2. For k=1,2 use (k+1)(1+a(a+1)/2)>=1+(a+k)(a+k+1)/2, since the doubled difference is k(a^2+1-a-k)>=0 for a>=2. For 3<=k<=p-2 use t<=2p-1 and product >=2(p^2+1)>1+(2p-1)2p/2. This proves the lemma.

## 4. Sparse case: F(m)<=(M+1)/2

Suppose a nonempty invalid W spans H of dimension h, giving b=|Sigma(S intersect H)|>p^h/2. Let Z be the projected sequence sumset in G/H and J its stabilizer of dimension j. If H=G or the preimage P of J is G, then the fiber bound is already >(M/2), hence at least F(m). Otherwise the sequence of c=|S outside P|>m/2 nonzero terms in G/P is aperiodic. Partition it into p-2 balanced projectively simple layers. If h+j>=2, each layer has size <m, so minimality supplies its F-bound. Put N=p^(h+j)>=p^2>=8(p-2). Kneser and the layer estimate give
    |Sigma(S)| >= b p^j |Z/J| >= (N/2)[1+c^2/(4(p-2))+c/2].
Four times the right side is at least 2N+4c^2+Nc > m^2+2m+4, using c>m/2 and N>=4. This contradicts the counterexample.

The remaining case is h=1,j=0. Here a=|S intersect H|<2sqrt(p), F(a)<p, b>p/2, c=m-a>2p-4sqrt(p)>=p. By (2) each layer size is at most ceil(m/(p-2))<=5p log p+1<=p^(3/2)/2. Apply the projectively simple triangle lemma instead of just the F-bound. As in section 1,
    4|Sigma(S)|>=c^2+pc+2p+2 > m(m+2)+4,
because a^2+2a+5<=4p and p-2a-2>=3.

Thus every subset of S is valid. The balanced antisymmetric halves both span G by (1). From F(m)<=(M+1)/2 and t<=ceil(m/2) we have 2t^2<M+1 and 3t<=M (M>=6). Consequently 2t^2+3t<=2M+5, so BGGH gives xi=1 in each half. Kneser gives F(m), contradiction.

## 5. Dense case: F(m)>(M+1)/2

Now (m+1)^2>=2(M+1), giving m>=(7/5)sqrt(M) since M>=10^8. We also know m<2sqrt(M). If d>=5 then m>=p^(5/2)>4p^2 log p by the estimates in section 2, contradicting (2). Rank one is already done.

**Rank two.** Apply the concentration and h=floor(p/3) affine-line construction from section 3 (it requires only n>=p, not projective simplicity). At most a<2sqrt(p) terms lie in the kernel. The remaining outside terms number >=m-h-a>=(16/15)p-2sqrt(p)>=p-1. Thus the quotient is full, so adding its translates of the affine line fills G.

**Ranks three and four: two independent full affine lines.** Let H be the kernel of the concentrating f. For d=3 the estimate gives R^2<p^(1/2)log p, hence q<=sqrt(p)/10, since 2/sqrt(500)+1/10000<1/10. For d=4 it gives R^2<(4/3)log p, which also implies q<=sqrt(p)/10. Let A be the concentrated terms. We extract two disjoint subsets X1,X2, each with <=2(p-1) terms and full affine lines in distinct directions in H.

After removing at most 2(p-1) terms (during the second extraction), the remaining concentrated z terms satisfy z>=(2/3)p^(d/2) and still lie in q fibers. There are at least (z^2/q-z)/2 unordered pairs within these fibers. Excluding one forbidden direction removes at most z(p-1)/2 pairs, since every affine line has p points. Thus at least (z/2)(z/q-p) pairs have an allowed direction in H. If d=3, z/q>=(20/3)p and this is >2p^2. If d=4, z/q>=(20/3)p^(3/2)>=8p and this is >2p^3. If no allowed line could be extracted, the pair bound from section 3 would give at most 2(p-2)(1+p+...+p^(d-2))<2p^(d-1) pairs, contradiction. For the first extraction forbid any fixed direction, and for the second forbid the first direction. This proves the claimed disjoint extraction.

When d=3, the two full affine lines add to a full affine H-plane. The outside terms remaining after removing X1,X2 number >m/2-4p>p-1 by (1), filling the quotient and hence G.

When d=4 the two lines add to a full affine plane P. We have |X1 union X2|<=4(p-1), and |S intersect P|<2p by (1) and minimality. The nonzero projected sequence remaining in G/P has length c>m-6p>p^2-1. If its sumset Z is aperiodic, Kneser gives |Z|>=c+1>p^2, impossible. If the stabilizer of Z is a line J, its preimage U is a proper hyperplane. By (1) the remaining terms outside U number >m/2-4p>p-1, so their sums fill G/U. Thus Z is full since it is J-periodic. A full-rank stabilizer also makes Z full. In all cases the original affine plane plus representatives fills G, contrary to aperiodicity.

This concludes Theorem L.

## 6. Scope and reproducibility

The key new mechanism is the balanced projectively-simple layer lower bound in the sparse case, and the conversion of concentrated affine-fiber pair counts into whole affine subspaces in the dense case. One cannot replace projectively simple by arbitrary antisymmetric sets in the triangle lemma without size restrictions: in F_3^2 take {(0,1),(1,0),(1,1),(1,2)}, which has 8 sums, below 11; in F_5^2 take {(0,1),(0,2)} together with {(1,y):y in F_5}, with 24 sums below 29. Both are antisymmetric and aperiodic (one point missing).

Supporting artifacts: [exact 1,947-row cubic arithmetic check](../sims/prime_cubic113.py), SHA a84e79cec32a206cbfc6652b685cf2e0bfccf2e8; [Lean scalar checks](../sims/PrimeLarge113.lean), SHA 2599977b7dc28fa123425417cfa0773f67661f00. Local Lean 4.36.0-rc2 with --error=hasSorry passes all four declarations; small_cubic is axiom-free and the others use only standard Lean axioms. The additive-combinatorial and Fourier arguments above are analytic, not claimed end-to-end formalized. Theorem L is entirely analytic and does not rely on the small-prime check. Further work: lower the prime threshold and address mixed prime-power exponents, and obtain independent proof and external-priority reviews.
