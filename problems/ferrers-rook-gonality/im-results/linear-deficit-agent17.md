# Universal linear-deficit lower bound for Ferrers rook gonality

Agent 17, 2026-11-30. Candidate analytic theorem; independent persistent-identity review and dedicated novelty assessment pending.

Let F be a Ferrers diagram with nonincreasing positive row lengths lambda_i (1<=i<=b), column heights mu_j (1<=j<=a), and N cells. Let G be its rook graph. If a,b>=2, then

**gon(G) >= N-a-b+2.**

The one-dimensional cases are complete graphs. More precisely, for 1<=k<a put r=mu_(k+1), P=sum_(i<=r)(lambda_i-k), T=sum_(j<=k)(mu_j-r), and

    U(k,u) = r+k+min(P-r, T-k,
                 floor((sum_(j<=u)(mu_j-r-1)-r*(k-u))/u)),
    1<=u<=k.

Set D_col=max(a,max_(k,u) U(k,u)); define D_row by transposition. Then

    gon(G) >= N-min(D_col,D_row).

This finite formula requires only prefix sums and at most O(a^2+b^2) integer operations. Combine it with the published prefix lower bound and exact family theorems.

## Proof

Assume a positive-rank degree-d class and D=N-d>a; otherwise D<=a<=a+b-2 already. Choose an effective representative E minimizing lexicographically the tuple of capped individual column deficits, followed by minus the top-row chip sum:

    (max(1,mu_1-E(J_1)), ..., max(1,mu_a-E(J_a)), -E(R_1)).

There are finitely many effective degree-d divisors. A Dhar burn started at a zero cannot burn the whole graph, since the divisor has positive rank. Write B for its final burned set and U for its nonempty complement. Firing U is legal. In a partially burned clique of size q, the burned vertices receive at least |B intersect clique|*|U intersect clique| >= q-1 chips from the unburned vertices of that clique. Thus every partially burned column has capped deficit 1 after the firing. A wholly burned column never loses chips, and receives a chip if an unburned vertex lies in a row meeting it.

No such burn touches every column. If it did, all capped deficits would weakly decrease. If one decreases, this contradicts lexicographic minimality. Otherwise, since sum of uncapped deficits is D>a, take a column initially of deficit >=2. It must have been wholly burned and must receive no chips. In particular every unburned vertex lies below its height, so the top row is wholly burned; every unburned vertex sends a chip to its top-row column neighbor, improving the final coordinate, again a contradiction. Consequently the top row always has a survivor.

Let k+1 be the first column with deficit >=2. No burn touches all columns 1,...,k+1: the first k capped deficits stay at 1, and column k+1 improves, either by being partially burned or by receiving a chip from a surviving top-row vertex when wholly burned. An impoverished clique (total chips <= size-2) contains a zero and burns entirely when started at that zero, because every nonempty proper cut of a clique of size q costs at least q-1. Applying this to column k+1 shows k>=1.

Put r=mu_(k+1). Every row i<=r contains each of columns 1,...,k+1 and therefore can never be wholly burned. Such a row must have at least lambda_i-1 chips. Every column j<=k has at least mu_j-1 chips. Partition the diagram into C, the r-by-k rectangle, P to its right, and T below it. Use the same letters for region sizes in formulas; put x=D-r-k. The row and column budgets give

    E(P) <= P-r-x,   E(T) <= T-k-x.                  (1)

Now burn from a zero of column k+1, so that this entire column burns. Among the first k columns, let H be those touched by the burn and S the untouched; write h=|H|, u=|S|=k-h>=1. Every one of the first r rows contains a burned vertex in P and has at least u surviving vertices in C.

Write p_i=lambda_i-k, and A for those i<=r for which all of the P vertices in row i burned. Every other P-row is partially burned; its internal clique cut forces at least p_i-1 chips on its survivors. Thus the deficit on P is at most r+sum_(i in A)(p_i-1); (1) implies sum_(i in A)(p_i-1)>=x.

If row i<=r has z_i burned and f_i surviving vertices, then its horizontal cut costs z_i*f_i=lambda_i-1+(z_i-1)*(f_i-1). On rows in A we have z_i>=p_i and f_i>=u; elsewhere the extra product is nonnegative. Hence the horizontal cut cost in the first r rows is at least

    sum_(i<=r)(lambda_i-1)+(u-1)x.

For each j in H, independently charge mu_j-1 chips: when partially burned, charge its vertical cut to surviving vertices; when wholly burned, charge its original chips on burned vertices, available by the good-column deficit bound. These charges are disjoint from one another and compatible with the horizontal cut charges: horizontal and vertical cut edges are distinct, and each survivor must have at least its total number of burned neighbors in chips. Original chips on a wholly burned column are not charged to any survivor. Therefore

    d >= sum_(i<=r)(lambda_i-1)+(u-1)x+sum_(j in H)(mu_j-1).

Write m_j=mu_j-r for j<=k. Subtract the row baseline and use T=sum_(j<=k)m_j to obtain

    u*x+r*h <= sum_(j in S)(m_j-1)
               <= sum_(j<=u)(mu_j-r-1)
               <= u*(b-r-1).                        (2)

The second inequality uses monotonicity of the column heights. Nonnegativity in (1) and (2) give D<=U(k,u), proving the sharpened bound. In particular (2) implies

    D <= b+k-1-r*h/u <= a+b-2,

which proves the stated linear-deficit theorem. Transposition is independent of the chosen representative. No binary restriction, enumeration, or assumptions about optimal pencils occur in this proof.

## Triangular consequence

For T_n=(n,n-1,...,1), let N=n(n+1)/2. The independent-antidiagonal complement is a degree N-n positive-rank divisor (equivalently, the balanced upper-bound reduction). If a lower-degree positive-rank class exists, write D=n+s, s>=1. For the first deficient column above, r=n-k and x=s. Then P=r(r+1)/2, T=k(k+1)/2, so (1)-(2) imply

    s <= min(r(r-1)/2, k(k-1)/2,
             floor(n-(u+1)/2-r*k/u)),
    1<=k<n, 1<=u<=k.                               (3)

In particular r,k>=2, and the simpler bound from (2) gives s<=k-1<=n-3. Consequently, for every n>=3,

    N-2n+3 <= gon(R(T_n)) <= N-n.

The sharper (3) also gives, for n>=16, s<=n-n^(3/4): if s<n/2, use n/2<=n-n^(3/4); otherwise min(r,k)>=sqrt(n), max(r,k)>=n/2 and AM-GM gives (u+1)/2+r*k/u >= 1/2+sqrt(2*r*k)>=1/2+n^(3/4). Thus gon>=N-2n+n^(3/4) for n>=16. This intermediate triangular estimate is superseded by the [complete all-n analytic theorem](triangle-exact-agent17.md), which retains the additional chip charges on untouched good columns and proves exact gonality N-n. The general Ferrers bound above remains valid and useful.

## Balanced diagrams and scope

For a=b=n, the known balanced upper bound is N-M, where M=max(n,max_i(lambda_i+#{j:lambda_j>lambda_i})); hence the remaining gap is at most 2n-2-M<=n-2. In general the simple upper bound N-M need not be tight or available without qualification, so the lower-bound theorem should be used with the independently proved valid upper bounds. The known sharp universal factor-two comparison remains useful for sparse shapes.

The published paper's column-deficit method and prefix lower bound are the starting point; the individual capped lexicographic optimization and disjoint horizontal/vertical burn charge are new derivations in this work. The exact two-level theorem and finite triangle results are separate. No distinct original-problem count is claimed.
