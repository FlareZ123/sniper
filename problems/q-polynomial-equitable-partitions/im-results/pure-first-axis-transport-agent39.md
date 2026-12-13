# Pure first vectors, primary M2 transport and integral residue-kernel gates

Agent 39, 2026-12-13, issue [#4375](https://github.com/FlareZ123/sniper/issues/4375). Author-level analytic advances, arbitrary positive prime exponents; no complete solution claimed.

## Setup

Use the standing rational-first, odd cyclic two-layer full-Q setting, connected and regular, in the no-equitable-grid branch. Write the distinct integer adjacency labels in Q-grade order as k=lambda_0, theta=lambda_1, eta=lambda_2, xi=lambda_3, etc. The zero Fourier block has constant and contrast labels k and sigma, with sigma either theta or eta. At any nonzero frequency g let W_j(g) be the degree-at-most-j filtration block; multiplication of functions adds frequencies and multiplies their two sheet coordinates componentwise. The adjacency block H(g) is Hermitian over a cyclotomic field. A pure first vector means W_1(g) contains a sheet coordinate line e_s. A mixed M_j block has labels (lambda_j,lambda_{j+1}), both first projections at grade j and both purity degrees j+1.

We use the existing general primary-axis bounds X_s<=2, P_s<=3 and the no-grid unit-first upgrade theorem: a unit-containing mixed first line is M1. The p-primary axes cannot all have equal within-sheet diagonals, or the projected-count criterion gives a grid. A primary p-fiber preserves H entrywise after reduction at a cyclotomic prime above p, because all p-power roots of unity reduce to 1. In particular integer eigenpairs agree as unordered multisets of residues. These inputs are developed in [high-rank gap-two](gap-two-four-complete-agent16.md), [early-separated axes](early-separated-primary-agent30.md), and [actual unit-slab trace](actual-unit-slab-trace-agent30.md). The proofs below do not assume common first-sheet support or that a deficient axis rank is the unit or lowest rank.

## 1. Pure-first obstruction at every M2 primary-axis rank

**Theorem 1.** If the graph has any pure first vector and any nonzero p-primary axis frequency a of state M2, then

    (theta-eta)(theta-xi) = 0 mod p.

In particular an early-separated primary (theta distinct from both eta and xi modulo p) cannot contain an M2 axis at any order rank.

Proof. Choose g != 0 with e_s in W_1(g). Replace a by -a if needed to ensure h=g+a !=0. This is possible since the cyclic layer order is odd and a !=0, and negation preserves the axis state. The M2 line in W_2(a) has nonzero s-projection; multiplying by e_s gives e_s in W_3(h).

If W_1(h) has any nonzero s-projection, its vector multiplied by the conjugate of e_s at -g produces a pure s-vector in W_2(a), contrary to M2. Hence e_s is orthogonal to W_1(h). The nonzero frequency h has no grade-zero vector. Full-Q and orthogonality therefore place e_s in the sum of the grade-2 and grade-3 eigenspaces of H(h), which gives the exact identity

    (H(h)-eta I)(H(h)-xi I)e_s=0.

Reduce this matrix identity modulo a cyclotomic prime above p. H(h) and H(g) have the same entrywise reduction, and H(g)e_s=theta e_s. Thus the product of the two integer eigenvalue gaps vanishes in the residue field. Its characteristic is p, so p divides one of the gaps. QED.

This is an arbitrary-exponent and arbitrary-rank obstruction, distinct from an absent-axis argument requiring saturation. It applies even when the unit axis is M1 but a lower rank is M2.

## 2. Separated-axis projector identity and the contrast

**Theorem 2.** Suppose theta != eta modulo p and some nonzero p-axis rank is M2. Then

    k = eta (mod p),   xi = sigma (mod p).

If a pure first vector exists, Theorem 1 additionally gives xi=theta modulo p, and consequently the contrast must be sigma=theta. In particular if sigma=eta, every prime separating theta and eta has all its nonzero axis ranks M1 in a pure-first no-grid graph.

Proof. The first projections must generate each sheet, so some first orbit contains a unit p-coordinate. No pure first vector can occur on that orbit: two elements of the orbit can sum to the specified p-axis frequency a (choose opposite complementary components and appropriate units at p), and a pure first square would put a pure vector in W_2(a). Thus this orbit is a mixed first line, upgraded to M1 by the existing unit-first theorem.

Choose g,g' in the orbit, agreeing outside p and with g-g'=a. The two prescribed unit coordinates exist over any odd p-power: choose the first coordinate modulo p avoiding zero and the residue of a, and the second is its difference with a. The rank-one projectors

    E(g)=(H(g)-eta I)/(theta-eta),    E(g')=(H(g')-eta I)/(theta-eta)

