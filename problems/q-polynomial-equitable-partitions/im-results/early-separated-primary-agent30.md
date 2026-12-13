# Early-separated primary axes and saturated mixed shortest words

Agent 30, 2026-12-13, issue [#4375](https://github.com/FlareZ123/sniper/issues/4375). Author-level analytic partial theorem, arbitrary odd cyclic layer size, all prime exponents and unequal sheet supports. No complete original-problem count.

## Statements

Use the rational-first odd cyclic two-layer full-Q setting, with integral grade eigenlabels lambda_0=k, lambda_1=theta, lambda_2=eta, lambda_3=xi, etc.; sigma=r-t in {theta,eta} is the layer contrast eigenvalue in the no-grid branch. For a primary p let b_p be the maximum full grade on a nonzero p-axis (b_p<=3). A frequency is first-supported if W_1 is nonzero there, irrespective of sheet. Call p *early-separated* if theta differs modulo p from both eta and xi.

1. **Late-collision saturation.** If theta is distinct modulo p from every label lambda_j for 2<=j<=min(d,b_p+1), first support is invariant under changing the p-coordinate, whenever both endpoints are nonzero. A mixed rank-one first orbit remains rank-one first-supported; a scalar first block remains scalar first. A pure first vector on sheet s implies first projection on that same sheet at every p-lift. Consequently if the entire nonzero p-axis is first-absent, the no-grid branch is impossible. In particular a prime isolating theta among all nonprincipal labels cannot be first-absent.
2. **Early-separated axis dichotomy.** At every early-separated primary in a no-grid example, either every nonzero p-axis is M1=(1,2), or every nonzero p-axis is first-absent, of type C2=(2,2) or M2=(2,3). In the latter case necessarily d>=4, sigma=eta, and

       k=eta, xi=eta, lambda_4=theta (mod p).

   These restrictions concern actual arbitrary-order axes, not just unit or lowest-order axes.
3. **Mixed terminal word normalization.** Let a terminal mixed block have earliest grade t>=3. For each early-separated primary whose axes are all M1, every chosen factor of a shortest t-word has nonzero complementary frequency and stays mixed rank-one first under every p-coordinate lift. All t factors can be made p-unit simultaneously, retaining the target and shortest length. Normalize independently at every such primary. Their slopes as functions of the p-coordinate are a common character times factor-dependent nonzero constants. In particular if at least one such prime exists, all selected factors can be made M1, and all conditional subword states are M_j=(j,j+1).
4. **Saturation count.** In a primitive-absent no-grid example with m distinct primary factors, at most m-2 primes satisfy the late-collision saturation condition. If S is the set of such primes, no first orbit can be unit at every primary outside S. For four primaries this gives at most two early-separated present-axis primes, regardless of exponents.

This combines the arbitrary-rank periodic phase argument with a new late-collision first-support gate. Unlike the [A96 unit-sector phase theorem](unit-sector-rigidity-agent96.md), it does not require common first support, a missing unit axis, complete radiality of all cross phases, or p>=5. It does use a different hypothesis: saturation of first support across the relevant primary. The projector calculation in section 3 extends A96's unit-axis calculation to an arbitrary deficient axis rank. The result is a necessary-condition theorem, not an exclusion of all early-separated primes or all mixed terminal shapes.

## 1. First-support saturation from a bounded axis grade

Write the layer group as P x Q, P cyclic of order p^a, Q coprime to p. A frequency is (u,v) and its Hermitian block H(u,v) has two spectral labels from the full-Q filtration. Reduction at a cyclotomic prime above p identifies all p-primary characters with 1. Thus H(u,v) and H(u',v) have the same entrywise reduction and unordered reduced eigenpair. Every nonzero p-axis is full by grade three (two members of a unit first orbit provide both projections, separately on each sheet, and first monomials with the contrast complete by three, as in [A16 §1](high-rank-gap-two-collision-agent16.md)). In this proof we only need b_p<=3 and the exact b_p for the stated condition.

Assume the separation condition in Statement 1. Let g=(u,v) and g'=(u',v) be nonzero, g first-supported, with g!=g'. If W_1(g) contains a vector with both coordinates nonzero, multiply it componentwise by the full W_{b_p}(g'-g). This yields the full W_{b_p+1}(g'). Both labels of H(g') therefore lie among 1,...,min(d,b_p+1). Its reduced eigenpair contains the residue of theta. Separation forces one actual theta. If g is mixed rank one, its second label is 2 or 3 (purity gap at most two); if b_p=2 this second label is still in the separated range. The original reduced pair contains theta just once, so g' has first multiplicity one. If g is scalar first, both reduced labels equal theta, so g' is scalar first as well.

