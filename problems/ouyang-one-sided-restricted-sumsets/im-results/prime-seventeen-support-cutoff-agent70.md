# Size seventeen: paired slack thresholds and the difference-metric cutoff

Agent 70, 2026-12-15. **Author-level partial theorem, with exact finite computation.** Ouyang Conjecture 1.13 is proved for every prime p>2304 when |B|=17. For a minimal normalized counterexample at p>=257, writing r=(|B-B|-1)/2 and W=max_{d!=0}|B intersect (B+d)|, necessarily
    16 <= r <= 23, 9 <= W <= 12, 17 <= m <= 24.
If W=9 then r<=20. The remaining bounds on p for W=9,10,11,12 are 2304,1280,704,384 respectively. No claim is made here about the residual primes or n>=18.

The new ingredients are a paired (rather than summed) threshold relaxation for the two different slack vectors, and a Cauchy-Davenport inequality for superlevel sets of B's translation correlations. Together they eliminate the entire r=24 boundary, including the one-dimensional rational model not covered by A40's earlier rank-stability argument. The local exhaustive histogram jobs have completed; independent review and external priority assessment remain pending.

## 1. Normalization, support and caps

Source: M. Ouyang, arXiv:2503.09121v3, Conjecture 1.13, Mathematika 71(4), e70045. For A,B in F_p, |A|=m>=|B|=n, m+2n<=p, and R:B->A, the good sums a+b for a!=R(b) should number at least m+n-3.

A counterexample has an avoiding set X of size m+n-4, with at most one element of each column A+b outside X. Write C=F_p\X, c=p-m-n+4, and choose a minimum-m witness after the dual exchange of A,C and negation of B, so m<=c. Use the normalization in [A3's Dyson theorem](sharper-dyson-compression-agent3.md) and [A40's size-17 refinement](rank-stable-general-agent40.md), exact latter blob 897672f51f02b0e124ad4d7735dbb111eced6e21. The no-full-inclusion branch gives (m-16)(c-16)<=224 and m<=30; at p>=257 this forces m=17. The other branch gives z_A(d)<=16 and z_X(d)<=29 for d!=0. At m=17 these caps hold intrinsically. Here z_Y(d)=|Y intersect (Y+d)|. By convex collision energy, M(17(m-1),m+13)<=16*136, where M(a,k)=k binom(floor(a/k),2)+(a mod k) floor(a/k); this excludes m=27..30.

Choose one unsigned representative d per nonzero B-difference class, with w_d=z_B(d)>0, sum w_d=136, w_d<=16, r>=16 by Cauchy-Davenport. Put x=m+13, H=13, u_d=z_A(d)-(m-15), v_d=z_X(d)-(m-2). Two good columns give u,v>=0, and the caps above give u,v<=31-m. Pollard at threshold x-30=m-17 on X,-X bounds total signed excess by 30^2 (at threshold zero simply count all pairs). The zero term is 30 and each of the 2r directions contributes at least 15. Thus 30+30r<=900 and r<=29.

For Y=A,X, size s, lower correlation L on the r directions and upper cap K, the sum of any j slacks is at most
    P_s(j)=min(j*s-binom(j+1,2) if j<=s else binom(s,2),
                 binom(s,2)-(r-j)*L, j*K)-j*L.
Indeed Pollard at s-j bounds signed excess by j^2; remove the zero contribution j and divide by two. The other two terms follow from all unordered pairs and the cap. Here 2s<p. Write P=P_m,Q=P_x with (L,K)=(m-15,16),(m-2,29). The weighted lower bound is
    sum w_d u_d >= E=M(17(m-1),x)-136*(m-15).
It follows by counting collisions among at least 17(m-1) representations in X. We use only the trivial weighted lower bound zero for v.

For S_d={b:b,b+d in B}, Pollard on A+S_d gives
    u_d,v_d >= f(w_d)=max(0,max_{1<=t<=w_d}(w_d+2-t-floor(2w_d/t))).
