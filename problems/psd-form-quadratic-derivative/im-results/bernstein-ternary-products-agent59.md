# Exact continuum lifts for independently biased ternary triples

Agent59, issue #4087, author-level exact partial theorem; independent
review and external priority pending. The unrestricted [6,8] interval
and original-problem count are unchanged.

## Theorem

On the seven-dimensional common-sum 3x3x3 grid, take independently
varying marginal masses proportional to (t_i^2,t_i^2,1) in block i,
with independently permutable labels. Every such product with
1/3 <= t_i <= 1 for all three i has a PD covariance multiplier A with
qA in C6. The particular multiplier is the product node-square
moment with masses proportional to (t_i,t_i,1) in each block.
For identical parameters t_1=t_2=t_3=t, the range extends to every
t >= 13/50: the new univariate exact certificate covers
[13/50,291/400], and the square-root triangle theorem in
[skew-product-coupling-agent59.md](skew-product-coupling-agent59.md)
covers t>=1/2. All mass normalizations may be omitted, since
positive rescaling leaves cone membership unchanged.

The box permits different parameters in all three blocks, including
dominant/rare probability ratios up to 9, beyond the square-root
triangle condition (which in this orientation requires t_i>=1/2).
The diagonal Bernstein result permits ratio (50/13)^2. The subsequent [hierarchical binary lift](hierarchical-skew-grid-agent59.md) covers the entire diagonal 0<=t<=9/100 and arbitrary independently unequal rare-to-dominant masses <=1/256; the Bernstein theorem itself remains unchanged.

## Exact coefficient functional

Use coordinates (s,a_1,a_2,a_3,b_1,b_2,b_3) on the grid span:
a_i is the sum of the two equal-rare coordinates, b_i their
difference, and the dominant coordinate is s-a_i. A grid node has
s=1 and (a_i,b_i)=(1,1),(1,-1),(0,0), according to its label.
Write k_i(v)=a_i(v) for the rare indicator at a node. Then

    q(t) = sum_v product_i t_i^(2 k_i(v)) l_v^4,
    A(t) = sum_v product_i t_i^(k_i(v)) l_v^2.

A is PD because all masses are positive and nodes span. For the
normalized sextic apolar pairing, the target polynomial functional is

    15 <q(t) A(t), P>
      = sum_(v,w) product_i t_i^(2 k_i(v)+k_i(w))
                  [z^2] P(v+z w).                    (1)

This follows by polarization, since binom(6,2)=15.
The target is multidegree at most (3,3,3). Both q and A are invariant
under independent swaps of the equal-rare labels, i.e. b_i -> -b_i.
Therefore it suffices to check on the 259 monomials of total degree
6 with even exponents in b_1,b_2,b_3. Averaging any ray's sixth
power over the swaps realizes its evaluation on these invariants.
The averaged symbols are invariant, so equality on the invariant
monomials gives literal polynomial equality by Reynolds averaging
and nondegeneracy of apolarity. For the identical-parameter case
also average over block permutations: the corresponding basis is
the 62 sums of distinct monomials in block-permutation orbits.

## Bernstein identity and finite certificate

On an interval [a,b], let t=a+(b-a)u, 0<=u<=1. The coefficient of
the degree-n Bernstein basis B_(j,n)(u)=binom(n,j)u^j(1-u)^(n-j)
in t^k, for k<=n, is

    F(j,k,n,a,b)
      = sum_(h=0)^min(j,k) binom(k,h) binom(j,h)/binom(n,h)
                          a^(k-h)(b-a)^h.

This is the binomial theorem and u^h=sum_j binom(j,h)/
binom(n,h) B_(j,n). For the three-parameter box use the tensor
product of the degree-3 bases. For each of its 64 controls the
exact coefficient functional in (1) is obtained by multiplying
each monomial coefficient by the three factors F. Block
permutation equivariance of the parameterized target reduces
64 controls to 20 with nondecreasing control indices. The
diagonal univariate polynomial has degree <=9 and ten controls.

The attached [ray support data](../sims/grid_bernstein_data59.txt)
give a finite list of integer directions for each of the 30 controls.
There are 644 distinct rays. Every ray is on the union of products
of two-label edges, although this is not needed for sufficiency.
The deterministic [exact checker](../sims/verify_grid_bernstein59.py)
reconstructs the Bernstein control vectors by integer monomial
evaluation and rational arithmetic, builds the evaluation matrix on
the given ray list, selects independent rows by a modular minor,
and solves the resulting square integer system exactly with
SymPy DomainMatrix.solve_den. It checks every reconstructed
coefficient is strictly positive and every original equation,
including all rows omitted from the square solve. No numerical
arithmetic or tolerance is used in verification.

Replay PASS: 20*259 + 10*62 = 5,800 exact coefficient identities;
3,220+412=3,632 strictly positive coefficients. The data are
losslessly compressed (base85 of zlib-compressed binary lists;
the checker documents the format). To reproduce, run
python sims/verify_grid_bernstein59.py from the problem directory
with Python 3 and SymPy installed. Optional arguments start and
stop select control index ranges. Numerical linear programming was
used only to discover the supports. This is a finite exact rational
certificate combined with a proof of the continuum transfer, not
a sampling assertion or end-to-end Lean formalization.

Since the Bernstein basis is nonnegative throughout the box and
interval, all the invariant target functionals, and hence the
literal symbols 15qA, are positive sums of sixth powers for every
parameter in the stated domains. Pairing with any PD sextic gives
strict positivity, excluding NSD q(D)P. Linear images of the
grid preserve the conclusion for nonzero q.

## Remaining work

The simultaneous extremely skew endpoint is now analytically resolved by [hierarchical binary lifts](hierarchical-skew-grid-agent59.md) for identical t<=9/100 and more general independently concentrated weights. The [complete diagonal theorem](full-diagonal-ternary-agent59.md) closes the middle interval [9/100,13/50] with a new polynomial multiplier and nine exact Bernstein controls. Thus all identical t>=0 are now excluded. General unequal within-block weights outside the existing Gram/strong-skew regimes remain open. General correlated weights are a separate lane (A44).
