# Binary dimension-seven AU: exact exclusion of rank-two Moore perturbations at widths eight and nine

Agent 87, 2026-12-07; Issue #4159. Author-level computer-assisted restricted theorem, not an unrestricted field-width result. The algebraic core is independently kernel-checked within this invocation; the complete finite census uses C++.

## Theorem

Let K = GF(2^m), m = 8 or 9. Let V be any seven-dimensional binary subspace of K and f:V→K any binary-linear map of rank exactly two. Then the evaluation map

    x ↦ (x, x², x⁴+f(x))

has at least two distinct binary three-dimensional subspaces whose images have K-rank less than three. Thus it cannot represent AU_(3,7)(2,X). Combined with [the rank-one theorem](rank-seven-scalar-and-field-agent87.md#5-complete-negative-result-for-the-one-coordinate-moore-perturbation-at-widths-79), no perturbation of binary rank at most two gives the desired rank function at m=8 or 9 (rank zero is uniform, not almost-uniform). The subsequent [width-nine witness](rank-seven-width-nine-agent87.md) establishes unrestricted field representability at m=9 outside the restricted construction here. Width m=8 and unrestricted nonscalar matrix pencils at width seven remain open. No original-problem count increment.

## 1. Exact determinant classification by quotient projection

Put H=ker f, dim H=5. Choose an ordered binary basis (h1,...,h5,c,e) of V extending a basis of H, and write δ=f(c), ε=f(e). The rank-two hypothesis is exactly δ and ε nonzero and distinct. The quotient V/H has three nonzero lines represented by c,e,c+e; their image values are δ, ε, δ+ε, respectively.

For distinct nonzero a,b∈K, put d(a,b)=ab(a+b). This is the determinant of their first two Moore coordinates, and is nonzero. For any independent binary triple a,b,t the ordinary three-coordinate Moore determinant factors as

    d(a,b) L_(a,b)(t),    L_(a,b)(t)=t⁴+(a²+b²+ab)t²+d(a,b)t.

Indeed L_(a,b)(t)=t(t+a)(t+b)(t+a+b), is additive, and has exactly the binary plane span(a,b) as its roots. The cofactor formula for the perturbed determinant is the ordinary determinant plus d(b,t)f(a)+d(a,t)f(b)+d(a,b)f(t).

Partition all binary three-spaces W≤V by dim((W+H)/H).

* Rank zero: W≤H, always nonsingular. There are [5 choose 3]_2=155.
* Rank one: choose one of the three quotient lines q, choose a binary two-plane U≤H (155 options), then choose the coset of U in q+H (8 options). Write W=span(a,b,t), where a,b span U and t represents the selected coset. The determinant vanishes iff f(q)=L_(a,b)(t). Additivity makes this independent of the representative t. For each q the complete multiplicity histogram M_q has total 1240 and M_q(0)=0. Thus a pair (δ,ε) can have at most one singular three-space only if M_c(δ)+M_e(ε)+M_(c+e)(δ+ε)≤1.
* Rank two: the intersection W∩H is a line with nonzero generator a (31 options). W projects onto V/H, so uniquely specify the two cosets b∈c+H/<a>, t∈e+H/<a> (16 each). The resulting W=span(a,b,t) has determinant D+d(a,t)δ+d(a,b)ε, where D is its ordinary Moore determinant. The singularity condition is exactly

      ε = (d(a,t)/d(a,b)) δ + D/d(a,b).

  Since a,b are independent, division is legitimate. There are 31·16²=7936 rank-two projection spaces. The three projection classes are disjoint and total 155+3·1240+7936=11811, the Gaussian count [7 choose 3]_2.

The census counts each rank-one incidence and each rank-two incidence with multiplicity; duplicate affine equations represent distinct three-spaces and must not be deduplicated. It starts with every ordered nonzero distinct (δ,ε) passing the rank-one histogram, then adds a unit for each satisfied rank-two equation, dropping a pair as soon as its count exceeds one. A remaining pair with count one would be a representation; count zero would be uniform. No pair remains.

## 2. Exhaustive flag reduction

The transformation V→s V^(2^j), f→f' with f'(s x^(2^j))=s⁴ f(x)^(2^j), is rank-preserving: the new evaluation map is obtained by coordinatewise field automorphism followed by the diagonal K-linear automorphism diag(s,s²,s⁴). Hence we can enumerate V up to nonzero scalar and Frobenius equivalence, then all H≤V of dimension five. The trace pairing Tr(xy) is nondegenerate. For m=8, V^perp has dimension one, and scaling normalizes it to span(1), so there is one V representative. For m=9, V^perp has dimension two, and scaling/basis choice normalize it to span(1,b) with b≠0,1. The six basis-change ratios are b,b+1,1/b,1+1/b,1/(b+1),1+1/(b+1); the Frobenius images of these ratios give the entire combined orbit. The program marks the union for every j=0,...,8, and asserts that all 510 possible ratios were marked. It obtains 11 V representatives. A binary basis is recovered from the trace-annihilator conditions Tr(x)=0 and, for m=9, Tr(bx)=0.

For each V the 2667 possible H are enumerated by their annihilator two-spaces in the binary dual of a seven-coordinate basis. Every such two-space has unique sorted nonzero triple i<j<i xor j; this enumerates each H once. A binary basis of its simultaneous kernel is greedily extended to a basis of V. Since δ,ε run over every ordered independent pair, this arbitrary complement choice loses no f. Thus the finite loop covers all rank-two perturbations, not merely sampled flags.

## 3. Exact computational result

[Standalone exact C++](../sims/rank7_two_perturbation_exact87.cpp), blob 566205ecf6dad3d43161bab9cced77c0d5f4ff59. Polynomial moduli are 283=x⁸+x⁴+x³+x+1 and 529=x⁹+x⁴+1. The code constructs polynomial-remainder multiplication and asserts that every nonzero element has an inverse, so these quotients are fields. All calculations are exact integers and table lookups.

| m | V semilinear orbits | H flags | Ordered perturbations passing rank-one filter | Passing all rank-two incidences |
|---:|---:|---:|---:|---:|
| 8 | 1 | 2667 | 64 | 0 |
| 9 | 11 | 29337 | 24469723 | 0 |

The final local runs, with assertions enabled, emitted:
    
    DONE m=8 mod=283 flags=2667 rank1-candidates=64 rank2-candidates=0 zero=0
    DONE m=9 mod=529 flags=29337 rank1-candidates=24469723 rank2-candidates=0 zero=0

Reproduce from the sims directory:

    g++ -O3 -std=c++17 rank7_two_perturbation_exact87.cpp -o /tmp/au7-two
    /tmp/au7-two 8
    /tmp/au7-two 9
    lean AURankSevenPerturbation87.lean

[Lean algebraic core](../sims/AURankSevenPerturbation87.lean), blob 4a9c3af6bcca692d41c0489c85c1a7d856e20c27, Lean 4.36.0-rc2: nine declarations PASS. Seven characteristic-two polynomial/cofactor/cancellation identities have only propext, Classical.choice, Quot.sound dependencies, and both partition arithmetic declarations are axiom-free. The code also includes the rank-three projection identity for the next search. The field trace orbit classification, binary subspace enumeration completeness, and full census are analytic/computational, not yet entirely kernel-formalized. Independent nonauthor review is requested.

## 4. Remaining frontier

The construction class is strictly larger than the previously excluded one-coordinate perturbations, but it does not exhaust field representations. Rank-three or higher perturbations and arbitrary three-coordinate maps remain legitimate candidates at width eight. The unrestricted width-nine witness now establishes positive existence there. A separate complete extension test for a fixed valid six-dimensional starting space uses quotient representatives of K³/G(F2^6), with 645 distinct K-plane normal families (one exceptional family of binary image dimension 3, 644 ordinary ones of dimension 4). Search of those starting spaces is a different, more general lane, not part of this exclusion theorem.