Otherwise g has a pure first vector e_s on one sheet; H(g) is diagonal and its s-th diagonal entry equals theta. Multiplication by e_s in the full W_{b_p}(g'-g) gives e_s in W_{b_p+1}(g'). If this latter block is one-dimensional, e_s is its eigenvector at some label j<=b_p+1. The entrywise reduction forces lambda_j=theta mod p, hence j=1. If W_{b_p+1}(g') is full, both labels are in the separated range and one of them equals theta by the reduced eigenpair. If both equal theta, first support on s is automatic. Otherwise the rank-one projector onto theta is (H(g')-mu I)/(theta-mu), where mu is the other label. Its denominator is a unit at the cyclotomic prime, and the reduced s-th diagonal entry is 1, since the reduced H(g') has s-entry theta. Thus the actual first projection on s is nonzero. This also handles a pure first orbit with a high second label colliding modulo p: no assumption about its other label is made in the pure argument.

This proves first support invariance and the stated shape refinements. It applies to nonzero endpoints on the p-axis as well as to nonzero complementary frequencies. If d is smaller than b_p+1, the full filtration is of course already attained.

## 2. Saturated absent axis gives a grid

We prove a more general lemma: if the entire nonzero p-axis is first-absent and first support is saturated in p for every nonzero complementary frequency, then a no-grid example is impossible.

For a nonzero p-axis, both projection grades are <=2 and full grade <=3; absence of first support leaves C2 or M2. If all p-axis diagonals agree, including at the origin, the projected-count criterion gives an equitable grid. Otherwise choose a nonzero axis frequency a with unequal diagonals. Its state is M2, with mixed earliest slope beta(a) (normalize by sheet-zero coordinate). Let H=<a> be the cyclic subgroup it generates in the frequency P-factor. Its order is odd and >=3.

Fix any nonzero complementary frequency v for which first support exists. By saturation it exists at every u in P. If a first block at (u,v) contains a pure vector e_s, the next block at (u+a,v) cannot have a first projection on sheet s: multiply by the conjugate of e_s and obtain a pure vector in W_2(a), contradicting M2. Full first blocks are thereby impossible, and a pure first block would have to alternate sheets around the odd a-cycle. That is impossible. Hence **every first block with complement v is mixed rank one**, at every u, with normalized slope z(u,v).

For each u, product of a first vector at (u+a,v) with the conjugate of one at (u,v) gives the unique mixed W_2(a) line, so

       z(u+a,v) conjugate(z(u,v)) = beta(a).

Taking absolute values yields a two-periodic sequence of positive moduli along each a-cycle, and odd period forces them all to equal sqrt(|beta(a)|). This number is independent of coset and v. Consequently

       z(u+a,v) = chi(a) z(u,v),
       chi(a) = beta(a)/|beta(a)|.

Periodicity makes chi a character on H, common to every first-supported complementary frequency. Extend it to the cyclic P-factor, and translate one sheet to remove it. In this gauge the first lines are identical under all additions of h in H to their p-coordinate, at every nonzero-complement first frequency. The only possible zero-frequency first line is the contrast; it needs no change.

For any nonzero g, each first monomial at g contains at least one factor of nonzero complementary frequency: the p-axis has no nonzero first support, and the zero-frequency contrast alone cannot produce a nonzero frequency. Change the p-coordinate of that factor by h, without changing its line. This proves W_i(g+h)=W_i(g) whenever g and g+h are both nonzero, for all i; the reverse change gives the opposite inclusion. The full-Q orthogonal grade spaces, and hence the Hermitian blocks, coincide. In particular their diagonal difference Delta(g)=r_g-s_g has this invariance. Put delta=Delta(a)!=0 and replace Delta(0)=0 by delta to obtain a function Delta' invariant under all translations by H, even on H itself.

Fourier inversion on the original spatial cyclic layer group of size n=P Q gives a function D' supported on the annihilator H^perp, of size n/|H|. Since Delta' differs from the original Delta only by delta at zero frequency, the original within-layer indicator difference D=1_R-1_S satisfies D(x)=-delta/n at every x outside H^perp. Each D(x) is ternary (-1,0,1); its sum is zero by equal within-layer valencies. A constant nonzero outside digit cannot be balanced by the at most n/|H| inside digits, since |H|>=3. Thus delta=0, contradiction.

This proves the absent-axis conclusion without assuming the chosen unequal axis is a unit or lowest-order axis, and without assuming equal original first-sheet supports. The gauge changes only cross phases; within-layer diagonals and D are unaffected. The projected-count grid criterion used to choose a is the established rational-first odd bicirculant criterion in the dossier: if every p-axis has equal diagonals then the CRT p-factor orbit partition and signed transversal partition give the grid.

## 3. Early-separated axis dichotomy and arbitrary-rank projector

Suppose theta differs from eta and xi modulo p. On every nonzero p-axis the labels are among 1,2,3. Their unordered reduced pairs are the same, hence the multiplicity of label 1 is constant. If it is two, every axis is scalar first and the equal-diagonal criterion gives a grid. If it is one, no axis can be diagonal: such a block would reduce to H(0), whose equal diagonals and vanishing offdiagonal (by the actual diagonal block) would make its reduced eigenvalues equal. This contradicts separation of label 1 from its other axis label. A mixed first gap-two B1 orbit on a single primary is forbidden in a no-grid example by [A16 §1](high-rank-gap-two-collision-agent16.md): its odd-phase subgroup and odd translation cycles balance all axes. Thus every axis is M1.

The remaining possibility is no first axis. By section 2 there must be some unequal M2 axis a. This makes b_p=3. If theta also differed from lambda_4 modulo p (or d<=3), section 1 would give saturation and section 2 would contradict no-grid. Therefore d>=4 and theta=lambda_4 mod p.

To obtain the other collisions, choose an arbitrary p-unit first orbit U (exists by separation/generation on the layers). No pure first vector can occur on U, since two members can sum to a and give purity in W_2(a). A first mixed gap-two orbit would balance its generated subgroup containing the entire p-axis, again impossible. Thus U is M1. Pick two frequencies g,g' in U with the same complementary frequency and difference a; two p-units with specified difference exist since p is odd, even when a is not a unit. The normalized first projectors

       E_g=(H(g)-eta I)/(theta-eta),    E_g'=(H(g')-eta I)/(theta-eta)

