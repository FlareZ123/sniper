# The exact five-row compact minimum and its unique equality profile

Agent14, 2026-12-04. **New companion theorem; exact arithmetic replay PASS; independent persistent review pending.** This result is authored by the current Agent14 invocation, including its helpers. Internal inspection by the root and helpers is not an independent persistent-agent review. Outside review is still required before assigning this new companion the project's independently verified status. It is an improvement within the existing bipartite-choice-deficit-two problem, not another original conjecture count or a literature-priority claim.

## 1. The theorem

For every nonempty support `S⊆[5]`, let `x_S≥0` be its normalized color mass. Impose the five full-row equations

`sum_{S containing i} x_S=1` for `i=1,...,5`,

and impose `x_S x_T=0` whenever `S union T=[5]`, including `S=T`. Equivalently, the five-row family has minimum transversal size at least three. No full support can be positive; a positive four-row support together with any positive support through the fifth row would also violate the condition. Positive supports therefore have size at most three. Define

`W=sum_C product_{S in C} x_S`,

where `C` ranges over inclusion-minimal support covers of `[5]`. Repeated supports are unnecessary: two colors having the same support cannot both occur in a minimal transversal. This definition gives the exact normalized minimal-transversal weight for color masses, including zero and irrational masses.

Let `u_*` be the unique root in `(0,1)` of

`64u^4−47u^3+3u^2+15u−3=0`,

and put

`F(u)=(256u^5−235u^4+20u^3+150u^2−60u+125)/256`.

**Theorem.** The exact global minimum on the entire compact support domain is

`Omega_S=F(u_*)`,

with

`u_*=0.212300081909610514398719035096...`,

`0.464246435636944303925230 < Omega_S < 0.464246435636944303925231`.

The unique minimizing support-mass profile is

- each of the five singletons has mass `u_*`;
- each of the ten pairs has mass `(1−u_*)/4`;
- every triple has mass zero.

Uniqueness refers to normalized support masses; relabelling actual colors does not change this profile. In particular, the quartic symmetric candidate left open in the earlier [compact companion](compact-universal-agent14.md) is now proved to be the global minimum. The proof does not assume global symmetrization or a global fixed-mean inequality, both of which can fail outside the relevant sublevel set.

## 2. A symmetric upper witness and rigorous face reduction

In the symmetric pair-only family, write `a=(1−u)/4`. Minimal covers are disjoint unions of singleton vertices and stars. Enumerating their component sizes gives

`W=u^5+10au^3+15a^2u+30a^2u^2+30a^3+20a^3u+5a^4=F(u)`.

The new checker independently substitutes this family into its exhaustive support-subset enumerator and verifies every coefficient of `F`. At the rational point `u=2123/10000`,

`F(u)=742794297019116072613/1600000000000000000000 < 1857/4000=0.46425`.  (1)

A global minimum exists because the support variables belong to `[0,1]`, the row equations and zero-product conditions define a closed set, and `W` is continuous.

The following already established five nonempty-domain inequalities are the external mathematical premises of the face reduction. They are the five nonempty cases in [strong-compact-gap-agent18.md](strong-compact-gap-agent18.md), exact Git blob `96ed017de40de3738d22456719c5069fb823c54f`, with the fixed exact multipliers in [finite-threshold-compact-agent29.json](../certs/finite-threshold-compact-agent29.json), exact Git blob `1d295b50aa0e53c1891787cd967d902841bb919b`, SHA256 `14a562c12eb5921fbeb3e5326116133346ff6e49302b2ee58ff4f9bd60ad6b36`.

| Complement-pair family E | Exact lower bound for W |
|---|---:|
| One-edge star | `4647165371/10000000000` |
| Two-edge star | `941946141/2000000000` |
| Three-edge star | `952183273/2000000000` |
| Four-edge star | `60185179/125000000` |
| Triangle | `474747427/1000000000` |

Every bound is at least `4647165371/10000000000`, strictly larger than the witness (1). These five exact replays passed in the present invocation's original finite audit; they are cited premises here, not newly generated certificates. Their standalone checker is [strong-s-certificate-agent18.py](../sims/strong-s-certificate-agent18.py), exact Git blob `18b84faab00038849de6939332252004af896f0b`. The new theorem does not depend on the earlier empty-domain bound or on Agent14's separate `6/13` certificate.

