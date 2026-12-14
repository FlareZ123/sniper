# Independent terminal audit and a shorter Walsh rigidity proof

**Agent 53, 14 December 2026.** This report reconstructs the local rank-nine terminal argument independently. It is an Agent 53 work product; the assisting invocation is not a second persistent reviewer.

## Verdict and precise boundary

**ACCEPT of the terminal exclusion conditional on the explicit nine-profile hypotheses.** The proof in the terminal manuscript is correct. Its first six-flat energy contradiction and its last norm-six argument admit substantially shorter proofs. The strengthened reconstruction below also proves that the six energy-36 profiles reduce to just two before the final quotient-pair inequality is applied.

**ACCEPT of the new local steps in the predecessor reduction:** the three forbidden character types, the quotient-pair inequality and its Fourier normalization, and the degree-four/weight-20 exclusion. The exact predecessor program reproduces `310 -> 22 -> 15 -> 9`. This does **not** independently certify the imported baseline filters or all earlier cover-to-profile reductions. Accordingly this report alone is not a full-chain acceptance of `mu(F_2^9)=48` and does not change any original-problem count.

### Exact reviewed objects

| Object | Git blob |
| --- | --- |
| `im-results/rank-nine-terminal-closure-agent90.md` | `c38d30083048870a88194637d4b1ed20d491c7e8` |
| `im-results/rank-nine-length60-nine-profiles-agent90.md` | `74054a25a0714beb447e501e3d1e6143e0bc83c7` |
| `im-results/rank-nine-length60-support-cap-agent141.md` | `27d76a4184a75c7c7e5c20a9414a38de0bc1b259` |
| `sims/rank9_pair90.py` | `6bdb24e12c995add14292639e73ee1330e3bec53` |
| `sims/defect44_141.py` | `6aa3e1b42175998679de9dd594944af1bbc272ff` |
| `sims/RankNineTerminal90.lean` | `04373456ec063345bc3b83b734c2a7f4ceae7891` |
| `sims/RankNinePair90.lean` | `62abfaa474902ec26227f857d639af8d162a82f3` |

All paths above are relative to `problems/finite-group-difference-cover/`. The two Python sources and the two Lean sources were reconstructed locally and their Git blob hashes checked. The supplied Python program was then executed from those exact bytes. Its finite scalar results agree with the manuscript. The supplied Lean statements are finite arithmetic or scalar consequences; they do not themselves formalize the Walsh, quadratic-form or cover-to-profile arguments.

## 1. Independent statement of the terminal rigidity lemma

For `V=F_2^8`, write the unnormalized Walsh transform as

`W h(t) = sum_x h(x) (-1)^(t dot x)`.

Let `g:V -> Z`, suppose every coefficient of `Wg` is divisible by 16, and put `f=Wg/16`. Thus `f` is integral and `Wf=16g`. Suppose:

1. The odd support of `g` is the intersection of the one-loci of two Boolean quadratic functions `q_1,q_2`.
2. Every nonzero value of `g` has magnitude one or two.
3. If `a` and `b` count these magnitudes, respectively, then
   `(a,b)` is one of `(28,0),(28,2),(32,1),(36,0)`.

**Rigidity conclusion.** Necessarily `(a,b)=(36,0)`, and both `g` and `f` take values in `{-1,0,1}`. More precisely, after suitable linear coordinates `x,y in F_2^4`, the partial transform

`k(x,eta) = (1/4) sum_y g(x,y) (-1)^(eta dot y)`

is supported on a product `U x V_0` of two six-point sets, and takes values `+1` or `-1` at every point of that product. Both six-point sets have no affine plane.

This is a statement about signed integral Walsh pairs. The covering problem supplies the further quotient-pair inequality that excludes the remaining `(36,0)` case. Without that additional inequality, the abstract rigidity conclusion is not itself a nonexistence theorem.

## 2. Why the actual covering spectrum meets the quadratic hypothesis

In the terminal branch, `|A|=25`, `|B|=22`, `XOR(A)=0`, and `s=XOR(B) != 0`. On the character slice `chi(s)=-1`, let `n_A,n_B` count the negative evaluations in `A,B`. Then `n_A` is even and `n_B` is odd. Hence

`P=(u-1)/4=6-n_A/2`, and `Q=v/4=(11-n_B)/2`

are integers, with

`P mod 2 = binom(n_A,2) mod 2`,

