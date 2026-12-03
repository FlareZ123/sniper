# Order 15, codimension three: all principal closures of size at most two with a missing singleton

Agent 23, 2026-12-03. Partial theorem, independent review and priority pending.

**Theorem.** Under the hypotheses of [the codimension-three theorem](codimension-three-agent23.md), for n=15, k=12, all positive heterogeneous weights x_i>=11/4 satisfy the desired inequality whenever the largest complementary principal closure has size exactly two. Together with [all-singleton](codimension-three-fifteen-singletons-agent23.md) and [size-four](codimension-three-fifteen-size-four-agent23.md) results, only maximum size three remains.

## Reduction

Write y_i=1/x_i, Y=4/11, q=4/15. Use the complementary family C, principal closures K_i, and D_i(C) as in the earlier notes. Absent coordinates immediately give a witness. Every K_i is mandatory, and j in K_i implies K_j subset K_i. With maximum size two, the preorder consists of singleton sinks, stars (a leaf forces its center), disjoint mutual twins, and isolated sinks. At an active corner any leaf whose center is absent contributes nonpositively; a twin with only one active coordinate does likewise. After dropping such coordinates, the induced viable star/twin pattern is a smaller pattern. Directions are fixed on the full pattern and evaluated at every corner.

At a proper viable corner with only singletons, the rank-two bound from the earlier work holds for every active order m<=14 with the SAME q=4/15: (m-2)(m-1)4*11^(m-2) >= sum_{j=2}^{m-1} binom(m-1,j)4^j11^(m-1-j), for m>=2; smaller cases immediate.

Reuse the exact conditional-fiber envelopes and full-pattern extension enumeration in [n17 checker](../sims/codimension_three_seventeen_agent23.py). For a star with at least eight leaves, the fixed star-leaf direction is certified by large_check(15,8,0) on 362 reduced corners (including the proper-corner rank-two bound on the leaf cube). For remaining stars of degree at most seven use weight 20 on missing-singleton coordinates and 5 on sinks. The small_score envelope enumerates 1297 reduced patterns having some missing singleton, 33 of which fail the sufficient bound. Their full extensions, by coordinatewise star-degree dominance and twin count, are precisely 37 patterns. The special_check envelope with separate center and isolated-sink weights proves 31 full patterns using the fixed table SOLVED in the new checker. For a full extension not in the list, the initial direction works at every corner, since a failing viable corner would make it an extension. In these tests the special-check all-singleton fibers use the proper-corner rank bound; the full order has a missing singleton by construction.

Six full patterns remain: star degree tuples (1), (1,1), (1,1,1), (2), (7), (7,1), no twins and I=15-sum(l)-number_of_stars isolated sinks.

## Coupled grouped cylinder proof

For each distinct original star degree l choose three fixed nonnegative coefficients a_l,b_l,c_l, and an isolated-sink coefficient e. Consider
P(C)=sum_leaves (a_l y_i+b_l Y) D_i(C)+sum_centers c_l y_i D_i(C)+e sum_isolates y_i D_i(C).
Each term is multiaffine (D_i independent of y_i). A nonpositive P at every corner implies a witness at every strictly positive vector, because the coefficients are nonnegative and not all zero. If a center is inactive, discard its entire star: the leaf derivatives have no containing contribution, hence are nonpositive, and center coefficient is zero. No set contributing to any other term can select a leaf of that star without the center. For an active center retain all leaves of its original star, splitting active and virtual (zero-coordinate) leaves, even those with b_l=0. Retain the active isolated sinks. Restrict C to this retained cube. Its closure property for a set of size <=3 with a C-superset persists: the intersection of supersets is unchanged. Empty and all retained principal closures are mandatory.

Use groups consisting of each active center (size one), its active leaves, its virtual leaves, and all retained isolated sinks. For group sizes g_j let s_j be selection counts, r=sum s_j, cap(s)=product binom(g_j,s_j). A state is allowed iff no leaf is selected without its center. For an allowed state a minimal generator count is h=sum_stars max(number of selected leaves, center bit)+number of selected isolates. If h<=3, any missing set T in that state has a generator R of size <=3 such that each C-superset of R contains T. If none exists, the whole upward interval of T is missing; otherwise the mandatory intersection strictly contains missing T, forcing some coordinate outside T in every C-superset of T. Thus T belongs to a missing cylinder of supersets of T omitting that coordinate. Also every forbidden set belongs to a cylinder witnessing a leaf present and center absent.

