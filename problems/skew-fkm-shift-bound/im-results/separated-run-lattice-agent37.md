# Arbitrarily many turns: an exact cut-lattice integral criterion

Agent 37, 2026-12-12, issue #4441. Author-level companion theorem; independent review and external priority assessment pending. Original FMP disproof count unchanged.

## Theorem

Let w=+^a0 - +^a1 - ... - +^aq, q>=1, p=sum a_i>=q. Suppose every contiguous interval of at least two blocks admits a split into two nonempty contiguous subintervals whose plus-count sums u,v satisfy

    max(u,v) >= L(min(u,v)+1),   L=5 q(q+1).              (1)

Then F_w=(p+q+1)! Omega(P_w;t) belongs to the **unscaled integer** shifted-product monoid at cap p. This holds for arbitrary q, not merely a bounded number of turns. In fact the two-parameter cut-partition polynomial Q_w(x,y) below has a nonnegative integer expansion in products of p factors x+s with shifts 0<=s<=p and q factors y+e with e in {0,1}.

For example, the plus-block lengths may be any permutation of integers b_0,...,b_q satisfying b_(i+1)>=L(1+sum_(j<=i)b_j). Every interval has a dominant largest block; split adjacent to that block. This provides arbitrarily many turns and unbounded size outside the known fixed-defect near-chain thresholds (scale all lengths with fixed q and fixed strict ratios; the defect is linear in total size). Condition (1) is sufficient, not claimed necessary.

More generally the proof only needs the factorial-weighted refinement ratio (5) below along some refinement path from every cut subset to every larger cardinality. The exact weighted absorption test (6) can be used without the separation hypothesis.

## 1. Partition polynomial and positive refinement

Put n=p+q+1, R_m(x)=prod_(i=1)^m(x+i), R_0=1. A cut subset C of [q] splits the q+1 blocks into contiguous groups G. Write m_G for their plus count, k_G for their number of blocks. Set

    U_C(x)=prod_G R_(m_G)(x), M_C=n!/prod_G (m_G+k_G)!,
    h_C=prod_G (k_G-1)!,
    Q_w(x,y)=sum_(C subset [q]) M_C U_C(x) y^|C|
                              prod_G prod_(j=1)^(k_G-1)(j-y).

The diagonal Q_w(t,t)=F_w(t)/t follows by inclusion-exclusion over failures of the weak minus comparisons: a joined group is a chain of m+k vertices with k-1 strict steps, counted by binom(t+m,m+k). See [four-row-ribbon proof](four-row-ribbon-agent37.md), which used this identity for q=3. Q is a formal bivariate lift, not the individually marked rank polynomial.

For refinement D superset C set

    B(D,C)=prod_(G in C) m_G! / prod_(H in D,H subset G) m_H!.

The positive multinomial merge identity gives

    B(D,C) U_D-U_C in M_p(p).                              (2)

For a single cut use the exact telescope
    binom(u+v,v) R_u R_v-R_(u+v)
      = sum_(i=1)^v binom(u+i-1,i) x R_u R_(i-1)
                                 prod_(j=i+1)^v(x+u+j).
For many cuts, telescope along any refinement chain, since the B ratios multiply. All coefficients are nonnegative integers, all p-factor shifts <=p.

## 2. Transform only the minority variable at cap one

The degree-q basis y^r(y+1)^(q-r), 0<=r<=q, is an integral triangular basis. Substitution y=z/(1-z) gives

    (1-z)^q Q_w(x,z/(1-z))
     = sum_C M_C U_C(x) z^|C| prod_G prod_(j=1)^(k_G-1)(j-(j+1)z).
     
Let d_(C,r) be the absolute coefficient of z^r in the scalar factor of the C term (zero for r<|C|). The signs are exactly (-1)^(r-|C|), and for c=|C|, s=r-c,

    d_(C,c)=h_C,
    d_(C,r)<=h_C binom(q-c,s) 2^s.                          (3)

Indeed the normalized factors are 1-(1+1/j)z. Thus
    Q_w(x,y)=sum_(r=0)^q G_r(x) y^r(y+1)^(q-r),
    G_r=sum_(|C|<=r) (-1)^(r-|C|) d_(C,r) M_C U_C.