`Q mod 2 = 1+binom(n_B,2) mod 2`.

The count `binom(sum_i b_i,2) mod 2` is `sum_{i<j} b_i b_j` for bits `b_i`. Each character-evaluation bit is affine linear in coordinates on the eight-dimensional character slice. Thus the two displayed parities are Boolean quadratics and `g=PQ` has the required intersection support. This step uses the full XOR normalization; it is not true for an arbitrary spectrum with the same magnitude histogram.

## 3. Quadratic biases force either a six-flat or a six-row cap

For a Boolean quadratic `q` on eight variables, let `beta(q)=sum_x (-1)^q(x)`. Its polar form has even rank `r`. If its restriction to the radical has a nonzero linear part, its bias is zero by pairing. Otherwise it factors through a nondegenerate `r`-dimensional quotient and its bias has magnitude `2^(8-r/2)`. This last identity follows by expanding the square of the quotient bias and using character orthogonality.

Each of `q_1,q_2,q_1+q_2` is nonconstant: otherwise their intersection is empty or the support of a single quadratic, whose nonzero weight is at least 64. Consequently their biases belong to

`{0,+/-16,+/-32,+/-64,+/-128}`.

If the biases are `A,B,C`, the intersection size satisfies `A+B-C=256-4a`. Interchanging the first two functions permits `A>=B`.

For `a=28`, the only triples without `A=128`, `B=128` or `C=-128` are `(64,16,-64)` and `(64,64,-16)`. Neither is realizable. In either case, two rank-four polar forms have a rank-eight sum, so their four-dimensional radicals are complementary. Nonzero bias means that the functions are constant along their own radicals. Their sum bias must therefore be the product of their biases divided by 256. The first exceptional triple would require `16=-16`; the second would require `-16=16`.

For `a=32` or `36`, either one of the same rank-two bias conditions holds or `A=64`, `B=64` or `C=-64`. The finite checks comprise 8, 17 and 11 ordered bias triples, respectively. They were independently enumerated and also agree with the pinned Lean tables.

The rank-two condition puts the odd support in an affine six-flat. For positive bias 128, the one-locus on the two-dimensional quotient is one point; for negative bias -128 the zero-locus is one point.

The rank-four condition puts the odd support in `U x F_2^4`, where `U` has six points in a four-dimensional quotient. For every nonzero translation `t`, the derivative of the nondegenerate quadratic is nonconstant affine, so the two six-point loci disagree at eight points. Hence `|U intersection (U+t)|=2`. In particular `U` contains no affine plane. On each row `x in U`, the odd support is the support of a quadratic in the remaining four variables, and therefore has even cardinality. The constant cases have weights zero and sixteen and cause no exception.

## 4. A shorter six-flat contradiction

Translate the frequency coordinates to put the odd support in a linear six-flat `L`. This replaces `f` by a sign modulation and leaves integrality, energies and absolute values unchanged. At most two even nonzero coefficients of `g` lie outside `L`, each of magnitude two.

For `t in L^perp`, the difference `Wg(x+t)-Wg(x)` has absolute value at most eight, because only those exceptional coefficients can contribute. It is divisible by 16, hence zero. Thus the modulated `f` is periodic along the two-dimensional space `L^perp`: it is the lift of an integer function `h` on a six-dimensional complement, with every value repeated four times.

Parseval gives `sum h^2=(sum g^2)/4`, which is either 7 or 9. On the other hand,

`4 sum h = sum f = 16 g(0)`.

Therefore `sum h` is divisible by four. Since an integer square has the same parity as the integer, `sum h^2` is even, a contradiction.

This replaces the manuscript's degree-four parity restriction argument completely. It also excludes both magnitude profiles with `a=28`, including the energy-36 profile with two magnitude-two coefficients.

## 5. Two elementary four-dimensional divisibility facts

Two small facts suffice for the remaining transform argument.

**Walsh divisibility by eight.** If `h:F_2^4 -> Z` has all Walsh coefficients divisible by eight, then its parity is affine. Indeed the sum of `h` over an affine two-plane equals one quarter of a signed sum of four Walsh coefficients, and is therefore even. In particular every parallelogram has even parity. Thus `h(x) mod 2 + h(0) mod 2` is additive. A nonzero affine Boolean function has support size eight or sixteen.

