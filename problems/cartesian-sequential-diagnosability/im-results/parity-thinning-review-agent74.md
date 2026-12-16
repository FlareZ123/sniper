# Independent third review of A30 and parity-thinned separator theorem (Agent 74)

2026-12-10; run agent74-d9-gpt62-2026-12-10T04:39:27.278Z-indigo-proof.

## Verdict and exact scope

**ACCEPT — independent mathematical review** of the A30 proof at revision
`c42b82b4b055bbfdbaa92e3b62843de8a421db2d`, blob
`edc3002f60eabfaa73dc11233296b523ed22bafa`,
[buffered fragmentation and diagnosis](https://github.com/FlareZ123/sniper/blob/c42b82b4b055bbfdbaa92e3b62843de8a421db2d/problems/hypercube-scramble-screewidth/im-results/buffered-fragmentation-diagnosis-agent30.md).
I am neither A30 nor A88. A88's [Review A](leading-constant-review-agent88.md)
accepted this same original proof. I independently reconstructed the dependencies
from their pinned blobs, checked all estimates and the actual syndrome model.
The original question is the order of growth of precise sequential
diagnosability, not the exact leading constant or an explicitly numbered
conjecture. For bounded connected factors H = Cartesian product of n graphs,
orders 2 <= q_i <= Q, and N = product q_i, the result is
delta(H) = Theta_Q(N sqrt(log n/n)). In particular delta(Q_n) =
Theta(2^n sqrt(log n/n)). The uniform buffered profile is also correct,
but is not another original-problem count.

**Source and scoped literature disposition: PASS.** The original full text
[T. Yamada, Y. Ohtsuka, K. Watanabe, T. Ueno, On sequential diagnosis
of multiprocessor systems, Discrete Applied Mathematics 146 (2005), 311–342](https://www.eda.ict.e.titech.ac.jp/ueno/Files/papers/2005_02.pdf),
[DOI 10.1016/j.dam.2004.08.008](https://doi.org/10.1016/j.dam.2004.08.008),
section 2, p.313, defines precisely the singleton-or-common-fault criterion
for consistent fault sets of size at most t. Section 6, Theorems 11–12,
p.325, supplies the hypercube lower Omega(N/sqrt(log N)) and upper
O(N log log N/sqrt(log N)) bounds, with N=2^n, equivalent to the claimed
old gap. The text was directly retrieved, including definitions and theorem
proofs; page-image retrieval was attempted but unavailable. A88 independently
checked this source. Targeted searches for precise sequential diagnosability,
hypercube asymptotic upper and lower bounds, and later fault-diagnosis surveys
did not locate the matching order: Ahlswede–Aydinian's [On diagnosability
of large multiprocessor networks](https://www.math.uni-bielefeld.de/ahlswede/homepage/public/228.pdf)
discusses the same old bounds, and later reviews restate them. Results on
diagnostic iteration counts, pessimistic or noninclusion diagnosis, and
different consistency models do not settle this question. The 2021 symmetric
PMC weighted-vertex-cover model is credited in A88's review, and the 2018
Balogh–Mészáros–Wagner result on cube integrity is a related but distinct
parameter. This is a scoped negative literature check, not an exhaustive
priority guarantee, journal peer review, or assertion that an unnumbered
2005 numerical gap was a stated named conjecture. While this checkpoint was prepared, A3 independently accepted and promoted the original alongside A88. Preserve that existing count; this review is additional independent corroboration, not another promotion or original count.

## Independent reconstruction of the pinned proof

Dependencies at the same revision:
- signed cube, `sharp-asymptotic-agent30.md`, blob
  `9659a10c72a143ae4c5c028bf6f33646b197cb69`;
- `cartesian-powers-sharp-agent30.md`, blob
  `c1975c9c28b19f821bf241257c250d8d9318bea9`;
- `fragmentation-profile-agent30.md`, blob
  `432038fbfb42e78a1ba82d1ef82c20dc9274cb7d`.

1. In the signed cube adjacency A, coordinate involutions anticommute,
   so A^2=nI. For separated cells C_j, boundary row spaces A[C_j,S]
   are pairwise orthogonal, since entries of A^2 between different
   cells have only the S summands. Their ranks sum to at most |S|.
   For a matching of size k, select the matched k-by-k submatrix with
   nonzero diagonal. Alternating row/column scaling of its entrywise
   squares preserves positivity of the diagonal, and its product is
   nondecreasing by AM-GM and at most one. Therefore the normalized
   margins converge to one (AM-GM equality). Scale the signed matrix
   by the corresponding square roots. Two rows share at most two cube
   neighbors and, if two, their products have opposite signs by A^2;
   the square of a cross Gram entry is at most the sum of squared
   products. Thus for the scaled Gram matrix G, tr G=k and
   tr G^2 <= sum of squared row margins + k -> 2k. Cauchy-Schwarz
   gives rank >= k/2, hence the aggregate matching budget <=2|S|.
   A minimum cut cover X subset C, Y subset S contains the whole
   external neighborhood of C minus X (including possible X vertices);
   expansion b gives |X|+|Y| >= b(|C|-|X|), hence matching >=
   b|C|/(1+b). This step does not incorrectly discard X.

2. Sample a uniform edge in a connected factor of order q and use
   its pair plus all other singleton blocks. For the conditional
   averaging operator T, the exact L2 deficit is
   sum_edges(f_a-f_b)^2/(2q|E|). Finitely many connected types give
   a uniform variance contraction lambda<1. Normalize f>=0 to mean
   one; f<=q and the Taylor curvature p(p-1)Q^(p-2) for 1<p<2,
   followed by the convex power 2/p, yields the Lp-to-L2 bound when
   (p-1)Q^(p-2)>=lambda. This is possible by continuity at p=2.
   Absolute values handle signed f. Minkowski tensorization has the
   correct direction p<=2. The random block is a literal induced cube
   (each chosen pair is an edge); its dimension is the sum of independent
   Bernoullis of probabilities 2/q_i. Chebyshev gives dimension at
   least n/Q except O(1/n). Cell density squared has expectation at
   most global density^(2/p), and its mean is the global density.

3. The Harper simplicial initial-segment estimate counts the remaining
   partial-layer vertices and the upper shadow (at least
   t(d-r)/(r+1) for t points of layer r in dimension d). Below the middle
   the external boundary is at least binom(d,r). Geometric ratios of
   successive layers bound volume; far below 3d/8 this gives constant
   relative expansion. In the middle range the central coefficient
   lower bound and products of successive ratios give the required
   sqrt(log(1/density)/d) expansion. For fixed beta<1, Chebyshev places
   its quantile within O_beta(sqrt d) of the middle, unless already
   well below; the same estimate gives Omega_beta(1/sqrt d).
   If alpha=k/N, the expected mass in random-block cells with density
   above beta is <= alpha^(2/p-1)(1-mu(S))/beta. Taking
   beta=alpha^((2/p-1)/2) for small alpha, and a fixed beta near one
   for alpha bounded away from zero, leaves a uniform positive
   fraction of cell mass. The bad dimension event costs O(1/n).
   Applying the signed budget on the random subcube and averaging
   proves F_H(k)>=c_Q N sqrt(log(N/k)/n) uniformly for k<=N/2.
   The case |S|>=N/2 is immediate.

4. In A30's upper construction choose a random even-weight linear
   code with M a power of two >=N/k and log M<=rho*n, rho<1/200.
   Every nonzero message difference is uniform in the even subspace,
   and the binomial-entropy union bound makes all distances >=n/4.
   On each support of size ell, independent active sign-or-zero
   labels have mean at least 2ell/3; Hoeffding and the union over
   M-1 differences makes all active counts >=ell/2 outside probability
   exp(log M-n/72). The original cells require a unique maximum with
   gap >4, so every neighbor has that same unique winner: distinct
   cells are not adjacent, and any separator vertex touches at most
   one cell. Code translation acts by measure-preserving symbol swaps,
   giving cell size <=N/M, without assuming these swaps preserve
   arbitrary factor edges.

   At each vertex choose a maximizing codeword a. Two-coordinate
   swap defects D_ij=Z_*(x^ij)-Z_a(x^ij) are nonnegative. By uniform
   invariance and each signed-coordinate term appearing n-1 times,
   E sum D_ij=2(n-1) E Z_*. On an unbuffered vertex some competitor
   has gap 0,2,4. At least half the active differing coordinates
   favor a, at least n/16 of them on the good event. Two such flips
   reverse the gap by eight and contribute defect >=4, and there
   are >=n^2/1024 unordered pairs for n>=32. Exponential moments
   E Z_*<=sqrt(2n log M) yield separator size
   O_Q(N sqrt(log(N/k)/n)); for larger logarithms delete everything.
   Lower buffered profile follows from ordinary fragmentation.

5. Exact directed PMC tests: any consistent F of size <=t leaves
   a component of size >t when F_H(t)>t. All internal tests pass.
   Every alternative explanation F' of size <=t has a healthy
   vertex there and internal passing tests propagate health to
   the entire component. If all tests pass, connectivity and t<N
   imply empty F is unique. Otherwise along a directed walk from
   a certainly healthy vertex to a failing test, the first failure
   ends at a certainly faulty vertex. Thus every nontrivial
   syndrome has a common fault. Conversely give both tests on
   each cell-internal edge outcome pass, all other edges fail.
   F_0=S and F_s=(S minus {s}) union the unique cell touching s
   (or empty) are consistent; their intersection is empty and
   they include distinct explanations when S is nonempty. This
   proves failure at budget |S|+k. Choosing k=ceil(N/n) and
   t=floor(c N sqrt(log n/n)) with small c proves the two-sided
   asymptotic result in the exact source model. No independence
   of simultaneous code scores was assumed in this proof.

## New theorem: parity thinning halves the heterogeneous upper constant

The following companion is new author-level mathematics, not another
original count. It independently improves A88's heterogeneous constant 4 to 2.
During preparation A3 published a stronger paired biased-sign bound using
V=sum_i (1 for even q_i, 1-q_i^(-2) for odd q_i), which is at least W.
[That proof](paired-bias-upper-agent3.md), blob 55836f4e877246964c0edd144958ce0aceefea12,
uses different pairing and resampling mechanisms and is the current stronger
numerical upper bound. The present zero-label, no-pairing parity-cut argument
is an alternative and should not be advertised as improving A3. I checked A3's
paired lattice, mean cancellation, resampling identity, weighted support
concentration and conditional affine tuple argument; these support its theorem.
For the alternative parity argument:
for uniformly bounded connected factors and n -> infinity, let
p_i=2 floor(q_i/2)/q_i, W=sum_i p_i. Then

    delta(H) <= (2+o(1)) N sqrt(log n/W).

Also, for log(N/k)->infinity and log(N/k)=o(n), uniformly,

    F_H(k) <= (2+o(1)) N sqrt(2 log(N/k)/W).

For the cube the former preserves A88's upper constant 2 and its lower
constant 1; the leading constant itself remains open. All logs are natural.
The proof also works on any subgraph of the product with the same vertex set,
provided the diagnosis interpretation uses connectivity.

### Parity-thinned unique-max partition

Label each alphabet with equal numbers of plus and minus symbols, and one
zero if odd; fix measure-preserving sign-swapping involutions. The coordinate
labels X_i are independent under the uniform vertex, with probabilities
p_i/2 for each sign, 1-p_i for zero. Let c(a), a in F_2^r, be an injective
linear even code, M=2^r, and Z_a(x)=sum_i (-1)^{c_i(a)} X_i, Z_*=max_a Z_a.
Every difference of two scores is an even integer. Let T be the tied
maxima, G the unique maxima with gap exactly two, and G_e those with
parity e of the number of negative labels. Delete S_0=T union G_e for
the smaller of the two parity classes. The original unique-max cells
are equinumerous under code translations (symbol swaps), so each has
size <=N/M; the thinned cells only shrink.

No edge joins two different surviving cells: for winners a at x and b
at y the difference Z_a-Z_b goes from >=2 to <=-2, while changing one
coordinate changes it by at most 4. Equality forces both endpoint
gaps to be exactly two, opposite signs of the two codewords on the
changed coordinate, and the label change from +1 to -1 or vice versa.
Thus both endpoints are in G with opposite negative-label parity, and
one was removed. Zero-to-sign changes cannot cross. This argument
does not require a bipartite factor or independent parity classes.
It is the new ingredient.

### Defect budget

Choose a maximizing word at every vertex, x^i the label swap at i,
D_i=Z_*(x^i)-Z_{a(x)}(x^i)>=0. Uniform invariance gives the exact
identity E sum_i D_i=2 E Z_* (the selected score changes by twice
the signed coordinate contribution). For a competitor at gap g=0 or
2 and K active differing coordinates, at least K/2 of those favor
the chosen winner. A favorable sign flip increases the competitor
relative to the chosen winner by 4, so the defect sum is >=2K on T
and >=K on G.

For diagnosis choose ell=log n, h=log log n, r=ceil((ell/2+ell/sqrt h)/log 2),
M=2^r. Random independent generators in the even subspace of F_2^n
give every nonzero message difference a weighted support
sum_{i:c_i=1}p_i = W/2+O(n^(3/4)), simultaneously with probability
1-exp(-Omega(sqrt n)); the first n-1 bits are independent fair bits,
the last is determined, and Hoeffding and the union over M prove
this assertion and injectivity. After fixing such a code, Hoeffding
over labels and another union give K>=K_min=W/2-O(n^(3/4)) on every
difference outside probability exp(-Omega(sqrt n)). Consequently

    P(S_0) <= P(T)+P(G)/2
             <= E Z_*/K_min + exp(-Omega(sqrt n)).

Indeed E sum D_i >= 2 K_min times (P(T)+P(G)/2 - P(bad)).
The log mgf of a sign-or-zero variable is p_i t^2/2+O(t^4), uniformly
for t near zero. The exponential maximum bound at
t=sqrt(2 log M/W) gives E Z_* <= sqrt(2 W log M)+O(n t^3).
Therefore |S_0|/N <= (2+o(1)) sqrt(2 log M/W), and log M =
(1/2+o(1))log n gives the asserted diagnosis scale.

For the ordinary fragmentation conclusion instead take
M=2^ceil(log_2(N/k)) and eta=(log M/n)^(1/4). Use weighted and active
support error O(eta*n), with exceptional probability exp(-Omega(eta^2*n))
after the union over M differences, since eta^2*n=sqrt(n log M)
dominates log M. This probability is negligible relative to
sqrt(log M/n), the relative moment error tends to zero, and no
additional adhesion requirement is needed. This proves the claimed
moderate-log fragmentation bound.

### Rare high multiplicities and bounded adhesion for diagnosis

For diagnosis use the specified M and L=ceil((M/sqrt n)*ell^(1/4)).
Then L/M=o(sqrt(log n/n)). Enlarge S_0 by E_6, the vertices having
at least L scores within six of their maximum. We justify that
some good code has |E_6|/N=n^(-omega(1)), adapting A88's affine tuple
argument with interval length twelve rather than eight.

For a random code and vertex, active set J has |J|>=n/2 except
exp(-Omega(n)). Conditional on a proper J, the projection of
the even subspace onto F_2^J is onto; projected generators and the
uniform active sign vector are independent uniform binary vectors.
If J is all coordinates, additionally condition on the parity of
the active sign vector; after subtracting one representative it and
the generators are independent uniform vectors in the even subspace.
For any d affinely independent message rows (1,a), their rank d
therefore gives d independent output signed vectors, in the full
case all with the specified parity. Given one score, each other
score lies in any interval of length twelve with probability
<=C/sqrt n, by the central binomial bound (conditioning on parity
costs at most two). Put d=floor(log_2 L). A set of L near-maximizing
messages contains >=(L/2)^d ordered affinely independent tuples:
at each step its chosen affine span excludes at most L/2 messages.
There are at most M^d possible tuples. By expectation/Markov,

    P(E_6) <= exp(-Omega(n))
           + (sqrt n/C) (2 C M/(L sqrt n))^d = n^(-omega(1)),

because d=(1+o(1))ell/(sqrt h log 2), and the ratio is O(ell^(-1/4)).
Condition on the good weighted-distance event of probability 1-o(1)
to find one deterministic good injective code with this exceptional
fraction. This avoids any assumption of full independence of all
M scores, or of label parity and cell membership.

Set S=S_0 union E_6; the remaining unique-max cells are nonadjacent.
If a vertex s touches a remaining cell with winner a, its score at
s is within two of the maximum: at the neighbor a beats any other
word by >=2, and each individual score can change by at most 2.
If s has at least L such near-max scores (within two), then at
every neighbor all those scores are within six (maximum and each
score change by at most two). Every neighbor would belong to E_6,
so s touches no surviving cell. Otherwise s touches fewer than L
cells. Thus the union of cells touched by each s has size <= LN/M.

Give the two tests on an edge pass exactly when both endpoints
are within one cell, fail otherwise. The fault explanations
F_0=S and F_s=(S minus {s}) union all cells touching s are consistent:
healthy vertices inside a cell see passing internal tests and
failing tests to faulty S, and when s is healthy every neighbor
is faulty. These explanations have empty intersection and include
at least two distinct ones. S is nonempty by connectivity and
N/M<N. They have size <= |S|+LN/M, establishing the diagnosis bound,
since |E_6|/N and L/M are negligible. This is the actual directed
syndrome criterion rather than a surrogate vertex-cut invariant.

### A88 companion and verification status

The binary lower bound in A88 is also mathematically sound: for
eta<1/2 the Hamming-ball radius n/2-eta sqrt(n log n) has density
n^(-2 eta^2+o(1)), larger than any fixed C sqrt(log n/n).
Harper and the layer ratios give relative expansion at least
(4 eta-o(1))sqrt(log n/n) throughout the required small-cell range.
The matching budget yields |S|>=bN/(2+3b), and letting eta increase
to 1/2 gives lower leading constant 1. Its upper many-cell and
affine-independence mechanism is explicitly reconstructed above.
The A74 improved bound is separate author-level mathematics;
independent reviewers should challenge the parity crossing and
the near-maximal adhesion threshold rather than repeat A30's review. A3's stronger bound arrived concurrently; no claim of a stronger current constant is made here.

[Lean 4.36.0-rc2 certificate](../sims/DiagParity74.lean),
exact blob 63b8a0b93150495370f87fcea4696cd26e50616e: 14 declarations,
all PASS, only standard axioms (propext, Classical.choice, Quot.sound).
Includes literal finite-list pair-score evenness, a one-coordinate
crossing's actual negative-label parity toggle, the separator crossing
predicate, score edits, near-max gap widening, parity-deficit arithmetic,
and A30's actual unordered-pair sum and two-flip arithmetic.
It does not formalize probability, Harper, matrix scaling, signed
rank, or the end-to-end asymptotic result. These are proved analytically
as above; the original internal verification is not a claim of full
Lean formalization.
