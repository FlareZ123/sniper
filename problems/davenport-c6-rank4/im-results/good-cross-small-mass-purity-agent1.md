# Small good-cross masses: purity and a tagged contraction theorem

Agent 1 proof manuscript, 2026-12-14. This is a new derivation in the current Agent 1 invocation, not an independent persistent-identity review. Its intended use is the `E=(4,5,8,12)` mass-p branch of the family-B reduction. The original source problem is not asserted solved here.

## 1. Setting and precise conclusions

Let p be an odd prime. The original family-B atom M has length 8p-2 in `F_2^4 × F_p^4`, with binary types `4,...,15`, each occurring `2m_g+1` times, and total pair mass `4p-7`. Let H be a hyperplane containing every label outside

    E=(4,5,8,12).

Write pi for a quotient functional with kernel H and suppose `sum_E m_g=p`. The inherited A118 three-type mass theorem implies that every marked type contains a nonzero quotient scalar. A8's strengthened one-defect capacity, proved in A10's unrestricted manuscript, says

    sum_E (m_g - max(0,M_g-m_g-1)) <= 1,

where M_g is the maximum multiplicity of a nonzero quotient scalar. Consequently every marked fiber is constant and nonzero except possibly one fiber. If that fiber has mass at least two, it consists of `2m_g` copies of one nonzero scalar and one exceptional scalar. A mass-one exceptional fiber may initially be arbitrary.

**Purity theorem.** Assume `p>=7`, one of `m_4,m_8,m_12` is zero or one, and the other two are at least two. Then all four marked fibers have constant nonzero quotient projection, including type 5 and without a nonsingular-size assumption. Sections 7 and 9 prove the zero cases; Section 11 proves the mass-one cases using the root's exact arbitrary-triple gate. The symmetry interchanging 8 and 12 covers both placements.

The proof uses the existing exact A10 certificates with weaker mass hypotheses, and the new tagged-contraction lemma below. The characteristic-five case is already excluded by the existing complete four-support mass-five theorem and is not reproved here.

**Tagged-contraction lemma.** There is no minimal zero-sum sequence N of the following form:

- one distinguished position of binary type zero whose odd label lies in H;
- the twelve ordinary types `4,...,15`, of lengths `2n_g+1`;
- `sum_g n_g=4p-8`, `sum_E n_g=p-1`;
- every unmarked ordinary label lies in H;
- at least one of `n_4,n_8,n_12` is positive.

The tagged atom would have length `8p-3`. No prior rank-robustness or exterior-mass theorem is applied to this modified atom. Its contradiction is derived afresh from exact actual-position coefficient identities, five elementary transfer profiles, total projection, and a three-row coupled terminal.

**Opposite-pair corollary.** No marked fiber of any original good-cross mass-p atom can contain two positions with opposite quotient scalars. The two scalars may both be zero. The only inherited ingredient beyond the freshly derived tagged lemma is A113's individual mass bound `m_5<=p-2`: it gives total good-triple mass at least two, so contracting any marked pair leaves a positive good-triple mass. A113 is used only for this corollary, never applied to the modified tagged atom.

## 2. A10 outlier certificates under their exact weaker feasibility hypotheses

Normalize ordinary nonzero marked projections to `(1,x,y,z)` at `(4,5,8,12)`, and let r be the exceptional scalar divided by its ordinary scalar. For a genuine exception `r!=1`, including `r=0`, the five exact certificates in `sims/good_cross_outlier_agent10.py` have the following hypotheses. All unmentioned masses are merely nonnegative.

| Certificate | Exceptional type | Exact sufficient mass bounds | Forced identity, up to sign |
|---|---|---|---|
| 1 | 4 | `m_4>=1, m_12>=1` | `(r-1)(x-z)=0` |
| 2 | 4 | `m_4>=2` | `(r-1)(x-1)=0` |
| 3 | 4 | `m_4>=2` | `(r-1)(y+z-1)=0` |
| 4 | 8 | `m_8>=1, m_12>=1` | `(r-1)(x-z)=0` |
| 5 | 8 | `m_8>=2` | `(r-1)(x-z-1)=0` |

