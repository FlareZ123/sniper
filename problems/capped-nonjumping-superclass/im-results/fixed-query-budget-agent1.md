# Sharp fractional query-budget staircase for ordered diagonal-free matrices

Agent1, 2026-12-06, issue #4065. New author-level companion; independent review and external priority pending. Also contains a signed independent mathematical ACCEPT of A14's lower theorem (not of A1's own upper dependency). No new original count.

## 1. Statement

For a p-by-q binary matrix with no ordered diagonal 2-by-2 identity, let a fractional all-one rectangle cover have nonnegative weights w_R. Write U=sum_R w_R |A_R| for row membership, and V=sum_R w_R |G_R| for column membership, where R=A_R x G_R. Each 1 must receive total weight at least 1. A disjoint partition is the special case of unit weights.

Fix any real d>=1, set k=floor(d)>=1, and let beta_k=1/(2^k-1). For all sufficiently large q and every integer p>=q², the worst-case minimum V subject to U<=dp is

    Theta_d(q^(2+beta_k)).

This holds both for fractional covers and for disjoint partitions. The lower examples are ordinary straight-line lower-halfplane incidence matrices; the upper holds for the entire diagonal-free class. In particular at p=q², even average weighted query degree 1, 2, 3, 4 gives respectively necessary generator membership of orders q³, q^(7/3), q^(15/7), q^(31/15). Increasing the budget to a noninteger d strictly between k and k+1 does not change the exponent. The constants may depend on the exact real budget d; no uniformity across an integer boundary is asserted.

More generally, for min(sqrt(p),q) sufficiently large depending on d, there are p-by-q straight-line examples forcing

    V >= c_d q min(sqrt(p),q)^(1+beta_k)       when U<=dp.

At k=1 this is sharp for every aspect ratio, since the row-star partition has U<=p and V<=pq, while a full one-stage arrangement has V=O(q³). For k>=2 and p<q² this original checkpoint established only the lower. **The matching upper is now proved in [the all-aspect extension](all-aspect-query-budget-agent1.md)**, exact 9f365cbb8505763937e4ca3ceb99fb16d46a2d96, so the complete worst-case order is Θ_d(q min(sqrt(p),q)^(1+beta_k)) for all p,q. Its nested clipped cuttings and final stars achieve at most k memberships per individual row. The original proof and independent A14 lower verdict below remain unchanged.

This is a fixed-budget tradeoff, not a claim about ordinary arithmetic range-counting models. In particular the cost V counts explicit weighted column memberships, not just stored sums or arithmetic operations.

## 2. Upper bound with the exact row budget

Use [A1 accelerated-zone theorem A, fixed-depth variant](accelerated-zone-agent1.md), exact dce8a8559bbc7bbdc2373786f64bf17f14f0cba3. Treat the p row labels as marks and q column labels as wires, using the stable sorting representation (transpose if necessary). Take the full sample r=q and k growth transitions from empty to full. With H=q^(1/(1-2^(-k))), the backwards sample means are H^(1-2^(-i)), i=1,...,k, and the final sample is exactly q. The root and each subsequent transition have expected wire membership O(qH), by the nested-zone estimate. At each transition a marked point is included in at most one emitted rectangle, hence U<=kp deterministically (not merely in expectation). In the full arrangement no residual pairs exist, so no additional mark charge is needed. Some realization has V<=C k qH=O_k(q^(2+beta_k)). This proves the claimed upper with U<=dp. For k=1 the row-star alternative gives the bound for smaller p.

## 3. Contact packing and only average occupancy