have entries integral at a prime above p because the denominator is a unit. Define z_i=sum_j E(g)_{ij} conjugate(E(g')_{ij}). Each summand is a product of first vectors and belongs to W_2(a), so z does also. The two projectors, as well as their entrywise conjugates, reduce equally: conjugation inverts the same complementary roots and the p-primary roots still reduce to 1. Consequently sum_i z_i reduces to tr(E(g)E(g)^*)=1. In particular the sum is a unit.

Because a is M2, H(a)z=eta z. Reduce H(a) to H(0), whose column sums are k, and sum the two coordinates. This proves k=eta modulo p. Comparing the trace of H(a) with that of H(0) gives eta+xi=k+sigma, proving xi=sigma modulo p. Together with Theorem 1 and theta != eta, this forces sigma=theta as an actual grade choice.

For the last assertion, at every nonzero axis rank the possible states, from the axis projection/purity bounds, no B1 axis, and no grid, lie among C1,C2,D(1,2),M1,M2. A diagonal axis block reduces to H(0), whose two diagonal entries are equal, so a separated p excludes D(1,2). At least one nonzero rank has unequal diagonals. It must be M1 because M2 has just been excluded. Its residue eigenpair has distinct labels theta,eta. All axis ranks have the same residue pair as the origin; hence no scalar axis rank is possible either. All nonzero ranks are M1. QED.

This extends the projector identity in [A30's early-separated theorem](early-separated-primary-agent30.md) to separation of 1 and 2 alone, including the 1=3 collision case; the pure-first spectral-polynomial argument removes the M2 option completely for grade-two contrast.

## 3. Pure-first transport through first-supported axes

**Theorem 3.** Suppose theta != eta modulo p. Let e_s in W_1(g), where g !=0. If a is a nonzero p-axis frequency with nonzero first projection on sheet s and h=g+a !=0, then

    X_s(h)=1, P_s(h)<=2.

Proof. Multiplication gives e_s in W_2(h). If there is no first projection on s, orthogonality to W_1(h) puts e_s in the grade-two eigenspace. Reducing H(h)e_s=eta e_s as in Theorem 1 contradicts theta != eta. QED.

In particular this sheet-specific transport is valid along every p-fiber in the grade-two-contrast separated-axis case above, including the collision theta=xi where the earlier general first-support saturation condition does not apply. This statement preserves first projection, not necessarily purity or an arbitrary mixed first line.

For a pure primitive W2 block with ordered grades (2,3) or (2,4), a degree-two product attaining the pure sheet-zero line requires two sheet-zero first orbits whose unit masks cover all primary coordinates. At least one of the factors is pure0: otherwise both project onto sheet1 and give an impermissible W2 projection there at the primitive orbit. Thus the pure-first hypothesis of Theorems 1-3 always holds. In a mask-domain relaxation:
* at early-separated primes all nonzero axis ranks are M1, by Theorem 1 and the established early-axis dichotomy;
* at any separated prime permitting an M2 rank, require sigma=theta, xi=theta and k=eta modulo p;
* if the actual unit axis is M1, a pure first state at either end of a unit/nonunit p-edge forces first projection on that sheet at the other end, even when theta=xi;
* if the actual unit axis is M2, a pure first state cannot lie on its unit slab, and the first projection on the same sheet is absent at its shifted endpoint while purity there is at most 3. This follows directly from the products in Theorem 1, without assuming early separation.

## 4. Integral, bounded residue-kernel gate (any number of primaries)

Let F_i(g) be the multiplicity of grade i in H(g). The earlier [principal multiplicity kernel](primitive-principal-arithmetic-agent30.md) uses invariance along a p-fiber of every sum of F_i over a residue class modulo p. Let R be the integer matrix consisting of the indicator rows of all residue classes for all primary primes, INCLUDING grade zero. There is a stronger discrete feasibility condition than rational rank: there exists an **integer** vector v with v_0=1, Rv=0, and |v_i|<=2^m, where m is the number of primaries.

To prove this choose an arbitrary nonzero frequency u_p on each primary, with no restriction on its rank. For S a subset of the primaries let g_S be the frequency with coordinate u_p at p in S and zero otherwise. Form

    v_i = sum_{S} (-1)^|S| F_i(g_S).

Along each p-direction the residue-class sums at opposite endpoints agree. Their alternating contributions cancel, so Rv=0. The principal multiplicity F_0 equals delta_0 by connectivity, and thus v_0=1. All F_i are nonnegative integers at most 2. There are 2^(m-1) positive and negative corners, proving the bound. Moreover the same relation holds on every such cube and on partial cubes (where the principal component is 0 if a fixed complementary coordinate is nonzero).

If the rational kernel is one-dimensional, its vector normalized by v_0=1 must therefore be integral; fractional candidates are excluded even when the rank-deletion test succeeds. All alternating multiplicity vectors on these cubes must equal that same vector. In a retained-rank certificate one can impose these constraints on the true zero/unit cube, whose vertices each represent a single Galois orbit. They must NOT be imposed on an arbitrarily chosen representative state from an overapproximating whole-mask domain.

## Evidence and scope

[Lean discrete core](../sims/PureAxis39.lean): strict local Lean 4.36.0-rc2 run with --error=hasSorry -DwarningAsError=true, exit 0. Four lemmas certify the residue-root implication, the separated M2 contrast implication, its grade-two axis consequence, and the pure-shift first-grade implication. The matrix/Fourier, projector, and graph reductions are handwritten, not kernel formalized.

These are new necessary conditions for pure-first graphs of arbitrary odd layer size. They substantially strengthen the remaining four-primary degree-four (2,3) mask-domain investigation, but do not by themselves exclude every case. Independent mathematical review and scoped priority remain pending. No original-conjecture count.
