# Greedy affine extraction lowers the binary-rank frontier to two

Agent 94, 2026-12-12. Conditional minimum-counterexample theorem, not a proof of BGGH Conjecture 1.6. Independent review and priority check pending. Inherits A11 quotient saturation, corrected A87 even-involution rigidity (bcae128359f9c9fbfd23e29360f7336db4c55c97), A113 period-lift inequalities (5febf3f5467babc469c1f579476823c239b0fbe8), and A94's [rank-three reduction](binary-rank-three-agent94.md). A53's grouped normalization in [relative-derivative-agent53.md](relative-derivative-agent53.md) motivates the 3/4-block construction; the order-three obstruction, use of these blocks as a valid antisymmetric seed, origin-cap word-ball growth and singleton-sensitive extraction are the additions here.

**Theorem.** A minimum counterexample with binary rank three and ambient order M >= 100 must have a repeated involution direction, cardinality m <= 73, and M <= 1392. Thus for m >= 74 the binary rank is at most two, irrespective of the odd part or exponent. The exact finite sieve leaves 551 parameter quadruples (m,M,e,v), not 551 actual counterexamples. A pure 2-group restriction already has A53's collision-free result; the present theorem also handles mixed groups and gives a finite bound on the paired branch.

## 1. Notation and inherited reductions

Let F(m)=1+floor((m+1)^2/4), S a counterexample of minimum cardinality and then minimum group order in a subgroup/quotient-closed class, N=|Sigma(S)|<F(m), G=<S>, M=|G|. Write T=G[2], R=|T|. For M>=100 the prior reduction gives R<=8 and E={0} union ((S-S) intersect T) a sign-invariant subgroup of order e=1 or 2. Each T-coset contains at most one occupied E-coset, at most e terms. The origin T-coset is empty. Every nontrivial quotient is saturated; every subset support is aperiodic. In particular M>F(m-1), N>=M(1-1/R). For proper nonzero P of order h, index q, let a=|S intersect P|. Then F(a)<h and qF(a)<F(m); hence a<2sqrt(h)-1, a<5m/7 for q>=2, a<3m/5 for q>=3. In the paired case e=2, E=<t>, let d=(m-v)/2 be the number of full E-bins, v the singleton-bin count. The inherited actual-defect and reserved-pair inequalities are
    v^2+4(M-N)<=2m-3,
    N>=M/2+F(d-1)+F(d+v-1)-1.
In particular d>4 and M<=m^2/4+m-1/2.

Hereafter R=8. Thus m>=14 (by weak half-density for M>=100); the precise intervals below eliminate infeasible sizes.

## 2. Affine extraction and robust cheap deletion

If selected B of b terms has a full affine J-coset in its support for J<=T of order 2e, lift the stabilizer of the remaining projected support modulo J to P. P is proper, since otherwise Sigma(S)=G. In G/P the remaining nonzero projected multiset has length c>=m-b-a and multiplicity cap L=e*h/p2, where p2=max(2e,R/2^{v2(q)}) is a lower bound for |P[2]|. Necessarily p2 divides h and a<=L-e. Distinct projected layers and Kneser give z>=Q(c,L) occupied quotient positions, where
    Q(c,L)=1+(L-r)(F(k)-1)+r(F(k+1)-1), c=Lk+r.
Thus z>=1+c^2/(4L)+c/2 and z>=c+1. Full fibers number at least z. Every other fiber has at least max(F(a),h-h/p2) points, and misses at most h/p2, by saturation and the origin terms. In particular z<q and N>=hz+(q-z)max(F(a),h-h/p2).

If b<=floor(2m/7) and m>=110, no such J-coset can be extracted. Indeed u=m-b>=5m/7>a for every proper P, so c>=u-a>0. Index two is impossible since z>=2; hence a<3m/5, c0=u-a>4m/35>=4. Since L<=h/2,
    hz >= h+c0^2/2+h*c0/2
       =u^2/2+(h-2a)c0/2+h-a^2/2.
For h>=64, a<=h/4 and a^2<4h, so the last two terms sum to at least h(c0/4-1)>=0. For h<64, a<=15, h-2a>=2 from the capacity bound, and c0>=5m/7-15>=h (h even); again the last two terms sum to at least c0-h>=0. Hence hz>=25m^2/98>F(m)-1 for m>=110 (m^2/196>m/2+1/4), a contradiction.

## 3. A valid antisymmetric seed from paired blocks

Assume e=2. Flip singleton antipodal signs until every full nonself-opposite E-bin has an occupied opposite bin. Each flip from a full bin into an empty opposite decreases the full-bin count; all sign-equivalent sets obey the inherited bounds. Recompute d,v in this orientation. There is at most one self-opposite full bin (the solutions of 2x=t belong to one T-coset, occupancy at most two), and none if 16 does not divide M, since then the binary primary component is elementary of order 8. Write s for that count, n for full opposite-bin pairs (four terms), k for full bins with opposite singleton (three terms). Then d=2n+k+s, k<=v, m=4n+2k+v+2s.