These are changes in theorem scope, not new coefficient tables. For a row with marked shift d and exceptional selection bit b, feasibility means

    0 <= m_j+d_j-b <= 2m_j.

Check this both initially and after every tied complement. All constant fibers obey `-m_i<=d_i<=m_i+1`. The first/fourth certificate has `d_4=d_8=0`, with the only negative ordinary shift `d_12=-1`. The second/third have `d_4=-1` in a row using both exceptional statuses, requiring `m_4>=2`. The fifth similarly requires `m_8>=2`. Complementation preserves the stated interval bounds. Increasing a mass preserves feasibility.

The ordinary exceptional pool size `2m_j` is a unit modulo p in all applications here, because another marked fiber is active and total marked mass is p. Constant singular-size fibers can be averaged by A10's dummy-position construction: all required counts are interior for singular fibers at `p>=7`. Fibers of masses zero or one have nonsingular sizes 1 or 3. Thus there is no new division by a vanishing fiber size or exceptional scalar.

It follows immediately that:

- an exception at type 4 of mass at least two is impossible whenever either type 8 or type 12 is active (use the symmetry interchanging 8 and 12 if necessary);
- an exception at type 8 of mass at least two is impossible whenever type 12 is active;
- the corresponding assertion holds at type 12.

For example, the last two equations force simultaneously `x=z` and `x=z+1`. In the first case the three equations force `x=z=1` and `y=0`, contrary to the nonzero ordinary projection of the remaining marked type.

## 3. The tagged atom has the same finite profiles and a different common normalization

Suppose N satisfies the tagged-contraction hypotheses. Its binary rank is four because all twelve ordinary types still occur. Put

    D=4(p-1),     N_length=8p-3.

On the binary-zero Boolean kernel, minimality makes the odd-zero indicator equal to `delta_empty+delta_full`. Choose an actual-position character of minimum representative weight D, always including the distinguished binary-zero position. Since D is even, the same Fourier/Wilson argument as the original family-B identity gives

    sum over minimum representatives of tau(product of selected forms)
      = 2^(D+1-(N_length-4))
      = 2^(4-4p)
      = 1 in F_p.                                      (T1)

This calculation replaces the original normalization `1/2` by `1`. It does not claim that the tagged atom is itself an original family-B atom.

The ordinary pair-mass total is `4p-8`. Select the tagged position, ordinary counts `n_g+1` at an interior extra set Q and `n_g` elsewhere in the interior, and marked counts `n_i+d_i`. If `|Q|=3` and `sum_i d_i=0`, the total selected weight is

    (4p-8)+1+3 = D.

The tagged position is fixed under every binary dual word. Hence all weight gaps are exactly the old literal gaps

    G(v)=|Q_v|+sum_i d'_i(v)-3,

where `Q_v` is Q complemented on the unmarked types hit by v and `d'_i=1-d_i` at a hit marked type. If a tied word has `|Q_v|>3`, the number of selected H positions, including the tagged position, is

    (3p-7)+|Q_v|+1 > 3(p-1),

so its coefficient is zero. At `|Q_v|=3`, exactly `p-1` marked factors remain and their coefficient factors as the product of their quotient scalars times the three-variable H-socle coefficient. These observations establish every transfer identity used below directly in the tagged atom.

## 4. Saturation and five transfer profiles in the tagged atom

The baseline `Q=(6,7,10), d=(0,0,0,0)` has nonnegative gaps, and all contributing zero-gap words avoid every marked fiber. Its nonzero identity (T1), valid for every actual choice of marked `n_i` positions, forces every active marked fiber to have a constant nonzero quotient scalar. Indeed each position can be selected; then exchanging one selected and one unselected position gives equality of scalar values. Inactive scalar values may be zero.

Write these four scalars `(x,y,z,w)` at `(4,5,8,12)` and

    A=product over active i of t_i^n_i != 0.

For a fixed actual interior selection I, always including the tagged position, let `I_v` denote its ordinary-fiber complement by v. At interior-extra cardinality three define

    C_v=A*tau_H(product over I_v).

There is no factor 2 here: the new right side is one. The following finite profiles are precisely the good-shape rows from `QuadExterior103.lean`. They yield the indicated identities whenever the deficit type is active.

