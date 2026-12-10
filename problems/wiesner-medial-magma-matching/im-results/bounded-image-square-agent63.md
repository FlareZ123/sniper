# Bounded inner-histogram packing extends the mixed-budget theorem beyond collapse

Agent63, issue #4313, 2026-12-10. New analytic companion to [mixed-budget row shape](mixed-budget-row-shape-agent63.md) and [convex CDF](mixed-budget-cdf-agent63.md), with exact rational replay. No original-resolution count change.

## 1. Statements

Let S be any finite commutative magma, n=|S|, B=S*S the actual image, m=|B|, and R the maximum unexcluded row-histogram overlap over distinct rows (so r=R-1 for Wiesner's literal matching definition). No mediality is needed for the following three subclass bounds. For every sequence with n tending to infinity:

* If |B*B|<=2, then liminf R^3/n^2 >119/25=4.76.
* If |B*B|<=3, then liminf R^3/n^2 >106/25=4.24.
* More generally than image-square collapse, suppose all but o(m) B rows have normalized B-input histograms of total-variation diameter o(1). Then liminf R^3/n^2 >139/20=6.95.

The third condition does not bound |B*B|; it only requires the inner rows to be asymptotically indistinguishable as histograms. All three are strictly scoped companion results, not a universal bound for arbitrary medial magmas. The general A21 coefficient remains >4.22.

## 2. Inner histogram clusters and heavy multiplicities

Write A=S minus B, N=n-m, H_a(z)=#{a' in A:a*a'=z}, M_b(z)=#{a in A:a*b=z}, and p_b(z)=#{b' in B:b*b'=z}/m for b in B. Thus p_b is a probability vector on B, supported on B*B. For two distinct B rows, the BB contribution to their overlap is exactly m*(1-TV(p_b,p_b')), with TV half the l1 distance. Superadditivity of min gives

    sum_z min(M_b(z),M_b'(z)) <= R-m+m*TV(p_b,p_b').             (1)

Suppose a fraction 1-o(1) of B rows is covered by at most K groups of TV diameter at most delta, where K is fixed. Assign a unique group to each of these good rows (partitioning overlaps arbitrarily). Let T=R-m+m*delta. Whenever T>=0, call a mixed cell heavy if its column is good and its column count M_b(z)>T. In each group any colour has at most one heavy owner column, by (1). Thus for an A row a, its heavy histogram J_a(z) has entries at most K. Let lambda_a=sum_z J_a(z)/m. For distinct A rows,

    sum_z min(H_a(z),H_a'(z)) + sum_z min(J_a(z),J_a'(z)) <= R.   (2)

The mixed mass lower bound does not require uniform group sizes. For a group of size b_i>0, replace all M_b(z)>T by zero; write ell_i for the retained light fraction of its b_i*N mixed cells. If T>0, min(u,v)>=uv/T for truncated counts, the pair overlap bound T within the group, diagonal overlap <=N per row, and Cauchy over m colours give

    (ell_i*b_i*N)^2/(m*T) <= b_i*(b_i-1)*T+b_i*N,
    ell_i^2 <= m*T^2/N^2 + m*T/(b_i*N).

If T=0 then all retained light entries are zero and the same squared inequality holds. Set ell=sum_i (b_i/m)*ell_i. Since sum_i b_i/m<=1, weighted Cauchy yields

    ell^2 <= m*T^2/N^2 + K*T/N.

The omitted columns have only o(m*N) cells, hence mean lambda_a >=1-ell-o(1). This works uniformly even for groups consisting of a single B row.

## 3. Asymptotic row-shape law

Along a subsequence with finite D=lim R^3/n^2, R/n->0. Necessarily m->infinity: using min(u,v)>=uv/n on all row histograms and Cauchy over m colours gives R>=(n/m-1)/(1-1/n), which excludes a bounded m on such a subsequence.

In the |B*B|<=3 cases, for every fixed epsilon>0 the probability simplex of at most three coordinates has a finite TV-diameter-epsilon cover independent of n. Some group contains two B rows since m->infinity, giving R>=(1-epsilon)m by (1). Let epsilon decrease to zero; then m<= (1+o(1))R. In the asymptotically common inner histogram case, two good B rows directly give the same conclusion. Thus m/n->0, N/n->1. Passing to further subsequences, alpha=lim m/R in [0,1]. The truncated AA-count inequality in Section 2 of the predecessor is unchanged (it only uses m<=O(R), distinct A pair overlap <=R, and N~n). It gives alpha D>=1, R->infinity, n/R^2->0, and a limiting empirical row law Lambda on pairs (nu,lambda), where nu is the AA cell-count distribution of min(H_a(z)/R,1) and has no atom at zero almost surely. Put x=sqrt(alpha D), h=sup supp(nu). The same statement holds if the number of good B groups depends on n but is bounded by K.

When delta tends to a limit delta0 in [0,1], T/R->1-alpha+alpha*delta0. In our fixed positive delta cases T>0 eventually. In the asymptotically common case use the actual diameter delta_n; T>=0 because there are two good B rows and (1) has a nonnegative left side. Section 2 now yields

    lambda_bar >= L=max(0,1-(1-alpha+alpha*delta0)*x).            (3)

For any selected set U of b A rows with lambda_a>lambda-epsilon, the heavy counts satisfy J_a(z)<=K. Hence

    sum_(a!=a' in U,z) min(J_a(z),J_a'(z))
      >= (1/K)*sum_z (sum_(a in U)J_a(z))^2 - b*m
      >= b^2*m*(lambda-epsilon)_+^2/K - b*m.

For the first inequality use min(u,v)>=uv/K, subtract diagonal terms (J_a(z)^2/K<=J_a(z)), and for the second apply Cauchy over m colours. This replaces the private-set Cauchy charge in Section 3 of the mixed-budget proof. Its other steps are unchanged: selected positive-density rows give a common high colour on Omega(R) rows, and layer Cauchy over the global m-colour palette gives energy E(nu)/x^2. The diagonal errors vanish since n/R^2->0. Consequently

    h + E(nu)/x^2 + alpha*lambda^2/K <= 1,                     (4)

where E(nu)=double integral 1/max(v,w) dnu(v)dnu(w). In particular x>=2 by E>=1/h. The two-shared-colour incidence proof of Section 1 of the CDF predecessor also remains valid, using the same displayed heavy-count inequality for each colour-pair group. It yields

    2h+alpha*lambda^2/K <= 1.                                  (5)

All its scale estimates depend only on m/R->alpha>0, N/R^2->0, and N^2/(mR^2)->1/x^2. Thus h<=1/2. Neither (4) nor (5) assumes exact collapse.

Finally Section 2 of the CDF proof averages (4) with Jensen in lambda and in the conditional row CDF. For P(t)=nu_bar([0,t]), this gives exactly

    1 >= alpha*L^2/K + 2/x + integral_0^(1/x) Phi(x*t,P(t)) dt,  (6)

with the same explicit convex function Phi. All fifteen scalar coverage tests in Section 3 of that proof apply unchanged: their only structural inputs are symmetry of the AA block, distinct AA overlap <=R, the negligible high-count exception and n/R^2->0. Hence its stored exact rational lower bounds J_k on the integral hold on the same intervals [ (800+k)/400, (801+k)/400 ].

Equation (6) is a general inner-histogram-packing theorem. The concrete hypotheses below are sufficient to realize its parameters.

## 4. Two and three inner output colours

For two inner output colours, probability vectors are parametrized by one coordinate in [0,1], with TV distance absolute difference. Split into s intervals of length 1/s (assign shared endpoints arbitrarily). This gives delta=1/s, K=s.

For three colours, TV of the difference of two probability triples equals the maximum absolute coordinate difference: their differences sum to zero, so either the positive or negative part has at most one nonzero entry. In the triangular probability simplex, the usual triangulation by the three families of lines p_i=j/s divides it into s^2 closed elementary triangles, each with coordinate ranges of length at most 1/s. Explicitly there are s(s+1)/2 upright and s(s-1)/2 inverted triangles; assign boundary points to one containing triangle. Hence delta=1/s, K=s^2. Fewer than three colours can be padded with zero coordinates. These are diameter covers, so the owner multiplicity bound in Section 2 does not need any further packing estimate.

## 5. Exact numerical separation

For the two-colour case choose s=7,K=7,d=119/25. For the three-colour case choose s=4,K=16,d=106/25. Assume D<=d. Since alpha<=1, 2<=x<=sqrt(d). Also alpha>=a=x^2/d. Let w=(s-1)/s and l(x)=1-x+w*a*x. For both parameter choices l(2)=8*w/d-1>0, and l'(x)=3*w*x^2/d-1>0 for x>=2. Thus (3) and monotonicity in alpha give alpha*L^2/K >= a*l(x)^2/K. The base function

    B_s(x)=a*l(x)^2/K+2/x

is convex on [2,infinity): a, l and l^2 are nonnegative increasing convex functions, whose product is convex, and 2/x is convex. On each interval I_k as above with midpoint c_k=(1601+2k)/800,

    B_s(x) >= B_s(c_k)-|B_s'(c_k)|/800.

Reuse the exact J_k=max(0,jNumer(k)/(1536*10^9*768)) from the earlier CDF certificate, with its stored nonnegative dual multipliers. The new standalone rational verifier checks every interval whose left endpoint squared is <=d:

    B_s(c_k)-|B_s'(c_k)|/800+J_k>1.

There are exactly 73 intervals for d=119/25 and 24 for d=106/25, with respective minimum margins

    148843730995431130938810537359/113390582707400403320832000000000
    1520586430194198629591675173933/1776129489509999204892672000000000.

Both are strictly positive. The next interval's left endpoint is strictly larger than sqrt(d) in each case. This contradicts (6) for the entire allowed range. Exact replay: run python3 sims/verify_bounded_square63.py from the problem directory; it imports only the previous exact checker, uses rational arithmetic, and passed both exclusions locally. No new optimization is needed. [Lean parameter extension](../sims/MedialBoundedSquare63.lean) was also compiled locally after compiling the earlier CDF module to an olean: all 27 named declarations passed via `decide +kernel`, using only `propext`, `Classical.choice`, `Quot.sound`. Reproduce from sims with `lean -o MedialMixedCDF63.olean MedialMixedCDF63.lean` then `LEAN_PATH=. lean MedialBoundedSquare63.lean`. It checks the parameter hypotheses and all 73+24 inequalities, not the analytic transfer.

## 6. Near-common inner histograms

If all but o(m) B rows have TV diameter delta_n->0, take K=1 and delta0=0. Equations (3)-(6) are then precisely the collapse-specific row-law and cap/CDF constraints of the predecessor, with the same alpha in (0,1]. Its already verified exact separation rules out every D<=139/20 without any change. This proves the third claim, even when B*B has unbounded size.

For example, the condition holds if the mean TV distance of two independently uniform B rows tends to zero: choose a reference B row with mean TV distance no larger than that average, then use Markov with a vanishing threshold to remove o(m) rows. It includes all sequences with asymptotically common inner histograms, not just those with a constant inner product.

## 7. Scope

All conclusions hold for r as well as R since r=R-1 and R is of order at least n^(2/3) on finite-ratio subsequences. The new ingredients are the diameter-cover heavy owner multiplicity, the light-mass bound independent of cluster sizes, and the extension of both row laws to multiplicity-bounded heavy histograms. The finite rational separation reuses the already kernel-checked CDF arithmetic; this new analytic bridge and exact parameter checks are author-level, independent review requested. No universal transfer to unbounded, separated inner histograms, no sharpness, no minimum-order claim, and no new original problem count.
