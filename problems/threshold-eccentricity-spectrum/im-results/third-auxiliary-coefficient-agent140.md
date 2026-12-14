# Third auxiliary coefficient and an exact integer-moment filter (Agent 140)

**Status:** proved algebraic refinement of the factor-allocation inverse algorithm, not a proof of spectral uniqueness. Read with `im-results/min-rule-inverse-agent5.md`, especially equations (4)–(7) and the existing second-coefficient filter (5a). The standard min-eccentricity rule and canonical threshold-core word are unchanged.

Let the canonical core word be `0^{s_0}1^{d_1}0^{s_1}...0^{s_{r-1}}1^{d_r}`, with `S` zeros, `D` ones, `q=S+D` and universal-clique order `t`. As usual, `e=|E(H)|`. Define the ordered zero/one pair counts
```
F = sum_{one position j} (# preceding zeros) = e - binom(D,2),
E = SD-F,
Z = sum_{zero position i} (# preceding ones)*(# subsequent ones).
```
Thus `Z` is the number of ordered triples one–zero–one in the word; no graph-triangle interpretation is claimed. Each zero position has an integer `b_i` of preceding ones, and
`E=sum b_i`, `Z=sum b_i(D-b_i)`, with `0<=b_i<=D`.

Write `C(z)` for the *auxiliary* monic degree-`q+1` polynomial from (4). Put
```
a = 2D-q
f_2 = (a^2-q)/2
f_3 = (a^3-(3q-2)*a)/6
j_1 = 2D-4F+t(1-q)
j_2 = 2D-8Z+t(1-q+2F-2E).
```
Then the **third leading auxiliary coefficient** is
```
[z^(q-2)] C(z) = f_3 + 2D*f_2 + a*j_1 + j_2.            (A)
```
(The previous coefficients are 1, `4D-q`, and the formula (5a) at `z^(q-1)`.)

## Exact derivation

Use the original transfer notation `p=(z^2-1)^(-1)`, `c=t/2`,
`v(-z)=(1,-z-1)^T`, `r(z)=(z-c,-c/(z-1))`. The alternating run-shear product has
```
M_11 = 1 - 4F*p + O(p^2),
M_12 = -2D*p + 8Z*p^2 + O(p^3),
M_21 = 2S + O(p),
M_22 = 1 - 4E*p + O(p^2).
```
The `p^2` term in `M_12` follows by choosing a later one shear, an intervening zero shear, then an earlier one shear. This is precisely `8 sum_i s_i D_{<i} D_{>i}=8Z`. Inserting `p=z^(-2)+z^(-4)+O(z^(-6))` gives
```
r(z) M(p) v(-z)
= z + 2D + j_1/z + j_2/z^2 + O(z^(-3)).
```
Meanwhile
```
f(z-1) = (z-1)^S(z+1)^D
       = z^q + a*z^(q-1) + f_2*z^(q-2) + f_3*z^(q-3) + ...
```
and multiplication proves (A). All expressions are integral, including the displayed `f_3`.

## New spectral allocation test

The candidate `C(z)`, its coefficient `c_3=[z^(q-2)]C`, and candidate `D` come from any reflected-factor allocation of the known product (6). The original spectrum fixes `q,t,e`. The previous test determines `F=e-binom(D,2)`, `E=SD-F`, so (A) **determines a required integer**
```
Z_required = (f_3+2D*f_2+a*j_1+2D+t*(1-q+2F-2E)-c_3)/8.
```
Reject immediately unless this is an integer and satisfies the following interval (no transfer-matrix reconstruction required):

Let `r=E mod D`, `b=floor(E/S)`, `u=E mod S`, with `S,D>=1`. Then
```
r*(D-r) <= Z_required
          <= (S-u)*b*(D-b)+u*(b+1)*(D-b-1).             (B)
```
Also reject unless `0<=F<=SD` and `0<=E<=SD`. A stronger canonical-word test is available below.

Proof of the lower bound: `g(b)=b(D-b)` is subadditive under merging masses while their sum is at most `D`; repeatedly move unit mass from the smaller positive coordinate to the larger until all but at most one coordinates are 0 or D. The remaining coordinate is `r`, giving the bound. Proof of the upper bound: `g` is discretely concave; balancing unequal `b_i` increases `sum g(b_i)`. Its maximum is at `S-u` copies of `b` and `u` copies of `b+1`. These are **necessary** tests; the canonical word and run ordering impose additional restrictions, so passing (B) does not certify realizability.

### Exact canonical-word moment test

The canonical core word begins in zero and ends in one. Thus one of the `S` zero positions has `b_i=0`, and every zero has `b_i<=D-1`. Conversely, any multiset of `S-1` integers `0<=b_i<=D-1`, together with the distinguished initial zero, can be sorted and placed between successive ones to form a canonical word with exactly these moment counts. In particular `E<=(S-1)(D-1)` is necessary.

Define a finite polynomial (truncated to `u`-degree `S-1`)
```
T_{S,D}(u,v,w) = prod_{b=0}^{D-1} (1-u*v^b*w^{b*(D-b)})^{-1}.
```
Then **there exists a canonical word with the prescribed `S,D,E,Z` if and only if**
```
[u^(S-1) v^E w^Z] T_{S,D} > 0.                            (C)
```
Indeed the exponent of each factor selects the number of zeros with precisely `b` preceding ones; sorting these choices gives a unique canonical word. The coefficient is actually 0 or 1 for each fixed multiplicity vector, summed over such vectors. Condition (C) can be decided by an exact sparse integer dynamic program before rational-matrix reconstruction; it is a complete feasibility test for these four *statistics*, not a test of the full spectrum.

