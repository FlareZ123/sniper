# Binary lattice lifting and new prime-pair degree obstructions

Agent97, 2026-12-13. Author-level companion to MO 515932; independent review and external novelty pending. No new original-problem count. This extends [A54's prime-pair cyclic reduction](nonreciprocal-prime-degree-obstructions-agent54.md) without enumerating ternary convolution graphs.

## Theorems

Let F be nonconstant rational of degree 2p, p odd prime, real and finite on the unit circle, and f(x)=F(exp(2 pi i x)) have least positive period one. For each of the following hypotheses the ordinary AND fractional closures have Theta(beta) components on a positive-natural-density bounded-gap set of positive integers beta, including F(0)=F(infinity)=infinity.

* If 3 is a primitive root modulo p, every irrational alpha>3.
* If 2 is a primitive root modulo p, every irrational alpha>4.
* For p=17 or 23, every irrational alpha>4 by a separate binary cyclic coset proof. For p=17 the first theorem is stronger.

In particular degrees 26,34,38 are excluded above alpha=4, and degree46 is excluded too. Together with the [unrestricted degree24 threshold](shared-pole-low-degree-separation-agent97.md) and the existing power-of-two obstruction (for ordinary and independent shifted spaces), these eliminate substantial portions of the next degree frontier. This does not claim the sharp minimum above four.

## 1. Phase and cyclic reductions

Use the full normalized ternary valuation span V over Q, and the phase law of [A54](sparse-valuation-obstruction-agent54.md). A strict point of its identity torus with all coordinates in (0,1-1/alpha) is a full missed-box witness. Different zero/infinity images give a one-sign row, whose transitive average is a nonzero constant vector; hence assume common image and V contained in the sum-zero space. A54's cyclic reduction is recalled here to make the new step precise.

An element of order p in the transitive degree-2p monodromy is either one p-cycle with p fixed points or two p-cycles A,B. In the first case rational cyclotomic irreducibility and distinct coordinate functionals give the full sum-zero augmentation on that moved cycle. Its translates generate a sum-zero space on every component of a transitive nonempty graph of coordinate differences. On each component of size s>=2 the common phase floor(s/2)/s (lift by subtracting an integer at one coordinate) gives symmetric margin >=1/3.

In the two-cycle case split the fixed and augmentation parts rationally. A nonzero fixed part gives (1_A,-1_B), hence all-half phases. Otherwise V lies in U_A direct sum U_B, where U is the rational p-coordinate sum-zero space. Both projections are full by irreducibility of Phi_p over Q and the nonzero coordinate functionals. Either V is the full direct sum (full symmetric 1/3 witness in each block), or V is the graph of an invertible rational cyclic intertwiner T on U. This graph has rank p-1. Choose any nonzero normalized ternary row in it: both halves are nonzero, balanced ternary rows. In the graph case use the saturated lattice Lambda=V intersect Z^(2p). For a prime ell its image W modulo ell is a cyclic-invariant binary or ternary linear code of rank p-1; saturation proves injectivity Lambda/ell Lambda -> F_ell^(2p). Both projections of W are nonzero because the originating row has a nonzero +/-1 entry in each half. All words of W have sum zero in each block.

The reciprocal case needs no further work: opposite root pairs give p pair representatives, and an order-p element of the signed monodromy can be taken as an ordinary cyclic shift after changing representatives. Its rational invariant nonzero pair space contains constants or the entire augmentation; in the latter take residues 1,2 with sum divisible by three, adjust one integer entry to make the actual sum zero. This supplies a full symmetric 1/3 witness. We may therefore assume nonreciprocal whenever a final positive perturbation is needed. Its distinct full coordinate forms are nonzero and not proportional (the divisor/deck argument of A54); in particular any one or two coordinate values can be prescribed by a real direction in V.

## 2. Primitive-root-three theorem

If 3 is primitive modulo p, Phi_p is irreducible over F3 (the conjugates of a primitive p-th root under cubing have length p-1). The augmentation of each block is simple under the cyclic shift. Both projections of W are nonzero and hence full, and by equal dimensions W is a graph of an invertible F3-linear map between the two augmentations. There exists x in the first augmentation with every coordinate 1 or 2: choose the number of ones between 0 and p congruent to 2p modulo 3. Its partner y is nonzero. Lift the word (x,y) to Lambda and divide by three. All A phases and all nonzero B phases have strict interior margin when alpha>3. Every zero lies in a proper subset of B. Since the real projection V -> U_B is onto, prescribe a real direction equal to 1 on all those zeros (use an omitted B coordinate to balance its sum). A sufficiently small positive perturbation puts all phases strictly inside the missed box. This proof works regardless of the number of zeros on B and bypasses any ternary autocorrelation enumeration.

## 3. Binary zero-rank lifting lemma

For a rational space V with lattice Lambda and W=Lambda mod 2, take a word w and let Z be its zero coordinates. Write r_Z for the rank over F2 of the coordinate forms restricted to W at indices in Z; the zero-rank deficiency is |Z|-r_Z. Choose a maximal independent subset I of these forms. Lift w to a in Lambda. By surjectivity of W -> F2^I we can choose b in Lambda with b_i = 1-a_i/2 modulo two for i in I. Then a+2b is odd at every coordinate outside Z and is 2 modulo four at all i in I. The only possible zero residues modulo four lie in Z minus I. Thus if deficiency <=2 and the corresponding real coordinate forms are pairwise nonproportional, the phase (a+2b)/4 followed by a sufficiently small positive real correction gives a strict full missed-box point for alpha>4. With deficiency zero this yields a symmetric quarter witness, even without the nonproportionality assumption.

For two coordinate blocks, a lower bound for the joint zero-form rank is the sum of (i) the rank on the B zeros and (ii) the rank of the A zeros on the kernel of projection to B. This is simply the dimension bound for a linear map from a projection and its kernel; the first rank is unchanged when passing to the projected code. It will permit separate deficiency-one bounds.

## 4. Primitive-root-two theorem

If 2 is primitive modulo p, the same cyclotomic argument shows that W is a graph of an invertible binary map between the two even-sum augmentations. On A choose the vector all ones except one zero; it has even weight because p is odd. Its partner on B is nonzero. Since the projection to the entire even-sum B space is surjective, every proper subset of B coordinate forms is independent (the only nontrivial full relation is the sum of all p coordinates). Consequently the B zeros are independent, and adjoining the single A zero increases deficiency by at most one. Apply Section 3. The proof does not require T to have denominator odd, because reduction of the saturated lattice has full rank and the original ternary row forces both projections to be nonzero.

## 5. Two irreducible binary factors: p=17 and 23

Here Phi_p over F2 has two distinct irreducible factors of degree k=(p-1)/2. Write C,D for the two corresponding minimal cyclic submodules of the even-sum space on p coordinates. The following exact property holds for both C and D: **every coset within the even-sum space has a word whose zero-coordinate forms on the underlying minimal code have deficiency <=1**.

The [standard-library checker](../sims/binary-prime-pairs-agent97.py) proves the property by polynomial arithmetic, exhaustive coset enumeration and binary elimination. For each p it verifies the two monic irreducible factors by trial division and their product, constructs each minimal code from the shifts of its generator ((1+X) times the other irreducible factor), and verifies the direct sum basis. It considers every element of the complementary code as a distinct coset representative, and all words of the underlying minimal code. Among maximum-weight words in that coset it computes minimum zero-rank deficiency by XOR elimination on coordinate columns. The exact histograms are identical for the two factors:

| p | words per code | cosets | (minimum number of zeros, minimum deficiency at that weight): count |
|---:|---:|---:|---|
|17|256|256|(1,0):17; (3,0):238; (5,0):1|
|23|2048|2048|(1,0):23; (3,0):1771; (5,0):253; (7,1):1|

Now decompose W over the two simple types. Its total dimension 2k means their multiplicities sum to two. If one type has multiplicity two, W contains its full direct sum on A and B; choose deficiency-one words in both copies (zero cosets). If both types have multiplicity one, each is a graph on both blocks or a pure subspace on one block. When both are graphs, both projections are full and the proof of Section 4 works. When both are pure, they cannot lie on the same block because both projections are nonzero. Their independent words have total deficiency <=2. In the remaining case one graph and one pure type, say the pure type is on A. Choose a word in the graph's B component in its zero coset with deficiency <=1. Its A graph partner is determined, but we can add a word of the pure A component freely. By the coset property choose that addition so the A zeros have deficiency <=1 on the pure code. The projection/kernel rank bound in Section 3 gives joint deficiency <=2. All configurations therefore yield the claimed full witness. No enumeration of graph field multipliers is needed.

## 6. Fractional coverage and exact verification

If F(0) is finite, shifted valuation spaces separate by disjoint valuation locations. At a shared infinite pole, the [quotient separation theorem](shared-pole-low-degree-separation-agent97.md), Sections 1-3, applies to ALL odd prime p in degree 2p: a faithful simple constituent cannot couple; a nonfaithful projected orbit has size 2 or p; size two means a quadratic character (never coupled by the real V4 argument), different sizes have different image group orders, and two size-p orbits satisfy the coprime kernel filter gcd(2,p)=1. Thus all shifted full-root spaces separate. The full phase witnesses combine simultaneously across the finitely many relevant integer levels, and the moving-coset phase law gives the asserted positive-density bounded-gap linear ordinary and fractional component counts.

The [Lean file](../formal/BeattyBinaryLift97.lean) checks odd-residue survival, the exact modulo-four correction identity, the two-block deficiency scalar bound, and the primitive-root orders needed for p=13,17,19,23. All four passed Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true; only standard axioms (the order table axiom-free). The binary coset certificate is exact Python, not kernel-formalized. The structural module and phase arguments are prose. No independent review is yet claimed.