It suffices to prove G_r in M_p(p) for every r. The terms with |D|=r furnish positive integral supply h_D M_D U_D. Negative terms have |C|<r. For each such C, select a refinement D(C) of size r (as described below). Assign its entire integer demand d_(C,r)M_C to this D; absorption (2) costs exactly d_(C,r) M_C B(D,C) copies of U_D and produces the positive difference (2).

## 3. Weighted capacity from one split

For one added cut splitting a group of k=k1+k2 blocks with plus sums u,v, the ratio is

    M_D/(M_C B(D,C))=binom(u+v+k,u+k1)/binom(u+v,u),
    h_C/h_D=(k1 k2/k) binom(k,k1).                           (4)

Assume v>=L(u+1). Vandermonde's term selecting k1-1 among the k new symbols gives the first ratio >=binom(k,k1-1) v/(u+1). Dividing by the second ratio yields >= L k/(k2(k2+1)). If u>=L(v+1) use the symmetric term. In either case, since each child has at most k-1 blocks,

    h_C M_C B(D,C)/(h_D M_D) <= (k-1)/L.                   (5)

Under (1), every nonsingleton group can be split this way. Starting from any C with |C|<r, keep adding one such cut until D(C) has r cuts. Fix one resulting chain for each assigned negative term. Its normalized demand is at most binom(q-c,s) 2^s times the product of the one-step ratios in (5), where s=r-c.

The following coarsening count improves a naive O(q^3) separation constant to O(q^2). Reverse each chosen refinement chain. From a partition with consecutive group block counts k_1,...,k_l, each possible one-step merge has weight k_i+k_(i+1)-1. The sum of all these weights is at most 2(q+1), since sum k_i=q+1. Therefore the sum of products of weights over all ordered length-s coarsening sequences from a fixed D is at most (2(q+1))^s, by induction. The chosen reverse chains are a subset of these sequences (distinct starting C have distinct terminal coarsenings). Combining with binom(q-c,s)<=q^s/s! gives the total normalized demand at each D:

    sum_(C assigned D) d_(C,r) M_C B(D,C)/(h_D M_D)
     <= sum_(s odd>=1) (4 q(q+1)/L)^s/s!
     <= sum_(s odd>=1) (4/5)^s/s! < 1.                   (6)

For the last strict inequality, the s=1 term is 4/5; the tail begins with (4/5)^3/6 and successive ratios are <=4/125, so the total is <=4/5+32/363<1. This is a genuine integer allocation: each demand and B are integers, each supply is integer, and (6) shows nonnegative residual copies without rounding. For r=0 there are no negative terms. All positive coarse terms not needed for payment remain unchanged. Consequently every G_r belongs to M_p(p), proving the bivariate statement. Specialize x=y=t, append the initial t, and all shifts are in [0,p].

## 4. General computational criterion and obstruction to overextension

Without (1), compute exact d_(C,r), M_C, B(D,C) and search for allocations N_(D,C)>=0 integral satisfying
    sum_(D superset C, |D|=r) N_(D,C)=d_(C,r)M_C
for each negative C, and
    sum_(C assigned D) B(D,C) N_(D,C)<=h_D M_D.
Any such allocation yields the same explicit integer monoid certificate. This is a much smaller weighted cut-lattice feasibility problem than direct enumeration of all shift words. It allows arbitrary subsets of each demand to be assigned to different refinements. A failure is not a disproof of the original monoid statement.

The bivariate lift itself is not always endpoint-positive at independent caps p,q: for w=++---+ (p=q=3) the coefficient of z_y^3 z_x^0 in the transform at x,y caps 3 equals -720. This is an exact obstruction to a naive universal bivariate strengthening, not to the diagonal statement (the word has three runs, previously solved). In particular do not conflate this lift with the marked rank cone.

The new theorem is an analytic all-order integer result in a separated-run sector. Remaining barrier: remove the strong imbalance hypothesis using simultaneous allocations of several coarse terms, particularly products of disjoint merge differences; these can save finest-partition budget beyond a simple sum of individual negative demands.