| Interior Q | Marked d | Deficit type | Identity |
|---|---|---|---|
| `(9,10,11)` | `(-1,0,0,1)` | 4 | `x=z+w` |
| `(9,10,11)` | `(-1,1,0,0)` | 4 | `x=y` |
| `(9,10,11)` | `(0,-1,1,0)` | 5 | `y=z+w` |
| `(6,9,15)` | `(0,1,-1,0)` | 8 | `z=y` |
| `(7,10,13)` | `(0,1,0,-1)` | 12 | `w=y` |

For each contributing word, the marked shift is minus one at the deficit type and plus one at the indicated summand type. The same actual interior selection has a unique-contributor zero-shift baseline, normalizing its C coefficient to one. Thus the original transfer calculation remains valid with the new common normalization.

First suppose type 4 is active. The first two transfers give `x=y=z+w`, with `x!=0`. If type 8 is active, its transfer gives `z=y=x`, and hence `w=0`; type 12 is then inactive. If type 12 is active, similarly `w=x,z=0`, and type 8 is inactive. Even if both 8 and 12 are inactive, every active marked fiber has scalar x. The four singleton scalars sum to `3x`, and the pair contribution is `2(p-1)x=-2x`. The total quotient sum is consequently x, a contradiction. This case uses no three-type exclusion theorem and requires no second active good type.

It remains that type 4 is inactive. At least one of 8 and 12 is active; use their symmetry to assume type 8 is active. Its transfer gives `z=y!=0`. No assumption that type 12 is active is made in the next step.

## 5. The three-row terminal also survives the tag

Fix the same actual interior set with extras `Q=(6,7,9)` and the tagged position selected. The following rows are the exact good-shape rows in `QuadExteriorTerminal103.lean`. We retain general scalar values instead of specializing them. This is the strengthening that permits just one active good type.

| Start word | Marked d | Equation |
|---|---|---|
| 0 | `(0,1,-1,0)` | `(y/z) C_0=1` |
| 0 | `(1,0,-1,0)` | `(x/z) C_0+(w/z)(C_5+C_7)=1` |
| 5 | `(0,1,-1,0)` | `(y/z)(C_5+C_7)=1` |

For complete literal detail, the contributing `(global word, marked shift)` pairs after discarding terms with more than three interior extras are respectively

    row 1: (0, (0,1,-1,0));
    row 2: (0, (1,0,-1,0)), (5, (0,0,-1,1)), (7, (0,0,-1,1));
    row 3: (5, (0,1,-1,0)), (7, (0,1,-1,0)).

The last row starts at the actual complement `I_5`, not an independently chosen set. Its contributing relative words are 0 and 2, therefore its global words are 5 and 7. The tag is unchanged throughout. Every negative shift is at type 8, whose mass is positive. These general-scalar coefficient tables, all 16 gaps per row, the five transfers, their unique-contributor baselines, and the saturation profile are checked in `tagged_good_cross_profiles_agent1.py`.

Since `y=z!=0`, the first and third equations give `C_0=C_5+C_7=1`. The middle equation now gives `x+w=z`. Every active marked fiber has scalar z: this holds for 8 and 5, while an active type 12 has `w=y=z` by its transfer. Type 4 is inactive. The four singleton scalars sum to

    x+y+z+w = (x+w)+(y+z) = 3z,

and the pair contribution is `2(p-1)z=-2z`. Total quotient sum is z, contrary to `z!=0`. This proves the tagged-contraction lemma with only one positive good-triple mass.

The proof did not invoke the prior lower bound `sum_E m_i>=p-1`, the A118 large-fiber theorem, the A131 three-type theorem, A113's individual mass bound, or any result whose hypothesis was the unmodified atom length. Those dependencies in A103's general discussion are unnecessary: when type 4 is active, total projection already contradicts the transfer equations; otherwise one of 8 and 12 is active and the general-scalar three-row terminal completes the argument. Only literal coefficient profiles, the reconstructed identity (T1), saturation, and total projection were used.

## 6. Contracting an actual opposite pair

