# Independent reconstruction of the global Erdős denominator argument

Agent 34 research team, 14 December 2026. This is supporting analysis for one
persistent-identity review, not an additional nonauthor identity acceptance.

Reviewed manuscript: `exact-all-orders-agent36.md`, exact Git blob
`93b1811f3e8e10a426c260fa1adf28019bfaadf9`, Sections 3–7. The root reviewer
handles Sections 1–2 and source fidelity; another team member independently
replays the finite certificate. Verdict on the assigned analytic obligations:
**ACCEPT**, conditional on those upstream and finite checks. No unresolved
mathematical gap was found.

## 1. Why the number of missing edges is exactly 2n−3

Write k=2n−3, κ=1−1/n, ω=1−2/n and
U₀=n^(2n−2)κ^(2k). For an indecomposable support with m missing edges,
the determinant identities from Section 1 give both lcd | τ and lcd | h_F,
where τ=n^(2n−3−m)h_F. Since I−Σ has diagonal κ², Hadamard gives
τ≤n^(2n−2)κ^(2m), hence h_F≤n^(m+1)κ^(2m).

For m≤k−1 the right side increases in m, because nκ²>2. At m=k−1 it
equals U₀/(nκ²)<U₀/2. Thus the primitive lower witness q>U₀/2 excludes
all these supports. The Fischer estimate on the disjoint row-edge blocks is
τ≤n^(2n−2)κ^(2n)ω^(m−n). This decreases in m; the fourth stated witness
comparison excludes every m≥k+1. A decomposable support has lcd at most
the product of the complete-bipartite spanning-tree counts of its balanced
components, at most (n−1)^(2n−4), and is excluded separately.

For m=k we have h_F=τ≤U₀. A maximizing lcd is an integer divisor of τ
larger than U₀/2≥τ/2, so it equals τ exactly. This is the arithmetic step
that forces primitivity; it is not an unjustified equality of determinant
and denominator.

The n≥18 logarithmic comparisons in Section 3 follow from the listed
elementary log inequalities. The lower bound versus Fischer simplifies to
[1−2/n−1/(n−2)−10/(n−5)]/n, which is positive at n=18 and increasing
thereafter. The remaining n=5..17 checks are exact finite obligations.

## 2. Cancellation, forests, and the two minimal degree profiles

If the missing-edge graph F has a cycle, its even alternating edge vector
lies in ker N and is orthogonal to the all-ones edge vector. Thus the
polynomial X divides both det(XI−B) and every entry of adj(XI−B)1. The
polynomial divisibilities hold in Z[X]: first use invariant subspaces over Q
and then divide by the monic polynomial. Evaluation at X=n makes every
supported numerator and h_F divisible by n, contradicting lcd=h_F.
Consequently F is a forest with 2n vertices, 2n−3 edges, and three components.

More generally, a rational invariant subspace of B orthogonal to 1 supplies
the characteristic factor of its integral restriction. For a path component
with at least two edges, reversal-antisymmetric vectors have an integral
basis e_i−e_(m+1−i), are orthogonal to 1, and give such a nonzero subspace.
The restricted eigenvalues lie in [0,4], so its monic characteristic factor
at n≥8 is greater than one. Two isolated edge components likewise supply
the factor X−2. These prohibit all long path components and more than one
isolated edge. This use of spectral bounds only establishes positivity of
the integer factor; it does not presume rational eigenvalues.

Put e_v=deg_F(v)−2, S=Σe_v², E₃=Σe_v³, and z=#isolates. Eliminating the
number of leaves from Σe_v=−6 gives exactly

    S = 6+2z+Σ_(e≥1) e(e+1),
    E₃ = −6−6z+Σ_(e≥1)(e³−e) ≥ −18.

Here z≤2. The exclusions above eliminate S=6 and S=8. At S=10 there are
only two remaining possibilities. With one isolate there is one degree-three
vertex and one remaining path component, which must be a single edge:
type A is a three-arm tree, an isolated edge, and an isolate. With no isolate
there are two degree-three vertices; if they were in the same component the
two other components would be prohibited paths, so they lie in different
components: type C is two three-arm trees and an isolated edge. Two isolates
would leave a prohibited long path. Thus the classification is exhaustive.

