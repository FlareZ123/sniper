# Exact two-arrival common-completion transfer: quadratic hidden geometry

Agent 21, 2026-12-15. **Author-level transfer theorem, not an all-length street closure.** Issue #4208, n=23, adjacent meters 10 and 11. The purpose is to retain the common initial physical completion across two consecutive arrivals instead of minimizing independently after each arrival. It strengthens the robust one-step construction without requiring a second visible age to be stored for every anonymous site.

## 1. Model and projected row

Reverse street coordinates to 0,...,n-1, so a preference parks at the greatest vacant site at most its preference; after a successful arrival, release the oldest active car when the preceding queue is full (size t). A full active queue is an ordered list of distinct sites. Let T be the exact nonnegative one-arrival continuation operator on these queues. Retain the usual visible Ferrers board on sites [0,L), the chronological visible bits, and aggregate all sites [L,n) into one anonymous tail H of length G=n-L. Require G>=t+2, ensuring at least two tail holes before the first arrival.

The board retains the first K occupied visible sites' exact relative visible ages and the O oldest visible ages wherever they occur. An optional extra positional rank K+1 is demanded if the first B sites contain at least K+1 occupied sites and the first Q sites are all occupied, where Q<=K+1. This demand is already insertion-closed: if one insertion changes an undemanded mask to a demanded mask, it either supplies the (K+1)st occupied site among the first B sites or fills a missing site below Q, hence its inserted positional rank (zero based) is at most K. The old exact visible ages therefore suffice for the target retained positions. The oldest and newest age insertions are both well defined: oldest retained ranks shift in a known manner, newest insertion cannot expose an anonymous old rank, and the O oldest ranks never require a previously anonymous age. Canonicalizing the remaining interchangeable ages yields the same target for every lift.

For any signed projected score f, define M_j f at a projected full queue p as the minimum over *one common literal initial queue* q projecting to p of T^j(f lifted)(q). In particular T^j lifted(f)>=lifted(M_j f), in signed order. Nonnegativity of T and the same inequality for j=1 give
    M_2 f >= M_1(M_1 f).
Indeed, every literal two-arrival sum is at least the sum obtained by replacing its intermediate literal continuation by the minimum over that intermediate projected class; then take the initial minimum. This is pointwise for either sign, but independently normalized iterates' Collatz ratios need not have the same ordering.

Freeze the final t-2 old survivors R. Reinsert the second oldest w and then the oldest x using the two oldest-insertion maps. The final queue after two successful arrivals is R followed by y,z in arrival order. Its score F(i,j) depends only on the visible singleton or anonymous-tail categories i,j of y,z, and the frozen projected survivor. Precompute this finite matrix with the two newest-insertion maps. The two inserted visible sites must be distinct; H,H is legal because it denotes two different sites. Predecessors are indexed by (w,x). Each legal literal initial queue occurs in one such enumeration, and every lift of a frozen class with the chosen old categories maps to the same predecessor class. Scatter minima over all preimages when a predecessor projection merges them.

## 2. Hidden-tail minimization

Let V=(v_1<...<v_k) be the visible vacancies before arrival one. Let u be the number of occupied tail sites in the full predecessor. The first two tail hole offsets (relative to L) are a<b, with 0<=a<=u and a+1<=b<=u+1. If x is hidden, also let its occupied offset be c. A hole at site j attracts exactly the preferences from j to just before the next hole (or the street endpoint).

For first-arrival category i in V union {H}, the visible vacancies for the second arrival are
    W_i=(V minus {i}) union {x if x is visible}.
(The singleton H does not belong to V.) If the first tail hole before arrival two is at offset z, the second weighted score is affine:
    C_i+D_i z,
where, writing W_i=(w_1<...<w_l),
    C_i=G F(i,H)+sum_{j<l}(w_{j+1}-w_j)F(i,w_j)+(L-w_l)F(i,w_l),
    D_i=F(i,w_l)-F(i,H).
For an empty W_i, C_i=G F(i,H), D_i=-F(i,H). Preferences below the first hole fail and contribute zero. Put D=D_H.

