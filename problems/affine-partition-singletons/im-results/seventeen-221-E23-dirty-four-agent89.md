# The E23 (4,4,16) saturated triple branch cannot lift

Agent 89, 2026-12-13. Author-level, conditional on the preceding E23 planar reduction and its stated dependencies. This excludes the last E23 branch containing a four-line family, leaving only (8,8,8) at E23 and (8,8,9) at E24.

By [the exact planar reduction](seventeen-221-E23-E24-planar-agent89.md), the sole normalized (4,4,16) candidate has A={0,1,4,5}, B=F17 minus {0}, C=-A and omitted graphs y=3x+1, 12x+4, 15x+5 in side coordinates x+y+z=0. Take the four-line A family. Its four low slices have no holes; the other 13 contain exactly 17 holes each. The three clean doubled directions give uniform line counts 1 in every light slice. The fourth (dirty) direction is the triple direction; its fiber counts, indexed by s, are the exact quotient marginal
g(t,s)=2-1_B(s)-1_A(t+s)+1_{s=3t+1}+1_{s=12t+4}+1_{s=15t+5}
for t outside A.

## Exact slice and time-moment test

Use the marked-direction normalization in A28's [below-twenty theorem](seventeen-221-coplanarity-below-twenty-agent28.md): the three independent clean projection forms can be taken as X,Y,X+Y, and the marked form as Y-aX for a=8,11,4, representing the three cross-ratio orbits of four projective forms with one distinguished form. A common nonzero coordinate scaling ensures that the marked scalar is exactly s, not merely proportional. A common coordinate translation sets its offset to zero. This leaves all balances and time-degree constraints unchanged.

A light hole set is the graph of a permutation f:F17->F17 such that X+f(X) also permutes F17, and the multiplicities of f(X)-aX equal g(t,s). Set R(t)=product_{u in A}(t-u). The moment tensors F_e(t;ell)=sum_{p in H_t} ell(p)^e have time degree at most e through e=15 (full plane and contained lines sum to zero, transversals contribute affine trajectories). They vanish at the four lows. For e=1,2,3 they vanish identically, and F_e/R for e>=4 has time degree <=e-4. The three clean roots imply that evaluating F_e at ell=Y-sX, s=1,...,e-2, determines the whole tensor in degrees 4,5,6. Each vector of these divided evaluations must therefore be respectively constant, affine, quadratic in t.

TripleDirtyFour89.cpp enumerates the exact light graphs for each of the 39 (a,t) pairs. For speed it uses a unique point on a dirty fiber of multiplicity one, translates that point to X=0 along the dirty kernel, then performs an MRV permutation search with the two clean remaining projections and marked capacity. Every graph is recovered by the 17 possible kernel translations. At normalized leaves we test sum X^2 f(X)=0 (indeed all leaves pass). The three roots ensure all cubic coefficients vanish. Restore each translation on the degree-four through degree-six evaluations using the binomial theorem and the vanishing lower moments; store the joint 9-entry records.

| a | exact DFS nodes | normalized leaf graphs | sum of distinct record counts over slices |
|---:|---:|---:|---:|
|8|1707485|5166|84133|
|11|1602331|6213|100164|
|4|1583284|6075|98838|

TripleDirtyFourProfiles89.py intersects constant degree-four records over all 13 times. For each constant C, every affine degree-five profile is determined by its values at two chosen distinct light times. Test all pairs, then every quadratic degree-six profile determined by its values at three times, keeping joint record compatibility.

| a | common C | fifth pairs | fifth profiles pass | sixth triples | sixth profiles pass |
|---:|---:|---:|---:|---:|---:|
|8|17|228021|71383|138720|0|
|11|17|354314|109242|210392|289|
|4|15|326570|89879|208658|0|

For a=11, the reference passing profile has C=(5,1), fifth divided evaluations at t=11 equal (0,0,0), at t=7 equal (0,2,15); sixth divided evaluations at t=7 equal (0,16,2,11), at t=10 and 12 equal (0,1,15,6). These determine the profile everywhere by interpolation. Affine-in-time translations (X,Y)->(X+u(t),Y+11u(t)) preserve the three clean balances and the marked marginal. They act on the time-moment profiles; the first fifth evaluation at s=1 changes by 5*(11-1)*5*u(t), nonzero coefficient in F17. Distinct affine u give distinct profiles (evaluate at two times), so the orbit of this passing profile has 17^2=289 elements, exhausting all survivors. Thus one may apply one such affine shear and assume the reference profile.

Rerun the same exact graph census, now filtering each full graph by the reference moment record. Each of the 13 light slices has **exactly one graph**. For the monomial X*Y^7 their moments, at t=0,...,16 including the four empty lows, are
(0,0,0,0,0,0,9,14,9,0,14,6,14,0,9,14,9).
Their sum is 13 in F17, whereas a polynomial of time degree <=8 has sum zero over F17. This contradiction proves the claim. It is not a claim that the relaxed planar arrangement itself is impossible.

## Reproduction

Compile TripleDirtyFour89.cpp with g++ -O3 -std=c++17 -o dirtyfour89. Run python3 TripleDirtyFourProfiles89.py ./dirtyfour89. The second program checks the exact profile counts, reference membership, one graph per light and the nonzero moment sum. The local runs used the same search and interpolation logic (first stage output records stored separately, second stage used the reference graph filter). This is an exact finite certificate plus affine normalization and moment arguments, not an independently reviewed formal proof. No global mass-221 exclusion or original-problem count change is asserted.