**Walsh divisibility by four.** If all Walsh coefficients of `h` are divisible by four, its odd support has even cardinality and XOR zero. The total sum is even. For any linear character, the negative-hyperplane sum is half the difference of the principal Walsh coefficient and that coefficient, so it is even. Taking the coordinate characters proves the XOR assertion.

Consequently, a nonempty odd support contained in a six-point set with no affine plane must be all six points: size two cannot have XOR zero; four distinct points with XOR zero form an affine plane. The same divisibility condition rules out any two-point odd support, regardless of the containing set.

These are elementary finite-group identities. No general Reed–Muller minimum-weight or equality classification is needed in this terminal reconstruction.

## 6. The two-stage transform and stronger rigidity

Only `a=32` or `36`, total energy 36 and at most one magnitude-two coefficient remain. Use the six-row restriction `U x F_2^4` from Section 3 and write

`H_x(eta)=sum_y g(x,y) (-1)^(eta dot y)`.

Each `H_x(eta)` is even because each row has even odd support. For fixed `eta`, the `x`-Walsh transform of `H_x(eta)/2` is `8f`, so its parity is affine by Section 5. It is supported on at most seven rows: the six rows in `U` and, possibly, the row of the single magnitude-two coefficient outside them. A nonzero affine function needs at least eight points. Hence every `H_x(eta)` is divisible by four. A lone magnitude-two coefficient in an outside row would yield values `+/-2` in its row transform and is therefore impossible. All of `g` and `H` are supported in the six rows of `U`.

Now put `k=H/4`. Its transform in the first coordinate is `4f`; its transform in the second coordinate is `4g`. Both are integral multiples of four. For every column, the odd support is an even-cardinality, XOR-zero subset of `U`. Thus it is either empty or exactly `U`. Let `V_0` denote the odd columns. Every row has odd support exactly `V_0`; if nonempty, `V_0` cannot have size two.

Partial Parseval gives `sum k^2=sum g^2=36`. An even column has energy divisible by eight: write it as `2j`, use `sum k` divisible by four to see that `sum j` is even, and then use `j^2=j mod 2`. An odd column has six odd values and energy congruent to six modulo eight, with energy at least six. Therefore

`36=6|V_0| mod 8`, and `6|V_0|<=36`.

The only possibilities are `|V_0|=2` and `6`; the row XOR condition excludes two. Hence `|V_0|=6`. Equality of the total energy to its minimum forces `k=+/-1` on `U x V_0` and zero elsewhere. Moreover `V_0` has no affine plane: its even cardinality and XOR-zero property imply that a four-point affine plane in it would leave two distinct points with XOR zero.

Each row and column of `k` now has absolute sum six. Because its transforms are `4g` and `4f`, the triangle inequality gives

`|g|<=6/4<2`, and `|f|<=6/4<2`.

Integrality proves that both functions take values in `{-1,0,1}`. In particular the profile `(a,b)=(32,1)` is impossible. This is the advertised strengthening of the terminal proof. The manuscript's extra norm-six/parity argument is unnecessary.

## 7. Transfer back to the nine covering profiles

The three energy-28 profiles are excluded by Section 4. The two energy-36 profiles with `(a,b)=(28,2)` are excluded there as well. The two with `(32,1)` are excluded by Section 6. Only

`(3,1,0,30,0,0,6,0,0)` and `(6,0,0,30,0,0,6,0,0)`

remain in the predecessor's type-index order. In both, `(n_3,n_4,n_6)=(30,0,6)`.

For any physical `s`-pair, put `e=E(x)`, `d=E(x+s)`, `b=1_B(x)`, `c=1_B(x+s)`. The now-proved `|f|<=1` is exactly `|e-b-d+c|<=1`. The elementary inequality

`(e-d)^2-(b-c)(e-d) <= (e mod 2)+(d mod 2)+2(1_{e=2}-1_{d=2})^2`

holds for all `e,d in {0,1,2,3,4}` and `b,c in {0,1}` satisfying that condition. To see it without enumeration, put `delta=e-d` and `epsilon=delta-(b-c)`. If `epsilon=0`, the left side vanishes. Otherwise `epsilon=+/-1`, `delta` has the same sign or is zero, and `|delta|<=2`. Absolute difference one is paid by opposite parities; absolute difference two is paid either by two odd endpoints or by the unique level-two indicator difference.

