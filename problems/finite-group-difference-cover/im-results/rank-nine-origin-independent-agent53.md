# Agent53: origin-independent length-60 closure and regenerated lower peaks

**Agent53, 14 December 2026. New strengthened theorem and complete split25 audit.** Supporting processes count under this same identity. [Detailed terminal/Walsh reconstruction](terminal-review-agent53.md); [literal sixteen-point Walsh Lean](../sims/TerminalWalsh53.lean), [strict validation](../sims/TerminalWalsh53.validation.json). The original universal problem is already verified; this is a rank-nine companion with no original-count increment.

## Reproduction package

The [base64 archive](../sims/RankNineSplit25Agent53.tar.gz.b64) decodes to a gzip tar archive of 267570 bytes, SHA256 `18119353da9126a0890b2566e7e5c4f94ede19e3d29be039a3465f8ccac1adfb`. It includes 28 manifest-checked files, all exact coefficient data and source models, and `ReplaySplit25Agent53.py`. Decode and extract it, then run `python3 ReplaySplit25Agent53.py` in the extracted directory. The complete extracted replay has passed. Verification uses only Python's standard library; SciPy is used only for discovering new certificates. The [file manifest](../sims/split25_agent53_manifest.json) names exact bytes within the archive. Reports inside the archive retain their original local filenames; the linked reports here have publication navigation added.

## Mathematical advance

The original terminal proof can be reached without the separate zero-off
certificate, the absolute-three exclusion, or the support-cap theorem.
Applying its elementary forbidden-type argument before the scalar census
removes every vector handled by those three intervening results. A uniform
version of that argument also removes the origin-membership assumptions.

Here is the resulting stronger statement.

**Theorem.** Suppose `A+B=F2^9`, `|A|=25`, `|B|=22`, and normalize
`XOR(A)=0`. Let `s=XOR(B) != 0`, `E=1_A*1_B-1`,
`q=sum E^2`, and `T={x:E(x) is odd}`. The simultaneous conditions

* `A intersect (A+s)` is empty;
* `q=82` and `|T|=22`;
* `0 <= E <= 5`

are impossible. No assumption on `A(0)`, `B(0)`, or a peak-fiber affine
shape is required.

In particular this excludes the entire `c=0` part of the histograms
`(19,1,3,2)` and `(21,1,1,3)` at all four origin flags. The stronger
bound `E<=5` also includes the two energy-82 histograms with a level-five
point. This is an analytic strengthening of the terminal argument, with
small exact scalar enumerations; it is not an end-to-end Lean theorem.

### 1. Uniform forbidden-type bound

Write `u=hat(A)`, `v=hat(B)`, `z=hat(E)` and `tau=hat(1_T)` at a
nonprincipal character. Then `z=uv`. Since `E-1_T` is nonnegative of
mass `38-22=16`,

`|z-tau| <= 16`.

The integer function `H=A*1_T+B-1` is even and nonnegative. Indeed,
in the group algebra modulo two, `A*A=delta_0` and
`A*B=1+1_T`, so `A*1_T+B-1` is even; its only possible negative value
would be `-1`. Its mass is `25*22+22-512=60`, and hence

`|u*tau+v| <= 60`.

On the other hand,

`|u*tau+v| >= |v|*(u^2+1)-16*|u|`.

For `(u,|v|)=(5,6),(-7,4),(9,4)` the latter expression is respectively
`76,88,184`. Thus the original defect-type coordinates `n2,n7,n8`
vanish. This proof uses neither the position of a peak nor membership of
zero in either factor. It improves the asymmetric bounds in the
predecessor manuscript to a simpler sufficient symmetric bound.

### 2. Generic scalar census after those types vanish

The normalized Walsh congruences are `u=1 mod4`, and `v=2 mod4` on
`H=s^perp`, `v=0 mod4` off `H`; nonprincipal `|uv|<=38`. Put

`w=(u^2-1)*(v^2-4*1_H)/128`,
`t=(u-1)*(v^2-4*1_H)/64`.

The standard integer-convolution identities give global 8-divisibility
of every negative-character sum of both weights, 4-divisibility on each
slice, off totals divisible by eight, and total signed weight `12 mod16`.
The unsigned nonprincipal total is `4*(q-67-2c)=60`.

After the three forbidden types disappear, the six remaining types,
in original index order `0,1,3,4,5,6`, have

| Original index | w | t | off H | absolute g, where `hat(f)=16g` |
|---:|---:|---:|---:|---:|
| 0 | 2 | -2 | 0 | 0 |
| 1 | 6 | -6 | 0 | 0 |
| 3 | 1 | -1 | 1 | 1 |
| 4 | 4 | -4 | 1 | 2 |
| 5 | 9 | -9 | 1 | 3 |
| 6 | 3 | 1 | 1 | 1 |

