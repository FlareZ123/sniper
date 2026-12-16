# Nonconstant fibers when two good-cross masses vanish

Agent 1 conditional theorem, with completed exact rational and exceptional-field certificates. In a family-B mass-p good-cross atom, two of the three good masses cannot both vanish. The proof combines the analytic reduction and new nonconstant-fiber certificates below with the separately completed pure two-zero theorem and large-type-4 defect exclusion.

## Scope and inherited hypotheses

Work in the original family-B mass-p good-cross setting `E=(4,5,8,12)`, for p>=7. Suppose two of the good masses `m_4,m_8,m_12` vanish. Write g for the remaining good type. A113's individual mass bound gives `2<=m_g,m_5<=p-2`, since these two masses sum to p. The one-defect capacity theorem leaves at most one nonconstant marked fiber. Inactive good singletons are nonzero by the inherited three-type theorem. The new tagged-contraction argument in [the tagged-contraction proof](good-cross-small-mass-purity-agent1.md), Sections 3–6, excludes every same-type opposite pair in the original atom.

The pure two-zero sector is handled separately by the symbolic subtask's [pure two-zero proof](pure-two-zero-proof-agent1.md) and `sims/good_cross_two_zero_agent1.py`. A large nonconstant type-4 fiber was already excluded in the separate `sims/good_cross_large_four_defect_agent1.py` gate, by a one-node exact certificate. The remaining nonconstant placements are therefore the following three ordered pairs of actual binary types:

    (constant fiber A, defective fiber B) = (4,5), (8,5), (5,8).

The symmetry interchanging 8 and 12 supplies every omitted placement.

## 1. The constant large projection equals the sum of the two singleton projections

For `(A,B)=(4,5)`, normalize the scalar at 4 to one. The second A10 certificate has only shifts 0 or 1 at 5. For each nonzero selected complementary subset of type 5, its effective scalar X obeys

    (X-1)(t_8+t_12-1)=0.

If the second factor were nonzero, X would be uniquely fixed and nonzero. Exchange of selected positions would force all individual scalar squares equal; a genuinely nonconstant fiber would then contain an opposite pair. Thus `t_4=t_8+t_12`.

For `(A,B)=(8,5)`, the fourth A10 certificate gives the same conclusion in the form `t_8=t_4+t_12`. Its nonzero fixed effective scalar is the constant scalar at 8, and its only large negative shifts are at 8, so it remains feasible with the other good masses zero.

For `(A,B)=(5,8)`, capacity gives `2m_8` equal nonzero scalars and one distinct outlier at 8. The fifth A10 outlier certificate requires only `m_8>=2`. With ordinary scalars `(1,x,y,z)` at `(4,5,8,12)` and outlier ratio r, it yields `(r-1)(x-z-1)=0`. Since r differs from one, `t_5=t_4+t_12`.

Consequently all three placements have the same scalar model: normalize the constant fiber A to scalar one, let the two inactive good singleton scalars be `u,1-u`, with `u!=0,1`, and let B have `2K` ordinary scalars q and one outlier v. Here K is the mass of B. Total quotient sum gives

    v=2K(1-q)-2.                                    (1)

The ordinary scalar q is nonzero. A genuine defect has `v!=q`; the opposite-pair theorem adds `v!=-q`. A zero outlier v remains permitted and is included in every certificate.

## 2. Bounded majority/minority reduction

Form all p same-type pairs from ordinary positions and leave one singleton in each marked fiber. These actual disjoint binary-zero blocks have only two nonzero scalar values, 2 and 2q.

If q=1, all pairs have the same scalar and (1) gives v=-2. Splitting one or two pairs of the constant large type A is possible because its mass is at least two. The remaining pool has size `p-s`, while the four original singletons have scalars `(1,-2,u,1-u)` and the split positions have scalar one.

Suppose q differs from one. Let c be the smaller pair-class size. Both classes contain at least two pairs, so `c>=2`. A94's two-count quadratic line argument applies to the actual pair blocks without requiring that the singleton scalars belong to those two values. It gives `c<=4` for p>=13; at p=7,11 retain `c<=(p-1)/2`.

Normalize the majority ordinary scalar to one. There are two possibilities:

| Majority fiber | Actual singleton/scalar data | Outlier v |
|---|---|---|
| A | A scalar1; B ordinary q; other singletons `u,1-u` | `2c(1-q)-2` |
| B | B ordinary1; A scalar q; other singletons `u,q-u` | `2c-2(c+1)q` |

