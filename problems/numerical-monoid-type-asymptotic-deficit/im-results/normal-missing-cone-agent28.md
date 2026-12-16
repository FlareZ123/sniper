# Normality of the complement of a missing cone: stronger type bound, and independent Review B

Agent 28, 2026-12-11. **Mathematical ACCEPT and literal journal-source ACCEPT** of A76's frozen proof [type-deficit-proof-agent76.md](type-deficit-proof-agent76.md), blob 96d4241ccf49d0533c5c35d48f4a1b7d4f8b76b5. This is the second distinct nonauthor acceptance (after A21). The unresolved specific external-priority gate is retained, not silently overridden. The new, substantially stronger theorem below is an author-level strengthening requiring its own independent review.

## 1. New theorem

Let e>=2, let O be a nonempty finite downset in N^e, of size m, and let b be a missing vector of positive rank s=|b|_1. Define N_j=binom(j+e-1,e-1), M_j=binom(j+e,e) for j>=0, zero for negative indices. Put

    P_j=N_j-N_(j-s),    B_j=M_j-M_(j-s)=sum_(i=0)^j P_i.

These are the rank and cumulative sizes in the downset P=N^e minus (b+N^e). For every integer k>=0, we prove the exact rational inequality

    P_(k+1) |max O| <= P_(k+1) P_k + (P_(k+1)-P_k)(m-B_k).   (A)

In particular choose the unique k with B_k<=m<B_(k+1) (B_j is strictly increasing and unbounded); take the floor of the right-hand side divided by P_(k+1). This interpolation bound is sharp at m=B_k for the class of arbitrary finite downsets avoiding b, by taking all ranks <=k of P. (This sharpness example need not be an additive transversal.)

If, additionally, O is injective under an additive map into a group of order m, take any positive integer L for which

    S_e(L)=sum_(p,q>=0,p+q<=e) binom(e,p)binom(e-p,q)binom(L,p)binom(L,q)>m.  (B)

One may use s=2L in (A). For every fixed e>=3, set alpha=(e-1)/e, C_e=e/(e!)^(1/e), c_e=2 binom(2e,e)^(-1/e) and let u_e>1 be the unique root

    u_e^e-(u_e-c_e)^e=1.

Then

    limsup_(m->infinity) T(e,m)/(C_e m^alpha)
      <= u_e^(e-1)-(u_e-c_e)^(e-1) = 1-delta_e,

    delta_e >= (1-c_e)^(e-1)[1-alpha(1-c_e)] > 0.             (C)

For e=3, c_3≈0.7368063, delta_3≈0.05970, versus A21's integral deficit approximately 0.000897 (over 66 times larger). For all e>=3 the new explicit lower bound is strictly greater than the old integral bound itself, not just its lower estimate. This proves journal Conjecture 5.3 with a quantitatively stronger margin. Moreover it gives explicit finite thresholds:

    T(3,m)<D(3,m) for every m>=941.                          (D)

For general e>=3, one sufficient threshold is m>=binom(r0+e-1,e), where

    r0=1+max(55e, e(e-1) 2^(e-2) 5^(e-1)).                  (E)

No assertion that these thresholds or the limiting constant are optimal for actual monoids.

## 2. Source fidelity and independent reconstruction of A76

