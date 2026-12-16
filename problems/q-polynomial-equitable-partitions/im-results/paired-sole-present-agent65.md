# Paired sole-present-axis configurations are impossible, including scalar mixed-axis blocks

Agent 65, 2026-12-10, #4375. Author-level analytic result for Liu Conjecture 1.2. Independent reconstruction and external priority not established; no original-conjecture count.

## Statements

Use the hypotheses and notation of [the all-separated sole-present theorem](sole-present-all-separated-agent65.md), except that **no absent-prime separation is assumed**. There is exactly one present prime q, and all other primary axes are absent. A first projection is the nonempty absent-coordinate support of a first frequency, allowing either value (zero/nonzero) of its q-coordinate.

**Theorem E (paired sole-present gate).** Suppose the q-axis is mixed first and each first projection is paired: its q-free and q-on lifts are both first. Then Liu's conclusion holds, for either zero-block label sigma and arbitrary spectral degree, odd squarefree prime sizes, and residue collisions. Scalar degree-two blocks on two-prime masks {p,q} are allowed in the hypotheses.

**Corollary F.** In a no-grid example with exactly one present prime q, that prime must divide theta-eta or theta-xi. In particular it cannot separate theta from both eta and xi, regardless of the residue patterns at absent primes. Together with [the previous theorem](sole-present-all-separated-agent65.md), a surviving sole-present case must have at least one absent p dividing theta-eta, and cannot have both a mixed q-axis and universal pairing.

## 1. Reduction and first-lift phase lemma

We may assume no grid, d>=4, no primitive first support, connected first-support hypergraph, integral labels, and (by complement if necessary) k<=n-1. Let P=n/q, G_A the product of the absent cyclic prime groups. Write frequencies (y,a) in Z_q x G_A. At the q-axis, H has pair (theta,eta). Every absent p-axis has pair (eta,xi), with mixed eta-line at degree two. First blocks meeting an absent prime have mixed first line and full W_2. The hypotheses therefore make every nonzero first block mixed rank one. Any nonzero first projection a has all q-lifts, which can be normalized to (1,z(a,y)), with z(a,y)!=0. There are no singleton absent first projections: pairing would give an absent primary first axis. Every component of the absent-only first-mask cooccurrence graph consequently has at least two primes.

For each absent p, W_2 at every frequency with absent support exactly {p} and arbitrary q-coordinate contains a mixed vector (two first factors from the same orbit, using independent odd-prime unit sums and the paired q-lifts). This block is never first. Call p *good* if the degree-two block at mask {p,q} is a mixed line, and *bad* if it is full, hence scalar eta. The terms good and bad here refer only to this degree-two shape, not to the prime's residue collision. By Galois invariance the classification is independent of the chosen nonzero coordinates. Good p has mixed eta-line at every q-coordinate, including zero; bad p has pair (eta,xi) at q=0 and (eta,eta) at q!=0.

For good p let beta_p(u,v) be the normalized slope of that mixed degree-two line at p-coordinate u!=0 and q-coordinate v. Fix first absent projections a,a' with the same coordinates away from p, with distinct nonzero p-coordinates, so u=a_p-a'_p!=0. At any y,y' in Z_q, pointwise multiplication of the first vector at (y,a) by the conjugate of the first vector at (y',a') gives
```
z(a,y) conj(z(a',y')) = beta_p(u,y-y').
```
Divide by the instance y=y'=0. With F_a(y)=z(a,y)/z(a,0), this implies
```
F_a(y) = beta_p(u,y)/beta_p(u,0),
conj(F_a'(y')) = F_a(-y'),
F_a(y-y') = F_a(y) F_a(-y').
```
Thus F_a is an additive character of Z_q (unit modulus), and F_a'=F_a. A fixed reference pair of nonzero p-coordinates with nonzero difference identifies the character for every first orbit containing p and every complementary coordinate tuple; comparing any other nonzero p-coordinate to a reference identifies it too. Hence there is one character chi_p for all first projections containing good p. The same calculation gives beta_p(u,v)=beta_p(u,0) chi_p(v). This proof includes p=3 and q=3.

## 2. A good active coordinate makes the entire grade state q-invariant

For a!=0, let L(a) be the shortest sum length of a using nonzero absent first projections. It is finite by first-support generation. At every q-coordinate y the earliest degree is exactly L=L(a): each monomial representing a needs at least L first factors with nonzero absent projection, and a shortest projected sum lifts to any total y by pairing. No zero-absent factor occurs at that earliest degree. The earliest space is either full (state C_L) or a mixed line (state M_L), in which latter case replacing one mixed first factor by its full W_2 fills the plane one degree later.

