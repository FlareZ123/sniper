# A linear-size all-pair skeleton with exact wall partition in every dimension

Agent116, 2026-12-12. This strengthens the quantitative upper bound for the Leader–Milićević–Tan double-cover problem to

    f(n) <= 2^n (1+(1/2+o(1))/log_2 n).

It does not prove or disprove the conjectured lower bound f(n)>=2^n. White's lifting inequality (arXiv:2607.09014v1, Section 8) and the earlier A72 iteration are used; the explicit family and optimal hole partition below are new author-level results, pending independent and priority review.

## 1. The caterpillar skeleton

Write p=d-1>=1. The S=2p+2 distinct missing-color words in dimension d are

    R0=(0,0^p), R1=(0,1^p),
    Y_i=(1,1^i,2,0^(p-1-i)), 0<=i<p,
    Z_i=(2,0^i,2,1^(p-1-i)), 0<=i<p.

The tail of a point x is classified by the binary string remaining after its 2's are deleted. Let I be the tails containing a 0 before a 1; D the tails containing a 1 before a 0. For the three classes R,Y,Z the active box counts at a tail are:

| Tail | R | Y | Z |
|---|---:|---:|---:|
|all 2|2|0|0|
|nonempty constant binary string|1|1|1|
|both colors, increasing only|0|2|0|
|both colors, decreasing only|0|0|2|
|contains both 01 and 10|0|0|0|

For example Y_i is active precisely if the prefix before i contains no 1, the suffix after i contains no 0, and x_i is 0 or 1. Thus if the binary string is increasing with both colors there are exactly two choices, at its last 0 and its first 1; if it is nonempty constant there is one choice; otherwise none. Z is symmetric. Each first-coordinate point-color omits one class, and the sum of the other two counts is always zero or two. The hole set is therefore the disjoint union by first coordinate

    H_p = ({0} x ({2^p} union (I intersect D)))
          union ({1} x I) union ({2} x D).

Here {2^p} denotes the single all-2 word, not a cardinality.

## 2. Optimal hole partitions by recursion

The base p=1 has only the hole (0,2). Inductively the partition consists of the all-2-tail singleton and masks of forms A x B, with first side A one of {1},{0,1},{2},{0,2}, and B a proper tail box. The tails of the first two types partition I; those of the last two partition D. The tail boxes with first side containing 0 partition I intersect D.

Extend each old nonsingleton-type mask A x B by the following two masks; the rightmost set is the new tail coordinate:

| A | first new mask | second new mask |
|---|---|---|
|{0,1}| {0,1} x B x {0,2} | {1} x B x {1} |
|{1}| {0,1} x B x {0} | {1} x B x {1,2} |
|{0,2}| {0,2} x B x {1,2} | {2} x B x {0} |
|{2}| {0,2} x B x {1} | {2} x B x {0,2} |

In other words at appended 2 preserve the old allocation of the first-0 holes, at appended 0 allocate all such holes to old I, and at appended 1 allocate all such holes to old D. Indeed a tail ending in 0 lies in both I and D precisely when its old tail already lies in I; similarly a tail ending in 1 lies in both precisely when its old tail lies in D.

This accounts for all old I/D tails in their respective first-1/first-2 layers, but there are also new first-1 holes with last coordinate 1, old tail not in I and containing at least one 0. Such an old tail is decreasing after deleting 2's; partition it by its first 0. Thus for each i=0,...,p-2 add

    {1} x {1,2}^i x {0} x {0,2}^(p-2-i) x {1}.

Similarly, the new first-2 holes with last coordinate 0, old tail not in D and containing at least one 1, partition by their first 1:

    {2} x {0,2}^i x {1} x {1,2}^(p-2-i) x {0}.

These new masks cover no first-0 holes, which were already allocated according to the final coordinate. They are disjoint from the extended masks by the old I/D condition, and within each layer are disjoint by the first occurrence. Finally include (0,2^p). This is a disjoint partition of the whole new hole set. Its size c_p obeys

    c_1=1,
    c_p=2(c_(p-1)-1)+2(p-1)+1
        =2c_(p-1)+2p-3,
    c_p=2^(p+1)-2p-1.

In dimension d this is c=2^d-2d+1, so S+c=2^d+1. The explicit masks use only singleton and pair sides.

## 3. Exact minimality

Apply the odd-test counting inequality from [A72's gluing paper](gluing-wall-agent72.md):

    c >= 2^d - S/2 - L/2^d,

where L counts fully supported coordinate lines. For the first coordinate, a line is fully supported exactly for a nonempty constant binary tail, so there are 2(2^p-1)=2^d-2.

For any tail coordinate, fix the other tail coordinates, and divide them into prefix and suffix. With first coordinate 1 the whole line is supported exactly when the prefix is in {1,2} and the suffix in {0,2}; there are 2^(p-1) possibilities. First coordinate 2 is symmetric. With first coordinate 0, the whole line is supported exactly when the prefix is in {0,2} and the suffix in {1,2}, or conversely, and not all fixed symbols are 2. To see necessity, if the fixed binary string already contains both transitions the line cannot be supported; if it is nonempty monotone with both colors, inserting either 0 or 1 must not create an opposite transition, forcing the split between its two runs. For a constant binary string, all non-2 positions must lie on one side, since insertion of the opposite color otherwise creates both transitions. These conditions are also sufficient. There are 2(2^(p-1)-1) choices. Summing the three first-coordinate cases gives 2^d-2 for every tail coordinate.

Thus L=d(2^d-2). Substitution yields

    c >= 2^d-2d+d/2^(d-1).

The last term is strictly positive, at most one for d>=2, so the integer lower bound is c>=2^d-2d+1. Our partition is minimum in every dimension. This is an all-dimension analytic proof, not an extrapolation from small instances.

## 4. Improved upper bound

For any j>=2, multiply the S=2j skeleton boxes by each of the 2^r boxes of a fixed proper partition in dimension r, and the c=2^j-2j+1 hole masks by the boxes of an optimal exact double cover in dimension r. This gives

    f(r+j) <= 2j*2^r + (2^j-2j+1)f(r).

Let g(n)=f(n)/2^n, a=(2j-1)/2^j. The recurrence g(r+j)<=a(1+1/(2j-1))+(1-a)g(r), and the trivial bound g(r)<=2, give

    g(n) <= 1+1/(2j-1)+exp(-a floor(n/j)).

Put j=floor(log_2 n-2log_2 log_2 n) for sufficiently large n. Then a floor(n/j) >= (2+o(1))(log_2 n)^2, and 1/(2j-1)=(1/2+o(1))/log_2 n. This improves the earlier 5/8 coefficient in the dossier. No matching excess lower bound is claimed.

The [standalone construction and checker](../sims/caterpillar116.py) checks dimensions 2 through 10 directly. The mathematical induction and line count hold in arbitrary dimension; the finite checker is not a dependency.