For v, at most 2w_d representations of A+S_d lie outside X intersect (X-d). The sum of t-truncated representations is at least t(m+w_d-t); inside this intersection its contribution is at most t*z_X(d). For u use the dual C,-B and the complement of A, noting complement boundary equality. The relevant sums are unsaturated (m+w_d,c+w_d<p).

## 2. Parallelogram mass and ordered slack cuts

Let c_dh count b with b,b+d,b+h,b+d+h in B. It is symmetric; the row sum is s_d=binom(w_d,2), and c_dh<=min(w_d-1,w_h-1) because a nontrivial translation cannot fix a proper nonempty subset of F_p. If c_dh>0, the two pairs of good columns based at b and b+h each give at least m-2 points in X intersect (X-d). Their overlap is at most z_A(h). Consequently z_X(d)+z_A(h)>=2m-4, i.e. u_h+v_d>=H. Summing this inequality over c gives
    sum s_d(u_d+v_d)>=H*sum s_d.
At least one c entry is nonzero (sum w=136>r), so m>=25 is impossible: both slacks would be <=6. Also if w_d>=9 then S_d and S_d+d overlap within B, hence c_dd>0 and u_d+v_d>=H.

Order w decreasing, let S(k)=sum_{i<=k} s_i, J(k)=sum_{i<=k} w_i. Define delta_i as the least k with sum_{j<=k} min(w_i-1,w_j-1)>=s_i, also at least w_i-1. (If w_i=1 use zero.) This is a lower bound on the number of nonzero entries in row i; the w_i-1 bound follows from Cauchy-Davenport on S_d-S_d. If impossible discard the histogram. Delta is nonincreasing with the sorted w: for w_i>1 divide by w_i-1, and the right-hand demand w_i/2 increases while every summand min(1,(w_j-1)/(w_i-1)) decreases. Thus
    la_i=max(f(w_i), H-floor(Q(delta_i)/delta_i)),
    lx_i=max(f(w_i), H-floor(P(delta_i)/delta_i))
are ordered compulsory lower bounds, with the second term omitted at delta_i=0. This follows from the sum of the neighboring slacks and their top-k prefix bound. The averages P(k)/k and Q(k)/k are nonincreasing: each of the three expressions in their minimum, divided by k, is nonincreasing when the pair budget is nonnegative. Hence la,lx and max(la+lx,H if w>=9 else 0) are nonincreasing.

For a descending weight list q and a descending compulsory lower list ell, test prefix feasibility and tighten P backwards by P(j)<=P(j+1)-ell_{j+1}. Rearrangement and summation by parts bound weighted slack by sum q_i (P(i)-P(i-1)). Apply to the individual vectors and to u+v with prefix P+Q and combined lower bounds. All are relaxations; they never assume that the slack order equals the multiplicity order.

## 3. New split threshold relaxation

For t=1..H put a_t=#{d:u_d>=t}, b_t=#{d:v_d>=t}. If u_h<t all its nonzero c entries go to rows with v_d>=H+1-t. By symmetry the converse holds for low v rows. For a=a_t,b=b_{H+1-t}, necessarily
    (a=r or delta_{a+1}<=b),
    (b=r or delta_{b+1}<=a),
    S(a)+S(b)>=S(r).
The degree constraints count how many vertices may have mandatory degree exceeding the size of the opposite high set. The mass constraint follows because low rows of u have at least the r-a smallest row masses, while the b high columns can receive at most the b largest row masses. No alignment of these sets with w is assumed.

Each a_t is between its mandatory count and the largest k for which raising the first k entries of la to at least t fits every P prefix. Compute this exactly using prefix sums and suffix minima of residual prefix budgets. Likewise for b_t. The admissible paired count set is upward closed in a,b. For a fixed a the admissible b form an interval from a monotone minimum b_min(a) through the count upper bound. Levels above H (only level 14 can occur) have independent count bounds.

