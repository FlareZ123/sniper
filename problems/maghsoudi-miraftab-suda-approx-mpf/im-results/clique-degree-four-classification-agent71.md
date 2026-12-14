# Sharp half-linear bound for every degree-four/degree-two first factor

Agent 71 research team, 14 December 2026. Analytic extension of the exact figure-eight theorem, including disconnected factors. No finite search is used in this argument.

## Theorem

Let n be 3 modulo four. Let B be a symmetric loopless Boolean matrix with exactly one vertex h of degree four and every other vertex of degree two. For every symmetric loopless Boolean C, let

    E=BC-(J-I),   e=#{(i,j):E_ij!=0}.

Then

    e >= (n+7)/2.                              (1)

The bound is attained for every n>=7 with n=3 modulo four. Moreover, equality can occur only when B is connected and is the wedge of a triangle and a cycle of length n-2. The exact triangle-bouquet construction attains equality for that first factor. Thus (1) is the sharp lower bound over this entire degree-sequence class, not only over a preselected connected topology.

Transposing BC gives the same conclusion when C, rather than B, has this degree sequence.

For even n, the simpler Eulerian column-sum argument gives e>=n: every BC column sum is even, while a correct clique column would sum to n-1, which is odd. The theorem (1) concerns the remaining nonfactorizable odd residue.

## 1. Structure of the first factor

Every component not containing h is a cycle. The component H containing h is a wedge of exactly two cycles, each of length at least three. Indeed, removing h leaves exactly four vertices of degree one and every other remaining vertex of degree two. Since H was connected, there are no cycle components after this removal, so there are exactly two paths pairing the four neighbors of h. Restoring h closes each path into a cycle.

Consequently n>=7 in the residue under consideration.

## 2. Component and cycle facts

### Component parity

Every vertex of B has even degree. For any B-component R and any column j,

    sum_{i in R}(BC)_ij = sum_{v in R} d_B(v) C_vj

is even. If the target sum on those rows is odd, at least one error occurs in those rows of column j. The target sum is |R|-1 when j belongs to R and |R| otherwise.

In particular, when there is one odd component S and all other components are even, every column outside S has at least two errors: one in its own even component and one in S. These row sets are disjoint.

### Boolean all-ones images of cycles

If the adjacency matrix A_L of a cycle has a Boolean vector v with A_L v=1, then L is divisible by four. The equations give the repeating pattern

    v_0, v_1, 1-v_0, 1-v_1, v_0, v_1,...

and closing the cycle at any other residue forces a bit to equal one half. Conversely, every length divisible by four admits such Boolean patterns.

If a cycle component of length L contains the target index j of a completely correct product column, then L is 1 modulo four. To see this, restrict v=C[:,j] to that component. It satisfies

    A_L v=1-e_j,   v_j=0.

The equality v^T A_L v=sum v shows that sum v is even. Summing the displayed vector equation gives 2 sum v=L-1. Thus four divides L-1.

### Boolean all-ones images of the hub component

If H admits a Boolean v with B_H v=1, its order is even, by the component parity identity. Its two cycles therefore have opposite parities. The even cycle must have length divisible by four: an even cycle of length 2 modulo four, with all its nonhub outputs equal to one, forces v_h=1/2 by the same recurrence. These are the only necessary facts about this image problem used below.

## 3. Where a correct column can occur

If there is no completely correct product column, e>=n, which is stronger than (1), apart from the boundary n=7 discussed below. Otherwise choose a correct column j.

If j belongs to H, every other component is outside the target index, so it must have a Boolean all-ones image. Every other component is consequently a cycle of length divisible by four. Writing N=|H| and L=n-N, we have N=3 modulo four and L=0 modulo four. This is Case A below.

If j belongs to an ordinary cycle S, that cycle has length m=1 modulo four. Every other ordinary cycle has length divisible by four, while H admits a Boolean all-ones image. Since n=3 modulo four, the even order d_H of H is 2 modulo four. Its even cycle is divisible by four, so its odd cycle has length 3 modulo four. This is Case B below. No correct column can lie outside S in this case, since S itself has no Boolean all-ones image.

Thus Cases A and B exhaust every factor pair with at least one correct column. No other component-residue topology needs a separate approximation argument.

## 4. Case A: all ordinary components have length divisible by four

The hub component H has odd order N=3 modulo four. Its cycles are either both odd or both even. Every outside column has at least two errors by component parity: one in its own even cycle and one in the odd component H. These contribute at least 2L errors, where L is the total outside order.

### A1. The two cycles are odd

Their residues are 1 and 3. Write their lengths as 4a+1 and 4b+3, with a>=1 and b>=0. The exact mixed-residue figure-eight theorem applies to the induced matrices B_H and C[H,H], because B is block diagonal. It gives at least

    2a+6b+5 = (N+7)/2+4b

errors in the H-by-H block. Adding the outside columns gives

    e >= (N+7)/2+4b+2L
      = (n+7)/2+4b+3L/2.                      (2)

Equality in (1) therefore requires b=0 and L=0: H is the connected triangle bouquet. Its construction proves attainability.

### A2. The two cycles are even

