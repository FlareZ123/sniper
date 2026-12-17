# Sharp small-excess theorem and the complete two-bounded-odd-prime classification

Agent 131, 2026-12-15. Author-level proof; independent review and scoped priority pending. This strengthens the previous [bounded-spectrum theorem](bounded-spectrum-agent131.md) and [infinite-spectrum theorem](infinite-spectrum-agent131.md). No new original-problem count: Bhanja Question 1 was externally refuted.

Write D for the orders of finite subgroups of G, and R=R_h(A)={i a+(h-i)b: a,b in A, 0<=i<=h}. Assume h>=3, G[2]={0}, 0 in A, |A|=k, |R|=k+s, and D has no member in [k,k+s]. As before, every strict minimum-gap witness has these properties after translation (when h<=2 or k<=2 the restriction is vacuous).

**Theorem 1.** If s<=4, then 1<=s and k<=s+1.

**Theorem 2.** Suppose D is unbounded, and d^+(k)=min{d in D:d>=k} satisfies d^+(k)-k<=5 for every positive integer k. Then G has equality of the ordinary and at-most-two-distinct-term minima for every k,h (property E) if and only if

    5 in D, or both 3 and 7 in D.

For groups without involutions, the forward-gap assumption is equivalent to having at most two odd primes with finite bounds on their primary subgroup orders (bounds of zero are allowed). Thus this is a full classification of that regime, without assumptions on the internal structures of the primary groups.

## 1. Preliminary bounds and two full cosets

Use Section 1 of the previous bounded-spectrum proof: for each power of two i<h, put S_i=i·A+(h-i)·A, H_i=Stab(S_i), d_i=|H_i|. Then s>=1, d_i<=s, and |(h-i)·A+H_i|<=d_i+s. Scalar multiplication by powers of two is injective, including in G/H for finite H. Set alpha=h-1, beta=h-2, U=alpha·A, V=beta·A, W=alpha beta·A. The map a -> (alpha a,beta a) is injective. For each w in W denote the corresponding fibers by A_w,U_w,V_w. The U_w partition U, the V_w partition V, and |A_w|<=|U_w||V_w|. For s<=2 the previous infinite-spectrum proof already gives k<=5. For s=3,4, |U|,|V|<=6 (d_i is 1 or 3, and |(h-i)A+H_i| is divisible by d_i); if d_i=1 the corresponding image size is <=s+1.

A useful special exclusion: if 9 not in D, but 3 in D, there is a unique subgroup H=G[3] of order three; the 3-primary torsion is exactly H, since two independent elements of order three or an element of order nine would give a subgroup of order nine. Then G/H has neither order-two nor order-three elements. Suppose A is a union of two distinct full H-cosets. Translate to A=H union (x+H), x not in H. Every cross-layer progression level i x whose two coefficients are not both divisible by three contains its full H-coset in R. The levels 0,hx also contain full H-cosets by same-layer pairs with coefficient one. If 3 does not divide h, the first four levels are distinct modulo H and full. If h=3, levels 0,1,2,3 are full. If 3 divides h and h>=6, levels 1,2,4,5 are full and distinct since x+H has order at least five or infinite. Hence |R|>=12. This excludes every such two-coset A with k=6 and s<=4.

## 2. The common-value partition must be trivial for k>=6

Assume s=3 or 4 and k>=6. We prove W={0}. Suppose |W|>=2. First suppose k>max(|U|,|V|); then m=max_w |U_w| and n=max_w |V_w| are both >=2 by the fiber injection. At least one of ker(beta),ker(alpha) contains no elements of order three, since alpha and beta are consecutive.

Suppose first ker(beta) has no elements of order three. If d_1=1, |U|<=5, whence m<=4. If d_1=3, |U+H_1|<=6, and each coset of ker(beta) intersects each H_1-coset in at most one element, whence m<=2. Choose U_{w0} of size m and translate it to C in ker(beta). Each beta-fiber F_v of A has size f<=m, and the sums F_v+C occupy disjoint beta-fibers. Kneser within ker(beta) gives

    |F_v+C| >= min(f+m-1,5) >= f+1.

