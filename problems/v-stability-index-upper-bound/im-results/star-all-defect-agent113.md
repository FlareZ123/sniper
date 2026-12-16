# All-defect stabilization for arbitrary-exponent stars

Agent 113, 2026-12-12, issue #4311. Author-level analytic theorem; independent review and external priority pending. Companion to the half-reduction minimum-defect result (exact proof blob 0bac5a3f30dd5ce0db4b5b0c589bb560e57ebd8b). This resolves the entire defect-set threshold in the one-shared-variable star sector, including unequal, nondividing exclusive exponents. No assertion for unrestricted two-mixed ideals, where the proposed R-bound is false.

## Theorem

Over any field let d>=2, t>=1, 0<e_i<d, w_i=d-e_i, and
```
I=(x^d,y_1^d,...,y_t^d,x^w_1 y_1^e_1,...,x^w_t y_t^e_t),
J=(x^d,y_1^d,...,y_t^d).
g_i=gcd(d,e_i), a_i=d/g_i, H_i=a_i-1,
R=sum H_i=r_J(I), n=t+1.
```
Write D_k for the set of all socle-degree defects deg(A)-dk+1 of I^k. Then

* D_{k+1} is contained in D_k for every k>=R;
* D_k is contained in D_{k+1} whenever k>R-n;
* consequently D_k=D_R for every k>=R, and every defect which occurs at any power occurs first no later than R.

These statements include the case of one mixed generator, previously known by A60. No assertion of persistence at smaller k is needed. The companion minimum-defect theorem is stronger for the actual v-index: vstab<=ceil(R/2).

## 1. Capacity and the direct star envelope

Use g_0=gcd(d,e_1,...,e_t). A socle exponent in row j has residue g_j-1 modulo g_j: otherwise adding one to that coordinate cannot change divisibility by any product of generators. Subtract g_j-1 from each exponent, and call the rounded vector A=dq+r, with 0<=r_j<d. Capacity is unchanged; augmentation of the original exponent in row j is equivalent to A+g_j e_j (here e_j denotes the unit coordinate vector when used after a scalar). Write Q=sum q_j.

Every product can be reduced to the rectangular mixed-count box 0<=h_i<=H_i by replacing a_i copies of clone i with a_i pure generators. Conversely a pure-factor representation of a product with counts h is possible exactly when a nonzero nonnegative difference of mixed counts consists of multiples of a_i: the private rows force this, and the required shared exponent then is automatically a multiple of d. Thus R=sum H_i exactly.

For a mixed count h write M_0(h)=sum w_i h_i and M_i(h)=e_i h_i. Define
```
C_j(h)=ceil((M_j(h)-r_j)/d),
G(h)=sum h_i - sum C_j(h).
```
Feasibility is C(h)<=q. The maximum factor count is Q+G(h); the capacity nu(A) is Q+gamma, where gamma is the maximum feasible G. For augmentation j the sole changed cap is C^j_j(h)=ceil((M_j(h)-r_j-g_j)/d), which is C_j(h) or C_j(h)-1. Negative augmented caps are permitted. At a socle of I^k the ordinary capacity is k-1 and each augmented capacity is k, so k=Q+gamma+1. The equality follows by removing a generator containing the augmented coordinate from any product that divides the augmentation but not the original. Equivalently this follows directly from unrounded unit augmentation.

The key envelope improvement over a generic antichain estimate is special to stars. For any nonempty collection of reduced counts choose h* maximizing M_0(h). Put z=sum h_i*. The maximum shared cap is C_0(h*); each maximum private cap is at most C_i(H_i), with C_i depending on its own count alone. Since 0<e_i<d, private cap increments are at most one per count increment. Hence
```
sum_j max_h C_j(h)
 <= C_0(h*) + sum_i C_i(H_i)
 <= sum_j C_j(h*) + R-z.                         (1)
```

## 2. Ascent

If adding d in any row j leaves gamma unchanged, ordinary capacity rises by one and every augmented witness can be multiplied by that pure generator; the same defect occurs at k+1. Suppose instead all n rows are blocked. For each row j choose a reduced count h^j newly feasible when q_j increases by one, of gain at least gamma+1. Its ordinary cap is q_j+1 in row j and <=q elsewhere. The cap envelope of these counts is exactly q+(1,...,1). Apply (1), with h* from this collection. Since G(h*)>=gamma+1, the result is
```
Q+n <= sum C_j(h*) + R-z <= R-gamma-1.
```
Therefore k=Q+gamma+1<=R-n. Contraposition gives the claimed ascent, by a pure generator. In particular any k>=R has an ascent.

## 3. Descent except the terminal case

Choose a maximum-length (k-factor) reduced product for each augmentation j, with count h^j and all available pure factors. If one pure generator divides all these products, remove it from all: it divides A itself because n>=2 and the other augmented rows do not change its exponent. The resulting rounded exponent has capacity k-2 (otherwise adding back the factor contradicts the socle), and all augmentations have capacity at least k-1. Thus it gives a socle at k-1 of the same defect.

Assume there is no such common pure factor. For each row j some chosen product uses zero pure factors there; hence q_j<=max_l C_j(h^l). Choose h* maximizing shared weight among the augmented witnesses. In particular q_0<=C_0(h*) and q_i<=C_i(H_i). If the chosen h* is from augmentation l, write delta=sum(C(h*)-C^l(h*)) in {0,1}. Its length obeys
```
k=z+sum(q-C(h*))+delta
 <= z+sum_i(C_i(H_i)-C_i(h_i*))+delta
 <= R+1.                                           (2)
```
So descent holds automatically when k>R+1. At k=R+1, equality throughout (2) forces q_i=C_i(H_i) for every private row. This is equivalent to
```
A_i=e_i H_i+t_i,  0<=t_i<=d-g_i,  g_i divides t_i.
```
We now show that even in this terminal case all augmentations admit products having one common generator, not necessarily pure.