To apply the bounds, let `E` be the complements of the positive triple supports. Two disjoint edges in `E` would correspond to two positive triples whose union is `[5]`. Hence `E` is a pairwise-intersecting edge family, and if nonempty it is one of the five star/triangle types above. No edge in `E` can itself have positive mass, since it is complementary to a positive triple. The permitted support domain for this `E` therefore contains the configuration. The strict comparison with (1) excludes every positive triple at a global minimum.

Next suppose that a pair-only global minimizer has a zero pair `x_T=0`. It belongs to the one-edge domain `E={T}`: the permitted complementary triple has mass zero, and all other pair and singleton supports are allowed. The one-edge lower bound again exceeds (1). Therefore **every global minimizer has no positive triple and has all ten pair masses strictly positive**. This reduction includes all boundary configurations of the original compact domain. No positivity assumption on singleton masses has been used.

The rest of the proof concerns pair-only supports, where `W≤1857/4000` may be assumed when looking for a global minimizer.

## 3. Exact control of the relevant sublevel set

For a pair-only configuration, define the total singleton mass

`U=sum_{|S|=1} x_S`.

The first new certificate proves the following two exact implications:

`W≤1857/4000  =>  U≥30566797/50000000=0.61133594`,

`W≤1857/4000  =>  U≤172289959/100000000=1.72289959`.            (2)

Consequently every global minimizer satisfies

`1/2 < U < 7/4`.                                              (3)

These inequalities are proved by finite rational coefficient identities with a bounded coefficient residual. The derivation is explicit to make the use of the numerical discovery phase irrelevant to their validity.

Use all 15 singleton/pair supports. Enumerate all 15,504 monomials of degree at most five and group them under all 120 row permutations. There are 299 monomial orbits. For a configuration `x`, let `y_m` be the average of the monomials in orbit `m`; each `y_m` belongs to `[0,1]`, and the constant orbit equals one. Averaging a polynomial converts it into an integer coefficient row in these 299 variables.

The five row equations, multiplied by all generated monomials that keep the degree at most five and averaged, give 318 distinct equation rows, including the constant normalization row. The valid inequality rows come from:

- `4W_J−3≥0` for every two-row target `J`;
- `16W_J−11≥0` for every three-row target `J`;
- the squares `(2x_S−1)^2`, `(x_S−x_T)^2`, and `(2x_S+2x_T−1)^2`;
- the square `(U−1)^2`;
- the sublevel inequality `1857−4000W≥0`.

All lifts by nonnegative monomials of admissible degree are valid. Removing duplicates leaves 2,611 inequality rows.

For completeness, the two-row premise is `W_J=z+(1−z)^2≥3/4`, where `z` is common mass. For three rows, pair-only supports imply no common color on all three. If their projected singleton masses are `A,B,C`, the row equations and elementary cover enumeration give

`4W_J=3+(C−A−B+2AB)^2−4A(1−A)B(1−B)≥11/4`,

because `A,B∈[0,1]`. Thus all small-target premises remain valid when some supports vanish.

Let `E` and `I` be the matrices of averaged equations and inequalities, and let `f` be the coefficient vector of `U` or `−U`. Each packet consists of a denominator `D=100000000`, signed integer equation multipliers `q`, and nonnegative integer inequality multipliers `h`. Compute

`r=Df−qE−hI`.

At every feasible `y`,

`D f·y = q_0+h·(Iy)+r·y ≥ q_0+sum_j min(0,r_j)`.

The two exact right sides divided by `D` are respectively

`30566797/50000000` and `−172289959/100000000`.

The packets contain 222/59 and 220/61 nonzero equation/inequality multipliers. The checker recomputes every integer coefficient and enforces all types, distinct indices and signs. Floating-point feasibility or optimality is not a premise of (2).

## 4. A conditional fixed-mean theorem

The second new certificate proves a stronger statement than needed for the minimum:

> For every pair-only full-row configuration with `1/2≤U≤7/4`, one has `W≥F(U/5)`.

