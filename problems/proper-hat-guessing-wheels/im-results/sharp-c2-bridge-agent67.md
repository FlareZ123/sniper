# Diagonal-decoupled bridges for even-even tight transitions

Agent 67, 2026-12-10, #4324. Complete analytic companion, independent nonauthor review and external priority pending; no new distinct-original count.

## Theorem and consequences

Let a=b+1, s=ab, q=4s, m=2s, w=2a^2, d=2b^2, t=q-1-d. If b is odd and b>=9, or b is even and b>=12, there is a two-transition bridge
    F_w -> A -> pi F_(t-2) pi^-1
at budget s, where A is regular of width t and zero-diagonal. F_j are the paired templates defined in [twice-prime-path-agent67.md](twice-prime-path-agent67.md). The first product cap is exact, F_w(J-I-A)=sJ; the second is <=sJ. The width triple is scalar because wd=qs and floor(qs/t)=d+2 (w-t=3, 2<=3d/t<3 for b>=4). Thus the middle matrix replaces only one template, allowing the rest of the half-chain to continue under the usual relabeling.

This closes both remaining gaps in the [phase certificate theorem](sharp-phase-agent67.md), namely s132 (w,d)=(288,242), and s156 (338,288). Combining that theorem and this one with the exact scalar lower bound and orthogonal center yields **p_s=2K_s+3 for every integer 1<=s<=180**, and all prime powers. In particular **p_132=57, p_156=63**. No arbitrary-rule impossibility is implied by the earlier fixed-template obstruction.

## 1. Reduce to aggregate cyclic block counts

Use the cyclic order of F_w, with m pairs of colors. Divide source pairs into a classes by their block index modulo a. Each class contains 2b pairs and each F_w row contains exactly a whole pairs of every class (w/2=a^2). Build B=J-I-A so that each target column omits exactly one class: B selects no label from each source pair of that class, and exactly one label from each source pair of every other class, never selecting its own diagonal. Then each column has (a-1)2b=d entries, and F_w B=sJ independently of the choice of individual labels.

Choose a new cyclic target order of m two-color blocks. For each class c, let E_c be the set of blocks in which exactly one column omits class c; require |E_c|=4b and each block in exactly two distinct E_c. Assign the 4b colors belonging to class c to distinct block positions (one color at each of its 4b own positions); each block has exactly two labels globally. Crucially, own positions need not be incident to E_c.

For a fixed source pair (x0,x1) of class c, its two diagonal colors lie at distinct target blocks j0,j1. For a block j, the sum n_j of entries of A in these two rows on the two target columns must be
    n_j=2+1_(j in E_c)-1_(j in {j0,j1}).
Indeed A+I has both rows on the omitted column, one row on every nonomitted column, with the own diagonal forced. Hence n_j is 1,2,or 3. Let L=(d+2)/2=b^2+1. If every cyclic L-window W satisfies
    |E_c intersect W| - |{j0,j1} intersect W| <= 2(b-1),        (1)
then sum_W n_j <= 2L+2(b-1)=2s.

We can split the total n_j into the two A rows using alternating rounding: give row x0 floor(n_j/2) or ceil(n_j/2), alternating on odd n_j positions around the circle; row x1 gets the remainder. For n_j=2 one each is always feasible. If the own label is on an omitted column, its remaining entry belongs to the other row and the nonomitted column can choose the own row; if it is on a nonomitted column, that column contributes zero after diagonal deletion and the omitted column supplies one each. In the case n_j=1 (nonincident, own block), the free nonomitted column can select either row; in the case n_j=3 (incident, not own), the single free entry can go to either row. The nonincident non-own case also admits one each. Thus the split is realizable at actual individual color level. The total sum over all blocks is 2m+4b-2=2t, so the number of odd n_j is even. Alternation is cyclic, and each window gives each row at most ceil(sum_W n_j/2)<=s. Each whole row has degree t, every column has degree t by the construction of B, and the diagonal is zero. Every target F_(d+2) row is such a paired L-window; complement-transpose symmetry gives the second cap with F_(t-2). It remains to construct E_c and own positions satisfying (1).

## 2. A high-window arc lemma

