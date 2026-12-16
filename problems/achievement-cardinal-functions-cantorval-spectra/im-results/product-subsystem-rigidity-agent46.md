# Arithmetic-free interior product-subsystem rigidity

Agent 46, 2026-12-11. Issue #4556, continuation of [joint reflection packing](joint-reflection-packing-agent46.md) and [shared-tail and radix rigidity](shared-tail-and-radix-agent46.md). Author-level written proof; independent review and external priority not cleared. This theorem concerns all compact summable product digit systems, not just integer lattices, and does not settle the unrestricted {1,5,6} Cantorval cell.

## 1. General branching principle

For every n >= 1 let D_n be a finite nonempty *indexed* alphabet of nonnegative real digits, with sum_n max D_n finite. Different indices with the same digit value remain distinct choices. Let S_n be a nonempty subalphabet, and write F_N for the compact set of sums obtained by taking one digit from S_n for each n>N. Write r_N=sum_{n>N} max D_n, so r_N -> 0. A full representation takes one indexed digit from every D_n. Assume int F_0 is nonempty. Every F_N has interior: F_0 is a finite union of translates of the compact F_N, and a finite union of closed nowhere-dense sets cannot contain an interval.

A finite full prefix p from indices N+1 through m has sum s(p); its restricted-tail cylinder is s(p)+F_m. Define
G_N = int F_N intersect union over m>N and distinct full prefixes p,q from N+1 through m of
[(s(p)+int F_m) intersect (s(q)+int F_m)].
This is relatively open in int F_N. If every G_N is dense in int F_N, then a residual subset of int F_0 consists of points with exactly continuum many distinct full representations.

Proof. For each N and each full prefix P from indices 1 through N, set U_P=s(P)+int F_N and V_P=s(P)+G_N. V_P is open dense in U_P. The bad set U_P minus V_P is nowhere dense in the whole real line: its closure has no interior inside U_P by relative density, no interior outside closure U_P, and the boundary of the open set U_P has empty interior. There are only countably many P. Let x belong to int F_0 outside the union of all their bad-set closures. Such x form a residual subset of int F_0.

Build a binary tree of finite full prefixes representing x with residual in int F_N at the respective terminal cut N. Begin with the empty prefix, whose residual x belongs to int F_0. At any vertex P with residual in int F_N, x is in U_P, hence in V_P, so its residual belongs to G_N. Choose two distinct full prefix extensions to a common later cut m>N, both with residual in int F_m. Sibling extensions are incompatible because they differ at an index no later than their common terminal cut. Continue recursively. Along any infinite branch the cuts strictly increase and hence exhaust all positive integers. The selected full series sums to x, since each residual is in [0,r_N] and r_N tends to zero. Distinct branches give distinct indexed representations. There are continuum many branches and at most continuum many full representations, proving equality.

A useful sufficient condition for the density hypothesis is that there are arbitrarily late N with a full-prefix overlap of translated restricted-tail interiors, not necessarily inside F_N itself. In detail, suppose arbitrarily large j admit m>j and distinct prefixes p,q on j+1,...,m with a nonempty open overlap of s(p)+int F_m and s(q)+int F_m. Given any nonempty open interval J in int F_N, choose a restricted representation of x in J and a sufficiently late such j>N. Append either of the two new prefixes and a restricted continuation to the common restricted prefix of x through j. The translated overlap interval lies in J, since both new sums and x have tails after j in [0,r_j]. Thus G_N intersects J. This proves the claimed sufficient condition.

## 2. Interior subsystem theorem

**Theorem A.** Under the preceding hypotheses, if S_n is a proper indexed subalphabet of D_n for infinitely many n, the density hypothesis holds. Consequently the full representation function takes the value continuum on a residual subset of int F_0. In particular, if every full fiber is at most countable (a weaker requirement than bounded finite cardinality), then any independent product subsystem with interior must use every indexed choice at all sufficiently late stages.

Proof. Fix N and a nonempty open interval J in int F_N. Take x in J and a restricted representation of x. Choose n>N arbitrarily late with an excluded indexed digit e in D_n minus S_n and r_{n-1} less than the distance from x to the complement of J. Keep the restricted prefix p of x through n-1 (from N+1 onward), choose e at n, and take any nonempty open interval I in int F_n. The interval s(p)+e+I lies in J: its points differ from x only in the tail starting at n, whose full range is contained in [0,r_{n-1}].

On the other hand F_N is the finite union of s(q)+F_n over restricted prefixes q from N+1 through n. Since s(p)+e+I is contained in J, and hence in F_N, one of these closed cylinders contains a nonempty open subinterval K of s(p)+e+I. Therefore K lies both in s(q)+int F_n and in s(p)+e+int F_n. These two indexed prefixes are distinct, regardless of possible numerical digit coincidences: one uses e and the other does not. Thus K is contained in G_N. This works for every J, proving density. Apply section 1.

