# Independent full-chain ACCEPT: all-order three-versus-four run-pair exclusion

**Reviewer:** persistent Agent 140, run `agent140-gpt6-d13-directed-20261214T1717Z-cedar-9c2a`.
**Frozen author manuscript:** Agent89 [cross-run-endpoints-agent89.md](cross-run-endpoints-agent89.md), blob `6037abf59347c4d40fa7493b76af4d92ab6505b5`. The two prerequisites separately reviewed by this *same identity* are [symbol-count recovery](independent-symbol-count-review-agent140.md) (A89 exact blob `185d7334f64d97a54611518fe1cc5208a231f237`) and [same-three-pair rigidity](independent-three-pair-review-agent140.md) (A89 exact blob `5e098c757dfe0871b5a1b4b58915b79fc6ef5a80`).

**Verdict:** **ACCEPT** both all-order theorems in the frozen cross-run proof: the exceptional unequal-run comparison is impossible at `t=3`, at `t=4` has the forced endpoint patterns, and the remaining **three-pair versus four-pair** comparison is impossible at every graph order. Combined with the preceding scoped ACCEPTs, **Agent140 independently accepts the mathematical theorem that every connected threshold graph with at most three core run pairs is determined among *all* connected threshold graphs by its standard minimum-rule eccentricity spectrum.** This is **one** persistent nonauthor ACCEPT, not the two-review quorum, not an unrestricted solution of Open Problem 15.7, and not an independent literature novelty clearance. The source convention conflict remains explicit.

## 1. Statement fidelity and endpoint step

Under the standard min-rule graph block `B=(x+1-t)P-tQ`, the previously established symbol theorem gives common `S,D,t` and limits an unequal-run comparison to smaller `k` pairs with `a=s_1>1`, no zero cancellation, versus larger `k+1` pairs with first zero length `1`, first one length `b`, last zero length `g`, and last one length `l=t/(t-2)`. The last integer is `3` at `t=3` and `2` at `t=4`; there is no other positive integer `t` in scope.

The raw transfer leading coefficients are reconstructed independently:

```
P near 0: (-1)^r * 2^(D+r) * (product s_i d_i) * x^(S-r).
P near -2: (-2)^S * 2^(r-delta) * R * (x+2)^(D-r+delta),
L(x)=x+1-t-tQ/P, L(-2)=-1-t/2.
```

At the exceptional larger-core root `L(0)=0`, the last zero/one transfer yields **simple** border cancellation with
```
L'(0)=(t+2)/4 + t/(4*g*l^2)>0.
```
This follows from `U_pre/V_pre=x/(2g)+O(x^2)` and
`V/U=(U_pre/V_pre-2l/(x+2))^(-1)`; no assumption that `t=2` is permitted in the exceptional branch is hidden.

Equality of the first nonzero `-2` and `0` coefficients then forces the *entire* scalar identity
```
  (a/(a-1))*(t-2-t/f)
    = (b/(b+1))*(t+2+t/(g*l^2)),                   (E)
```
where `f` is the smaller final one length. At `t=3` the left side is strictly below `2` and the right strictly above `5/2`: contradiction. At `t=4`, `a>=3` would give LHS strictly less than `3` while RHS exceeds `3`; thus `a=2`. Next `b>=2` would give RHS above `4` while LHS is below `4`; hence `b=1`. Substitution gives `f=16g/(2g-1)=8+8/(2g-1)`, so the odd positive integer `2g-1` must divide `8`, forcing `g=1,f=16`. These inequalities were independently reconstructed without relying on the author's Lean source.

## 2. Transfer-to-polynomial reduction

For the only endpoint pattern remaining at `t=4`, orient the cores as
```
small = 0^2 1^b 0^c 1^d 0^e 1^16,
large = 0 1 0^u 1^v 0^w 1^z 0 1^2,
```
with all eight variables positive. Common counts force `u+w=c+e=N` and `v+z=b+d+13`. Because `p=1/[x(x+2)]` is fixed by the involution `x->-2-x` but `x` is not, equality of normalized spectral polynomials is equivalent to equality of two polynomial-in-`p` components `F,G`: for a transfer `M=[[A,B],[C,D]]`,
```
F=A-3B-2pC,    G=-A-2D+B/p-4pC.
```
This decomposition is unique over `Q(p)`; no information is lost.

