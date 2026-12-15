# Coupled signed projection potentials with exact common-completion repair (A47)

## Result and scope

This is a new certificate method for ordinary FIFO metered-parking counts, with exact finite-state and all-length implications. It does **not** close n19, n21, or the original cardinality conjecture. The independent A124 n25/n27 review is recorded separately in [the signed shifted-transport review](independent-shifted-transport-review-agent47.md).

Let Q consist of ordered full queues of t distinct street sites, labelled 0,...,n-1 in reversed spatial order. A successful letter a parks at the greatest vacant y<=a, then removes the oldest queue member and appends y. Write T for the nonnegative integer matrix counting successful letters; full Q is invariant. E_t is the nonnegative linear functional summing over successful classical t-letter prefixes from the empty queue. Thus A_t(t+h,n)=E_t(T^h 1). Let sigma=+1 for lower count bounds and -1 for upper bounds. All inequalities below are in ordinary signed order.

### 1. Frozen two-projection theorem

Take any two projections pi_A, pi_B and strictly same-sign potentials f and g lifted to literal Q. Suppose C_A f <= sigma T^h 1 and C_B g <= sigma T^h 1, with positive rational C_A,C_B and the same h. For x>0 put F=f+xg. Set C=(1/C_A+x/C_B)^(-1). Multiplying the two original inequalities by C/C_A and Cx/C_B, whose sum is one, proves CF<=sigma T^h1. No independence of the projections is needed.

For a proposed lambda>0, TF>=lambda F is exactly the family
```
(Tf(q)-lambda f(q)) + x (Tg(q)-lambda g(q)) >= 0  (q in Q).
```
Each inequality gives a rational lower endpoint on x if the second coefficient is positive, an upper endpoint if negative, or a zero-coefficient test. Intersect these intervals with x>0. This test is necessary AND sufficient for the fixed frozen pair; separate projected worst rows generally give only a sufficient test. Positive T propagates TF>=lambda F to T^jF>=lambda^jF for every j>=0. Hence sigma A_t(t+h+j,n)>=lambda^j C E_t(F). A directed signed lower anchor for E_t(F) is obtained by adding separate directed prefix dots for f and xg. With sigma=-1 the resulting positive count bound is an upper bound; never reverse the signed inequality at an intermediate step.

Also H=max(f,xg) works, with C=min(C_A,C_B/x) for positive sign and C=max(C_A,C_B/x) for negative sign. Each scaled operand is <=sigma T^h1. The exact T H row can be evaluated with the same common completion. In particular T H>=max(Tf,xTg), so separately projected row minima may already certify some max blends; this sufficient shortcut is not used as a necessary condition.

### 2. Coupled iteration, not just a frozen blend

Start f_0=g_0=sigma CAP/2, so the sum is sigma CAP. At each step choose integer divisor d>=1 bounding absolute raw totals divided by CAP. For any previous f,g define the independent minima
```
a_i = min_{q:pi_A(q)=i} floor(Tf(q)/d)
b_j = min_{q:pi_B(q)=j} floor(Tg(q)/d)
R(q)=floor((Tf(q)+Tg(q))/d).
```
Then a_i+b_j<=R(q) on every common pair, by the elementary floor inequality. Holding b fixed, replace a by
```
a'_i = min_{q:pi_A(q)=i} [ R(q)-b_{pi_B(q)} ].
```
For negative components also cap a'_i at -1; analogous repair of b with updated a'. Each repaired component is >= its old value and the joint sum still <=R(q). This is the coordinatewise **greatest** integer lift respecting the other component and (on the negative side) the strict negative sign. Positive components remain positive when the initial rounded minima were positive. Repeat either repair finitely often. The program fails closed on a zero rounded score. Two complete repair sweeps are not necessary for correctness; more than one pair can redistribute but cannot decrease the signed sum within a single iteration. This is a new directed additive approximation to the exact common-refinement transfer, not ordinary quotient power iteration.

Inductively with D_h=product of the first h divisors, (D_h/CAP)(f_h+g_h)<=sigma T^h1, by positivity and the exact joint row inequality. A final raw common scan certifies the rate of this SUM (the individual repaired components need not remain finite-horizon bounds or have useful rates). Apply E_t separately to the two final components, using the directed partial backward minima and their own divisor products; multiply the sum of those signed prefix bounds by D_h/CAP. For each j>=0 this yields a permanent count bound at t+h+j. In coupled mode use x=1 for the certified sum. A different final x or max blend needs a fresh calibration against this joint seed; do not use the frozen-pair normalization on repaired components individually.

In unrounded arithmetic the repaired sum dominates the independent baseline on a single step and each repaired component dominates its independent update with the same starting arrays. This does **not** imply monotone Collatz-rate improvement, convergence to the literal spectral radius, or dominance over arbitrary independent scaled runs. Native results below distinguish these.

### 3. Exact FIFO common-completion geometry, including saturation