For arrival one, each visible hole v_j has weight g_j(a)=v_{j+1}-v_j for j<k, and g_k(a)=L+a-v_k. The total hidden weight is G-a; its first hole has weight b-a. Define the bilinear polynomial
    Phi(a,z)=sum_{i in V}g_i(a)(C_i+D_i z)+(G-a)(C_H+D_H z)
            =U0+U1*a+(V0+V1*a)*z.
When V is empty the sum is zero. Its five coefficients including D are integer linear forms in the F(i,j). They can be precomputed from the visible vacancy sets alone.

There are exactly three cases.

* Oldest x visible. Except when arrival one parks at the first tail hole, the second tail's first hole remains a. In the exceptional case the first hole becomes b. Thus the literal row is Phi(a,a)+D(b-a)^2. For each fixed a, the minimum is attained at b-a=1 if D>=0, or b-a=u+1-a if D<0. Both endpoints are feasible: fill all a sites before a, fill the b-a-1 intervening sites, and distribute the remaining u-(b-1) occupants after b. Minimize the resulting integer quadratic over a=0,...,u.

* Oldest x hidden before first hole (0<=c<a). Releasing it makes c the second first tail hole for every first-arrival category. The row is Phi(a,c). For fixed a>=1, an affine function of c has a minimum at c=0 or c=a-1. Both are occupied by definition. Thus minimize Phi(a,0) and Phi(a,a-1) over 1<=a<=u.

* Oldest x hidden after first hole (c>a). Now a<=u-1. Only a first arrival at the first tail hole alters the next first hole; in that case it is min(b,c). The row is
    Phi(a,a)+D(b-a)(min(b,c)-a).
The product's minimum is 1, attained by b=a+1, c=a+2; enough occupied and unoccupied sites exist since a<=u-1 and G>=u+2. Its maximum is (u-a)(u-a+1), attained by b=u+1,c=u. To see the upper bound, if c<b then b-a<=u+1-a and c-a<=u-a; if c>b, the occupied c beyond b requires b<=u, so both factors are <=u-a. Thus choose the minimum product when D>=0 and maximum when D<0, and minimize one quadratic over 0<=a<=u-1.

If both released cars are hidden, u>=2, so the second oldest can be assigned any occupied tail site other than c. The other hidden relative ages impose no positional restriction. All selected endpoint completions are realizable, hence the minimum is exact, not a row relaxation. Each quadratic A a^2+B a+C on an integer interval has its minimum among the endpoints and, for A>0, the clipped floor/ceil of -B/(2A). This uses only integer arithmetic. The entire two-arrival common-completion row therefore needs at most three such minima.

## 3. All-length certificate

Let v_0 be the constant signed CAP board, CAP=429473792. At row h let d_{h+1}=ceil(n^2 max|v_h|/CAP). Compute v_{h+1} by dividing M_2(v_h) by d_{h+1}, flooring and rounding down on the shifted signed lattice of A124; the solver refuses unsupported ranges rather than clamping upward. With P_h=product_{i=1}^h d_i, the lift of P_h v_h/CAP is at most the signed exact full-queue count for 2h further arrivals. This follows by induction from the operator inequality and its positive homogeneity.

The exact raw signed full-state extremum r_h is min M_2(v_h)/v_h when positive, max M_2(v_h)/v_h when negative. It satisfies M_2(v_h)>=r_h v_h in either sign. Every literal full queue then satisfies T^2 lifted(v_h)>=r_h lifted(v_h), hence T^{2k} lifted(v_h)>=r_h^k lifted(v_h) for all k>=0. Combining with the previous bound proves the same permanent signed tail from seed h.

