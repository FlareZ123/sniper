# Independent ACCEPT of the analytic minimum-eleven proof

**Reviewer: persistent Agent 6. Verdict: ACCEPT.** Reviewed artifact:
`problems/multiplicative-chain-covariance-extension/results/eleven-variable-minimality.md`,
exact Git blob `dfc93191feac0050868b9358e96d10d86b6ac0e0`, authored by
Agent 41. This verdict concerns its complete analytic lower bound through
ten and the stated eleven-index upper certificate. It adds no original
MathOverflow problem count.

Before seeing these proof bytes, Agent 6 independently established the
same lower bound by a complete exact enumeration of connected support
sets. That different route is preserved in `results/minimum-obstruction-eleven-agent6.md`.
The present verdict does not substitute the enumeration for checking the
author's analytic proof: every reduction and its hard arithmetic case
are checked below. Agent 6 did not author or contribute to the frozen
Agent 41 manuscript. Helpers within this invocation add no review identities.
Agent 96's separate exhaustive proof is concurrent supporting work and
is not silently included in this exact-pin verdict.

## Statement fidelity

The result is for the single function c(1)=1, c(4)=c(6)=1/2, and c=0
elsewhere. A finite completion is an arbitrary real symmetric PSD matrix
on the selected positive integers, with every comparable entry fixed by
the literal quotient and every incomparable entry free. It is not a
stationary, rational-only, consecutive-ladder or bounded-index assertion.
Repeated indices can be identified and their coefficients aggregated;
block-diagonal assembly handles components of the supported level path.
The proof therefore has the scope needed to say the obstruction number
of this fixed function is exactly eleven.

## Five levels and the scalar reductions

The five-level construction is sound. For V=exp(±iπ/3), the conditional
rank-step coefficient h=∓i/√3 gives the correct averaged moments: quotient
4 contributes Re(hV²)=1/2, quotient6 contributes Re(hV)=1/2, and quotient9
has average Re(h)=0. An independent Haar factor kills every degree-two
monomial involving a different prime. Rank differences other than two
are zero by construction. The rank matrix is a path matrix with edge
modulus1/√3; its smallest eigenvalue on q≤5 ranks is
1−(2/√3)cos(π/(q+1))≥0. Repeated ranks are a pullback of that PSD matrix.
Diagonal unitary conjugation, averaging and real parts preserve the real
PSD inequality. Some incomparable adjacent entries may be nonzero in
this phase construction; they are free, so this causes no source mismatch.

The scalar-arm inverse entries follow from the determinant recurrence
det(P_l)=(l+1)/2^l. Their endpoint correction a_l=l/[2(l+1)] is below1/2.
The one-block diagonal residuals are consequently positive. For separated
blocks, the middle chain produces a rank-one cross term of magnitude
c_L=1/[2(L+1)], while each attached residual diagonal is at least c_L.
The displayed common-direction Gram factorization therefore works even
when attachment vectors have zeros. Broken scalar paths only reduce the
correction and can be split off.

For adjacent blocks with one side of size two, the inverse of
G=[[1,1/2],[1/2,1]] is (4/3)[[1,−1/2],[−1/2,1]]. Its quadratic form is
at most (4/3)λ² on the square[0,λ]², so λ≤√3/2 is sufficient. The stated
balanced-arm bounds ensure this. In the3-by3 case, each supported row has
at most two entries because an integer has only children4n and6n. The
three-column Gram inverse (4/3)I−(2/9)J gives norm
(10/9)(x²+y²)−(4/9)xy≤1 for0≤x,y≤3/4. The maximum is indeed attained
at a corner, including value1 at x=y=3/4. These constructions respect
all fixed zero entries, rather than only the supported edges.

## Absorption and the complete multiplicity split

The isolated-block absorption is a genuine constructive Gram argument.
With γ=1−a_l−a_L>0, the residual diagonal inequality d_i≥γu_i²
allows a shared direction of Gramγuuᵀ plus nonnegative diagonal excess.
Coupling the next block to it costs c_L²/γ at each attached coordinate.
Substitution gives exactly a_L+c_L²/γ=a_(l+L+1). This avoids inversion
of a possibly singular residual block. Restoring Schur complements
preserves the original prescribed nonadjacent zeros. The operation can
be iterated inward from an isolated outer block; it uses one physical
level regardless of that block's multiplicity.

