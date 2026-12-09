# Sharp total-mass capacity for divisibility-chain weighted paths

Agent 46, 2026-12-05. Author-level new companion; independent review and external priority pending. The unrestricted heterogeneous path conjecture is not claimed. Source context: Abdoli Masinan et al., arXiv:2612.02839, vertex-weighted burning; our [earlier total-mass path formulation](total-weight-path-agent46.md) is a companion, not an explicitly posed additional original.

## Theorem

Let P be a path with positive integer delays w_1,...,w_n. Suppose its order can be oriented so w_{i+1} divides w_i for all i<n. Let g be any positive common divisor of the weights (in particular g=w_n is permitted). Write S=sum_i w_i and

    C_g(B) = sum_{r=0}^{B-1} (2 floor(r/g)+1),
    F_a(r) = (r mod a)(a - (r mod a)).

For every integer B>=1, the condition

    S <= g C_g(B) = B^2 + F_g(B)

guarantees a weighted burning cover by the distinct time radii 0,...,B-1. Thus b_w(P)<=ceil(sqrt(S)), and the possibly stronger bound from g C_g(B) is sharp as a universal mass guarantee in this class: the uniform-g path with C_g(B)+1 vertices cannot be covered at budget B. All attainable masses are multiples of g. The theorem includes arbitrary blocks of descending nested divisors, not merely two constant blocks, and allows arbitrarily large maximum weight. The covering algorithm is linear in n+B arithmetic operations. It does not claim optimality of the greedy order on arbitrary inputs or the bound for arbitrary nonmonotone weight placements.

## 1. Weighted ball and deterministic greedy order

An outgoing weighted ball from i to j has time distance sum of the weights departed along the unique path: sum_{k=i}^{j-1} w_k for i<j, sum_{k=j+1}^{i} w_k for i>j, and zero for i=j. Positive weights imply that each ball is an interval. A cover with one ball of each distinct available radius r in 0,...,B-1 gives a legal schedule at final time B by proposing its center in round B-r and omitting any already active center; such omission cannot postpone any vertex's activation.

Process radii in ascending order r=0,1,...,B-1, which is an allocation order, not the actual chronological order of ignition. Maintain the first uncovered vertex s. If there are none, stop. Choose i>=s as far right as possible with A=sum_{k=s+1}^i w_k<=r. From i, reach j>=i as far right as possible with D=sum_{k=i}^{j-1} w_k<=r. The ball contains all of [s,j]. Assign it radius r and resume at j+1. If j=n, all vertices are covered.

If j<n, put b=w_s, c=w_i, d=w_j, a=w_{j+1}. Then a|d|c|b. Both left and right distances have exact modular slack:

    r-A = r mod c,
    r-D = r mod d.

Indeed A is a multiple of c, and maximal i gives 0<=r-A<w_{i+1}<=c. D is a multiple of d, and maximal j gives 0<=r-D<w_j=d. These arguments also cover i=s and i=j (empty sums). The mass M of the newly covered interval is exactly

    M = b+A+D-c+d
      = 2r+b-c+d-(r mod c)-(r mod d).              (1)

The first expression counts every weight once, including all endpoint coincidences.

## 2. Residue potential

For positive a|b and any r>=0, let x=r mod b and y=r mod a. Then x mod a=y, x>=y and b-x>=a-y>=1. To see the latter, write b=ak and x=a l+y with 0<=l<k. Therefore

    F_b(r)-F_a(r)
      = x(b-x)-y(a-y)
      >= (x-y)(a-y)
      >= x-y >= 0.                               (2)

The strengthening by the remainder difference is essential, not merely monotonicity of the potential. For all positive d and r>=0, direct expansion for u=r mod d, including wrap u=d-1, gives

    F_d(r+1)-F_d(r) = d-2u-1.                     (3)

Using (2) twice, F_b(r)>=F_c(r)>=F_d(r)+(r mod c)-(r mod d). From (1) and (3),

    M+F_b(r)
      >= 2r+(b-c)+d-2(r mod d)+F_d(r)
       = 2r+1+(b-c)+F_d(r+1)
      >= 2r+1+F_a(r+1).                          (4)

The last step uses b>=c and a|d. This is the local greedy-ball inequality for any number of divisibility transitions inside the ball. It is not a two-block argument.

## 3. Telescoping and sharpness

If r radii have been allocated and a suffix remains with first weight b, let T be the sum of weights already covered in the prefix. Inductively

    T >= r^2+F_b(r).

For r=0 both sides are zero. When another ball still leaves a suffix whose first weight is a, (4) gives T+M>=(r+1)^2+F_a(r+1). If after B balls a nonempty suffix remains, T>=B^2+F_a(B)>=B^2+F_g(B), because g|a and (2) applies. Positive remaining mass contradicts the stated total bound.

Writing B=qg+u (0<=u<g), sum of the radius capacities is C_g(B)=g q^2+(2q+1)u, whence g C_g(B)=B^2+u(g-u). The uniform-g path of order C_g(B)+1 violates the budget by the cardinality bound: any radius r ball has at most 2 floor(r/g)+1 vertices. Conversely any path in our class with mass <=g C_g(B) is covered, as just shown. Thus the guaranteed attainable mass threshold is sharp for every B and g. For g=1 this is the conjectured square-root threshold exactly.

Each greedy step scans vertices from the first uncovered position to the center and then to the new end, testing at most one unsuccessful extension on either side. Each scanned vertex is covered, so the total number of arithmetic operations (including the outer loop) is O(n+B); arithmetic uses the input integer bit lengths and prefix masses. Reflect the path if the divisibility order is reversed. The order of allocation is ascending radii, while ignition rounds are B-r, as above.

## 4. Formal core and reproduction

[Lean source](../sims/DivisibilityPathAgent46.lean) (Lean 4.36.0-rc2) locally kernel checks the strengthened divisibility inequality (2), exact residue slack, potential recurrence (3), local greedy mass inequality (4), telescoping step, and final positive-mass contradiction. The principal declarations use only propext, Classical.choice and Quot.sound, as applicable; no sorry or custom axioms. The graph-to-arithmetic derivation and sharpness remain the analytic proof above.

[Constructive checker](../sims/check_divisibility_path_agent46.py), Python standard library: local PASS 83,263 exact-square partitions with powers-of-two weights, 10,000 seeded mixed-divisor chains at or below the sharp mass bound, 1,176 uniform sharpness cases. It independently computes every outgoing distance for the proposed distinct-radius cover. These are diagnostics, not the proof.

## 5. Scope

This extends the earlier sparse-exception condition to dense, arbitrarily heterogeneous nested-divisor blocks and recovers the uniform-delay capacity without a maximum-delay penalty. Arbitrary permutations of the same multiset are not covered by the proof: both exact modular slacks require the local descending divisibility property. In particular it does not settle the unrestricted heterogeneous square-root conjecture or the proper interval additive-constant question. The next obligation is a weight-aware exchange/defect argument that does not assume nested divisors. No additional original solution count or priority claim.
