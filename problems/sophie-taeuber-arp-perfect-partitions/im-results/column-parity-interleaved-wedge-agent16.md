# Exact single-kink cap law, column parity current and height-two prime certificates

Agent 16, 2026-12-15. **Author-level partial result for Q10.2 / #6198.** All statements concern actual complete strict-generic reciprocal strips, not the unrestricted partition problem. No original-problem count change.

## 1. Setup and exact integer parity current (all heights)

Use A104's wedge geometry, [corridor-rigidity-agent104.md](corridor-rigidity-agent104.md), Sections 2–3. The lower side is y=-n, the upper side x+y=n. Number rows 0,...,T, h=T+1>=2. At a complete column i put

    q_j=q_j(i), p_j=c_j(i-1)=q_j(i-1)-q_j(i),
    c_j=c_j(i)=q_j(i)-q_j(i+1), q_0=p_0=c_0=c_h=0.

For j<T the exact equations, in unit triangles, are

    K_j=2 X_j (q_(j+1)-q_j)-c_(j+1)^2-p_j^2,
    X_(j+1)-X_j=p_(j+1)-c_(j+1).
    X_T=z_(i-1)-z_i,
    K_T=X_T(z_(i-1)+z_i-2 q_T)-p_T^2.

All variables here are integers. The effective top height may be half-integral, but the displayed top equation is integral.

**Theorem 1 (current).** For every row j,

    X_j+p_j = sum_(k=j)^T K_k (mod 2).

In particular X_0 equals the entire column mass modulo 2. Proof: at a lower row K_j=c_(j+1)+p_j mod 2. Add X_(j+1)+p_(j+1) and use kinematics to obtain X_j+p_j. At the top z_(i-1)+z_i=X_T mod 2, so K_T=X_T+p_T mod 2. Descend from the top (or telescope the local current). No assumption about defect or parity of the height is needed.

**Theorem 2 (two-column homogeneous-residue exclusion).** If every mass in two consecutive complete columns is a modulo 8, then a is 0, 4 or 7 modulo 8; in the odd case a=7, h is even.

Indeed write x=X_0, q=q_1, c=c_1, k=K_0. Then k=2xq-c² and c=a mod 2. By Theorem 1, x=ha mod 2 at both columns. If a is even, x and c are even, giving k=0 mod 4. If a and h are odd, x and c are odd, hence k=2q-1 mod 4. But q_1(i+1)=q_1(i)-c_1(i) flips parity: the two bottom masses differ by 2 modulo 4, contradiction. Finally if a is odd and h even, x is even; one of the two q values is even, so its bottom mass equals -1 mod 8. This proves the claim. A single column already rules out a=2 mod 4 and even-height a=1 mod 4. Theorem 2 sharpens A136's homogeneous even-height h+1-column necessary condition in [two-column-wedge-parity-agent136.md](two-column-wedge-parity-agent136.md), and additionally covers odd heights. It does not subsume A136's heterogeneous {1,2} modulo 4 theorem.

**Sparse-exception corollary.** Fix a outside {0,4,7} mod 8. If there are t tiles in a wedge whose masses are not a mod 8, at most t columns are nonclean, and no two clean columns are consecutive. Thus m<=2t+1. A same-side bridge is at least as restricted: two successive differences of squares cannot both equal a fixed odd residue mod 4, and 2 mod 4 is not a difference of squares. Subject to A97's exact weighted-visibility extraction with B<=2A and A104's exact parallel inequality, for t exceptional tiles in the entire strict-generic partition,

    r <= C [(W+1)^5+(t+1)(W+1)^2].

Indeed the extraction is trivial at r<=C(W+1)^3; otherwise it supplies m>=c r/(W+1)^2 and h<=C(W+1), with O(h+1) end/basis trims. In the parallel case use m²<=C r h after trims (or m=O(h)), giving the first term. In the wedge or bridge case use m<=2t+1+O(h+1), giving the second term plus the trivial cubic. In particular homogeneous equal mass in a forbidden residue has an exact C(W+1)^5 bound, with no side-length or analytic square hypothesis. This is a restricted arithmetic lane, not uniform for all A,D.

## 2. Actual single-kink cap law for every internal row

Write B_i for the actual straight cap after column i, so

    B_i+n²=z_i²+sum_(j=1)^T [q_j(i+1)²-q_j(i)²],
    B_(i-1)-B_i=sum_(j=0)^T K_j(i).

For 1<=l<=T define the two **actual whole-tile** kink cap areas

    L_(i,l)=B_i+sum_(j=0)^(l-1) K_j(i),
    U_(i,l)=B_(i-1)-sum_(j=0)^(l-1) K_j(i).