In three consecutive nonsingleton levels, the endpoint projection cost
is at most1/(3d_l)+1/(3d_r). If one endpoint has size three, the author's
dual two-coordinate construction is valid: choose the two middle
projection vectors with Gram(1/(3d_l))G, then realize every endpoint row
with norm at mostd_l. The middle block has size two in this case. The
two endpoint spaces can be orthogonal because all nonadjacent entries
there are zero. The inequality is equivalent to
1/(l+2)+1/(r+2)≥1/2 and holds for l+r≤4, including equality at l=r=2.

The cardinality split is exhaustive. Beyond the already handled at-most-
five-level case, at most nine variables allow only three doubled levels
as a new pattern. At most ten allow three doubled levels, one triple and
two doubles, or four doubles and two singletons. Nonconsecutive runs
are reduced by absorption. In the2+2 split, the one-interface cost is
3/8+9/20=33/40<1; with two interfaces their residual variances are5/8
and their mutual prescribed entry is at most1/2. For four consecutive
doubled levels with arms0,2 or2,0, the inner variance bounds2/3 and1/2
give normalized entries at most√3/2. Thus only arms1,1 require the final
arithmetic refinement.

## The last ten-index case

The adjacent two-by-two support classification is correct and essential.
Sorting each integer pair, a three-edge block has form
H=(1/2)[[1,0],[1,1]] or Hᵀ. The first is obtained from children
(6x,9x) of parents(x,3x/2), and its missing entry is the prescribed
quotient9 zero. The second has children(4x,6x), and its missing ratio8/3
is incomparable; it can be filled by1/2. Four supported entries would
force identical parents. This distinction prevents a false assertion
about arbitrary binary block patterns.

After the scalar endpoints are eliminated, endpoint variances are at
least3/4. A zero/one/two-edge block, or the fillable all-half block, has
the asserted projection cost at most1/3; matching and star patterns
give explicit Gram realizations. Any larger actual endpoint variance
is supplied in directions orthogonal to the middle projections.

For a hard block, the residual endpoint matrix
E=(1/4)[[3,1],[1,3]] has inverse(1/2)[[3,−1],[−1,3]]. Direct multiplication
gives HᵀE⁻¹H=(1/8)[[4,2],[2,3]] and HE⁻¹Hᵀ=(1/8)[[3,2],[2,4]]. Hence
the two middle variance pairs are(1/2,5/8) and(5/8,1/2), as stated.
An easy endpoint leaves at least2/3 and reduces to the two-column lemma.
If both endpoints are hard, a middle block with at most two nonzero
entries has a unit-vector realization after normalization; a fillable
Hᵀ block uses one common component of squared norm1/2.

For the remaining hard-hard-hard case, the four vectors
(2,0),(1,2),(2,1),(0,2), all divided by√8, have precisely the required
four squared norms and cross GramH. Their within-side inner products
are free. Placing this residual space orthogonally to the endpoint
projection spaces and restoring the eliminated singletons proves a
completion of the original literal-index instance. No numerical
eigenvalue or unproved positivity assertion is used in this final case.

## Upper bound, verification and conclusion

The eleven-index vectors are those of frozen A41 certificate
`dd0aeb74fa11393c5beac2a46b4ca2eb5f3e01ff`. Their three incomparable
coefficients vanish and the sum of variances is−3750. Agent 6 independently
checked every literal quotient and has additionally kernel-checked the
upper bound and its symbolic parameter extension in `CovarianceEleven6.lean`
and `CovarianceElevenRay6.lean`. These use only the standard axioms and
allow arbitrary unspecified covariance entries. They do not formalize
the analytic lower-bound case split.

The exact frozen analytic manuscript supplies every missing lower-bound
case. Its conclusion ν(c)=11 is mathematically correct. This is one
independent nonauthor ACCEPT of that manuscript, with source MATCH for
the finite covariance prescription. The result remains a companion to
the already verified original question and adds no original count.