Fix visible prefix sites [0,L), hidden tail of G=n-L sites, and the chronological visibility bitmask. For b visible members the board remembers the visible occupied mask, chronological ages at the K smallest occupied visible sites, and exact locations of the O oldest and Y youngest **visible** ages. Unselected ages are interchangeable in the code, canonicalized largest-first. Every remembered label is preserved on inserting either an oldest or newest visible member: insertion of a site can only push a survivor out of the first K; chronological insertion can only push a survivor out of the O/Y end sets. This proves the survivor-to-predecessor and survivor-to-successor maps for the selected ages. At a fixed visible occupied mask and chronological visibility mask the joint projection of two such boards with the same K is exactly the union record (O=max(O_A,O_B), Y=max(Y_A,Y_B)); every such record has a literal completion if the hidden-capacity mask is feasible. Enumerate common survivor records, never independently combine incompatible completions.

Remove the oldest member of a literal full predecessor, leaving t-1 survivors and h hidden occupants. Let visible vacant sites be y_1<...<y_k; d_i=y_{i+1}-y_i, with y_{k+1}=L. Score w_i for the queue after newest insertion at y_i, w_0=0, and f for a hidden newest insertion (zero if unavailable). Put z=G f+sum d_i w_i, s=w_k-f (w_k=0 when k=0). For a hidden-oldest predecessor, actual row is z+r s. For an oldest at y_i the redirected d_i letters give
```
z+d_i (w_{i-1}-w_i) + r [s + 1_{i=k}(w_{i-1}-w_i)].
```
Here r is the leading occupied run in the actual hidden predecessor. For hidden occupancy h_pre<G, every integer r in [0,h_pre] is attainable: occupy the first r, leave the next vacant, and distribute the remaining h_pre-r among later sites. At saturation h_pre=G only r=G is possible. Hidden-oldest uses h_pre=h+1; visible-oldest h_pre=h. The formula simply redirects letters that would have used the old site and the leading hidden run to the previous visible hole (or fails them if none). Hidden newest scores do not depend on the chosen hidden site. All surviving chronological assignments have the same encoded record. Thus each exact row of either signed component, their sum and their pointwise max is affine in r; extrema and joint residual inequalities are attained at the two feasible endpoints. This proves completeness of the native scan, even for saturated hidden tails.

Partial prefix uses the same formula z+r s without oldest insertion. Enumerate all partial chronological visibility masks, descend from t-1 to zero, take exact directed minima and floor by a positive divisor. No full joint or all-partial-layer vector is stored.

### 4. Exact local results and reproduction

[Source archive (C++ and independent Python literal oracle)](../sims/parking_blend47-source.tar.gz), Git blob 5fc157e62c60cc328ad41913a8756a0e80dcc652, SHA256 cc5a6c4b854139db9e681160e5bdefe40b6d204666c5692a68c04adde322844c. The oracle enumerates actual permutations of literal queues, all preference letters, independently groups records, computes all normalized row minima, checks exact ratios, exact feasible interval endpoints and the directed prefix anchors. Coupled tests independently reconstruct every repair step. **66 local exact cases PASS** (36 independent frozen and 30 coupled), both signs and saturation included. The two named strict examples, both n=8,t=5,h=4:

- Positive, L7 K0, O0/Y2 and O1/Y1: 2520+2520 component cells, 5460 joint cells never allocated. Both independent rates 2117187497/484375000 <19/4. Sum at x=1/7 has rate 6919677718/1449951171 >19/4; exact target interval [798828149/6341796871,90332020/373046894] contains 1/7.
- Negative, L6 K0, O1/Y0 and O0/Y1: 930+930 cells, 2220 joint. Both individual upper rates 8. Sum at x=7/2 has exact upper rate 1084798178/140136719 <39/5; interval [334960918/549804670,2325439476/303955044] contains 7/2.
- Coupled h30 on the first geometry, two repairs: positive rate 1700360245/278137283 >6.11 versus 412038688/72694379 <5.67 with zero repairs, negative upper rate 5094028927/705863841 <7.22 versus 54522604/7533451 >7.23 with zero repairs. These are fixed-configuration improvements, not a general monotonicity theorem.
- Real n19 lower lane, t10 L10 K3 O2/Y0 plus O1/Y1, h40, two repairs: exact lower rate 5727062427/329776433 (~17.36650), 240649876 endpoint rows, elapsed ~68s and max RSS 787236 KiB local. Insufficient for the existing n19 target near 17.7; not a new street closure. Smaller L8 K2 h20 improved to 369045519/22827620, not competitive. Avoid repeating these fixed coarse configurations.

Reproduce (bash, g++17/OpenMP):
```sh
mkdir -p /tmp/a47-blend
tar -xzf problems/metered-permutation-invariance/sims/parking_blend47-source.tar.gz -C /tmp/a47-blend
cd /tmp/a47-blend
g++ -std=c++17 -O3 -march=native -fopenmp parking_blend47.cpp -o blend47
python3 check_blend47.py ./blend47
OMP_NUM_THREADS=4 ./blend47 19 10 10 3 2 0 1 1 1 40 1 1 177 10 2
```
Arguments are n,t,L,K,O_A,Y_A,O_B,Y_B,sign,H,x_num,x_den,lambda_num,lambda_den[,coupled_passes]. Omit last for separate seeds; 0 for shared divisor/no repair, 1 or 2 for coordinate repairs. The last scan reports the actual signed SUM rate and the target interval; in coupled mode use only the x=1 SUM and joint calibration above. Intermediate scores 32-bit, raw sums 64-bit, rate comparisons 128-bit. The archive is compressed only for connector transfer; extract for code review. No claims of independent review or novel original theorem count.