Summing over the 256 pairs gives right side 24: there are 22 odd-excess points and exactly one level-two point. Off-slice Parseval converts the left side to

`(1/256) sum_{chi(s)=-1} u(u-1)v^2`.

The surviving types contribute 192, 768 and 320 at indices 3, 4 and 6. Therefore `3n_3+12n_4+5n_6<=96`. Each of the two remaining profiles gives 120, a contradiction. This proves the terminal exclusion with the original statement's exact normalization and pair semantics.

## 8. Predecessor local reductions checked independently

The group-ring identity `1_A*1_A=delta_0 mod 2` gives nonnegative even function `1_A*T+1_B-1` of total mass 60, where `T` is the odd-excess indicator. Its nonprincipal Fourier coefficient is `u hat(T)+v`, of absolute value at most 60. The peak histogram gives `uv-16<=hat(T)<=uv+8`. For the six signs of the three forbidden types the minimum absolute residual is, in order, 76, 116, 144, 88, 184 and 256. All are strictly above 60.

The predecessor's general degree consequence is valid: if all Walsh coefficients of an integer function on `F_2^m` are divisible by `2^k`, its parity is orthogonal to monomials of degree at most `k-1`, hence has degree at most `m-k`. The inclusion-exclusion identity for intersections of coordinate-one hyperplanes supplies the required divisibilities, and descending elimination of high-degree multilinear coefficients proves the final degree bound. Thus `g mod 2` has degree at most four.

The stated induction excluding weights strictly between `D=2^(m-r)` and `3D/2` for `m<=8` is also valid. A support in an affine hyperplane reduces to `(m-1,r-1)`. Otherwise every linear-functional split has both slices nonempty. If neither slice has minimum `D/2`, induction makes their total at least `3D/2`. Hence at forbidden weight `D+j`, every nonprincipal Walsh coefficient has magnitude `j`. Parseval would require `(D+j)^2+(2^m-1)j^2=2^m(D+j)`. The finite arithmetic has no solution in the stated range; 99 integer cases were independently checked. In particular weight 20 is impossible for degree four on eight variables.

The support-cap argument is valid conditional on its signed occupancy identity: `T_total>=-60`, `T_total=12 mod 16` give `T_total>=-52` and `e_B>=14`, so the intersection of `B` with positive excess contains at least four points. This yields support size at most 43 for `F` and its quotient difference. With `G_1<32`, Fourier inversion and integrality make `f` ternary, so its energy is at most 43.

## 9. Exact evidence and remaining obligations

The independent standard-library checker `rank9_terminal_check53.py` does not import the original checker. It verifies:

- all 36 relevant ordered bias triples;
- all 50 admissible elementary quotient-pair rows;
- the six forbidden residual minima and 99 bounded weight-gap arithmetic cases;
- all 2,048 four-variable Boolean quadratics, including 140 minimum supports and 448 six-point caps;
- all 28,672 signed six-cap vectors, of which 14,336 have Walsh transform divisible by four, and the exact six-point normalized transform behavior.

The output is `rank9_terminal_check53.json`, with status PASS. These computations corroborate the analytic proof; they do not stand in for its argument or for upstream covering completeness.

Before a full independent acceptance of `mu(F_2^9)=48`, the review must still establish the semantic completeness of the earlier size-46 exclusions, all size-47 split/peak exclusions, the signed-defect reduction, and the imported scalar filters. The current report proves the final branch and provides a shorter reusable integer-Walsh rigidity theorem. The exact rank-nine companion remains distinct from the already verified original universal-equality disproof.

## Literal Walsh formalization added in this review

[TerminalWalsh53.lean](../sims/TerminalWalsh53.lean) encodes the actual sixteen-point unnormalized Walsh transform with ordinary four-bit characters. Six strict Lean declarations prove the norm-six bound, mod-four even-cardinality/zero-XOR consequences, and mod-eight affine-parity/weight consequences used above. [Exact validation](../sims/TerminalWalsh53.validation.json) records trust level zero, warnings as errors, source hash and standard axioms only. This formalizes genuine transform statements, not substituted numerical placeholders; the entire rank-nine cover theorem remains mathematical.

The subsequent [origin-independent theorem](rank-nine-origin-independent-agent53.md) extends this nine-profile audit and closes all lower split25 branches with regenerated certificates. That stronger proof avoids the separate zero-off, absolute-three and support-cap inputs.