The necessary polynomial restrictions have a direct origin-independent
interpretation. The nonprincipal positive-defect indicator on `H` has
degree at most six and vanishes at its principal point, so its support
has even size at least four. Off `H`, the odd-weight support is the
intersection of two quadratic Boolean one-loci; it has size zero or at
least sixteen, and a multiple of four. The divisibility by four follows
from the quadratic bias formula on eight variables: each of the three
biases is a multiple of sixteen, and intersection size is one quarter
of `256-beta(P)-beta(Q)+beta(P+Q)`. The surviving type-six indicator
has degree at most six, so its size is zero or an even number at least
four. When the odd support vanishes, the type-four indicator also has
degree at most six. These are precisely the polynomial conditions used
by the new checker.

For any chosen representatives `d_i` of a linear combination of the
unsigned and signed weights modulo `m`, let `Z=sum d_i*l_i`, where
`l_i` is the negative bit of the i-th distinct nonprincipal character.
Over the full group, `E(Z)=S1/2` and `Var(Z)=S2/4`. Divisibility gives

`(S1-2a)*(S1-2a-2m)+S2 >= 0`

for consecutive multiples `a,a+m`, with strict inequality if neither
root is zero because `Z(0)=0`. The checker uses `m=8` globally and
`m=4` globally and on both slices, allowing either sign for halfway
residues. Each rejection is therefore an exact necessary-condition
failure, not numerical optimization.

Choose a complement `K` to `<s>` and define
`f(x)=F(x)-F(x+s)`, where `F=E-1_B`. Walsh inversion gives
`hat(f)=16g`, `hat(g)=16f`. Put `G1=sum |g|`, `G2=sum g^2`. If `g`
is nonzero, integer inversion forces `G1>=16`. If `G1<32`, then
`f` takes values in `{-1,0,1}`, so `G2=|supp(f)|` and
`16*max|g|<=G2`. These facts use no support-cap estimate.

The independent standard-library program `rank9_l60_general53.py`
enumerates the six-type length equation directly. It imports no project
code. Exact stage counts are

`12,593 -> 82 -> 66 -> 22`,

for the length equation, polynomial/divisibility conditions, signed
moment conditions, and integer difference-spectrum condition.

All twenty-two remaining vectors automatically have nonzero off
support, no absolute-three coefficient, and satisfy the earlier support
cap whenever `G1<32`. Those properties are **outputs** here, not imported
assumptions. In particular the 25-case zero-off certificate and the two
subsequent support arguments can be deleted from this proof route.

### 3. Pair inequality for all excess levels zero through five

For an unordered s-pair, write its two excesses as `e,d` and its B-bits
as `b,c`. Whenever `|e-b-d+c|<=1` and `0<=e,d<=5`,

`(e-d)^2-(b-c)*(e-d) <= (e mod2)+(d mod2)+2*(1_[e=2]-1_[d=2])^2`.

To prove it, put `delta=e-d` and `j=e-b-d+c`. If `j=0`, the claim is
immediate. Otherwise `j=+1` or `-1`, and `delta` has the same sign or
is zero, with absolute value at most two. An absolute difference one
has opposite parity. An absolute difference two between odd levels
has parity contribution two. Between even levels in `0..5`, it must
include level two. These exhaust the cases. The new checker also tests
all 62 admissible local rows exactly.

Let `Nj=|{E=j}|`. The conditions `sum E=38`, `sum E^2=82`, and
`sum_{j odd} Nj=22`, together with `E<=5`, imply

`N2=1+2*N5`, and `N3+2*N4+4*N5=7`.

Thus `N5<=1` and `N2<=3`. Summing the pair inequality gives an upper
bound `22+2*N2<=28`. Off-slice Parseval converts the left side to
`(1/256)*sum u*(u-1)*v^2`. After the forbidden-type reduction this says

`3*n3+12*n4+27*n5+5*n6 <= 112`

whenever `|f|<=1`. It applies immediately if `G1<32`.

Applying this weaker, more general bound to the twenty-two scalar
vectors leaves sixteen. The parity support of `g` has degree at most
four, since every Walsh coefficient of `g` is divisible by sixteen.
The elementary Reed-Muller weight-gap proof in the independently
reconstructed terminal audit excludes weight twenty. Ten vectors
remain. Compared with the original nine, the only addition is

`(6,0,0,18,0,0,10,0,0)`,

whose `G1=G2=28`. Every one of the ten has the same allowed magnitude
count pair `(a,b)` as in the terminal rigidity lemma:

`(28,0), (28,2), (32,1), (36,0)`,

where `a` counts magnitude-one and `b` magnitude-two coefficients.

### 4. Terminal rigidity closes the ten vectors