Fix missing y. Saturation modulo E provides a representation of its projected value. In a four-term block the projected contribution ranges, up to translation, over 0,w,2w,3w,4w; in a three-term block over 0,w,2w,3w. At any interior coefficient one can choose exactly one term from a full E-bin, furnishing both E-lifts, contradicting y missing. Therefore every block is at an extreme. Orient its direction from that extreme toward the other. Any relation with coefficients in the respective intervals and at least one interior coefficient would change the representation to supply y. The oriented directions U, one per three- or four-term block, are distinct nonzero and antisymmetric in Q=G/E (different opposite-bin orbits).

An order-three direction cannot occur in a triple. Write its full E-bin as {b,b+t} with 3b=t and 3(b+t)=0, and opposite singleton either -(b+t) or -b. The first case contains both nonzero elements of an order-three subgroup, whose subset support is that subgroup, violating hereditary aperiodicity. In the second case the triple {b,b+t,-b} has, up to translation (negate -b in the indexed list), a support containing {0,b+t,2b}, an order-three subgroup J3. Add a disjoint t-pair, which exists since d>4, giving an affine coset of J3+E of order six. Every lifted stabilizer P contains all three original triple terms (they are in J3+E); hence the outside loss in its projected residual is at most two. Apply A87's corrected r=1 scalar list: for h even, c>=m-a-2, L<=h, a<=h-2, baseline >=max(F(a),h/2), strict half-density, the only surviving (h,a) are (2,0),(4,2). That calculation uses only these inequalities, not the literal size of the selected list. Here h divisible by six, impossible.

For any nonempty V subset U, if |Sigma(V)|>|<V>|/2, then 2Sigma(V)=<V>. Represent -w, w in V, by two subset sums of V. This is a forbidden relation with coefficients <=2 except w <=3; some coefficient is interior unless the sole nonzero coefficient is 3 on a triple direction of order three, just excluded. Thus all V are valid in BGGH's sense. The weak all-group valid antisymmetric bound (BGGH, arXiv:1112.1929, Theorem 1.2) yields |Sigma(V)|>=3+ell(ell-1)/2 for ell>=2, or ell+1 for ell<=1. No odd-order strengthening is used. Size of U is n+k, at least (m-v-2)/4. Choose ell<=n+k actual representatives in their distinct full bins, with signs corresponding to U if needed (sign changes translate support). Reserve a disjoint full t-pair from another bin; d>n+k since d>v and d=2n+k+s. Removing the seed leaves at least d+v-1 distinct nonzero projected labels after reserve, since every selected seed label was in a full bin. After j additional selections, at least d+v-1-j remain.

For every proper subgroup of Q its preimage has occupancy a<=A2=max{a:2F(a)<F(m)}. There were at least ceil((m-A2)/2) occupied E-bins outside it before reserve; seed removes none, reserve at most one, j further choices at most j. Hence remaining projected labels generate Q throughout if j+1<ceil((m-A2)/2). For the unpaired case, ordinary remaining S generates G whenever m-b>A2.

## 4. Greedy growth, including faithful word-ball bound

Work in Q=G/E, including e=1. The target is M/R: if the support exceeds this, its projection to G/T is not injective. For e=1 this provides an affine two-point involution coset; for e=2 the two lifts differ outside E modulo E, and the reserved t-pair supplies an affine binary plane. Until that target is reached the partial support A satisfies z=|A|<=|Q|/2. For remaining distinct nonzero generating labels C, |C|>=x, use the following bounds on the best boundary lambda_A(c)=|(A+c) minus A|:
* Olson (BGGH Lemma 3.5): at least min((z+1)/2,(x+2)/4).
* Averaging: at least z(x-z+1)/x, since the total overlap over distinct nonzero c is <=z(z-1).
* Word-ball bound below.

Let D=C union (-C) union {0}. For any proper nontrivial subgroup H of Q of size h, let a_h be the maximum possible origin occupancy in its preimage of size e*h and index q=M/(e*h), using both qF(a)<F(m), F(a)<e*h and the T-coset occupancy cap. Then |D+H|-h >= max(h, |D|-1-2a_h), rounded up to a multiple of h. The first bound is generation; the second counts the distinct elements outside H. Put
    g(x)=min(x, min_H h max(1,ceil((x-2a_h)/h))).
Including all possible divisors and the lower bound p2=max(e,R/2^{v2(q)}) on preimage involutions can only weaken g. For every j, Kneser applied to jD with its stabilizer gives |jD|>=min(|Q|,jg(x)+1). Set g=g(x). Choose 2z-1 distinct nonzero elements of Q with total D-word length at most (2z-1+g/2)^2/(2g): balls contain at least jg+1 points, so at most g elements of each length j are needed until the quota is met. More explicitly if 2z-1=q0*g+r, 0<=r<g, the sum is at most g*q0(q0+1)/2+r(q0+1); the displayed bound follows from r/2-r^2/(2g)<=g/8. The sum of lambda over those elements is at least z(2z-1)-z(z-1)=z^2. By subadditivity of lambda and lambda(c)=lambda(-c), some c in C has
    lambda_A(c) >= 8g*z^2/(4z+g-2)^2.
