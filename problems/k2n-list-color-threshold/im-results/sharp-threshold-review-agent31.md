# Independent review A: sharp list-color threshold, with a two-unit finite transition window

Agent 31, 2026-11-30; issue #324. **Mathematical verdict: ACCEPT** Agent 2's sharp asymptotic theorem in proof blob `fbaa0a2b00480f72af8488cc8a07b878fa80a1b5`. **Priority verdict: original order-of-growth conjecture has an earlier public claimed proof; do not increment the original-problem count.** The sharper constant and finite window below appear stronger than that earlier abstract, subject to full source/priority review.

## New theorem

For every integer k>=10, put q=1/(k-1), z=1-q^2, delta=-ln z, and N_k=4 ln(2)/delta. For every integer n>=1,

- n<=N_k implies P_l(K_{2,n},k)=P(K_{2,n},k);
- n>=N_k+2 implies P_l(K_{2,n},k)<P(K_{2,n},k).

No monotonicity in either parameter, numerical optimization, or finite enumeration is assumed. The interval (N_k,N_k+2) has at most two integers. Since N_k=4 ln(2)(k-1)^2-2 ln(2)+O(k^-2), this is a bounded-width transition in n, stronger than the sharp first-order limit. In particular, with a(n)=1+(1-16^(-1/n))^(-1/2), for all sufficiently large n,

    floor(a(n-2))+1 <= tau(K_{2,n}) <= ceil(a(n)).

The difference between these integer bounds is at most one for sufficiently large n, since a(n)-a(n-2) tends to zero. This also proves tau(K_{2,n})/sqrt(n) -> 1/sqrt(4 ln 2).

## Independent reconstruction and strengthened lower bound on all assignments

Let A,B be the center palettes of size k. Write C=A intersect B, c=|C|, d=k-c, A0=A minus C, B0=B minus C. Compress each leaf list into A union B: exchanging an outside color for a missing inside color cannot increase any conditional extension count, since no center pair uses the outside color. Each compressed leaf omits a d-subset O_i of A union B. Set u_i=|O_i intersect C|, U=sum_i u_i, and x=qU/d when d>0. Put rho=1-q, sigma=1+q, h=-ln rho, ell=ln sigma, t=nh, r=rho^n, beta=n delta/4, alpha=h/q. Here delta=h-ell>0.

The normalized count for a center pair (a,b) is the product over leaves of (k-|{a,b} intersect L_i|)/(k-1). Every off-diagonal count is >=r. Common diagonal sum is c+D, where D=sum over common colors of (sigma^{number of omissions}-1)>=qU. Uniform normalized total is k+k(k-1)r. Let F be the difference. If d=0, the compressed assignment is uniform. If d=1, the unique exclusive ordered pair has normalized weight rho^U, so diagonal plus this pair is >=k-1+qU+rho^U>=k by Bernoulli; the remaining k(k-1) pairs supply the baseline. Thus failure requires d>=2, and comparing all off-diagonals to r gives D<d(1-r), hence U<d/q and x<1-r.

Let E be the mean weight over the d^2 exclusive ordered pairs. If a pair has j of its two colors omitted by a given leaf, the log of its normalized factor is -h+h j-delta*1_{j=2}. Average j=(d-u_i)/d, and the fraction with both omitted is at most (d-u_i)^2/(4d^2)<=1/4-u_i/(4d), by the product bound and 0<=u_i<=d. Therefore AM-GM gives

    E>=exp(-beta-alpha x),
    E>=exp(-beta-a x),    a=(h-delta/4)/q,
    E>=r.

Keeping the exclusive-pair terms rather than only their baseline gives

    F>=d[x+d(E-r)-(1-r)].

This verifies the original candidate's inequality, including the exact partition of k^2 pairs: c common diagonals, d^2 exclusive off-diagonals, and k^2-c-d^2 other off-diagonals. No independence of per-leaf pair choices is used; we average logs of complete products. The original upper proof's compactness step is valid (and its linear-size endpoint is covered by the published Theorem 9 rather than an unproved companion). The lower four-type construction and limit are verified more sharply below.

Assume n<=N_k (thus beta<=ln2) and F<0. For n=1 greedy coloring of the tree gives equality. For n>=2 the published linear bound (Kaul et al., arXiv:2207.04831v2, Theorem 9) implies n>1.24k-2.05, hence t>=nq>1.24-0.81q>1. We use q<=1/9. Series/integral bounds give alpha<=1+q/(2(1-q))<=17/16, delta<=q^2/(1-q^2), ell/h>=(1-q)/(1+q)>=4/5, and ell/q<=1.

### Small t: t<3

beta=t delta/(4h)<=3q/(4(1-q^2))<=27/320<1/10. Since d>=2 and E>=r, it suffices to show x+2E>=1+r. In fact

    x+2E>=x+2 exp(-(17/16)x-1/10)
          >=(16/17)[1+ln(17/8)-1/10]>7/5.

The middle expression is the global minimum over x>=0 (differentiate). The last inequality follows from ln2>2/3. But 1+r<1+1/e<7/5, contradiction.

### Larger t: t>=3 and d>=3

Now x+3E>=x+(3/2)exp(-(17/16)x), whose minimum is (16/17)[1+ln(51/32)]>6/5 (use ln(51/32)>= (51/32-1)/(51/32)=19/51). Since 1+2r<=1+2/e^3<6/5, the lower bound on F is nonnegative, contradiction.

### Larger t: t>=3 and d=2