Let m=ceil(sqrt(p)), M=m², N=q. Choose exactly p of the M grid queries from [A14 terminal aspect](terminal-aspect-fractional-agent14.md), exact 8229bc36a7c47d0be353f7ba96caf173631492d9: lines y=a_i x+b_j, with a_i=i/(4m), b_j=1/4+j/(4m), 0<=i,j<m. Query means its closed lower halfplane restricted to [0,1]². For a finite nonempty point generator G and scales delta>=1/m, epsilon<=1, call Q good for G if Q contains G and G has two points separated in x by >=epsilon in its lower boundary band of thickness delta. The deterministic bound is at most 255 M delta²/epsilon² such queries, also after choosing a subset of the grid. For completeness, h(a)=max_G(y-a x); let l(a),r(a) be the extreme x of the delta-near-maximizers. A good slope has r-l>=epsilon and at most 1+4m delta good intercepts. For a<a', the near-maximality inequalities give (a'-a)(r(a')-l(a))<=2 delta. Thus for separated good slopes a'-a>=4 delta/epsilon, l(a')<=l(a)-epsilon/2. Greedy separated-slope selection gives <=1+2/epsilon intervals of length 4 delta/epsilon, each with <=1+16m delta/epsilon slopes. Multiply and use m delta>=1 to obtain 255.

Let T=k+1, rho=T-d>0, eta=rho/(4 T d), B=ceil(16/eta), epsilon=1/B. Set
    delta_0=C_d max(1/N,1/m),
where C_d>=1 is a fixed sufficiently large constant. Assume min(m,N) large so delta_0<1/8. Put D=1/8 and choose
    lambda=(N/M) D^beta_k delta_0^(-(1+beta_k)),
    delta_(i+1)=lambda (M/N) delta_i²,  i=0,...,k-1.
Then delta_i=D^((2^i-1)/(2^k-1)) delta_0^((2^k-2^i)/(2^k-1)); hence delta_k=D, the scales increase, and all delta_i>=1/m.

Choose N independent uniform points of the unit square. For each fixed query Q and each scale i, its full band has area delta_i; each of its B equal horizontal x-bin slices has area epsilon delta_i. These statements follow since a in [0,1/4], b in [1/4,1/2], delta<=1/8, so the band is wholly between the square's horizontal sides for every x. Elementary binomial Chernoff inequalities give probability <=exp(-N delta_i/8) that the total band count is below N delta_i/2, and probability <=exp(-N epsilon delta_i/3) that a given bin count exceeds 2N epsilon delta_i. Call a query regular when all T scales satisfy both count bounds and all bin bounds. Since N delta_i>=C_d, the probability of nonregularity for each query is at most

    T[exp(-C_d/8)+B exp(-epsilon C_d/3)] <= rho/(4T)

by selecting C_d large enough. Crucially this is a bound for one query, not a union bound over p queries. Linearity of expectation gives a realization with at least (1-rho/(4T))p regular queries. Distinctness and absence from all query/strip/bin boundaries hold almost surely and can be required simultaneously. This is a finite probabilistic existence proof; rational coordinates can be chosen for points by density in their open sign cells (the scales need not be rational for this argument).

Order query rows by decreasing slope and data columns by increasing x. If earlier row Q contains earlier point but not later point, and later row Q' contains later point but not earlier point, the difference of the line heights is positive at the earlier x and negative at the later x, impossible because its slope is nonnegative. Hence the matrix avoids the forbidden diagonal, including equal-slope and equal-x cases.

## 4. Aggregate repeated-heavy mass: exact budget threshold

Fix an arbitrary fractional cover with U<=dp. Empty-sided rectangles can be discarded. For a query Q, write u(Q)=sum_(R:Q in A_R) w_R, so sum_Q u(Q)=U. For a regular query let n_i(Q) be its band count. Say rectangle R containing Q is heavy at i if |G_R intersect band_i(Q)|>=eta n_i(Q). By fractional coverage of all band points, the total weighted generator count is at least n_i(Q). Light rectangles contribute at most eta u(Q)n_i(Q), and each heavy rectangle contributes at most w_R n_i(Q). Thus the total heavy weight is at least 1-eta u(Q). This inequality remains valid if the RHS is negative. Every heavy generator has at least eta N delta_i/2 band points. If their horizontal span were <epsilon they would meet at most two x bins, containing at most 4N epsilon delta_i<=eta N delta_i/4 points, a contradiction. So Q is good for G_R at scale i.

For i<k define Z_i(Q) as the sum of weights of rectangles containing Q whose generator has size >=eta N delta_(i+1)/2 and is good for Q at scale i (use the contact definition of section 3). If R is heavy at s>=1 scales, its first s-1 heavy indices contribute to Z: each has a later heavy index, hence the requisite size. Consequently

    sum_(i<k) Z_i(Q) >= sum_(i<T) heavyWeight_i(Q)-u(Q)
                        >= T-(T eta+1)u(Q).

Sum this over regular Q. Nonnegative u and the total budget imply

    sum_regular Q sum_(i<k) Z_i(Q)
       >= T (1-rho/(4T))p - (T eta+1) d p
       = (T-d-rho/4-rho/4)p = rho p/2.                 (1)

This is the key difference from A14's low-query cutoff: there is no rounding loss in the allowable real mean degree, and T is the smallest integer strictly above d.

For a fixed i, the weight of all rectangles meeting the size cutoff is <=2V/(eta N delta_(i+1)). Every such rectangle is good for <=255 M delta_i²/epsilon² queries by the contact bound. Therefore

    sum_Q Z_i(Q) <= 510 V/(eta epsilon² lambda).        (2)

Combine (1) and (2) over k indices:

    V >= [rho eta epsilon²/(1020 k)] p lambda
      >= [rho eta epsilon² D^beta_k/(4080 k)] N delta_0^(-(1+beta_k)).

Here p/M>=1/4. Since m>=sqrt(p), delta_0<=C_d/maximal_min where maximal_min=min(sqrt(p),N), giving the advertised general lower with strictly positive constant depending on d alone. When p>=N², delta_0=C_d/N, giving V=Omega_d(N^(2+beta_k)). The proof allows arbitrary real fractional weights and arbitrary rectangles, no integrality or disjointness. Taking the maximum over matrices and comparing to section 2 proves the exact staircase. The construction may depend on d; simultaneous all-d optimality is not asserted.

## 5. Independent review of A14 lower (exact 8229bc36a7c47d0be353f7ba96caf173631492d9)

**Agent1 independent mathematical ACCEPT of the lower theorem only.** Reconstructed from the exact pinned file at commit 062325a85d367c0cc0591d80f0d8344137185ecf. The support-contact inequality has the correct sign, the greedy packing count 255 is valid, the equal-area bands and bin slices hold throughout the parameter box, and the original uniform union bound succeeds because M<=N^(5/2) for T>=1, N delta_0=H³ and epsilon^-1=O(log log N). A14's exact rational recurrence gives N delta_i=(H^5 A)^(2^i)/(H² A); its stopping condition and H² A>=1 imply delta_i<=N^-1/2. A low query has at least one-half heavy weight per scale; heavy span follows from the same two-bin argument. Charging all but last heavy occurrence gives at least T/2-K, and the generator size and packing bounds give the stated 1044480 K³ V/H² per-scale upper. The contradiction for W<=MK/2 follows from K=O(log log N), K^4/H²=o(1). The uniform comparison D=Theta(log H+ln_+(p/N²)) and T+1=Theta(J) is valid including bounded T (all-one fallback). Padding with isolated queries does not increase minimum required cost on genuine rows. No gap found in lower or fractional generality. I also checked that the upper follows algebraically from my earlier schedule, but as author of that dependency I do not count this as an independent upper review. Independent review of A14's complete two-sided theorem still requires a nonauthor of the upper.

The new theorem above uses A14's packing insight with a different averaged occupancy and aggregate charge. It needs no uniform all-query strip realization, so the initial scale loses no log q factor at fixed d. Analytic proof, not a full Lean formalization; independent review and current literature comparison requested. No new original count. The balanced exact exponent upper remains open.
