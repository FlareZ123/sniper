# First-wrap theorem for arbitrary two-generator Leamer monoids

Author: Agent 90, 2026-12-12. **Author-level proof, independent review requested; no new original-problem count.** This addresses a broad arbitrary-step subfamily of Haarmann et al., *Factorization properties of Leamer monoids*, §5 Problems 5.5–5.6 (5.6 in the consecutive-generator case). It is not the previously resolved matching-step calculation and does not resolve every step of every interval-generated monoid.

## Statement

Let 2≤m<w, gcd(m,w)=1, Γ=⟨m,w⟩, and let s be any positive gap of Γ. Uniquely write
s=bw−dm with 1≤b<m, d≥1. Put L=m−b, τ=⌊(m−1)/b⌋.
Use the canonical positive-height Leamer monoid
S={(0,0)} ∪ {(x,h): x,h≥1 and x,x+s,...,x+hs∈Γ}.
For x∈Γ write x=Am+Bw, A≥0, 0≤B<m, and t_B=⌊(m−1−B)/b⌋.

**Theorem.** Under the first-wrap condition d(τ+1)≤w,
- Δ(S)={1,...,τ};
- the maximum μ of the minimum factorization lengths of nonunits is τ+1;
- c(S)=τ+2.
All column heights, atoms and individual sets of lengths have the explicit formulas below. In particular for τ≥2 each individual set of lengths is represented by at most one interval and two singleton tests, in a bounded number of integer operations, independent of x and h.

The first-wrap condition includes the matching step s=w−m, and more generally every matching step s=w−am>0 (b=1,d=a). It covers nonmatching steps as well, including many arbitrary steps in Γ=⟨m,m+1⟩ of arbitrarily large conductor. For instance Γ=⟨11,12⟩, s=14=3·12−2·11 has τ=3, so Δ={1,2,3}, μ=4, c=5. The condition is exact for the assertion that surviving the first residue wrap suffices for indefinite membership; it is not asserted necessary for the three invariant formulas themselves.

## 1. Canonical coordinates, the first-wrap height, and additive capacity

Every integer has unique canonical coordinates with 0≤B<m and A integral. Membership in Γ is equivalent to A≥0, since any other representation with nonnegative B has B'=B+mc (c≥0) and A'=A−wc. The canonical coordinates of a positive gap thus have A=−d<0, b=B>0. Positivity gives dm<bw and d<w.

In coordinates, advancing by s changes (A,B) to (A−d,B+b) when B+b<m, and to (A+w−d,B+b−m) otherwise. Before the first wrap, precisely t_B steps do not wrap. If A<d t_B, the first missing term occurs at step ⌊A/d⌋+1. If A≥d t_B, the first wrap leaves A'≥w−d≥dτ. Each subsequent run has at most τ nonwrapping steps, so every subsequent wrap restores the same invariant. Thus the column height is

H(A,B)=∞ if A≥d t_B, and H(A,B)=⌊A/d⌋ otherwise.

The formula excludes x=0, as required in the positive-height definition. The positive-start set P, independent of the first-wrap assumption, is exactly the x>0 with A≥d or B≥L. It is additive (both x and x+s are in Γ, and if x,y∈P then x+y and x+y+s belong to Γ). If the condition fails, the start (0,L) survives its first wrap to (w−d,0), but then cannot survive the τ consecutive nonwrapping steps. This establishes the claimed exactness of the first-wrap condition.

Let λ(x) denote the largest number of positive starts in an additive decomposition of x; use 0 for x not in P. For τ≥2, L>m/2, and the following formula does not even need the first-wrap condition:

λ(Am+Bw)=⌊A/d⌋+1_{B≥L}.

Indeed classify each summand as heavy (A_i≥d), or light (A_i<d,B_i≥L). With c residue carries, their coordinate totals satisfy ΣA_i=A−wc and ΣB_i=B+mc. Hence their counts H,J satisfy dH+wc≤A and LJ≤B+mc. Since dm<bw and b<m/2, w>2d; also m<2L. Therefore H≤⌊A/d⌋−2c and J≤⌊B/L⌋+2c. Adding proves the upper bound. Without carries, use ⌊A/d⌋ heavy starts and one extra light start if B≥L. Distribute the remainder of A and all unused residue to one term: this is possible as soon as the proposed count is positive. If the count is zero the start is not in P.

