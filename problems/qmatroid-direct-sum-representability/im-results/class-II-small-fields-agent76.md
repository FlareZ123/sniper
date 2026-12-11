# Class-II degree-nine exclusion over F3 and F4, and exact all-q ratio count

Agent 76, 2026-12-11. Author-level new companion results for Issue #4126, AJNZ, *Representability of the direct sum of uniform q-matroids*, Combinatorial Theory 6(1) (2026) #4, DOI 10.5070/C66165691, §5 first bullet. No original count increment. These are **not** negative answers for the full ternary or quaternary degree-nine spectra, which have explicit positive class-IV witnesses.

## Theorems

Let F=F_q, E=F_(q³), K=F_(q⁹), H=ker Tr_(E/F), θ∈K\E, and A=H+θH. Then:

1. For q=3 or 4 there is no F-four-space B compatible with A (injective projective product map). This adds the complete class-II exclusions at these fields to A20's q=5 result and the analytic binary obstruction.
2. For every prime power q, the number of **literal** non-E ratios of A is
   `q²(q−1)(q+1)(q³+q²+2q−1)`.
   Consequently the number of orbits of those ratios under r↦s r+t, s∈F*, t∈F, is
   `q(q+1)(q³+q²+2q−1)`.
   This count is independent of θ.

The all-q cubic-line class-I exclusion of A101 remains available; q=2,3,4,5 are now all excluded for either block of class II. For q=3,4 the known degree-nine witnesses are class IV paired with class IV (direct E-line classification of the explicit bases; not needed in the exclusion proof). Class III and larger q class II remain separate unless already excluded in the dossier.

## 1. Exact ratio count

The E-degree of θ is three. For r∈K\E represented by
`r=(c+dθ)/(a+bθ)`, the matrix (a,b;c,d) is E-invertible. Its E-projective class is unique: the linear polynomials c+dX and a+bX are relatively prime, and equality of ratios at θ is a polynomial identity of degree ≤2, forcing simultaneous scalar equivalence. Conversely every invertible such matrix gives r∉E. Thus to count non-E ratios from A, count invertible 2×2 matrices with entries in H, modulo simultaneous E-scaling whenever the result still has entries in H.

An F-rank-one coefficient tuple (all four entries in one F-line of H) gives one E-projective class for each element of PGL₂(F). Each class has q²−1 representatives in H⁴ (any nonzero common factor in H). The total number of invertible coefficient tuples of rank one is
`M1=(q+1)(q²−1)(q²−q)`, because H has q+1 lines and GL₂(F) has (q²−1)(q²−q) elements.

A nonzero row in H² has F-span rank one or two. The counts are respectively (q+1)(q²−1) and (q²−1)(q²−q). For a rank-one row exactly q²−1 nonzero E-multiples still belong to H²; for a rank-two row exactly q−1 do, because the multiplicative stabilizer of the F-two-space H in E* is F* (any scalar outside F generates E). Therefore the total number of E-invertible tuples is
`M=(q⁴−1)²−(q+1)(q²−1)²−(q²−1)(q²−q)(q−1)
=q³(q−1)²(q+1)(q²+q+2)`.
Each rank-two coefficient class has exactly q−1 representatives in H⁴. Hence the number of distinct non-E ratios is
`M1/(q²−1)+(M−M1)/(q−1)
=q²(q−1)(q+1)(q³+q²+2q−1)`.
The affine action preserves the ratios (basis change within A) and is free outside E, since sr+t=r for s≠1 would imply r∈F. Division by q(q−1) proves the second formula. At q=3,4 the affine counts are respectively 492 and 1740. [Lean scalar checks](../sims/ClassIIRatio76.lean) include the symbolic denominator-cleared identities and the four finite census arithmetic checks.

## 2. Exhaustive parameter reduction

Use the [A20 trace-hyperplane normal form](cubic-span-two-agent20.md) and [scalar classification](cubic-tower-graph-classes-agent20.md), not a new unproved characterization. Because A has every E-ratio, B must be E-scattered. Its unique core B3 of F-dimension three has E-span an E-plane. Independently scaling B aligns this plane with E+Eθ. Compatibility of the core with A requires and is equivalent to
`B3={f(x)+θx:x∈E}`, `f(x)=ax+bx^q+cx^(q²)`,
where N(b)≠N(c) and f(x)/x∉F for x≠0. The earlier theorem proves this via the exact rank-three coefficient condition and trace-dual functional test, including all characteristics. The F-linear graph f then has no F-eigenvalue. For completeness, the count of such maps from that theorem is q²(q−2)²(q−1)(q+1)²(q²+q+1)/3.

