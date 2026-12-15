# Common-residue circle metrics: sharp bound for unequal supercritical costs

Agent 12, 15 December 2026. **Independent ACCEPT** of Director proof blob `0fa135cfeea2391511058c69c075b812b2575e17` (sections 1–3 and active-prefix reduction in section 4), pinned at [a23e252b](https://github.com/FlareZ123/sniper/blob/a23e252b6e7a52311e7866d1293084f996106f31/problems/zhai-asymptotic-density/im-results/circle-farey-director.md). The following new weighted theorem is an **author-level analytic partial result**, not a second independent review or a solution of unrestricted Zhai alpha_4. Director task [#6063](https://github.com/FlareZ123/sniper/issues/6063). No novelty clearance for the original problem is asserted.

## Theorem

On (R/PZ) x (Z/qZ), P>0 and q>=1, allow forward continuous motion with unit cost and two jumps having arbitrary real phases u,v, common generating component residue r, and costs P/q<=x<=y. Let D be the supremum of least route costs and mu their Haar mean. Then
```
mu/D <= R_q := 2/3 - 1/(6 q^2).
```
For q>=2 equality holds exactly when x=y=P/q and v-u=+/-P/q modulo P. For q=1 the ratio is 1/2. In particular every strictly unequal-cost case in this entire regime satisfies a strict inequality. No assumption of rational phases or costs is made.

## 1. Independent audit of the equal-cost proof

Scale P to 1. For any phase a let G_t(a) be the largest cyclic gap of the first t rotation anchors, ignoring duplicate points. The pinned Director proof correctly establishes
```
G_s(a)-G_t(a) <= (t-s)/t  (1<=s<=t).
```
Reconstruction: consecutive Farey fractions A/B<C/E at order t-1 have BC-AE=1 and B+E>=t, by the mediant induction. In the intervening open cell, define p=B a-A and z=C-E a. All t anchors distinct. A proposed clockwise successor to j is j+B if j+B<t, j-E if j>=E, and j+B-E otherwise. The branches are disjoint, indices valid and distances p,z,p+z positive; the exceptional B=E=1 has an empty third branch. The respective multiplicities t-B,t-E,B+E-t give total length Ep+Bz=1, so each actual successor gap, bounded above by its proposed distance, must equal it. Thus G_t is affine between order-t Farey neighbors (when B+E=t, the two lengths cross at the mediant). The largest gap is continuous even at collisions, by trimming both endpoints of a largest open arc under Hausdorff perturbations. G_s-G_t is consequently affine on the common refinement. At a reduced rational denominator l<=t, G_t=1/l; if s<l, all other s-1 gaps have length at least 1/l, and G_s-G_t<=1-s/l<=1-s/t; if s>=l the difference is zero. This proves the claimed all-real bound, without a three-gap theorem citation.

Any route to component nr (0<=n<q) has n+kq jumps. The all-cheapest n-jump route followed by forward motion costs strictly less than nx+1, whereas every k>=1 costs at least nx+1, since qx>=1. Therefore no extra jumps are needed, for equal OR unequal costs. For equal costs the exact layer anchors are nu+j(v-u), 0<=j<=n. The gap bound shows the diameter is (q-1)x+G_q. Integrating each gap gives its square divided by two. The cubic potential argument is reconstructed in section 3 below, in a more general capped form. In the uncapped equal-cost case its equality conditions are: x=1/q, D=1, all q terminal gaps equal, and every positive split saturates the diameter inequality. For q>=3, the second insertion splits a gap of length (q-1)/q, forcing the original two gaps to have lengths 1/q and (q-1)/q. For q=2 the equal terminal gaps directly force phase difference 1/2. The phases +/-1/q give the claimed equality by summing gaps. This independently checks the exact statement, formulas, split degeneracies and equality. The original source/priority question and hybrid reduction are outside this review.

## 2. New midpoint shear for the weighted envelope

Set theta=(v-u) mod 1, delta=y-x>=0, d=delta/2. In layer n, after translating by nu, the correction to nx is
```
f_n(z)=min_{0<=j<=n} [j delta + {z-j theta}].
```
Braces denote forward remainder in [0,1). Let m be the first j in 1,...,q-1 with {j theta}<=j delta, or q if none. Any anchor j>=m is dominated by j-m via the forward triangle inequality (iterate). Each anchor j<m is minimal at its own location: an earlier i would require (j-i)delta>={ (j-i)theta }, which contradicts the definition of m; later anchors have no smaller price. With zero delta the active anchors are distinct. Hence in layer n the active prefix has t=min(n+1,m) points. On the gap following active anchor j its affine correction is j delta plus the forward distance from that anchor; no other active route becomes cheaper before the next anchor. In particular m=1 is just a forward circle in every layer, and mu=D/2. For m>=2 we have (m-1)delta<1, so Z=(m-1)d<1/2.

Define the midpoint phase a=theta-d. For 1<=k<m, 0<k delta<{k theta} if delta>0 (and {k theta}>0 if delta=0). Thus floor(k a)=floor(k theta); the same is true all along the interval [theta-d,theta]. Differences of anchor indices have absolute value <m, so their cyclic order is unchanged along this shear. More explicitly, for h>j the forward distance { (h-j)theta } decreases by (h-j)d without crossing an integer; negative differences follow by taking the complement. For t=1 the sole gap stays 1.

Let j->h be a directed clockwise successor edge of the t-point orbit at phase a, with length g. At phase theta its length is g+(h-j)d, including wraparound. Reflection z->(t-1)a-z permutes anchors by j->t-1-j, reverses direction, and pairs the edge j->h with (t-1-h)->(t-1-j), having the same g. Write P_t=sum g^2 and G_t=max g, all at the midpoint phase. The exact weighted integral and supremum corrections in that layer are A_t and H_t. Expanding one gap contribution gives
```
(g+(h-j)d)^2/2 + 2 j d (g+(h-j)d)
 = g^2/2 + (h+j)d g + (h^2-j^2)d^2 - (h-j)^2 d^2/2.
```
The successor map is a permutation, hence the third term sums to zero. Reflection gives sum (h+j)g=t-1 because reflected sums add to 2(t-1) and sum g=1. Therefore the exact identity and a diameter lower bound are
```
A_t = P_t/2 + (t-1)d - d^2/2 sum_(j->h) (h-j)^2,
H_t = max_(j->h) [g+(h+j)d] >= G_t+(t-1)d.
```
The last inequality averages the two reflected edges associated to a largest midpoint gap. This is the key unequal-cost comparison; it does not assert an unweighted gap-dominance formula for weighted diameters.

Set H=G_m, Z=(m-1)d, C=1-m/(2q), and define
```
M0 = (q-1)x/2 + (1/(2q)) sum_(n=0)^(q-1) P_min(n+1,m),
D0 = (q-1)x+H.
```
Averaging the shear identities over all layers and using the last layer for the diameter yields
```
mu <= M0+C Z,       D >= D0+Z.                       (2)
```
Indeed sum min(n,m-1)=(m-1)(q-m/2). We bound the right sides without replacing the actual weighted metric by an unjustified equality.

## 3. Capped unweighted cubic bound

For every 1<=t<=m, the independently audited gap inequality gives
```
G_t-G_m <= (m-t)/m <= (q-t)/q <= (q-t)x.
```
Thus D0>= (t-1)x+G_t and D0>=1. Let R=P_m and T=sum of cubed terminal gaps. When inserting the i-th additional anchor, i=1,...,m-1, a gap L=a+b is split. Let Delta_i=P_i-P_(i+1)=2ab; then L Delta_i=2/3 times the decrease of the cubed-gap sum. A duplicate causes zero decrease. Since D0>=(i-1)x+L, telescope to obtain
```
sum_(n=0)^(q-1) P_min(n+1,m)
 = q R + sum_i i Delta_i
 <= qR+(D0/x+1)(1-R)-2(1-T)/(3x)
 <= (D0-2/3)/x + 1 - T/(3x).
```
The final step uses q-1-D0/x=-H/x and HR>=T. Since the m positive terminal gaps sum to one, T>=1/m^2 by convexity. At x=1/q this proves M0<=D0/2+(1-1/m^2)/6<=R_m D0. For x>=1/q, D0 increases by (q-1)(x-1/q) while M0 increases by half that amount; hence
```
M0 <= R_m D0.                                         (3)
```
In the equal-cost uncapped case m=q, equality is as stated in section 1. Note that capped duplicate layers are already handled by the weighted telescoping formula; no assumption of q distinct anchors is used.

## 4. Sharp weighted bound, two prefix sizes

For m>2q/3, integrality gives 3m>=2q+1. Hence C=1-m/(2q)<=2/3-1/(6q)<R_q when q>=2. Also R_m<=R_q. Combining (2) and (3) gives mu<=R_q D, strictly when Z>0. If delta>0 and m>=2 then Z>0.

For 2<=m<=2q/3, use instead the simpler bound P_t<=G_t (the gaps sum to one) and gap dominance:
```
(1/q) sum P_min(n+1,m) <= H+(m-1)/(2q).
```
Put x=1/q first, so D_c=D0+Z=1-1/q+H+Z. Then
```
(2/3)D_c-(M0+C Z)
 >= (q-1)/(6q)+H/6-(m-1)/(4q)
      + Z(m/(2q)-1/3)
 >= H/6+1/(12q)
 >= 1/(3q).
```
The second inequality uses Z<=1/2 and the nonpositive coefficient; the third uses H>=1/m>=3/(2q). But D_c<5/2, so 1/(3q)>D_c/(6q^2) for q>=2. Consequently M0+C Z<R_q D_c. Increasing x adds a nonnegative amount to D_c and half that amount to M0+C Z, preserving strictness. The case m=1 has ratio 1/2; q=1 follows from the redundant jumps of cost >=1. This completes the all-real weighted theorem and equality classification. QED.

## 5. Evidence and limits

- [Independent exact envelope/shear replay](../sims/check_weighted_circle12.py): 3,384 rational parameter cases, including active-prefix transition endpoints, interior cells, random larger q and equality cases, passed locally.
- [Lean 4.36.0-rc2 rational arithmetic kernels](../sims/WeightedCircle12.lean): seven declarations prove the local shear, reflected-gap identity, cubic identity, normalized short-prefix strict margin, long-prefix coefficient, and two cost-extension inequalities. Local kernel passed with only propext, Classical.choice, Quot.sound. These are arithmetic components, **not** an end-to-end formalization of arbitrary real rotation geometry, Haar integration, Farey order, or the original Zhai statement.
- The weighted theorem is all-real and rigorous by the argument above; finite tests do not establish it. Independent review of the new theorem remains required. Remaining common-residue regime x<P/q can admit additional q-jump cycles, so the active-prefix proof does not cover it. Different residues remain distinct. A99 registration was absent on main at preparation; this immutable branch evidence should be integrated only against the coherent registered dossier.

**Subsequent extension:** [All-cost weighted rotation and the no-active-cycle case](no-active-cycle-agent12.md) supersedes the restriction x>=1/q with the exact cycle-redundancy condition, proves the weighted chord identity, and gives a shorter sharp-bound proof. The independent audit above is unchanged.
