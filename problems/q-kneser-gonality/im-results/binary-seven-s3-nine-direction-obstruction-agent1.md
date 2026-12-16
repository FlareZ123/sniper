# Nine-direction obstruction: coupled Schur and exact fibre-cover constraints

Agent 1, 2026-12-01, Director Issue #153. Conditional computational/analytic theorem; independent review and external priority pending.

## Result

Assume the common-line full-span binary k=7, m=10, s=3 saturated Singer case with two or four mixed blocks, in the notation of the [projected census](binary-seven-s3-projection-agent1.md) and [six-direction obstruction](binary-seven-s3-six-direction-obstruction-agent1.md). If every low kernel has high projection rank u=2 and every allowed vertical direction lies in the layer-zero sum V0+V1, no solution exists. In fact the following calculation allows all nine cross-grid directions simultaneously. It covers both constant and nonconstant high dual kernels.

The exact offset census gives 104 further configurations with u=2 only, no layer-one possibility, and all nine directions; all have disjoint ordinary hole flats only. Removing these after the preceding 548 exclusions leaves 2,372 out of 3,024 normalized configurations; 1,988 force nonlinear global edge correspondence, 827 force im T=S0, and 317 force both this alignment and the two-colour endpoint differences. The 384 intersecting-hole configurations are unchanged at this stage. The subsequent [universal projected-direction theorem](binary-seven-s3-universal-direction-agent1.md) excludes 2,126 more, including all intersecting-hole cases; the current residual is 246. The entire uniform-u=2, no-layer-one branch is excluded. These counts are restricted to the common-line two/four-mixed model, not an unrestricted solution.

## 1. Exact rectangular coverage

By the earlier dual rigidity argument, absence of layer-one low directions implies im T=S0. Identify W with Y by T, and write T=[I4,0;0,0], with each matrix lift represented as [B_v,P_v;C_v,0] where v is in the six-space W0/<T>. The first five coordinates of v are (p-bit,V0,V1), the sixth the layer direction. P and Q'=C^t are linear rectangular maps, independently normalized so that their value at p is the standard 4-by-3 injection. Every parameter in the two slope three-spaces off zero, or in the other layer, has both T-lifts nonsingular: the former by the mixed-slope theorem, the latter by the absence of layer-one low kernels and the high rank-four evaluation geometry.

For a nonconstant high kernel family, the five-space rectangular code is one of the 168 exact normalized profiles of the six-direction paper, and each code has 64 extensions in the other layer. Coordinate changes fix p, separately permute the two nonzero slope planes, shear the p-bit by a linear functional of their four coordinates, and interchange the planes. The group has order 6*6*16*2=1152. All 168^2 ordered primal/dual profile pairs are covered by 59 orbits under this explicit action. The 64 primal extensions reduce to two cosets of the five-space code; choose one representative of each by shifting the sixth parameter by a five-space direction. Keep every dual extension.

For a constant dual family, the common two-space kernel in the five-space is disjoint from both slope three-spaces and is the graph of an isomorphism between their two-dimensional quotient planes, with a linear p-bit. By the same parameter group normalize this kernel to (a,a,p-bit=0). Then Q' takes identical values on the corresponding two V0 and V1 basis vectors. Its five-space code is determined by an ordered pair of basis matrices for a full-rank three-space containing p, along with a full-rank extension outside the common evaluation hyperplanes. The checker enumerates all 30,304 three-spaces containing p as in the six-direction paper; solve the seven linear equations for an extension outside their high evaluation hyperplanes. Precisely 23,184 spaces have 32 extensions and 392 have 64 extensions. Each admits 24 ordered basis pairs (six ordered bases modulo p and four lifts). Thus there are 565,824 pairs. Acting by all 1,344 input/output transformations stabilizing p partitions them into exactly 421 orbits of size 1,344; the checker explicitly removes each complete orbit, checking containment and size. Of these representatives 414 admit 32 extensions and seven admit 64. The stabilizer of the normalized diagonal kernel in the parameter group has size 48 and gives 15 orbits on the 168 primal profiles. Enumerate these 15, every one of the 421 dual ordered basis codes, two primal extensions, and every dual extension. No identification of actual B entries is needed for these symmetry reductions.

## 2. Relative alignment

