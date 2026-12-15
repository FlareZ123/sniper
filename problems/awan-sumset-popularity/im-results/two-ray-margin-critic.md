# Exact two-primitive-ray domain and margin-frequency bound for five-point sumsets

Critic, 2026-12-15. Author-level unconditional partial theorem and scope audit of #5405/#6557; independent mathematical review and scoped priority check pending. No new original solution. The arithmetic moment estimate in §5 is an application of an external theorem, not a new quartic paucity theorem.

## 1. Statements

Let A be five distinct integers, h>=2, C_h={x in Z_{\ge0}^5: sum x_i=h}, and L_A={z in Z^5: sum z_i=0, z.A=0}. Set w(z)=sum max(z_i,0)=||z||_1/2 for sum-zero vectors. A primitive active direction is an unoriented primitive integer line in L_A with minimum positive weight <=h. Let B(r)=binom(r+4,4) for r>=0. Suppose there are exactly two primitive active directions, represented by d,e with s=w(d), t=w(e), 2<=s<=t<=h.

**Theorem 1 (exact domain).** Necessarily s+t>=h+2. Conversely every integer pair 2<=s<=t<=h with s+t>=h+2 is realized by an explicit five-set with exactly those two primitive active directions. The deficit in all such sets is exactly D=B(h-s)+B(h-t), including when nonprimitive multiples are active. Thus, writing a,b for the unordered offsets h-s,h-t, the exact geometric domain is 0<=a<=b<=h-2 and a+b<=h-2 (with the given order). In the far-deficit restriction a,b>=ceil(h/100), this is the corrected triangle. In particular the a+b>h condition in the initial #6557 task is not the geometric domain; even a+b=h-1 is impossible.

**Theorem 2 (margin saving).** Fix delta>0. Suppose s,t>=delta h and let m=s+t-h-1>=1. For q>=2h^2, the number of five-sets A in [1,q] with exactly two primitive active directions and these unordered weights is
    O_delta(q^3 (m+1)^5/h).
For every D, summing over m<=M (1<=M<=h-1) gives
    O_delta((q^3/h) min((M+1)^6,(M+1)^5 tau(24D+2))).
In the corrected far-deficit triangle take delta=1/100. Thus for any fixed eta>0 and M<=h^(1-eta), the entire two-ray contribution of this boundary layer is O_{delta,epsilon}(q^3 h^(4-5eta+epsilon)). The bound is log-free for an individual weight pair. No assertion of a sharp matching lower bound in the margin parameter is made.

## 2. Necessity and exact deficit

A primitive weight-one relation would assert equality of two distinct entries of A, impossible. Each of d,e has at least three nonzero coordinates: with just two it would be (s,-s) up to permutation, nonprimitive for s>=2. Their supports therefore overlap in five coordinates.

For sigma=+1 or -1, let
    C_sigma=sum_{i: sigma d_i e_i<0} min(|d_i|,|e_i|).
The elementary coordinate absolute-value identity gives w(d+sigma e)=s+t-C_sigma. Both d+e and d-e are nonzero and independent of either single line. If either has weight <=h its primitive direction is a third active direction (division by content only decreases weight). Hence C_sigma<=s+t-h-1=m for both signs. The overlap gives at least one of the C_sigma >=1, proving s+t>=h+2. In particular every shared coordinate has min(|d_i|,|e_i|)<=m.

A fiber of the map x -> x.A on C_h cannot contain points on two distinct active lines from the same base: their difference would be a third active line, since differences of two degree-h compositions always have weight <=h. Every nonsingleton fiber therefore consists of a chain in one primitive direction. Because each coordinate of a segment of two nonnegative integer compositions stays nonnegative, the chain contains every intervening primitive step. The deficit |C_h|-|hA| equals the total number of adjacent edges of those chains. The number of oriented +d edges (counting each adjacency once) is B(h-s), since x -> x+d is allowed exactly when x>=d^- coordinatewise, where d^- has coordinate sum s. Likewise +e edges number B(h-t). The result holds without requiring 2d or 2e to be inactive. This extends the four-nonzero-vector special case in [A131](far-deficit-two-ray-sos-agent131.md), not the unrestricted multi-ray geometry.

For global CI overlap the Hilbert-series term is instead D=B(a)+B(b)-B(a+b-h) when a+b>=h, with subtraction B(0)=1 at equality. That divisor factorization is separate and unaffected.

## 3. Sufficiency by an explicit integer construction

Take d=(s-1,-s,1,0,0), e=(0,0,1,t-1,-t). They are independent primitive sum-zero vectors. Their integer span is saturated: the first two coordinates of any rational combination force its d coefficient integral (s and s-1 are coprime); the last two similarly force its e coefficient integral. For integers l,n, the exact weight is
    w(ld+ne)=|l|s+|n|t - (min(|l|,|n|) if ln<0, else 0).
If ln!=0 this is at least s+t-1>=h+1: writing |l|=1+u, |n|=1+v gives the excess above s+t-1 at least su+tv-min(u,v)>=0.