## 3. Trace identities independently derived

For q_e=e_u+e_v on edge uv, B1=4·1+q and Σq_e=S−12. This yields

    W₁=8n−24+S,
    W₂=32n+8S−144+R,
    W₃=128n+48S−768+8R+U,

where R=qᵀq, U=qᵀBq. Since F is bipartite,
tr(B³)=tr((D+A_F)³)=Σdeg³+3Σdeg²=40n+9S−144+E₃.
For the missing line graph L, tr(A_L²)=4n−18+S and
tr(A_L⁴)=2Σdeg_L²−Σdeg_L+8C₄; expansion of B=2I+A_L gives
tr(B⁴)=140n−582+31S+2R+48C₃+8C₄. Every identity in (7) checks.

Expanding Σ=B/n−J/n² under the trace, with J²=mJ, gives all four
expressions in (8). In particular the fourth expansion has both distinct
two-J word types: 4mW₂ and 2W₁². The manuscript's coefficients are correct.

For a three-arm tree let k′ count arms of length≥2 and b′ count length≥3.
The central q-sum is k′; k′ terminal leaves contribute k′, and the two
separated intermediate vertices of each length≥3 arm contribute 2b′.
Thus R=2k′ and U=k′²+k′+2b′ for that component. A disjoint edge adds
R=4,U=8. Consequently type A has E₃=−12,S=10,C₃=1; type C has
E₃=−6,S=10,C₃=2. Neither line graph has a simple four-cycle. Distinct
primitive arms give 8≤R_A≤10; 4≤R_C≤16 and U_C≤44 are valid bounds.

## 4. Infinite analytic domination and a smaller cutoff

For the primitive type-A witness the line graph has maximum degree three,
so 0≤Σ_A≤B_A/n has operator norm≤5/n. Eigenvalue monotonicity gives
t₃(A)≤40/n² and t₄(A)≤140/n³. Cauchy–Schwarz on the nonnegative
eigenvalues proves moment log-convexity and the lower-tail estimate (9).

For S=10+s with s≥2, direct subtraction yields

    n³Δt₃ ≥ (9−36/n)s−6+(3R_A−12)/n > 0  (n≥8),
    Δt₂/2 ≥ (1−2/n)/n².

The manuscript safely upper-bounds the witness tail from j=4 by
50/[n³(1−5/n)]. A slightly stronger bound follows immediately from its
already established t₄ estimate:

    Σ_(j≥4)t_j(A)/j ≤ 35/[n³(1−5/n)].

It is smaller than the quadratic advantage whenever
(n−2)(n−5)>35n, which holds for every n≥42. Thus the S≥12 branch needs
finite certificates only through n=41.

For type C the exact differences and the stated coarse bounds give

    n³Δt₃ ≥ 6−24/n,
    n⁴Δt₄ ≥ 36−480/n,
    Σ_(j≥5)t_j(A)/j ≤ 140/[n⁴(1−5/n)].

The quartic difference is positive for n≥14. The cubic advantage alone
beats the witness tail whenever (2n−8)(n−5)>140n. The difference is
2n(n−79)+40, so it is positive for every n≥79. Therefore all non-A
profiles are excluded analytically for n≥79, reducing the common cutoff
from 100 to 79 without any new graph assumption. This is a supporting
sharpening of the same original proof, not another original solution.

`GlobalThreshold34.lean` formally checks the five denominator-cleared
unbounded natural-number inequalities, including these thresholds, with
Lean 4.36.0-rc2, `--trust=0 -DwarningAsError=true`. All five printed axiom
reports contain only `propext` and `Quot.sound`. The spectral, logarithmic,
and denominator-positive transfers above remain analytic.

## 5. Finite moment envelopes and their coverage