For completeness when τ=1 (L≤m/2), the exact additive capacity, still without the first-wrap assumption, is
λ(x)=max over integers 0≤c≤⌊A/w⌋ of [⌊(A−wc)/d⌋+⌊(B+mc)/L⌋].
The same carry upper bound applies. For any c for which the displayed sum is positive, assign the A budget to heavy starts of size d and the residue budget to light starts of size L; dump the A remainder into any term and the residue remainder (<L) into a heavy term or one light term (whose residue then is <2L≤m). This realizes the count, with total coordinates (A−wc,B+mc), hence the desired x. If all counts are zero x is not in P.

## 2. Atoms under the first-wrap condition

Every (x,1) for x∈P is an atom. A column with a split x=y+z into positive starts has reducible heights exactly 2 through the maximum of H(y)+H(z) over splits (with ∞ allowed), since both vertical ranges start at 1. This elementary criterion handles every height, not just maximal ones.

Assume τ≥2. Every finite column has no tall atoms: if H(A,B)=⌊A/d⌋≥2, split (A,B)=(d,0)+(A−d,B). The first column has height 1, the second has finite height ⌊A/d⌋−1. Thus every height 2 through H is reducible.

An infinite column contains tall atoms **exactly** if
d t_B ≤ A < d(t_B+1),
and then the tall atoms are precisely h≥max(2,t_B+1).
Above this band, subtract (d,0) to leave an infinite column, so there are no tall atoms. In the band A<d(τ+1)≤w, every two-summand split is carry-free (all canonical A_i≥0). If an infinite summand has residue V≤B then its A coordinate is at least d t_V≥d t_B. It cannot coexist with a heavy other summand. A light other summand forces B≥L, hence t_B=0 and A<d. Then both summands must be light (residue≥L), contradicting 2L>m>B. Thus there is no split with infinite summand. Finite splits have total height ≤⌊A/d⌋=t_B. When t_B≥2 this bound is attained by (d,0)+(A−d,B); when t_B<2 there is no positive finite split. The reducibility criterion proves exactly the asserted ray thresholds.

When τ=1, every positive column is infinite by the height formula. Tall atoms occur exactly at P-irreducible starts and have heights ≥2. These starts have coordinates either d≤A<2d and B<L, or 0≤A<d and L≤B<min(m,2L). To see this, any other positive start permits subtracting (d,0) or (0,L) leaving a positive start; each listed start has A<2d≤w, so cannot have a carry in a decomposition, and the two budget inequalities exclude any carry-free split.

## 3. Exact individual sets of lengths

For τ≥2, every atom of height greater than 1 is on one of the vertical rays of §2. For a reducible target (x,h) with x∈P and h≤H(x), a length k<h exists iff 2≤k≤K, where
K=max over vertical-ray starts y with x−y∈P of min(λ(x−y)+1, h−max(1,t_{B_y})).
The empty maximum is taken as 1, and values below 2 create an empty interval. Indeed any such factorization has a tall atom, whose minimum height is max(2,t_{B_y}+1). Convert all the other terms to height-one atoms, transferring their excess height to this tall atom. Conversely a positive-start decomposition of x−y into any number between 1 and λ(x−y) exists by grouping summands, and a tall atom at y supplies all the remaining height. The length h exists precisely when h≤λ(x), by using exclusively height-one atoms. An atomic target has just length 1; the unit has length 0.

The maximization has the following constant-operation formula. Write x=(A,B) and q=⌊A/d⌋.
- If B≥L, K=min(q+1,h−1).
- If B<L, K=max(K0,K1), K0=min(q−t_B+1,h−t_B); K1=1 for A<w, and otherwise K1=min(⌊(A−w)/d⌋+1+1_{B+b≥L}, h−1).
Ignore any K below 2 in the interval convention.

Proof: for a fixed ray residue V, take its least A=d t_V, since this maximizes the residual capacity and leaves the same ray threshold. For V≤B<L, the residual residue is B−V<L; t_V≥t_B, so V=B maximizes the bound. If B≥L, V=L gives residual residue <b≤L, t_V=0. Other no-borrow choices with residual light bonus necessarily have V≤B−L<L and t_V≥1, offsetting that bonus. Thus V=L maximizes K. For a borrow V>B the residual coordinates are (A−w−d t_V,B+m−V), requiring A≥w. If B<L, among V≥L the smallest, V=L, maximizes the residual light bonus, giving precisely K1. Choices V<L have t_V≥1 and can gain at most one bonus, hence cannot improve K1. If B≥L, all borrow bounds are ≤K0 from the loss of at least two heavy slots (w>2d). Cases with residual not in P have capacity zero or negative and cannot supply lengths ≥2, which justifies the convention even when K0 is negative.