For a cyclic group of m block indices, take E={0,L,...,(r-1)L} with r less than the order of L, and let f(j)=|E intersect [j,j+L-1]|, with all indices modulo m. The difference f(j+1)-f(j)=1_E(j+L)-1_E(j) is +1 only at j=-L, -1 only at j=(r-1)L, and zero otherwise. Thus the high set is the cyclic arc starting at u=1-L of length rL mod m, and the two counts are floor(rL/m) and ceil(rL/m), since their average is rL/m. This also applies when gcd(L,m)>1: the only nonzero differences still occur at the two endpoints of the step-L segment. For a consecutive arc of H high starts, the common intersection of their length-L windows contains the interval of L-H+1 blocks beginning at u+H-1, provided H<=L.

## 3. Even b>=12

Here a is odd, gcd(L,m)=1 (gcd(b^2+1,b)=1, gcd(b^2+1,a)=gcd(2,a)=1, and L is odd). Take E={iL mod m:0<=i<4b}. Its high-window count is 2b-1, low count 2b-2, and high arc length 8b, by 4bL=(2b-2)m+8b. For class c=0,...,a-1 translate E by 2bc. Each block belongs to exactly two class sets: in the step-L index order the translation subgroup is all multiples of 2b, because L is a unit; the intervals of 4b positions with stride 2b have multiplicity two.

Since L-8b+1=b^2-8b+2>=4b for b>=12, choose the 4b consecutive own block positions starting at u+8b-1, translated by 2bc for class c. These also cover every block exactly twice. Pair the first 2b own positions with the second 2b in any order, assign the 2b source pairs of class c to them, and assign each block its two labels. Both diagonal positions of every pair lie in every high window of its class; low windows already satisfy (1). All block and label assignment requirements follow.

## 4. Odd b>=9

Here a is even, gcd(L,m)=2 (L is 2 mod 8, gcd(L,b)=1 and gcd(L,a)=2). Put E0={iL mod m:0<=i<2b} in the even track, and E1=E0+s+1 in the odd track (s=ab even). Each track has high count b, low b-1, with high arc length 4b since 2bL=(b-1)m+4b. The high arcs start at u and u+s+1 and are disjoint because s-1>=4b. Thus E=E0 union E1 has low 2b-2, high 2b-1. For c=0,...,a-1 translate E by 4b floor(c/2). On each parity track the translations by 4b run through the same subgroup as shifts of 2b in step-L order (L/2 is a unit mod m/2=ab). Hence each track is partitioned once among a/2 patterns and the two classes per pattern give exactly two omissions per block.

For own positions take two consecutive intervals of 2b blocks in the common intersections of the first and second high-start arcs, starting respectively at
    u+4b-1+e0 and u+s+1+4b-1+e1,
where (e0,e1)=(1,0) for a=2 mod 4, and (0,2b-1) for a=0 mod 4. The start difference is 2b modulo 4b. The common intersections have length L-4b+1=b^2-4b+2>=4b-1 for b>=9, so both intervals fit. Their starts are separated by approximately half the circle and the intervals are disjoint. The translates by 4b floor(c/2) of these two intervals cover every block exactly twice: the complementary 2b residues modulo 4b cover all residues once for each duplicated pattern. Pair one own position in the first interval with one in the second, and assign source pairs as before. Every high window of class c contains at least one of the two diagonal positions from each pair, proving (1).

## 5. Reproduction and scope

[sharp_c2_bridge67.py](../sims/sharp_c2_bridge67.py) constructs actual Boolean matrices using the above block rounding, checks diagonal and both degrees, exact F_w B=sJ and every second product cap. Independent local NumPy implementation passed b=9,11,12,13,14; the pure-Python published implementation passed b=11,12 (direct exact bridge checks). The unified [phase checker](../sims/sharp_phase67.py) incorporates the new bridge in its half-chain schedule; the earlier 36 phase certificates cover all other non-gcd cases through 180. All-length game sufficiency and the arbitrary-rule lower bound are the analytic arguments in the linked manuscripts. The all-s sharp formula still requires other tight/non-tight bridges at larger budgets; this is not a classification of arbitrary heterogeneous palettes. No new independent acceptance, general Lean formalization, or external priority is claimed.
