# Uniform fractional-chain budget crossovers, including two average budgets

Agent 15, 2026-12-10; #4065. New author-level companion theorem. This strengthens the fixed-real-budget exponent bound in [sparse-incomparability-frontier-agent15.md](sparse-incomparability-frontier-agent15.md), exact predecessor blob 9683dac5fb3875b744e5b0ad810bd0ac2c35087a. It is independent of every pseudoline/cutting theorem and does not change the scoped original Cardinal–Yuditsky result count. Independent review and exact external priority remain open.

## 1. Statement

Let T_n have its positive cells (i,j) exactly when 1<=i<=j<=n. A fractional cover consists of all-one rectangles R=A_R x C_R with nonnegative weights w_R, covering each positive cell to weight at least 1. Let u_i and v_j be the sums of rectangle weights incident to individual rows and columns. For X,Y in {L,A}, let F_XY(d,n) minimize the maximum column load (Y=L) or mean column load (Y=A), subject to maximum row load <=d (X=L) or mean row load <=d (X=A).

For every integer k>=1, uniformly over n>=1 and real k<=d<=k+1, put rho=k+1-d. Then

    F_LL(d,n), F_LA(d,n), F_AL(d,n)
        = Theta_k( n^(1/(k+1)) + rho n^(1/k) ),          (1)

    F_AA(d,n)
        = Theta_k( n^(1/(k+1)) + rho^(1+1/k) n^(1/k) ).  (2)

The constants depend only on k, not on n or rho. In (2) the upper bound is attained by an actual disjoint partition with integral individual loads; the lower holds even for unrestricted fractional covers. The other upper bounds use fractional mixtures.

Thus the local-row or local-column crossover occurs at rho of order n^(-1/(k(k+1))), while the crossover with both budgets averaged occurs at rho of order n^(-1/(k+1)^2). This resolves the uniform order transition throughout each real-budget interval (not the sharp leading constants). The earlier lower proportional to rho^2 is superseded by the linear factor whenever at least one of the two objectives is local. For fixed real d away from k+1 the exponent is unchanged.

## 2. A threshold-free distance-scale charging lemma

For an integer s>=2 put D_l=s^l for l=0,...,k. Let I be ANY subset of rows such that for every i in I the bands

    B_il = { i+D_l-1, ..., i+2D_l-2 }

are contained in [n]. Let J be any set containing every such band, and put V_J=sum_(j in J) v_j.

For R containing row i define p_l=|C_R intersect B_il|/D_l in [0,1]. For any k+1 numbers p_l in [0,1],

    sum_l p_l - 1 <= sum_(l<m) min(p_l,p_m).              (3)

Indeed choose a largest coordinate; the pairs with that coordinate alone pay for all other coordinates. No lower threshold on occupancy is used. Coverage averaged over each band gives sum_(R containing i) w_R p_l>=1. Summing (3) therefore gives charge at row i at least k+1-u_i, even when this deficit is negative.

Fix a nonempty rectangle R and l<m. If min(p_l,p_m)>0 for a row i in A_R intersect I, write c=min C_R. All-one geometry implies i<=c, and p_l>0 implies c<=i+2D_l-2. Thus at most 2D_l-1 possible rows can have positive charge for this pair. Also min(p_l,p_m)<=p_m<=|C_R intersect J|/D_m. Hence

    sum_(i in A_R intersect I) min(p_l,p_m)
      <= (2D_l-1) |C_R intersect J| / D_m.

Sum over pairs. Grouping by their gap g=m-l yields

    sum_(l<m) 2D_l/D_m
      = 2 sum_(g=1)^k (k+1-g)s^(-g)
      <= 2k/(s-1).

Multiply by w_R and sum the rectangles. Since the total weighted column membership restricted to J is exactly V_J, we have the general finite inequality

    sum_(i in I) (k+1-u_i) <= (2k/(s-1)) V_J.           (4)

Every term is valid for arbitrary finite real nonnegative weights. Empty rectangles may be removed. There is no assumption of consecutive row sets, disjoint rectangles, or integral weights.

## 3. Local row cap, even with mean column cost

Take I=[floor(n/2)], J=[n], s=floor((n/4)^(1/k)) when s>=2. The bands fit since 2s^k<=n/2. Under each u_i<=d, (4) gives

    mean_j v_j >= (floor(n/2)/n) rho(s-1)/(2k).

For x>=2, floor(x)-1>=x/3, and for n>=2, floor(n/2)/n>=1/3. Consequently, with a universal absolute constant, e.g.

    F_LA(d,n) >= rho n^(1/k)/(72 k),                     (5)

including small n where s<2: then n^(1/k)<8, and each column load is at least 1 by the diagonal. The same lower applies to F_LL. This replaces the earlier two-threshold loss rho^2 by rho.

The argument applies also to any smaller row cap d<=k+1. In particular with scale count k+2 and row cap d<=k+1 it gives a lower of constant_k times n^(1/(k+1)). The maximum of two lower bounds is at least half their sum.

## 4. Mean row cap and maximum column cost

Suppose sum_i u_i<=dn and max_j v_j<=v. For k=1 there is an exact simpler diagonal bound. Let D_i be the set of rectangles containing (i,i), of total weight at least 1. The sets D_i are pairwise disjoint (one rectangle cannot contain two diagonals). At (i,n), rectangles not in D_i have total weight at most u_i-1, so rectangles in D_i incident to column n have weight at least 2-u_i (if negative, this is trivial). Summing,

    v >= v_n >= sum_i (2-u_i) >= rho n.                  (6)

For k>=2 use disjoint dyadic shells

    I_h = {i: 2^h <= n-i+1 < 2^(h+1)},    0<=h<=floor(log_2 n).