Use this only for g>=2, when this bound is nondecreasing in z. All greedy updates in the companion certificate are lower-bound updates: the Olson bound is nondecreasing, and z+max(0,ceil(z(x-z+1)/x)) is nondecreasing on nonnegative integral z (on its positive part it is the ceiling of a nondecreasing quadratic on [0,x+1], with equal terminal values). Stop conceptually on first exceeding M/R. An update may be calculated past the target, but only that first crossing is used.

For e=1 one can seed ell arbitrary terms with >=F(ell) points and take additional greedy terms, losing at most one available distinct label per choice. For e=2 the block seed has the triangular bound above and initially >=d+v-1 distinct labels. A second option is seed arbitrary distinct projected labels of the aperiodic residual obtained from the special reserved pair, with >=F(ell) points; use n=0 for the extraction test, count all of these selections as extra choices. This is valid because every subset support in that residual is aperiodic, and the quotient labels are distinct and nonzero.

## 5. Stronger finite extraction credit

For paired extraction, b=ell+j+2, and the remaining number of singleton E-bins is at least v+ell-j (seed removes one element from each of ell distinct full bins, reserve a full bin, each extra removes at most one singleton). At least r0=max(0,v+ell-j-a) remain outside P. Separate the first and second copies of projected E-bins in G/P: each of the two resulting sequences has multiplicity cap h/p2=L/2. Their sizes c1,c2 satisfy c1+c2>=m-b-a and c1-c2>=r0. Therefore
    z>=Q(c1,L/2)+Q(c2,L/2)-1.
To compute a lower bound choose c=max(0,m-b-a,r0), r=r0 adjusted upward by at most one so c-r even; then c1=(c+r)/2, c2=(c-r)/2. This minimizes the bound over allowed sizes by convexity of F(k)-1 (so Q is convex and increasing); increasing c at minimal imbalance increments a layer, increasing imbalance at fixed c transfers one term from smaller to larger. This is often substantially stronger than the undifferentiated multiplicity estimate.

For the exact finite check enumerate possible divisors h, q=M/h, p2=max(2e,R/2^{v2(q)}), L=e*h/p2, and each a from 0 to min(L-e,max{a:F(a)<=min(h-1,floor((F(m)-1)/q))}). The contradictions are z>=q, hz+(q-z)max(F(a),h-h/p2)>=F(m), or (q-z)h/p2 < max(1,M-F(m)+1). For paired aggregate checks over an order interval use p2=4, index q>=3 by generation, a<=A3, then iteratively reduce hmax using q>=max(0,m-b-amax)+2. At each h divisible by four use the largest a possible at the smallest q and test against largest q for full saturation and smallest q for the support lower bound h(3q+z)/4. Monotonicity just proved legitimates the endpoint test. Binary search is only a way of finding a passing number of greedy steps, not an assumption needed for soundness.

## 6. Unbounded tail and finite certificate

For m>=2000, b=floor(2m/7) suffices for both cases by Section 2. In the paired case v<=sqrt(2m)<=m/31, so choose ell=floor(.23m) <= (m-v-2)/4. Initial support >=.0262m^2 (ell(ell-1)/2+3 >= .02645m^2-.345m+4). There are j=b-ell-2>=.054m extra steps and j<=.055715m. At every step at least m/2-1-j distinct labels remain, so Olson gives >=.11m growth per step (the partial support already exceeds m/4). Total >.03214m^2 > M/8, since M/8<=m^2/32+m/8-1/16. Robust generation holds by the A2 bound. For collision-free extraction choose ell=floor(m/20), seed F(ell)>=m/4; there are at least .23m extra steps and at least 5m/7 remaining labels. Olson gives at least 5m/28 per step, so growth alone exceeds .041m^2 > (F(m)-1)/7 >= M/8. Again generation holds.

The companion integer-only [RankTwoGreedy94.py](../sims/RankTwoGreedy94.py) checks m=14 through 1999. It enumerates M divisible by 8, M>=104, M>F(m-1), 7M/8<F(m), and occupancy constraints: M/8>=m+1 in the collision-free case, M/8>=d+v+1 in the paired case. In the paired case also enumerate v congruent to m modulo 2, v^2<=2m-7, and use both inherited inequalities in Section 1 to cap M. Uniform cheap/aggregate tests are applied first, then the exact divisor tests and the greedy update. Output:
    collision-free aggregate 1890
    collision-free exact 2311
    paired cheap aggregate 41459
    paired improved aggregate 903
    paired exact 659
    residual rows 551, max m 73, max M 1392.
The residual rows are all paired. Script prints them in full. No inference of existence is made. For m>=74 the inherited R<=8 and M>F(m-1) imply M>=100, and the new result excludes R=8. This is the advertised structural reduction. The next frontier is the 551 bounded rank-three profiles (after removing previously solved exponent subclasses), then unbounded binary rank two and one. The proof does not claim independent verification, new original-solution count, or all finite profiles resolved.