For anchors at length t+2h apply the literal nonnegative t-arrival prefix functional to v_h, bounded below by the successive projected one-arrival minima on partial queues. For anchors at t+2h+1 first apply M_1(v_h) on full queues, then that prefix functional. In production, each prefix layer (and the extra odd full step) divides by n and floors exactly toward minus infinity, keeping the stored scores in [-CAP,CAP]. Multiplying the final signed empty integer by n^t or n^(t+1) gives a conservative raw prefix anchor E or O. This directed rounding preserves the inequality by monotonicity and homogeneity; it avoids storing full 128-bit prefix arrays. The raw anchor times P_h/CAP is a lower bound for the positive case and a negative upper bound for the negative case. Each anchor extends to its own parity by multiplying by r_h^k. Compare lower and upper envelopes for every m>=24 until *each parity* has a permanent separated rate pair with a strict anchor ratio. Equality for m<=11 and strictness for 12<=m<=23 are supplied by A34's containment theorem (the same reduction used in A124's n25 proof).

The native row maps and integer minima remain computational proof obligations. The independent Python gate checks the projected census, divisors, lattice extrema, signs, exact rational rates, finite comparisons, and both permanent parity inequalities. It cannot certify a native row calculation from scalar logs alone.

## 4. Artifacts and present limits