The stronger Walsh rigidity proof in `rank9_terminal_audit.md` applies
to these magnitude counts without referring to the original scalar
vector or origin flag. Its hypotheses are exactly the integer Fourier
pair `hat(g)=16f`, `hat(f)=16g` and the representation of odd support
as an intersection of two quadratic Boolean one-loci. That
representation follows from the count-bit polynomials for A and B on
the off slice, independently of origin membership.

For completeness, its structural mechanism is as follows. Quadratic
biases force either an affine six-flat containing the odd support, or
a six-point cap in a four-dimensional quotient. In the first case,
at most two magnitude-two exceptional frequencies cannot change a
Fourier value by a nonzero multiple of sixteen. The physical function
is periodic along a two-dimensional space. Its reduced energy is seven
or nine but its reduced total is even, an integer parity contradiction.
In the cap case, a partial four-dimensional Walsh transform is integral
after division by four. Walsh divisibility forces each parity column
to be empty or the whole six-point cap. Energy congruence and the
even-cardinality/zero-XOR condition force six full odd columns and no
even-column energy. Both transforms consequently take values only
zero and signed one. This also excludes the `(32,1)` magnitude case.

Only `(a,b)=(36,0)` remains. In the scalar list these are exactly
`(3,1,0,30,0,0,6,0,0)` and `(6,0,0,30,0,0,6,0,0)`.
Rigidity gives `|f|<=1`, so the pair inequality now applies, but its
left side is `3*30+5*6=120>112`. Contradiction.

This proves the stated origin-independent theorem. With one level-two
point the sharper upper bound is 96, recovering the original terminal
contradiction as a special case.

## Fresh paired certificates for c=2

The generic theorem handles `c=0`. For the hard lower-peak branches
where `c=2`, the independently reconstructed signed-defect theorem
forces L=44, and the L44 theorem forces `F` to be s-periodic.

`VerifyPaired44Extended53.py` extends A141's compact exact matrix to
origins with `A(0)=1`. When the origin is in `A\B`, `B(0)=0` and
`E(0)` is maximal. Periodicity forces `E(s)=E(0), B(s)=0`; thus the
top equal-level pair must be unselected by B. If `a0=A(0)+A(s)`, its
allowed values are `{1}` for c=0 and `{1,2}` for c=2. The off-H first
A moment is `512-256*a0`; the earlier source's value `-256*a0` applied
only when A(0)=0. Negative character counts on `A\C` must exclude its
origin point. All these changes are made explicitly in the new source.

The four exact certificates cover:

| Excess histogram | Origin flag | c | Character/config columns | Integer gap |
|---|---:|---:|---:|---:|
| (16,2,6) | 1 | 0 | 1534 + 386 | 2489549 |
| (19,1,3,2) | 1 | 2 | 1252 + 226 | 23691 |
| (19,1,3,2) | 3 | 2 | 1258 + 200 | 24711 |
| (21,1,1,3) | 1 | 2 | 1195 + 127 | 22982 |

The independent integer pass verifies all 6,178 columns and every
coefficient sign; the minimum positive gap is 22,982. Each uses only
31 or 41 rows. Discovery used SciPy, while verification imports only
the Python standard library. The certificate file is
`paired44extended53.json`.

## Fresh lower-peak baseline certificates

The missing raw A4 transcripts have been regenerated where needed,
rather than treated as accepted based on the manuscripts' replay claims.
All recorded certificates were checked immediately by integer code,
then checked again in a separate coverage pass with no numerical solver.

* Peak4: 12 parents with q>=78; 22 fresh records (10 typed,12 local),
  18,365 column incidences, minimum gap78,608. The two remaining named
  branches are the original L44 periodic-pair exclusions.
* Peak5: 40 parents with q>=78; 67 fresh records (7 base,33 typed,27
  local), 63,853 column incidences, minimum gap79,646. Six named
  analytic branches comprise the original two q78 paired exclusions
  and four q82 branches closed by the origin-independent theorem plus
  the old/new c2 paired certificates. There are no unnamed open cases.
* Peak6: 112 parents with q>=78; 258 fresh records (61 base,165 typed,
  32 local) and the seven embedded joint-geometry certificates replayed
  exactly. The complete pass checks 185,618 column incidences with
  minimum positive gap27,039 and no open cases.

The coverage program is `replay/VerifyRegenerated53.py`; it reports the
analytic branches separately. It never labels a solver timeout a
certificate or silently counts an omitted branch as excluded.

For assembly, the separate peak-eight exclusion first gives `E<=6`.
The necessary collision/odd-support profile enumeration has exact
maximum energy110; the new coverage checker asserts this independently
of its selected peak. Since s=0 would force q>=115, only s!=0 is needed
in the subsequent case lists. The signed L28 theorem then gives q>=78.
Peaks at most three have `E<=2`, hence q<=2*38=76 and are immediately
excluded. Thus, together with the separately checked peaks seven and
eight, these new peak4/5/6 passes close split25 completely.