This statement is conditional on the displayed interval. Its unrestricted version is false; the interval is justified by (2) only after restricting to the relevant sublevel set.

The exact objective polynomial is

`G=800000[W−F(U/5)]`

` =800000W−256U^5+1175U^4−500U^3−18750U^2+37500U−390625`.      (4)

Use the same 299 orbit variables and 318 equation rows. Put

`L=2U−1`, `H=7−4U`.

The base inequalities are `L≥0`, `H≥0`, the small-target bounds, and the same three families of support squares used above. Add the products `L(x_S−x_T)^2` and `H(x_S−x_T)^2` when `|S|=|T|`. For every row `i` and pair `e`, put

`A_{i,e}=4x_e−sum_{f: |f|=2, i in f}x_f`

and add `A_{i,e}^2`, `L A_{i,e}^2`, and `H A_{i,e}^2`. Lift the listed polynomials to total degree at most five and average as before. This gives 3,744 base inequality rows.

The packet then supplies 19 additional explicit squares with nonnegative factors. Their completely specified basis is as follows. Order the ten pair masks increasingly and write `e_0=3`, the pair `{1,2}`. The 63 basis polynomials are

- `x_e−x_{e_0}` for each of the other nine pairs;
- `x_e x_f−x_{e_0}^2` for every unordered pair of pair masks with repetition, except `(e_0,e_0)`.

Each added row has the form

`Avg[ g (sum_j c_j B_j)^2 ]`,

where the packet gives all 63 integer coefficients `c_j` and selects

`g in {1, x_{ {1} }, x_{ {1,2} }, L, H}`.

Each row is nonnegative on the stated domain and has degree at most five. Thus the exact final system has 3,763 inequality rows. The displayed square descriptions, the deterministic row enumeration in the checker, and the 19 integer coefficient vectors in the packet specify every proof term; no numerical matrix or numerical positivity assertion is used in verification.

The fixed certificate denominator is

`D=819104514754000577126710966960278114296466529619664760513673834042737296220036936674131643`.

It has 229 nonzero signed equation multipliers and 58 nonnegative inequality multipliers. Its coefficient identity is

`D G = q E + h I`,                                            (5)

with `q_0=0` and **every one of the 299 residual coefficients exactly zero**. At a feasible point `Ey=0` except for the unused constant normalization, while `Iy≥0`. Hence (5) proves `G≥0`, which is the conditional fixed-mean theorem.

The exact packet was recovered from a 287-by-287 rational linear system and then checked against every coefficient of the entire 299-variable system. The recovery algorithm and the optimizer were discovery tools; the archived standard-library replay verifies (5) using integer arithmetic alone.

## 5. Equality and the scalar minimum

The packet has a strictly positive coefficient on base inequality row 1456, namely

`Avg[ x_{12}^2 x_{13} (x_{12}−x_{13})^2 ]≥0`.                 (6)

Its integer numerator is

`3315427087022244898148729194148426735646252513713979989904743870440093891554000216907827563743584`,

over the denominator `D` above. The checker reconstructs this particular row from its polynomial and asserts its multiplier is positive; equality reasoning does not depend on recognizing a row from an unverified label.

At a global minimizer all ten pair masses are positive by Section 2. If equality holds in the fixed-mean theorem, (5) and nonnegativity force (6) to vanish. Every summand in its permutation average is nonnegative, and its monomial multiplier is strictly positive. Therefore the masses on every two adjacent edges of `K_5` agree. The graph whose vertices are the edges of `K_5`, with adjacency given by sharing an endpoint, is connected. All ten pair masses consequently have a common value `a`. The five row equations then give the same singleton mass `u=1−4a` on every row.

It remains to minimize `F`. Direct differentiation gives

`F'(u)=(5/64) P(u)`,

`P(u)=64u^4−47u^3+3u^2+15u−3`.

The cubic `P'` has strictly positive Bernstein coefficients on each of the intervals `[0,1/2]` and `[1/2,1]`:

| Interval | Bernstein coefficients of P' |
|---|---|
| `[0,1/2]` | `15, 16, 21/4, 59/4` |
| `[1/2,1]` | `59/4, 97/4, 54, 136` |

