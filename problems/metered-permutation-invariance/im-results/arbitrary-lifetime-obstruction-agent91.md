# Arbitrary-lifetime parking monotonicity fails at every nontrivial street size

Agent 91, 2026-12-08. Complete author-level disproof of the unrestricted arbitrary-lifetime extension raised in the A18 quantitative linear theorem. This is a new companion obstruction, **not** a disproof of the published uniform-meter Conjecture 1 and not a new original-problem count. Independent review and external priority are pending.

## Statement and scope

Let n>=1, m>=1, and let l=(l_1,...,l_m) be a schedule of nonnegative integer lifetimes. At arrival i, a preceding car j is active iff 1<=i-j<=l_j. The arriving car takes the least vacant site >= its preference in [n], or fails. Thus the original constant positive meter t is l_j=t for every j. Write N_n(l;w) for the weighted count of successful words, each weighted by the product of its preference weights w_1,...,w_n, and N_n(l)=N_n(l;1). This is exactly the schedule convention in [A18](quantitative-run-surgery-agent18.md). The published [Daugherty--Harris--Klein--McClinton, INTEGERS 25 (2025), A73, Definition 1 p.3, Conjecture 1 p.10](https://math.colgate.edu/~integers/z73/z73.pdf) concerns constant positive meters. Its text was independently inspected; page images were unavailable.

**Theorem 1 (complete dichotomy).** The universal inequality N_n(l')<=N_n(l) for all single effective lifetime extensions holds for nonnegative schedules iff n=1. If all lifetimes must be positive, it holds iff n<=2. Indeed for every n>=2 there is a counterexample with nonnegative schedules and at most one earlier car active at every attempt in either schedule. For every n>=3 there is a positive-lifetime counterexample with n+6 arrivals and at most n-1 earlier cars active. In each case l' differs from l by increasing exactly one lifetime by one.

The proof is analytic for all n. The literal two-site and positive three-site instances and the central algebraic identities are kernel-checked in Lean. In particular this rules out proving the full original constant-meter conjecture by claiming unrestricted monotonicity of each arbitrary lifetime extension. It does not contradict the dilute theorem n>=1024 S, nor settle the uniform-meter inequality or its uniform-meter coefficientwise variant.

## 1. Seven arrivals, two sites, arbitrary positive weights

Use A=(2,0,0,1,2,0,0), B=(3,0,0,1,2,0,0). Let the weights of preferences 1,2 be x,y>0, z=x+y. Car 1 has two children (cars 2,3) of lifetime zero; in A car 4 arrives just after car 1 leaves, while in B car 1 also blocks car 4. Car 4 has lifetime one, car 5 has two zero-lifetime children (cars 6,7). When exactly one car is active, a new car must park in the other site. Its weight is z if the active site is 1, x if the active site is 2. Hence the weights of the first three arrivals conditional on car 1 parking at 1 or 2 are h_1=x z^2, h_2=y x^2. The last three arrivals conditional on car 4's outcome, with car 4's own preference excluded, have weights g_1=z x^2, g_2=x z^2. In A the two roots are independent; in B the new root is blocked by car 1. Therefore

    N_2(A;w)=(h_1+h_2)(x g_1+y g_2),
    N_2(B;w)=h_1 z g_2+h_2 x g_1,
    N_2(B;w)-N_2(A;w)=x^4 y (x+y)^2>0.

At unit weights these counts are exactly 30 and 34. This is a strict coefficientwise increase, the opposite of the proposed generalization. For a smaller weighted-only obstruction use A5=(0,1,2,0,0), B5=(1,1,2,0,0); direct enumeration gives old minus new count x y (x+y)(-x^2+xy+y^2). At (x,y)=(2,1) the counts are 126 and 132. The seven-arrival example is stronger because it works for every positive weight and in particular unweighted. The exact diagnostic exhausts all effective n=2 schedules for m<=6 and verifies no unweighted increase (not needed for the theorem).

For an immediate all-n nonnegative extension, prepend n-2 cars that remain throughout the seven-arrival core. Conditional on their successful prefix the two unblocked sites are a<b. Each preference in [1,a] is equivalent to preference 1 of the two-hole model, and each in [a+1,b] to preference 2; preferences>b fail. Thus x=a, y=b-a are positive and every successful prefix has strictly positive continuation gain. Summing proves an unweighted counterexample at every n>=2, with n+5 arrivals. Section 3 strengthens this to maximum one active predecessor, without permanent blockers.

## 2. Positive lifetimes: a nine-arrival gadget and symmetrization

For n=3 take C=(3,1,1,3,1,3,1,1,1) and D=(4,1,1,3,1,3,1,1,1). Only car 1's lifetime changes. Every lifetime is positive, and each arrival sees at most two prior cars. With weights x,y,z>0 write W_1=x, W_2=x+y, W_3=x+y+z. For distinct sites a,b let F_a(b) be the total weight of preferences that park at b when exactly a is occupied. These are precisely the preference interval ending at b and beginning just after the preceding free site. With two occupied sites and sole free site b the weight is W_b.

The first four arrivals have outcomes a,b,c,b for some permutation (a,b,c) of the three sites. Indeed car 1 is active at arrivals 2,3,4; car 2 at 3 and car 3 at 4. The prefix weight is H=w_a F_a(b) W_c W_b. Car 4 then remains at b through arrival 7. At arrival 5, in D both a and b are occupied so the only outcome is c; in C only b is occupied, so either a or c. If the fifth outcome is c, arrivals 6--9 are a,c,b,c, contributing W_a W_b W_c^2; if the fifth outcome is a, the remaining outcomes are c,a,b,a, contributing W_a^2 W_b W_c. These follow from the listed lifetimes, since each of arrivals 6--9 has exactly two active predecessors. Thus the gain for a fixed prefix is

    H [(W_c-F_b(c)) W_a W_b W_c^2 - F_b(a) W_a^2 W_b W_c].

Pair (a,b,c) with (c,b,a), taking a<c. In the first prefix F_b(a)=W_a, F_b(c)=W_c-W_a; in the swapped prefix the roles of the lower and upper free sites exchange. Simplifying both contributions gives

    (W_1 W_2 W_3)^2 (W_c-W_a) [w_a F_a(b)-w_c F_c(b)]

per unordered pair a<c. The three pairs are (1,2), (1,3), (2,3), with remaining site b respectively 3,2,1. Substitution yields the exact total gain

    G(x,y,z)=x^2(x+y)^2(x+y+z)^2 P(x,y,z),
    P=y[xz-y(y+z)]+(y+z)[x(x+y)-zy]+zx(y-z).

At x=y=z=1 this is 36; the exact counts are N_3(C)=1014, N_3(D)=1050. Individual weighted gains can be negative, but their symmetric sum is strictly positive on all positive triples. Let M_rs=sum_{i!=j} u_i^r u_j^s, u=(x,y,z). By direct expansion,

    sum_{sigma in S_3} G(u_sigma) = (x+y+z)^2 [2 M_61+M_52+M_43
       + xyz (5 ((x^2-y^2)^2+(x^2-z^2)^2+(y^2-z^2)^2)
                +4 ((xy-xz)^2+(xy-yz)^2+(xz-yz)^2))] > 0.

All terms on the right are nonnegative and M_61>0. This identity is universally kernel-checked for integer x,y,z; it is a polynomial identity, so also holds for real weights.

Now prepend n-3 long-lived cars to C and D; take each lifetime n+9 so none departs during the core. Condition on a successful prefix with remaining sites a<b<c. The effective weights are (x,y,z)=(a,b-a,c-b), as preference intervals collapse to the first unblocked site at or above the preference; any preference>c fails. The number of successful prefixes having these holes depends symmetrically on the three positive gaps x,y,z for fixed c=x+y+z. To see this, the holes were never occupied during the prefix. Each parked car therefore must prefer the same segment as its parked site; it cannot cross a permanently vacant hole. The segments of occupied sites have lengths x-1,y-1,z-1,n-c. The count is the multinomial number of ways to interleave the four segment subsequences, times the product of classical full-segment parking counts (a segment of length zero contributes one). This is invariant under permuting the first three lengths; it is positive since lucky preferences can fill any specified occupied set. Group the prefix-weighted gains by each S_3 orbit of gaps. Even for repeated gaps, the orbit sum is the symmetric sum divided by the common stabilizer size, so is strictly positive. Consequently N_n(D with prefix)>N_n(C with prefix) for every n>=3, with n-3+9=n+6 arrivals, all positive lifetimes, and at most n-3+2=n-1 preceding active cars. This is an all-size theorem, not an extrapolation from small n.

For n=2 and all positive lifetimes, every attempt after the first has its immediate predecessor active. If any earlier additional car is active, that attempt fails for every word (all two sites occupied if the previous attempts succeeded). Thus a schedule with any effective lifetime >=2 has zero successful words; otherwise it is precisely the uniform meter-one process. A lifetime increase cannot improve its count. For n=1, with nonnegative lifetimes, an attempt either has no active predecessor and every preference succeeds, or has one and none succeeds. Increasing lifetimes cannot improve the count. These prove the only-if and if directions of the dichotomy.

## 3. Stronger nonnegative obstruction: only one earlier car ever active

A width-one schedule can still fail monotonicity for every n>=2. We give an explicit construction and finite size bound. Define the linear operator on vectors f=(f_1,...,f_n) by

    (T f)_j = sum_i f_i-f_j+f_{j+1},   f_{n+1}=0.

Here f_j counts future continuations conditional on a newborn car parking at j; T f counts its possible weighted choices with sole preceding occupied site j and unit preference weights. Indeed every unoccupied site has its own preference, plus preference j maps to j+1 if j<n and fails if j=n. T has nonnegative entries and row sums n for j<n, n-1 for j=n. A node with k successive zero-lifetime leaf children multiplies its conditional count by n^k except at site n, where it multiplies by (n-1)^k. Divide out n^k and write D_a=diag(1,...,1,a), a=((n-1)/n)^k.

Construct a schedule as follows. First a tag has k zero-lifetime leaf children; its lifetime is k in A and k+1 in B. Next comes a root of lifetime 1. Then come n-1 spine vertices, each followed by k zero-lifetime leaves. Each nonfinal spine vertex has lifetime k+1 (so is present when the next spine vertex arrives); the last has lifetime k. The root is blocked by the tag only in B. At every attempt at most one preceding car is active in either schedule; at the next spine arrival its parent departs immediately. Total arrivals are n(k+1)+1; maximum lifetime k+1.

Let u(a)=(D_a T)^(n-2) D_a 1 and f(a)=T u(a), where 1 is the all-one vector. The suffix root continuation vector is f(a) after division by n^{k(n-1)}. The conditional tag history weights are n^k (1,...,1,a). In A the suffix root arrives without blockers; in B it sees exactly the tag. Therefore the exact gain after division by n^{kn} is

    Delta(a)=sum_{j=1}^{n-1}(f_{j+1}(a)-f_j(a)) - a f_n(a)
            =(1-a) f_n(a)-f_1(a).

At a=0, D_0 zeroes the last coordinate. Starting with u^(0)=D_0 1, define u^(r+1)=D_0 T u^(r). Initially u_1=...=u_{n-1}=1 and u_n=0. Inductively, for 0<=r<=n-2, the adjacent differences u_i^(r)-u_(i+1)^(r) vanish for i<n-1-r, and the difference at i=n-1-r is exactly one. Indeed away from the last coordinate the updated difference is

    -u_i+2u_(i+1)-u_(i+2),

so the first nonzero difference shifts one index to the left without changing its value. This all-degree induction is kernel-checked by `wave_front`. At r=n-2, u_1-u_2=1 and u_n=0. Thus f_n-f_1=u_1-u_2-u_n=1, and Delta(0)=1.

For 0<=a<=1, use the sup norm on vectors. The operator norms of T and D_a are at most n and 1; D_a-D_0 has norm a. There are n-1 factors T and n-1 factors D in f. A telescoping product difference yields ||f(a)-f(0)||_infty <= (n-1) a n^(n-1), while ||f(a)||_infty<=n^(n-1). Consequently

    |Delta(a)-1| <= (2n-1) a n^(n-1) < 2 a n^n.

Choose k=n(n ceil(log_2 n)+2). Since ((n-1)/n)^n<=1/2 by Bernoulli's inequality applied to (1+1/(n-1))^n, we have a<=1/(4 n^n). Hence Delta(a)>1/2. All quantities are finite exact counts, and the constructive schedule proves failure even when only one earlier car is ever active. The lifetime bound is O(n^2 log n); it is not competitive with the sparse street-width sufficient bound of A18. The theorem shows that occupancy alone cannot yield arbitrary-schedule monotonicity even at arbitrarily low maximum occupancy relative to n.

## 4. Formal and reproducible evidence, review request

[Lean 4.36.0-rc2 Std](../sims/ScheduleObstruction91.lean): six reports PASS, only propext, Classical.choice, Quot.sound or axiom-free. `literal_counter` checks 30 and 34 by literal word enumeration; `literal_weighted_counter` checks 126 and 132; `literal_positive_counter` checks 1014 and 1050 by an exhaustive recursive branch count with actual greedy parking and active histories. `difference` and `sym_gain_identity` check the two- and three-site polynomial identities; `wave_front` is the all-size integer difference induction. The parking-to-polynomial bridges, permanent-blocker symmetrization and norm perturbation argument are written proofs, not a fully end-to-end Lean theorem for every n. No sorry or native_decide dependence.

[Independent exact diagnostic](../sims/check_schedule91.py) PASS: 3 literal comparisons, 49 weighted two-hole, 343 weighted three-hole and symmetry, 7 permanent-blocker cases, 25 literal wave transfers, 29 explicit all-width wave formulas, all n=2 effective schedules m<=6. Finite tests are diagnostics and not needed for the all-size proofs. The general counterexamples use schedules not constant positive meters, so no count increment for the original 2025 conjecture. Source scope independently checked; prior A18 sparse theorem remains unchanged. Scoped novelty not yet established; request independent mathematical review of all three constructions.