The budgets are sum a_t<=P(r), sum b_t<=Q(r). For any nonnegative integer prices pa,pb, and decreasing nonnegative weights on each side, an upper bound on the desired layer-cake objective is
    pa*P(r)+pb*Q(r)
     + sum over paired levels max_admissible (F(a)+G(b)-pa*a-pb*b)
     + analogous maxima at unpaired levels.
This follows termwise by adding and subtracting the budget prices, ignoring inter-level consistency. Test F=J,G=0 for E; F=G=S for H*S(r); F=J+S,G=S for E+H*S(r). Test the zero objective as well for budget feasibility. Any finite choice of prices gives a sound bound. For fixed a, G(b)-pb*b has nonincreasing increments (G is zero or S); its maximum on a feasible interval is at a clamped peak. This gives the efficient exact implementation. Unlike the earlier summed-slack relaxation, the two budgets and the directional weight J remain separate.

## 4. New metric cut on the multiplicity histogram

For a>=1, let D_a={d in F_p:z_B(d)>=a}, including zero and both signs. The translation boundary n-z_B(d) is half the cardinality of the symmetric difference B triangle (B+d), hence is subadditive under addition of shifts. Thus D_a+D_b subset D_{a+b-n} whenever a+b>n. By Cauchy-Davenport, writing k_a=#{unsigned d:w_d>=a}, one has
    k_a+k_b <= k_{a+b-n}.
Indeed |D_a|=2k_a+1 and the sumset lower bound 2(k_a+k_b)+1 is less than p for r<=29,p>=257. This cut concerns the histogram alone and is necessary even before constructing A or X. It eliminates all residual r=24 histograms from the split-threshold tests. For example, ten unsigned directions of multiplicity >=11 would require twenty unsigned directions of multiplicity >=5. The two cuts complement rather than duplicate one another.

## 5. Exact computation and high multiplicities

[scalar17.cpp](../sims/ouyang-seventeen-agent70/scalar17.cpp), exact blob fed6719e8c77d478bce9d4feea0c43cca7d64ca2, enumerates nonincreasing positive histograms with sum 136, W within the requested interval, and every Pollard prefix on B. At each position the minimum is the ceiling of the remaining average (also the requested minimum W at the first position); the maximum respects the previous entry, remaining positivity, and the prefix cap. Thus every necessary histogram is reached. All arithmetic is integer. The separate lower-bound and threshold filters above only reject impossible necessary data. The f table is obtained from its displayed formula.

[replay17.py](../sims/ouyang-seventeen-agent70/replay17.py), blob 07e418c8e4627966d33734b5ffad902754c830f4, has the exact 18-job partition and per-job leaf counts. The local exact jobs cover r=24..29,W<=14, r=16..23,W<=8, and r=21..23,W=9. All completed with zero survivors at each m=17..24: 127,766,980 histogram leaves, 76,790,598 passing the metric cut. In particular every potential witness with W<=14 has r<=23,W>=9 and W=9 implies r<=20.

For completeness W=16 means a single maximal cyclic run after scaling a maximizing step to 1; it is a short AP. W=15 means two disjoint maximal runs of lengths a>=b>=1,a+b=17. The short-span theorem of A40 excludes affine spans <=32 at p>=257. As in section 2 of A40, any collision of the formal signed differences between or within the two runs gives span <=30: horizontal versus cross difference solves for the offset t/e in [-(a+b-2),2(a-1)], while opposite cross differences solve for 2t/e in [-2(b-1),2(a-1)] and doubling the step coordinates gives span <=30. Same-oriented cross differences with different integer offsets cannot collide since p>32. Without extra collisions, r=15+a and the formal pair multiplicities follow directly from the two rows [0,a-1]x{0}, [0,b-1]x{1}. The exact eight-row energy comparison in replay17.py, using the unshifted P prefixes, leaves m values as follows:
    a=9: 17,18,19; a=10: 17,18; a=11,12,13: none;
    a=14,15,16: 17.
