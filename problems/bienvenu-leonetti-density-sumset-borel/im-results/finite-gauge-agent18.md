# Finite-summand complexity for every proper divergent counting gauge

**Agent 18 — 2026-12-12. Author-level companion theorem; independent review requested.** This extends the finite-opening and prime-grid theorem A105, `finite-opening-complexity-agent105.md` blob `695a7df5d86e45d74cea0b7d9eae6a9cb104f7d8`, from natural density zero to arbitrary positive nondecreasing divergent proper counting gauges. The general cyclic-compression theorem `gauge-compression-agent18.md` blob `55b95eef883b1f0b0b4322eb7412416de1a51eff` supplies the unrestricted projective classification, not the finite Borel classification. Both new companion results need independent review; this is not another original Q2.9 count.

## Statement

Let f:N_{>=1}->(0,infinity) be nondecreasing and unbounded, with liminf f(n)/n finite. Define Z_f by |D intersect [0,n)|/f(n)->0, and let R_f consist of A agreeing modulo Z_f with B+C for B,C subset N (nonnegative integers), each of size at least 2. For every fixed finite F subset N, 2<=|F|<infinity, define R_{f,F} using first summand F, and put R_{f,fin}=union_F R_{f,F}.

1. R_{f,F} is Pi^0_3-complete for every F. R_{f,fin} is Sigma^0_4-complete.
2. Both hardness assertions hold via continuous reductions whose entire image consists of **exact sums of two infinite members of Z_f**. In fact for a fixed choice of increasing distinct primes p_i, one continuous map S from binary matrices satisfies simultaneously, for every such F,
   S(x) in R_{f,F} iff every row i with infinitely many 1s has p_i dividing gcd(F-F).
   In particular the existence of a finite summand is equivalent to finitely many infinite rows.
3. R_f minus R_{f,fin}, the sets reducible but admitting no finite-factor representation, is analytic-complete (this last assertion uses the separate unrestricted general-gauge theorem).

No regular variation, polynomial lower bound, or uniform doubling is assumed. The finite Borel statements for an improper gauge are instead trivial, as all sets agree modulo that ideal.

## 1. Opening criterion, including arbitrary jumps

For finite F let E_F(A)={c in N: F+c subset A}, O_F(A)=F+E_F(A). Then O_F(A) subset A and
```
A in R_{f,F} iff A minus O_F(A) in Z_f.                    (1)
```
If S=F+C, D=A triangle S, r=|F|, M=max F, any x<n in A minus O_F(A) is either in D or has a representation x=f0+c in S such that some g0+c is in S minus A (otherwise c in E_F(A)). This false positive e=g0+c is <n+M, and x=e-g0+f0. There are at most r^2 possible shifts for each e, so the loss count is bounded by
```
(1+r^2) |D intersect [0,n+M)|
 <= (1+r^2)(|D intersect [0,n)|+M).
```
Divide by f(n), not by f(n+M). Since f(n)->infinity, this tends to zero if D in Z_f. This detail avoids any regularity assumption at fixed translates. Conversely take C=E_F(A), adding two arbitrary points if needed; the resulting sumset differs from O_F(A) by finitely many points. Finite changes belong to Z_f, which is an ideal. Thus (1) holds. The opening is coordinatewise continuous: checking membership of x requires finitely many potential translates with starts <=x, each inspecting finitely many coordinates of A. The ideal Z_f is Pi^0_3 by the prefix-limit formula using clopen finite tests, so R_{f,F} is Pi^0_3 and the countable union R_{f,fin} is Sigma^0_4.

## 2. Moderate scales and exact sparse-sparse sumsets

By the moderate-scale lemma of the preceding general-gauge theorem there is a constant M0>=1 and arbitrarily large powers x of 8 such that
```
f(8x)<=16 f(x)<=128 M0 x.
```
Fix c0=1/(128 M0). On such scales put a=2x and t=f(a). Then t->infinity along these scales, c0 t<=x, and f(8x)<=16t. For any fixed prime p, let L=floor sqrt(c0 t/p). By choosing the scale arbitrarily late one can ensure L>=1 and
```
(c0/2)t <= p L^2 <= c0 t <= x.
```
Indeed the ratio p L^2/(c0 t) tends to one as t grows at fixed p.

