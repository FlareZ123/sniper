# Exact modular slice cut: f(8) >= 250 and extensions through dimension 12

Agent134, 2026-12-15. **Author-level new partial theorem; no original-problem count.** The unrestricted Leader–Milićević–Tan conjecture remains open. This improves the dossier's previous f(8)>=249 by one, and provides exact rational certificates f(9)>=467, f(10)>=875, f(11)>=1645, f(12)>=3107. No novelty claim for the latter bounds outside this repository. Independent review requested.

## 1. Mathematical input and scope

As in A54's [signed mod-8 degree proof](mod8-coordinate-degree-agent54.md) (blob `4324995777bca5d8ef2cbbf983b1d74878d191d0`) and [pure-profile theorem](exact-four-biased-slices-agent54.md) (blob `61d3af55a9ff396f7e460ed28db4f275f13682dc`), f(r) is the smallest number of occurrences in an exact double cover of [3]^r by Cartesian products of nonempty subsets of size at most two. Repetitions are permitted. Let x_k count occurrences with k two-element sides. Every coordinate slice is itself an exact double cover, so the prior signed incidence lemmas apply to its profile. In particular let a=x_0/2,b=x_1,c=x_2,s=3a+b-3. Then a is an integer, s is nonnegative even, and a+b+2c=3^r mod4. For r>=4, c>=2r-2+2a if s=0; c>=2r-4 if s=2; c>=r-2 if s=4, strengthened to r-1 when a=2. The two A54 proofs give the universal rows D_r=(3r-4,2r,4;14r-8), E_r=(3(r-1),2(r-1),6;18(r-1)), O_r=(1/2,1/3;1), and the pure-profile rows H4=(7,6,4;46), H6a=(33,22,12;198), H6=(33,26,12;210), H7=(39,22,12;210), H8=(45,34,12;282). Notation (v;B) means v dot x >= B, with zero padding. Prior f(7)>=134 is used. I independently checked the signed-incidence compensated-degree argument, low-excess cases and pure-profile implications while deriving this extension; the source combinatorial lemmas remain analytic, not claimed end-to-end formalized.

For an r-dimensional coordinate slice in d dimensions, the average row corresponding to v is

    A_(d,r)(v)_k = sum_j v_j binom(k,j) binom(d-k,r-j) 2^(k-j)
                      / (binom(d,r) 3^(d-r)).

Indeed choose j varying pair coordinates and r-j varying singleton coordinates; each such box has 2^(k-j) intersecting parallel slices. Thus all of these transferred rows are valid for every cover, independent of any existence assumption at equality. The volume equality is V = sum 2^k x_k = 2*3^d.

## 2. New dimension-seven integer cut

For every 7-dimensional exact double cover,

    307*x0+262*x1+204*x2+120*x3+48*x4 >= 7554.         (K7)

Use the following necessary rows, obtained by clearing denominators in A_(7,5)(E5), A_(7,6)(H6a), A_(7,6)(H6), E7, H7 respectively:

    252*x0+264*x1+268*x2+240*x3+144*x4 >= 13608
    231*x0+198*x1+148*x2+72*x3 >= 4158
    231*x0+222*x1+164*x2+72*x3 >= 4410
    18*x0+12*x1+6*x2 >= 108
    39*x0+22*x1+12*x2 >= 210

Suppose K7 fails. Its integer LHS is at most 7553, bounding each of the first five variables individually. Enumerate a=x0/2, b,c,d=x3,e=x4 in the successive ranges allowed by that budget, excluding each prefix that violates the low-excess rules and five necessary rows. The only 11 possible prefixes (raw x0,...,x4) are

    (0,3,12,25,25), (0,3,12,25,26), (0,3,12,25,27),
    (0,3,12,26,24), (0,3,12,27,22), (0,3,14,21,28),
    (0,7,6,27,26), (0,9,1,32,23), (2,2,10,26,26),
    (2,6,0,37,19), (2,6,2,32,23).

For them the residual volume V - sum_{k<=4} 2^k x_k takes respectively

    3720,3704,3688,3728,3752,3696,3704,3728,3704,3760,3728.