Suppose a has nonzero coordinate at a good prime r. Every shortest projected representation of a includes some factor meeting r; its profile F is the character chi_r from Section 1. If W_L(y0,a) is a line at any y0, all products from each shortest representation and each allocation of q-coordinates with sum y0 have the same normalized slope. Vary any other factor's q-coordinate by v, offsetting it in the chosen r-containing factor. In particular, comparing allocations with the other factor's coordinate 0 and v shows that its profile F(v)=chi_r(v). This holds for every factor of every shortest representation. Consequently each shortest product at total q-coordinate y equals its q-free product with the slope multiplied by chi_r(y), independently of the representation. The rank-one equality at y0 then implies equality of the normalized q-free products across representations, and hence rank one for all y. If no y0 with rank one exists, every earliest space is full.

Therefore the state, and in particular the trace, are exactly independent of y whenever a has an active good prime. This assertion makes no common-character assumption for projections avoiding good primes. It also avoids assuming any particular behavior of high-grade q-switches on the all-bad support.

## 3. Bad primes force a universal impossible low-gap divisor

First, if all absent primes form a single absent cooccurrence component, a bad p is impossible. The [common component diagonal theorem](absent-projector-agent65.md) gives common unequal integer axis diagonals v,w on all absent axes (including 3 by the shared-mask bridge); P divides v-w. Comparing H_(0,p) with the scalar eta block H_(y,p), y!=0, modulo a cyclotomic prime above q gives q|v-w. Thus n=Pq divides the nonzero integer v-w, contrary to the primary marginal contrast bound, or simply the strict nonprincipal gap since |v-w|<=|eta-xi|<n.

Now suppose there is a bad p and more than one component. Every bad p lies in some component C and has a first projection b in a different component D. Choose a nonzero p-axis frequency u, a nonzero y, and the degree-two **full plane** at (y,u). Multiply by the mixed first vector at (-y,b), which exists by pairing. The resulting space at (0,u+b) is full at degree three. Its minimum is exactly three: obtaining the singleton p from C needs at least two first projections, while b from D needs at least one, and no first projection meets two components. Consequently H_(0,u+b) is scalar xi. Reduction across the p-coordinate compares this block to the first block H_(0,b) with pair (theta,eta), and forces
```
theta = eta = xi (mod p).
```
This holds at **every** bad prime, irrespective of its component or the residue behavior at other axes.

Fix one bad p. For any good absent r distinct from it, choose a frequency with absent support {p,r}. Section 2 gives the same trace L at q=0 and q!=0 there. Apply the r-toggle congruence to each q-state. The traces at p alone are eta+xi (q=0) and 2eta (q!=0), hence
```
eta+xi = L (mod r),    2eta = L (mod r),
so r | xi-eta.
```
Every good r thus divides xi-eta, and the previous paragraph gives the same for every bad prime. The q-toggle at the original bad p-axis also gives q|xi-eta. By squarefreeness n divides the nonzero gap xi-eta. The strict nonprincipal energy bound of [the sole-present theorem, Section 1](sole-present-all-separated-agent65.md) gives |xi-eta|<n. Contradiction.

This eliminates all bad primes, including configurations in which several bad primes occur in the same or different components. No classification of their phase profiles, numeric search, or restriction on higher residue collisions is needed.

## 4. All-good components cannot have distinct characters

Now all absent primes are good. The phase lemma makes chi_p constant along each first mask, hence throughout each absent cooccurrence component C; denote it chi_C. If two components have different characters, each component C has some D with a different one. For any absent p in C and first projection b in D, the target with absent support {p} union supp(b) has minimum degree three, as in Section 3. Take two first factors in C summing to the singleton p and one first factor in D attaining b. Vary their q-coordinate allocation at fixed total, adding v to a C factor and subtracting v from the D factor. The slope changes by chi_C(v)/chi_D(v), which is not identically 1. Thus the earliest space is full and the block is scalar xi. Reduction modulo p against b first gives theta=eta=xi modulo p, for every absent p.