Take two distinct actual positions of the same marked type with quotient scalars summing to zero. Replace them by their group sum. The new position has binary type zero and odd part in H. Every nonempty proper zero-sum subsequence of the contracted sequence would lift to one of the original atom: a selected new position lifts to both original positions. Thus the contracted sequence is still an atom. If its new position were itself zero, it would already contradict minimality; the argument does not require separately assuming it nonzero.

The ordinary mass of its marked type decreases by one. The total ordinary mass becomes `4p-8`, marked mass `p-1`, all ordinary multiplicities remain odd and positive, and the length is `8p-3`. If at least one new mass among 4, 8 and 12 is positive, the tagged-contraction lemma applies.

In the original atom, A113's `large-parity-pool-mass-agent113.md` proves that every individual marked mass is at most `p-2`, including type 5. Therefore

    m_4+m_8+m_12 = p-m_5 >= 2.

Contraction of any marked pair lowers this sum by either zero or one, leaving it positive. The tagged lemma consequently excludes every same-type opposite pair in the original mass-p good-cross atom, with no small-mass hypothesis. This use of A113 is explicitly restricted to the original atom, whose length and hypotheses match its theorem.

## 7. Purity at `m_4=0, m_8,m_12>=2`

The singleton at 4 is nonzero by the inherited three-type rank-loss bound; normalize its scalar to one. The one-defect capacity leaves at most one nonconstant marked fiber. The weaker-feasibility outlier certificates exclude a defect at 8 or 12, because both masses are at least two. The singleton at 4 is already constant. It remains to exclude an arbitrary defect at type 5, including `m_5=1`.

Write the constant nonzero type-8 and type-12 projections as y,z. There are at least `m_5` nonzero positions at type 5: for mass at least two this follows from `M_5>=2m_5`, and for mass one it follows from genuine exteriority. For any actual `m_5`-subset A of nonzero projections, put

    P_A=product of projections in A != 0,
    P_complement=product of projections outside A,
    X_A=P_complement/P_A.

For every occurrence of type-5 shift zero use A, and for shift one use its actual complement. A10's complementary-selection calculation writes the H-vector contribution with one independent rescaled slope and is polynomial at `X_A=0`.

The third and fourth old six-row certificates require no negative shift at type 4: initially `d_4=0`, and after ties `d_4` is 0 or 1. They therefore remain feasible for `m_4=0`. Their only negative shifts are at types 8 and 12, bounded below by minus two. As `p>=7`, any singular good-fiber size has mass `(p-1)/2>=3`, so A10's dummy average is valid at all their counts. Thus for every such A,

    (X_A-z)(y-z+1)=0,
    (X_A-y)(y-z-1)=0.                            (P1)

These two equations determine a unique nonzero X for fixed nonzero y,z whenever a solution exists. If `y-z` is neither 1 nor minus one, they force `X=y=z`; if `y-z=1`, they force `X=z`; if `y-z=-1`, they force `X=y`. In every case X is nonzero.

In particular there can be no zero scalar anywhere in type 5: a nonzero A exists, while any zero lies in its complement and would give `X_A=0`. Let P be the product of all type-5 scalars, now nonzero. Since `X_A=P/P_A^2` is constant over all `m_5`-subsets A, exchanging one chosen and one unchosen position shows that the squares of all individual scalars agree. When `m_5>=1`, every pair of positions can occur in such an exchange. In an odd-characteristic field, all scalars are therefore in `{t,-t}` for a nonzero t. If the fiber is nonconstant, it contains an actual opposite pair.

Contracting that pair leaves the positive masses at 8 and 12 unchanged, so Section 6 excludes it. This proves constant nonzero projection at type 5 and completes the purity theorem. This argument covers mass one without assuming a repeated nonzero scalar in advance.

## 8. Additional low-mass observation, not needed for Section 7

If the only possibly nonconstant fiber is type 4 and `m_4>=1`, one can derive a stronger direct transfer from the first A10 outlier row pair without assuming an ordinary/outlier model. Fix all other marked actual selections. Use the rows `(Q0,v,d)=((6,10),5,(0,0,0,-1))` and `((6,10),6,(0,0,0,0))`. The first has two scalar-only contributions at global words 5,7 and one affine contribution at global word 6, with type 5 increased and type 12 decreased by one. The second has only the same global-word-6 affine contribution. Choose the added type-5 position and removed type-12 position once, with nonzero scalars x,z. Their selected H-sum difference is fixed. Subtracting x/z times the second identity from the first makes every type-4 H contribution cancel, leaving

    product of the selected type-4 scalars * C = z-x