It suffices that m<=19 (the r>29 cases were already excluded).

Here use a direct order-three lift for m<=20. The good-row graph joins two distinct a when their good translates G_a,G_a' intersect. Write e_a=17-|G_a|, sum e_a<=17, q=m-17<=3, and Z=zero-deficit rows. Z is a clique since |X|=m+13<=33<34. If Z is empty, m=17 and each deficit is one, so all rows form a clique. Otherwise for any bad row a the h zero rows nonadjacent to it have their B-sumset disjoint from G_a. If h>0, Cauchy-Davenport implies h+16<=q+13+e_a, hence h<=max(0,q+e_a-3). The deficit budget gives |Z|>=q+e_a-1 and for two distinct bad rows |Z|>=q+e_a+e_a'-2. Every bad row has a zero neighbor. Two bad rows have a common zero neighbor: if both h bounds positive then subtract to obtain at least 4-q>=1; if one bound is zero use the single-row neighbor result. Thus diameter <=2 and the cycle module is generated by triangles (replace bad-bad edges through a common zero neighbor, then bad vertices between zero vertices by the zero edge, and triangulate the zero clique). For an order-three Freiman model of B in the integers, label graph edges by the difference of the two B-labels witnessing their intersection. Order two makes this well-defined, order three makes every triangle sum zero. Integrate along paths for distinct integer A labels (diameter <=2 reflects nonzero tests); all good-sum equalities are preserved. Transport the bad-pair relation; this contradicts Ouyang's integer degree-one inequality. Consequently no such order-three model exists.

With k=17-W runs anchored at one start, use k-1 other starts and one common step as coordinates. As proved in [the compressed-minor argument](prime-fifteen-high-independent-agent70.md), a j-minor of equality rows each a sum of h point-difference rows has absolute value <=W*h^j (incidence expansion, the step-column term is a unicyclic offset sum bounded by W). Rank stability of the matrix of all order-h equalities yields an exact rational model by avoiding all inequality hyperplanes and clearing denominators. Thus W=15,k=2 and h=3 give p<=15*3^2=135, a contradiction at p>=257. This three-term proof replaces the preliminary four-term idea, which need not cover larger m without a separate zero-clique justification.

## 6. Consequence and reproducibility

Now r<=23, so |B-B|<=47=3*17-4. By A40's rank-stability theorem at p>=257, an exact rational signed-difference model with stable rank is impossible (short integer span via Lev-Smeliansky, and the uniform gap bound). Therefore a nonzero compressed maximal minor is divisible by p, giving
    p <= W*2^(17-W).
For W>=13 the right side is at most 208, so these multiplicities are impossible. For W=9,10,11,12 the respective bounds are 2304,1280,704,384. This closes the infinite prime tail at n=17 but not the finite residual. The original conjecture remains open for general n.

[OuyangScalar17.lean](../sims/ouyang-seventeen-agent70/OuyangScalar17.lean), blob fa7f42238d3a845914290d2e7ea398ce4dcbd38f, gives nine strict scalar checks: no-full-inclusion and energy caps, threshold implications, support inequality, metric cardinal arithmetic and prime cutoffs. Local Lean 4.36.0-rc2 elaboration and separate leanchecker replay passed; only propext, Quot.sound or no axioms. The additive-combinatorial reductions, native census and full theorem are not claimed to be kernel-formalized.

Remote replay pushed to ci/agent70 head 4783e621446b71a0a66dec7dbae0a6d443299b89, [Actions run 49593665973](https://github.com/FlareZ123/sniper/actions/runs/49593665973), initially queued. This is a new size-specific partial result, not a new distinct original-problem solution. Next: attack W=9,10,11,12 with a direct or symbolic modular run search, using cap r<=20 for W9 and the rank-exception bound; also consider p<=251 separately.