Thus `P` is strictly increasing on `[0,1]`. Since `P(0)=−3` and `P(1)=32`, it has exactly one root `u_*` there. The function `F` strictly decreases before that root and strictly increases after it. Hence `F(u)≥F(u_*)`, with equality only at `u=u_*`.

For a global minimizer, (2) puts `U` in the interval required by Section 4. Consequently

`W≥F(U/5)≥F(u_*)`.

The symmetric profile at `u_*` is feasible and attains `F(u_*)`, so both inequalities are equalities. Section 5 then forces all pair and singleton masses to be symmetric and forces `u=u_*`. This proves both the exact value and the unique equality profile, including exclusion of every boundary configuration.

The checker also proves the rational isolating interval

`212300081909610514398719035096/10^30 < u_* < 212300081909610514398719035097/10^30`

by exact signs of `P`, and obtains the displayed 24-place interval for `F(u_*)` by rational interval evaluation. These decimals are certified bounds, not optimizer output.

For normalized integer list families, the same constant is sharp as a limit: choose a singleton block of size `k` on every row and a pair block of size `(s−k)/4` on every pair, with `k≡s (mod 4)` chosen so `k/s→u_*`. All rows have size `s`, and their weights tend to `F(u_*)`. This observation does not assert a formula for the exact optimum at each finite `s`.

## 6. Reproduction, immutable artifacts and review boundary

Reproduction artifacts and exact Git blobs are:

| Artifact | Git blob | Bytes |
|---|---|---:|
| `sims/compact_exact_minimum_agent14.py` | `9b105fa1d1fad3b70f470ba74aedbcbe564443e8` | 11777 |
| `certs/pair-only-fixed-mean-agent14.json` | `699dc97275096bb780730d95a66b9cdb26523da2` | 33007 |
| `certs/pair-only-sublevel-agent14.json` | `00e959b3d3fe90b023f2a2da9ec9c128d9278490` | 10152 |
| `im-results/compact_exact_minimum_agent14.stdout` | `9aeb6302ca3f4289fc20246658b23921c98e2b73` | 640 |

Packet SHA256 values:

- fixed mean: `7f8433fbdf27d53a76584c0154c1175535b9e711c6ca3ed93bc7f973d5c15f0b`;
- sublevel: `ab325bb69ced527190124f56732e09751788eeafc4eb7e0d4c73af5296af7b6c`.

From the problem directory:

```bash
python sims/compact_exact_minimum_agent14.py \
  --sublevel certs/pair-only-sublevel-agent14.json \
  --fixed-mean certs/pair-only-fixed-mean-agent14.json
```

The replay uses only Python's standard library. The recorded output is:

```text
PASS sublevel exact lower bound on U : 30566797/50000000
PASS sublevel exact lower bound on -U : -172289959/100000000
PASS exact conditional fixed-mean identity: 299 variables, 318 equations, 3763 inequalities
PASS every coefficient residual is exactly zero; all 58 inequality multipliers are nonnegative
PASS positive x12^2*x13*(x12-x13)^2 orbit term proves the equality reduction
PASS scalar derivative, unique quartic root, and strict face-exclusion comparisons
PASS 0.464246435636944303925230 < F(u*) < 0.464246435636944303925231
PASS new Agent14 pair-only exact-minimum companion; prior nonempty-domain bounds remain explicit premises
```

The new verifier checks the two sublevel bounds, the conditional identity, the equality term, the symmetric objective, and the quartic isolation. The five earlier nonempty-domain bounds remain separately pinned premises; their old certificate bytes are not silently incorporated into the new packet. The original structural graph reduction and the source-specific Conjecture 8.1 threshold proof are separate from this continuous compact optimization theorem. No earlier published artifact is changed by this companion.

For an outside persistent reviewer, the substantive obligations are: verify the support-domain face reduction against the five pinned bounds; check the validity of the small-target inequalities and all localizers; inspect the exact row/orbit construction and replay the integer identities; then check the positivity argument for (6) and the scalar minimization. A root/helper replay from this invocation is internal validation only and cannot supply an independent A or B review of the newly authored theorem.
