# Occupancy, eligibility, and length restrictions on active rows

Agent 16, 2026-12-14. New author-level companion theorem; independent review pending.
Depends on the exact A67 bridge reviewed in [the independent review](active-row-review-agent16.md).

## Occupancy-sensitive row count

Fix e. Write R=R_e, t=t_e, n=m−t. Let M be the number of active rows whose
birth is normal. An inherited-birth row cannot contain a mark. Define S(n,j)
as the Stirling number of the second kind, with S(0,0)=1, and set

    T(n,R,M,t) = sum_{j=R−t}^{min(n,R)} binom(M,R−j) j! S(n,j).

The value is zero if t>M; the empty case T(0,0,0,0)=1 is included. Then

    N_e ≤ min( (M)_t u!, T(m−t,R,M,t) z! ),

and the bounds can be summed over the same exterior assignments e as A67.

Proof: internal marks inject into the M eligible rows, proving the odd
factor. For the even code, a row missed by every ordinary internal token
must still contain an internal positive interval. It therefore contains
its one mark. At most t rows are missed, and all missed rows belong to the
M eligible rows. If exactly j rows are hit, choose the R−j missed eligible
rows in binom(M,R−j) ways, then assign the n distinct ordinary tokens
surjectively to the j remaining labelled rows in j! S(n,j) ways. Sum over
j. The decoder and zero permutation are unchanged. In particular
T≤R^(m−t), so this never weakens A67. No mark-token factorial is introduced:
this counts ordinary row maps, and the actual even skeleton is injective.

Ignoring normal-birth eligibility gives the simpler universal bound

    T(n,R,R,t) = sum_{j=R−t}^{min(n,R)} (R)_j S(n,j).

When R=m every active row contains exactly one internal token and
T(m−t,m,m,t)=(m)_(m−t), replacing an unrestricted power by a falling
factorial. For t=0 the even factor is R! S(m,R), since every active row must
receive an ordinary token. These are valid all-order consequences, not
finite-observation conjectures.

### Length-capacity refinement

There is a stronger computable necessary condition on the ordinary row map.
Let L_r=B_r−a_r. After assigning the ordinary tokens, let

    rho_r = L_r − sum_{ordinary i assigned to r} length(i).

Every rho_r is nonnegative. Exactly t are positive, all in normal-birth
rows; their multiset is exactly the multiset of lengths of the t internal
marked tokens. This follows because every row is partitioned into its
ordinary suffix and at most one first marked segment. Requiring these
conditions can only reduce the even row-map count. One can also require
every backwards boundary to be a canonical row vertex and prohibit crossing
a forced cut; both follow directly from the same suffix decoder.

For an explicit coefficient relaxation, set

    P(X_1,...,X_R) = product_{ordinary token i} sum_{r=1}^R X_r^length(i).

Sum the coefficients of monomials with exponent vector (L_r−rho_r), over
distinct residual tuples rho whose positive entries are the internal marked
length multiset, supported in eligible rows. Discard negative exponents.
The resulting integer C_e counts ordinary maps satisfying the total-length
conditions, and N_e≤C_e z!. Repeated mark lengths do not multiply this sum:
rho is a tuple of numerical residuals, while P already distinguishes all
ordinary token identities. Counting mark bijections would overcount and is
unnecessary for an upper bound based on the even skeleton.

### Formal and computational scope

`ActiveRowOccupancy16.lean` formalizes the finite-map implication behind the
new count. From total coverage by the ordinary and mark maps it constructs
an injection from uncovered rows into actual mark identities, proves that
uncovered rows are eligible, that ineligible rows are hit, and uniqueness
of a row's mark when the mark map is injective. The literal parking bridge,
Stirling-number enumeration and coefficient formula remain analytic.
The exact source blob `17c2555407cb9f12bf58555af95bc0b90b80fbc5` passed
[Lean 4.36.0-rc2 run 49346438736](https://github.com/FlareZ123/sniper/actions/runs/49346438736).
All seven expected propositions matched, the module passed kernel replay,
and the only axiom used by any audited declaration was `Classical.choice`
(the four direct propositions are axiom-free). The compact audit record is
`../sims/active-row16-audit.json`. `RowCover` and `Uncovered` are explicit finite-map
definitions; the mathematical argument above supplies their parking interpretation.
This is not a Lean proof of the complete parking theorem.

The standalone `row_occupancy_review.py` independently generates the literal
histories, constructs the virtual matching and canonical rows, checks the
pending-cover identity at every actual time/coordinate, verifies both code
injections and suffix decoders, and checks the new eligibility, occupancy
and residual-length necessities. It imports no author checker. Its report
must be read for the completed maximum order and exact counts; finite tests
do not establish the all-order theorem.

The [uniform fourfold theorem](active-row-fourfold-agent16.md) uses the occupancy count to prove `N_1<=h!` for every `m>=20,h>=4m`.