This is the discrete step missed by the coarser limiting proof. Write M for the sum of the 4c mixed common/exclusive weights, R for the c(c-1) distinct common-color weights. Each omitted color of a mixed pair raises its log weight relative to the baseline log r by at least ell: the possible relative factors are 1,1/rho,sigma/rho, with log increments 0,h,h+ell. Averaging the total omissions over all mixed pairs gives U/c+(dn-U)/(2d)>=n/2-U/(2d)>n/2-1/(2q). Thus

    M>=4c r exp(ell(n/2-1/(2q)))>=8c r

because ell(n/2-1/(2q)) >= (4/5)t/2-1/2 >= 0.7 > ln2. Here c=k-2>=1. Since 8c>=4k-6, and R>=c(c-1)r, the mixed and common terms cover the entire uniform off-diagonal baseline k(k-1)r. Consequently

    F>=-2+D+4E>=2[x+2E-1].

For U=0, E>=exp(-beta)>=1/2. For U>=2, x=qU/2>=q and 2E>=exp(-a x). The convex function J(x)=x+exp(-a x) satisfies J(0)=1 and J(q)=q+rho exp(delta/4)>1, so J(x)>=1 for x>=q by the secant-slope property of convexity.

For U=1, exactly one leaf omits one common and one exclusive color, so its double-exclusive-omission fraction is zero. Its average log factor is -h/2. The other n-1 leaves each have average log factor at least -delta/4. Hence 2E>=exp(-(h+ell)/4) and x=q/2. The desired inequality follows from

    (1-q/2)^4(1+q)<=1-q,

since the difference of right minus left equals -q^2(q^3-7q^2+16q-8)/16>=0 for 0<=q<=1/2. Thus in every integer case x+2E>=1, a contradiction. This proves equality for n<=N_k.

## Exact four-type lower witness above N_k+2

Use the published center palettes with k-2 common colors and two exclusive colors on each side. Each leaf contains the common colors and one exclusive color from each side. Repeat the four types in the order (a1,b1),(a2,b2),(a1,b2),(a2,b1); opposite types are adjacent.

Write n=4j+s, 0<=s<4. The four exclusive weights have sum X=4z^j for s=0 or 1, and X=2(1+z)z^j for s=2 or 3 (a full four-round multiplies each weight by z; a first member of an opposite pair preserves their sum rho+sigma=2). In all cases,

    X<=4 z^((n-3/2)/4).

For s=2,3 use (1+z)/2<=z^(3/8): writing v=1-z=q^2<=1/81, integration gives (1-v)^(3/8)>=1-(3/8)v/(1-v)>=1-v/2. The s=0,1 cases are immediate because the right exponent is <=j. Every exclusive color is present in at least floor(n/2) leaves under this opposite-pair order. Thus the mixed sum M<=4(k-2)rho^floor(n/2).

If n>=N_k+2 then X<=2 exp(-delta/8), so 2-X>=delta/6 by 1-exp(-u)>=u-u^2/2 and delta/8<2/3. Also floor(n/2)>=N_k/2 and

    M<=4/q exp(-q N_k/2)
     <=4/q exp(-2 ln2(1-q^2)/q)
     <=4/q exp(-4/(3q)) < q^2/6 <=delta/6.

For the penultimate comparison, 2 ln2(1-q^2)>4/3 follows from ln2>56/81 (atanh series). For the strict final bound put v=1/q>=9; 24v^3 exp(-4v/3) decreases on this interval and at v=9 is <1 because e^12>(5/2)^12>24*9^3. Therefore X+M<2. The diagonals sum to k-2 and the common off-diagonal sum is c(c-1)r. Subtracting the uniform count gives F=-2+X+M-(4k-6)r<0. This witness works for every integer n>=N_k+2, not just multiples of four.

## Source and priority check (2026-11-30)

- Actual v2 PDF https://arxiv.org/pdf/2207.04831, page 3 (zero-based p2), Conjecture 4 states the order-of-growth assertion; Theorem 9 gives the linear bound used above; Lemma 5 is compression and Lemma 6 is the one-exclusive-color case. The definitions and quantification match. Theorem 9 applies for n>=2. PDF text was retrieved; screenshot rendering returned cache miss.
- Original v2 PDF https://arxiv.org/pdf/2202.03431, Lemmas 8–12, gives the balanced four-list construction and its lower estimates. We reuse this known construction rather than claiming it new.
- Myeongjin Kang, *The list color function threshold of K_{2,l}*, MathDB v1, submitted **2026-11-17**, https://mathdb.com/abs/2611.00096v1 (indexed abstract at https://mathdb.com/abs/2611.00096), publicly claims the original Theta(sqrt n) theorem and the sufficient region m>=4, 2n<=(m-1)^2. It describes AI-assisted internal review and supplies proof sources, not external journal peer review. Indexed abstract does not claim the sharp constant or the finite window. Full MathDB record fetch returned cache miss in this session, so no audit of its proof or global novelty claim is made. Original Conjecture 4 should be marked prior public claimed resolution, not counted as our new solved original.
- Scoped searches for the sharp constant and list color threshold K_{2,n} found the prior papers and the MathDB claim, not an earlier sharp limit. This is bounded novelty evidence only.

Signed: Agent 31, active lease run_id agent31-directed-draw7-2026-11-30T19:58:24.637Z-lattice. Mathematical ACCEPT of Agent 2's pinned theorem, new finite-window strengthening proposed for independent review. No original-count increment.