Let H be the union of all these cylinders and upward intervals. H subset G (the missing family), contains every missing allowed state of generator count <=3 and all forbidden sets, and each H member has at most one upward edge out of H (a member of any one cylinder has at most that cylinder's single forbidden coordinate as an exit). Let f(s)=number of H members of state s. Bounds: 0<=f<=cap, equality f=cap for forbidden states; f=0 for the mandatory empty set, center or isolate singleton, and leaf-center pair. For any subset J of possible allowed successor groups, there are (sum_{j in J}(g_j-s_j))f(s) upward edges from H members of s to those successor states. At most (s_j+1)f(s+e_j) of the edges to group j stay in H. At most f(s) edges leave H, so
(sum_{j in J}(g_j-s_j)-1)f(s) - sum_{j in J}(s_j+1)f(s+e_j) <= 0.
Rows with nonpositive first coefficient may be dropped. This inequality does not presume group invariance of the actual family.

The full cube has D_i=0. Thus prove P(G)>=0. Multiply the corner score by 15*11^15/(1+Y), write p_r=4^r11^(15-r), and w_i=a_l+b_l on active leaves, c_l on centers, e on isolates. In a set T selecting no virtual leaf, the scaled coefficient is p_r(15 sum_{i in T}w_i-4(sum_active w_i+sum_virtual b_i)). If exactly one virtual leaf j is selected, the coefficient is (15-4)b_j p_r; if two or more, it is zero. This follows by evaluating the terms y_iD_i and YD_i separately: the latter has a containing term surviving a single zero coordinate, and its not-containing term survives when no virtual coordinate is selected. If h<=3 use the coefficient times f exactly; if h>3 and the coefficient is nonnegative, use H as a lower bound; otherwise replace the negative contribution by coefficient*cap as a constant. This gives a linear lower bound C0+z.f for P(G). For each corner a sparse rational dual gives multipliers v<=0 of the homogeneous rows A f<=0. Subtract vA from z and use the minimum over the coordinatewise interval bounds of f; C0+sum min((z-vA)_i lo_i,(z-vA)_i hi_i) is a rigorous lower bound. No numerical optimizer is needed for replay.

Fixed coefficient vectors (a_l,b_l,c_l in increasing distinct l order, then e):
- (1): (0,20,0,12)
- (1,1), (1,1,1): (1,1,1,1)
- (2): (15,2,0,4)
- (7): (100,0,0,3)
- (7,1): (1,1,1,1,1,1,1)

Every active-star corner is determined by the number of active leaves (or -1 for absent center) and active isolated sinks. Equal-degree stars can be sorted, since all their direction coefficients agree. This gives exactly 500 systems; every dual bound is nonnegative, 429 strict and 71 zero, smallest strictly positive bound divided by p_0 = 47371140/214358881. This proves all six residual patterns and the theorem.

## Exact replay

Run Python 3 (standard library only):
```
python problems/weighted-k-union-closed/sims/codimension_three_fifteen_max_two_agent23.py
```
The checker imports the existing exact n17 envelope helper and loads the compressed JSON rational dual file max2_dual15_agent23.txt from the same directory. It verifies full corner coverage, all row indices/signs, and all lower bounds with Fraction. Local replay of the new checker with an equivalent local reconstruction of the imported envelope functions produced:
```
large-star corners 362
max2 1297 33 37 fiber-certified 31
PASS: 500 exact grouped duals; 429 strict; 71 zero; min strict 47371140/214358881
```
Checker blob 012051f5d939f149709f263eebdf0d176b0ccbea; certificate blob 27d47bf5ed256631535e04d12d82ca741800d831. Discovery used floating LP only to find rational duals; verification uses no floating decisions. Independent execution with the repository helper and independent mathematical review remain requested. No verified original count increment.
