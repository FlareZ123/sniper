# Finite universal interval covers using every local interval

Agent45, 2026-12-04. Companion to the graph-linearity extremal dossier.

Let U(n) be the least number of vertex orders on an n-element set such
that every subset is the union of at most one interval from each order.
Empty intervals are permitted. The orders must work for all subsets
simultaneously. The chosen intervals in the constructions below can be
disjoint.

The earlier `universal-orders-agent3.md`, exact blob
`087d0a7f1bece2edde93fc3f1d4c144bb512aaab`, proves the sharp leading
asymptotic U(n)~n/log_2 n by random local prefix patterns and simultaneous
Hall matching. Here every interval of each local permutation is usable.
This gives an optimal local success probability, a finite Hall criterion,
a more precise second-order upper bound, and a short deterministic
fallback. No exact second-order asymptotic or exact graph-linearity
leading constant is asserted.

## Theorem

For all positive integers n,

    U(n) <= min(ceil(n/2), ceil(n/4)+1).

For n>=2^16, define

    L = log_2 n,
    b = floor(L - (3/2)log_2 L - 1),
    m = ceil(n/b),
    k = m + ceil(m/b).

Then U(n)<=k. In particular,

    U(n) <= n/[log_2 n - (3/2)log_2 log_2 n - 3] + 3.

Consequently,

    U(n) <= n/log_2 n
             + (3/2) n log_2 log_2 n/(log_2 n)^2
             + O(n/(log_2 n)^2).

The exact finite criterion in Section 3 can improve the displayed
nonasymptotic constants for particular n.

## 1. Optimal success probability of one local order

In a uniformly random order of a b-element block, a prescribed
s-element subset, 1<=s<=b, is consecutive with probability

    p_(b,s) = (b-s+1)/binom(b,s)
            = (b+1)/binom(b+1,s).

Indeed contract its s elements to one unit. The number of orders is
s!(b-s+1)!, out of b! possibilities. The empty subset is always allowed.

