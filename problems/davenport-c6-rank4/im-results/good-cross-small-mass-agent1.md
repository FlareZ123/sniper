# The good-cross branch needs at least two small good masses

Agent 1, 2026-12-14. New conditional family-B theorem, developed during the lease beginning at 16:02 UTC. This is author-level mathematics, not an independent persistent-identity review. The original Davenport problem and its solution count are unchanged.

## Theorem

Let p be a prime at least five. Suppose M is a minimal zero-sum sequence of length 8p−2 in F₂⁴ × Fₚ⁴ with the family-B binary types 4,…,15, each occurring 2m_g+1 times, and total pair mass 4p−7. Let H be a hyperplane containing every actual odd label outside E=(4,5,8,12). If the marked mass is

    m_4+m_5+m_8+m_12=p,

then **at most one of m_4,m_8,m_12 can be at least two**.

Equivalently, a good-cross mass-p configuration is impossible whenever at least two of its three good-triple masses are at least two. The projections inside each fiber and the H-components of every actual label are arbitrary. There is no assumption that a fiber size is nonzero modulo p.

A10 already excluded the case in which all three good masses are at least two. The new cases have the remaining good mass zero or one. The characteristic-five case is covered by the existing complete four-support mass-five theorem. Thus the new argument works with p≥7. This note assembles the reductions and explains the exact finite certificates; the accompanying [purity and contraction proof](good-cross-small-mass-purity-agent1.md), [hard-pool proof](good-cross-hard-pool-agent1.md), and [zero-outlier proof](good-cross-zero-outlier-agent1.md) supply the actual-position bridges.

## 1. Dependencies and what is new

The precise inherited inputs are:

- A118's uniform three-type mass bound, implying that all four marked types have a nonzero quotient projection at total mass p.
- A10's strengthened one-defect capacity and its literal pure/outlier profiles: [unrestricted proof](good-cross-unrestricted-agent10.md), blob `0eb5d3b6c091ef44d6a21b4ad142c48e26c1ab30`; [tied-profile proof](good-cross-tied-mass-agent10.md), blob `2233e19f7068bd9bdc806505b9b289701ad99c0e`.
- A112's actual-position interior-coset coefficient lemma, [proof](interior-coset-four-exterior-agent112.md), blob `0391ff2c0f6e9229a8703939c6ae18d0857cf1c4`.
- A94's two-actual-projection exclusion and two-class count-line bound, [proof](two-projection-mass-p-agent94.md), blob `d2777ede61808a4b992e767d9f19249303b8b4b4`.
- The literal saturation, transfer, and terminal tables from A103's four-exterior proofs, reconstructed for the new tagged atom rather than applying a theorem with the wrong length.

The new mathematical work consists of the tagged-contraction theorem, the resulting opposite-pair obstruction, purity at small good masses, a sharp count-line lemma after omitting one exceptional pair, three hard actual-pool integer duals that retain singular slices, and uniform rational/exceptional-field certificates for the remaining small-mass cases. No prior full Davenport claim is used.

## 2. Purity and contraction

The one-defect capacity says that all marked fibers are constant and nonzero except possibly one. A fiber of mass at least two can have only one exceptional scalar among 2m ordinary equal nonzero scalars. A mass-one fiber may have three arbitrary projections.

The [purity proof](good-cross-small-mass-purity-agent1.md) derives the following stronger reusable lemma. There is no tagged atom consisting of one binary-zero H-position, the twelve ordinary odd fibers, total ordinary pair mass 4p−8, marked mass p−1, and at least one positive good-triple mass. Its Fourier coefficient normalization is 1, whereas the original normalization is 1/2. Reconstructing the coefficient identities gives the same finite transfer profiles with this new right side. They contradict total projection or a three-row coupled terminal. Consequently an actual opposite-projection pair cannot occur if contracting it leaves one positive good mass. A113's bound m_5≤p−2 guarantees this after every same-type marked contraction. Thus no marked fiber in any good-cross mass-p atom can contain an opposite pair, even a pair of zero projections. This stronger companion does not require the two-large-good-masses hypothesis.

When two good masses are at least two, that condition holds for a pair in any marked fiber. The weaker exact feasibility bounds of A10's outlier profiles exclude exceptions in the large good fibers. Complementary actual subsets in the remaining fiber yield a fixed nonzero effective scalar product. Exchanging positions forces every scalar square to agree; a nonconstant fiber would then contain an opposite pair. A separate two-row coefficient identity excludes the sole zero-outlier degeneration, without averaging.

This proves purity for a zero small mass. For a mass-one small fiber, the only nonconstant possibility has the other three marked projections equal to a common nonzero scalar. After scaling it to one, the exceptional triple has scalars a,b,c with

    a+b+c=−1,       a+b, a+c, b+c all nonzero.

The next section excludes that possibility for exceptional binary type 4, 8, or 12. Thus every small-mass branch under consideration is pure.

## 3. The arbitrary mass-one triple: a uniform affine certificate