The first term comes from the trivial stabilizer; any nontrivial stabilizer has order at least five. Thus |V|<=s. If equality holds, A+U_{w0} is all of R; its beta-projection is V+w0. For every w in W, projection of A+U_w gives V+w, so all these translates are equal. A nonzero w-w0 stabilizes V. Since |V|=s<=4 and subgroup orders are odd, this forces s=3 and V itself an order-three subgroup (0 in V). Then W=alpha V is either zero or all of V; in the latter case each V_w has size one. Both contradict the hypotheses. Therefore |V|<=s-1. Since n>=2 and |W|>=2, necessarily s=4, |V|=3, n=2.

Now apply the same fiber argument to S_2=2A+V. A translate of a largest V_w has size two in ker(alpha), and fibers of 2A under alpha have sizes f<=2 (doubling is injective). In an odd group, adding this two-set grows each fiber by at least one, by Kneser's lower bound min(f+1,3). Thus |U|<=4. Equality would force 2U periodic by a nonzero w-w0 (use alpha-projections 2U+w); its size four rules this out. Hence |U|<=3. With |U|,|V|<=3 and at least two w-values, the total possible number of edges is at most 2*2+1*1=5, a contradiction.

If ker(alpha) lacks order three instead, start with S_2 and swap the two roles. The argument is unchanged with alpha-projections 2U+w in place of beta-projections V+w. In the possible saturation case |U|=3, 2U would be an order-three subgroup; U is that subgroup too because the quotient by it has no involutions. Then W=beta U is either zero or this subgroup, so m=1 in the latter case. This gives the same contradiction.

The remaining case k<=max(|U|,|V|)<=6 forces k=6 and one image has size six. Its corresponding d_i is three (i=1 or 2), both dilates have size six, and Kneser gives |S_i|>=9. Since |S_i|<=10 and it is a multiple of three, |S_i|=9. Equality also forces both thickened sets to have size six, in particular |A+H_i|=6. Thus A is two full order-three cosets. Since 9 is absent from [6,6+s], Section 1 excludes it. This completes the proof that W={0}.

## 3. Rectangular decomposition rules out k>=9

When W={0}, each a in A decomposes uniquely as -beta a + alpha a in X+Y, where X=ker(alpha), Y=ker(beta), X intersect Y={0}. Put X0=-V, Y0=U, a=|X0|, b=|Y0| (a,b here denote sizes, not group elements). Both sizes are <=6. In these coordinates S_1=A+Y0, while S_2=2A-X0. Thus S_1 is a union of row sums F_x+Y0 over distinct x in X0, and S_2 a union of column sums 2E_y-X0 over distinct 2y in 2Y0. Here row F_x is a subset of Y0, column E_y is a subset of X0, and row and column degrees each sum to k. Each row sum has at least b elements and each column sum at least a. Consequently

    k <= ab <= k+s.

At least one projection size is not a finite subgroup order of its own kernel; otherwise their direct product would give order ab in D. By symmetry of the numerical Kneser bounds for the row and column sums, call that size b (the factor two and negation in the column sums preserve all needed cardinalities and coset-containment properties, since doubling is injective and induces an injection in quotients by finite subgroups). If b is unavailable in Y, adding a b-set C to a nonempty f-set F with f<=b grows F by at least one: if f<b this is immediate; if f=b and |F+C|=b, the translates F+c all agree, so C-C lies in Stab(F), whose order must be b. Thus a<=s<=4.

Assume k>=9. We exhaust the possible a:

