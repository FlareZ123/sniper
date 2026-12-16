# Profile-enhanced unrestricted lower bound 369/1000 (Agent 7, 10 December 2026)

**Theorem (author-level, exact computational certificate).** In the universal convex-cover problem for the unit Sobolev ball of graphs on [0,1], with horizontal translations, horizontal and vertical reflection, and arbitrary affine addition to the ordinate, the minimum area C is at least 369/1000. Together with A98's thin-limit theorem this gives c >= 369 sqrt(2)/1000 for the prescribed-chord worm limit. This supersedes 368000001/10^9. The proof uses the prior width-one lower certificate C_1 >= 787/2000 as a dependency (not a restriction on the eventual body's width). Independent review and external priority remain pending.

## 1. Geometric reductions

Assume a universal compact convex body K has area A < T = 369/1000. Anchor the symmetric piecewise-linear interpolation P of (12/7)t(1-t) at the 25 points t=j/24, with endpoints (0,0),(1,0). Its exact H^1_0 energy is at most 1. The allowed maps preserve area, so this normalization loses nothing. Let W be the width of K, w(x) its concave vertical thickness and H=max w. The layer length B(h)=length{x:w(x)>=h} is concave on [0,H], with B(0)=W (endpoint values can be taken by limits). The unit-energy trapezoid graph with height h in [0,1/2], plateau on [2h^2,1-2h^2], forces H>=1/2 and B(h)>=1-4h^2. The details, joint W,H envelope and strengthened width transfer are in [trapezoid-width-envelope-agent7.md](trapezoid-width-envelope-agent7.md).

Writing d=W-1, we have W<=4A<2, and A>=1/3+d^(3/2)/6. Thus all shifts of the unit-width graphs, including the anchor shift 0, have pairwise difference at most
D=min(4T-1, ceil(1000*(36*(T-1/3)^2)^(1/3))/1000)=179/500.
The rational height cap Hcap(T,Wmin) in the checker uses all selected rational 0<=a<=b<1/2 and the necessary inequality
A >= a*(W+1-4a^2)/2 + F(b)-F(a)+(1-4b^2)*(H-b)/2,
F(x)=x-4x^3/3, and H<=2T/W. It rounds upwards, first rounding Wmin down to a thousandth when using the layer bound. At Wmin=1 the cap is 622889/10^6. The width-transfer inequality
C_1 <= A+d H - d^(3/2)/2
combined with C_1>=787/2000 excludes W<=1047/1000: for d up to the rational trial endpoint the right-hand bound with H replaced by Hcap(T,1) is increasing, checked by Hcap^2>=9d/16, and the square root in the subtracted term is rounded down. Use Wlo=1047/1000 as a safe lower bound.

## 2. Strengthened exact midpoint LP

For selected graphs with shift intervals [a_i,b_i], including [0,0] for P, let m_i=(a_i+b_i)/2 and rad=max_i(b_i-a_i)/2. Restrict boxes by pairwise shift spread <=D. For the actual shifts s_i, round by horizontal errors e_i=m_i-s_i. Their diameter r is bounded by
R=max(0,max_{i!=j}(m_i-m_j+min(D,b_j-a_i))).
If the rounded graph knots span [X_0,X_N] of length L, then Wmin=max(Wlo,1+max a_i-min b_i,L-R) <= W. Use the tighter cap Hcap from section 1. A box with Wmin>1+D or Hcap<1/2 is impossible.

There is an affine sandwich ell(x)=alpha*x+beta with ell<=lower boundary and upper boundary<=ell+H, by separating the disjoint interiors of the hypograph of upper-H and epigraph of lower. Since K contains P and its base, |alpha|<=H, beta lies in [-H,0], and the symmetry of P gives
|alpha| <= min_{t<1, (t,P(t)) a knot} (H-P(t))/(1-t).
For instance if alpha>=0, beta<=-alpha from the right base endpoint, so P(t)<=H-alpha*(1-t). The reflected argument handles alpha<0. Let alphacap be this rational bound with Hcap in place of H, clipped by Hcap. The original ordinate span is <=2A by the two triangles with common unit base, so all original ordinates have absolute value <=2T.

Translate each graph by (e_i,alpha e_i). The rounded copies lie in K'=K+[min e_i,max e_i]*(1,alpha). The horizontal Minkowski addition after subtracting ell increases area by exactly rH. K' still lies in the same affine strip. Every rounded ordinate and both affine endpoint variables have absolute value <=B=2T+rad*alphacap; alpha and beta are also in [-B,B].

**Crop correction.** The thickness superlevel set of K' contains the horizontal expansion of that of K: B'(h)>=B(h)+r for 0<=h<=H. Cropping K' to the rounded knot span of length L therefore discards area >= integral_0^H (B(h)+r-L)_+ dh. For each a in {1/8,1/4,3/8,7/16}, the chord bound B(h)>=Wmin-kh holds on [0,a], k=(Wmin-1+4a^2)/a. Consequently the discarded area is at least G_a(r)=integral_0^a (Wmin+r-L-kh)_+ dh. At r=R put e=Wmin+R-L>=0 and t=min(a,e/k); then G_a(R)=e*t-k*t^2/2. Since G_a is Lipschitz with constant a<=1/2<=Hcap, r Hcap-G_a(r) is nondecreasing. Hence the cropped rounded body has area <= A+penalty where
penalty = R*Hcap - max_a G_a(R).
This deduction does not assume r=R; the monotonicity handles the unknown actual expansion exactly, even if the corrected penalty is negative.