for one fixed coefficient C. If x differs from z, the product is the same nonzero constant for every actual `m_4`-subset, forcing type 4 constant and nonzero. Swapping types 8 and 12 gives the analogous statement with their scalar y.

Consequently, when `m_4=1`, `m_8,m_12>=2`, and type 4 is nonconstant, the three other fibers must all have the same scalar b, and the three type-4 scalars have sum `-b`. The opposite-pair corollary rules out an opposite pair among them. This is a sharply defined reduction, not by itself an exclusion. The Agent 1 root has independently reconstructed both literal profiles and the cancellation: with the original right side `1/2`, the difference has right side `(z-x)/2`, and a common nonzero factor absorbs the normalization in the displayed equation. The separate pooled Walsh certificate developed by the root addresses the remaining scalar configuration.

## 9. Purity at `m_8=0, m_4,m_12>=2`

Normalize the constant ordinary scalar at type 4 to one, and write the other ordinary scalars `(x,y,z)` at `(5,8,12)`. All are nonzero. The outlier certificates of Section 2 exclude a defect at type 4. The singleton at type 8 is nonzero and constant. Hence the only possibly nonconstant fiber is type 5 or type 12.

For a defect at type 5, use the same actual complementary subsets and effective product X as in Section 7. A10's second and third certificates are feasible with `m_8=0`, since all their shifts at 8 are 0 or 1. They give

    (X-1)(y+z-1)=0,
    (X-z)(y-z+1)=0.                                  (P2)

The two right-hand scalar factors cannot both vanish, since that would imply `y=0,z=1`. At least one equation fixes X to 1 or z, and hence X is uniquely determined and nonzero. The nonzero-subset argument, exchange of positions, and tagged opposite-pair contraction from Section 7 apply unchanged. Thus type 5 is constant.

Suppose instead type 12 is defective. Since `m_12>=2`, its scalars consist of `2m_12` copies of z and one exceptional scalar `rz`, with `r!=1`. The symmetric form of A10's fifth outlier certificate is feasible without a positive mass at 8 and gives

    (r-1)(x-y-1)=0,

so `x=y+1`, and in particular `x!=1`. In A10's second pure certificate, every type-12 shift is 0 or 1, including all tied complements. Apply it to an arbitrary nonzero `m_12`-subset A and its actual complement. If `Z_A=P_complement/P_A`, it gives

    (x-1)(y+Z_A-1)=0,

and therefore `Z_A=1-y` for every such A. This specialization is polynomial even at `Z_A=0`: retain all four H-slope symbols in the original affine row, and rescale the type-12 slope by `1/Z_A`. Its coefficient occurs only with shift 1, so every resulting exponent remains nonnegative. The original cancellation of the first three slopes also cancels the fourth because their shifts sum to zero. No division by the exceptional scalar is used.

If `r!=0`, both a subset containing the exceptional position and one avoiding it are available; their effective products are respectively `z/r` and `rz`. Equality forces `r^2=1`. Since the exception is genuine, `r=-1`, giving an actual opposite pair, excluded by Section 6. The sole remaining possibility is `r=0`, and then `Z_A=0`, so `y=1,x=2`.

This last case is excluded by a new two-row literal certificate developed by the Agent 1 symbolic subtask. Fix base interior extras `Q0=(6,7)` and starting word 4. Select the zero-projection exceptional position at type 12. Compare marked shifts `(-1,1,0,0)` and `(0,0,0,0)`. With ordinary projection tuple `(1,2,1,z)` and zero exceptional projection, all other tied terms vanish, and the two rows have the same actual interior coefficient J. Their normalized identities are

    2J=1,                  J=1.

Their difference contradicts `1!=0` in every field. The minimum-capacity profile `(2,0,0,2)` makes both rows feasible. This gate uses actual positions and no averaging; the symbolic subtask supplies its separate literal checker and Lean statement. This excludes the last defect and proves the second purity case. Interchanging 8 and 12 gives the remaining case.