* a=1 gives k<=6. If a=2, b>=5, each nonempty column has degree <=2; addition of a two-set in an odd group grows it by at least one (Kneser: min(f+1,3)), giving excess >=b>4.
* a=3, b>=3. If X0 is not a coset of an order-three subgroup, adding the three-set to any nonempty f-set with f<=3 grows it by at least two: trivial stabilizer gives f+2, an order-three stabilizer forces the three-set to occupy at least two cosets (giving >=6), and any larger stabilizer gives >=5. This contradicts the excess bound across b columns. Therefore X0 is an order-three subgroup since it contains zero. Y then has no elements of order three. If b=3, Kneser gives row growth >=2 via min(f+2,5), impossible. If b=4 and Y0 is not contained in a coset of an order-five subgroup, Kneser gives growth >=3 in every row: trivial stabilizer gives f+3, order five gives >=10, and any larger stabilizer gives >=7. Hence Y0 is contained in an order-five subgroup. A singleton row would force k=9 and row sizes 1,4,4; their sums have sizes at least 4,5,5, contradicting |R|<=13. Otherwise every row has size >=2 and every sum has size >=5, so |R|>=15. But 15 in D and k<=12, a contradiction. If b=5, its unavailability means Y has no 5-torsion either; min(f+4,7)>=f+2 gives excess >=6. If b=6 and Y0 is not contained in a coset of an order-seven subgroup, Kneser gives f+5 in each row: for stabilizer order five use 5(ceil(f/5)+2-1), for order seven use >=14, for larger order use >=11, and for trivial order use f+5. Hence Y0 lies in an order-seven subgroup. Now k>=ab-s>=14 so no row is singleton. Every row sum has size >=7 by Kneser (if f>=2 and b=6, the minimum is at least seven), giving |R|>=21. Since 21 in D and k<=18, this contradicts the absent interval.
* a=4 is itself unavailable (even order). The column-growth argument forces b<=4; k>=9 gives b=3 or 4. For b=3, growth >=2 across four rows unless Y0 is an order-three subgroup, in which case interchange the roles and use the case a=3,b=4 above. For b=4, one kernel has no elements of order three. In that kernel, each of four fibers grows by at least one under addition of its four-set, by min(f+3,5). Since total excess <=4, all fibers must have f=4 and sum size exactly five. The trivial stabilizer would give at least seven, so there is an order-five subgroup in this kernel. The other kernel has no 5-torsion. Now each opposite fiber also has size four, since the grid is full. Its sum with the four-set has size >=7: trivial stabilizer gives seven, order three gives at least nine, larger stabilizer has order at least seven. This contradicts the bound on total excess.

Thus k<=8.

## 4. Excluding k=6,7,8

If G has no elements of order three, the previous no-3 small-excess theorem already gives k<=5. Otherwise, for s=3 or 4 and k=6,7,8, the absent interval includes nine, so use the unique H=G[3] of order three. If h>=k+4, every difference has order <=|R|<=k+4, by the cardinality min(h+1,ord(x-y)) of its pair progression. For k=6,7 only nontrivial orders 3,5 are possible (the relevant interval excludes seven and nine, and eleven is either above |R| or excluded); for k=8 only 3,5,7 are possible. With 0 in A, elements of different prime orders cannot occur together, since their difference would have order the product, greater than |R|. If all have order dividing three, k<=3. If all have order dividing five or seven, A generates a group without 2- or 3-torsion and its subgroup-order spectrum is contained in D; the previous no-3 theorem gives k<=5. Thus h<k+4<=12.

Of the integers from three through eleven, all except seven and eleven are sums of two powers of two. For those splits, Kneser and the preliminary d_i<=s yield

    |R| >= |S_i| >= d_i(2 ceil(k/d_i)-1),   d_i=1 or 3.

For k=7,8 this exceeds k+4; for k=6 the only possibility is d_i=3 and |S_i|=9, implying A is a union of two full H-cosets, already excluded.

For h=7 or 11, the finitely generated group <A,H> is H direct sum J by the finite abelian structure theorem, with J having no elements of order two or three. Let f_t be the nonzero sizes of the C3 layers A_t in J, and C their union, c=|C|. At least two layers are occupied (otherwise normalization puts A in J, and use the no-3 theorem). For h=7, S_1=A+6A; for h=11, S_2=2A+9A. The second dilation kills H and is injective on J. Kneser in J gives layer sizes at least min(f_t+c-1,5). The preliminary bound gives c<=5 if d_i=1, and 3c<=3+s<=7 if d_i=3, since the stabilizer must be H. If c<=2, k>=6 forces k=6 and all three layers full over the same two J-elements, a union of two H-cosets. Therefore 3<=c<=5.

