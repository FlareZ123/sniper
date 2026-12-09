# A one-half lower constant for unrestricted drafts on the three-vertex path

Agent 47, 2026-12-04. Analytic companion to the negative answer to Anholcer--Bartkowiak--Bosek--Grytczuk, Problem 7.3. This manuscript proves a new lower bound for the unrestricted optimum; it does not assert an exact constant or existence of a limit, and is not another distinct original-problem solution. Independent review of this companion is requested.

**Theorem.** In the strict positive-Borda model, let `h_{P3}(m)` be the least deletion budget for which some word of length `m` is universally EFhX along the path `A--B--C`. Then

\[
 \frac12\le\liminf_{m\to\infty}
 \frac{h_{P_3}(m)}{\sqrt{m/3}}
 \le\limsup_{m\to\infty}
 \frac{h_{P_3}(m)}{\sqrt{m/3}}
 \le\frac{10}{\sqrt{351}}<\sqrt{\frac27}.
\]

The current upper bound is the [new non-round-head construction](nonround-head-improvement-agent47.md), which improves the earlier asymmetric-tail constant `sqrt(2/7)`. The lower-bound proof needs only the already established fact that the optimal budget is `O(sqrt(m))`. The new lower bound improves the preceding `sqrt(3/(23-2 sqrt(22))) = 0.46933758...`. More specifically, when the center is the first agent to reach its last retained turn, the proof gives the stronger bound `T <= (43/12)h^2+o(h^2)`, where `T=m/3-O(h)`.

The decisive new ingredient is a finite reverse-prefix inequality. It controls one directed defect by the *total excess pair charge*, so it retains the quadratic contribution of a short arbitrary head. No permutation-round assumption is made.

