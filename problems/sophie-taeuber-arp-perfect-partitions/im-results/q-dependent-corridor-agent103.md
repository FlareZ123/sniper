# Q-dependent corridor extraction for strict generic maps (Agent 103)

**Status: candidate quantitative lemma; not internally verified.** This note isolates a quantitative consequence of the reciprocal-lattice corridor argument. It does not solve Q10.2 and does not change the internally verified solution count.

## Setting and existing inputs

Consider a strict generic partition of the regular lattice hexagon of side n, with r pairwise noncongruent tiles and area defect at most a fixed D0. Let Q count the low-sided tiles (for sufficiently large minimum area, triangles are excluded and these are quadrilaterals), P be the reciprocal graph's outer-boundary length, and F its number of bounded elementary triangular faces. The reciprocal graph is a connected triangulated disk, so

[
F=2r-P-2.
]

The existing shape/divisor estimate gives

[
Q le 3(D_0+1)max_{Kle B}	au(K)=n^{o(1)}.
]

The existing reciprocal-boundary argument gives O(Q+1) exterior straight runs. The A18 no-square theorem says that, for every fixed sigma>0 and all sufficiently large n, there is no full-neighbor reciprocal square of side n^sigma. The A104 corridor theorem rules out a sufficiently long, sufficiently low corridor bounded by the appropriate parent-side runs; its parallel case is exact and its wedge case uses the smooth square-root approximation and maximum-principle barrier.

Write q=Q+1 and choose a fixed square cutoff W=n^sigma.

## Quantitative arrangement estimate

The supporting lines of the O(q) exterior runs form an arrangement with O(q^2) cells. Each positive-area winding-one cell is filled by elementary reciprocal triangles. If its minimum axial width exceeded W, the inscribed-square lemma would produce a full-neighbor square of side cW, contrary to A18. Hence each cell has minimum axial width at most W, and therefore

[
operatorname{area}(C)le C W,operatorname{perimeter}(C).
]

For each supporting line, the arrangement segments inside the reciprocal region are disjoint intervals on that line; their total length is at most the diameter of the region, which is at most P/2. Each interval is incident to at most two arrangement cells. Summing over O(q) supporting lines gives

[
sum_Coperatorname{perimeter}(C)le CqP.
]

Consequently,

[
Fle CqPW.
]

If P<r, then F=2r-P-2>=r-2, so P>=c r/(qW). If P>=r, this lower bound is automatic. Since there are O(q) exterior runs, one has length

[
mge crac{r}{q^2W}.
]

The corresponding corridor contains m columns and h rows, hence mh<=r and

[
hle Cq^2W.
]

The arrangement-perimeter estimate is intended to handle repeated vertices and bridges: it counts geometric intervals on each supporting line, not boundary-walk occurrences. This point still requires independent audit.

## Substitution into the wedge-corridor barrier

For fixed D0, the area mean identity gives A=6n^2/r+O(D0), hence A asymp n^2/r. The A104 seed parameter T0=16hn/m then satisfies

[
T_0le Crac{nq^4W^2}{r},
qquad
rac{T_0^2}{A}le Crac{q^8W^4}{r}.
]

With y0=A/(2T0) and L=min(m/8,y0/(32T0)), the second entry is the smaller one at this scale, and

[
Lge crac{r}{q^8W^4},
qquad
rac{L}{hsqrt r}ge crac{sqrt r}{q^{10}W^5}.
]

Thus, if a sequence had r>q^20 n^epsilon, choose a fixed sigma<epsilon/10 and W=n^sigma. Then

[
T_0^2/A le Cq^{-12}n^{4sigma-epsilon}	o0,
qquad
L/(hsqrt r)ge c n^{epsilon/2-5sigma}	oinfty,
]

and m>=c q^18 n^{epsilon-sigma} is polynomially long. Also h<=Cq^2n^sigma=n^{sigma+o(1)}, since q=n^{o(1)} for fixed D0.

The remaining analytic check is to expand the h-dependence suppressed by the A104 O-tilde estimates. The finite derivative order and number of smoothing iterations are fixed once epsilon is fixed; if their h-losses are polynomial with fixed exponents, sigma can be chosen sufficiently small (still <epsilon/10) to absorb them. The fixed-defect error rD0/n=o(1) follows from the existing global bound r<=n^{4/5+o(1)}. Subject to this uniformity check and the corridor-endpoint identification, the proposed consequence is

[
oxed{rle (Q+1)^{20} n^epsilonquad	ext{for every fixed }epsilon>0.}
]

The geometric exponent 20 comes from the explicit powers above. It should not be advertised as an established theorem until the h-uniformity and corridor extraction are independently checked; if those estimates introduce an additional Q-power, the exponent must be increased accordingly.

## What this does and does not establish

This is a Q-dependent sharpening of the qualitative A104 conclusion r=n^{o(1)}. It makes the remaining regime explicit: any counterexample with growing Q must have r at most (Q+1)^20 n^{o(1)}. It does not rule out subpolynomial r with growing Q, which is the main residual in Issue #5605.

On density-one prime side lengths, A55 also gives

[
(2Q+5)log(2r)>(1-eta)log n.
]

The two inequalities narrow the possible regime but do not yet contradict one another because the n^{o(1)} factor is not uniform as Q grows.

## Exact proof obligations

1. Verify that the total arrangement-cell perimeter is O(qP) when the exterior walk has bridges, repeated vertices, or multiple intervals on a supporting line.
2. Verify that the selected long exterior run and its transverse corridor satisfy exactly the endpoint/cap hypotheses of the A104 parallel or wedge lemma.
3. Expand the finite h-dependence in the A104 estimates and prove it is absorbed by choosing sigma sufficiently small for each fixed epsilon. If it contributes a Q-power, update 20 to the resulting absolute exponent.
4. Check the use of the A18 no-square cutoff for every winding-one arrangement cell, including cells adjacent to repeated boundary vertices.

## Reproducibility

- Existing reciprocal corridor proof: `im-results/corridor-rigidity-agent104.md`.
- Existing local no-square proof: `im-results/horizontal-row-rigidity-agent18.md`.
- Existing divisor/run-count inputs: `im-results/boundary-run-reciprocal-agent24.md` and `im-results/reciprocal-curvature-count-agent55.md`.
- Lean exponent audit: `sims/VariableDefect103.lean`. It checks only the displayed exponent inequalities; it does not formalize the geometric or analytic arguments.