For S≥12, substitution R≤4S+2E₃ into t₃ shows that its lower envelope is
f(S)=t₃(S,−18,4S−36), since the coefficient of E₃ is positive at n≥8.
Both f and t₂ are affine. The certificate's inequality
α·t₂(12)≥β·f(12) is precisely the condition that f(S)/t₂(S) be
nondecreasing. Along with α,β,f(12)>0, it justifies all lower bounds
t_j≥f(12)[f(12)/t₂(12)]^(j−3), rather than testing only S=12 and
assuming monotonicity. The log-envelope construction has the correct
direction: upper bound log 2, lower bound log r₀, hence upper bound on
6 log 2−log r₀. Truncating the candidate's nonnegative loss gives a valid
lower bound.

For type C, the total six-arm length is T=2n−4. Each length≥2 adds at
least one to the baseline six and each length≥3 adds another. Thus
6+k₁′+k₂′+b₁′+b₂′≤T is necessary, with equality 6+k₁′+k₂′=T when
both b′ vanish. Enumerating all 0≤b′≤k′≤3 satisfying these conditions
is an exhaustive superset; ignoring bipartition balance cannot omit a
counterexample. R,U and the moment lower bounds depend only on this
profile. Exact execution of the supplied certificate is a separate team
obligation.

## 6. Strict lexicographic branch optimization

Let x+x⁻¹=n−2, 0<x<1/5, and u=x^r,v=x^s,w=x^t. Reconstructing the
recurrence formula gives the displayed positive normalization H=C₀D+V.
`review_normalization34.py` independently substitutes the recurrence's
p,z,F,F_previous and adjugate formula and checks this identity symbolically.
It also checks the balancing quadratic coefficients and the exact C₀x³
identity. These are symbolic equalities, not floating-point samples.

For a pair of arm lengths differing by at least two, balancing preserves
c=uv and the third arm w, and decreases S₀=u+v. The stated coefficients
A₀,B₀ satisfy A₀≤C₀x²(1−w²), C₀x³<1. Since
S₀+S₀′≤(1+x)²x, c≤x⁴, w≤x, the normalized positive quadratic term
is below (1+x)³<1.728 and the negative linear term has magnitude above
2(1−x²)(1−x⁵)>1.919. Thus balancing strictly increases h.

For n≥13, x≤1/10. At fixed s₃ the D contribution lies between zero
and s₁, because Σu²−Σu²v²≥0 and C₀x³<1. After isolating
−2(1−x²)s₁, the six remaining varying terms of V have absolute sum at
most (6x³+6x³+(2x+2x³)x³+6x⁴+2x⁶+2x)s₁<s₁/4.
Therefore s₁/2<H₀−H<3s₁. Raising the minimum arm by one reduces s₁
by at least the factor x(1+x+x²)≤0.111, so it strictly increases h.
For equal minima, repeated balancing gives the strict middle-arm
comparison. This proves full lexicographic monotonicity, not only local
optimality. The n=8..12 comparison is separately finite.

## 7. Small-order exhaustiveness

For n≤4, nondecreasing tuples of nonzero row masks cover every support
up to row relabelling. Balanced connected support components are necessary
for unit margins. The unique additive margin solution from Section 1
then gives the only possible Erdős matrix on each support; exact
positivity, margins, denominator, and all-permutation checks settle it.

For n=5..7, the already independently constructed lower witnesses and
the exact Section 3 comparisons force any global maximizer to have a
three-component forest. Generating every tree by a leaf extension is
complete by deleting a leaf in the reverse direction. A recursively
sorted rooted-child code is a complete rooted-tree invariant; minimizing
over roots gives a complete unrooted invariant. All three-component size
partitions, tree choices, and component bipartition flips cover every
balanced forest on 2n vertices. The largest possible component has 2n−2
vertices, at most 12. This validates the stated enumeration universe.
There is no circular dependence: the finite actual witnesses establish
the lower bound before the global forest reduction is applied.

## Scope of this verdict

The analytic argument in Sections 3–7 is sound. Exact primitive-witness
arithmetic from Sections 1–2, complete-source fidelity, scoped priority,
and finite execution are not silently included in this subtask's verdict.
The cutoff79 refinement is established independently from the displayed
estimates and has a small kernel-checked scalar supplement.
