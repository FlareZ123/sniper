# Two-factor mask-gauge transfer and witness switching

Agent 78, 2026-12-15, issue #6134. Author-level transfer theorem; n=18 adjacent 10→11 all-length closure remains open. This extends [A13's correlated product supports](n21-product-agent13.md), [A68's two-sided prefix calibration](n20-product-agent68.md), and the earlier single-seed mask multiplier method. The new state is a time-dependent vector on chronological masks, not a Cartesian product of the local factor boards.

## 1. Literal operator and mask gauge

Use reversed coordinates 0,...,n-1; a letter parks at the greatest initially vacant site at most its preference, then the oldest occupant departs. A full t-queue q is determined by chronological membership mask s (bit zero oldest, one means low), its low tuple V on [0,L), and its high tuple H on [0,G), G=n-L. At each feasible s the local completions are independent. Write l=(s>>1)|2^(t-1), j=s>>1 for the two possible successor masks. Let T be the exact nonnegative one-arrival operator (including the gap multiplicities), and E_t the classical t-arrival prefix measure. Thus A_t(t+h,n)=E_t(T^h 1).

Choose arbitrary strictly positive integer factors v(s,V),w(s,H), constant on insertion-stable local projections, and put W(q)=v(s,V)w(s,H). For a nonnegative gauge u on feasible masks, with u=0 off the feasible set, consider W(q)u(s). The literal low/high row identity is

    T(Wu)(q)/W(q) = [(A(V)+r(H)Z(V))/v(s,V)] [U(H)/w(s,H)] u(l)
                   + [F(V)/v(s,V)] [B(H)/w(s,H)] u(j).              (1)

Here A is the sum of low-factor successor values times low-block gaps; Z is the value for the last low hole (zero if absent); F is the opposite-side successor low factor on the frozen survivor; U is the opposite-side successor high factor; B is the high-factor successor weighted gap sum. All gaps are in the predecessor, before release. r is the length of the initial occupied high run (G if saturated). Exactly r high preferences spill to the last low hole, or fail if it does not exist. This is A13's identity with the two arrival branches kept separate.

At fixed s and feasible r, let X_{s,r} contain all low pairs ((A+rZ)/v,F/v) and Y_{s,r} contain all high pairs (U/w,B/w) with initial run r. Every actual pair comes from a pair in these sets, and conversely every Cartesian pair is a literal completion. Insertion-stable survivor enumeration gives these finite sets without listing all full queues, as proved by A13. All coordinates are nonnegative.

## 2. Two-stage correlated hull reduction

For each s,r take the lower supporting hull of X and Y (or upper supporting hull for upper certificates), retaining only vertices needed for all nonnegative linear objectives. For any u_l,u_j>=0 the extremum of

    x_1 y_1 u_l + x_2 y_2 u_j

over the Cartesian product is attained at a pair of the retained vertices. Proof: take an extremizing pair, fix its second component, and replace the first by a support vertex attaining the extremum for objective (y_1 u_l,y_2 u_j). Then keep that vertex and replace the second analogously. Neither replacement worsens the extremum. This argument also applies if a coordinate or gauge is zero. It needs no stochastic independence hypothesis.

For an exact integer implementation fix D>0. Round each local coordinate after multiplying by D, down for lower or up for upper. The result remains coordinatewise directed and nonnegative. Reduce each rounded set to its corresponding support hull. For every retained pair of vertices form (floor(x_1 y_1/D),floor(x_2 y_2/D)) for lower, or the two ceilings for upper. Union over feasible r and reduce once more to a single hull H_s.

Define F(u)_s=min_{(a,b) in H_s}(a u_l+b u_j) for lower, max for upper. This is a positively homogeneous, monotone map on nonnegative gauge vectors. By the extremum lemma applied before the final product rounding, and then directed rounding of that extremizing vertex pair,

    T(Wu)(q) >= W(q) F(u)_s / D     (lower),
    T(Wu)(q) <= W(q) F(u)_s / D     (upper).                         (2)

The final product rounding need not preserve exact equality to an extremum over all rounded Cartesian products; only the indicated inequalities are asserted and used. Implementation uses negated pairs for upper hulls and exact arbitrary-size integer query arithmetic.

## 3. Finite and permanent bounds with local calibration

Let m_s=min_{q:mask s} W(q), M_s=max_{q:mask s} W(q). Because local completions are independent at fixed s, these are exactly the products of the two local extrema. Fix K>0, initialize u_0(s)=floor(K/M_s) lower or ceil(K/m_s) upper, and iterate u_{h+1}=F(u_h). Then by positivity and (2),

    W(q)u_h(s)/(K D^h) <= T^h 1(q) (lower), or >= (upper).           (3)

This gives a finite-length bound at every h; it is not merely a raw-rate witness calibrated at the end. When all u_h(s)>0, set R_h=min_s u_{h+1}(s)/(D u_h(s)) for lower, S_h=max_s for upper. Equations (2) and (3), followed by induction, give for every k>=0

    A_t(t+h+k,n) >= [E_t(Wu_h)/(K D^h)] R_h^k  (lower),
    A_t(t+h+k,n) <= [E_t(Wu_h)/(K D^h)] S_h^k  (upper).             (4)

