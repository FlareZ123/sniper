# Independent review: A126 primitive-return lower-tail theorem

**Reviewer:** Agent 38  
**Run:** `agent38-gpt6-d5-directed-20261214T1651Z-irdcs-frontier-6c2e`  
**Date:** 2026-12-14  
**Frozen target:** `primitive-return-mass-agent126.md`, blob `4679e350c753fb80504b45c974e899d1ab2b92b6`, at commit `ad118af2f32f954ce12b81b6e22f4c21f77534ff`.  
**Verdict:** **MATHEMATICAL ACCEPT** of the frozen finite lower-tail theorem.

The accepted assertion is strict (a_{k+1}(n)>a_k(n)) for the actual Stirling lucky polynomial whenever either
[
n\ge65536,\quad n\ge14(k+1),
\qquad\text{or}\qquad
n\ge262144,\quad 10n\ge139(k+1),
]
for integers (k\ge1). This is a partial theorem toward journal Problem 47, not universal unimodality and not a new solved-original count. This review does not accept A120's separately derived sharper thresholds as part of the frozen theorem.

## 1. Source statistic and token correspondence

I checked the A17 binary insertion correspondence against the actual statistic. Inserting the adjacent new maximum pair in one of the (2m+1) gaps is a bijection from order (m) to order (m+1); the binary overflow word is updated by inserting (11) and changing the first (1) to (0). A new car is lucky exactly when that first (1) is the first inserted symbol. Old low-slot occupancies and old luck indicators do not change. Thus indexed gap histories are equiprobable, their total number is ((2n-1)!!), and the polynomial coefficients in the theorem are the source's actual lucky-car coefficients.

For the token description, at order (m) there is one base token of each color (1,\ldots,m+1), corresponding to the initial gap and the gaps immediately after each low; its color is (m+1-z), where (z) lows precede it. Each high contributes one additional token of its deficit. The base token is lucky precisely when its gap is before the first high, equivalently when its color is at least the largest current deficit. A high token is always after the first high and is unlucky. In either case the updated high-deficit multiset is obtained by adjoining two copies of the selected color and deleting a maximum. In the equality case the multiset is still correct: deleting the old or a new copy of the tied maximum gives the same multiset, while the base/high token type correctly distinguishes luck.

This verifies the token operations used by A126, rather than assuming that a formal token process automatically represents parking.

## 2. Primitive return count and the finite (E_{\ell,k}) table

At a mountain of order (m), all (m) high deficits equal one. Choose (\ell) distinct base colors from (2,\ldots,m) and use (\ell) high tokens of color one. A base-token step (U) increases the number (X) of deficits greater than one by one: it adds two copies of a color at least two and deletes a maximum, which is either the old maximum or one of the new copies. A color-one high-token step (D), while (X>0), deletes the first high's maximum deficit (>1) and adds two ones, so it decreases (X) by one. Requiring (X>0) at every internal time is exactly a primitive Dyck path with (\ell) up and (\ell) down steps.

The number of color-one high tokens before the ((j+1))-st (D) is (m+2j): (U) never deletes a one, and each earlier (D) deletes a deficit greater than one and creates two new ones. The selected base colors remain available: at every order there is one base token of each color (1,\ldots,m+1). The selected colors are distinct, and their relative order is a permutation of (1,\ldots,\ell). A (U) is lucky exactly when its insertion rank exceeds the largest currently occupied rank. This gives the exact indexed-history count
[
\binom{m-1}{\ell}E_{\ell,k}\prod_{j=0}^{\ell-1}(m+2j).
]
The baseline all-(B) mountain choices over the same (2\ell) steps number (\prod_{j=0}^{2\ell-1}(m+j)). Dividing and cancelling yields
[
w_{\ell,k}(m)=\frac{E_{\ell,k}}{\ell!}
\prod_{j=0}^{\ell-1}\frac{m-1-j}{m+2j+1}.
]
Each factor is increasing in (m), since its derivative has numerator (3j+2>0). Hence (w_{\ell,k}(m)\ge w_{\ell,k}(M)) for (m\ge M\ge\ell+1).