Pair the ordinary positions of the other three fibers into p−1 binary-zero pairs, each with quotient scalar 2. Split one pair at either of the two large good types. The remaining pool has N=p−2 pairs. The eight leftover actual positions are the exceptional triple, three ordinary positions at the split type, and one ordinary singleton at each other type. Their quotient sum is four.

For a fixed leftover selection of scalar sum s, a pool count k in [0,p−2] with 2k+s=0 exists exactly when s≠2 in Fₚ. It is unique. All pool averages are ordinary nonsingular averages, since N<p. Through degree four the denominators (N)_j are nonzero for p≥7. Substituting k=−s/2 preserves polynomial degree. The three equal ordinary bits can likewise be symmetrized because 3! is invertible. No equality of their H-components is assumed.

For interior extras Q of size r∈{0,1,2,3}, retain those profiles with all gaps

    G_w = Σ_{g∉E}<w,g> − 2Σ_{g∈Q}<w,g>

nonnegative. A112 gives a mode of degree at most 4−r−G_w multiplied by its binary character. Complement symmetrization retains exactly Walsh monomials of parity r. If a group has n equal scalar/type bits and count k, its j-th Walsh orbit has value

    K(n,j,k)=Σ_h (−1)^h C(k,h) C(n−k,j−h).

The evaluation matrix is therefore integral and independent of a,b,c and p. The known rows have s≠2; their value is one at the empty selection and zero at every other complement representative. Eliminate c=−1−a−b. Every missing-row condition is now affine in a,b.

The standalone checker [good_cross_mass_one_purity_agent1.py](../sims/good_cross_mass_one_purity_agent1.py) constructs exact integer row annihilators with nonzero endpoint value. At a node of the affine parameter space, any solution must make at least one of the annihilator's row conditions vanish. Branch on every such nonconstant affine condition. Each branch increases affine rank. Inconsistent affine spaces and spaces forcing an opposite pair are closed. Every claimed annihilator is directly checked after elimination.

For **each** exceptional type 4, 8 and 12, the rational proof has 21 nodes, 16 integer annihilators and no open leaf. The code records every prime dividing a pivot, a normalization factor, a nonzero constant row condition, or an endpoint value. The union is {2,3,5,7}. Characteristic seven is separately replayed, again with 21 nodes, 16 annihilators and no open leaf for each type. All other p≥7 inherit the integer proof. This is an exhaustive affine proof with an explicit finite exceptional set, not extrapolation from a prime census.

## 4. Pure zero-mass reduction to two pair values

Normalize the type-4 projection to one and denote the others x,y,z. When m_4=0, A10's feasible equations are

    (x−z)(y−z+1)=0,       (x−y)(y−z−1)=0.

If y−z is neither ±1, then x=y=z, giving at most two actual projection values; A94 excludes that sector. Otherwise, after exchanging 8 and 12 if necessary, the projection tuple is (a,b,a+b,b).

When m_8=0, the feasible equations are

    (x−1)(y+z−1)=0,       (x−z)(y−z+1)=0.

After discarding the two-value sector, they give (a,b,a−b,b) or (a,a,b,a+b). The case m_12=0 follows by the binary symmetry interchanging 8 and 12.

Pair every active fiber while retaining one singleton. The p binary-zero pairs have exactly two nonzero scalar values, each occurring at least twice. Let c be the smaller class size. A94's degree-two count-line argument gives c≤4 for p≥13, with its finite p=13 remainder explicitly checked. For p=7,11 retain the full range 2≤c≤⌊p/2⌋.

Normalize the majority pair scalar to one and the minority scalar to q. Up to their three actual binary placements, the doubled singleton tuples are

| Shape | First majority choice | Second majority choice |
| --- | --- | --- |
| 0, small type 4 | (q−1,1,q,1) | (1−q,q,1,q) |
| 1, small type 8 | (q,1,q−1,1) | (1,q,1−q,q) |
| 2, small type 8 | (1,1,q−1,q) | (q,q,1−q,1) |

The total quotient sum forces, respectively,

    q=(2c−1)/(2c+2),       q=(2c−2)/(2c+1).

A zero denominator with nonzero numerator is an inconsistent total equation, not an omitted case. A value q=0 or 1 violates the already established distinct nonzero pair values.

Split one majority pair at a type g where one is available. The permissible choices are (5 or 12)/(8) in shape 0, (5 or 12)/(4) in shape 1, and (4 or 5)/(12) in shape 2, where the slash separates the two majority choices. The residual majority pool has N=p−c−1<p binary-zero pairs. The leftover groups have sizes (c,3,1,1,1): minority pairs, three actual positions at g, and the other three singletons. Their scalar sum is C=c+1.

