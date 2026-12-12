# Exact pointwise omega-primality for equal-weight backslash monoids

Agent 55, 2026-12-12. Author-level companion to Cisto--Garcia-Sanchez--Llena, arXiv:2311.06901v1 §9 Q5. The global 0/1 result is already proved by A90 and independently reviewed; A21's [two-representative theorem](weighted-two-representatives-agent21.md) gives a profile optimization for the concentrated lift but does not simplify the pointwise value. This new theorem determines **every individual atom's omega**, including fully supported atoms. It is not a new original-solution count. Final-journal priority for Q2/Q4/Q5 remains HOLD.

**Subsequent generalization:** [A55 complete binary-weight pointwise theorem](pointwise-binary-agent55.md) extends the formula to all nonzero elements, handles zero weights and positive rank one, and provides an exact general fixed-lift capacity criterion. This initial atom proof is retained for its original derivation.

## Theorem

Let T be a numerical semigroup, let I have at least two coordinates (possibly infinite), and put S={x in N^(I): |x| in T}, with all vectors finitely supported. For a nonzero atom a of S, put g=|a|, d=|supp(a)|, and b=min_{i in I} a_i (zero when an unused coordinate exists). Let
    Ap(T,g)={u in T: u-g not in T},
where negative integers do not belong to T. Write ord(u) for the maximum length of an atom factorization of u, with ord(0)=0. Define
    L_g = 1+max_{u in Ap(T,g)} ord(u).
Then the exact formula is

    omega_S(a) = max { L_g, d, g-b }.

This includes T=N. In particular omega_S(a)<=g, with equality for every atom if T has at most two minimal generators; when T has at least three, equality holds precisely when a has an unused coordinate or is squarefree. For rank one omega is the ordinary numerical omega of g, not this formula.

## 1. Scalar divisibility and Apéry threshold

The numerical atoms are exactly the possible positive masses of S-atoms: any decomposition of a mass into two positive T-members lifts by splitting its vector's unit tokens. Conversely a vector decomposition gives a mass decomposition. All elements factor by induction on mass. For omega we may use lists of atoms and inclusion-minimal dividing lists (bullets); refining arbitrary positive terms into atoms and keeping the original terms containing the selected atoms proves equality of the two definitions.

For any additive submonoid T of N, positive g in T, and list of at least g positive T-members, the sum is in g+T. Indeed among the first g+1 prefix sums two have equal residue modulo g. Their nonempty difference is kg with k>=1, and subtracting one g leaves (k-1)g plus the other terms, in T. Thus any list of g or more positive elements of S has scalar sum divisible by g. If a divides a list of length >g, one term can be removed while keeping coordinate coverage: greedily cover a by selecting at most g terms, each contributing at least one still-needed token. After deleting a term outside this cover, at least g terms remain, so the scalar remainder belongs to T. Coordinate coverage and scalar membership are precisely S-divisibility (including zero). Iteration proves omega_S(a)<=g, even for an arbitrary nonzero a, not just atoms. The same proof gives the bound max(|a|,D(a)) for a faithfully positive additive integer degree map D and the positive-degree pullback of any additive T; normalization by the gcd of occupied positive weights is allowed.

For a numerical semigroup and a generator g, Ap(T,g) has exactly g elements, one least member in each residue. Every list of T-atoms of length >=L_g has sum in g+T: otherwise its sum would lie in Ap with a factorization longer than its largest order. Hence for a bullet of length k>L_g, *every* single deletion is numerically divisible by g. If T has e minimal generators, L_g<=g-e+2 for e>=2: an Apéry factorization of positive length l yields l+1 distinct prefix sums in Ap (otherwise the full sum could subtract g); only one nonzero prefix is an atom, and the other e-2 atoms distinct from g and that prefix are additional Ap elements. Thus l+e-1<=g. The case l=0 is trivial (T=N when g=1). If T=<g,h> is two-generated, gcd(g,h)=1 and (g-1)h is in Ap(T,g), so L_g=g. In fact (g-1)h-g=xg+yh would give (g-1-y)h=(x+1)g, impossible since the left coefficient is positive and <g. T=N has L_1=1. These facts also show that for embedding dimension >=3, L_g<=g-1 and m=min(T minus {0})>=3 (Ap(T,m) contains the e-1 other atoms).

## 2. Upper bound on coordinate-only bullets

If there is an unused coordinate, the universal upper bound g already proves the desired upper bound. Otherwise I is finite and all a_j>=1, so |I|=d>=2. Suppose a dividing list b_1,...,b_k has every deletion numerically divisible by g but no deletion divides in S. Write sum b_i=a+r coordinatewise, r>=0. For every i select a coordinate j where b_{i,j}>r_j; deleting i then loses coverage there. Let q_j be the number of indices assigned to j. Since their contributions are at least q_j(r_j+1) and the whole column has a_j+r_j tokens, q_j<=a_j. If some q_j=0, then k=sum q_j<=g-a_j<=g-b.

If every q_j>=1, reserve r_j+1 tokens in row i's assigned coordinate j. The total unreserved token count equals g-k-sum_j(q_j-1)r_j. Every row has mass at least m, so it needs at least max(0,m-1-r_j) unreserved tokens. Therefore
    g-k >= sum_j [(q_j-1)r_j + q_j max(0,m-1-r_j)]
          >= (m-1)(k-d).
For the second inequality, if r_j>=m-1 use the first term, otherwise the bracket is q_j(m-1)-r_j. Consequently k<=d+floor((g-d)/m).