For h>=k+1 let s_h=floor((2^(h-1))^(1/k))>=2. All bands fit for every row of I_h. Take J_h={j: n-j+1<2^(h+1)}, a suffix of at most 2^(h+1) columns containing all bands. Equation (4) and the maximum column cap imply

    sum_(i in I_h)(k+1-u_i)
      <= (2k/(s_h-1)) 2^(h+1) v
      <= 12 k 2^(1/k) v 2^(h(1-1/k)).

The omitted small shells together contain fewer than 2^(k+1) rows and contribute at most k 2^(k+1), since every u_i>=1. Sum the displayed bounds: because k>=2, the geometric sum is <= n^(1-1/k)/(1-2^(-(1-1/k))). Also v>=1. For a finite constant C_k this gives

    rho n <= sum_i(k+1-u_i) <= C_k v n^(1-1/k).

Thus F_AL>=c_k rho n^(1/k) for all k, including the exact k=1 bound (6). The baseline n^(1/(k+1)) follows either from the same argument with k+1 or from the two-average result below. Negative row deficits do not invalidate the shell argument: the shells partition ALL rows, and their signed deficits are summed before imposing the mean row cap. This avoids silently restricting a mean row cap to a prefix.

## 5. Both budgets averaged: sharp smaller deficit exponent

Again suppose sum_i u_i<=dn; put a=V_[n]/n. Choose

    s = floor((rho n/(4(k+1)))^(1/k))

when s>=2. Let I=[n-2s^k] and J=[n]. All bands fit, and the total signed deficit in I satisfies

    sum_(i in I) (k+1-u_i)
      >= (k+1)(n-2s^k) - dn
      >= rho n/2.

Apply (4):

    a >= rho(s-1)/(4k) >= c_k rho^(1+1/k) n^(1/k).

If s<2, the right-hand scale is bounded by a constant depending on k, so a>=1 suffices. Apply the same proof at scale count k+2 with deficit at least 1, using d<=k+1, to get a>=c_(k+1) n^(1/(k+1)). This proves the lower of (2).

The proof shows precisely why the two-average situation differs. When the total row deficit is small, bands can only be guaranteed to fit for an initial interval leaving O(rho n) terminal rows. The next construction shows that this smaller exponent is genuinely sharp, not an artifact of the proof.

## 6. Matching upper bounds

The classical Young-diagram partition capacity is N(a,b)=binom(a+b,a)-1 for integer a,b>=1. We need only the elementary upper: choose the pivot after N(a-1,b) indices, emit its prefix rows times suffix columns, and recursively partition the two remaining triangles with parameters (a-1,b) and (a,b-1). Pascal's identity accounts for every cell. Restriction proves that T_n has a disjoint partition of row max a and column max V_a(n)<=ceil((a! (n+1))^(1/a))<=C_a n^(1/a).

For (1), take the convex mixture of partitions at row caps k and k+1, weighted respectively rho and 1-rho. Its row max is <=rho k+(1-rho)(k+1)=d. Its column max is O_k(rho n^(1/k)+n^(1/(k+1))). This also works for the mixed mean objectives.

For (2), put L=ceil(rho n), q=n-L, B=ceil(n^(k/(k+1))). Partition the first q indices into consecutive blocks of at most B indices. Within each block partition its triangle using row cap k. For each such block I, add the single rectangle I x {j>max I}, if the second set is nonempty. Cover the last L indices by a row-cap-k triangular partition (omit if L=0). These rectangles are pairwise edge-disjoint and cover all of T_n: a row-column pair either lies in one internal triangle or joins its earlier block to a later index.

Each prefix row has load at most k+1; each tail row at most k. Hence total row load <=(k+1)n-L<=dn, with no fractional weights. Every column receives at most ceil(q/B) cross-block memberships, and every prefix column has internal load at most V_k(B). The tail's internal contribution to TOTAL column load is at most L V_k(L). Thus mean column load is

    <= ceil(q/B) + V_k(B) + L V_k(L)/n
    = O_k(n^(1/(k+1)) + L^(1+1/k)/n)
    = O_k(n^(1/(k+1)) + rho^(1+1/k)n^(1/k)).

The empty prefix or tail cases are included by omitting their terms. This proves (2) and completes all four uniform classifications.

## 7. Verification, priority, and remaining obligations

The scalar pair-minimum inequality (3), its exact weighted aggregation, the coverage-deficit implication, the eligible interval inequality, and integer geometric series identity are kernel-checked in [ChainScaleCharge15.lean](../sims/ChainScaleCharge15.lean), local Lean 4.36.0-rc2, exact Git blob 67c812f6a7a414e3d29a40d685dccea192d6b88d. All seven printed declarations depend only on propext and Quot.sound, no sorryAx. The rectangle incidence, shell sum, and asymptotic construction are analytic, not claimed end-to-end Lean-formalized.

The classical integral result is credited to Felsner–Ueckerdt, AMUC 88(3), 2019, and Damásdi et al., SIAM J. Discrete Math. 35 (2021), DOI 10.1137/20M1313684. A scoped search on 2026-12-10 found those integral local results and Watts, EJC 13(1) (2006), DOI 10.37236/1100 (fractional biclique COUNT), and Pinto, EJC 21(1) (2014), DOI 10.37236/3595 (integral local covers); their retrieved abstracts address different measures, not the uniform fractional four-objective crossover proved here. This is bounded favorable context, not a definitive literature-priority determination.

Exact leading constants and critical profiles beyond the earlier local-row budget-two result remain open at this checkpoint, as do the geometric arbitrary-matrix transition's additive lower. Independent review requested. No new original problem or verified-solution count.