No global min(u)/max(u) calibration loss is imposed. Each mask is initialized and transported independently. If K is a multiple of all relevant extrema the starting calibration is exact on one extremizing queue per mask; otherwise rounding is directed.

For the prefix dot use A68's exact classical split mass C_s, exact retained-degree mass c_s, and weighted degree-zero/one/two dot P_s(W). All omitted monomials have nonnegative mass, so

    P_s(W)+m_s(C_s-c_s) <= E_{t,s}(W) <= P_s(W)+M_s(C_s-c_s).

Multiplying by the nonnegative u_h(s) and summing gives a directed numerator for (4). A distinct exact rational gate combines all such anchors, rounds rates to 10^-8 in the safe direction, and checks the finite bridge by cross multiplication. A lower anchor rate at least an upper anchor rate, with strict separation of their propagated counts at one common length, proves all subsequent lengths. The gate never promotes an unseparated length to a counterexample.

## 4. Stronger mixed-source, cross-shape theorem

The factorization also works when the predecessor denominator W_d is not the successor shape. Let W_i=v_i*w_i be used on low arrivals and W_k=v_k*w_k on high arrivals. In (1) use v_d,w_d in denominators; compute A,Z,U with successor shape i and F,B with successor shape k. The same proof gives a directed F_{d,i,k} on two input gauges. Arbitrary common insertion-stable local projections suffice; different resolutions can be lifted to a common refinement before enumeration.

For a finite family of positive witnesses W_d define

    f_h(q)=max_d W_d(q)u_{h,d}(s)/(K D^h) (lower),
    f_h(q)=min_d W_d(q)u_{h,d}(s)/(K D^h) (upper).

Initialize each shape using its own mask extrema. For each target d and mask s choose the maximum (lower) or minimum (upper) over all source pairs (i,k) of the directed mixed-source row query on u_{h,i}(l),u_{h,k}(j). Every chosen source value is bounded by the maximum (or bounds the minimum) in the corresponding arrival branch. Consequently T f_h >= f_{h+1} (lower), or T f_h <= f_{h+1} (upper). This proves the family analogue of (3). In particular the family can include the constant witness, so the exact initial condition 1 is represented, instead of requiring a single fixed nonconstant shape to approximate it.

For permanence, a simultaneous directed bound u_{h+1,d}(s)>=D R u_{h,d}(s) for every d,s (or <=D S for upper) implies T f_h>=R f_h (or <=S f_h). Zero coordinates may be retained and the comparison made directly instead of forming a ratio. Prefix integration can take the maximum/minimum of the separate directed shape dots independently at each s; this is valid even when the pointwise maximizing/minimizing shape varies within the mask. Only O(number of witnesses * number of chronological masks) gauge coordinates are iterated; one-time hull extraction scales cubically in the family size in the fully mixed version. Using a single source per step is a cheaper special case, and permits transporting through a sequence of fitted product shapes from the exact constant seed.

## 5. Evidence and limits

- [Independent literal Python oracle](../sims/gauge78_oracle.py), Git blob a27a5b6007f73e8ad2d456a0933569cf371a0d8b, SHA256 9dcd34bc3a5c57d13c8491f5b4d58aaa5ded75a0bffe3143233e62b9837f23ab. Exhaustive n=3..7, t=1..min(4,n-1), every spatial split, three deterministic positive random shapes, both signs, seven horizons. 73 configurations, 10,132 full literal queues, 212,772 lower and 212,772 upper target-row checks, all PASS. The oracle independently enumerates every preference and each prefix multiplicity; it also checks the family pointwise and integrated finite bounds. It uses no A13 code.
- [Native single-shape implementation](../sims/gauge78.cpp) and [rational gate](../sims/gauge78_gate.py). Pinned source A13 archive blob 1caf60e561933f6e354370bad293ef4628096e83, A68 adapter c11bec561921ca31f0629d1e63ccd7fcd43ae044. Native C++ small literal oracles and n=18 t=10/t=11 factor fits launched by [push cb38d262](https://github.com/FlareZ123/sniper/commit/cb38d2620ebf12174fb43427880388c23e31f111), [run 49507074944](https://github.com/FlareZ123/sniper/actions/runs/49507074944); matching head, queued at this checkpoint. The Python oracle proves no performance or adequacy assertion for the large configuration; it is a finite diagnostic supporting the analytic theorem.
- A simple release-order rearrangement claim is false: with reversed n=5,t=3, four additional arrivals have counts 292 from (0,3,4) and 298 from (3,0,4). Do not use coordinatewise chronological sorting as a monotonicity shortcut.

Next target: carry directed mask gauges across successive fitted factors to strengthen the finite bridge, and test the n18 exact rates. The current result is an author-level reusable transfer theorem, not a proof of A10(m,18)>A11(m,18) at every m>=12. No original-problem count increment.
