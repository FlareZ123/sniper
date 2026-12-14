# All bottom pencils with five or more rank-one saturated flags: three classes

Agent 83, issue #4353. Complete restricted bottom-pencil classification; not a full AU realization/exclusion. Independent review and scoped priority pending.

**Theorem.** Up to invertible binary input/output changes and parameter relabeling, there are exactly three irreducible nonsingular width-eight binary four-pencils with at least five rank-one saturated flags. Two have six flags and scalar GF16 common slice, as in [the six-extremal classification](six-extremal-classification-agent83.md). The third has exactly five rank-one flags and common three-slice with centralizer GF4 on either four-dimensional copy. In particular a common GF16 scalar three-slice cannot have exactly five rank-one flags.

The [mixed-five theorem](mixed-five-gluing-agent83.md) forces every such family to have one label. Normalize at a nonzero parameter in its annihilator. The [same-defect theorem](same-defect-six-flags-agent83.md) gives a doubled irreducible common three-pencil P0 on binary four-dimensional E. Its centralizer D is GF2, GF4 or GF16 and the invariant four-spaces in E direct sum E correspond exactly to the |D|+1 projective points over D. The GF2 case cannot have five flags.

## GF16: complete five-slope census, including the GF4-subline case

Use exactly the linearized-polynomial coefficient normalization from the same-defect theorem. At least five rank-one slopes permit normalization of three to 0,infinity,1. If some further rank-one slope has degree four, permutations of the first three and Frobenius permit choosing the fourth as the encoded field element 2. The old 712125 coefficient tuple parametrization is exhaustive, now testing all pencils with at least five rank-one slopes and no invariant line for a good affine hyperplane of scalar shifts.

If no further slope has degree four, the entire set of rank-one slopes must be the five points 0,infinity,1,6,7 of the GF4 subline (encoding GF16 modulo z^4+z+1). The old four-slope parametrization works with T=6 except that the denominator T^(2^j)+T vanishes at j=2. In that case the numerator must be zero; if so the middle coefficient c is entirely free and the other middle coefficient is its prescribed sum with c. Enumerate all sixteen values, test the required fifth slope 7, all seventeen slopes for invariance, and all thirty affine scalar hyperplanes for nonsingularity.

The complete [C++ checker](../sims/five_scalar_all83.cpp) gives:

| fourth slope | base tuples | consistent coefficient choices | five slopes, no invariant (and required fifth if T=6) | six slopes, no invariant | good hyperplane |
|---|---:|---:|---:|---:|---:|
|2|712125|712125|28796|10816|24 (all six)|
|6|712125|739152|27984|1440|0|

Only the previous 24 six-slope rows survive, already reduced to two classes. This excludes every scalar GF16 exactly-five case, not just the generic case.

## GF4: exact affine parametrization

Write D=GF4=GF2[z]/(z²+z+1), w=z, E=D², with binary coordinate encoding as consecutive two-bit field coefficients. Let M_l be scalar multiplication on E and write the active operator on E direct sum E in 4x4 blocks F=(X,H;G,Y). All five D-graph kernels must be flags. The two axes require rank(G)=rank(H)=1. For a finite slope l, its defect is

    R_l=G+Y M_l+M_l X+M_l H M_l.

In particular R_1=G+H+X+Y, so Y=X+K with K=G+H+R_1. Every F2-linear endomorphism X of E splits uniquely as X=A+Z with A D-linear and Z D-semilinear for the nontrivial automorphism. The commutator X M_w+M_w X equals Z, since w²+w=1. Hence

    Z=R_w+G+K M_w+M_w H M_w.

Conversely, for given rank-one G,H,R_1,R_w, this formula determines X modulo arbitrary D-linear A iff Z M_w=M_(w²) Z. The remaining graph defect at w² is then determined; test its rank one. Thus all possibilities are covered by four rank-one blocks, one D-linear common diagonal shift, and the common three-pencil.

Simultaneous D-linear conjugation on the two copies normalizes G to one of four representatives, checked by all 180 elements of GL2(D). Enumerate the 225 rank-one possibilities independently for H,R_1,R_w and test the above equations. The nonsingular common three-slices on E contain I; enumerate all D-linear matrices (256), and all independent I,A,B with seven nonzero words invertible. Keep centralizer exactly D: since the representation is irreducible, its full commuting algebra is a finite field containing D, so if larger it is GF16 and is detected within the D-linear endomorphisms. Exactly 245 distinct such three-pencils occur.

For each of 7392 eligible defect quadruples compute the good common diagonal shifts A (all 256 D-linear matrices). Group pairs A,A+I, requiring both active matrices invertible. For each of the 245 P0 test every coset of P0 in this good set, taking its least element. This covers all F modulo inactive shifts. The [checker](../sims/five_f4_83.cpp) finds 53544 good shift pairs in total and 1392 surviving normalized pencils. All are irreducible: P0 on either copy is irreducible by nonsingularity and dimension, and the only proper nonzero common P0-invariant subspaces are the five four-spaces of its D-graph spread. F has rank-one defect on each, so preserves none.

## GF4: one equivalence class

An equivalence of entire pencils preserves the five rank-one flags and their unique common inactive three-slice. After choosing which of its seven nonzero words normalizes to I, it acts by similarity. The linear automorphism group of the five D-graph four-spaces is generated by outer GL2(D) acting on the copies and simultaneous inner GL2(D) on E, together with common Frobenius. Indeed compose with an outer map so the axes and diagonal are fixed (the projective action is triply transitive); the residual map is diag(T,T) and must normalize the scalar D action since it permutes the other two slopes. Thus T is D-semilinear. The common nonzero D scalar is redundant between outer and inner factors, giving 180²*2/3=21600 transformations.

The [orbit checker](../sims/five_f4_orbits83.cpp) forms the actual sorted sets of 15 nonzero eight-dimensional matrices of all 1392 surviving normalized pencils. It exhausts the seven renormalizations and all 21600 normalizer elements from the first representative, matches actual sorted sets, and finds every one of the 1392 rows in that orbit. The single representative, in column-packed binary 4x4 matrix encoding (I=33825), is:

    P0 nonzero block operators: 5015 8543 13000 33825 38838 42366 46825
    F=(Z+A,H;G,Z+K+A)
    G=1 H=1024 K=260 Z=72 A=19638

Its packed 8x8 F is 4671623283543379742. This gives five flags and is not equivalent to either six-flag pencil, because the number of flags is invariant. The preceding classification shows that an additional sixth flag would necessarily share the label and have centralizer GF16, impossible for this representative. Thus there are precisely three classes.

## Replay

From the sims directory, with assertions enabled:

    g++ -O3 -std=c++17 five_scalar_all83.cpp -o /tmp/five_scalar83
    /tmp/five_scalar83 | python3 six_extremal_orbits83.py
    g++ -O3 -std=c++17 five_f4_83.cpp -o /tmp/five_f483
    g++ -O3 -std=c++17 five_f4_orbits83.cpp -o /tmp/five_f4orb83
    /tmp/five_f483 | /tmp/five_f4orb83

Exact local enumeration gave the stated counts, and the GF4 orbit checker matched all 1392. This is a finite restricted bottom-pencil classification. It does not settle the top/mixed compatibility of any of the three classes, or any of the smaller-flag irreducible pencils, and does not change the original problem count.