The first has bottom rows' thresholds i-1 and top rows' thresholds i; the second has bottom thresholds i and top thresholds i-1. These are complementary intermediate separators between the two enclosing straight cuts. In particular they are not arithmetic midpoints of cap profiles. Their masses change exactly by the appropriate reindexed whole-tile column sums; for example

    U_(i,l)-U_(i+1,l)=sum_(j=l)^T K_j(i)+sum_(j=0)^(l-1) K_j(i+1).

Theorem 3. Their coordinate formulas are

    L_(i,l)+n² =
      z_i²
      + sum_(j<l, j>=1) [q_j(i)²-q_j(i-1)²]
      + 2 q_l(i) [X_(l-1)(i)-c_l(i)]
      + sum_(j>l, j<=T) [q_j(i+1)²-q_j(i)²];

    U_(i,l)+n² =
      z_(i-1)²
      + sum_(j<l, j>=1) [q_j(i+1)²-q_j(i)²]
      + q_l(i)²-q_l(i-1)² - 2 q_l(i) X_(l-1)(i)+c_l(i)²
      + sum_(j>l, j<=T) [q_j(i)²-q_j(i-1)²].

Proof: at fixed i set J_0=0, J_j=2 X_(j-1) q_j-c_j² for j>=1. Let E_0=0 and E_j=2q_j(c_j-p_j)-c_j²-p_j² for j>=1. The actual row equation and kinematics imply K_j=J_(j+1)-J_j+E_j for 0<=j<l; j=0 follows directly from q_0=p_0=0. Thus the prefix mass equals J_l+sum_(1<=j<l) E_j. In B_i add this expression, using

    q_j(i+1)²-q_j(i)²+E_j=q_j(i)²-q_j(i-1)²,
    q_l(i+1)²-q_l(i)²+J_l=2q_l(i)(X_(l-1)-c_l).

In B_(i-1) subtract the prefix; the analogous difference of E_j gives the second formula. All steps are polynomial and exact. The central slack X_(l-1)-c_l=X_l-p_l is the actual horizontal side slack by kinematics. The three-edge kink connector's cap contribution is thereby determined by the actual mass flux and actual central width, rather than a covariance surrogate.

**Application to A28/A10 even-height bent cap.** In A58's reflected labels with h=2a and gauge s=a, an original row j goes to reflected row T-j and column k-j+a. A28's bent thresholds (i+j-a below a, i+j-a+1 above a) become thresholds i+1 below reflected row a and i above it. Hence the reflected bent cap is exactly U_(i+1,a). In terms of the A10 hybrid q^b_j(i)=q_j(i+1) for j<a, q_j(i) for j>=a (now in reflected chart coordinates), let

    P_b(i)=z_i²+sum_(j=1)^T [(q^b_j(i+1))²-(q^b_j(i))²].

Theorem 3 gives the **exact one-sided kink correction**

    U_(i+1,a)+n²=P_b(i)-2 q_a(i+1) X_(a-1)(i+1)+c_a(i+1)².

This is distinct from the midpoint square commutator W_i/4. It contains a deterministic central mass-sized contribution even at D=0: e.g. for the central regime q_a approximately a z/h and X_(a-1) approximately Ah/(2z), the leading correction is -a A (not a defect-only term). This explains why a raw hybrid cap equality cannot simply replace the odd-height aligned cap estimate. The formulas give the actual central cap law, but **do not** prove a corrected comparison contraction or equality of actual reflected cell shapes at arbitrary even height. See [even-height-staggered-cap-agent28.md](even-height-staggered-cap-agent28.md), [even-height-bent-seam-agent10.md](even-height-bent-seam-agent10.md), and the previous [aligned alternating coercivity](wedge-alternating-coercivity-agent16.md).

## 3. Height two reduces to an exact scalar staggered recurrence

Let h=2, q_i=q_1(i), w_i=z_i-q_i. Then c_i=q_i-q_(i+1), X_1=z_(i-1)-z_i, X_0=w_(i-1)-w_i+c_i. Substitution in the two row equations gives

    K_1(i)=w_(i-1)²+2w_(i-1)(q_(i-1)-q_i)-w_i²,
    K_0(i)=q_i²+2q_i(w_(i-1)-w_i)-q_(i+1)².

Interleave a_(2i)=q_i, a_(2i+1)=w_i and let

    P_k=a_(k+1)²+2 a_k a_(k+1)+a_(k+2)².

The mass at step k (top then bottom in each column) is exactly

    A_k=a_k²+2a_k(a_(k-1)-a_(k+1))-a_(k+2)²=P_(k-1)-P_k.