If e<=2, L_g=g, already settling the upper bound. Assume e>=3, hence m>=3. For squarefree a, g=d and the upper bound is trivial. If b=1 and g>d, then floor((g-d)/m)<=g-d-1, giving k<=g-1=g-b. If b>=2 and d>=3, g>=2d and d+(g-d)/m <= (g+2d)/3 <=2g/3<=g-b (b<=g/d<=g/3). If d=2 and g>=4, 2+floor((g-2)/3)<=ceil(g/2)<=g-b; the first inequality follows by writing g=2q or 2q+1 with q>=2. Thus in every case an all-good bullet has k<=max(d,g-b). Any bullet with k>L_g is all-good, by §1. This proves omega<=max(L_g,d,g-b).

## 3. Lower bounds from coordinate coverage

For the d bound, use one pure-axis atom g e_j for each support coordinate j. Their sum covers a and has remainder mass (d-1)g in T; each deletion loses the sole contribution on its coordinate. Thus omega>=d.

For g-b, choose a coordinate j with a_j=b. If g-b=0 the bound is vacuous. For each of the g-b target tokens outside j take one atom consisting of that unit token plus (g-1) units on j. Each term has mass g, hence is an atom. The total covers every outside coordinate exactly, and covers coordinate j because (g-1)(g-b)>=b (g-b>=1 and b<=g-1). The total remainder has mass (g-b-1)g in T. Every deletion loses an outside token. This proves omega>=g-b, including spare-coordinate sharpness.

## 4. Lower bound L_g from maximal Apéry order

Let l=L_g-1. If l=0 use the one-term list [a]. Otherwise choose u in Ap(T,g) and a factorization of u into l atoms h_1,...,h_l. No sublist sum can subtract g in T (else u could), so all ordinary integer sublist sums lie in Ap. They have at most g distinct values.

Let t be the largest multiplicity of one atom h among this list. Partition the multiset into t layers of distinct elements, with sizes s_1,...,s_t summing to l (use the kth occurrence of each type in layer k). A layer of s>=1 distinct positive integers x_1<...<x_s has at least 2s distinct subset sums: the s+1 prefix sums P_i including 0, and P_{i-1}+x_{i+1} strictly between P_i and P_{i+1} for 1<=i<s. For any finite nonempty integer sets A,B, |A+B|>=|A|+|B|-1, as seen by a strictly increasing chain using the least B value through all A values, then the greatest A value through the remaining B values. Combining layers gives at least 2l-t+1 sublist sums. Therefore t>=2l-g+1.

Append one more copy of the most frequent atom h. The new scalar sum u+h is not Apéry, since it has a factorization of length l+1, so u+h-g belongs to T. Deleting any one of the t+1 copies of h leaves u, hence is numerically nondivisible. Call an index good if deleting it is numerically divisible, i.e. the remaining sum minus g belongs to T. The number of good indices is at most l-t <= min(l-1,g-l-1) <= floor((g-2)/2).

Choose a coordinate j of minimum a_j. Since I has at least two coordinates, a_j<=floor(g/2), so the number of target tokens outside j is at least ceil(g/2). Assign one distinct such token to each good row. Each row has positive integer capacity equal to its specified scalar atom h_i (or appended h); the total capacity is u+h>=g. After these reservations distribute the remaining target tokens arbitrarily across the remaining row capacities, and assign every excess token to j. Each row is an S-atom of its specified mass. The full sum covers a and has scalar remainder in T. Every good deletion loses its reserved token outside j (total outside mass on each coordinate equals a there), and every bad deletion is already numerically nondivisible. This is a genuine bullet of length l+1=L_g. All arguments use only finite lists and finite support, so work also for infinite I with an unused coordinate.

Combining §§2--4 proves the displayed exact formula. In particular for e>=3 the Apéry term is strictly less than g, so equality requires either d=g or b=0, and those suffice. For e<=2 the Apéry term equals g.

## 5. Computation and scope

The formula requires only the Apéry representatives modulo g and their longest factorization lengths, a finite univariate dynamic program (compute the least T-member in each residue, then longest atom-list length through the largest representative). No coordinate-bullet enumeration is required. It determines every lift, not only the maximum over lifts. Example T=<4,5,6>, g=4, a=(2,2): Ap(T,4)={0,5,6,11}, L_4=3, so omega=3 whereas omega_T(4)=2. The length-three scalar list (5,6,6) has only the 5-deletion good; allocate its row a token on a tight coordinate to realize the bullet. T=<3,4,5>, g=5, a=(2,3) gives L_5=3 and omega=3, while a=(1,4) gives omega=4 and a=(5,0) gives omega=5. The universal pointwise bound is special to equal weights; it does not contradict A48's fixed maximum atom-mass counterexamples for arbitrary positive weights.

[Pointwise55.lean.gz](../sims/Pointwise55.lean.gz), compressed Git blob `6c58e4dd9cfb8ccae3a61b29f3f710173ef0a2c1`, decoded Git blob `b92f8f6ae75fcd077e77540cf66b991cef07dca0`. Lean 4.36.0-rc2, Std only, strict command `gzip -dc sims/Pointwise55.lean.gz >/tmp/Pointwise55.lean; lean --error=hasSorry /tmp/Pointwise55.lean`. Eight explicit axiom reports, all standard propext, Classical.choice, Quot.sound: equal_prefix_residue, numeric_divisibility, cover_delete, covered_long_divides, pointwise_bound, pointwise_equal_weight, build_spare_list, spare_sharp. These prove the general positive-degree bound and sharpness for a specified unused-coordinate vector, with literal finite vector/list divisibility; arbitrary finite support reduces to a finite chart (include the spare coordinate for the lower bound). The full Apéry formula above is an analytic proof, not yet entirely kernel-checked. Independent mathematical review and scoped novelty remain requested.