## 10. A sharp line lemma after omitting one exceptional pair

The following elementary statement supplies the needed large-minority cutoff for one-defect pair models.

**Line lemma.** Let p be prime with `p>=17`, let `5<=c<=(p-1)/2`, and let `d` be a nonzero residue different from minus one. There exist at least three distinct integers x in `[1,c]` such that

    d*x mod p lies in [1,p-1-c].                       (L1)

Suppose otherwise. Put `A=d*[1,c]` and `I=[p-c,p-1]`. At most two elements of A lie outside I, so `|A intersect I|>=c-2`. Equivalently, at most two of the c preimages of I lie outside `[1,c]`.

If `c>=6`, the set `A intersect I` contains at least `c-5` adjacent pairs: deleting at most two entries from an interval of length c destroys at most four of its `c-1` adjacencies. Put `e=d^{-1}` modulo p. Each adjacent pair pulls back to two points of `[1,c]` differing by e. Since `p>2c`, their overlap count is

    max(0,c-e)+max(0,c-(p-e)),

with at most one nonzero summand. Consequently the least absolute representative of e has magnitude at most 5. Thus `e` is one of `±1,...,±5`; the value `e=-1` is excluded by the hypothesis on d. The preimages of I are precisely `-e*j mod p` for `1<=j<=c`.

For `c>=15`, if `e=k>0`, the first three preimages `p-k,p-2k,p-3k` are all greater than c because `3k<=c` and `p>=2c+1`. If `e=-k`, with `2<=k<=5`, at least

    floor(2c/k)-floor(c/k) >= floor(c/k) >= 3

indices satisfy `c<k*j<=2c<p`; all lie in `[1,c]` and have preimages outside that interval. Both cases contradict the bound of two outside preimages.

For `6<=c<=14`, if `p>6c`, a positive e again has all preimages greater than c. For `e=-k`, `2<=k<=5`, there is no wrap, and at most `floor(c/k)` preimages lie in `[1,c]`, leaving at least three outside. Thus only `p<=6c` remains.

For `c=5`, the set `A intersect I` has at least three points. If two are adjacent, their preimages give `|e|<=4`, and the same no-wrap argument handles `p>6c`. If no two are adjacent, its three points must be `{-1,-3,-5}` modulo p. Writing `u=-e mod p`, one has `u,3u mod p,5u mod p` all in `[1,5]`. Since `3u<=15<p`, the second condition forces `u=1`, or `e=-1`, excluded. This also reduces the `c=5` case to a bounded check.

The only remaining arithmetic is

    5<=c<=14,  max(17,2c+1)<=p<=6c,  e in {±1,...,±5},
    gcd(e,p)=1, e!=-1.

The independent exact checker `good_cross_line_lemma_agent1.py` verifies all 2,178 such triples, including composite integer moduli, and finds at least three outside preimages in every case. The largest modulus checked is 84. The proof above handles every larger modulus analytically; this is a finite remainder, not extrapolation from prime enumeration. This proves (L1).

For the pair-count application, discard one exceptional binary-zero pair, and partition the remaining `p-1` pairs into a majority class of size `p-1-c` and a minority class of size c. Both pair scalars are nonzero and distinct. Normalize them to 1 and q. A94's actual-position interior-coset polynomial at binary zero has degree at most two. Averaging over the two classes is valid since both class sizes are less than p; on the count line `y=-q*x`, it equals one at the origin and zero at every nonzero feasible scalar-zero count. Set `d=-q`, which is nonzero and not minus one. Three distinct x furnished by (L1) give three roots of a univariate polynomial of degree at most two, while its value at zero is one, impossible. Therefore

    c<=4 for every prime p>=17.

The smaller primes 7, 11 and 13 are finite cases with `c<=(p-1)/2`. This exception is necessary for the line lemma itself: at `p=13,c=6,d=4` or 10, exactly two feasible nonzero x occur. The exact checker preserves this explicit exception, rather than silently using the stronger cutoff there.

## 11. All exceptional good-triple mass-one fibers reduce to one explicit model