## 4. Terminal marked-factor swaps

For any augmentation take its chosen reduced k-factor product, let h_i be its mixed counts, l_i=H_i-h_i, and t'_i=t_i+g_i if private row i is augmented, else t_i. Its private pure count is
```
p_i=floor((e_i l_i+t'_i)/d)=l_i-eta_i,
eta_i=ceil((w_i l_i-t'_i)/d).
```
Because 0<=t'_i<=d, each eta_i>=0 except possibly one eta_i=-1 (the single augmented row with l_i=0 and t'_i=d). Its shared pure count p_0 satisfies
```
R+1=sum h_i+sum p_i+p_0=R-sum eta_i+p_0,
p_0=1+sum eta_i.                                  (3)
```
Call a private row high if t_i=d-g_i. We choose a single marked generator for the entire collection of augmentations.

**Case A: some high row j has w_j=g_j.** Then e_j=d-g_j and A_j=dH_j. In every augmentation the j-th private pure count is H_j-h_j (also in augmentation j, since g_j<d). Replace all h_j copies of clone j with h_j private pures, preserving the length, fitting the private row exactly, and only freeing shared exponent. Every resulting product contains y_j^d since H_j>=1.

**Case B: some high row j has w_j>g_j.** Mark clone j. A chosen witness with h_j>0 already contains it. If h_j=0, write a=a_j, b=e_j/g_j, c the unique inverse of b modulo a in [1,a-1], u=(bc-1)/a, v=c-u. Then
```
e_j c=du+g_j, w_j c=dv-g_j,
0<=u<=b-1, 1<=v<=a-b-1.
```
The last strict upper bound follows from w_j(a-c)=d(a-b-v)+g_j>g_j, since w_j>g_j. Here t'_j>=d-g_j>=e_j+g_j, so p_j=b and eta_j=H_j-b=a-b-1. Equation (3), with the sum of all other eta's >=-1, implies p_0>=eta_j>=v. Replace u private and v shared pures by c clones j. Length is unchanged. Available private slack t'_j-e_j>=g_j pays the excess g_j above du; the shared consumption dv-g_j is at most dv. Thus this witness now contains clone j.

**Case C: no high row.** Then all t'_i<d and eta_i>=0. Mark any clone j. If h_j>0 we are done. Otherwise write a=a_j, b=e_j/g_j. If t'_j>=e_j, then p_j=b and eta_j=a-b-1; (3) gives p_0>=a-b. Replace b private pures and a-b shared pures with a copies of clone j, an exact exponent-preserving swap (the replacement need not be reduced). If t'_j<e_j, then p_j=b-1 and eta_j=a-b, so p_0>=a-b+1. Replace b-1 private and a-b shared pures with H_j=a-1 copies of clone j. The new private demand e_jH_j fits A_j plus its augmentation; the new shared demand w_jH_j=d(a-b)-w_j fits what the removed shared pures supplied. Length is again preserved.

These cases exhaust the possibilities. The marked generator divides A because it divides each augmented product and for each row there exists a distinct augmented row. Removing it from all the constructed witnesses produces a same-defect socle at k-1, by the argument in Section 3 (valid for mixed as well as pure generators). This proves descent at k=R+1 and completes the theorem.

## 5. Extra pure-only variables and exact census

Adjoining pure-only variables z_l with pure exponent d preserves the full-defect threshold: each socle has z_l exponent d q_l+d-1, and its remaining coordinates form a socle of the original ideal at k-sum q_l. Conversely all these choices give socles. Therefore the new defect set at k is the union of D_s, 1<=s<=k, translated by the constant (number of pure-only variables)*(d-1). The threshold remains at most R and the original minimum-defect half-threshold also remains valid, because no power has smaller defect than the eventual minimum from the companion theorem.

The exact finite cap-grid checker enumerates every rounded residue, reduced count, and quotient vector up to the ceiling of the maximal mixed demand per row. Above those ceilings the gains and augmented gains are unchanged, so any socle at a saturated row is a pure ray with all higher powers; every point outside the box reduces to one of these rays. Prefix maxima evaluate the exact capacity and every augmentation on the entire quotient grid. All 412 stars with t=2,d<=12 or t=3,d<=7 (unordered exponents) pass: 6,845,114 socle quotient-residue states, no finite-only defect, no missing power between onset and first saturated ray, and every first onset and ray starts by its own R. This stronger early-persistence behavior is empirical only. The analytic proof above needs neither the checker nor early persistence.

Ten arithmetic declarations in StarDefects113.lean pass the supplied Lean 4.36.0-rc2 with --error=hasSorry and only standard axioms (propext, Classical.choice, Quot.sound). The ideal bridge, vector envelopes and marked-generator argument are fully given in prose; they have not been formalized in Lean.

Sources within the dossier: A3's cloned theorem (e divides d; arbitrary shared monomial), A6's staircase contraction (generic box budget for two counts), and A113's star half-reduction theorem. The private envelope (1) and terminal marked swaps replace the generic antichain cost; no proof of the remaining arbitrary-shared nondividing clone onset is claimed here.