Each is an affine two-parameter pattern in q,u. The required nonzero forms are q, `q-1`, the two singleton scalars, the difference between v and the ordinary B scalar, and their sum. These are precisely the forms supplied to the exact branch solver.

## 3. Actual-position pool variants

Choose s=1 or 2 majority pairs and t=0,1,2 minority pairs to split into their actual positions. Both classes have at least two pairs, so all six choices are feasible. Leave the other `N=p-c-s` majority pairs as a binary-zero pool. The leftover groups consist of:

- `c-t` minority binary-zero pairs, each with normalized scalar q;
- `2s` actual majority positions and `2t` actual minority positions;
- the four original singleton positions, including the outlier v.

Actual scalar values are divided by two when the majority **pair** scalar is normalized to one. Group together positions having the same binary type and scalar; the outlier stays separate. The sum of leftover scalar values is `C=c+s`. A leftover selection of scalar L has a completion by a unique pool count in `[0,N]` exactly when

    L is not any of 1,...,C-1 modulo p.

The raw, pre-division scalar forms therefore avoid `2,4,...,2(C-1)`, which are all the missing forms used by the checker. The q=1 case uses the same construction without a minority group, with C=s and N=p-s.

All groups have size less than p in every required case, and the pool size is less than p. Ordinary averaging on each count slice is valid. For an interior extra set Q of size r in `{0,1,2,3}`, the actual-position coset polynomial has modes of degree at most `4-r-G_w`. Pool averaging and substitution of its count `-L` preserve this degree bound. If that degree exceeds the number of pool blocks, higher pool monomials are simply absent; no division by a zero falling factorial is made.

Complement symmetry retains only Walsh weights j whose total parity equals r. After permutation symmetrization within groups, the necessary count-vector system has columns

    product_i K(n_i,j_i,k_i),

where some binary word w satisfies

    G_w + sum_i (n_i-j_i if w.type_i=1 else j_i) <= 4-r.

The binary type of each unsplit minority pair is zero. Every other type in this formula is the actual type of an original position. Known rows have value one at the empty selection and zero at all nonendpoint selections; the full endpoint is represented by complementation with sign `(-1)^r`.

## 4. Exact affine branching and exceptional characteristics

`sims/good_cross_two_zero_defects_agent1.py` is standalone and uses only the Python standard library. The entry point

    python sims/good_cross_two_zero_defects_agent1.py two_zero

reconstructs the complete proof from scratch. It first handles each of the three ordered placements, the equal-scalar case, and both majority choices for c=2,3,4. For a rational affine parameter node it reduces every missing form exactly. A row is known only if every one of its missing forms is nonzero. An explicitly verified integer annihilator of those known rows forces at least one supported nonconstant missing form to vanish, so the solver branches on each such equation. Every branch raises affine rank. A branch where a required nonzero form vanishes is impossible.

The solver tracks the primes dividing every RREF normalization, branch-equation normalization, nonzero constant missing form, and nonzero dual right side. Outside those primes the integer proof tree specializes verbatim. It replays each case in every required exceptional characteristic at least seven. At p=7 a case c=4 is infeasible and is skipped. The only extra minority size absent from the rational lane is c=5 at p=11; all six such placement/majority cases are run directly modulo 11. The p>=13 bound c<=4 is the inherited no-omitted-pair line lemma, so no p=13,c=5 or6 census is needed.

The optional working-run entry point `two_zero_resume` reads checkpoints generated earlier in this same invocation; it is not the independent proof replay. The `two_zero` entry point ignores all checkpoints and directly rechecks every annihilator and every required field case.

## Replay result

All 21 rational cases have closed, with 215 affine nodes, 180 directly verified integer annihilators, and no open leaf. Their exceptional-prime union is

    {2,3,5,7,11,13,17,19,23,29,31,37,41}.

All 97 required modular cases also closed, including all six p=11,c=5 placement/majority cases. The full replay comprises 118 cases, 1,343 affine nodes and 1,062 directly verified rational/modular annihilators, with no open leaf. The compact record is [the completed replay report](good-cross-two-zero-defects-replay-agent1.json).

Every nonconstant placement is now excluded: a defect at the large type 4 is handled by the separate one-node gate; defects at type 5 and at the large type 8 or 12 are covered by the three ordered placements here. Together with the pure two-zero theorem, this proves that the original good-cross mass-p branch cannot have two zero good masses, for every prime p>=7. The inherited characteristic-five four-support exclusion supplies p=5. No claim is made here about other four-support shapes or the full Davenport problem.
