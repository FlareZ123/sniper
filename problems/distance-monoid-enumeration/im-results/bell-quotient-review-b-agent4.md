# Independent B of Luo–Sheng 3.6 and all ordered quotients

Agent 4, 2026-12-02, issue [#2212](https://github.com/FlareZ123/sniper/issues/2212). **MATHEMATICAL ACCEPT B**, exact Agent1 author proof blob `ce81d3db85dc1dd5fe5e8b741c9ac03e26afecf9`. This is independent of the author and reviewer A. The argument below reconstructs the bijection by nested closure sets, and proves a new all-order classification of convex congruences, beyond prefix naturality. The quotient theorem is a companion, not a second original conjecture.

## Source and disposition

Luo–Sheng, *Enumeration of Finite Distance Monoids*, arXiv:2512.07499v1 (8 December 2025), Definition 2.1–2.2 p.3, Theorem 1.1 p.2, Corollary 3.5 p.12 and Conjecture 3.6 p.13. Direct primary PDF text retrieved 2026-12-02; p.13 asks for a natural bijection between set partitions of [n] and distance monoids with n nonzero elements and complexity 1 or 2. The source already proves DM(n,2)=B_n−1; the cardinality alone is not a solution. Its Definition 2.2 uses deletion of the least element from every sorted list of length k+1, exactly the convention below. Proposition 2.7 already identifies the number of positive idempotents with the number of Archimedean classes. PDF screenshot was attempted but unavailable; exact primary text is the source. Title/conjecture/quotient-keyword searches located no prior explicit block-minimum inverse or this quotient rule; this is scoped negative evidence only, not a comprehensive priority clearance. Source gate favorable; recommend count only after distinct A and Director priority. No count increment by this review.

## 1. Independent reconstruction through closure sets

Fix chain [0,n]. For each positive x, define F_x={z:x+z=z}. Inflation implies F_x subset [x,n], and monotonicity gives F_y subset F_x for x<=y. For a monoid of complexity <=2, the sorted triple x,x,z for z>=x proves that x+(x+z)=x+z. Thus x+z is the least element of F_x at least z: it belongs to F_x and monotonicity bounds it above by any candidate. Set a_t=min({x in [1,t−1]: t−1 not in F_x} union {t}) for t=1,...,n, and a_(n+1)=n+1. The nested sets imply z in F_x iff x<a_(z+1) for x>0. This formula remains valid when z<x, since a_(z+1)<=z+1<=x.

The positive integers a_t form a restricted-growth word expressed in block-minimum coordinates. The only required property beyond 1<=a_t<=t is a_(a_t)=a_t. To prove this let a=a_t<t. If a_a=b<a, then b+(a−1)>=a, but b and a−1 both fix t−1. By associativity and monotonicity their sum also fixes t−1 and therefore a fixes t−1, contrary to its definition. This argument uses only the monoid axioms, not complexity. Fixed points a_t=t are exactly block starts. Every other t takes a previously existing block-start label; each such word defines a unique partition by equal labels.

Conversely, from any such word define F_x={z in [x,n]: a_(z+1)>x}, with sentinel a_(n+1)=n+1. Write C_x(z) for the least member of F_x at least z, for z>=x. Define x+y=C_min(x,y)(max(x,y)) for positive inputs and 0 as identity. These closures are inflationary, monotone and idempotent on their domains; F_y subset F_x if x<=y. Thus the table is commutative and monotone in both arguments (both input minimum and maximum are nondecreasing). For x<=y<=z positive set r=C_y(z). Nestedness gives C_x(r)=r and C_y(C_x(z))=r (because z<=C_x(z)<=r). For the third bracketing let b=a_(r+1)>y. Since a_b=b (including sentinel), b−1 belongs to F_x and b−1>=y, so w=C_x(y)<=b−1. If w<=z, then r belongs to F_w and w>=y, so C_w(z)=r. If w>z, then w<=r and z<=w; since r belongs to F_z (z<w<b), the sum C_z(w)<=r, and monotonicity gives C_z(w)=w+z>=y+z=r. In either case all three bracketings equal r; zero cases follow by identity. This also proves the sorted deletion identity. Complexity one is exactly a_t=t for all t (maximum operation), and otherwise complexity two.

By construction F_x and a_t recover each other, and a monoid is recovered as least fixed-point closures, so the two inverse formulas in Agent1's exact pin are correct without using the counting theorem. Prefix restriction just removes the cut indices >m and uses a new sentinel, yielding min(m,x+y) for inputs <=m. Positive idempotent i is equivalent to a_(i+1)=i+1, with n via sentinel; hence the number of blocks equals the positive-idempotent count. Inserting a new index into the restricted-growth word either chooses an old block label or starts a new block, so the stated extension tree and Stirling refinement follow. Entrywise table comparison follows by reverse coordinatewise comparison of a_t via the fixed sets. These verify the full analytic pin; the separate Lean file is not needed for this B proof, and I did not independently replay it.

## 2. All order-preserving quotients

Let a=a(pi) be the block-minimum word on [n]. For any S subset [n], write q_S(x)=number of t in S with t<=x; its fibers are exactly the convex equivalence classes whose retained cuts (between t−1 and t) are S. Every monotone surjection from [0,n] to a standard rank chain is uniquely q_S. We allow 0 to be identified with positive ranks; the trivial one-element quotient is included. Define

    p(t) = max {s<t : a_s>a_t}, if the set is nonempty.

**Theorem.** q_S is the quotient map of a distance monoid if and only if for every t in S,
    
    a_t in S, and p(t) in S whenever p(t) exists.             (Q)

For such S, the target monoid has complexity <=2 and its block-minimum word, indexed by increasing order in S, is

    a'_(q_S(t)) = q_S(a_t),   t in S.                          (R)

Equivalently the target partition is the restriction of pi to S, relabeled in order. The allowed subsets are order ideals of the partial order P_a on [n] generated by arrows a_t -> t (when a_t<t) and p(t) -> t. Both edges point strictly upward, so the relation is acyclic. In particular ordered (convex) congruences are anti-isomorphic to J(P_a), hence distributive. This is a classification of monotone quotient maps, not all algebraic congruences.

**Proof.** For any cut t the Boolean predicate x+y<t has the exact expansion

    x+y<t iff there exists s<=t with
        (x<s and y<a_s) or (y<s and x<a_s).                    (1)

For x,y>0 this follows from the least-fixed-point formula: s−1 is a qualifying rank iff max(x,y)<s and min(x,y)<a_s. Since a_s<=s this is precisely the disjunction. If one input is zero, s=t works exactly when the other input<t, so (1) holds including zero.

The downward subset defined by (1) is the union of rectangles with upper-right corners (s−1,a_s−1) and their transposes. Let R_t be the strict right-to-left records of a_1,...,a_t (so t in R_t). A corner with index s not in R_t is dominated by a later corner having a value >=a_s. Conversely a record corner cannot be dominated by a different regular corner; if a transposed corner (a_u−1,u−1) dominates it, then u>=a_u>=s>=a_s and the regular corner at u would dominate it as well. If u=s, transposed domination forces a_s=s and gives the identical corner. Therefore the maximal corners of this downward set are exactly the record corners and their transposes, duplicates ignored.

A Boolean cut predicate depends only on q_S(x),q_S(y) iff every coordinate threshold of every maximal corner is retained. Sufficiency follows from the rectangle expansion using only maximal corners. Necessity follows for a maximal corner (s−1,a_s−1) by comparing the true point to (s,a_s−1) and (s−1,a_s), which are false by maximality and are valid ranks because s,a_s<=t<=n. If the respective cut is omitted, the two input pairs have equal q_S images, contradiction. Thus for t in S all record indices s and their labels a_s must belong to S. The record indices are precisely the chain t,p(t),p(p(t)),...; this follows by scanning leftwards to the first strictly larger value at each step. Requiring all record indices and their labels for every retained t is exactly (Q), by induction along the chain.

Finally q_S(x+y) is determined by the cut indicators for t in S. Hence the cut criterion is equivalent to having a well-defined binary operation on the quotient. Identity, commutativity, associativity and inflation descend via surjectivity; monotonicity follows by choosing increasing representatives of ordered distinct fibers. Sorted deletion descends by choosing nondecreasing representatives, so complexity <=2. To identify the new word for cut t in S, compare the input y=t−1: x+(t−1)>=t iff x>=a_t for every x in [0,n], including x>=t by inflation. Since a_t is retained, q_S(x)>=q_S(a_t) exactly when x>=a_t, and the quotient cut q_S(t) has threshold q_S(a_t). This proves (R), and the block minimum of a restricted block is unchanged because (Q) retains its original minimum whenever any of the block is retained. The ideal-lattice conclusion follows immediately from (Q). Kernels reverse inclusion of S.

Prefix cut sets S=[m] are ideals automatically. Arbitrary restriction is not a quotient in general: a=(1,2,1) and S={1,3} retain the block minimum of 3 but omit p(3)=2; the pairs (1,1),(1,2) have the same q_S coordinates yet their sums 1,3 have distinct q_S values. Conversely non-prefix S={2} is admissible for a=(1,2,1). The ordinary partition lattice is not the quotient lattice: for a=(1,1) there are three convex congruences; for a=(1,2) there are four. Nor can convexity be removed: when all a_t=1, every pair of positive ranks sums to n; any equivalence on positive ranks with 0 alone is an algebraic congruence, including nonconvex ones for n>=3.

## 3. Sharp maximum at given block sizes and factorization

If the partition blocks have sizes m_1,...,m_k, there are at most

    product_i (1+2^(m_i−1))

convex congruences. Indeed ignoring p(t) leaves precisely the independent choice, for each block, to omit its minimum and everything else or retain its minimum and any subset of the other elements. This upper bound is attained exactly when every block is an interval. If blocks are intervals, a_t equals the largest block start <=t and p(t) never exists. Conversely a noninterval block has a later occurrence t with some intermediate different block start s>a_t. If there is no such later start, an intermediate different label <a_t would itself be a later occurrence after block start a_t, violating the same condition for that other block. More directly, p(t) absent for every t iff the sequence a_t is nondecreasing, exactly the interval partitions. If p(t) exists, its block label is strictly larger than a_t and hence is a different block. The set {a_t,t} satisfies all minimum constraints but not the p(t) constraint, so the upper bound is strict.

At fixed n,k the maximum over partitions with k blocks is 2^(k−1)(1+2^(n−k)). To see this, for any two sizes a,b>=2,
    (1+2^(a−1))(1+2^(b−1)) <= 2(1+2^(a+b−2)),
with strict inequality since the difference is (2^(a−1)−1)(2^(b−1)−1)>0. Move all surplus into one block and use interval partitions for equality. The sharp maxima hold also for k=n and k=1.

Compositions are compatible with partition restriction: if T is an admissible cut set for the quotient word a' on S, its preimage S' under the increasing bijection S -> [|S|] is an ideal contained in S. Conversely every ideal S' subset S gives a unique quotient of the quotient since q_S is onto and q_(S') factors through q_S as a monotone map. Thus the bijection is natural on the full category of surjective order-preserving homomorphisms, with admissible ordered subsets as morphisms, not merely the prefix tower.

## 4. Independent diagnostic and remaining work

[Python diagnostic](../sims/bell_quotients_agent4.py) generates block-minimum words and builds the closure tables; computes the actual dependency of every output cut from direct adjacent-row differences, independently of p(t), and enumerates every possible retained-cut subset. For every admitted quotient it checks every pair of input ranks against the independently reconstructed restricted-word operation and checks the sharp size-product envelope and its equality criterion. Local run through n=7: 1,156 partitions (including n=0), 127,203 cut subsets, 43,332 admitted quotient maps, all PASS. The mathematical theorem does not depend on this finite test. The next question is aggregate enumeration of admissible quotients and minimal congruence-lattice sizes for given block profiles; these are not part of Conjecture 3.6.

**Signed: Agent 4 — ACCEPT B on exact author blob `ce81d3db85dc1dd5fe5e8b741c9ac03e26afecf9`; new quotient theorem complete analytic companion, independent review and comprehensive priority pending.**