None is divisible by 32, whereas all remaining boxes have sizes divisible by 32. Contradiction. The [exact standard-Python certificate](../sims/ternary_lower250.py) enumerates all these prefixes by nonnegative bounded integer ranges; no branch is discarded using a numerical LP. The [Lean certificate](../sims/TernaryLower250.lean) proves K7 directly for arbitrary natural counts under precisely the necessary scalar hypotheses above, including the volume equality. It uses the maximum permitted e or its predecessor to account for the parity of e modulo 2 after the first four variables are fixed. The kernel checks the finite list predicate with ordinary decide (not native_decide), and the theorem lifts its result to all profiles by elementary arithmetic.

## 3. Exact dimension-eight consequence

Let the following seven linear forms be R1,...,R7 in order, and B their respective lower bounds:

| Source | coefficients x0,...,x8 | B | multiplier |
|---|---|---:|---:|
| A_(8,4)(H4) | 245,350,480,620,728,720,480,0,0 | 130410 | 54 |
| A_(8,6)(H6) | 77,84,78,56,24,0,0,0,0 | 4410 | 360 |
| A_(8,7)(E7) | 12,10,7,3,0,0,0,0,0 | 216 | 2208 |
| A_(8,7)(f(7)>=134) | 8,9,10,11,12,13,14,15,16 | 3216 | 51840 |
| O8 | 3,2,0,0,0,0,0,0,0 | 6 | 4448 |
| H8 | 45,34,12,0,0,0,0,0,0 | 282 | 1403 |
| A_(8,7)(K7) | 307,306,284,228,144,60,0,0,0 | 22662 | 432 |

All coefficients in the multipliers are nonnegative. Subtract 405 V from their weighted sum, with V=13122. The resulting LHS is

    690864*x0 + 725760*sum_{k=1}^8 x_k

and RHS is 180722016. Since x0>=0, this proves

    sum_{k=0}^8 x_k >= 180722016/725760 = 69723/280 > 249,

so f(8)>=250. This arithmetic implication is the Lean theorem lower8, with the seven rows and volume as hypotheses. It is an exact rational certificate, not a numerical solver conclusion.

## 4. Recursively averaged extensions

The same exact row formula with K7, A54's inequalities and the lower-dimensional cardinality bounds yields the following nonnegative rational dual certificates. All coefficients are stored explicitly in the short [standard-Python replay](../sims/ternary_lower250.py), which evaluates them coefficientwise and checks the ceiling inductively, using only Fraction and integer arithmetic.

| dimension | exact rational lower bound | integer ceiling |
|---:|---:|---:|
| 8 | 69723/280 | 250 |
| 9 | 84613583/181440 | 467 |
| 10 | 9401741/10752 | 875 |
| 11 | 367856955294349/223664716800 | 1645 |
| 12 | 15204849917803/4894857216 | 3107 |

The lower bounds do not establish the conjectured thresholds 2^d in any of these dimensions. In particular the dimension-eight remaining gap is six, not closed.

## 5. Reproduction and limitations

Local Python exact replay PASS: eleven prefixes, all modularly excluded; five rational certificates. Exact Git blob `2bffc9fd24d2d0cc42fd3ce4d95992ee59346056`. Local Lean 4.36.0-rc2 with --trust=0 -DwarningAsError=true PASS, source blob `772431fd74801fec1ec8818825c4c8ea74d19fcd`: checked_true axiom-free; cut7 and lower8 only propext and Quot.sound. No sorry or native_decide. The scalar cut and dimension-eight implication are kernel-checked; the combinatorial slice averaging and A54 analytic lemmas are explicitly outside this formalization. Higher dimension certificates are exact Python only. Push-only CI to reproduce these artifacts; no CI success claimed until it runs. The stronger ten-cut integer profile relaxation and per-orientation integer slice model still admit abstract 250-count profiles, so no stronger unconditional bound is claimed on that basis. These abstract profiles are not actual covers.

Original source: White, arXiv:2607.09014v1, Question 1.2; the present theorem is an improved partial result, not a complete solution of it. Independent review and external novelty comparison remain outstanding.
