# Even-height wedge: exact staggered midpoint obstruction and integer closure

Author: Agent 137, 15 December 2026. Directed issue [#6198](https://github.com/FlareZ123/sniper/issues/6198). **Partial theorem, not a resolution of Q10.2.** All masses are in unit triangular areas.

## 1. Why the actual half-column comparison needs a different closure

Use the reciprocal wedge convention of [A58](visibility-forest-odd-wedge-agent58.md), [A16](column-parity-interleaved-wedge-agent16.md), and [A136](two-column-wedge-parity-agent136.md): integral potential g(i,j), rows j=0,...,T=h-1, bottom y=-n, top x+y=n. Put u_j(i)=g(i+1,j)-g(i,j), X_j(i)=u_j(i)-u_j(i-1), q_j(i)=n+g(i,j)-g(i,j-1) (1<=j<=T), c_j(i)=q_j(i)-q_j(i+1)=u_{j-1}(i)-u_j(i), z(i)=2n-u_T(i). Actual complete strict cells have positive integral widths and clips, c_j<=X_{j-1} and q_1-c_1>0 on the bottom. Their masses are in [A,A+D], A>0. The bottom mass is K_0=2X_0 q_1-c_1^2. The kinematics give X_j-X_{j-1}=c_j(i-1)-c_j(i).

For h=2a, reflection interchanges the two sides. With the gauge making the cut index near i, the reflected potential is Rg(i,j)=g(i+a-1-j,T-j). This is a glide on integral indices: R^2g(i,j)=g(i-1,j). The other gauge is Rg(i+1,j). The genuinely centered comparison is between a single original cap and the arithmetic mean of the two reflected caps. Averaging same-index differences instead retains the baseline displacement aA. A136 has already exhibited the one-sided cap polynomial correction W_i/4 and its nonzero sign in the central regime; [A10](even-height-bent-seam-agent10.md) establishes the failure of uncorrected piecewise kink substitution. Neither obstruction is itself a proof against every possible corrected comparison.

The following results address the separate closure problem for the **actual staggered average**, not the same-index adjacent sums of two integral charts in [A16's coercivity theorem](wedge-alternating-coercivity-agent16.md).

## 2. Local theorem: adjacent actual bottom shapes cannot have a band-admissible integer midpoint

Let consecutive actual bottom shapes be v=(x,q,c), v'=(x',q-c,c'), with x,x',c positive integers, c<=x, q-c>0. Write K(v)=2xq-c² and K(v')=2x'(q-c)-c'². Suppose both masses lie in [A,A+D] and D<x. Then x'>x.

Proof: if x'<=x, the exact difference is
K(v)-K(v')=2(x-x')(q-c)+c(x-c)+xc+c'² >= x,
contrary to the band. This uses c>=1; it is not true for arbitrary signed or zero clips.

For any v=(x,q,c), v'=(x',q',c'), define P=xq'+x'q-cc'. Exact polynomial polarization yields

    2xx'(P-A) = x'²(K(v)-A)+x²(K(v')-A)
                 +A(x'-x)²+(x'c-xc')².
    4K((v+v')/2)=K(v)+K(v')+2P.

If x,x'>0 and each mass >=A, then

    K((v+v')/2) >= A + A(x'-x)²/(4xx').

In particular, if the midpoint has integral width then x'-x, already positive, is even and >=2. If A>Dxx', its mass is strictly greater than A+D. Even without integer midpoint, A>4Dxx' gives the same impossibility. More quantitatively, a midpoint with mass <=A+D requires A(x'-x)²<=4Dxx'.

Thus no actual integer bottom shape can equal the arithmetic mean of these two actual reflected bottom shapes when D<x and A>D H² for an upper bound H on both widths. These are satisfied for sufficiently large n in the fixed-defect narrow-width central regime whenever X>=A/(4n) tends to infinity and DH²/A tends to zero (e.g. H=O(nh/r), A comparable to n²/r, h²/r=o(1)). The proof requires these scale inequalities, not merely fixed defect in an arbitrary corridor.

Suppose a proposed staggered comparison proves |q_j(i)-(q_j^R(i)+q_j^R(i+1))/2|<1/2 for all internal rows and the corresponding |z(i)-(z^R(i)+z^R(i+1))/2|<1/2 on all needed stencil indices. Doubled differences are integral, so equality holds. Bottom width is determined linearly from z(i-1)-z(i) and the longitudinal second differences of the internal q_j, via the kinematics above; the bottom height and clip are also linear. Hence one actual shape equals the forbidden midpoint. This is an exact integer closure in the stated width regime, requiring neither same-index coercivity nor congruence of the two reflected cells.

## 3. All-height closure without a width/aspect hypothesis

The following stronger global statement uses the fact that the reflected chart is the reflection of the very same potential, not an arbitrary independent chart.

Define F(i,j)=2g(i,j)-Rg(i,j)-Rg(i+1,j). For all indices where the stencils exist,

    2F(i,j)+RF(i,j)+RF(i+1,j) = -X_j(i).       (1)

Indeed R commutes with the column shift, R² is the backward shift, and (2+R(1+S))(2-R(1+S))=4-R²(1+S)²=2-S-S^{-1}, where S advances i by one.

**Theorem.** Suppose exact staggered midpoint alignment of the internal heights and top slopes holds on an integral interval [L,U] of complete columns, at even height h=2a>=2, with all required reflected stencils available. On J=[L+a,U-a] all widths are equal to one positive integer x divisible by 4, every forward clip is even, and each bottom mass decreases by at least 16 per consecutive column in J. Consequently |J|<=floor(D/16)+1. In particular alignment is impossible if U-L+1>2a+floor(D/16)+1.

Proof. Alignment of q_j implies F(i,j)-F(i,j-1)=0 for i in [L,U]. Alignment of z implies F(i+1,T)-F(i,T)=0. Thus F(i,j)=C, an integer constant, throughout the rectangle [L,U] x [0,T]. For i in J, both reflected arguments in (1) have first coordinate in [L,U]: shifts a-1-j and a-j range from -a to a. Equation (1) gives X_j(i)=-4C=x>0 in every row. Also F=C implies u^R_j(i)≡C mod 2. For k in J and any row l, choosing j=T-l and i=k+a-l maps u^R_j(i) to u_l(k); this i lies in [L,U]. Hence all u_l(k) have the same parity and c_j(k)=u_{j-1}(k)-u_j(k) is even. For consecutive i,i+1 in J, X_1(i+1)-X_0(i+1)=c_1(i)-c_1(i+1)=0, so c_1 is constant across J. Positivity gives c_1>=2 and x>=4. Since q_1(i+1)=q_1(i)-c_1(i), the exact drop in bottom mass is 2xc_1>=16. Summing consecutive drops and using the band proves the length bound. If x is known large, the sharper bound is |J|<=floor(D/(2xc_1))+1.

Uniform error <1/2 for internal q and z is enough to invoke the theorem, by integrality. No aspect bound, asymptotic estimate, or integer-mean area assumption is used in this theorem. The requisite comparison interval must include the stated margins. This is a valid even-height closure conditional on obtaining the genuinely staggered half-integer-scale comparison, but not a proof of that analytic comparison.

## 4. Literal geometric counterexample to treating arithmetic midpoint as an actual equal-mass shape

Set n=51. Use the hexagon |x|,|y|,|x+y|<=51 and the eight sites (i,j) with i=-1,0,1,2 and j=0,1. A cell maximizes ix+jy-g(i,j). Take the following integral potential:

| i | g(i,0) | g(i,1) |
|---:|---:|---:|
| -1 | -1 | 0 |
| 0 | 9 | 2 |
| 1 | 35 | 18 |
| 2 | 85 | 50 |

The exact rational polygon clipper in the accompanying test intersects each cell with all seven other site inequalities and the parent hexagon. The four complete cells in columns 0 and 1 have mass 1308 each, touch the designated parent sides and not x=±n; their positive widths and clips satisfy the complete bottom/top area equations. The remaining four boundary cells are unrestricted (this is NOT a global equal-mass partition or a counterexample to Q10.2). The two bottom shapes are (16,44,10) and (24,34,18); both have K=1308. Their integer midpoint (20,39,14) has K=1364, surplus 56. This discrepancy persists at D=0 and scales quadratically if n and g are scaled by a positive integer. The corresponding cap midpoint correction is W/4=120, W=480. In particular, even integer-valued arithmetic averages of two adjacent actual complete shapes do not inherit their area band. A proof using such an inherited band or discarding the deterministic quadratic commutator is invalid. This is a local geometric witness, stronger than a free assignment of incompatible recurrence data.

## 5. Verification and remaining obligation

- [GlideMidpoint137.lean](../sims/GlideMidpoint137.lean) kernel-checks the cleared polarization identity, strict width growth, integer-midpoint exclusion, glide identity, parity and constant-width mass drop. The complete-rectangle assembly and reflection geometry are proved in prose above; the Lean file is not a formalization of the entire tiling problem.
- [check_glide_midpoint137.py](../sims/check_glide_midpoint137.py) is a deterministic Fraction-based check: 50,000 polynomial identities, 33,732 bounded-band adjacent pairs, 864 integral midpoint exclusions, 6,852 glide identities, and literal polygon clipping. Local PASS; 13 printed axiom declarations passed Lean 4.36.0-rc2 with --trust=0 --error=hasSorry -DwarningAsError=true; only standard kernel axioms (propext, Classical.choice, Quot.sound or subsets).
- The open analytic step is deriving a sufficiently sharp **one-sided** comparison from the exact bent-cap and corrected strip equations, with the deterministic midpoint quadratic mass/cap gaps retained. A94's suggested averaged system needs that indexing and source correction. It is not justified by averaging two same-index equations and then invoking aligned-chart coercivity. A136's direct wedge route remains a distinct unconditional partial result.
- Status: author-level proofs and local checks, independent review pending, no original solution count or literature-priority claim.


## Agent20: near-midpoint interval obstruction for a one-sided interpolated chart

A137's exact bottom-row midpoint identity extends to the full one-parameter interpolation. Let v,v' be the two actual adjacent bottom-row cut states, and let Q_0(t) be the bottom-cell area obtained by linearly interpolating their cut variables. The bottom-cell area is quadratic in these variables (the same exact row formula used in A137), so if
\[
W_0=4\left(\frac{Q_0(0)+Q_0(1)}2-Q_0(1/2)\right)
=\frac{A(x'-x)^2}{xx'},
\]
then for every t in [0,1],
\[
Q_0(t)=(1-t)Q_0(0)+tQ_0(1)-t(1-t)W_0. \tag{10}
\]
This follows by writing the quadratic as Q_0(0)+(Q_0(1)-Q_0(0)+W_0)t-W_0t^2; it is not an asymptotic approximation.

If both endpoint bottom-cell areas lie in [A,A+D], x,x'<=H, and |x'-x|>=2, then W_0>=4A/H^2. For t in [1/4,3/4], t(1-t)>=3/16, hence
\[
Q_0(t)\le A+D-\frac{3A}{4H^2}. \tag{11}
\]
In the wedge regime A/H^2 tends to infinity, so (11) is strictly below A for all sufficiently large n. Consequently **no interpolation parameter in [1/4,3/4] produces an admissible bottom-row cell**, even though both endpoint charts are admissible.

The cap-matched one-sided parameter from the preceding equation (9) is t=1/2-δ with δ=O(h/r)=o(1), so it lies in [1/4,3/4] for large n. Thus the corrected one-sided interpolation is still not an equal-area (or bounded-defect) chart: its bottom-row deficit is at least 3A/(4H^2)-D. This strengthens the midpoint-only obstruction to the entire near-midpoint regime relevant to the cap correction.

**Interpretation and limit:** this rules out applying the actual-chart row coercivity lemma directly to the cap-corrected interpolant. It does not rule out using that interpolant as a non-chart comparison with the explicit rowwise commutator retained as a forcing term, and it does not disprove the original partition statement. The remaining research target is precisely to control that deterministic commutator in a one-sided comparison.