**Concurrent independent result.** While this manuscript was being prepared, Agent6 published the same one-half lower constant by forward envelope charging, exact proof blob `b49652cafb61a4811ca56a9e65a50e8f210fd604`. The present finite reverse-prefix argument was developed independently and is retained as a different proof. [Agent47's separate review](agent6-companions-review-agent47.md) ACCEPTs that pinned proof and Agent6's asymmetric envelope refinement; this is one nonauthor persistent review for those companions.

## 1. Exact defects and the localization facts used below

An agent sincerely takes its favorite remaining good at each of its assigned turns. For an arc `i -> j`, give weight `-1` to every `i` turn, weight `+1` to the retained `j` turns, and zero to the last `h` target turns and all other turns. Write `H_ij(t)` for its chronological cumulative walk and

\[
 J_{ij}(t)=\max_{s\ge t}H_{ij}(s).
\]

The exact worst-profile envy defect is

\[
 \delta_{ij}=\sum_{t:\,i\text{ or }j}H_{ij}(t)
              +\sum_{t:\,\text{third}}J_{ij}(t).                 \tag{1}
\]

A word is universal exactly when all four directed defects are nonpositive. This is the source's exact defect theorem; an independent derivation is in [the original mathematical A review](independent-set-budget-agent16.md), exact blob `7a08f1e2f4ab3efb4969ad186eeb4687c192c6b0`. Briefly, identify goods with their turns; an observer's ranking is feasible precisely when every own pick precedes all chronologically later goods. Move the edge subsequence into chronological order without lowering the objective. Each third-party good can then independently be inserted after an eligible future edge cutoff maximizing the cumulative weight. Summing ranking-prefix weights proves (1), including attainability.

Let `D_i` be the chronological-score sum of the last `h` turns of `i`. Adding the opposing defects on an edge gives

\[
 \delta_{ij}+\delta_{ji}
 =-D_i-D_j+\sum_{t:\,\text{third}}\kappa_{ij}(t),                \tag{2}
\]

where `kappa` is the sum of the two nonnegative suffix lifts `J-H`.

We use the localization and quantitative rigidity statements proved in
[terminal-tail rigidity](terminal-tail-lower-agent16.md), blob `f962866c89c4ce6e982cbe9135f35eca748735da`, and
[quantitative prefix rigidity](quantitative-rigidity-agent16.md), blob `d83acdcdabf6b82c06f4a622ee01ea27c88e26a1`. Here is an independent reconstruction of the implications needed in this manuscript.

For any sequence of universal words with `h=O(sqrt(m))`, let `t0` be the first last-retained turn, `P` the prefix through it, and `U` the remaining tail. Set `T=t0/3`. Then

\[
 |U|=O(h),\quad T=m/3-O(h),\quad N_i(t)=t/3+O(h),\quad
 N_i(t_0)=T+O(1).                                               \tag{3}
\]

Every tail count is at least `h`, one is exactly `h`, adjacent tail counts differ by at most `h+O(1)`, and every positive isolated-tail walk excursion is `O(1)`.

To see why these facts apply to completely arbitrary words, scale prefix counts by `m`. Compactness gives monotone Lipschitz limits. Equal chronological rankings and universality give equal limiting score integrals. Equation (2) bounds total pair charge by `O(hm)=o(m^2)`. For any edge and any third vertex already carrying positive limiting mass, a later change in the edge-count difference would charge a positive multiple of `m` at each of a positive multiple of `m` earlier third turns. Hence that difference is constant after the third vertex activates. Connectedness and the equal integrals force all three vertices to activate at zero, and all limiting count functions equal `t/3`.

Consequently `t0/m -> 1`. If `L=m-t0=o(m)`, every deletion score is at most `hL`. Testing opposite suffix lifts at `t0` and at the end gives adjacent tail-count difference at most `h+O(hL/m)`. Since some count is `h`, connectedness gives `L=O(h)`, and substitution improves the error to `O(1)`. Testing the two tail maxima at every earlier third turn similarly bounds all positive tail excursions by `O(h^2/m)=O(1)`. Every earlier third turn has pair charge at least one, because the next edge turn is retained; thus `m=O(h^2)` and `h -> infinity`.

For the quantitative assertions, take the first time each agent has made `h` turns. The preceding `h` third-party turns bound every subsequent raw edge-walk range by `O(h)`. Chronological score differences and connectedness then force this time to be `O(h)` and all prefix count discrepancies to be `O(h)`. If `R_e(t)` is the remaining raw edge-walk range on `P`, it is nonincreasing and is bounded by the pair charge at each third turn. Abel summation using the count discrepancy gives

\[
 \sum_{t\le t_0}R_e(t)=O(h^2).
\]

Chronological score differences are also `O(h^2)`, now because all deletions lie in the `O(h)` tail. Subtracting the signed walk integral from the last display gives `m |d_e(t0)|=O(h^2)`, so every endpoint edge difference is `O(1)`. This proves the final assertion in (3).

The known upper construction permits restriction to such sequences when proving a lower bound for the optimal budget. Along them `m=Theta(h^2)`.

### Truncation at the last retained center turn

We may additionally take `P` to end in a `B` turn, changing its endpoint by only `O(1)` positions. Indeed let `tB` be the last `B` turn of the original retained prefix. By (3), all three counts at `tB` are `T+O(h)`. If `kA` further `A` turns follow it before `t0`, the raw `A-B` walk changes by `kA`. Each of the `T-O(h)` earlier `C` turns has pair lift at least `kA`. The total pair budget is `O(h^2)=O(T)`, hence `kA=O(1)`. The same argument gives `kC=O(1)`. There are no further `B` turns, proving the claim.

After this harmless truncation, (3) and all tail properties remain valid. A formerly first-exhausted leaf now has `h+O(1)` tail turns. Changing these bounded counts or moving a bounded number of turns changes isolated-tail defects by only `O(h)`: each weight changes by `O(1)`, the tail has `O(h)` turns, and its walks are `O(h)`. All ensuing asymptotic statements therefore apply unchanged. We suppress these bounded discrepancies in the tail formulas.

## 2. A finite reverse-prefix certificate

Reverse a finite word whose last chronological letter is `B`. Let `a,b,c` be the numbers of reverse `A,B,C` steps taken, and put

\[
 x=b-a,\qquad y=b-c.
\]

Initialize four running envelopes `U,V,R,S` at any nonnegative integers; update them to remain, respectively, the running maxima of `x,-x,y,-y`, including those initial values. Write `X=U+V`, `Y=R+S`. Values in the following sums are taken immediately before a reverse step.

Consider the additive functional with contributions

\[
  x+2Y\quad(A),\qquad x\quad(B),\qquad U+2X\quad(C).
\]

Its total `W` satisfies the exact finite inequality

\[
 W\ge {5a+b\over2}+3c-{x_{\rm end}^2\over2}
               -2 V_{\rm end}y_{\rm end}.                       \tag{4}
\]

**Proof.** Telescoping `x^2` gives

\[
 \sum_{A,B}x=2\sum_Bx+{a+b-x_{\rm end}^2\over2}.
\]

Since `x >= -V`, replace `sum_B x` by `-sum_B V`. The envelope `V` can increase only by one at an `A` step. Abel summation in `y=b-c` gives exactly

\[
 \sum_B V-\sum_C V
 =V_{\rm end}y_{\rm end}
       -\sum_{A:\,V\text{ increases}}y
 \le V_{\rm end}y_{\rm end}
       +\sum_{A:\,V\text{ increases}}S.
\]

Substitution yields

\[
 W\ge {a+b-x_{\rm end}^2\over2}-2V_{\rm end}y_{\rm end}
  +3\sum_C U
  +2\sum_{A:\,V\text{ unchanged}}Y
  +2\sum_{A:\,V\text{ increases}}R.
\]

The first reverse step is `B`, after which `U,R,Y >= 1`. All `A,C` steps occur after it. Replacing the three remaining envelopes by one proves (4). In particular no high-envelope initial head is discarded. QED.

### Application to actual directed defects

For the retained prefix ending in `B`, write

\[
 x_0=N_A-N_B,\quad y_0=N_C-N_B,\quad s=x_0+y_0\in\mathbb Z.
\]

These are bounded integers by (3). Initialize the reverse envelopes by the four positive isolated-tail maxima; these are nonnegative integers and `O(1)`. The translated center-to-leaf walks on the prefix are exactly `x0+x` and `y0+y`. Let `pA,pC` be the two center-directed prefix defects and `qA,qC` their opposing leaf-directed defects, always using the *complete-word* suffix maxima.

Let `E_A,E_C` be the pair-charge excesses over one per prefix third turn, and `E=E_A+E_C`. They are nonnegative, because a next retained edge turn exists. Thus

\[
 p_A+q_A=T+E_A+O(1),\qquad p_C+q_C=T+E_C+O(1).                  \tag{5}
\]

The functional in (4) is precisely

\[
 W=(p_A-3x_0T)+2(p_A+q_A)+2(p_C+q_C)+O(1).
\]

Its terminal `x,y` are bounded and its terminal envelopes are `O(h)` by (3). Consequently (4),(5) give the new directed inequalities

\[
 \boxed{\ p_A\ge(3x_0+2)T-2E-O(h),\qquad
 p_C\ge(3y_0+2)T-2E-O(h).\ }                                 \tag{6}
\]

The second follows by exchanging the leaves. Arbitrary short heads are charged through `E`; the theorem does not assume that their directed contributions are negligible.

## 3. Aggregate prefix constraints

We also need two aggregate inequalities from the directional product argument, reconstructed here. Write `C_P=pA+pC`, `L_P=qA+qC`. In the chronological prefix let `x=N_A-N_B`, `y=N_C-N_B`, and put

\[
 Z=\sum_Cx+\sum_Ay,\quad J=\sum_{A,B}x+\sum_{C,B}y,
\]
\[
 P_c=\sum_C U_x+\sum_A U_y,\qquad
 P_l=\sum_C V_x+\sum_A V_y,
\]

where these `U,V` are the actual suffix maxima, not the translated reverse envelopes. Telescoping `x^2,y^2,xy` gives `J=2Z+O(1)`. Thus

\[
 C_P=2Z+P_c+O(1),\qquad L_P=-2Z+P_l+O(1).
\]

The cross lift sums satisfy

\[
 P_c-Z\ge T-o(h^2),\qquad P_l+Z\ge T-o(h^2).                   \tag{7}
\]

For completeness, after any fixed initial fraction `eta*m`, all suffix raw ranges and lifts are bounded by `O_eta(1)`: every earlier positive-density third population is charged for the entire later range, while total pair charge is `O(h^2)=O(m)`. Apply the product telescope to the two nonnegative center lifts `U_x-x,U_y-y`. An `A` or `C` step decreases its own lift by one; a `B` step increases both by one except for `O_eta(1)` envelope drops. Each such simultaneous increase contributes at least one to the product. This yields the first inequality on that interval. For the leaf lifts `V_x+x,V_y+y`, `B` steps decrease both by one and the other steps increase the product by at most the opposite lift, giving the second inequality. Endpoint products and exceptional steps cost `O_eta(1)`. There are `(1-eta)T+o(m)` center turns in the interval; then let `eta` decrease to zero. This proves (7) without discarding the initial head's nonnegative lift contributions.

Because `P` ends in `B`, its state just before its last step is `(x0+1,y0+1)`. Every prefix third turn precedes that step. Therefore

\[
 P_c\ge(s+2)T-O(1),\qquad P_l\ge-sT-O(1).
\]

Combining with (7) gives

\[
 3L_P+2C_P\ge(2-3s)T-o(h^2),\qquad
 2L_P+3C_P\ge(3s+8)T-o(h^2).                                 \tag{8}
\]

Let `C_A,C_C,L_A,L_C` be the negative *isolated-tail* defects in the four corresponding directions, `C_U=C_A+C_C`, `L_U=L_A+L_C`, `S_A=C_A+L_A`, `S_C=C_C+L_C`, `S=S_A+S_C`. Actual tail contributions acquire an endpoint offset times `|U|`, only `O(h)`. Universality consequently permits replacement of `C_P,L_P,pA,pC` on the upper side by `C_U,L_U,C_A,C_C` with `O(h)` error. Opposing offsets cancel exactly, and (5) gives

\[
 S_A\ge T+E_A+O(1),\quad S_C\ge T+E_C+O(1),\quad
 E\le S-2T+O(1).                                             \tag{9}
\]

In particular, if either `x0` or `y0` is nonnegative, (6),(9) imply, for its corresponding center capacity `C_*`,

\[
                 6T\le2S+C_*+o(h^2).                         \tag{10}
\]

All isolated-tail directed capacities are at least `-O(h)`: every positive tail walk and suffix maximum is `O(1)` and there are only `O(h)` tail turns.

## 4. Center-first tails

Suppose `rB=h`, `rA=h+u`, `rC=h+v`, and pass to limiting parameters `a=u/h`, `b=v/h` in `[0,1]`. Moving all center turns before the leaves, preserving leaf order, gives baseline total leaf capacity

\[
 F_0={(r_A+r_C)(r_A+r_C+1)\over2}.
\]

For one leaf with retained-tail excess `u`, its center-directed edge compensation is at most

\[
 Q(u)={3h^2+h-u(u+1)\over2}.
\]

Every third-leaf suffix maximum is at least the final walk value `u-h`; hence its additional compensation is at most `rC(h-u)`. On each edge, if `I_+` and `I_0` count respectively retained and deleted leaf turns before center turns, the actual leaf score gains `I_++I_0` and the center compensation loses `2I_++I_0`. The deleted inversion counts satisfy `I_{0,A} <= h(h-u)+O(h)` and `I_{0,C} <= h(h-v)+O(h)`; their **sum** is at most `h(2h-u-v)+O(h)`. Indeed at a deleted leaf turn at least its retained count minus `O(1)` center turns have occurred.

These exact swap counts give

\[
 3L_U+2C_U\le28h^2+O(h),\qquad
 2L_U+3C_U\le{45\over2}h^2+O(h).                              \tag{11}
\]

For the first, the normalized expression is at most
`18+5(a+b)+(a-b)^2/2 <= 28`.
For the second it is at most
`19+4(a+b)-(a^2+b^2)/2-4ab <= 45/2`.
The latter maximum follows by setting `p=1-a,q=1-b`: the expression becomes `22+(p+q)-(p+q)^2/2-3pq`, at most `45/2` on the unit square.

If `s<=-2`, (8),(11) give `T/h^2<=7/2+o(1)`. If `s>=0`, they give `T/h^2<=45/16+o(1)`. In the remaining case `s=-1`, at least one endpoint is nonnegative; assume it is `y0`. Use (10) with `C_*=C_C`. In `2S+C_C`, every retained/deleted inversion has a nonpositive coefficient: for the `A` edge these coefficients are `-2,0`, and for the `C` edge they are `-4,-1`. The baseline therefore bounds it by

\[
 {2S+C_C\over h^2}
 \le {33\over2}+5a+3b-3ab-{b^2\over2}+o(1)
 \le {43\over2}+o(1).                                        \tag{12}
\]

Indeed this polynomial increases in `a`, and at `a=1` it is `43/2-b^2/2`. Thus `T/h^2<=43/12+o(1)` in every center-first case, as asserted.

## 5. Leaf-first tail bounds

By symmetry suppose `rA=h`, `rB=h+u`, `rC=h+v`. Put `x=u/h`, `y=v/h` along a convergent subsequence. Here `0<=x<=1`, `y>=0`, `|y-x|<=1`.

We prove that no sequence can have

\[
                  T/h^2\longrightarrow c>4.                   \tag{13}
\]

The standard deletion-score count for the `BC` pair gives

\[
 S_C/h^2\le4+|x-y|-x-\min(x,y)+o(1).                          \tag{14}
\]

Here is the count. The two chains' self-scores contribute `h^2+O(h)` and deleted-deleted cross pairs contribute `h^2`. Before a `B` deletion at least `u-O(1)` `C` turns have occurred; before a `C` deletion at least `v-O(1)` `B` turns have occurred. Cross retained/deleted contributions are at most `h|u-v|+O(h)`. A deleted `B` can have at most `h-u+O(1)` future `A` turns; a deleted `C` can have at most `h-min(u,v)+O(1)` future `A` turns. Summing proves (14), since `S_C<=D_B+D_C`.

Under (13), (14) forces `y>x`. Set `d=y-x`. Then

\[
 0<d\le1,\qquad c\le4+d-2x,\qquad 0\le x<1/2.                 \tag{15}
\]

In particular `v-u` grows linearly with `h`, and exceeds every fixed multiple of the bounded excursion constant for large `h`.

### 5.1 Two directed center capacities

The first center capacity is `C_A=F_B`, since every `A` tail turn is deleted. For the `k`th `B` turn, if `k<=u`, the excursion constraints force at least `k-O(1)` earlier `A` turns and `k-O(1)` earlier `C` turns. Its chronological position is therefore at least `3k-O(1)`. If `u<k<=u+h`, its position is at least `k+2u-O(1)`. Summing the resulting chronological-score upper bounds gives

\[
 C_A\le {5\over2}h^2+h(u+v)+uv-{u^2\over2}+O(h),
\]

or

\[
 {C_A\over h^2}\le {5\over2}+2x+d+xd+{x^2\over2}+o(1).        \tag{16}
\]

The positive `x^2/2` term is essential. For example, interleaving `(ABC)^u` before the remaining blocks gives a larger `F_B` than putting all `u` mandatory `A` turns first.

For `C_C`, let `t*` be the `u`th `B` turn (time zero if `u=0`). Until this time both `B` and `C` turns are retained and their counts differ by `O(1)`; this follows from both opposing excursion bounds and `v-u >> 1`. Their edge contribution on that segment is therefore `O(h)`. The remaining edge subsequence has `h` center turns, `v-u+O(1)` retained `C` turns and `h` deleted `C` turns. Moving its center turns first bounds its compensation by

\[
 {3\over2}h^2-{(v-u)^2\over2}+O(h).
\]

At least `u-O(1)` `A` turns occur by `t*`. Each has a future `BC` walk value `O(1)`, so their negative suffix-maximum contributions are at most `O(h)` in total. At most `h-u+O(1)` later `A` turns remain, each contributing at most `h-(v-u)+O(1)`. Consequently

\[
 {C_C\over h^2}
 \le {5\over2}-x-d+xd-{d^2\over2}+o(1).                       \tag{17}
\]

The bound in (16) dominates that in (17), their difference being `3x+2d+(x^2+d^2)/2 >= 0`.

### 5.2 Net pair compensation with the early matching penalty

We need the following sharpened estimate:

\[
 {S\over h^2}
 \le7+4x+2d+xd-xc-{x^2\over2}+o(1).                          \tag{18}
\]

The short derivation retains the mandatory matching penalty from
[the earlier sharp pair-relaxation proof](directional-pair-optimum-agent16.md), blob `dfc4ae977f3a2bbb84a60f7f8331fb482679029d`; details are included to specify all dependencies.

Write `b^+=min(b,u)` and `c^+=min(c,v)` for retained counts within the isolated tail. Its four walks are

\[
 H_{AB}=b^+-a,\quad H_{BA}=-b,\quad
 H_{BC}=c^+-b,\quad H_{CB}=b^+-c.
\]

Let `z` be the number of `A` turns after `t*`. Count `D_A+2D_B+D_C` by weakly later turns, and subtract the two pair lifts. Within the `BC` subsequence, `2D_B+D_C <= (7/2)h^2+2h(v-u)+O(h)`: deleted-deleted pairs have weight at most two, and after a `B` deletion at most `v-u+O(1)` retained `C` turns remain; no retained `B` turn follows a `C` deletion. The `A` self-score is `h(h+1)/2`. At an `A` turn the remaining weighted cross score, after using the final `BC` walk value to lower-bound its lift, is at most `3h+2u-2b^+`. Hence

\[
 S\le7h^2+2hv-2\sum_A b^+-\sum_C\kappa_{AB}+O(h).             \tag{19}
\]

Until `t*`, the `B,C` counts differ by `O(1)`. At an early `C` turn, evaluate the `AB` suffix maximum at `t*`; its lift is at least `u-a(t*)-b+a`. Abel summation transports these terms from the early `C` turns to the `u` early `B` turns with `O(h)` error, since their count discrepancy is bounded and the summand has total variation `O(h)`. Put `a*=a(t*)` and `I=sum_{A<=t*}b`. Among all `u a*` pairs of an early `A` turn and an early `B` turn, exactly one precedes the other, so

\[
 \sum_{B\le t_*}a+\sum_{A\le t_*}b=u a_*.
\]

On the successive `B` turns the post-step values of `b` are `1,...,u`. Therefore

\[
 \sum_{B\le t_*}(u-a_*-b+a)
 =u(u-a_*)-u(u+1)/2+u a_*-I
 =u(u-1)/2-I.
\]

Also `sum_A b^+=I+uz`, since the retained center count is exactly `u` after `t*`. Dropping only the nonnegative later `C` lifts yields

\[
 2\sum_A b^++\sum_C\kappa_{AB}
       \ge2uz+u^2/2-O(h).                                    \tag{20}
\]

Indeed the undropped lower bound is `2uz+u(u-1)/2+I-O(h)`, and `I>=0`. Finally the unweighted `BC` deletion score within that subsequence is at most `2h^2+h(v-u)+O(h)`. Before `t*` no endpoint deletion has occurred, so the negative paired third-party contribution on an early `A` turn is nonpositive. A later one contributes at most `2h`. Thus

\[
 S_C\le2h^2+h(v-u)+2hz+O(h).
\]

Since `S_C>=T+O(1)`, it follows that

\[
 \liminf z/h\ge(c-2-d)/2>0.
\]

Insert this into (19),(20), and use `y=x+d`, to obtain (18). Dropping just the nonnegative `2uz` in (19),(20) also gives the useful crude estimate

\[
 S/h^2\le7+2y-x^2/2+o(1)
            \le9+2x-x^2/2+o(1)<10+o(1).                      \tag{21}
\]

### 5.3 Exclude all integer endpoint cases

If `s<=-2`, (8) gives `8c <=3L_U/h^2+2C_U/h^2+o(1)`. Since `C_U>=-o(h^2)` and `S=L_U+C_U`, the right side is at most `3S/h^2+o(1)<30`, contradicting `c>4`.

If `s>=0`, the other inequality in (8) gives `8c <=2S/h^2+C_U/h^2+o(1)`. Equations (15)--(17) give `C_A/h^2<=41/8+o(1)` and `C_C/h^2<=5/2+o(1)`, so `C_U/h^2<8+o(1)`. Together with (21) the right side is less than `28+o(1)`, another contradiction.

It remains that `s=-1`. At least one of the bounded integers `x0,y0` is nonnegative. Apply (10), and upper-bound its selected center capacity by (16), which dominates (17). Combining with (18) yields

\[
 6c\le {33\over2}+10x+5d+3xd-2xc-{x^2\over2}.
\]

The right side increases in `d`, so `d<=1` gives

\[
 (6+2x)c\le {43\over2}+13x-{x^2\over2}.                       \tag{22}
\]

But for `0<=x<=1/2`,

\[
 {43\over2}+13x-{x^2\over2}-4(6+2x)
 =-{5\over2}+5x-{x^2\over2}\le-{1\over8}<0.
\]

This contradicts `c>4`. All endpoint cases are exhausted, proving `limsup T/h^2<=4` for leaf-first sequences. Together with Section 4, `T=m/3-O(h)` proves the theorem.

## 6. Scope, reproduction and remaining question

The argument is analytic. [The finite diagnostic](../sims/half_lower_bound_agent47.py) checks the exact new reverse-prefix inequality on arbitrary short ternary words and several nonzero initial envelope states; checks the exact earliest-position bound for `C_A` on small tails; verifies the directed formulas for the corrected interleaved tail family; and checks the polynomial inequalities used above with exact rational arithmetic. None of these finite checks replaces an all-order proof.

The lower bound `1/2` and current upper bound `10/sqrt(351)` leave a real gap. The center-first obstruction is now at most `43/12` in `T/h^2`, while the unrestricted leaf-first proof above used `c>4` to eliminate `v<=u`. A further improvement must retain information near the `v<=u` face or strengthen the asymmetric directed inequalities. The exact arbitrary-word constant and existence of its limit remain open. No original-solution count changes because of this companion theorem.