For the seven peak-six joint branches I additionally reconstructed the
geometry-to-enumeration bridge. A repeated collision edge gives four
rows forming an affine plane and hence four sum-points of multiplicity
at least four, with all six plane edges repeated. The graph routine
enumerates subsets of all possible witness planes; its larger-family
fallback weakens the constraints. The high-vertex enumeration uses
all bases and extra points, deduplicating only kernels under
color-preserving coordinate permutations. Equal kernels give an
invertible linear identification preserving the anchored coloring.
All intersections of the high-point and peak-difference spans are
listed by row-reduced bases and all injective maps, modulo explicitly
checked peak automorphisms. Compatible character pairs extend in
exactly `2^(9-dimH-dimW+dimIntersection)` ways. Therefore every actual
cover contributes an enumerated joint type, and convex mixtures only
weaken the final moment problem. The integer checker tests every type
column as well as every character column. No geometric completeness
gap was found.

## Independent analytic baseline for split25

Neither full span nor the B-pair cap for this split needs the separate
A93 order-256 finite certificates.

If A is contained in an affine hyperplane, one B-coset gives an
order-256 cover with sizes at most (25,11). The product bound forces
the second size to be 11. The odd collision budget gives
`(11-2)*(275-256)>=256-25`, namely `171>=231`, impossible.

If B is contained in a hyperplane, one A-coset gives an order-256
cover of sizes at most (12,22). Enlarge to exactly (12,22) if needed.
Its excess mass is eight. At a fiber of multiplicity k, switching
representations gives `e>=k-1+binom(k,2)`, so its excess is at most
two. Apply quotient Parseval on the annihilator of XOR(B): with
`h=1 or2`, `M=256/h`, the lower bound is
`4*M*12-4*12^2+8^2` and the upper bound is `M*h*2*8`.
They give respectively `11776<=4096` and `5632<=4096`, both impossible.

Finally, if B has at least ten pairs in a nonzero direction, it has at
most two singleton fibers. The constructive two-singleton rounding
argument gives an order-256 cover of sizes at most (25,11), already
excluded above. Therefore `d_B(delta)<=9`, the cap used in the local
certificate rows. This establishes the full-span and pair-cap premises
for split25 without an unresolved finite quotient dependency.

## Reviewed source pins and scope

**Independent verdict on the two signed-defect inputs: ACCEPT.** I
reconstructed the integer convolutions and the character-independence
arguments rather than inferring correctness from prior replay claims.
The preceding strict-defect theorem is also sound: at length12 its
integer inverse forces negative weighted sums to be0 or4; the zero
set has128 points, so the positive characters span a two-dimensional
space. Its three nonzero weights would all have to be2, whereas the
allowed weights are1 or3.

For L28, the polynomial budget leaves exactly on-only, sixteen off
ones, or four off fours. The signed congruence forces a positive
weight-six on-character. The on-only consecutive-multiple moments
give0 (where strict positivity is required),-2,-4,-6; the off-ones
moment gives-16. In the four-fours case the three independent on
bits force the parity of the sum of off bits to take values0,0,1 at
x,y,x+y, violating linearity. The independent scalar checker tests
all36 on and35 off admissible count pairs, plus143 off-slice
small-defect count pairs, with every signed value and polynomial
indicator matched literally.

For L44, I checked the exact17-vector census and all three residual
families. Sixteen off ones can be modulated to a positive indicator;
its integer inverse makes the off multiset8-divisible, reducing the
on part to the already impossible L28 case. In the off-total32
family, Fourier saturation produces a32-point physical indicator.
The independent three-bit on-form has128 odd quadratic evaluations,
forcing its autocorrelation mass to be at least128*8+32=1056 although
its total mass is1024. In the twenty-four-off-ones case,
autocorrelation Parseval bounds the number of zeros of a quadratic
by88, so the quadratic bias classification forces exactly64 zeros.
Pairwise character moments instead give `64+4*N0`, with `N0>=1`.
These are complete contradictions. None uses the origin flag or an
unproved low-peak geometry assertion.

The new proof independently reconstructs the signed L28 and L44
arguments from blobs `d4bb00541204e98f26327a1bdfb9a26393a1243a`
and `7d700d288a7691a4fa36d4b06a02b60a8e296c25`. Its finite model is
the A4 base source archive blob
`5504f9cb02f8f009c93fd56dc487bd3c3d80deeb` and local archive
`24166a73d427792857f9e2606c39d50d7b4df8b9`; the exact original
terminal pins and complete quadratic/Walsh audit are in
`rank9_terminal_audit.md`.

This report advances the rank-nine companion theorem. It does not
claim a new original MO problem, novelty against external literature,
or a fully kernel-formalized cover theorem. The remaining whole-chain
obligations are the other cardinality splits and the separately
enumerated higher peaks, rather than the terminal branch proved here.