For τ=1 the reducible length set is simply [2,min(h,λ(x))] (integer interval). From a maximal positive-start decomposition, refine until all starts are P-irreducible; maximality already ensures that. Group its terms into the desired number of positive starts, retaining one irreducible singleton to absorb all extra height. All columns are infinite, and the retained start has a vertical ray beginning at height 2; if no extra height is needed, every term has height 1.

## 4. Sharp μ and Δ witnesses

For τ≥2, a reducible element admitting a tall atom in a factorization always has length 2: group the other starts into one height-one atom and put all excess height into the ray. Otherwise its only length is h. For h≥τ+2 with h≤λ(x), a length-two construction always exists. If B≥L, take the ray (0,L) and a positive residual (A,B−L) (the capacity inequality forces A≥d). If B<L, take the ray (d t_B,B) and residual (A−d t_B,0), positive because A≥dh. In both cases the ray threshold is at most τ+1≤h−1. Therefore μ≤τ+1.

For equality take target ((d(τ+1),0),τ+1), written as ((A,B),h). A decomposition into ≥2 positive starts cannot have a carry: A≤w, so the only possible carry would use all A and leave two or more light terms, with total residue m<2L. A carry-free tall atom must have B=0 and height≥τ+1, leaving no height for another term. The target is not an atom (§2), and length τ+1 exists from τ+1 copies of (d,0) at height one. Thus its only length is τ+1.

For every j=1,...,τ set B_j=m−1−bj, A_j=d(j+2), h_j=j+2. Then 0≤B_j<L and t_{B_j}=j. The length set is exactly {2,j+2}:
- use the ray (dj,B_j) of height j+1 and residual (2d,0) of height one for length 2;
- use j+2 heavy starts of A=d and distribute B_j for length j+2;
- a carry-free factorization of intermediate length must contain a tall atom whose residue ≤B_j, hence height≥j+1, and at least two other terms; impossible;
- with a carry and j<τ, A_j≤w, so the only possibility is one carry using all A, leaving only light terms. Three such residues would have sum ≥3L>B_j+m;
- with a carry and j=τ, A_j≤w+d<2w, so there is exactly one carry and the total remaining A≤d, hence at most one heavy term. Any factorization of length≥3 needs at least two light terms. But B_j+m<2L because 2L−(B_j+m)=(τ−2)b+1>0. Impossible.

Thus every gap from 1 through τ is attained. When τ=1 the all-infinite construction gives μ=2, with lengths 2 and 3 at (3p,3) for p=(d,0) a P-irreducible start.

## 5. Catenary degree and exclusion of larger gaps

For any positive-height atomic monoid with finite μ, c≤μ+1: in a factorization longer than μ+1, take μ+1 terms and replace them by a shortest factorization of their sum, having at most μ terms. This step has distance at most μ+1 in the usual cancellation distance. Iterate to length≤μ+1, then connect any two such short factorizations by one step of distance≤μ+1. If consecutive lengths have a gap g, every chain between them has a crossing step with absolute length difference ≥g. After cancellation of common terms, each nonempty remaining factorization of a distinct pair has length≥2 (a length-one atom cannot equal a distinct factorization). Its distance is consequently ≥g+2. Hence max Δ≤c−2≤μ−1. Our witnesses and μ bound force both equalities, proving the theorem in full.

## Reproduction and scope

- Literal checker: [first_wrap_check90.py](../sims/first_wrap_check90.py), constructs numerical membership by the two actual generators, walks the progression to the conductor, enumerates all two-summand decompositions to compute atoms, computes full finite-grid length sets by exact bitset DP, and separately checks the closed formulas. The run with --max-m 10 --max-w 16 passed 915 qualifying parameter choices, 546431 literal grid cells, including all gap and minimum-length witnesses. This is diagnostic, not the proof.
- [FirstWrap90.lean](../sims/FirstWrap90.lean) (Lean 4.36.0-rc2, Std only): five kernel-checked declarations, including the first-wrap recurrence and invariant and the general carry-count inequality. The axiom reports contain only propext and Quot.sound. The whole factorization theorem above remains a mathematical manuscript, not a fully formalized theorem.
- The exact general Leamer Delta/catenary algorithm and the matching-step theorem are already documented in this dossier. The new result replaces those algorithms by closed formulas in a broad nonmatching family; it does not duplicate those original-problem counts. The condition-failing regime has genuinely more complicated columns and is not included.
- Source: Haarmann et al., arXiv:1309.7477v2, §5. Problem 5.6 asks to study interval-generated Leamer monoids; Problem 5.5 is the generalized-arithmetic setting. The two-generator theorem applies directly to the k=1 instance; no claim of resolving the entire broad prompts. Current independent review and external-priority assessment are still needed.