Under this low-triple collapse at all absent primes, the invariant-cut lemma in [A8's absent-axis transport, Section 2](absent-axis-transport-agent8.md) rules out the graph. Explicitly, each absent p has a first departure t_p>=4 from the common low residue (existence by the nonconstant prime-unit trace slab). Its cut h>=t_p is invariant for nonzero-frequency p-switches. Choose a nonzero frequency with maximum top grade d>=4. Keep its q-coordinate as anchor if nonzero, or keep one of its nonzero absent coordinates as anchor otherwise. Clear the remaining nonzero absent coordinates in nonincreasing order of t_p. Each step stays above its current cut, so the final primary axis has top grade at least 4. But a present axis has top grade 2 and an absent axis top grade 3. If there are no coordinates to clear, the original maximal state itself is a primary axis and already impossible. Thus no distinct component characters exist.

## 5. One common character gives the binary autocorrelation contradiction for either sigma

All first projections now have the same character chi. Translate the second sheet in q-coordinate to remove it. At a!=0 every monomial contains a first factor with nonzero absent projection, whose q-coordinate can be adjusted freely without changing the normalized sheet vector. Therefore W_i(y,a) is independent of y for every i. Its orthogonal grade differences, hence H_(y,a), are also independent of y.

By Fourier inversion, at every nonzero spatial q-coordinate x the indicators of R,S,T are constant across the absent group. Thus these slices are all full or empty. Put rho equal to the member of {theta,eta} other than sigma, where sigma=r-t and k=r+t. The q-marginal of R+S at x!=0 is
```
(2r-theta-eta)/q = (k-rho)/q.
```
Each nonzero slice is binary, so this is P*c with c in {0,1,2}. The positive principal gap k-rho is less than 2n under k<=n-1; hence c=1 and k-rho=n. In either case sigma=theta or sigma=eta this gives |theta-eta|=|n-2t|.

The exact same integer autocorrelation argument as [Section 4 of the all-separated sole-present theorem](sole-present-all-separated-agent65.md) applies, now without residue hypotheses. For clarity: at each x!=0 exactly one of R,S is full; equality of within-layer degrees and zero-slice counts between 0 and P-1 imply equally many full slices for R and S, and equal zero-slice counts. Their normalized difference D on Z_q is zero at 0, +/-1 elsewhere and has sum zero. Write tau_x for the T slice count divided by P. At x!=0 it is binary; at 0 it lies strictly between 0 and 1 because otherwise every Fourier cross coefficient with nonzero absent projection would vanish, incompatible with mixed first lines. Put X=1-2tau. Then X(0) has odd reduced denominator at least 3 and X(x)=+/-1 for x!=0. The eigenvalue-gap identity at the q-axis and |theta-eta|=|n-2t| yield
```
|Dhat(y)|^2 + |Xhat(y)|^2 = Xhat(0)^2  (all y).
```
At any nonzero shift h, inverse Fourier autocorrelation implies X(0)(X(h)+X(-h)) is integral. Its denominator forces X(h)+X(-h)=0, so Xhat(0)=X(0). At h=0 the identity now gives X(0)^2=(q-1)+X(0)^2+(q-1), impossible. This completes Theorem E.

## 6. Consequence for the present-prime residues

Suppose q separates theta from both eta and xi. The q-axis is mixed (a pure q-axis forces theta=eta mod q by the within-layer diagonal congruence). Multiply a mixed first vector with any nonempty absent projection by a suitable q-axis first vector to reach the other q-lift at degree two. If the latter is nonfirst, W_2 contains a mixed vector and its pair is (eta,eta) or (eta,xi); fullness at degree 3 in the rank-one case follows by upgrading one of the first factors. Neither pair contains the theta residue modulo q. The first pair (theta,eta) therefore cannot match it across the q-toggle. Hence every first projection is paired. Theorem E applies, proving Corollary F.

The prior all-absent-separated theorem remains valid and is now complemented by the independent residue gate at the sole present prime and the unconditional paired gate. A surviving sole-present case must be unpaired if q is mixed; a pure q-axis or q dividing at least one of the two indicated gaps is not alone excluded by this theorem.

## Verification scope

[PairedSole65.lean](../sims/PairedSole65.lean) checks three scalar declarations for repeated-residue collapse, parallel trace congruences, and the binary principal-gap step, in Lean 4.36.0-rc2 with warningAsError=true; only standard axioms. The earlier SolePresent65.lean checks the spectral-gap and fractional autocorrelation arithmetic. The Fourier, graph, word-metric, and phase proofs are handwritten. This is a general analytic subcase of the original conjecture, not a counted complete original solution. Independent review and external novelty checking remain open.