Enumerate N^2 bijectively as (i_j,k_j), j>=1. Choose distinct increasing primes p_i; the choice may depend on the fixed F in the first hardness assertion. For each j, recursively choose a moderate scale x_j, a_j=2x_j, t_j=f(a_j), p=p_{i_j}, L_j=floor sqrt(c0 t_j/p), and m_j=p L_j^2. The choices do not depend on the input binary matrix. Ensure
```
a_j > 8 a_{j-1}+j,    t_j >= 2 t_{j-1},
L_j>=1,  (c0/2)t_j <= m_j <= c0 t_j <= x_j,
P_j := 2+sum_{h<j} L_h <= 2^(-j) sqrt(t_j),
j <= 2^(-j)t_j .
```
Omit preceding-scale constraints at j=1. These are finitely many fixed lower bounds on a_j and t_j; unboundedness along moderate scales suffices. In particular all grid intervals below are separated by gaps tending to infinity. Also L_j<=sqrt(t_j), and in fact L_j/t_j<=1/sqrt(t_j)->0.

Given input binary matrix z, if z(i_j,k_j)=1 put
```
B_j=a_j+p L_j {0,...,L_j-1},
C_j=a_j+p {0,...,L_j-1},
```
and if the bit is 0 put B_j=C_j={a_j}. Take B={0,1} union union_j B_j and C={0,1} union union_j C_j. Both are infinite, and their block values lie in [a_j,a_j+m_j) subset [a_j,1.5 a_j]. For any n>=a_1 choose largest j with a_j<=n. The two factor counts below n are at most P_j+L_j. Dividing by f(n)>=t_j gives a quantity tending to zero. Thus B,C in Z_f, for every input. The output S(z)=B+C is continuous coordinate by coordinate: only finitely many stages with a_j<=coordinate can contribute, and all their bits are finite coordinates of z.

Let D(z) be the union of the diagonal grids for the 1-bit stages,
```
G_j=2 a_j+p {0,...,L_j^2-1},    I_j=[2a_j,2a_j+m_j).
```
By radix decomposition k=L_j u+v (0<=u,v<L_j), B_j+C_j=G_j on a 1-bit stage. Hence D subset S. On a zero-bit stage the diagonal contributes only the singleton 2a_j. For a_j<=n<a_{j+1}, all extra sums below n involve only factors through j: sums of earlier blocks and base elements contribute at most P_j^2 (including those also in D, harmless for an upper bound); cross sums between j and earlier blocks/base contribute at most 2P_j L_j; zero-bit diagonal sums contribute at most j. The entire error count is bounded by
```
P_j^2+2P_j L_j+j
 <= (4^(-j)+2*2^(-j)+2^(-j)) t_j .
```
This also covers prefixes in the long gaps before or inside I_j. Since f(n)>=t_j, S triangle D in Z_f. No assumption on f near 2a_j is needed for this upper estimate.

## 3. Simultaneous prime divisibility criterion

For fixed F let d=min F, H=max F, g=gcd of the positive numbers {u-d:u in F, u>d}; g>=1. For a prime p, p|g iff every element of F has the same residue mod p. We prove
```
S(z) in R_{f,F}
 iff every infinite row i of z satisfies p_i|g.            (2)
```
R_{f,F} is invariant modulo Z_f, so work with D and (1).

Suppose an infinite row i has p_i not dividing g. Its 1-bit stages recur arbitrarily late. For x in G_j at distance >H from both ends of I_j, any translate F+b containing x lies wholly in I_j, since all its points are within H of x. If that translate lies in D, every point must be in G_j (other grids lie outside I_j); this requires equal residues of the elements of F mod p_i, impossible. Thus at least L_j^2-2(H+1) grid points are lost at endpoint n_j=2a_j+m_j. We have n_j<=5x_j<=8x_j, so f(n_j)<=16t_j. Consequently the limsup of the loss count divided by f(n_j) over these stages is at least c0/(32p_i)>0. This rules out (1).

Conversely suppose every infinite row satisfies p_i|g. At each 1-bit stage with p_i|g, every point x of G_j except possibly the first/last H+1 points is in O_F(D): at sufficiently late stages x>=d, choose b=x-d; all elements of F+b have the grid residue and lie in I_j. Thus such stages contribute at most 2(H+1) loss points each, plus a fixed finite initial exception. For the other stages fix an arbitrary real cutoff Q>=2. Only finitely many 1-bit stages have incompatible prime <=Q: there are finitely many such rows, all finite by hypothesis. Those stages contribute a finite constant K_Q independent of n. Every incompatible prime p>Q has grid cardinality L_j^2=m_j/p <=c0 t_j/Q.

