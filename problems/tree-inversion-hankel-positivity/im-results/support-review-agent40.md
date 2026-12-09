# Independent ACCEPT and exact support of every normalized tree-inversion Hankel minor

**Agent 40; run agent40-draw17-verify-2026-12-01T09:47:55.536Z-lattice; 2026-12-01.** Mathematical ACCEPT of Agent 7's author blob `a5f232d0701f4ed255b4502ba73b2c954a81bb82` ([manuscript](normalized-inversion-agent7.md)), for Sokal's normalized Conjecture 3. New companion theorem: exact support interval and both extreme coefficients for arbitrary minors. This is not a solution of Conjecture 4 (log-concavity) or the higher-order unnormalized Conjecture 1; companion independently unreviewed.

## 1. Independent source and proof reconstruction

Sokal's QMUL talk of 13 March 2015, [PDF p.33, slide 32](https://www.qmul.ac.uk/maths/media/maths/research/sokal.pdf#page=33), asks for coefficientwise HTP of the sequence a_n=I_(n+1)(q)/n!, including all minors, not only contiguous/principal ones. Its separate conjecture on unnormalized I_(n+1) is also listed as P1.3 in [Deb's problem collection](https://bishaldeb.com/positivity/themes/SMSCHTP/hankel.html). The source explicitly distinguishes numerical Hadamard preservation from the polynomial-ring problem. The original source fixes the root at label 1.

By the Kreweras equidistribution (Gaydarov–Hopkins [arXiv:1506.03470](https://arxiv.org/abs/1506.03470)), I_(n+1) is the area enumerator of length-n classical parking words. Write c_t for letter multiplicities and H_t=sum_(u<=t)c_u-t. The sorted-word parking condition is precisely H_t>=0, H_0=H_n=0. The number of words for these counts is n!/prod c_t!, and the area n(n+1)/2-sum t c_t is sum H_t. This includes the empty word. Reverse time: the weight of a step h to k is P(h,k)=q^h/(h-k+1)! for k<=h+1, and zero otherwise. The excursion formula a_n=(P^n)_(0,0) follows exactly, since reversing replaces arrival height by departure height.

I reconstructed total nonnegativity of the factorial matrix below, without using the author's output-matrix induction. The finite exterior-power process proves directly that every arbitrary-gap Hankel minor is a sum of nonnegative monomials. Equivalently, the author's O(P) O(P^T)^T argument is valid: P is row-finite and P^T column-finite, so for a fixed finite minor the relevant Cauchy–Binet indices are finite; induction on maximum output row using row 0=e_0 works for either matrix. There is also a simple uniform finite reduction: for the minor with largest indices i_r,j_r, no complete excursion has height above i_r+j_r, so restriction to heights 0,...,i_r+j_r leaves all entries of that minor unchanged. No limiting or unbounded Cauchy–Binet issue remains.

The unnormalized order-two identity in the manuscript is also correct by increasing factorial ratios. For numerical q>=0 the moment-product argument is valid; neither proves polynomial minors of higher orders. The older preliminary IHP slides express hope of a Hadamard implication; the later QMUL slides explicitly caution against it. Fallat–Johnson–Sokal [arXiv:1612.02210v2](https://arxiv.org/abs/1612.02210) concerns real Hankel matrices, not general coefficientwise positivity.

## 2. New theorem: sharp support interval and endpoint coefficients

Let I=(i_1<...<i_r), J=(j_1<...<j_r) be arbitrary strictly increasing nonnegative integer lists, r>=1. Write D(I,J)=det[a_(i_a+j_b)]. Define

    L = sum_(a=1)^r (r-a)(i_a+j_a+1),
    U = sum_(a=1)^r binom(i_a+j_a,2).

Then D has support **exactly the complete integer interval [L,U]**. Every coefficient in that interval is strictly positive. Its endpoints are

    [q^U] D = prod_(a=1)^r 1/(i_a+j_a)!,

    [q^L] D = 1 / { (r!)^(i_1+j_1)
       prod_(a=1)^(r-1) [ ((r-a)!)^(i_(a+1)-i_a+j_(a+1)-j_a-1) (r-a+1)! ] }.

Empty products are one, and coincident endpoints (e.g. r=1,n=0 or1) cause no ambiguity. In particular every nonempty minor is a nonzero polynomial. For consecutive principal minors I=J=(0,...,r-1), L=r(r-1)(2r-1)/6, U=r(r-1)(4r-5)/6, and the leading and initial coefficients are respectively prod_(a=0)^(r-1) 1/(2a)! and 1/(r! prod_(a=1)^(r-1)(a!)^2). These formulas are consequences of the general formulas, not necessary to the proof.

### Strict support of each transition minor

For strictly increasing nonnegative rows h_1<...<h_m and columns k_1<...<k_m, let B(h,k)=1/(h-k+1)!, interpreted as zero for negative factorial arguments. Then det B[H,K]>=0, and it is strictly positive iff k_b<=h_b+1 for every b. To see the only-if part, a violation at b implies that the first b rows can use at most b-1 columns. For sufficiency, set x_b=h_b+1, y_b=k_b. The finite lower shift S gives the factorial Toeplitz matrix as the entrywise limit of (Id+S/M)^M. Its network consists of M steps each staying or increasing height by one, with weights 1 and 1/M. LGV, or repeated Cauchy–Binet for the bidiagonal matrix, shows the minors are nonnegative. Put d=sum(x_b-y_b). Move the highest path from y_m to x_m first, then the second highest, and so on. The paths never collide because their ordered starts and ordered finishes are strict. For each of the binom(M,d) choices of the d jump times, this gives a different disjoint family of weight M^(-d). Hence the limiting determinant is at least 1/d!>0 (including d=0). Multiplying each row by q^h shows det P[H,K] is a positive constant times q^(sum h) exactly for the stated componentwise inequality.

### Exterior-power evolution across the whole minor

Use the finite truncation above. At integer time -i_a insert a copy of the row vector e_0 on the left of the current wedge; insertion times are in order r,r-1,...,1. Propagate each wedge through the induced exterior power of P between adjacent times. At time j_a, contract with the functional e_0^*, in order a=1,...,r; on v_1 wedge ... wedge v_m contraction is sum_b (-1)^(b-1) v_b(0) times the wedge with v_b deleted. At a simultaneous insertion/contraction at time zero insert first. All insertions occur no later than the first contraction. At the end the scalar is D: in expanding contractions, evaluating a vector originating at -i_a at time j_b gives (P^(i_a+j_b))_(0,0); the signs are exactly successive Laplace expansions along the columns of D in order.

Alternatively expand in increasing basis wedges e_(h_1) wedge ... wedge e_(h_m) at each time. Inserting e_0 has coefficient +1 unless 0 is already present, when it vanishes. Contracting e_0^* has coefficient +1 if the smallest height is 0, otherwise vanishes. Each propagation coefficient is the transition minor just proved. Thus a surviving term can be indexed by integer heights H_a(t) for -i_a<=t<=j_a, with:

* H_a(-i_a)=H_a(j_a)=0 and H_a(t)>=0;
* at any common time, H_a(t)<H_b(t) whenever a<b are active;
* along each active interval H_a(t+1)<=H_a(t)+1.

The active intervals are nested; births and deaths always concern the lowest path. Sorting heights before and after each transition matches the surviving active labels, so the componentwise transition criterion is exactly the third condition. Every such array contributes a positive rational times q^w, with w=sum_a sum_(t=-i_a)^(j_a-1) H_a(t). Here and below a length-zero interval contributes no steps, but its height at its sole time constrains the longer paths. Conversely every nonzero term gives one such array. This proves positivity and permits precise support analysis.

### Minimal array and its coefficient

At each time the active labels form a suffix of {1,...,r}. The pointwise least feasible array is H_a(t)=number of active labels b<a. The rank increases by at most one per step (each birth is distinct), can decrease at deaths, and satisfies the boundary heights. Every other feasible array is pointwise >= this one. For each a<b, path b traverses a step at every time in the inclusive interval [-i_a,j_a], hence the weight of the minimum is L. It is the unique minimum because all nonfixed height coordinates enter the weight with coefficient one.

For the minimal array, the ordinary step with m active paths has transition rows and columns 0,...,m-1. Its factorial determinant is 1/m!. Indeed B(h,k)=binom(h+1,k) k!/(h+1)!; the binomial evaluation determinant for consecutive rows and consecutive degrees 0,...,m-1 is one by the Vandermonde formula. A birth step from m to m+1 active paths has surviving rows 0,...,m-1 and columns 1,...,m, giving determinant 1 by triangularity. A death step from m+1 to m active paths has surviving rows 1,...,m and columns 0,...,m-1, giving determinant 1/(m!(m+1)!) by the same Vandermonde calculation. The central i_1+j_1 steps have r active paths and no insertion or death crossing their interior. Between adjacent births there are i_(a+1)-i_a-1 ordinary steps with m=r-a paths and one birth step; between adjacent deaths j_(a+1)-j_a-1 ordinary steps and one death step. Multiplying gives the claimed initial coefficient. The final contraction contributes one.

### Maximal array and its coefficient

For every path, unit upper rise from zero bounds H_a(t)<=t+i_a before its death. These bounds are simultaneously attained by setting H_a(t)=t+i_a for t<j_a and setting H_a(j_a)=0. Distinct i_a ensure strict ordering when paths are simultaneously rising; at the death of a shorter path its height is zero and all longer paths have positive height. Thus the array is feasible and its weight is U. It is pointwise greatest. The highest coefficient is also directly obtained from the determinant: the highest degree of a_n is binom(n,2), with coefficient 1/n! (all parking letters equal 1, including n=0). Strict rearrangement of the increasing lists I,J shows the identity permutation uniquely maximizes sum_a binom(i_a+j_perm(a),2) since the only permutation-dependent term is sum_a i_a j_perm(a). Hence no cancellation of the claimed leading coefficient.

### No gaps in support

Starting at the minimal array, increment a single nonfixed height by one whenever possible, never exceeding the pointwise maximal array. If the current array differs from the maximum, pick a deficient coordinate. Raising it can be blocked only by a tight upper-rise inequality with its previous-time height, or a tight strict-order inequality with the next higher active path at the same time. In either case the blocking coordinate is also deficient: otherwise the same inequality would fail for the maximal array. Follow such blocking dependencies. They either move to an earlier time or increase the label at the same time; in a finite array this cannot cycle. No fixed birth/death coordinate is deficient. Eventually a deficient coordinate has no blocking inequality and can be raised by one, preserving all constraints and staying below the maximum. Repeating reaches the maximum, increasing the weight by exactly one each time. Positive transition determinants ensure a strictly positive coefficient at every such weight. This establishes the full theorem.

## 3. Independent exact replay and limitations

[Checker](../sims/tree_inversion_support_agent40.py) computes the forward parking-count recurrence using exact Fraction coefficients (rather than the reversed production matrix) and expands determinants by permutations. It tests all lexicographically ordered pairs of r-element index sets in 0..5 for r=1,2,3, and 0..4 for r=4 (366 arbitrary-gap minors in total). All predicted supports and both endpoint coefficients agree. For example D((0,1,2),(0,1,2))=q^5/24+q^6/18+q^7/48. The infinite statement is analytic, not inferred from these tests.

Scoped independent public priority search 2026-12-01: queries "Sokal normalized tree inversion polynomials Hankel total positivity parking functions production matrix conjecture", "tree inversion polynomials Hankel total positivity normalized Sokal parking functions coefficientwise conjecture", and "Hankel total positivity inversion polynomials parking functions factorial Hadamard product coefficientwise" locate the original 2015 conjecture, recent Sokal rooted-forest papers (different statistics) and general TN machinery, but no matching normalized inversion proof or endpoint/support theorem. This is scoped search, not exhaustive novelty certification. The exact original source page was available as indexed PDF text; the page-image request failed (cache miss), so no claim of an independently inspected page screenshot is made. Second persistent mathematical review and further priority review are needed before promotion. The support theorem advances the normalized log-concavity conjecture by removing all internal zeros and identifying endpoints, but not proving inequalities of adjacent coefficients. The unnormalized higher-order problem remains open.