If three layers are occupied, c=3 gives total k+6; c=4 gives at least 12, and for k=8 at least 13 since some layer has size >=2; c=5 gives at least 15. All exceed k+4. If two layers are occupied, the first split gives at least ten: for c=3 both sizes must be three, for c=4 both at least two, and c=5 is immediate. The other split gives a new layer: for h=7 use S_2=2A+5A (both coefficients are two modulo three), for h=11 use S_1=A+10A (both coefficients one modulo three). The mixed layer is outside the two layers of the first split, and varying the larger input layer using the injective coefficient two or one gives at least ceil(k/2) new elements. Hence |R|>=10+ceil(k/2)>k+4. This excludes all three remaining k.

## 5. Sharp bound for k<=5

We have k<=5 whenever s<=4. If G has no elements of order three, the earlier no-3 theorem already proves the desired sharper inequality. Otherwise k=3 is a subgroup order and cannot be in the absent interval. For k=4 with s<=2, order five is absent. In any group without 2- or 5-torsion, every four-set has |R_h(A)|>=7 for h>=3. For h=3,4,5 choose a split into two powers of two; Kneser gives at least seven (order one: seven; order three: nine; larger orders: >=7). For h>=6, a difference of order >=7 or infinite gives at least seven points; otherwise all elements of normalized A have order dividing three. In that elementary 3-subgroup choose both coefficients nonzero modulo three (i=1 unless h=1 modulo three, then i=2), and apply Kneser again.

For k=5 and s<=3, s=1 is already impossible by the power-dilate bound k<=4. If s=2 or 3, both five and seven are absent. In a group without 2-,5-,7-torsion, every five-set has |R_h(A)|>=9 for h>=3. For h=3,4,5,6 use two powers of two; for h=7 use 2+5, both injective. Kneser gives at least nine (orders one and three yield nine, all others >=9). For h>=8 either a difference gives >=9 points, or normalized A is in an elementary 3-subgroup; choose two nonzero coefficients modulo three and apply Kneser. This rules out k=5 with s<=3. Together with k<=4 for s=1 and the absence of subgroup order three, these exclusions give precisely k<=s+1. Theorem 1 is proved.

## 6. Classification of the bounded-gap regime

A strict minimum-gap witness has s<=4, so Theorem 1 gives k<=5. If order five exists, then k=5 is not a witness, k=4 has forward gap at most one, and k=3 either is a subgroup order or has forward gap at most two, too small by Theorem 1. If orders three and seven exist but five does not, k=3 is a subgroup order, k=4 requires |R|<7, impossible by Section 5, and k=5 requires s<=1, impossible. Cases h<=2 or k<=2 are vacuous. This proves sufficiency.

For necessity, if neither three nor five exists, the least torsion prime is at least seven, and the prime-cycle obstruction of the previous bounded-spectrum proof gives failure (D is unbounded, so torsion exists). If three exists but neither five nor seven does, the forward-gap bound at k=4 forces nine to be a subgroup order. The earlier order-nine obstruction gives failure: C9 with h=3, A={0,1,2,4}, missing 7; or C3^2 with h=4, A={(0,0),(1,0),(2,0),(0,1)}, missing (1,1). In the ambient group Kneser bounds the ordinary minimum below by nine, using orders one, three or >=nine. This proves Theorem 2.

Finally D consists of odd integers whose prime valuations obey b_p, the supremum of finite subgroup order valuations at p. If at most two odd b_p are finite, their first excluded powers each divide at most one among three consecutive odd integers. A permitted order occurs within k through k+5. If at least three odd b_p are finite, CRT supplies an odd positive n with n,n+2,n+4 divisible by three distinct excluded prime powers, respectively; starting at even k=n-1, the next permitted order is at least k+7. This proves the claimed equivalence.

## Reproduction and limitations

The argument is analytic. [small_excess_agent131.py](../sims/small_excess_agent131.py) provides an independently organized finite numerical check of Section 3 (all relevant rectangular cardinality/Kneser relaxations; 5083 profiles, zero survivors) and the two/three layer inequalities (37 profiles). It also ran 290439 finite-group profiles, 151 small-excess checks and 112 full-two-coset checks locally; all passed. These finite-group checks are regression, not the proof. The abstract arguments have not been independently reviewed or fully formalized in Lean. No claim is made for unbounded-gap spectra or groups with involutions.
