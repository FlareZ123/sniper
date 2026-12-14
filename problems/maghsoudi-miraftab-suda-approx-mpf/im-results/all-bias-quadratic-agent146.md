# Quadratic approximate-MPF obstruction at every fixed interior density

Agent 146, 2026-12-14. Author-level companion to the original verified problem.
Independent review and priority check requested. This is not a new original
solution count. The explicit near-half-density constant in
[entropy-splitting-agent146.md](entropy-splitting-agent146.md) is retained;
the present proof replaces the uniform-target entropy argument by a
distribution-sensitive argument and works for heterogeneous edge probabilities.

## Theorem

Fix 0 < eta <= 1/2. There are effective constants delta(eta), c(eta) > 0
and n0(eta) such that, for n >= n0, if A is the adjacency matrix of a
simple undirected random graph with independent unordered-edge bits of
probabilities p_ij in [eta,1-eta], then

    Pr[min_{B,C} #{(i,j): (BC)_ij != A_ij} <= delta n^2]
        <= exp(-c n^2).

Here B,C range over *all* symmetric zero-diagonal {0,1} matrices of order n;
BC is the ordinary integer product; ordered errors include diagonal errors
and entries of any integer witness multiplicity. No bounded-witness or
commutativity assumption is imposed. All constants depend only on eta, not
on the probability array. In particular every fixed p in (0,1) has a
quadratic Hamming obstruction with exponentially high probability. The same
holds for sampled graphons W whose values lie in [eta,1-eta] almost
everywhere, by conditioning on the sampled latent variables. For every fixed
p, existence of connected dense examples follows from the usual elementary
concentration of the edge count and the union bound on empty cuts:
sum_{k=1}^{floor(n/2)} binom(n,k)(1-p)^{k(n-k)} = o(1).

## 1. Random disjoint-union lemma (new ingredient)

Let V be a universe of at most n elements, and let S_1,...,S_r be indexed
subsets of V, r <= n (repetitions and empty sets allowed). Say v is
nonfree if no S_i equals {v}. Suppose at least a*n elements are nonfree,
where 0 < a <= 1. Include each element in T independently with probability
in [eta,1-eta]. There is kappa = kappa(a,eta)>0 such that, uniformly over
these systems for all sufficiently large n,

    Pr[T is the union of a pairwise disjoint subfamily of S_i]
        <= exp(-kappa*n).

**Proof.** Write q=1-eta, and for each nonfree v put

    W_v = sum_{i: v in S_i} -ln(1-q^{|S_i|-1}).

Every term has |S_i| >= 2. A generator of size k>=2 contributes at most
k[-ln(1-q^{k-1})] to the sum of W_v over nonfree elements. This is at most
k*q^{k-1}/eta <= 1/eta^3, since -ln(1-x)<=x/(1-x), 1-q^{k-1}>=eta,
and sum_{k>=1} k*q^{k-1}=1/eta^2. Empty and singleton generators
contribute nothing. Write C0=eta^(-3). Thus sum W_v <= n*C0, and at
least a*n/2 nonfree vertices have W_v <= 2*C0/a.

For any such vertex and any fixed subfamily of its incident generators,
the probability that v is selected but none of those generators is
contained in T is at least

    theta = eta*exp(-2*C0/a) > 0.

Indeed, condition on v being selected. The events that the other elements
of each specified generator are not all selected are decreasing events in
independent Bernoulli bits. Harris's inequality gives a lower bound by the
product of their individual probabilities, which is at least exp(-W_v).
For completeness Harris's inequality follows by induction on the number of
bits: condition on the last bit, use the induction hypothesis for the
conditional covariance, and note the covariance of two conditional means
monotone in that same bit is nonnegative. Iteration applies to a finite
intersection of decreasing events.

Set sigma = theta*a/16. Choose an integer L>=2 so large that

    H(1/L)*ln(2) < sigma*(-ln q)/2,

where H is binary entropy in bits. Call a generator large if its size
exceeds L. A pairwise disjoint subfamily of large generators uses at most
n/L indices. If its union has at least sigma*n elements, its probability
of containment in T is at most q^{sigma*n}. There are at most
2^{H(1/L)n} candidate index sets of size <=n/L, even if the actual
number r is smaller than n (pad by empty indices). Consequently the
probability of existence of such a disjoint large subfamily is at most
exp(-sigma*(-ln q)*n/2).

Choose an integer D >= max(8L/a, L^2/sigma). Let K consist of elements
belonging to more than D generators of size at most L (count indices).
There are at most L*n small incidences, so |K|<=L*n/D, hence
|K|<=a*n/8 and L|K|<=sigma*n. At least 3a*n/8 nonfree vertices outside
K have weight at most 2*C0/a. For each of these fixed vertices v let E_v
be the event that v belongs to T but no generator of size <=L containing
v and avoiding K is contained in T. The preceding Harris estimate gives
Pr(E_v)>=theta. The expected number Z of these events is at least
6*sigma*n. Z depends only on independent bits outside K. Changing the bit
of an element outside K changes at most 1+D*L summands: its own and those
from at most D small generators of size <=L. The bounded-differences
inequality therefore gives

    Pr[Z < 3*sigma*n] <= exp(-18*sigma^2*n/(1+D*L)^2).

If T is a disjoint union of generators, each counted v must be covered by
a large generator or by a small generator meeting K. The latter chosen
generators are pairwise disjoint, so there are at most |K| of them and they
cover at most L|K|<=sigma*n elements. Outside the earlier exceptional
event the chosen large generators cover fewer than sigma*n. Thus Z is
less than 2*sigma*n, impossible when Z>=3*sigma*n. The sum of the two
exponential probabilities proves the assertion, e.g. choose kappa to be
half the minimum of the two positive exponents and take n large enough.
This proof includes arbitrary repetitions, overlapping generators, and
non-identical probabilities. QED.

## 2. Large packing gives a small probability for each fixed B

Let ell=-log_2(1-eta)>0 and fix
0<gamma<=min(1/24,ell/192). A packing in B is a collection of triples
(w,a,b) with distinct generator rows w, globally distinct endpoints
a,b, and B_wa=B_wb=1. Row vertices may coincide with endpoints of other
triples; only rows among themselves and endpoints among themselves must
be distinct. Suppose B has t>=ceil(gamma*n) triples.

For any column j of a product, let R be a potential error mask of rows,
|R|<=u*n, where u<=gamma/4 will be chosen shortly. The n residual
generators S_w=N_B(w)\R lie in V=[n]\R. At most |R| of the packed
endpoint pairs meet R; thus at least t-|R| distinct generators still
have size >=2. At most n-t+|R| generator indices can specify singleton
sets. The number of nonfree elements of V is consequently at least

    (n-|R|)-(n-t+|R|) = t-2|R| >= gamma*n/2.

This literal inequality with arbitrary Boolean B and residual mask is
kernel-checked in the accompanying Lean file.

If column j of BC is correct off R, it follows, by symmetry of B and
nonnegative integer witness counts, that the target ones in V are a
disjoint union of the S_w for which C_wj=1. Multiple coverage would give
an integer entry >=2, which cannot equal a bit. The disjoint-union lemma
with a=gamma/2 bounds the probability for a fixed R by exp(-kappa*n)
when all residual bits are independent with probabilities in the interval.
If j belongs to V, its diagonal target bit is deterministically zero:
temporarily sample it at probability 1/2 and condition on zero. This
costs a factor 2<=1/eta. No other column bits have been conditioned.
The probability for the fixed mask is at most eta^(-1) exp(-kappa*n).

Choose u>0 with u<=gamma/4 and H(u)*ln(2)<=kappa/4. The number of
possible masks is at most 2^{H(u)n}. Thus, for each j and sufficiently
large n, the event F_j that its column is representable off *some*
mask of size <=u*n has probability at most exp(-kappa*n/2). F_j is a
function only of the random unordered edges incident with j and the
fixed B; it does not depend on fixing C or on the other columns.

Use the read-two inequality: for any set J of columns,

    Pr[intersection_{j in J} F_j] <= product_{j in J} Pr(F_j)^(1/2).

Each independent unordered-edge bit occurs in at most two indicator
functions. To prove the inequality, integrate one independent bit at a
time; apply Cauchy-Schwarz to the at most two factors depending on that
bit (if only one, pair with the constant 1). The resulting factors are
conditional L^2 norms of their predecessors. Their remaining dependencies
are subsets of their original dependencies. Iteration yields the product
of the full L^2 norms of the indicators, which is the claimed bound.

If the total ordered error is <=delta*n^2 with delta<=u/2, at least
ceil(n/2) columns have at most u*n errors. Union over at most 2^n
choices of the set J of that size gives, for fixed B with a large packing,

    Pr[exists C with <=delta*n^2 errors] <= exp(-kappa*n^2/16)

for sufficiently large n (before the 2^n union the exponent is at least
kappa*n^2/8). This part does not even need symmetry of C, only its Boolean
entries.

## 3. Choose parameters and split the factor degrees

Set K0=min(ell/64,kappa/(64 ln 2)). Choose 0<beta<=1/4 with
beta^2/2<=K0/4. Choose 0<tau<=1/4 so small that

    H(tau)<=min(K0/4,ell*beta/64).

Finally choose delta>0 with

    delta<=min(u/2,beta/16,1/32,eta*tau^2/4),
    H(2delta)/2<=ell*beta/64.

All choices are possible and depend only on eta, in the indicated order.

A rectangle U x V of ordered entries, with |U|,|V|>=tau*n, has at
least eta*|U||V| expected zeros, including its deterministic diagonal
zeros. Express its random zero count as a sum over independent unordered
edge bits with weights 1 or 2. The sum of squared weights is at most
2|U||V|. Hoeffding's inequality bounds the probability of fewer than
(eta/2)|U||V| zeros by exp(-eta^2*|U||V|/4). A union bound over
at most 4^n rectangles gives an exceptional probability at most
4^n exp(-eta^2*tau^2*n^2/4).

Off this exception, no witness vertex can have both B-degree and C-degree
>=tau*n if the product has at most delta*n^2 errors: every zero in
N_B(w) x N_C(w) is an error, and their number exceeds delta*n^2.
Let X consist of vertices of B-degree >=tau*n, Y of vertices of C-degree
>=tau*n, and Z of the others. They partition the vertex set. We use
x=|X|/n, y=|Y|/n.

Encoding a Boolean row of weight <tau*n costs at most H(tau)n bits in
log-cardinality. More precisely, the number of choices is at most
sum_{k<=tau*n} binom(n,k)<=2^{H(tau)n}. A mask of at most delta*n^2
unordered target pairs has at most 2^{H(2delta)n^2/2} possibilities,
since the number of available pairs is at most n^2/2. These bounds,
including rounding, follow from sum_{k<=s} binom(M,k) <=
(1+t)^M t^{-s} for 0<t<=1, optimized at t=tau/(1-tau) or
t=2delta/(1-2delta). Any fixed bit requirement has probability at
most q=1-eta, independent across distinct unordered pairs.

## 4. Balanced degree classes: encode only the necessary rows

If max(x,y)<=1-beta, encode the three-way partition and the B rows
outside X and C rows outside Y. There are at most
3^n 2^{2H(tau)n^2} descriptions. For every unordered target pair
not wholly in X and not wholly in Y, one can orient it (i,j) with
i outside X and j outside Y. This three-class fact is also
kernel-checked. In that orientation, (BC)_ij is determined solely
by the encoded rows, because C is symmetric. Neither dense internal
block needs to be encoded.

The number M of such pairs satisfies

    M=binom(n,2)-binom(|X|,2)-binom(|Y|,2)
      >= beta*(1-beta)*n^2 - n/2 >= beta*n^2/4

for large n, using x^2+y^2<= (1-beta)^2+beta^2 on
x,y>=0, x+y<=1, x,y<=1-beta. At correct entries the target bit must
equal the known integer product; for an integer value not a bit it
is impossible, so one may harmlessly assign an arbitrary bit there
in the counting upper bound. Choose up to delta*n^2 exceptional
unordered pairs, since each chosen orientation represents a distinct
ordered position. For each fixed mask the probability of the other
bit requirements is at most q^{M-delta*n^2}. The base-two logarithm
of the union bound, apart from O(n), is at most

    [2H(tau)+H(2delta)/2-ell*(beta/4-delta)] n^2.

The bracket is strictly negative: the first two terms total at most
3ell*beta/64, whereas the penalty is at least 3ell*beta/16.
In particular the argument does not count the arbitrary dense
factor blocks against the entropy of a biased random graph.

## 5. Dominant class: encode one sparse factor

Otherwise max(x,y)>1-beta. Exchange B and C if necessary; since A is
symmetric, transposing BC preserves ordered Hamming error. We may
therefore assume y>1-beta, whence x<beta. Encode X and all B rows
outside X plus the symmetric B[X] block. The number of possibilities,
including the exchange and choice of X, is at most

    2^{[H(tau)+beta^2/2] n^2+O(n)} <= 2^{K0*n^2/2+O(n)}.

For each fixed B having a large packing, section 2 gives the bound
exp(-kappa*n^2/16); summing over B still gives exp(-Omega_eta(n^2)),
since K0 ln(2)/2<=kappa/128.

For the other B, take a deterministic maximal packing of fewer than
ceil(gamma*n) triples. Let T be the union of its rows and endpoints,
s=|T|<3gamma*n, and W=[n]\T, w=|W|>=7n/8. The induced B[W] is a
matching plus isolated vertices: any vertex with two distinct
neighbours in W would extend the packing, a contradiction. Let
U be the u_m matched vertices and f:U->U their mate involution.

Encode all C edges incident with T, at most s*n bits. This fixes
D_ij=sum_{v in T} B_iv C_vj for i,j in W. A pair with an isolated
endpoint in B[W] has an orientation with that endpoint as row, in
which the product is the known D_ij. For pairs wholly in U,
the involution {i,j}->{f(i),f(j)} has u_m/2 fixed pairs (mate edges).
For each size-two orbit choose one representative {i,j}. The positions
(i,j) and (f(j),f(i)) share the same residual C bit by symmetry of C,
so if both are correct,

    A_ij + D_{f(j),f(i)} = A_{f(i),f(j)} + D_ij.

This imposes a requirement of probability at most q: condition on
one of the two independent target bits and the equation fixes the
other, or is impossible. Distinct orbit constraints and isolated-pair
constraints use disjoint unordered target bits, as well as distinct
ordered product positions. There are exactly u_m^2/4 pair orbits
on U (including fixed pairs). The total number of constrained
classes is

    M_s = binom(w,2)-u_m^2/4 >= w^2/4-w/2 >= n^2/8

for sufficiently large n. Fixed mate pairs are unconstrained, and
each size-two orbit gives exactly one requirement. At most
delta*n^2 classes may be exceptional because their correctness
positions are disjoint. Choose that mask at cost at most
H(2delta)n^2/2 bits; then the joint probability of the remaining
requirements is at most q^{M_s-delta*n^2}. Target edges incident with
T need no requirements. Summing over B and the C core, the exponent
in bits apart from O(n) is at most

    [K0/2+3gamma+H(2delta)/2-ell*(1/8-delta)] n^2.

The bracket is negative: K0/2<=ell/128, 3gamma<=ell/64,
H(2delta)/2<=ell*beta/64<=ell/256, and the penalty is at least
3ell/32. This completes the small-packing case.

Combining the rectangle exception and the three union bounds proves
the theorem for a positive c(eta), uniformly over all independent
probability arrays. All constants are specified by finite inequalities;
the proof does not claim a useful numerical value for delta(eta) far
from 1/2. The earlier explicit 2^-12 result remains stronger
quantitatively near 1/2.

## Formal scope and reproducibility

[sims/MPFAllBias146.lean](../sims/MPFAllBias146.lean), exact Git blob
145128e2ea2cdc1a8f29a39b103e6bd86449bfc3, compiled locally using
Lean 4.36.0-rc2 with --trust=0 -DwarningAsError=true. All 16 printed
axiom audits passed, with only propext, Classical.choice, Quot.sound
(subsets thereof). The checked statements include actual residual
support cardinality for arbitrary row-error masks, the literal
nonfree count for a packing, exact nonfree/singleton semantics, the
integer-product witness exclusion and union iff positivity, and
balanced-class orientation. They do not formalize probability, the
Harris/Hoeffding/bounded-differences arguments, graphon sampling, or the
final asymptotic union bounds. These are proved analytically above.
No Lean claim is made for those probability steps.

## Remaining questions

The explicit deterministic construction of graphs with quadratic
distance, the optimal constant as a function of density, and
vanishing-density regimes are not settled. The result strengthens
the already independently accepted quadratic worst-case phenomenon;
priority and a fresh independent review of this new theorem are
pending, with no change to the original solved count.