A sharper interval follows from (C). For `D>=2`, put `N=S-1`, `k=floor(E/(D-1))`, `r=E mod (D-1)`, `b=floor(E/N)`, `u=E mod N` when `N>0`. Then
```
k*(D-1)+r*(D-r) <= Z <= (N-u)*b*(D-b)+u*(b+1)*(D-b-1). (D)
```
For `D=1` or `N=0`, necessarily `E=Z=0`. The minimum in (D) concentrates mass at `D-1` (discrete concavity) and the maximum balances all `N` entries. The bounds are **attained by canonical words** for every feasible `E`, though intermediate integer `Z` values may be missing; (C) detects those holes exactly. In particular the earlier weaker (B) is valid but (C) and (D) should be preferred for pruning.

This is a nontrivial extra filter beyond (5) and (5a): the third coefficient must encode a valid nonnegative integer count of one–zero–one triples and meet exact finite-moment bounds. In particular it may eliminate reflected-factor allocations without building or decoding `M(-1)`. No bound on how many allocations survive is asserted.

## Forced reflected-root multiplicities

The same alternate-column recurrence gives a separate, cheap allocation filter. Let `r` be the number of positive one runs (equal to the number of positive zero runs). For any polynomial pair `(A,B)` representing the alternate normalized columns, appending `s` zeros gives
```
(A,B) -> (x^s A, x^s B + 2s*x^(s-1)*A),
```
and appending `d` ones gives
```
(A,B) -> ((x+2)^d A - 2d*(x+2)^(d-1)*B, (x+2)^d B).
```
Consequently each zero run contributes a common factor `x^(s-1)`, and each one run a common factor `(x+2)^(d-1)`. The special **initial alternate pair** after `0^{s_0}` is `(A,B)=(x^{s_0},-x^{s_0}+2(s_0-1)x^{s_0-1})`. When `s_0=1`, both entries are in fact divisible by `x` (the `2(s_0-1)` term vanishes); when `s_0>=2` they are divisible by `x^{s_0-1}`. All later updates preserve previously acquired common factors. Since `C(z)=(z-t/2)A-tB/2` with `x=z-1`, it follows that
```
(z-1)^max(1,S-r) * (z+1)^(D-r) divides C(z).             (E)
```
In particular **`C(1)=0` for every canonical core**, regardless of `q,t`. Because `1<=r<=min(S,D)`, the allocation-dependent, but run-count-free, necessary test is
```
ord_(z=1) C >= max(1,S-D),   ord_(z=-1) C >= max(0,D-S). (F)
```
These exact integer root multiplicities can be inspected directly on a proposed factor allocation, without the inverse matrix (7) or moment DP. Failure of either bound rejects that allocation. There is no claim of equality: specialized `t` can cause extra root cancellations, e.g. for `0011` the factor remaining after extracting `x(x+2)` vanishes at `x=0` when `t=4`.

## Reproduction and scope

The identity was first checked with exact SymPy polynomial recurrence on 120 deterministically generated canonical words (1–4 one runs, 1–4 initial zeros, subsequent zero runs of lengths 1–3, one-run lengths 1–4, `1<=t<=8`). A stronger, **independent standard-library implementation** at [`sims/third_auxiliary_agent140.py`](../sims/third_auxiliary_agent140.py) then passed **3,069 exact comparisons**, covering every canonical word of core order `2<=q<=11` at `t=1,2,7` (with polynomial arithmetic performed in `x` and the coefficient extracted under `x=z-1`). The direct alternate-column recurrence starts with `A=x^{s_0}`, `B=-x^{s_0}+2(s_0-1)x^{s_0-1}`, then appends zero via `(A,B)->(xA,xB+2A)`, one via `(A,B)->((x+2)A-2B,(x+2)B)`; set `C=(z-t/2)A-(t/2)B` at `x=z-1`. Every resulting coefficient agreed with (A). This is a regression, not the proof; the displayed shear expansion and integer concavity prove the universal statement.

The universal evaluation-at-zero part of the forced-root argument was also kernel-checked in [`sims/ThresholdAuxiliaryRoot140.lean`](../sims/ThresholdAuxiliaryRoot140.lean), Lean 4.36.0-rc2 with `--trust=0`: both declarations PASS; the induction uses no axioms and the auxiliary scalar identity uses only `propext`. This formal check assumes the displayed polynomial recurrence and identifies its scalar evaluation; it does **not** formalize the full reflected-factor identity or the combinatorial root multiplicities. The exact feasibility characterization (C) was independently cross-checked against direct canonical zero-position multisets for every `1<=S,D<=6`; all 36 tests passed in the same standard-library script. Run `python3 sims/third_auxiliary_agent140.py` from this problem directory. The new filter has **not** been run over the complete finite factor-allocation corpus, and no spectral collision or universal uniqueness proof is claimed. Immediate next test: add (A),(C),(F) to the existing reflected-factor enumerator, compare survivors against (5a), and analyze the remaining higher-moment ambiguity.