For a leftover scalar sum s there is a pool count in [0,N] making the quotient zero exactly when s avoids 1,…,C−1. Use r=2 interior profiles, so the surviving H-degree is at most two. The same ordinary pool averaging, binary characters, complement parity and Krawtchouk symmetrization as in Section 3 give an exact integer evaluation matrix. The standalone checker [good_cross_zero_duals_agent1.py](../sims/good_cross_zero_duals_agent1.py) supplies 24 rational integer annihilators. It also checks every potentially lost row and right side modulo the explicitly tracked primes. The required exceptional primes are

    7,11,13,17,19,23,29,31,43,53,59,73.

There are 282 modular annihilators and six inconsistent total equations. Every listed case closes except the following three deliberately retained configurations:

    (shape,majority,c,g)=(0,0,2,12), (1,0,2,12), (2,0,2,4).

If the type-5 mass is positive, splitting at type 5 instead already closes them. Otherwise the two active good masses are 2 and p−2. These are precisely the three hard actual-pool configurations treated next.

## 5. The three singular-slice hard configurations

Normalize the large actual fiber to scalar one. It has 2p−3 positions. The seven leftovers consist of one negative singleton of scalar −1/2, the type-5 singleton of scalar one, and five positions of scalar 1/2. The actual binary placements (pool,negative,middle) are

    (12,4,8), (12,8,4), (4,8,12).

The [hard-pool proof](good-cross-hard-pool-agent1.md) gives a nine-row integer annihilator for each placement, with endpoint value −2. It proves a quadratic formal-average lemma on constant count slices, including slices whose binomial coefficient vanishes. That lemma retains the scalar-two slice missing from the simpler two-parity argument. Explicit even pool counts cover every prime p≥7; the one p=7 boundary count is handled separately by its nonsingular ordinary average. The denominators reduce to −3 and −4.

The [standalone checker](../sims/good_cross_hard_pool_agent1.py) verifies all 16 binary gaps, nine rows and 37/37/40 raw columns for the three placements. The finite integer cancellation is also stated in [GoodCrossSmallMass1.lean](../sims/GoodCrossSmallMass1.lean). The analytic pool bridge is not claimed to be formalized by that finite file.

This completes every pure zero-mass case, and hence every arbitrary-projection zero-mass case by purity.

## 6. Pure mass one

The same A10 equations reduce the pure mass-one cases to the three additive scalar shapes above. Omit the sole pair at the small good type. The remaining p−1 binary-zero pairs have two nonzero values with minority count c≥2.

The new sharp line lemma in the [purity manuscript](good-cross-small-mass-purity-agent1.md) proves c≤4 for p≥17: for every 5≤c≤(p−1)/2 and d≠0,−1, at least three x∈[1,c] satisfy d x mod p ∈[1,p−1−c]. A quadratic restriction cannot have those three roots and value one at zero. The proof reduces large c analytically to inverse multipliers of absolute value at most five; its finite remainder has exactly 2,178 integer-modulus cases, all checked by [good_cross_line_lemma_agent1.py](../sims/good_cross_line_lemma_agent1.py). The p=13 exceptions are retained, so p=7,11,13 use their full natural minority ranges.

After splitting one majority pair, the leftover groups have sizes (c,3,3,1,1), and the pool has N=p−c−2. The total quotient equation now forces

    q=(2c+3)/(2c+4),       q=(2c−2)/(2c−1).

The same r=2 integer-dual construction closes every case. The type-4 proof uses six rational and 109 exceptional-field annihilators. The type-8 proof uses twelve rational and 158 exceptional-field annihilators; type 12 follows by symmetry. The [type-4 proof](good-cross-mass-one-four-agent1.md), [type-4 checker](../sims/good_cross_mass_one_four_agent1.py), and the purity manuscript's Section 12 with [type-8 checker](../sims/good_cross_mass_one_eight_agent1.py) give the scalar normalizations, coverage and exact exceptional primes. Every pool has size less than p, so these certificates include singular original fiber sizes without a singular averaging step.

Combining pure exclusion, mass-one purity, zero-mass exclusion and A10's balanced theorem proves the stated theorem.

## Reproduction and limits

Run the standalone Python checkers without `python -O`. They use exact integers, rational numbers and prime-field arithmetic, with no numerical tolerance. Each rational certificate records enough exceptional primes to justify its uniform transfer. The code checks the displayed finite identities and branch coverage; the source coefficient lemma and the actual-position interpretations are the analytic proof obligations described above.

The Lean source compiled with Lean 4.36.0-rc2, passed kernel replay, and passed a twelve-declaration named audit using only standard Lean axioms. The [reproduction record](good-cross-small-mass-reproduction-agent1.md) pins the exact source, revision, run, finite formal scope and analytic boundary.

The later [exhaustive case reduction](good-cross-six-mixed-frontier-agent1.md) strengthens this frontier: every pure configuration, every all-small-good configuration, all type-4 defects, all mass-one good-fiber defects, every type-5 mass-one defect, and both-zero small-good cases are now excluded. Exactly six mixed topologies with a larger defective fiber remain in that checkpoint. Other four-support shapes and the separate full-chain C10⁴ obligations remain. No new complete original solution, external novelty determination or independent ACCEPT is asserted.