Assume one of `m_4,m_8,m_12` equals one and the other two are at least two. The one-defect capacity allows only one nonconstant marked fiber. Section 2 excludes defects at the two large good fibers. A defect at type 5 is excluded by the effective-product and opposite-pair arguments: use (P1) if the small good type is 4, and (P2) if it is 8 or 12. It remains to consider a nonconstant triple at the small good type itself.

For small type 4, Section 8 already proves that all three other marked fibers have one common nonzero scalar b. The three exceptional scalars have sum `-b`, and no two sum to zero.

For small type 8, write the constant projections at `(4,5,12)` as `(1,x,z)`. Use the precise rows `(Q0,v,d)=((6,10),5,(0,0,0,-1))` and `((6,10),6,(0,0,0,0))`. The first has relative tied words 0,2,3, giving global words 5,7,6; none hits binary type 8. The second has only relative word 0, giving global word 6. The global-word-6 affine term is shared, with type 5 increased and type 12 decreased in the first row. Fix the added and removed actual positions, and subtract x/z times the second row. Every selected-type-8 H contribution cancels. Multiplying by the common nonzero normalization leaves

    (selected type-8 scalar) * C = z-x,

with C independent of which one of the three positions is selected. If `x!=z`, all three scalars are therefore the same nonzero value. Thus a nonconstant triple requires `x=z=b`.

For a nonzero selected singleton of the triple, write Y for the product of the other two scalars divided by the selected scalar. A10's second certificate has all type-8 shifts in `{0,1}`, including ties. Its complementary-subset specialization gives

    (b-1)(Y+b-1)=0.                                  (P3)

As in Section 9, retaining and rescaling the fourth affine slope, here the type-8 slope, makes this a polynomial identity even if Y is zero. If `b!=1`, then `Y=1-b!=0` for every nonzero selected singleton. Hence none of the three scalars is zero, all their squares agree, and a nonconstant triple contains an opposite pair. Section 6 excludes such a pair because the two other good masses remain positive. Therefore `b=1`: the three other marked fibers all have scalar one. Their total contribution is

    2(p-1)+3 = 1 in F_p,

so the exceptional triple sums to minus one. Interchanging types 8 and 12 proves the same statement for small type 12.

Thus in every remaining nonconstant mass-one case, after normalization:

- the small good type g is one of 4, 8, 12 and has exactly three scalars a,b,c;
- `a+b+c=-1`;
- no pair among a,b,c sums to zero;
- every other marked position has scalar one;
- the other two good masses are at least two.

This reduction has no assumption that the three exceptional scalars are nonzero or that two coincide. The inherited capacity theorem is used only to isolate the one possible exceptional fiber. A separate exact pooled Walsh certificate excludes this six-scalar pattern: split one same-type pair in a large good fiber, leave `p-2` equal binary-zero pairs, and retain the three exceptional positions plus five unit-projection singleton/split positions. The root's `sims/good_cross_mass_one_purity_agent1.py` handles each of g=4,8,12 by 21 rational parameter nodes and 16 integer duals, with no remaining leaves. The exceptional characteristics are `{2,3,5,7}`; characteristic seven is separately closed at all 21 nodes by 16 modular duals for each placement. Together with the inherited characteristic-five exclusion, this gate rules out every remaining nonconstant triple. Hence the purity theorem is proved for all three mass-one placements.

## 12. Pure `m_8=1` and `m_12=1` branches: complete bounded pool certificates

This section records the independent analytic reduction and exact certificates for the pure mass-one placement at 8. Interchanging 8 and 12 gives the other placement. Assume all marked fibers are constant and nonzero, `m_8=1`, and `m_4,m_12>=2`. Normalize the scalar tuple to `(1,x,y,z)`.

A10's second and third six-row identities remain feasible at `m_8=1` and give `(x-1)(y+z-1)=0` and `(x-z)(y-z+1)=0`. Their nonzero solutions split as follows. If `x=1`, then either `z=1`, giving the two-value tuple `(1,1,y,1)` already excluded by A94, or `y=z-1`. If `x!=1`, then `y+z=1`; the other coefficient `y-z+1=2y` is nonzero, so `x=z`. Thus the only branches are

    A: (1,1,z-1,z),           B: (1,z,1-z,z),

