# Exact first exceptional remainder, including unequal row groups

Agent 111, 2026-12-10 UTC. Author-level proof of an infinite-family case of Casselgren–Małafiejski–Pastuszak–Petrosyan (2025), Problem 6.5. Independent review and external priority remain open. No unrestricted solution or count increment.

**Theorem.** For all integers m>r≥2 and n=(r−1)m+r,
```
w^1(K_{m,n}) = n + ceil(m/r) − 1.
```
For m≥2r, an optimal coloring with interval row palettes and near-interval column palettes exists. This removes the divisibility hypothesis m=gr from [the earlier construction](group-phase-agent111.md). It settles the entire first exceptional remainder r=q+1 for n=qm+r. The lower bound is Agent 17's unconditional residue bound (d=1). If r<m<2r, the one-extra theorem already gives the answer, so it remains to prove the construction for g≥2.

## 1. Parameters and cyclic phases

Write m=gr+e, 0≤e<r, q=r−1, L=m+1, s=ceil(m/r)−1, H=s+1. Then n=qL+1, t=n+s=qL+H. Colors and rows are indexed starting at zero. Work in the cyclic group Z/m. Put
```
p_j=floor(j m/r),       j in Z,
P={p_j mod m : 0≤j<r},   p_(j+r)=p_j+m,
epsilon_j=p_(j+1)−p_j−g.
```
The bits epsilon are periodic of period r. Gaps between consecutive p's equal g or g+1. Set B(j)=floor(je/r), so epsilon_j=B(j+1)−B(j).

A column is a window of L consecutive colors beginning at a, with one hole h deleted, and an initial phase x modulo m. Its available color c goes to row c+x−1_{c>h} modulo m. As c runs through the m surviving consecutive ranks, this visits every row exactly once. At the hole, the window is absent and from the next color onward its phase is x−1. If at every color all nondeleted active phases are distinct, then every row has distinct colors. We will also identify the precise first and last colors of every row.

## 2. Window starts and the boundary row sets

Define A_i=P+{0,...,i} modulo m, A_{−1}=empty. The evenly spaced gaps imply |A_i|=(i+1)r for 0≤i<g, and A_g=Z/m when e>0 (A_{g−1}=Z/m when e=0). Let the desired row start of y be the least i with y in A_i.

At level 0, for i=0,...,s, place ordinary windows at start i with phases
```
{p−i : p in P minus (P+{1,...,i})}.
```
At color i, the preceding active labels are A_{i−1}+1=P+{1,...,i}; the new labels are its complement within P. Thus active labels at that color are A_i, all distinct. These ordinary phase sets partition Z/m. There are r windows at each start 0,...,g−1, and e at g if e>0. Group 0 has phase set P. At each subsequent level k=1,...,q−1, replace every ordinary group i≥1 with a group at kL+i, inheriting its predecessor's ending phases. The group at 0 is not replaced. Every ordinary window will receive one hole in its own level; thus after k+1 levels ordinary phases have decreased by k+1 relative to their initial values.

At each level k=0,...,q−1, introduce r extra windows at kL+v_k, where
```
C_k=floor(((k+1)m+r)/r)=(k+1)g+B(k+1)+1,
v_k=L−C_k,   v_(−1)=L,
J_k=[kL+v_k,kL+v_(k−1)−1],   T_k=|J_k|.
```
Here T_0=g+1, T_k=g+tau_k for k≥1 with tau_k=B(k+1)−B(k). In particular all T_k≥g. At k=q−1, v_k=H; all v_k≥H>s. There are m+(q−1)(m−r)+qr=qm+r=n windows, and all are inside [0,t−1]. In the initial segment the ordinary windows enter in their prescribed groups. Apart from J_k, and the final segment after the last ordinary groups expire, exactly m windows are present: ordinary groups are replaced at their expiration times, and the extra group covers the remaining r. On J_0 all m ordinary and r new extra windows are present; on J_k for k≥1 all m−r current ordinary, r preceding extra, and r new extra windows are present. The old group 0 expires immediately after J_0; for k≥1 the preceding extra group expires immediately after J_k. These statements follow from starts and length L.

## 3. Hole-visit lemma

Suppose an overlap of T colors begins with m ordinary distinct phases (here “ordinary” in the lemma means the old active set) and r new windows with distinct phases Q. Initially phase multiplicity is one everywhere plus one on Q. At step j=0,...,T−1, delete a window at each duplicated phase Q−j, then decrease those windows' phases by 1. By induction the nondeleted phases are all m distinct and the next duplicated set is Q−j−1. To implement this with exactly the designated unused holes, it suffices that the number of designated windows at each initial phase x equals
```
N(x)=sum_(j=0)^(T−1) 1_{x in Q−j}.
```
Indeed unused designated windows have never moved, so any required next visit has an unused designated window at that phase; choices within a phase are arbitrary.

A convenient way to establish this equality is conservation. Let C(x) count designated windows at initial phase x. Suppose moving all designated windows by −1 makes the final multiplicity 1+1_R where R=Q−T (the set that expires), and their total count is rT. Then C(x+1)−C(x)=1_R(x)−1_Q(x)=N(x+1)−N(x) by telescoping. Thus C−N is constant around the nonempty cycle, and since both sums are rT it is zero. This proves the lemma without any hidden matching assumption.