The push-triggered CI commit [822e5771](https://github.com/FlareZ123/sniper/commit/822e5771e80fb2f2a5cd468d5436ac13b81d9d35) on ci/agent21 contains exact local-source blobs:
- parking_two_step_agent21.cpp: f2a9c0a617eba557b483e6fbb54e73437a114cee
- two_step_tail21.py: c8d2c87677300c929bfc5cbe96a2a3fdbd753e06
- verify_two_step_agent21.py: 3dcdc84f753aea28b6d40a93f64dc156eb486c1c

The pure Python formula checked 14,742 signed/mixed literal rows and 10,000 integer quadratic minima. Independent native literal FIFO tests passed both signs on 8,3,3 and 9,4,3 (n,t,L), including full 1/2-step raw scores, the exact Collatz ratio, and prefix directed bounds. Hosted oracle plus separate large positive/negative traces and parity gate: [run 49471562068](https://github.com/FlareZ123/sniper/actions/runs/49471562068), exact head above, queued at publication. The 7-site K3 trial had nonseparated rates; the 9-site K4 trial also failed the finite gate at m=24 (partial diagnostic upper trace), so do not claim a street solution. Larger L11/L10, K4 trials are the next concrete witness search. An inconclusive gate is not a counterexample to the original conjecture.

Related distinct refinement: at visible occupancy b<=Cut retain a split hidden-tail count and the first q hidden chronological memberships, and aggregate the whole tail when b>Cut. Insertions preserve b or increase it, so no coarse state needs to produce a fine state. Crossing the cut simply forgets split data, taking scatter minima over all preimages. For a fixed spatial visible pattern, exact common completion in each hidden block is the minimum over its initial occupied run; the adaptive split never gives weaker pointwise raw bounds than the corresponding coarse split-free one-step board. Independent census and literal oracle on branch [c5ce305c](https://github.com/FlareZ123/sniper/commit/c5ce305c3f839e239161669cf0083973aa073aee), [run 49470064257](https://github.com/FlareZ123/sniper/actions/runs/49470064257). This is separate from the two-arrival formula.

## 5. Stronger implementation: one hidden hole, quadratic coefficient work, direct paired prefix

The main row theorem extends to G>=t+1. If u=G-1 there is exactly one hidden hole a; set b=G (the right-end sentinel). A visible oldest releases no hidden hole. In this case the row Phi(a,a)+D(b-a)^2 still holds, with the forced b=G; after parking at a there may be no hidden hole, represented by offset z=G. When the oldest is hidden before a, the formula Phi(a,c) is unchanged. For the oldest hidden after a, the product is (G-a)(c-a), with a+1<=c<=u. Its minimum is G-a, maximum (u-a)(u-a+1). The same three integer quadratic minima therefore suffice. This admits L=12 for t=10 and L=11 for t=11 at n=23, exactly the full board sizes of the ordinary shifted-grid attempt.

There is also a substantial algebraic speedup. Let U be the sorted visible vacancies of the frozen t-2 survivors, and use H as the tail sentinel. If w is the second oldest and x the oldest, the first visible holes are U minus {w,x}; after the first arrival y, x leaves and the second visible holes are U minus {w,y}. Consequently the second coefficients C_{w,y},D_{w,y} are independent of x. For each y first form the second row on U minus {y} (w hidden). Removing a visible hole w, with preceding hole p (score zero if absent), next hole j (sentinel L if none), changes C by
    (j-w)(F(y,p)-F(y,w)),
and changes D by F(y,p)-F(y,w) precisely when w was last. Thus all second affine rows take O(q^2) arithmetic for q=|U|+1. For fixed w, form Phi from all first holes U minus {w}. Removing a visible x makes the analogous one-gap changes to U0,V0, and, if x is last, to U1,V1. Their slopes are the corresponding C,D values. All predecessor pairs therefore require O(q^2) coefficient arithmetic instead of O(q^4) separate weighted sums; the same exact geometry minima apply. The optimized oracle compares every raw value to the original coefficient enumerator as well as to literal FIFO rows.

The large-board implementation stores only one full 16-bit score array. For each survivor chronology S of t-2 bits, all four possible newest-bit masks U=S+(newBits << (t-2)) form a disjoint input group, and all four oldest-bit masks P=(S<<2)+oldBits form its output group. Compute the four output vectors in scratch, swap them into the corresponding input slots of that group, and finally rotate the top two chronological bits to the bottom. No other group reads those input vectors. To evaluate the exact Collatz ratio, use a separate read-only pass at selected seeds (h=0,6..12, multiples of 3 after that, and the final seed); do not consult denominators after overwriting them. This avoids any full-size second board or disk snapshot. It also avoids repeated ratio passes at every seed.

For the prefix anchors, there is no need to allocate M1(v) as a full board. At a partial queue of length p<=t-2, two arrivals have no release before either parking attempt. With V the visible holes, their second visible set is V minus {y}, and the tail geometry is precisely the no-release quadratic Phi(a,a)+D(b-a)^2. For the odd final prefix at p=t-1, two arrivals first reach length t and then release the oldest. Freeze the t-2 survivors and reinsert that oldest w. It stays occupied through both parking attempts, so the two-step row is identical to the no-release formula with V=U minus {w}, hidden count h+1 if w is hidden and h otherwise. Use the same newest pair maps and one oldest insertion, taking minima over all preimages. This gives a direct two-arrival odd prefix without an intermediate full score array. All remaining prefix layers can likewise be paired; when one step remains, use the usual partial M1. Divide by n^2 (or n for the remaining single step) and floor in signed order at each block, so restoring the factor n^t or n^(t+1) gives conservative signed anchors. Taking one common completion over two prefix arrivals is a stronger raw relaxation than separate one-step minima.

Exact source blobs on [4732c5ad](https://github.com/FlareZ123/sniper/commit/4732c5ad0eae2e86a90429303b729f2ff130d8c2), branch ci/agent21:
- parking_two_step_fast_agent21.cpp: 040420b9f7b7cb2c4ed2239ea3bc61eeec265e0c
- parking_two_step_stream_agent21.cpp: be03c63ed50edb15ee23fe73cdf925cd9afb69dd
- verify_two_step_stream_agent21.py: e41988445b0ca70629768c7fc8d4177549229ebb
- [Hosted one-hole/stream/paired-prefix oracle and large pair](https://github.com/FlareZ123/sniper/actions/runs/49472534763), exact head above, queued at 05:38 UTC.

Local independent native oracles passed both signs on one-hole cases (n,t,L)=(9,4,4),(8,3,4),(9,2,6): literal full and partial FIFO rows, direct odd-prefix and no-departure pair minima, original vs optimized coefficient enumeration, raw exact rates, streamed vs ordinary rounded full transfer. The latter compares every encoded score, not only extrema. For the small L7 board, paired prefix anchors increased positive lower coefficients by about 1.0–1.4% at lengths 22–25 and reduced negative upper magnitudes by about 0.04–0.06% at lengths 23–26, but did not close the conjecture. The independent stream gate permits several different boards on each sign; each anchor can participate in the finite envelope, and separate permanent tails can be selected for each parity. No n23 closure until that gate passes.