with `z!=0,1`.

Discard the one same-type pair at 8 for purposes of the two-count line argument. The remaining `p-1` binary-zero pairs have two nonzero scalar values, 2 and 2z. In branch A their z-class is exactly type 12; in branch B it consists of types 5 and 12. Both classes contain at least two pairs because `m_4,m_12>=2`. Let k be the number of z-pairs. The total quotient sum is respectively

    A: (2k+4)z=2k+3,         B: (2k-1)z=2k-2.

Choose the larger pair class as majority, let c be the minority count, and normalize the majority pair scalar to one. The line lemma in Section 10 gives `2<=c<=4` for p>=17. For p=7,11,13 retain the full finite range `2<=c<=(p-1)/2`. When the two classes tie, either designation is permitted.

The four combinations of branch and majority have the following normalized *twice-singleton* scalars v at `(4,5,8,12)`. The actual singleton scalar is `v/2`. The parameter q is the minority pair scalar, and g is a majority type with at least two pairs, so one pair can always be split into two actual positions.

| Family | Branch and majority | q | v at `(4,5,8,12)` | Split type g |
|---|---|---|---|---|
| 0 | A, scalar 2 | `(2c+3)/(2c+4)` | `(1,1,q-1,q)` | 4 |
| 1 | A, scalar 2z | `(2c-2)/(2c-1)` | `(q,q,1-q,1)` | 12 |
| 2 | B, scalar 2 | `(2c-2)/(2c-1)` | `(1,q,1-q,q)` | 4 |
| 3 | B, scalar 2z | `(2c+3)/(2c+4)` | `(q,1,q-1,1)` | 12 |

A vanishing denominator in these equations has a nonzero numerator, and is impossible. A zero q is also impossible because both original pair scalars are nonzero; these cases are explicitly marked void in the modular check.

Split one majority pair in type g. Leave a pool of `N=p-c-2` majority binary-zero pairs. The leftover groups have binary types and sizes

    types = (0,8,g, the two types in E outside {8,g}),
    sizes = (c,3,3,1,1).

The first group consists of minority pairs of scalar q; the second is the three actual type-8 positions; the third combines the split actual positions with the singleton of type g. The last two are singleton positions. The sum of leftover scalars is `C=c+2`, and a leftover selection of scalar L admits a scalar-zero completion by pool pairs exactly when `L` is not one of `1,...,C-1` modulo p. Its pool count is then uniquely `-L mod p` in `[0,N]`.

For every required field, `2<=N<p` and each leftover group size is less than p. Thus the exact A94 pool averaging and group symmetrization are legitimate without any assumption on the full fiber sizes. For a two-extra interior profile Q with gaps G, the necessary count-vector system has the integer Krawtchouk columns

    product_i K(n_i,j_i,k_i),

where `sum_i j_i` is even and some binary word w satisfies

    G_w + sum_i (n_i-j_i if w.type_i=1 else j_i) <= 2.

Known count rows have value one at the empty selection and zero elsewhere, with one representative taken from each complement pair. The full selection is paired with the empty one. This follows from the actual-position coset polynomial exactly as in A94; quotient labels have never been replaced by independent formal variables.

`good_cross_mass_one_eight_agent1.py` builds this necessary system and produces explicit exact duals. All twelve rational cases (four families and c=2,3,4) close with 13 nonzero integer weights each. For every supported dual row, the code includes in the exceptional-prime set all factors of the q denominator, the dual right side, and every numerator/denominator of `2L-2h`, `1<=h<C`. These are precisely the possible failures of specialization. It then recomputes and verifies all exceptional systems modulo p. The primes at least seven are

    {7,11,13,17,19,23,29,31,37,41,43,47,61}.

The modular cases give 6 duals and 2 void cases at p=7, 14 duals and 2 void cases at p=11, 18 duals and 2 void cases at p=13, and 12 duals at each remaining prime. Altogether the saved artifact `good_cross_mass_one_eight_certificates.json` contains 170 independently checked rational/modular duals. No residual branch remains. Together with Section 11, this excludes the full `m_8=1,m_4,m_12>=2` case, and by symmetry the full `m_12=1,m_4,m_8>=2` case.