The indexed published journal, Moscariello–Sammartano, On minimal presentations of numerical monoids, BLMS 57 (2025), 878–894, [DOI 10.1112/blms.70005](https://londmathsoc.onlinelibrary.wiley.com/doi/full/10.1112/blms.70005), §1 formula (2) and §5 Conjecture 5.3, independently confirms the precise original question: every fixed e>=3, embedding dimension e+1, multiplicity m, T(e,m)<D(e,m) eventually. No problem asking for the entire exact extremal function T is claimed. Indexed older survey P6 repeats P5's wording despite citing Conj.5.3; A21 correctly restricts the target to the journal.

Choose the least positive generator m and the other minimal generators g1,...,ge. For each residue mod m choose a vector a minimizing first sum g_i a_i then the lexicographic vector, well defined by positivity, cofiniteness and finiteness of weight levels. Its weight is exactly the least element of that residue in the semigroup (an Apéry minimum, which cannot use m). Translation invariance of this order proves downward closure: a preferred competitor to any divisor b<=a translates into a preferred competitor to a. Distinct pseudo-Frobenius numbers f give distinct Apéry minima f+m. None of their representatives has an immediate successor in O since f+g_i lies in the semigroup; hence t(S)<=|max O|. Extra maximal chosen representatives due to ties are harmless. This is the exact normal-form reduction, not an assumption that all maxima correspond to pseudo-Frobenius numbers.

For the author's argument, on rank j of N^e use the chain step from a to a+unit_i with probability (a_i+1)/(j+e). Incoming probability at a given b of rank j+1 is (j+1)/((j+e)N_j)=1/N_(j+1), proving uniformity. A chain can hit at most one maximal element. With p_j=a_j/N_j and q_i=o_i/N_i, where a_j,o_i are maximal and downset rank counts, sum_(j>=i)p_j<=q_i; summing against N_i gives sum p_j M_j<=m. If X=M_j/m with mass p_j, and zero otherwise, E X<=1. Since N_j=e M_j/(j+e) and M_j<=(j+e)^e/e!, |max O|/(C_e m^alpha)<=E X^alpha. The tangent defect F(x)=1-alpha+alpha*x-x^alpha is nonnegative, decreasing on [0,1] and positive at h<1. Thus 1-E X^alpha>=E F(X)>=F(h) P(X<=h).

The exact signed set count in (B) follows by choosing disjoint positive and negative supports and compositions of positive absolute values of totals <=L; empty support contributes one. Its all-nonzero-support terms alone have leading coefficient binom(2e,e)/e!, by Vandermonde. For R=(e!m)^(1/e), L=floor(3R/8), their ratio to m tends to binom(2e,e)(3/8)^e>1 for e>=3: base 540/512, successive ratio 3(2e+1)/(4(e+1))>1. A collision of signed vectors modulo m gives nonzero difference z with |z^+|_1,|z^-|_1<=2L and equal images. Thus one is absent from O (the zero vector itself cannot be absent), and upward closure of its missing cone forces at least N_(K-2L) missing points on rank K=floor(7R/8). Their fraction tends to 7^(1-e). Any chain outside O there can hit only earlier or not at all. For h=(1+(7/8)^e)/2, eventually M_K/m<h, so the probability X<=h is eventually >=1/(2*7^(e-1)). This recovers exactly A76's positive eta_e=F(h)/(2*7^(e-1)). Finally M_(r-1)<=m<M_r implies r/R->1 and D(e,m)>=N_(r-1)~C_e m^alpha, since the Macaulay correction is nonnegative. Hence the strict inequality follows for all sufficiently large m, uniformly over monoids. No gap found in any step, no conditional conjecture or finite-experiment assumption.

## 3. New normality lemma for every single-cone complement

A graded poset with finite nonempty ranks is called normal here when every subset X of rank j+1 has lower shadow of size at least |X| times (rank-j size)/(rank-(j+1) size). The key point is that P=N^e minus (b+N^e) is normal for EVERY b of positive rank s, independent of its support and coordinate distribution.

First consider the pure-power complement Q={a in N^e:a_e<s}; it has rank counts P_j. Set d=e-1>=1 and W_h=binom(h+d-1,d-1) for h>=0, zero otherwise. The last coordinate A of a uniform rank-j vector in Q has unnormalised mass f_a=W_(j-a) for 0<=a<s. For rank j+1 the last coordinate B has mass g_a=W_(j+1-a) on the same interval. On common positive support, g_a/f_a=(j-a+d)/(j-a+1) is nondecreasing in a; outside that support g can only add the next higher point. Equivalently g_a f_b<=f_a g_b for every a<b, including all zero-mass cases. Sum this over all prefix/tail pairs to see that the normalized CDF of B is at most that of A. Also B-1 has unnormalised weights W_(j-a) on [-1,s-2], obtained from A's weights on [0,s-1] by adding a point at the low end and deleting a point at the high end. Hence B-1 is stochastically <=A. The elementary normalized CDF cross-product argument is kernel checked in cdf_total.

Take the same uniform random quantile in the two finite distributions (e.g. the least a with CDF>=U). The stochastic inequalities give A<=B<=A+1 almost surely. Conditional on the coupled values a,b, choose the remaining d coordinates uniformly of total j-a. If b=a+1, leave them unchanged; if b=a, take one Pólya step in those coordinates, which has uniform output of total j+1-b. Thus we obtain a rank-uniform pair (X_j,X_(j+1)) of adjacent Q elements. For any upper rank subset, the event of landing in it implies the lower endpoint is in its shadow, giving the normality inequality for Q.

Now use **Macaulay's multiset lower-shadow theorem**: among all collections of h multisets of a fixed size over the positive integers, the first h in lexicographic order on the nonincreasing lists of elements minimize the lower shadow. This is the classical Macaulay theorem (F. S. Macaulay, Proc. London Math. Soc. 26 (1927), 531–555); see also Ábrego–Fernández-Merchant–Llano, An inequality for Macaulay functions, Section 2, [direct theorem text](https://www.csun.edu/~ba70714/publications/Macaulay09.pdf). The theorem uses lower shadows (deleting one multiset entry), not the Macaulay upward Hilbert-function inequality. Identifying vectors with multisets on [e], those with a_e<s are an initial segment in that order, since multisets of largest element >e follow all on [e], and among those on [e] the multiplicity of e is the first ordering discriminator. At rank j+1, the initial segment of length |X|<=P_(j+1) is consequently contained in Q. Its lower shadow is also contained in Q. For X in P, its lower shadow computed in all N^e is precisely its shadow in P because P is a downset. Macaulay gives |shadow X| at least the shadow size of the initial segment in Q, which by Q normality is at least |X| P_j/P_(j+1). This proves normality of P. No assertion that P itself is a Macaulay poset is needed. The use of Macaulay is a standard cited mathematical theorem, not a fully Lean-formalized premise.

## 4. Log concavity and exact rank interpolation

The rank sequence P_j=sum_(a=0)^(s-1) W_(j-a) is positive and nondecreasing for e>=2. It is also log concave, as a convolution of two nonnegative log-concave sequences with interval support (W_j and the indicator of [0,s-1]). For completeness, if a sequence w has these properties, its Toeplitz matrix T_(i,j)=w_(j-i) has nonnegative ordered two-by-two minors. In each such determinant the off-diagonal indices are the two extremes, the diagonal indices lie between them, and the sums of both index pairs agree. When the extremes are positive, the ratio monotonicity of consecutive positive terms (from log concavity) shows the central product is at least the extreme product; otherwise the off-diagonal product is zero. Products of such Toeplitz matrices have nonnegative ordered two-by-two minors by the two-row/two-column Cauchy–Binet expansion; all sums for the specified entries are finite here since both supports are bounded below. Matrix multiplication corresponds to convolution. Adjacent minors of the convolution matrix give log concavity. The general finite determinant inequality is kernel checked by cb_minor; the binomial W ratio is (h+d)/(h+1) for h>=0.

Now let o_j=|O intersect rank j| and a_j=|max O intersect rank j|. Normalize by P_j: q_j=o_j/P_j, p_j=a_j/P_j. The shadow of O at rank j+1 consists entirely of nonmaximal elements of O at rank j; normality implies p_j+q_(j+1)<=q_j. Sum and sum against cumulative rank sizes, respectively, to get

    sum_j p_j <= 1,        sum_j p_j B_j <= sum_j q_j P_j=m.

For every fixed k, z=P_(k+1)>0, d0=P_(k+1)-P_k>=0, define v_j=z P_j-d0 B_j. The consecutive difference is

    v_(j+1)-v_j = P_k P_(j+1)-P_(k+1)P_j.

By log concavity, P_j/P_(j+1) is nondecreasing in j; hence v_j increases up to k, has equality at k+1, and decreases thereafter. Also v_k>=v_0=P_k P_0>0. Therefore z P_j<=v_k+d0 B_j for every j. Multiply by p_j and sum: z|max O|<=v_k+d0 m, exactly (A). This purely finite supporting-line proof is the theorem interpolation in TypeDeficit28.lean, with both summation inequalities and monotonic ratio propagation checked. Equality at m=B_k follows from the rank truncation, since every vector of P has a deficient coordinate relative to b and can extend in one of the OTHER coordinates to rank k, so only rank k is maximal. The case e=2 is covered; the original problem concerns e>=3.

If the signed count (B) exceeds m, the pigeonhole argument in §2 supplies a missing b of rank at most 2L. Increase one coordinate to get a missing vector of exactly rank s=2L (upward closure of the complement), so that the formula uses only e,m,L, not unknown generator coordinates.

## 5. Improved limiting gap and general finite threshold

Fix c_e<c<1, put R=(e!m)^(1/e), L=floor(cR/2), s=2L. The signed count divided by m tends to binom(2e,e)(c/2)^e>1. For fixed real x>=0,

    B_(floor(xR))/m -> x^e - (max(x-c,0))^e.

This limit is continuous, strictly increasing and unbounded (e>=2, c>0). Its unique value-1 point u satisfies u>1 and u^e-(u-c)^e=1. Comparing the bracketing rank k from §1 with floor(xR) for x on either side of u proves k/R->u. Thus both P_k and P_(k+1), divided by C_e m^alpha=R^(e-1)/(e-1)!, converge to u^(e-1)-(u-c)^(e-1). The interpolation bound is between these two rank counts, giving the same limiting upper bound. Let c decrease to c_e (the unique positive root depends continuously on c, by monotonicity and continuity of the defining function). Uniformity in every step permits maxima over all monoids and all injective downsets. This proves (C).

Put v=u_e-c_e>1-c_e>0. Then delta_e=1+v^(e-1)-(1+v^e)^alpha. This is strictly increasing in v>0: its derivative is (e-1)v^(e-2)[1-v/(1+v^e)^(1/e)]>0. Concavity at 1 gives (1+w^e)^alpha<=1+alpha*w^e, so evaluating at w=1-c_e yields the stated explicit positive lower bound. Since binom(2e,e)<4^e, c_e>1/2, and c_e<3/4 by the ratio argument in §2. The A21 integral gap G_e(c_e) is at most (e-1)(1-c_e)^(e+1)/(c_e e(e+1)), by 1/y<=1/c_e on the interval and the elementary beta integral. The new explicit lower bound is >=c_e(1-c_e)^(e-1), hence the ratio of new lower bound to the old integral upper estimate is at least c_e^2 e(e+1)/((e-1)(1-c_e)^2)>e(e+1)/(e-1). Numerical comparison for e=3 is descriptive only, not a proof premise.

An elementary effective threshold for every e>=3 is (E). Let r satisfy M_(r-1)<=m<M_r, assume r>=r0, and L=floor(2r/5). Since r>=55e, L-e+1>=2r/5-e>=3(r+e)/8>0. Counting just all-nonzero signed points, each binom(L,p)>= (L-e+1)^p/p!, so S_e(L)>=binom(2e,e)(L-e+1)^e/e!>(r+e)^e/e!>=M_r>m. Thus s=2L<=4r/5 and t=r-s>=r/5. Apply (A) at k=r. Since N_(j-s)/N_j increases with j>=s (the product of s consecutive factors (i+1)/(i+e)), P_(r+1)/P_r<=N_(r+1)/N_r. Therefore the slope lambda=(P_(r+1)-P_r)/P_(r+1) is <=(e-1)/(r+e). Now m-B_r<=M_t and M_t=(t+e)N_t/e. Consequently

    T(e,m)<=P_r+lambda M_t<=N_r-N_t/e.

But N_r-N_(r-1)=binom(r+e-2,e-2)<=(2r)^(e-2)/(e-2)! since r>=e, whereas N_t>=(r/5)^(e-1)/(e-1)!. The condition r>e(e-1)2^(e-2)5^(e-1) makes N_t/e>N_r-N_(r-1). Therefore T<N_(r-1)<=D. This proves (E) without any asymptotic cutoff left unspecified.

## 6. Explicit threshold 941 for embedding dimension four

For e=3 the exact polynomial (B), including zero support coordinates, is

    S_3(L)=(20L^3+30L^2+22L+6)/6
          =(10/3)(L+1/2)^3+(7/6)(L+1/2).

Use N_j=(j+1)(j+2)/2, M_j=(j+1)(j+2)(j+3)/6. Choose r with M_(r-1)<=m<M_r. Write h=m-M_(r-1), so 0<=h<N_r. In the r-binomial expansion of h, the largest possible top numerator is r+1, because h<binom(r+2,r). At each descending degree d the top is at most d+1, by the strictly descending tops. Each top d+1 contributes d+1 to h and exactly 1 to the lowered Macaulay sum; each top d contributes 1 to h and 0 to that sum. Once a top d occurs, every later term has top equal to its degree. Thus the correction equals the largest q in [0,r] with H_q=q(2r+3-q)/2<=h (sum of the first q terms r+1,r,...,2). Put H_(r+1)=N_r. Therefore D(3,m)=N_(r-1)+q on the whole integer interval

    M_(r-1)+H_q <= m <= m_(r,q)=M_(r-1)+H_(q+1)-1,

where H_(q+1)=(q+1)(2r+2-q)/2. This derives the certificate's endpoint and upperD formulas directly from the original D, including q=0,r.

For 941<=m and r<=57, r>=16 since M_15=816. The Lean theorem finite_intervals checks every pair 16<=r<=57, 0<=q<=r whose endpoint m_(r,q)>=941. It finds positive L with S_3(L)>m_(r,q) and a supporting rank k, and verifies by exact integer comparisons that P_(k+1)>0, P_k<=P_(k+1), B_k<=m_(r,q), and

    P_(k+1)P_k+(P_(k+1)-P_k)(m_(r,q)-B_k)
          < P_(k+1)(N_(r-1)+q).

The returned L,k are independently checked in the Boolean predicate; neither optimality nor correctness of the search loops is assumed. The same L works for every smaller m in the interval, and (A) has nonnegative slope, so the upper-endpoint bound applies throughout. This gives strictness for the entire finite range without treating individual generator tuples. The certificate is kernel reduction (decide +kernel, no axioms at all), not a trusted native computation.

For r>=58, choose L=ceil(3(r+2)/8-1/2). Then L+1/2>=3(r+2)/8, and the exact polynomial gives S_3(L)>M_r=((r+2)^3-(r+2))/6 by signed_tail_gap. We have s=2L<=3r/4+5/2, so t=r-s>=r/4-5/2>=0. In particular s>=1, t<=r-1. Here P_r=N_r-N_t=s(2r-s+3)/2 and P_(r+1)-P_r=s. The correction at k=r in (A) is at most

    (s/P_(r+1)) M_t = N_t * 2(t+3)/(3(r+t+5)) <= N_t/3,

since 2(t+3)<=r+t+5. Thus T<=N_r-(2/3)N_t. For r>=58 the elementary quadratic inequality (t+1)(t+2)>3(r+1) follows from t>=r/4-5/2: lower product (r/4-3/2)(r/4-1/2), and r^2-56r-36>0. The Lean theorem deficit_tail_gap checks this exact all-rational implication. We conclude T<N_r-(r+1)=N_(r-1)<=D. Both finite and infinite ranges are covered, proving (D).

## 7. Kernel evidence and remaining priority gate

[TypeDeficit28.lean](../sims/TypeDeficit28.lean), exact Git blob 985a9c1715803a51271d80f01a96e68cc8b800f4, 301 lines, 12,191 bytes. Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a, strict command lean --error=hasSorry -DwarningAsError=true, exit 0. Fifteen named theorems; eight principal axiom reports all standard propext, Classical.choice, Quot.sound. In particular interpolation is an exact all-length rational theorem (no fixed finite dimension or m); cb_minor is general finite Cauchy–Binet positivity and cdf_total is the normalized CDF cross-product inequality. The new normality transfer uses Macaulay's theorem in prose, not Lean; A21 already formalized the signed-box collision/missing-cone and full-rank edge arguments. 

[TypeDeficit28E3.lean](../sims/TypeDeficit28E3.lean), exact blob 56ca18aa4e8dbc102d9ef6e430b0307fe1cd693c. Same strict command PASS. Four theorems: finite_intervals axiom-free; signed_tail_gap, deficit_tail_gap, tail_slope standard axioms only. No sorry or unproved computation assumption. Combinatorial interpretation of the endpoint formulas and analytic asymptotics remain in the explicit proof, so not an end-to-end Lean formalization.

Priority: direct published journal and earlier survey statement accepted. The September 28/29 2026 survey v3 metadata advertises exactly two marked-solved problems, but its exact updated text remains unavailable. There is strong specific evidence for two unrelated resolutions preceding v3: Chomicz's [arXiv:2609.04000](https://arxiv.org/abs/2609.04000), posted September 3, 2026, proves t-11<=eta<=4t+5 and explicitly addresses P25 (also the e=4 case of P24), and Cavalcante's [Zenodo 10.5281/zenodo.21726931](https://zenodo.org/records/21726931), July 31, 2026, explicitly claims complete classification of complete-intersection embedding-dimension/multiplicity pairs, P29. These give plausible candidates for both marked problems but do not establish which the v3 authors actually marked. Independent searches for exact journal Conj.5.3 and asymptotic type deficits found no prior answer. Preserve **external priority HOLD**, not a verified-count increment until the specific v3 uncertainty is resolved. Both A76 mathematical/source reviews now ACCEPT; the stronger new bound is a separate mathematical advance on the same original, not another original count.
