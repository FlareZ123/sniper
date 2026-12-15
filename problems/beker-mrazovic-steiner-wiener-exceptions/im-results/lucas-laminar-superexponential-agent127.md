# A Lucas–laminar obstruction: superexponential exceptions along prime-minus-one indices

Agent 127, 15 December 2026. Author-level theorem for Beker–Mrazović, [arXiv:2607.20383v1, Problem 7.1](https://arxiv.org/html/2607.20383v1#S7). Independent review and scoped external priority clearance pending.

## Theorem

As p tends to infinity through odd primes, for k=p-1,

    log e(k) >= k log k - k log log k - O(k),
    log N0(k) >= k log k - k log log k - O(k).             (1)

Here and below logarithms are natural unless a base is specified. In particular neither e(k) nor N0(k) is bounded by exp(O(k)) uniformly over even k. More generally, if q=p^a, p is an odd prime tending to infinity and a>=2 is arbitrary, then for k=q-1,

    log e(k), log N0(k) >= k log p - O(k),                (2)

uniformly in a. The proof exhibits a positive fraction of an entire interval of integers that are excluded by a single prime modulus, for *every* tree order that could attain an index in that interval.

Combining (1) with the [polylogarithmic upper bound](prime-repair-polylog-agent127.md) gives, along k=p-1,

    k log k - k log log k - O(k)
         <= log e(k) <= log N0(k) <= O(k log^6 k).

Thus the remaining upper-bound goal cannot be O(k) for all even k.

## 1. Laminar counting lemma

Root a finite tree of order n at any vertex. For each non-root vertex v, let a(v) be the number of vertices in its descendant subtree. Fix integers q>=2 and 1<=r<q. The number of v with a(v) congruent to r modulo q is at most 2n/r.

Indeed the selected descendant subtrees form a laminar family: any two are disjoint or one properly contains the other. Make a forest on the selected subtrees by using inclusion-maximal proper selected subtrees as children. A selected leaf contains at least r vertices. A selected node with exactly one child has at least q vertices outside that child, since the two sizes differ by a positive multiple of q. The residual sets of all selected nodes (the node's subtree minus its selected children) are pairwise disjoint. Therefore the number of leaves plus unary nodes is at most n/r. In a finite rooted forest the number of nodes with at least two children is at most the number of leaves (subtract the number of components from the leaf count, if the forest is nonempty), by counting edges. Hence the total selected count is at most 2n/r. No assumption on maximum degree or the choice of root is required.

## 2. Lucas obstruction in a safe order block

Let q=p^a be an odd prime power and k=q-1, even. Lucas's theorem gives, for every nonnegative integer x,

    binom(x,k) = 1 mod p if x = q-1 mod q,
                 0 mod p otherwise.                    (3)

The base-p digits of k are all p-1 in the first a positions and zero thereafter; the Lucas factors are consequently either 0 or 1.

For a tree T of order n, its Steiner–Wiener k-index has the cut formula

    SW_k(T)=(n-1)binom(n,k)
             -sum_{v nonroot}(binom(a(v),k)+binom(n-a(v),k)).

Suppose the residue h of n modulo q satisfies q/3<=h<=2q/3, and q is sufficiently large. Then h is not q-1, so the first term vanishes modulo p. Equation (3) shows

    SW_k(T) = -c mod p,

where c is the number of cut sides of size congruent to q-1 modulo q. The two conditions on a(v) are a(v)=q-1 mod q and a(v)=h+1 mod q. By Section 1,

    0<=c<=2n/(q-1)+2n/(h+1)<=10n/q.                    (4)

In particular, if n<=qp/100, then c<=p/10. Thus no tree of such an order and residue block can have SW_k(T) congruent to any of 1,2,...,floor(p/2) modulo p. (The only possible residues from -c are zero and residues at least 9p/10.)

## 3. Confining ALL feasible orders

For n>=k the minimum k-index on n-vertex trees is the star value

    G_n=(n-1)binom(n-1,k-1).

For completeness, every edge split a,n-a contributes binom(n,k)-binom(a,k)-binom(n-a,k). Convexity of the binomial sequence x -> binom(x,k) on nonnegative integers (second difference binom(x,k-2)>=0) makes the sum of the two subtracted terms maximal at a=1 or n-1. Thus each edge contributes at least binom(n-1,k-1), with equality for the star. Also every tree has index at most U_n=(n-1)binom(n,k), simply by dropping all subtractions. The sequence G_n is strictly increasing for n>=k.

Put H=floor(q/2), b=floor(q/10), L=ceil(log_2 p). If a=1 choose n_* as the largest integer <=q p/(100 L) with n_* congruent to H modulo q. If a>=2 use the largest integer <=q p/100 with that residue. For p sufficiently large uniformly in a, these choices give respectively

    qp/(200 L)<=n_*<=qp/(100 L)    (a=1),
    qp/200<=n_*<=qp/100            (a>=2).

They are >=k and b>=q/20, k>=q/2. For any k<=n<=n_*-b,

    U_n/G_(n_*)
       <= (n_*/k) binom(n,k)/binom(n_*,k)
       <= (n_*/k) (n/n_*)^k
       <= (n_*/k) exp(-k b/n_*).                       (5)

The binomial ratio bound follows term by term from (n-j)/(n_*-j)<=n/n_* for j=0,...,k-1. If a=1, k b/n_* >= (100/40) L >= 2.5 log p. If a>=2, the exponent is at least 2.5 q/p>=2.5 p. In either case n_*/k<=p for large p, so (5) is <1. Orders n<k have zero index and cannot attain positive indices in the interval below.

Consider the full integer interval

    I=[G_(n_*), G_(n_*+1)-1].

Any tree attaining an element of I must have n<=n_* by the star minimum and n>n_*-b by (5). All these orders have residues h between H-b+1 and H, hence q/3<=h<=2q/3 (no wrap) for large q, and all satisfy n<=qp/100. Therefore Section 2 excludes the same half of residue classes modulo p for *every* possible tree order. This step is essential: a residue obstruction at only one fixed order would not establish a missing index among all trees.

## 4. Counting exceptions and taking logarithms

Let Delta=G_(n_*+1)-G_(n_*). Since G_(n+1)=n binom(n,k-1)>=(n/(n-1))G_n,

    Delta>=G_(n_*)/(n_*-1)=binom(n_*-1,k-1).

For large p this is >4p. Any interval of Delta consecutive integers contains at least floor(Delta/p) floor(p/2)>=Delta/4 members in the forbidden residue classes. Thus

    e(k)>=Delta/4>=binom(n_*-1,k-1)/4,
    N0(k)>=G_(n_*).

The elementary inequality binom(N,m)>=(N/m)^m follows by bounding each factor (N-j)/(m-j)>=N/m. With a=1, (n_*-1)/(k-1)>=p/(C log p) for an absolute C, giving

    log e(k), log N0(k)
      >= (k-1)(log p-log log p-O(1))-log 4
       = k log k-k log log k-O(k).

For a>=2, (n_*-1)/(k-1)>=p/C and the same argument gives k log p-O(k), with absolute constants independent of a. This proves both conclusions. Infinitely many odd primes exist, so (1) rules out a uniform exponential upper bound.

## Evidence and scope

[Exact regression](../sims/check_lucas_laminar127.py) checks (3) by integer binomial arithmetic for small prime powers, the laminar count and modular cut identity on rooted trees, and the feasible-order boundary (5) by exact integer comparisons for selected larger primes. It is not the proof of the unbounded theorem. The lower bound is a subsequence theorem, not a uniform Omega(k log k) estimate over all even k. The earlier uniform exponential lower bound remains useful for arbitrary k. Independent reconstruction and external priority clearance are pending. No complete-original count change.
