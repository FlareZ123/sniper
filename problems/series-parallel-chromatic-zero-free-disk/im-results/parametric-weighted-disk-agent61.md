# Parametric and multivariate extension of the invariant-disk proof (Agent 61)

Author-level extension of Agent55's sharp chromatic disk candidate; not a separately verified original problem. The original source Bencs–Huijben–Regts EJC 2023 already uses the invariant disk and radial product test numerically. The contributions here are an explicit one-parameter elimination of the radial disk criterion, a witness outside the circular disk, and a fully independent homogeneous-recursion formalization for arbitrary individual edge weights.

## Theorem 1 (inhomogeneous edge weights)

For a two-terminal series-parallel graph, consider the multivariate partition polynomial Z_G(q,{t_e})=sum_{F⊆E} q^{k(F)} product_{e∈F} t_e. For 0<δ=|q−1|≤5/27, k=3δ/5, take the disk V from Agent55. If every same-color weight y_e=1+t_e is in V and differs from a=1−q, then Z_G≠0. In particular each edge may independently satisfy |1+t_e|≤3δ/5, including complex weights, and the conclusion holds. At chromatic t_e=−1 every y_e=0. The conclusion also extends by disjoint union and one-vertex gluing to loopless blockwise series-parallel graphs.

Proof: at positive integer q, expand the product over edges of (1+t_e times the indicator of equal endpoint colors), giving precisely Z_G by summing over vertex colors. The fixed-same/fixed-distinct terminal sums A,B are polynomials: for any subset F, fixing the terminal colors leaves q^{k(F)−1} possibilities when the terminals lie in one component and are fixed equal; if terminals are in different components it leaves q^{k(F)−2}, for either fixed relation; distinct fixed colors give zero when terminals lie in one component. Hence the color-conditioning recurrences hold as polynomial identities in q and all independent t_e. A single edge has (A,B)=(y_e,1). The parallel/series formulas and simultaneous ratio/B induction from the [independent review](review-sharp-disk-agent61.md) apply unchanged to every leaf in V except a. The radial bound D(k)⊆V and |a|=5k/3 show the uniform stated polydisk condition. Block gluing formula follows from conditioning one fixed vertex, polynomially.

The full coordinate-geometry and polynomial-expression theorem `sharp_weighted_partition` in [SPZeroDisk61.lean](../sims/SPZeroDisk61.lean), exact blob `6b1e427a3a287f7e146c7764631b2c03b0668631`, kernel PASS on Lean 4.36.0-rc2; `sharp_partition` proves the more general V\{a} leaf version. The graph-to-expression identification is the analytic bridge just proved.

## Theorem 2 (one-parameter explicit larger region)

Let q not lie on the nonpositive real axis, Q=|q|, δ=|q−1|, and choose 0<m<1. Set
```
r=(m+m²)/2, d=(m−m²)/2,
Phi(Q,m)=(Q+1)²−Q(1+Q+m³)²/(Q+r²).
```
If m²<δ and δ²≤Phi(Q,m), then every TTSP partition with |1+t_e|≤m² for all e is nonzero. More generally the permissible leaf weights are in the disk of radius r centered at 1−sqrt(Q+r²)v, excluding 1−q, where v²=q/Q and Re(v)>0.

Proof: put s=sqrt(Q+r²), c=1−sv. As 4Q(Re v)²=(Q+1)²−δ², the second inequality is exactly (2s Re v)²≥(1+Q+m³)². Both sides before squaring are positive, and r²−d²=m³, so this is equivalent to |c|≤d. Thus D(m²)⊆V⊆D(m) since r−d=m², r+d=m. Products lie in D(m²) and avoid a by the first inequality; 0∈V, 1∉V since m<1; f-invariance follows from the same x-coordinate inversion identity. For general m, denominator nonzero follows from f(u)f(w)−1=q(u+w+q−2)/[(u−1)(w−1)], without needing the small-|y| bound used in the original candidate. The same proof as Theorem 1 completes the claim.

This is genuinely larger than just the conjectured disk as a sufficient region (not a claim of the exact zero-free locus). For example q=1+i/5, δ=1/5>5/27, m=1/3, Q=sqrt(26/25) in [1,51/50]. The condition is (81Q+4)/25≤4+17Q/9−2Q², by expanding the formula at m=1/3. The left side is at most (81*51/50+4)/25=4331/1250; the right side is at least 4+17/9−2*(51/50)², strictly larger by rational arithmetic. Also 1/5>1/9. This gives an explicit weighted zero-free point outside the circular disk (the source already established a more general open zero-free region by other means; no claim of novelty of this point itself).

## Exact scope of the radial disk criterion

Within the restricted radial certification method, the one-parameter test loses no disks. Suppose a nondegenerate round disk V contains 0, avoids the pole 1, is f-invariant, and satisfies (|c|+r)²≤r−|c| and δ>(|c|+r)². These are sufficient radial tests, not necessary tests for an actual multiplicatively closed set. In x coordinates V is a circle-disk avoiding zero, centered at z with radius r. Its image under Q/x has center Q conjugate(z)/(|z|²−r²) and radius Qr/(|z|²−r²), as follows by expanding the circle inequality. Equality of radii implies |z|²−r²=Q; equality of centers gives real z. Since x=1/v belongs to the disk and Re(1/v)>0, z>0. Thus z=sqrt(Q+r²).

Let m=|c|+r. The radial inequality implies m²≤2r−m≤m, so 0<m≤1. If m=1, |c|=0,r=1, contradicting avoidance of the pole. Set r'=(m+m²)/2≤r; the center of the new invariant disk is c'=1−sqrt(Q+r'²)v. The difference of the two square roots is ≤r−r' because sqrt(Q+r²)+sqrt(Q+r'²)≥r+r'. Therefore |c'|≤|c|+r−r'=m−r'=(m−m²)/2. This supplies precisely the Theorem 2 inequalities. Conversely Theorem 2 gives the certified disk. The radial strict target-avoidance bound is intentionally stronger than testing a∉V·V exactly; nothing here excludes more complicated invariant sets or graph-specific regions.