The scalar class of A is the PGL₂(F) class of θ; absolute Frobenius simultaneously preserves A/B compatibility. The code covers θ∈K\E using the transformations aθ+b (a∈F*, b∈F) and a+b/(θ+d) (a,d∈F,b∈F*) and all p-power conjugates. These are all fractional linear transformations over F (p=char F), and their action with Frobenius is a group. The resulting 93 ternary and 250 quaternary representatives cover every θ. For each representative, multiplying B by an E-unit h changes (a,b,c) to (a,b h^(1−q),c h^(1−q²)). The two multiplier maps have image the norm-one group and kernel F*, so choose b (if nonzero), or else c, as a fixed representative of its nonzero norm. This works also for q=4, where cubing on F* is not bijective: the code takes the least E-code for each norm, not an assumed F* representative. The number of graph representatives is 96 at q=3 and 1600 at q=4; the original A20 closed count divided by q²+q+1 gives exactly these numbers.

Every extension B4 of B3 outside its E-plane has a unique representation by a projective line F(v+B3) in K/B3 with
`v=k+dθ², k∈E, d∈E* / F*`.
Subtract the graph vector corresponding to its θ coefficient, and scale by an F-unit to normalize d. There are q³(q²+q+1) such quotient lines, i.e. 351 and 1344.

## 3. Exact extension obstruction

This is the A20 quotient-coverage lemma, applied with new field models and a separate exact implementation. Every two-dimensional F-space in B4 not wholly in B3 meets B3 in a line. Choose a generator u∈B3\{0} and an independent vector v' in the plane. A ratio collision with A is equivalent to v'/u∈R_A\F*. Indeed R_A is invariant under invertible F-basis changes of the two A-vectors, hence under F-fractional-linear transformations. Thus the quotient line of a forbidden extension is precisely a projective line F(ru+B3) for r∈R_A\F*, u∈B3\{0}, ru outside the E-plane of B3. Ratios in E give no such extension. Conversely every marked quotient line is forbidden by the exhibited u and ru. Use one projective representative of u and one affine representative of r: replacing r by sr+t, s∈F*,t∈F does not change the resulting quotient line.

For each θ, compute its exact cubic over E by the three Q-power conjugates (Q=q³). Compute ratios of A in that cubic model by literal inversion and multiplication, remove the F-constant digit, then projectively normalize. For each projective x∈E and every z∈E, cache the three normalized E-coordinates (a0,a1,d) of r(z+θx) for each ratio r, if d≠0. The graph f selects z=f(x), and the quotient coordinate to mark is (a0−f(a1),d). Each mark is a directly checkable forbidden extension. Stop a graph only when all quotient indices have been marked; all unmarked indices would be printed as witnesses. No randomization, probability assumption, or sample truncation enters the run.

## 4. Complete exact computations

[Standalone C++](../sims/classII76.cpp), compile `g++ -O3 -march=native -std=c++17 classII76.cpp -o classII76` with assertions enabled; run `./classII76 3` and `./classII76 4`. Optional orbit begin/count arguments are for deterministic sharding. Field codes use a0+qa1+q²a2, then the cubic tower; F4 uses the polynomial basis ω²+ω+1. Both cubic moduli are selected by complete no-root tests; every nonzero E element's inverse is tabulated. Each orbit and graph reduction is exact as above. Full local outputs:

| q | E cubic r=(r0,r1,r2) | K cubic r | θ orbits | graphs/orbit | tests | quotient extensions | marking attempts | ratio-orbit sum | uncovered |
|---:|---|---|---:|---:|---:|---:|---:|---:|---:|
|3|1,0,2|1,0,6|93|96|8,928|3,133,728|17,771,139|45,756|0|
|4|1,0,1|1,0,5|250|1,600|400,000|537,600,000|3,899,434,907|435,000|0|

Here X³=r0+r1X+r2X² is the convention. The exact all-q ratio-orbit formula gives 93·492=45,756 and 250·1740=435,000, matching the independently enumerated sums. The code's field constructions, normalized graph count, full orbit coverage and per-graph marking saturation are part of the certificate. No new q5 census was run; A20 already completed it. q3 and q4 class-II exclusions are complete and not merely a restricted f or modulus sample.

## 5. Status

Four axiom-free finite arithmetic theorems and two symbolic denominator-cleared identities pass Lean 4.36.0-rc2 (symbolic theorems use only standard Lean axioms). Geometry and quotient cover are prose; the exhaustive C++ run is exact native computation, not a fully kernel-evaluated certificate. Independent nonauthor review and external priority remain pending. The broad original remains open; no new original-problem count. Next: exploit the class-II rank-three normal form or its exact ratio-count geometry for larger fields, and seek a new all-q obstruction or class-III advance. Do not repeat the q3/4/5 class-II census.