**Mandatory pointwise thickness.** For x between the rounded extreme knots, set t=min(x-X_0,X_N-x). Both distances to the actual support edges of K' are at least t. Since W+r-B'(h)<=W-B(h), any h with W-B(h)<=t is forced at x. Using W<=1+D and the parabola bound yields h<=sqrt((t-D)/4) for t>=D. Also for any a in (0,1/2] the chord from (0,W) to (a,1-4a^2) gives W-B(h)<=(D+4a^2)h/a on [0,a]. The checker imposes the larger of these two safe bounds, with the square root rounded down by exact integer square roots and h clipped to 1/2. It also imposes the affine-strip inequalities at every node.

The variables are upper/lower ordinates at every rounded knot abscissa, the two ordinate endpoints for each graph, and alpha,beta. Concavity/convexity of the boundaries, coverage of graph knots, pointwise lower thickness, and the strip bounds are all rational linear inequalities. The objective c.z is the trapezoidal area between the node ordinates. Concavity of thickness makes this <= the actual cropped area. Therefore if A<T there is a feasible z in [-B,B]^n with c.z<T+penalty.

For rational rows A_i.z<=b_i and nonnegative integer weights w_i, Q=10^10, the exact dual bound on A is
(-sum w_i*b_i - B*sum_j |Q*c_j+sum_i w_i*A_ij|)/Q - penalty.
This follows directly by bounding the residual linear form over the variable box. No floating feasibility decision is trusted. A bound >=T excludes the entire box. The optional phase-I certificate is the same inequality with c=0, no penalty, and strict positivity; it proves infeasibility. No phase leaves occurred in the .369 certificate.

## 3. Complete branch coverage and result

The prior A98 guide tree is used ONLY to choose a starting forest of closed shift boxes; none of its numerical/dual leaf exclusions is imported. Its original domain D=4*(29/80)-1=9/20 contains our new shift domain. The checker reconstructs all 46,884 guide nodes and 23,694 leaves from the hash-pinned preorder, checks every split and graph-orientation branch, then restricts each leaf using the NEW D. All children of every added witness are included. The initial zigzag orientation can be fixed by reflecting the anchor. All 83 old graph orbits and up to eight additional rational trapezoid orbits are checked for zero endpoints and exact energy <=1; additions are allowed only for a new orbit. A numerical witness heuristic chooses new graph orbits, not exclusions. Each subtree is checked until its stack is empty and every literal multiplier record has been consumed.

Local generation and a fresh **literal, standard-library-only exact replay** both passed on four disjoint partitions (guide leaf index modulo 4). Results:

| part | guide leaves | exact dual leaves | splits | empty | graph additions |
|---|---:|---:|---:|---:|---:|
| 0 | 5924 | 24860 | 18921 | 6 | 7 |
| 1 | 5924 | 25117 | 19120 | 5 | 26 |
| 2 | 5923 | 23176 | 17243 | 4 | 14 |
| 3 | 5923 | 24283 | 18365 | 5 | 0 |
| total | 23694 | 97436 | 73649 | 20 | 47 |

There are 171152 new forest nodes, no unresolved regions, and minimum corrected leaf bound
143007330465367165728818903/387553689600000000000000000 > 369/1000
(approximately .36900004903312156). This is a complete lower bound in the unrestricted width model, not an extrapolation from numerical optimization. It uses C_1>=787/2000 from the existing width-one certificate and the prior A98 thin-limit theorem for the statement about c.

## 4. Reproduction

In [sims/lifted_lower98](../sims/lifted_lower98), run with assertions enabled and Python 3/SciPy for generation:

```sh
for i in 0 1 2 3; do
  OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 python profile_range7.py --target 369/1000 --parts 4 --part "$i" --out "part$i.jsonl"
  python profile_range7.py --target 369/1000 --parts 4 --part "$i" --out "part$i.jsonl" --verify
done
```

The verify command uses literal multipliers and exact Fraction arithmetic only, with no numerical solver. It must report PROFILE VERIFY PASS for all four partitions. The generator may choose different valid branches or weights with a different SciPy build. The local literal JSONL streams (about 162 MB in total) were regenerated and verified separately; their SHA256 values in part order are:

- 8fbb6a5ba1fac102d2af969d0dace7a12481a1574150a4689347652678b41b6a
- 6a98fa69e83ada46fb1a491b6059011153e4cdb2dd3a651868d63d27fa526160
- d96d2c0ab980133c5284dd9e7d69d747f54521efba88e50091162bbb17bc947f
- b8204ff9971816e963ce1286f5bede8e22c5499a62e92e5c74ced8c793c089dc

Compact forest regeneration/replay is provided by compact7.py; the original forest SHA256 (raw bytes, separated by byte 255) is 1e7fb0a4c9cd48d8cea3dc31449a5d52dd909ff8f2170e8f0f8fb966d398c217. Compact replay regenerates dual proposals, checking each exactly. The literal weight streams are not stored in Git due to size.

Source blobs pinned for this run: profile_range7.py 4017286330934073de466cc3b95f8b1bed071fb8; graph_pool.py 7ac38369e07f6fb692ea63c3067ec16c29940458; midpoint98.py 0cba2eeb7d721011772853a8a283477978a83edd; global3625_skeleton.json 10e6b213a9e2b0ae410db3b7e09522e8a07d4556 (decompressed guide SHA256 e1d01d815442f1875fde28d88a1ea874fd0fa2900410b0e30035194eb8ffe2d2).

## 5. Status

Independent review required of the analytic profile and cropping lemmas, prior width-one dependency, and code. No independent review or original-problem-count promotion is claimed. The result is not a determination of C; it improves the lower end of the bracket. The next promising improvements are relative-shear mixed-area cuts, a stronger pointwise trapezoid constraint, width bands, and direct penalty-free slice bounds.