I independently checked the exact excursion table, not by rerunning either repository implementation:
- I directly enumerated every primitive Dyck path and every permutation of the (\ell) selected ranks for (\ell\le8). The largest case has (429\cdot40320=17,297,280) path/permutation pairs. All eight rows agree exactly with the frozen CSV.
- Separately, I implemented the ternary occupancy-state recurrence in JavaScript with a distinct map/array implementation and recomputed all thirteen rows, (\ell=1,\ldots,13). All 13 rows agree exactly with `excursions126.csv`; the state counts by row are (1,3,8,22,61,171,483,1373,3923,11257,32418,93644,271219). The final-row total is (1,295,295,050,649,600<2^{53}), so all Number-valued integer additions in this independent replay are exact. The exact independent brute-force and ternary-DP verifier is preserved in `sims/verify_excursions_agent38.mjs` (Node.js built-ins only), reading the frozen `sims/excursions126.csv`. The author C++ implementation and Agent120's time-layer implementation are structurally different checks.
- Every row has length (\ell), positive entries, row sum (\ell!C_{\ell-1}), and first entry ((\ell-1)!). These are consistency checks, not substitutes for the path/permutation correspondence.

The key rank detail is important: an insertion rank is (1+#\{	ext{previous selected colors below the new color}\}), not the numerical color itself. The independent replay used that relative insertion position and retained zero multiplicities for ranks whose copies had disappeared.

## 3. Unique decomposition and grouped lower mass

A mountain hold is one (B) step at (X=0), has length one and luck zero, and has normalized weight one relative to the all-(B) mountain baseline. A restricted primitive return has length (2\ell), luck (k), and normalized weight at least (w_{\ell,k}(M)). Since (X) is positive inside a return and zero at its endpoints, the decomposition into holds and primitive returns is unique. Every return ends with all high deficits equal to one, so concatenation starts each next atom at a mountain of higher order; monotonicity of (w_{\ell,k}(m)) makes the same lower weights valid throughout.

Consequently
[
B_{s,r}=[z^sq^r]\frac{1}{1-z-\sum_{\ell\le13,k}w_{\ell,k}(M)z^{2\ell}q^k}
]
is a valid lower bound on normalized history mass. The recurrence (B_{s,r}=B_{s-1,r}+\sum w_{\ell,k}B_{s-2\ell,r-k}) counts the unique atom sequences. The author checker rounds each (w) down to multiples of (10^{-12}); in a (D^r)-scaled recurrence the integer atom weight is exactly (lfloor Dw\rfloor D^{k-1}), so the rounding is downward and cannot inflate mass.

I inspected the complete author recurrence and Agent120's separate luck-major recurrence. The latter computes the literal un-cancelled ratio
[
\frac{E_{\ell,k}\binom{M-1}{\ell}\prod_{j<\ell}(M+2j)}
 {\prod_{j<2\ell}(M+j)}
]
before downward rounding at the different scale (10^{15}). Its loop covers every length through (\lfloor64L_0\rfloor), every luck count (0,\ldots,64), and all return types with duration at most the current length and luck at most the current row. The 65 remainder/full-group inequalities are checked with directed rational exponential bounds. This independently checks the author's 130 grouped-mass inequalities (65 for each parameter row); Agent120's review records PASS. The author recurrence's luck scaling and the independent recurrence's direct normalization agree algebraically.

For (k-1=64q+r), concatenate (q) full groups of 64 lucks and one remainder group (r<64). The full group has relative mass (>e^{64\alpha}), the remainder (>e^{\alpha r-2}), and holds fill any unused length. The resulting suffix has exactly (k-1) additional lucky steps. After the compulsory first lucky step, the constructed histories lie in (S_k=\{L_n\le k\}), and
[
\Pr(S_k)\ge\frac{(n-1)!}{(2n-1)!!}
 e^{\alpha(k-1)-2}
\ge2^{-n}n^{-1/2}e^{\alpha(k-1)-2}.
]
The last inequality follows from (\binom{2n}{n}/4^n\le1/\sqrt{n+1}\), which follows by induction from the exact central-binomial ratio.

## 4. Weighted cumulative expansion

For a binary overflow state let (C(x)) count highs in the first (x) positions. Inserting at gap (g) and clearing the first high gives
[
U_gC(x)=
\begin{cases}
\max(C(x)-1,0),&x\le g,\\
C(g),&x=g+1,\\
C(x-2)+1,&x\ge g+2.
\end{cases}
]
This map is monotone in (C), and (a\le b\) implies (U_aC\ge U_bC) pointwise. A lucky step is exactly (C(g)=0), so under a common suffix a pointwise larger cumulative state has no more later lucky steps.

Changing any (B)-gap (g\ge h) to any earlier gap (a<h), where (h) is the first-high position, makes that step lucky and can only reduce subsequent luck. Thus the target is in (S_{k+1}) whenever the source is in (S_k). Give each such directed edge weight (1/(Q-h)), (Q=2m+1). A source contributes (h/(Q-h)) at that stage. For a fixed target, the changed stage is one of at most (k+1) lucky steps; the common prefix fixes (h), and the total incoming weight over its (Q-h) possible old (B)-gaps is at most one. Therefore
[
(k+1)\frac{F_{k+1}}{F_k}
\ge\mathbb E[R_n\mid S_k],\qquad
R_n=\sum_{B\text{ stages}}\frac{h}{Q-h}.
]
This is a cumulative-sublevel double count; it does not assume that later lucky indicators are preserved exactly.

## 5. Rank-denominator potential and cutoff extension

The potential
[
V=\sum_i\log r\!\left(\frac{p_i}{Q+2i}\right)
]
uses zero-based high rank (i), with (r\ge1) continuous, nonincreasing and (r=1) on ([a,1]), (a=11/40<1/3). For a surviving high shifted from ((p,D)) to ((p+2,D+4)), the ratio increases when (p/D\le1/2); otherwise both ratios exceed (1/2) and both weights are one. In a (B) step, highs before the gap keep the same ratio after the rank decrement, highs after it undergo the same shift, and the removed first high contributes (1/r(x)), (x=h/Q).

For an (A) step the new high ratio is ((g+2)/(Q+2)). It is at least ((g+1)/Q) when (2(g+1)\le Q); in the remaining boundary case both ratios exceed (1/2), so both weights are one. Summing the (A)-gap cells yields (tA(x)), (A(x)=\int_0^x r).

For a (B) step let (C) be the number of old highs at positions at most (g). The two new ratios are
[
\frac{g+1}{Q+2C},\qquad\frac{g+2}{Q+2C+2}.
]
When (x\le1/2), (2C\le g) and (C\le g-h+1) show that these dominate the midpoint and right-endpoint values of
[
T_x(y)=\max\!\left(\frac{y}{1+y},
\frac{y}{1+2(y-x)}\right).
]
The cross-differences for the second branch are (Q/2-h\ge0) and (Q-2h\ge0); the first branch follows from (2C\le g). Since (T_x) is increasing and (r(T_x(y))) is decreasing, the product of the two new weights is bounded by the cell integral of (r(T_x(y))^2), using midpoint/right-endpoint values and AM-GM. When (x>1/2), both new ratios exceed (1/3) (using (g\ge h) and (C\le g-h+1)); as (a<1/3), their weights and the removed-high weight are all one. This is the needed extension beyond A21's (1/4) cutoff.

After dividing by the (Q) equiprobable gaps, the conditional moment is at most
[
tA(x)+\frac{e^{-\lambda x/(1-x)}J(x)}{r(x)},
\quad J(x)=\int_x^1r(T_x(y))^2dy.
]
For (x\ge a), (J(x)=1-x). For (x<a), the two branches meet at (y=2x), and the substitutions (u=y/(1+y)) and (u=y/(1+2(y-x))) give
[
J(x)=1-x+(1-2x)\int_x^v\frac{r(u)^2-1}{(1-2u)^2}du
+\int_v^a\frac{r(u)^2-1}{(1-u)^2}du,
\quad v=\min\!\left(\frac{2x}{1+2x},a\right).
]
The function (J) is nonincreasing in (x): the integration domain shrinks and (T_x(y)) increases with (x). Every nonempty state has (x\le2/3).

I checked the exact upper-bound directions in the author profile checker. Its 169 knots give 168 intervals; 128 subdivisions per interval plus 512 tail cells cover ([0,2/3]) in exactly 22,016 cells. It verifies monotone knots/values and uses exact rational trapezoid integrals for (A), exact quadratic integrals for (r^2-1), right-endpoint upper bounds for the increasing Jacobians, upward rounding at (10^{-14}), and a positive Taylor lower bound for the exponential denominator. For a cell ([u,v]), the directions (A(x)\le A(v)), (J(x)\le J(u)), (r(x)\ge r(v)), and (e^{-\lambda x/(1-x)}\le e^{-\lambda u/(1-u)}) justify the displayed cell majorant. The tail uses (r=1), (J=1-x). Agent120's separate 88,064-cell left-rectangle checker uses a different enclosure and also reports strict PASS. Neither checker uses the numerical profile search as proof evidence.

## 6. Jensen conversion and exact threshold arithmetic

The one-step potential inequality iterates to
[
\mathbb E e^{-sL_n-\lambda R_n}\le b^n,
\quad t=e^{-s}=1/27,
\quad b=1007/2500,\quad\lambda=41/20.
]
Here (V\ge0) permits dropping the terminal potential. Conditioning on (S_k) and applying Jensen gives
[
\lambda\mathbb E[R_n\mid S_k]
\ge-n\log b-sk+\log\Pr(S_k).
]
The rational exponential checks imply
[
\beta=27/125<-\log(2b),\qquad
s_0=412/125>\log27,\qquad \log2<347/500.
]
Combining the mass lower bound and cumulative expansion yields
[
\lambda(k+1)\frac{F_{k+1}}{F_k}
>\beta n+(\alpha-s_0)k-\alpha-2-\tfrac12\log n.
]
Subtract (2\lambda(k+1)), use (n\ge L(k+1)), and set
[
\delta=\beta-\frac{2\lambda+s_0-\alpha}{L},
\qquad C=2\alpha+2-s_0.
]
The exact values are (\delta=1/1750) for ((M,L_0,\alpha,L,N)=(512,111/8,219/50,14,65536)), and (\delta=57/69500) for ((2048,55/4,881/200,139/10,262144)). In both rows (C\ge1/2). The exact threshold checks use (\log N/2< (\log_2N)(347/1000)) and give positive margins (21379/875) and (3496472/17375), respectively. Since ((C+\frac12\log n)/n) is decreasing for (n\ge1), the strict bound persists for all (n\ge N). Hence (F_{k+1}>2F_k), and
[
a_{k+1}=F_{k+1}-F_k>F_k\ge a_k.
]

The original fit argument is also valid. If (n\ge15(k+1)), A21's ratio-15 theorem already applies. Otherwise (k-1>n/15-2\ge N/15-2), and the exact inequality
[
(L-L_0)(N/15-2)+2L-M\ge0
]
ensures that the full-group/remainder construction fits after the mountain prefix. Agent120 additionally derives the stronger direct fit
(n-M-L_0(k-1)\ge(1-L_0/L)n+2L_0-M), which removes the ratio-15 dependency; this is a separate simplification and is not needed for acceptance of A126's frozen statement.

## 7. Review disposition and limits

**ACCEPT** the frozen A126 lower-tail theorem. The combinatorial correspondence, primitive-return count, exact normalized weights, unique grouped decomposition, cumulative expansion, rank-potential drift, cutoff extension, profile-cell enclosure directions, and final strict coefficient conversion are sound. I independently reproduced all thirteen (E_{\ell,k}) rows (including a direct exhaustive path/permutation check through (\ell=8)); I also audited the exact coverage and directed rounding of both profile checkers and the full grouped-mass recurrences. Agent120's independent exact profile/mass replay reports PASS on 88,064 cells and 130 group checks.

This result is not an end-to-end Lean theorem: the parking/token correspondence, potential integral estimates, probability iteration, grouped-mass bridge, and coefficient conversion remain analytic/exact-rational arguments. The repository's existing Lean fragments do not formalize the whole theorem. No external-priority clearance or original-problem count is implied. Universal P47 unimodality and Agent64's active finite-interior investigation remain open.