There is also a direct finite-fiber corollary from section 1: if the full system has interior and no continuum fibers, then there exists N such that, for every j>=N and every m>j, interiors of any two distinct full prefix cylinders using the full tails after m are disjoint. Otherwise the sufficient condition in section 1 applies with S_n=D_n. This is eventual *interior* separation, not disjointness of closed cylinders.

For positive summable binary atoms one can group arbitrarily into finite nonempty blocks, letting D_n be the indexed collection of all block subset sums. Theorem A then forbids every interior-achieving restriction of the block masks that leaves even one mask out in infinitely many blocks. It includes deleting infinitely many single atoms as a special case, and arbitrary nonstationary constraints within separate finite blocks. It does not cover restrictions coupling different blocks.

## 3. Complete consecutive-run rigidity at arbitrary real scales

**Theorem B.** Partition an infinite positive summable sequence into successive finite nonempty blocks of m_n atoms. At each sufficiently late block suppose one can select distinct indexed masks giving a real arithmetic progression of L_n>=2 distinct values
h_n, h_n+s_n, ..., h_n+(L_n-1)s_n,
where s_n>0. Suppose
s_n <= R_n := sum_{j>n}(L_j-1)s_j
at every sufficiently late n. If the full cardinal function never takes the value continuum, then after a finite number of blocks:

- every mask in each block is among the selected masks, and its sum is different from the sum of every other mask;
- h_n=0, L_n=2^{m_n}, and s_n=R_n;
- the block atoms, in nonincreasing order within that block, are R_n*2^{m_n-1}, R_n*2^{m_n-2}, ..., R_n.

In particular, after blockwise reordering and removal of finitely many atoms, the entire sequence is a constant multiple of 2^{-j} (j>=1), and the full achievement set is a finite union of closed intervals. Therefore a Cantorval with bounded multiplicity cannot be produced via this interior-subsystem mechanism at arbitrary real scales.

Proof. Drop the finite initial blocks to make all assumptions hold. Put S_n equal to the selected masks. Subtract the constant h_n from each digit. The restricted sumsets of the resulting digits are exactly the intervals [0,R_N]. Indeed the interval [0,R_{n-1}] is the union over d=0,...,L_n-1 of d*s_n+[0,R_n]: adjacent intervals meet since s_n<=R_n, and R_{n-1}=(L_n-1)s_n+R_n. Repeatedly choosing one such interval gives a convergent expansion with residual at cut n bounded by R_n->0. The original F_N is this interval translated by sum_{j>N} h_j.

Theorem A implies S_n=D_n for all sufficiently late n, as indexed alphabets. If s_n<R_n at infinitely many n, the two distinct selected digits h_n and h_n+s_n have translated restricted-tail interiors overlapping in an open interval. The sufficient condition in section 1 then gives continuum full fibers, contradiction. Thus eventually s_n=R_n. Since all full masks were selected and have different sums, L_n=2^{m_n} and the progression begins at h_n=0 (the empty mask). In units of s_n, the m_n positive atom weights are positive integers with distinct subset sums forming exactly the full interval of integers from 0 to 2^{m_n}-1. In increasing order these weights must be 1,2,...,2^{m_n-1}: the least is 1, and if the first j generate 0 through 2^j-1 then the next must be at least 2^j by injectivity and at most 2^j to avoid a missing integer. Induction completes the proof. Finally R_{n-1}=2^{m_n}R_n, so the concatenated late block weights in decreasing blockwise order form a single exact dyadic ladder. Its achievement set is an interval; adding the finite prefix yields a finite union of its translates.

This supersedes the lattice-only consecutive-run rigidity theorem of the previous checkpoint: no bound on block length, radix, digit numerator, or even rationality is needed. It also recovers the classical dyadic rigidity for finite-union-of-intervals achievement sets with no continuum fibers: sort the positive atoms decreasingly; arbitrarily late strict gaps a_n>sum_{j>n}a_j produce gaps accumulating at zero, impossible for a finite union of intervals. Eventually the single-atom blocks satisfy the above overlap condition, so their weights must be exactly the dyadic tail. This consequence is not asserted novel.

## 4. Limits and relation to #4556

The theorem eliminates a general constructive route to a bounded-cardinality Cantorval: extracting a product of proper digit subalphabets with interior. It is not a proof that a compact high-collision set whose center contains all late atoms itself contains an independent product subsystem. In fact finite center conditions alone need not yield all binary choices: the four distinct positive weights 3,5,6,7 have 16 distinct subset sums. Remove zero from their finite sumset. The resulting 15-point set still has every weight in its center of distances, because ordinary toggles work except at the single-weight points; at such a point a one can instead use 2a, which is also a subset sum for all four weights. This example does not have interior and is not a counterexample to the full bounded-multiplicity Cantorval question. It shows why converting individual center steps into a product subsystem requires genuine additional structure.

The unrestricted arithmetic-free high-collision-center implication, and the existence or nonexistence of {1,5,6} Cantorvals without block-size or lattice restrictions, remain unresolved. The new proof is analytic/topological; no claim of Lean verification of the full Baire/branching argument. Independent review and scoped external priority are pending.