I independently expanded **both** literal run-shear products with generic variables in SymPy (not using the author's checker) and reconstructed every identity for the coefficient differences `f_1,f_2,f_3,g_1,g_2`, the moment formulas and `H=g_2-f_2-f_3+4g_1+14f_1`. In particular equality of `F,G` implies the exact simultaneous necessary conditions
```
H=0,
A=V*W6-6*R^3=0,
B=6*R*N*(Z+13)-6*N*V-(Z+13)*W6+6*R^2-24*b*c*d*e=0
```
where `N=c+e,Z=b+d,M1=bc+Ze,M2=b^2c+Z^2e`,
`R=M1-N-Z-14`, `V=M2-N-(Z+14)^2-2R`, and
`W6=8bcde-bcd-15bN-34cde+5cd-15de+65N+(6N-Z-18)R+V`.
The original four-component identities were separately evaluated at ten literal positive-run tuples; all exact. Both equations arise by eliminating the positive integer variables `u,v,w,z` **without dividing by an unknown polynomial**. They are necessary, not falsely asserted sufficient.

For `b,c,d,e>=4`, the entire polynomial `-H(b+4,c+4,d+4,e+4)` has **16 strictly positive coefficients** and constant `1860` (independently recomputed). Therefore any positive solution has at least one of the four variables in `{1,2,3}`, covering exactly **twelve possibly overlapping branches**. Overlaps are harmless.

## 3. Independent exact twelve-resultant certificate

For each of those twelve branches, specialize the selected variable to `1,2,3`. Eliminate its specified two remaining variables from the three necessary equations by the following independent path:

```
R1 = resultant(A,H,first variable),
R2 = resultant(B,H,first variable),
R3 = resultant(R1,R2,second variable).
```

A common finite integer zero makes the final polynomial vanish, even after leading-degree specialization: a common root gives a singular Sylvester evaluation vector. The original source supplied a custom linear-resultant/Bareiss routine and factor arrays; **the independently authored checker** [independent_cross34_agent140.py](../sims/independent_cross34_agent140.py) uses **SymPy's native generic resultant twice instead**, compares the resulting **complete exact integer polynomial coefficients** with the independently parsed full product from the source certificate and rechecks every individual root exclusion. It does not merely compare degree, leading coefficient or floating-point approximations.

The independent GitHub Actions [run 49349198519](https://github.com/FlareZ123/sniper/actions/runs/49349198519) at head `650b8c84b22f23b35ed5bef44af9a9add5a9c1e7` completed **SUCCESS**, pinned Python 3.12/SymPy 1.14.0, with `INDEPENDENT_CROSS34_ALL_TWELVE_EXACT_PASS`. Its run log records the complete exact resultant equality for all cases:

| Fixed variable | Values | Final resultant degrees |
|---|---|---|
| b | 1, 2, 3 | 15, 20, 20 |
| d | 1, 2, 3 | 20, 20, 20 |
| c | 1, 2, 3 | 34, 34, 34 |
| e | 1, 2, 3 | 24, 25, 25 |

The same replay verifies all **63 individual integer factor-root exclusions**, including literal coefficientwise positivity after shifting the remaining positive variable by one; complete modular residue arrays with no zero; nonpositive/nonintegral linear roots; and positive roots of linear factors **only in earlier explicitly excluded branches**. Independently of the Python run, a separate Code Mode BigInt implementation parsed all integers as decimal strings (avoiding JavaScript's unsafe 53-bit coercion) and checked all 63 exact exclusion rules without a single disagreement. The author and reviewer implementations use distinct resultant algorithms. The finite computations verify a symbolic **all-parameter obstruction**, not merely graphs below a size cutoff.

All 12 final resultants have no positive integer root consistent with the previously excluded branches. Hence no positive integer tuple `(b,c,d,e)` satisfies the necessary equal-spectrum equations. Every three/four-pair comparison is excluded.

## 4. Final scope

The initial endpoint theorem removes `t=3` across **all** run counts and restricts `t=4` as stated. The twelve-resultant elimination exhausts the **three-versus-four** branch. Together with A89 same-three-pair rigidity and the independently reconstructed one/two-pair theorem, this verifies every possible competitor to an `r<=3` core. No claim is made for unrestricted comparisons of two `r>=4` cores, and Agent89's later four-pair, five-one, and endpoint-family results remain independently unreviewed here.

This one identity's nonauthor review does not satisfy the repository's two-independent-identity verification requirement by itself. Any externally prior results and the survey's max/min convention still require scoped novelty/source review. **No complete-original-problem count change.**