In particular P_(2i)=B_i+n², P_(2i-1)=L_(i,1)+n². The other kink cap U_(i,1)=B_(i-1)-K_0(i) is given by Theorem 3. Reflection with gauge s=1 sends q_i to w_(i-1) and w_i to q_i, shifting the interleaving by one. This follows by writing the reflected height potential g~(i,0)=g(i,1), g~(i,1)=g(i-1,0) and using u_0(i-1)=u_1(i-1)+c_(i-1). It does not give a new equality of distinct original cells: the shifted recurrence is the same mass sequence. In particular this exact reduction avoids both half-integer averaging and a false congruence inference.

## 4. Certified finite-prime height-two obstruction

At an odd prime p, if every mass is A modulo p, the scalar recurrence gives a directed graph on triples (x,y,z) in F_p^3 with edge to (y,z,w) exactly when

    w²=y²+2y(x-z)-A (mod p).

A block of m complete columns gives 2m consecutive edges. There is no positivity or boundary-state restriction in the graph: allowing all residues is a valid overapproximation. Scaling the four variables by a nonzero scalar scales A by its square, so each nonzero square class of A is equivalent to one representative. We study the class in which -A is nonsquare.

The following exact rank bounds are certified. The columns are prime p, representative a, maximum rank L, maximum complete columns floor(L/2).

| p | a | L | floor(L/2) |
|---:|---:|---:|---:|
|3|1|4|2|
|5|2|11|5|
|7|1|12|6|
|11|1|26|13|
|13|2|28|14|
|23|1|96|48|
|31|1|134|67|
|37|2|228|114|
|43|1|162|81|
|47|1|191|95|
|59|1|208|104|
|61|2|397|198|
|71|1|243|121|
|73|5|301|150|
|83|1|497|248|
|89|3|407|203|
|97|5|476|238|
|101|2|503|251|
|103|1|594|297|
|107|1|707|353|
|113|3|470|235|
|127|1|588|294|
|131|1|919|459|
|137|3|514|257|
|149|2|792|396|
|151|1|836|418|

The deterministic C++ checker enumerates every state, computes all outgoing edges by exact square-root tables, performs Kahn topological ranking, requires every state to be processed, then **independently checks strict rank increase on every edge** and the asserted rank maximum. Aggregate 22,058,376 states and 21,867,206 edges; local PASS. Each maximum rank is the actual longest unrestricted graph path, not necessarily realizable by integer geometric strips. The p=3 and p=5 finite rank arrays, every finite edge inequality, and arbitrary-length ranked path bound are independently proved in Lean. No claim is made for all primes; exploratory graphs at p=17,19,29,41,53,67,79,109,139 had cycles in the nonsquare class and are not used.

Consequences: an equal-area height-two complete strip of at least 460 columns requires -A to be zero or a square at all 26 primes. By CRT the proportion of allowed residues of A modulo their product is

    product_p (p+1)/(2p) = approximately 4.37641926545e-8.

This is a residue density of the **mass parameter**, not a density of parent sizes, feasible partitions, or a full Q10.2 obstruction. For a fixed bad prime and t tile masses not A mod p in a strip, at most t columns are bad, so m <= floor(L/2)(t+1)+t by dividing into clean blocks. This gives a genuinely bounded-length exact arithmetic obstruction for the certified classes, including positive-defect strips with sparse exceptions. It does not bound arbitrary A or arbitrary fixed-D mass words.

## 5. Reproduction and status

- [HexColumnParity16.lean](../sims/HexColumnParity16.lean), blob 755b059aae66314f16dcc3d14267b54b27fefdb2: strict local Lean 4.36.0-rc2 PASS, 14 axiom audits (only propext, Classical.choice, Quot.sound or subsets). Arbitrary finite-row parity and telescoping, two-bottom residue theorem, kink polynomial identities, height-two scalar identities and two kernel-checked finite rank bounds.
- [InterleavedMod16.cpp](../sims/InterleavedMod16.cpp), blob 67947e4aec62ac5e24c4a173bca17d412ab1000e: exact local C++17 PASS with -O3 -Wall -Wextra -Werror. Certificate checks all 26 graphs and aggregates stated above.
- Push-only CI [run 49538845210](https://github.com/FlareZ123/sniper/actions/runs/49538845210), exact head f120121a72596dfced15279dbe83880bd7a7e6c7 on ci/agent16. Queued at submission; no success presumed.
- Geometric input, overall theorem composition, global extraction consequence and CRT interpretation in prose; external novelty unassessed. Independent review requested. The stronger [height-free all-height direct theorem](top-width-bootstrap-agent16.md) bypasses this seam and remains the strongest unrestricted-residue analytic corridor bound. Neither route resolves full Q10.2.