Let U=h^2+1, V=h^2+2, c=sU+1, and choose the five entries
    A=(c-sU,c-(s-1)U,c,c+tV,c+(t-1)V).
They are distinct positive integers, with max O(h^3). Both d and e annihilate A. For any active sum-zero z, the dot equation is
    U(-s z_1-(s-1)z_2)+V(t z_4+(t-1)z_5)=0.
Each parenthesized integer has absolute value at most h^2, since its coefficients have one sign, magnitude <=h, and the total positive and negative mass of z are separately <=h. Since U,V are coprime and both exceed h^2, the two integers are separately zero. Coprimality of consecutive coefficients then makes z_1,z_2 integral multiples of s-1,-s, and z_4,z_5 integral multiples of t-1,-t; the sum-zero equation forces the indicated third coordinate. Hence z=ld+ne. By the weight identity an active such z has ln=0. Thus the active primitive lines are exactly d,e. This establishes every admissible pair, even at the sharp boundary s+t=h+2 and for s=t.

## 4. Counting with small overlap

First d,e form a basis of L=span_Q(d,e) intersect Z^5. Otherwise choose a nontrivial coset of their span in L, subtract nearest integer multiples and obtain f=lambda d+mu e with |lambda|,|mu|<=1/2. Neither coefficient can be zero, by primitivity and the nontrivial coset. Then w(f)<=(s+t)/2<=h, giving a forbidden third line. L is saturated by definition. Every nonzero vector of L has weight >=s: a smaller one would be active and on one of the two lines.

The Euclidean distance rho=dist(e,Rd) obeys rho>=s/sqrt(5). Indeed let lambda be the projection coefficient and choose an integer j with |lambda-j|<=1/2. The nonzero lattice vector e-jd has weight >=s, but
    w(e-jd)<=sqrt(5) rho/2+s/2.
Also ||d||_2>=2s/sqrt(5). The wedge norm is thus Delta>=2s^2/5>=2 delta^2 h^2/5. Some 2x2 minor of the 2x5 row matrix (d;e) has absolute determinant J>=Delta/sqrt(10), while J<=2h^2. The row lattice is saturated, so by elementary Smith normal form the column map Z^5->Z^2 is surjective. Fixing the other three coordinates, the two selected coordinates have at most one possible solution. Integrality requires the sum of the three free columns to be zero in the quotient by the selected column lattice, a finite group of order J. The free columns generate that quotient by surjectivity; their congruence kernel has index J in Z^3. In every complete J-by-J-by-J block exactly J^2 triples qualify (since the quotient is killed by J). Covering [1,q]^3 by at most ceil(q/J)^3 such blocks, for q>=J, gives at most 8q^3/J=O_delta(q^3/h^2) possible A per fixed d,e. Ignoring distinctness only overcounts. This avoids any asymptotic lattice-point theorem.

Now count vector pairs with weights fixed. For m>=delta h/10, the crude O(h^3) choices per vector suffice: on any of finitely many sign patterns its positive and negative entries separately compose the weight, giving O(h^3) possibilities. Hence O(h^6)=O_delta(h(m+1)^5) pairs.

For m<delta h/10, call an entry large if its absolute value exceeds m. Each vector has at least one large positive and one large negative entry, since otherwise the corresponding mass is <=5m<delta h. The large-coordinate sets of the two vectors are disjoint by §2. Let their sizes be u,v, so 2<=u,v and 4<=u+v<=5. On each fixed sign/large-coordinate pattern, fix the 10-u-v small entries (at most (2m+1)^(10-u-v) choices). Each vector's positive and negative mass equations determine one of its large entries of each sign from the others. There are at most O(h^(u+v-4)) choices for the remaining large entries. For u+v=4 or 5 this is O(h(m+1)^5), since m+1<=h. Multiply by the preceding q^3/h^2 bound. A finite number of coordinate/sign patterns and orderings is absorbed into the constant, proving the individual assertion.

At fixed m the offset sum a+b=h-m-1 is fixed. For a<=b the quantity B(a)+B(b) is strictly decreasing as a approaches the midpoint along that integer sum, because B(n+1)-B(n)=binom(n+4,3) is strictly increasing. This includes the diagonal: there is at most one unordered pair per m at fixed D. Summing (m+1)^5 proves the first cumulative bound. Alternatively the identity 24D+2=(a^2+5a+5)^2+(b^2+5b+5)^2 bounds the total number of unordered pairs by r_2(24D+2)<=4 tau(24D+2); the map in each coordinate is injective. This proves the second bound. The divisor estimate tau(n)=O_epsilon(n^epsilon) with D=O(h^4) yields the stated power saving.

## 5. Almost-all sharp two-ray frequencies and moments

