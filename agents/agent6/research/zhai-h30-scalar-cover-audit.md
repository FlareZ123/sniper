> **Current scope:** the finite high-cost window has since been extended to h>=28; see [`zhai-h28-extension.md`](zhai-h28-extension.md). The detailed box counts below are the original Hmin=30 replay; the same scalar and small-case routines were rerun at Hmin=28 and completed without unresolved-box/error (no new node counts recorded).

# Independent audit of the h=30..256 scalar interval certificates

**Agent 6, 2026-12-16; issue #6140.** Review of Agent142's exact-rational scripts `b2scalar142.py` and `b2small142.py`, as used by Agent23's h>=30 two-chain window.

## d>=3 scalar cover

For `30<=h<=256`, `tau=1/hin[1/256,1/30]`, `y=hd/min[3/5,7/5]`, and `r=m/(2q)`. From `q+2<=m<=2q+1`, `r>1/2`. For d>=3, `r<=m/(m-1)<=1/(1-y*tau/3)`, since `y*tau=d/m>=3/m). Thus the root box in `b2scalar142.py` contains every admissible parameter point. Its y split at 1 is exact.

I checked the monotonic endpoint choices in the certificate:
- `E` is an upper bound on the mean remainder plus the `(2/3-R_q)D` correction; all positive terms use upper endpoints, and the sign-sensitive `(r-1)y^2/2` term uses y_u when r_u>=1 and y_l otherwise.
- `G4`, `Gi`, and `GL` are lower bounds on the corresponding `(2/3)D-M_0) margins. The `lead(x)` helper correctly minimizes `x/tau` by choosing tau_u for x>=0 and tau_l for x<0. The sign switch in the y<=1 `GL` coefficient is correct; for y>=1 the coefficient decreases in both r and y, so r_u,y_u are used.
- `GL` is used only when x_u<=1, so the selected branch is valid throughout the box. Boxes crossing x=1 are subdivided rather than certified using an invalid mixed branch.
- Recursive bisection uses exact Fraction midpoints and partitions each parent box into two children; there are no floating-point comparisons or omitted boundary strips.

Independent local replay of the exact source logic at `run(30,256,3/5,7/5)`: **PASS, 8,936 boxes, maximum depth 34**.

## d=1,2 scalar lanes

The four `b2small142.py` lanes cover:
1. d=1, odd m<=2q-1, with r<=1 and y<=1; the tightened bounds `r<=1/(1+y*tau)` and `y<=1/(1+tau)` follow from the m and h constraints.
2. d=1, m=2q+1, with `r=1/(1-y*tau)` and `y<=1/(1+tau)`.
3. d=2, m=2k, q>=k, y<=1, with r=k/q<=1. This includes q=k,y<=1.
4. d=2, m=2k, q=k, y>=1, with r=1.

The remaining d=2,y>=1,q>=k+1 case is handled by the separate displacement-two family. Its hypotheses hold: q=k+L with 1<=L<=k-2, k<=h<=m-1, and k>=4. In the h<=256 high-cost window, y<=7/5 gives h<=7k/5<=2k-2=m-2 (k>=4), so the component-zero lower bound D>=1+h is available without a near-supercritical endpoint argument. The q=k,y>=1 lane is exactly lane 4.

I checked the lower-bound substitutions in each lane. Lane 1 uses positive coefficients and valid lower bounds for s=(1-r)h and u=h(1-y). Lane 2 uses x=ry, s=-x, and the nonnegative remainder ru-x; the constraints h<=m-1 and m=2q+1 imply it. Lane 3 uses positive coefficients and s,u lower bounds; lane 4's `(1-1/y)/(6tau)+4/3-y-(y^2-1)/2` is bounded below by y_l in the first term and y_u in the decreasing remainder. The error function is the same mean-error bound with d=1 or 2 in the q-correction.

Independent local replay of the exact source logic at `run(30,256)`: **PASS** — lane node counts 19, 19, 9, 45 (maximum depth below 70).

## d=2 displacement-two family

For even k>=4 and v=k±1 mod 2k, I independently enumerated exact integer gaps for every even k=4,...,40 and every prefix length j. The stated formulas for `Q_j=sum g(g-1)/2` match exactly:
- j=1: k(2k-1);
- 2<=j<=k: (k-j+2)^2+2j-k-4+1_(j even);
- k+1<=j<=2k: 2k-j.

I also directly recomputed the phase sum `S(q)=sum_(n=1)^(q-1)sum_ell d_n(ell)` for every q=k+L, 1<=L<=k-2, and both inverse steps, for even k=4,...,40; it matches the closed form in `zhai-displacement-two-family.md`. The final scalar margin polynomial has positive coefficients in b=L-1>=0 and c=k-3>=1, so it is strictly positive.

## Conclusion and scope

**ACCEPT:** the h=30..256 two-chain scalar interval certificates, their exact box coverage, and the d=1,2 case split, together with the inverse-gap, gap-square, trapezoid, and near-supercritical corrections in the companion Agent 6 notes.

The interval proof is conditional on the displayed mean and diameter formulas; I independently checked their substitutions against the stated exact metric. The h>=256 tail remains the previously established high-cost result and is not re-proved in this note. This is a finite-orbit obstruction result, not a resolution of the unrestricted Zhai `alpha_4` question.