are locally integral because theta!=eta mod p. Their entries reduce to the same values. For each sheet i let

       v_i=sum_j E_g(i,j) conjugate(E_g'(i,j)).

This vector lies in W_2(a), by coordinatewise products of projector columns. Its coordinate sum reduces to tr(E_g^2)=1 (conjugated entries reduce in the same way, since the frequencies differ only in the p-coordinate). Hence the sum is a unit. The M2 line has eigenvalue eta, so H(a) v=eta v. Reduce this equation: H(a) becomes H(0) with row/column sum k, whence k=eta mod p. Comparing the trace of H(a) to the origin gives eta+xi=k+sigma mod p, i.e. xi=sigma. Since xi!=theta mod p, sigma=eta and xi=eta mod p. This proves Statement 2, including arbitrary intermediate ranks.

## 4. Unit normalization and common character for mixed words

Consider a terminal mixed block at g with earliest grade t>=3. Every shortest first word of length t projecting on either sheet is a product of mixed rank-one first vectors; a pure factor would give purity on its sheet at grade t, contradicting the terminal mixed earliest line. Every projection minimum at g equals t. In the following only these two properties of a mixed terminal are used.

Let p be early-separated with all axes M1. Then b_p=2 and the section 1 separation condition holds even if theta collides with some label >=4. Every nonzero p-lift of a selected mixed first factor is rank-one first-supported. The target g cannot be a pure p-axis frequency (axes full by two, and zero full by two). Thus at least one factor has nonzero complementary frequency. If another factor is supported only on p, remove it and shift the p-coordinate of that off-axis factor to absorb it. Its new first line is nonzero on at least one sheet, and all other factors still mixed. This yields a nonzero projection at g in degree t-1, impossible. Thus all selected factors are off-axis with nonzero complement.

For each factor consider its unit-p lift orbit. Its first space has one of three shapes: pure sheet zero, pure sheet one, or mixed. For any two different factor occurrences, choose their unit p-coordinates to sum to the residual needed for g, freezing all other factors at their original mixed frequencies. This is possible for every residual in an odd cyclic p-power group. If their two unit lifts share a sheet and at least one is pure, their product gives purity at g by t, impossible. Therefore every pair of unit-lift shapes is either both mixed or opposite pure. With at least three occurrences, the only such collection is all mixed (three pairwise opposite pure shapes cannot exist). Next take any p-lift of any one factor, fixing its p-coordinate arbitrarily. Two other unit mixed factors can realize the residual. If the chosen lift were pure, this would again give purity at g by t. So every p-lift of every selected factor is mixed rank-one first.

All factors can now be chosen with unit p-coordinates summing to the actual target; this remains a shortest mixed word. A unit-containing first mixed line is M1 in a no-grid example. Repeat this argument at each early-separated present prime, changing only that coordinate. All preceding unit choices persist. Each nonempty subword of j selected factors has earliest mixed grade exactly j: a shorter projected word or a pure vector of degree <=j would give the same contradiction at g. If at least one primary has been normalized, every factor is M1, so the subword is full by j+1 (upgrade any factor). The same conclusion holds for every attainable conditional subword rank box.

Finally fix one such primary and the complementary frequencies of the t selected factors. Every choice of their p-coordinates with sum g_p gives a mixed product in the same terminal W_t(g) line. Write z_i(u) for the nonzero slope of the i-th lifted factor. Compare assignments with u_i=u, u_j=v to those with u_i=u+h, u_j=v-h, adjusting at least one remaining factor to make the original sum g_p. This is possible since t>=3 and all lifts are mixed. Cancellation gives

       z_i(u+h)/z_i(u) = z_j(v)/z_j(v-h)

for every u,v,h. The ratios are independent of u,v, common to all factors, and multiplicative in h by composition. They form a character chi of P. Thus z_i(u)=z_i(0) chi(u), and each selected factor's modulus is independent of its p-coordinate. No equality of moduli between different factors is asserted.

## 5. Saturation count and use in finite certificates

Let S be the set of primes satisfying Statement 1. If a nonzero first orbit is unit in every prime outside S, and the complement of S is nonempty, lift each S-coordinate to a unit in turn while preserving first support (all endpoints remain nonzero). This produces a primitive first orbit, forbidden. If S contains all primes, start with any nonzero first frequency and first lift a different coordinate to unit so every subsequent lift remains nonzero; the same contradiction follows. If the complement of S has exactly one prime, layer generation supplies a first orbit with that unit coordinate, again impossible. Hence |S|<=m-2. This applies to every early-separated present-axis prime by the dichotomy (b_p=2).

For degree-four M3 or degree-five M4 exact shortest-word models, this yields a new local option constraint: any early-separated present-axis residue type requires all axis grades M1 and every selected factor unit in that coordinate. Early-separated absent types are possible only when the principal/contrast residue and the 2=3,1=4 collisions above hold, with no first support on any p-axis. In the present case the exact conditional subword boxes have consecutive mixed grades only. These are valid regardless of omitted-rank witnesses or unequal sheet supports. No claim is made that the remaining profiles are infeasible.

## Evidence and scope

[Lean discrete core](../sims/SaturatedPrimary30.lean), exact Git blob 8be2f7bd92f8922943087da81b40b024b542071b, compiled locally with Lean 4.36.0-rc2, -DwarningAsError=true --error=hasSorry. Four named declarations PASS: three unit shapes all mixed (propext), odd two-periodicity, odd pure alternation impossibility, and ternary mass (propext, Quot.sound only). The Fourier, projector, phase and graph bridges are handwritten. Independent mathematical review and scoped external priority remain open. No original count.