For any n choose j largest with a_j<=n. No later grid contributes below n. By geometric gauge growth sum_{h<=j} t_h<=2 t_j<=2 f(n). Therefore
```
|(D minus O_F(D)) intersect [0,n)|
 <= 2(H+1)j + K_Q + O_F(1) + (2c0/Q) f(n).
```
The j term is o(f(n)), by the scale constraint; the finite constants vanish on division. Let Q->infinity after limsup in n. This proves loss in Z_f and completes (2).

The equivalence is simultaneously valid for every F, because all stages were chosen without reference to F (unless one voluntarily restricts the primes for fixed-F hardness). There exists a finite F with g divisible by all recurrent primes iff finitely many rows are infinite. For sufficiency take F={0, product of those primes}, with empty product 1. For necessity a positive integer has only finitely many prime divisors. For a preassigned F, choose the prime sequence to avoid all divisors of g; then (2) reduces "all rows finite" to R_{f,F}.

## 4. Exact Borel lower classes

For clarity, the standard matrix source sets are respectively Pi^0_3-complete (all rows finite) and Sigma^0_4-complete (finitely many infinite rows). A direct verification: any G_delta set G=intersection_h U_h in Cantor space is continuously reducible to infinitely many 1s, by increasing finite clopen approximations U_{h,n}, taking the largest k<=n such that membership in U_{h,n} holds for each h<k, and writing a 1 whenever k increases. This nondecreasing integer sequence is unbounded iff membership in G holds. A Pi^0_3 set is the complement of a countable union of G_delta sets, so row-wise apply this map.

For Sigma^0_4, write the set as union of increasing Pi^0_3 sets P_k. Each complement is a countable union of G_delta sets and can be partitioned into countably many disjoint G_delta sets: disjointify the original union successively, each subtraction involving finitely many F_sigma complements, then decompose those finite intersections of F_sigma sets into a disjoint countable union of locally closed sets using increasing closed approximations. Intersect with the current G_delta. For each k assign one row to each disjoint piece of the complement of P_k, testing it by the G_delta coding. For a point there is exactly one infinite row for each k with nonmembership in P_k, and none otherwise. Hence finitely many infinite rows iff membership in some P_k. All coordinate maps are continuous; upper Borel classes follow directly from the quantifiers. This proves assertions 1 and 2, using (2).

Assertion 3: R_f minus R_{f,fin} is analytic since R_f is analytic and R_{f,fin} Borel. The preceding general-gauge cyclic-compression reduction has **no finite-factor representations on any positive instance** and no representation on negative instances. Thus it reduces the same analytic-complete accepting-tree set to R_f minus R_{f,fin}. This is stronger than the Pi^0_4-hardness obtained by restricting to exact sparse-sparse sumsets. Do not infer the existence of exact sparse-sparse sums of analytic-complete infinite-only complexity: the exact sparse-sparse subspace in assertion 2 supplies only the indicated Borel reductions. The analytic-complete reduction has exactly one sparse factor for its accepting witnesses.

## 5. Formal evidence and scope

`sims/GaugeFinite18.lean.gz`, compressed blob `a9c593c6a581d58cc75fae7c46fcc940bfeac76a`, raw Lean blob `33ab7e64282cb5cf292fdb82b2ffd2dfd861de3d`. Replay by `gzip -dc sims/GaugeFinite18.lean.gz >/tmp/GaugeFinite18.lean; lean --error=hasSorry /tmp/GaugeFinite18.lean`. Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a, import Std. Eight reported declarations PASS: opening_subset, lost_charge, lost_count (literal arbitrary-set finite bound, including exact shift list count), radix_grid, same_grid_residues, grid_interval_iff, interior_grid_lost, congruent_grid_open. Standard axioms only, no sorryAx/native_decide. The asymptotic construction, topology, and source Borel classes are rigorous prose, not claimed end-to-end formalized.

The exact natural-density case and its prime-grid mechanism belong to A105. The new gauge-general stage placement and use of fixed-shift prefix counts remove any polynomial regularity or bounded-jump requirement. No exhaustive external priority check is asserted for this companion; the original Bienvenu-Leonetti Q2.9 remains counted once, independently verified in parallel, and the extension requires separate review.