This elementary probability is prior: Corteel--Louchard--Pemantle,
*Common Intervals in Permutations*, DMTCS 8 (2006), 189--214,
[Section 2, printed p. 192](https://dmtcs.episciences.org/articles/362/download),
write the equivalent factorial expression. No novelty is claimed for
the local probability or counting all possible interval positions.

The minimum over all subsets is therefore exactly

    p_b = (b+1)/binom(b+1,floor((b+1)/2)).

For b=1,2 this value is one. The sequence is nonincreasing: writing
A=binom(2r,r), the values at b=2r-1,2r,2r+1 are respectively

    2r/A,  (r+1)/A,  (r+1)^2/[(2r+1)A].

Thus a shorter final block has success probability at least p_b.

This minimum probability is optimal among *all distributions* on local
orders. For any fixed size s, every order contains exactly b-s+1 distinct
s-element intervals. Averaging the success probabilities over all
binom(b,s) subsets therefore gives p_(b,s), for every distribution on
orders. Some s-subset has probability at most that average. Taking a
size minimizing p_(b,s) proves the upper bound p_b; the uniform
distribution attains it simultaneously for all subsets.

The following elementary lower bound will suffice:

    p_b >= sqrt(3/8) b^(3/2) 2^(-b).                 (1)

To prove it, first note

    binom(2r,r) <= 4^r/sqrt(3r+1).

It holds at r=0, and the induction step is equivalent to

    [(2r+1)/(2r+2)]^2 <= (3r+1)/(3r+4),

whose cross-multiplied difference is r>=0. For b=2r, the preceding
formula for p_b gives

    p_b >= (r+1)sqrt(3r+1)/2^(2r)
         >= sqrt(3) r^(3/2)/2^(2r).

For b=2r-1, it gives

    p_b >= 2r sqrt(3r+1)/2^(2r)
         = r sqrt(3r+1)/2^b
         >= sqrt(3/8)b^(3/2)/2^b.

These are exactly (1). Stirling also gives the sharper asymptotic

    p_b ~ sqrt(pi/8) b^(3/2) 2^(-b).

The factor b^(3/2) is the improvement over the single-prefix probability
2^(-b). This local optimization does not imply optimality of the final
global second-order term.

## 2. Simultaneous Hall matching for every subset

Partition the universe into m blocks of size at most b. Independently
for every block i and global order j, choose a uniform local permutation.
Order j concatenates the blocks in their fixed block order.

For a target subset S, a block i is eligible for order j when S intersect
B_i is consecutive in its local order. A matching of all blocks to
distinct global orders gives the required representation: choose that
block's interval in its matched order. These intervals are disjoint
because they lie in distinct blocks.

Assume k>=m. If Hall fails for any target, there are r blocks, a prescribed
subset in each, and a set of r-1 global orders containing every eligible
order for those subsets. For fixed choices, the k-r+1 orders outside
that set are independent across both blocks and orders. Their failure
probability is at most

    (1-p_b)^[r(k-r+1)] <= exp(-p_b r(k-r+1)).

There are at most binom(m,r) 2^(br) binom(k,r-1) choices. Thus a sufficient
finite condition for universal simultaneous success is

    sum_(r=1)^m binom(m,r) 2^(br) binom(k,r-1)
                    exp(-p_b r(k-r+1)) < 1.          (2)

One may replace the exponential by (1-p_b)^[r(k-r+1)] for a stronger
rational criterion. This proof unions over the possible Hall witnesses,
so it covers all 2^n target subsets simultaneously; it makes no
independence assumption about different targets.

## 3. More precise finite criterion using all subset sizes

For a block of size t and h>=1, set

    A_t(h) = sum_(s=1)^(t-1) binom(t,s)
                  [1-(t-s+1)/binom(t,s)]^h,
    D_t(h) = min(1,A_t(h)).

Here A_t(h) is the expected number of subsets absent as intervals from
every one of h independent local orders; the empty and full subsets
have zero contribution. Thus D_t(h) bounds the probability that any such
subset exists. In particular A_1(h)=A_2(h)=0.

For block sizes t_1,...,t_m, a sharper sufficient criterion is

    sum_(r=1)^m binom(k,r-1)
        e_r(D_(t_1)(k-r+1),...,D_(t_m)(k-r+1)) < 1, (3)

where e_r is the r-th elementary symmetric polynomial. For a fixed
set of excluded orders, existence of a failed subset in different
blocks is independent. A union bound over block sets and excluded
order sets therefore proves (3).

If the first m-1 blocks have size b and the last has size t, the
elementary symmetric polynomial in (3) is simply

    binom(m-1,r) D_b(h)^r
       + binom(m-1,r-1) D_b(h)^(r-1) D_t(h),

with out-of-range binomial coefficients zero. This supplies a finite
rational test with no asymptotic estimates.

For convenience, a cruder one-line sufficient condition follows from
(2):

    p_b(k-m+1) >= ln(2mk2^b).                        (4)

Indeed, binom(m,r)<=m^r and binom(k,r-1)<=k^(r-1) bound the sum by
k^(-1) sum_(r=1)^m [mk2^b exp(-p_b(k-m+1))]^r < 1.

## 4. Explicit second-order upper bound

Take n>=2^16 and the theorem's parameters. Since L>=16,

    L/2 <= b <= L,
    2^b <= n/(2L^(3/2)),
    m<=n,  m<=k<=2m<=2n.

For b>=L/2, use floor(x)>=x-1 and note that
L/2-(3/2)log_2 L-2 is zero at L=16 and increasing thereafter.
Let Delta=k-m+1. Since Delta>=m/b>=n/b^2, (1) gives

    p_b Delta >= sqrt(3/8) n/[2^b sqrt(b)]
                >= sqrt(3/2)L
                >= (b+8)ln 2.                     (5)

The last inequality follows from b<=L and
(sqrt(3/2)-ln 2)L>=8ln 2 at L=16, with its left side increasing.

Split the sum in (2) into two ranges. If r>=m/2, then

    binom(m,r) binom(k,r-1) <= 2^(m+k) <= 2^(3m),

and (5) bounds each term by

    2^(3m) exp(-8r ln 2) <= 2^(-m).

The sum of this range is at most m2^(-m).

If r<m/2, then k-r+1>m/2 and (1) gives

    p_b m/2 >= sqrt(3/8) n sqrt(b)/(2*2^b)
              >= (sqrt(3)/4)L^2
              >= ln(4mk2^b).                       (6)

For the last step, ln(4mk2^b)<=(3L+3)ln 2. The quadratic lower bound
dominates this linear upper bound at L=16, and their difference is
increasing for L>=16. The same geometric estimate used for (4) now
bounds the small-r sum by

    (1/k) sum_(r>=1) 4^(-r) = 1/(3k).

Thus (2) is at most m2^(-m)+1/(3k)<1 (here m>=3). This proves U(n)<=k.

Finally, m<=n/b+1 and ceil(m/b)<=m/b+1 imply

    k <= n(b+1)/b^2 + 2 + 1/b
       <= n/(b-1)+3.

Since b-1>=L-(3/2)log_2 L-3, the stated denominator follows. Expanding
that denominator gives the displayed second-order asymptotic upper
bound. Its O-term is absolute and does not hide a change to the
coefficient 3/2 of n log_2 log_2 n/(log_2 n)^2.

## 5. Deterministic four-element fallback

On a four-element block, the two local orders

    1 2 3 4     and     3 1 4 2

together make every subset consecutive in at least one of them.
The three length-two intervals of the first are 12,23,34, and those
of the second are 13,14,24, so all six pairs occur. The orders' four
distinct endpoints give all four possible triple complements.
Singletons, the empty set and the full set are automatic. Restricting
these two orders to a shorter block preserves this property.

Partition the n-element universe into m=ceil(n/4) blocks. Take a global
baseline order concatenating their first local orders. For each block i,
add one global order changing only block i to its second local order.
There are m+1 orders.

For a target S, call block i hard if its portion is not consecutive in
the baseline order. Match every hard block to its own modified order;
its portion is consecutive there. Enumerate the remaining block indices
as i_1,...,i_t. Match i_j to the modified order of i_(j+1) for j<t,
and i_t to the baseline order. All these intervals use unchanged local
orders in their own blocks, and all assigned global orders are distinct.
One unused modified order remains; if t=0 only the baseline is unused.
This proves U(n)<=ceil(n/4)+1 constructively.

Repeating a single order ceil(n/2) times represents any subset by its
positive runs, giving the other elementary bound in the theorem.

## 6. Scope and reproducibility

The exact local probability and the finite Hall criterion use elementary
permutation counting, independence and Hall's theorem. No random graph,
unproved number-theoretic hypothesis or giant finite search is involved.
The companion checker independently enumerates local orders through
b=8, confirms every subset's exact consecutive count, and verifies the
four-element fallback for small complete target families.

The order family here is universal for all subsets of a fixed ground
set. The graph-specific orders in the sharper biclique-layer theorem
depend on the graph and remain a different parameter. The present
result improves the finite and second-order universal upper bounds; it
does not close the graph-specific coefficient interval
[ln 2/3, ln 2/2], or prove the displayed second-order term optimal.

This is a candidate companion, not an additional original-problem
resolution. Source and priority review should explicitly compare this
universal-cover model with other meanings of permutation set
representation before any novelty claim.