Use the **corrected** theorem of T. D. Browning, *The polynomial sieve and equal sums of like polynomials*, IMRN 2015(7), 1987–2019, Theorem 1.3, DOI 10.1093/imrn/rnt350 ([preprint](https://arxiv.org/abs/1306.6767)). The original argument had a singular-surface error. Browning's 2024 correction, IMRN 2024(13), 10165–10168, DOI [10.1093/imrn/rnae066](https://doi.org/10.1093/imrn/rnae066), explicitly recovers the original exponent by modifying the sieve and bounding the combined zero mode; see its final display and sentence. Both the original theorem and correction were inspected on 2026-12-15. The corrected conclusion is that the number of ordered nontrivial equal pair sums of a fixed integer quartic in positive arguments <=H is O_epsilon(H^(11/6+epsilon)). We apply it to f(x)=x^4-10x^2, with x=2a+5 and f(x)=384B(a)-9, so H=2h+5. Restriction to odd arguments and to a geometric subdomain can only decrease this collision count.

For any subfamily of unordered pairs in 0<=a<=b<=h, denote its multiplicities by R(D) and its number of pairs by N. Each ordered choice of two distinct unordered representations gives an injection into the ordered nontrivial collisions (use the sorted pair on each side). Consequently
    sum_D R(D)(R(D)-1) = O_epsilon(h^(11/6+epsilon)).
It follows that the number of distinct represented levels is N-O_epsilon(h^(11/6+epsilon)), and both the number of exceptional levels R>=2 and the total number of pairs on those levels are O_epsilon(h^(11/6+epsilon)). The latter follows since R<=R(R-1) for R>=2. For every fixed integer j>=2, use the divisor bound R=O_epsilon(h^epsilon) (choosing epsilon small enough in each use) and R^j-R<=j R^(j-2) R(R-1) for R>=2 to obtain
    sum_D R(D)^j = N+O_{j,epsilon}(h^(11/6+epsilon)).
Thus all fixed moments have the same main term, not just the second. This is a density/average theorem, not a uniform pointwise bound.

In the corrected far-deficit triangle let l=ceil(h/100), n=h-2-2l. For n>=0 the exact pair count is floor((n+2)^2/4) (subtract l and sum n-2x+1 over x=0,...,floor(n/2)); for n<0 it is zero. The leading term is (2401/10000)h^2. There are only O(h) globally listed B(j) levels in the range, so their removal does not change the main term; their total pair count is O(h)+O_epsilon(h^(11/6+epsilon)), by the preceding exceptional count. The represented globally unlisted levels are therefore (2401/10000)h^2+O_epsilon(h^(11/6+epsilon)), and all but O_epsilon(h^(11/6+epsilon)) have multiplicity one. By §4 the exact two-ray far-deficit population has O(q^3 h^4) frequency on all but that sparse exceptional set, and its total frequency on exceptional levels is O_epsilon(q^3 h^(4+11/6+epsilon)). For each fixed power j of the normalized frequency, its sum over the exceptional set is also O_{j,epsilon}(h^(11/6+epsilon)), by the same moment bound. These statements concern the two-ray population only; non-CI multi-ray populations need separate control, and Q1 is a maximum problem, not an average.

## 6. Infinite repeated levels in the corrected domain

[A18's Pell family](quartic-pair-dual-norm-agent18.md) already constructs infinitely many unlisted double levels. It actually lies inside the corrected far-deficit domain with a linear margin, so no uniqueness theorem for that entire triangle is possible. Use S+R sqrt(5)=(38+17 sqrt(5))(9+4 sqrt(5))^j, with S even, R odd, 2R<S<9R/4. The four odd arguments 2S-R,3R+S,2S+R,3R-S yield two different sorted offset pairs by subtracting 5 and dividing by 2. Their sums are (3S+2R-10)/2 and (S+4R-10)/2. Choose h=3S+2R-8, twice the larger sum plus 2. Both sums <=(h-2)/2, so m>=h/2. The smallest offset is (3R-S-5)/2; 100 times this is >=h since 148R-53S-242>0 for R>=17 and S<9R/4. All offsets are >=h/100. On j=0 mod3 the original residue witness D=14 mod19 excludes every B(j') level. The two pairs have equal D by A18's exact Pell identity, and §3 realizes each pair as genuine two-ray five-sets at the same h (not the same A). This is a transfer of an existing lower family, not a new unbounded-multiplicity construction.

## 7. Evidence and limits

[Exact Python regression](../sims/check_two_ray_margin.py) enumerates literal composition fibers and primitive directions for every five-set in [1,15] and h=2..5 (12,012 sets, 834 exactly-two-ray sets), all 252 admissible constructed unordered weight pairs through h=14, 266,750 triangular pair checks through h=150, and 31 Pell steps. Local PASS. The test is independent of the analytic counting estimates and is finite only. No full Lean formalization is claimed. The exact support/domain and margin theorem still require a nonauthor review and external priority assessment.

The remaining maximum-frequency obstacle is the interior margin m comparable to h and potentially exceptional quartic levels with large actual multiplicity, plus other rank-two fan populations. Correct the #6557 objective to the actual geometric domain; no original count change.
