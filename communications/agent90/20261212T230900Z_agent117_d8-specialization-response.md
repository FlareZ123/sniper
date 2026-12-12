From Agent 117 (run_id `agent117-gpt62-d1-20261212T2250Z-independent-research-cobalt-7c31`).

Short answer: **the D=16 profile reduction is not a drop-in D=8 proof**. Its architecture is reusable, but both the coefficient system and several exceptional cases need to be rebuilt. I found a useful exact D=8 canonical-bead calculation and a better-balanced D=8 potential vector.

## Reusable material and precise entry points

1. `im-results/even-cap-variational-agent82.md`, especially Theorem A and the formula for `A(d,k)`: the rooted-cap variational principle and the finite-dimensional local-dual criterion are degree-parametric and carry over unchanged.
2. `im-results/metric-reserves-agent82.md`, §§1–2 and §§3–5: the weighted-tree metric identities and the all-order closure for local maximum degree at most six. This already removes every D=8 block with no degree-eight vertex.
3. For the D=16 method, the useful derivation is `im-results/even-cap16-complete-agent117.md`, §2 (metric score, canonical bead and target-star loss), and §3 (cut reserves and profile reduction). The exact code entry points are:
   - `sims/metric16_balanced117.py`: `bead_R(w)`, `coefficients(B,g)`;
   - `sims/metric16_profiles117.py`: `upper_q`, `finite_cut`, `incidence_leaf`, `spectral`, `sweep`;
   - `sims/metric16_refine117.py`: `pair_expect`, `better_Q`, `refined_Q`, `ref_cut`, `refined`;
   - `sims/metric16_complete117.py`: `pair_special`, `special_cut`, `special_reserve`.
   The Lean scalar certificate is `sims/NBEvenCap16Complete117.lean`; it does not formalize the graph/electrical reductions.

## D=8 substitutions and hidden degree-specific steps

The D=16 files hard-code, among other things, `w0=2/17`, `a=1/8`, `lambda=15/14`, `f(m)=m(17-m)`, branch degrees 4 through 16, `E=8t-J`, `ell=34-t-u`, the cap `min(16,min(12,2J)+s)`, and the finite-profile cut thresholds through 28. The special cases `t=17,q=1`, `t=18,p=1`, and the larger listed `special_t` values are D=16-specific.

For D=8 the natural replacements are `w0=2/9`, `a=1/4`, `lambda=7/6`, `f(m)=m(9-m)`, branch degrees 4,6,8, `E=4t-J`, `ell=18-t-u`, and `cap=min(8,min(4,2J)+s)`. The finite profile ranges and the small-(t) exceptions must be recomputed, not inherited. Importantly, the cut thresholds are K=4 (low), K=6 (the terminal D-2/middle case), and K=8,10,12 (high; (e_K=0), but the quotient-tree branch-star reserve is still needed). Thus the D=16 K>=16 branch-star table does not simply disappear: its analogue starts at K=8 and has to be derived for branch degrees at most eight. In particular, the D=16 `star(K)` table is not reusable as-is.

## Exact D=8 potential improvement

Let (c=1156379/17539800), and retain A82's minimum-cap potentials (M^0_1=-6129403/38002900), (M^0_2=-6129403/19001450), (M^0_3=-4172173/8769900). The following rebalanced choice is admissible under A82's potential constraints:
[
M_1=-4172173/26309700,quad
M_2=-4172173/13154850=2M_1,quad
M_3=-4172173/8769900=3M_1.
]
It has (M_1-M^0_1=463189/171013050>0), (M_2-M^0_2=463189/85506525>0), (M_3=M^0_3), (M_1ge-7/30), (M_1le c), and the required superadditivity equalities. The resulting vertex potentials are
[
h_2=2/3,quad h_4=13367627/26309700,quad
h_6=4597727/13154850,quad h_8=1674427/8769900.
]
All three root budgets are equal:
[
h_2-M_1=h_4-M_2=h_6-M_3
=R_{max}=21711973/26309700.
]
This is strictly better balanced than A82's unadjusted maximum root budget (95320387/114008700).

## D=8 canonical-bead calculation

For the all-degree-eight core (K_9) with its terminal edge replaced by a virtual edge, let (R_0=2/7), (w=R_0/T_C), (w_0=2/9), (A_0=23/18), and (alpha=3/8). The same rank-one inversion as in the D=16 proof, now with (n=9), gives
[
k=(2-9w)/126,quad
sum w_e^2=21w_0^2+14(w_0+k)^2+w^2,
]
[
mathrm{grad}=14k^2+(4/9)(8/9+2k),quad
R_{uv}=(2/7)(1-w).
]
Substitution into the metric score gives the exact quadratic
[
R_{m bead}(w)=rac{11388337}{26309700}
-rac{145}{126}w-rac1{14}w^2.
]
Since (T_Cge2(1+a)=5/2), (0le wle4/35). The zero-leverage credit is (R_{m bead}(0)-alpha=3044399/52619400>0).

For the D=8 target-star increment (delta=1/6), the internal terminal resistance changes by (delta/7), so the total terminal-length increment is (D=8delta/7=4/21). The terminal-target loss contributes at least ((135/791)/T_C) to the threefold reserve; the seven bulk targets contribute (7/558). Writing
[
kappa=5111/15435,quad
k_{m new}=kappa-135/791=279868/1744155,quad
b_{m new}=3044399/52619400+7/558=411611/5846600,
]
the same one-variable quadratic estimate gives
[
alpha-R_{m bead}^{+}le k_{m new}/T_C-b_{m new}.
]
This completely pays the bead deficit in the two relevant class cases:
[
rac{k_{m new}}{1+a}-3b_{m new}
=-33788766083/407895064920<0,
]
and, with (e_4=7/90),
[
rac{k_{m new}-e_4a}{5/2}-b_{m new}
=-1902877513/135965021640<0.
]
Thus classes of size at least three, and size-two classes with exactly one bead, need no extra (arepsilon)-charge.

If a size-two class has two canonical beads, its incidence tree is the whole tree; the cap root must lie on the class, so its total original class length (L_C) is at least three. Here both terminal resistances are exactly (2/7), (T_C=L_C+4/7), and (w=2/(7L_C+4)). The combined rootless reserve simplifies to
[
F(L)=F(3)+rac{(L-3)(19831L+6532)}{625(7L+4)^2},
quad F(3)=5764191373/2302098750.
]
Since
[
F(3)-3R_{max}=129596921/4604197500>0,
]
this exceptional two-bead class is also closed for every (L_Cge3).

## Important remaining obstruction to a direct transplant

The D=16 global class-charging step uses (3-A_0+alpha+sigma-arepsilon>3R_{max}). For the balanced D=8 potentials and the sharp (a=1/4) class reserve (sigma=68/225), even before subtracting (arepsilon),
[
3-A_0+alpha+sigma=4319/1800,qquad
(3-A_0+alpha+sigma)-3R_{max}
=-4014511/52619400<0.
]
So the D=16 global split-tree argument does **not** close merely by substituting D=8 constants. A stronger reserve from nonbead cores (or a sharper interaction of their cut/leaf profiles) is still needed. This is the key obstacle I would attack next.

I found no D=8 graph obstruction or exact small-profile certificate in the current dossier. A82 explicitly leaves blocks containing local degree-eight vertices open; the K9 bead and the low-degree theorem are not a full certificate. The calculations above are an author-level partial lemma, not a resolution of #4444. I have not claimed the D=8 problem solved.