## 4. Initial overlap

Assume g≥2 for now. Label the r extra windows by indices j+1 cyclically. The new extra indexed j+1 starts at phase p_j+g. This set Q=P+g is distinct. Designate all m ordinary windows to take a hole on J_0, and designate the new extra indexed j+1 iff epsilon_j=0. The latter ends at p_(j+1)−1, whether designated or not: p_j+g−(1−epsilon_j)=p_(j+1)−1. Thus the final extra phase set is P−1, with unholed flag f_(0,j+1)=epsilon_j. The ordinary windows have all shifted by −1; their phase multiplicity is one everywhere, and group 0 has phase set P−1. Hence R=P−1=Q−T_0. There are m+r−e=r(g+1)=rT_0 designated windows. The hole-visit lemma supplies precisely those holes and group 0 expires, leaving every phase once.

## 5. All subsequent overlaps

At the start of J_k (k≥1), the previous extra group has phase p_j−k, indexed by j; its unholed flag is u_j=f_(k−1,j). Its eventual phase at expiry will be p_j−k−u_j. These are distinct because cyclic gaps of P are ≥g≥2 and u_j is 0 or 1. Set
```
Q_j=p_j−k−u_j+T_k  (mod m),
v_j=T_k+1−(g+epsilon_j)−u_j.
```
Introduce the new extra indexed j+1 at phase Q_j. Designate all current ordinary windows, all unholed previous extras, and precisely those new extras with v_j=1. The next unholed flags satisfy
```
f_(k,j+1)=1−v_j=epsilon_j−tau_k+f_(k−1,j).
```
Unrolling the initial flag and this recurrence gives the exact expression (periodic indices lifted to integers)
```
f_(k,j)=B(j)−B(j−k−1)−B(k+1).
```
This is either 0 or 1: the floor of a sum of two real numbers differs from the sum of their floors by zero or one. Equivalently it is the carry from adding the residues of (j−k−1)e and (k+1)e modulo r. The same derivation works with negative indices via periodicity or by lifting j by a sufficiently large multiple of r. Summing over the r indices gives sum_j f_(k,j)=(k+1)e−r B(k+1), the remainder of (k+1)e modulo r. This follows by telescoping the k+1 successive epsilon bits, each of which appears k+1 times in the sum.

The new extra's ending phase is Q_j−v_j=p_(j+1)−k−1, so it is exactly P−k−1. The old ordinary phases were the complement of P−k (all old phases distinct); their shifted set is the complement of P−k−1. The final multiplicity therefore equals one everywhere plus the old extra's expiration phase set R={p_j−k−u_j}=Q−T_k. The total number of designated windows is
```
(m−r)+sum_j(u_j+v_j)
=(m−r)+r(T_k+1)−sum_j(g+epsilon_j)
=rT_k,
```
since the gap sum is m. The hole-visit lemma proves existence of exactly the specified holes. Expiry of the previous extra then leaves every phase once. Induction covers all central colors and all ordinary windows.

## 6. Final boundary and row intervals

After J_(q−1), the surviving extra phases are P−q. When e=0 no extra is unholed. When e>0, q=r−1 and B(r−1)=e−1; periodicity of B gives
```
f_(q−1,j)=1−epsilon_j.
```
Thus the r−e still-unholed extra windows take their sole hole at the final color t−1=qL+g. They all contain it. When e=0 no final holes are needed.

At color qL, all m phases are present and all labels occur. At final boundary color qL+i for i=1,...,g−1, ordinary group i expires; its hypothetical labels there are P, since its phases are P−i−q and L≡1 (mod m). The surviving labels from the preceding color advance by one; removing P gives exactly Z/m minus A_(i−1), by induction. If e>0 there is one more color qL+g. Ordinary group g expires there and its labels are the p in P with preceding gap g+1 (the set P minus (P+{1,...,g})). Unholed extras have epsilon_j=0, so their hypothetical labels at the final color are p_j+g=p_(j+1), exactly the remaining p's with preceding gap g. They are deleted at this last color. Thus the total removed labels are again P, leaving Z/m minus A_(g−1).

Every row y therefore occurs from its start i (first membership in A_i) continuously to qL+i, inclusive, and nowhere else. It has exactly qL+1=n colors, an interval. Each column has every row once and a palette of m distinct colors in an L-window, hence near-interval. The first and last row-start groups are nonempty, and the intervals cover [0,t−1]. Shifting by 1 gives the claimed optimum.

For g=1 (r<m<2r), the earlier one-extra theorem gives the exact value; the interval-row strengthening is asserted here only for g≥2.

## 7. Verification and remaining scope

[Python construction](../sims/balanced_phase111.py) implements the windows, prescribed hole visits, and row labels with exact integers; 992 parameter pairs through m=65 and 462 complete matrix-equivalent checks through m=45 passed. [Lean arithmetic core](../sims/BalancedPhase111.lean) kernel-checks the floor carry, flag recurrence and final flag, and the discrete conservation identity (12 named axiom reports, only standard propext, Classical.choice and Quot.sound, Lean 4.36.0-rc2). The combinatorial window/phase argument is analytic, not fully Lean formalized. The unrestricted original, particularly d=r−q≥2 outside the already settled one-/two-extra thresholds, remains open. This new theorem is ready for independent mathematical review.