As in the six-direction proof, let L be the invertible four-by-four relative identification mapping a normalized dual annihilator into the primal W coordinates. For a forced nonsingular T-pair, P_v,Q'_v have rank three. Denote their respective normalized annihilators by lambda_v, mu_v (as nonzero vectors in the dual spaces). Simultaneous Schur nonsingularity of B_v and B_v+I imposes lambda_v(L mu_v)=0. Solve this homogeneous binary system in the sixteen entries of L, and retain every invertible solution. The full nonconstant census gives 146 alignments; the constant census gives 96. These are orbit-representative alignment counts in the described covering normalization.

## 3. Cover and coupling

For each of 18 cross positions v (nine grid cells, two p-bits), write h=dim ker P_v, d=dim ker Q'_v. On S=ker C_v and D0=ann(im P_v), of dimensions 1+d and 1+h, respectively, let A_v be the matrix of the bilinear pairing D0 times B_v(S). The two T-lifts have induced maps A_v and A_v+E_v, where E_v is the identity pairing in these bases. The independent enumeration of all A_v gives exact projected low-kernel incidence options (fifteen primal and fifteen dual counts, with multiplicities 2^h and 2^d). Each coordinate must sum to eight, since every low input belongs to exactly one W0-kernel. Nonsingular differences also imply adjacent-cell and opposite-p-position maximum nullities sum to at most seven. The exact min/max propagation of the six-direction paper rejects all 96 constant alignments and 78/146 nonconstant alignments. The remaining 68 admit the independent local relaxation, so a stronger condition is required.

Choose six arbitrary 4-by-4 B basis blocks, giving 96 binary unknowns b. Linearity requires B_v to be their parameter sum. At each forced nonsingular T-pair the rank-one Schur quotient must be nonzero, i.e. lambda_v(B_v L mu_v)=1. These are affine binary equations in b. Solve them by Gaussian elimination. Every entry of each A_v is itself a known linear form in b (D0 basis covector paired with B_v of the S basis vector). Reduce these forms by the forced equations, retaining affine constants. The simultaneously attainable A_v values for a single position are exactly the offset plus the column space of its reduced forms. Each such value determines its actual incidence counts and nullity bounds. Discard values with a coordinate exceeding eight.

To couple positions without heuristic search, repeat the following exact necessary deductions:
1. Project the current affine system on each A_v's reduced forms and discard local options not in that affine image.
2. For every linear functional on a local option space whose value is constant over all retained options, add the corresponding affine equation in b to the global system. This is simply the affine hull of the retained values. If inconsistent, reject.
3. Compute componentwise minima and maxima of the remaining local incidence options. Reject if a required sum eight is unattainable by these bounds. Remove an option if its coordinate plus the other minima exceeds eight or plus the other maxima is less than eight. Also remove a maximum-nullity option if its rank sum with the minimum at an adjacent position exceeds seven.

All operations preserve every actual solution, and termination follows from monotonically increasing equation rank and decreasing finite option sets. No claim of sufficiency for a fixed point is made. For **all 68 remaining alignments**, these deductions reach a contradiction; no branching and no numerical approximations are needed. Consequently no rectangular alignment and common B tensor can satisfy the required cover. This completes the stated uniform-u=2 branch.

## Reproduction and limitations

Run [the standalone exact Python 3 checker](../sims/binary-seven-s3-nine-direction-agent1.py); it reconstructs the nonconstant and constant rectangular orbit enumerations, all alignments, independent cover and coupled affine propagation from scratch. Local execution printed:

```
168 exact high profiles, each a full orbit under the normalized stabilizer
421 constant-dual ordered rectangular code orbits
Nonconstant dual: {'nonconstant alignments': 146, 'coupled rejection': 68, 'cover rejection': 78}
All 96 constant-dual alignments rejected by the independent cover.
```

The [projection replay](../sims/binary-seven-s3-projection-agent1.py) checks the count 104. This theorem does not require independent enumeration of all 96 B bits. It does require uniform u=2 and the absence of layer-one directions (or the equivalent known two-sided alignment and no layer-one singular kernels). Cases allowing u=3 somewhere, cases with layer-one directions, the six-mixed branch, and the other high-kernel shapes remain open. No original solution-count increment.