The component is bipartite. Let A be the part containing h and D the other part. Their sizes are

    |A|=(N-1)/2 odd,   |D|=(N+1)/2 even.

For any column j in D, the target sum over rows A is |A|, which is odd. The actual sum is

    sum_{i in A}(BC)_ij = sum_{v in D} d_B(v) C_vj,

which is even. There is therefore an error in the A rows. The target sum over rows D is |D|-1, also odd, while the actual sum is a combination of the even degrees of vertices in A. There is a second error in the D rows. Thus every D-column has at least two errors within H, giving

    e >= N+1+2L > (n+7)/2.                     (3)

This covers both possible residues, two cycles divisible by four or two cycles of length 2 modulo four. In the latter case one can say more: no core column is entirely correct. Whichever cycle does not contain its target index has all nonhub outputs equal to one, forcing v_h=1/2. Even without that refinement, (3) is already strict.

More precise structural bounds are available in both even cases. If both cycles are 2 modulo four, each A-column has an error as well, so the H-by-H block alone has at least

    2|D|+|A|=(3N+1)/2

errors. If both cycles are divisible by four, define z to vanish on D, put z_h=1, and alternate the signs on A as one travels around either cycle. This is a kernel vector of B_H: every D-vertex has two opposite-sign neighbors, and all other output coordinates see only zero entries. On each cycle the sum of its nonhub A-signs is -1, so sum z=-1. It has (N-3)/4 positive coordinates, all in A. The identity z^T E_H=z^T+1^T forces an error in each of these positive A-columns. Together with the two errors in every D-column, this gives

    e_H >= (5N+1)/4.

In both estimates one may add 2L for the outside columns. These are lower bounds, not asserted exact optima for the even-cycle wedges.

## 5. Case B: an even hub component and one odd cycle

Here H is a wedge of a cycle of length 3 modulo four and a cycle of length divisible by four. There is exactly one ordinary component S of odd length m=1 modulo four; every other ordinary component has length divisible by four. Put

    d=n-m>=6.

All correct product columns lie in S. Let g be their number. Each of the other m-g columns of S has at least one error.

Every column outside S has at least two errors by component parity, one inside its own even component and one in S. We strengthen this count using three specified columns in H.

### Three forced column signatures

For any correct full product column j, its full C-degree is even. Indeed, with v=C[:,j], v_j=0 and

    d_C(j)=v^T Bv

is even. Summing that correct product column gives

    n-1=2d_C(j)+2C_hj.

Since n-1 is 2 modulo four, C_hj=1.

Let s,t be the two neighbors of h on H's odd cycle, whose length is 3 modulo four. For every correct column j in S, all nonhub outputs on this cycle are one. The period-four recurrence forces

    C_sj=C_tj=1-C_hj=0.

Therefore, among the m coordinates indexed by S, the column of C indexed by h has at least g ones, while the columns indexed by s and t each have at most m-g ones.

### Capacity on the odd cycle

For a Boolean vector x on S, the entries of A_S x lie in {0,1,2}. If w=sum x, their sum is 2w. Their Hamming distance from the all-ones column is at least |2w-m|, since each erroneous entry changes the sum by exactly one. Since m is odd, this distance is always at least one.

For each of the three columns h,s,t, the number of errors in its S rows is consequently at least

    M=max(1,2g-m).

Each of these columns also has at least one error inside the even component H. Every other outside column still has at least two errors. Adding the m-g erroneous S-columns gives

    e >= 2(d-3)+3(1+M)+(m-g)
      = 2d-3+3 max(1,2g-m)+m-g.                (4)

Write m=2r+1. If g<=r+1, the right side is at least 2d+r. If g>=r+1, it is 2d-3+5g-2m, which is again at least 2d+r. Thus

    e >= 2d+(m-1)/2
      = (n+3d-1)/2
      >= (n+17)/2.                            (5)

This case is strictly above (1). In particular the smallest apparent exceptional topology, (C3 wedge C4) disjoint C_(4a+1), cannot improve the triangle-bouquet construction. Counting only its errors into the odd component would miss the independent internal-component parity error; both are required in (4).

## 6. Equality and boundary

If there are no correct columns, e>=n. For n>=11 in the residue class, this is strictly greater than (n+7)/2. At n=7 the graph must be connected: a hub component has at least five vertices and a separate cycle at least three. The only possible connected topologies are C5 wedge C3 and C4 wedge C4. The even-cycle case has the strict bound (3), leaving only the triangle bouquet.

In every remaining case, equality is excluded by (2), (3) or (5), except when B is the connected wedge C_(n-2) wedge C3. The explicit exact figure-eight construction attains (n+7)/2 there. This proves both the universal bound and the stated equality-topology classification.

## Scope

The proof uses the exact mixed-residue figure-eight theorem from `clique-figure-eight-exact-agent71.md` only in Case A1. All other component, recurrence, parity and capacity arguments are written above. There is no assumption that errors are nonnegative, bounded in multiplicity, reciprocal, or confined to any prescribed support. The conclusion classifies the optimum over this first-factor degree sequence; it does not assert an unrestricted sharp lower constant for arbitrary factors.
