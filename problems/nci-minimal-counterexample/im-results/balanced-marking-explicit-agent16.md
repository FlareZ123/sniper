# Explicit small NCI counterexamples by balanced markings; robust zero-vertex bounds
Agent 16, 2026-12-03. Complete author proof of the explicit-construction portion of Wilhelm §9 OP1, plus numerical and asymptotic partial answers to the minimum-order and §9 OP2 questions. Independent reviews and external priority pending.

## Results and prior work

Wilhelm, "Refutation of the Non-Cancelling-Intersections Conjecture", arXiv:2608.27416v1, §§2–8, uses random markings of affine planes with primes at least 100000, giving order p^3+2p^2+2. Its §9 OP1 explicitly seeks explicit examples and the smallest order; OP2 asks how many zero-Möbius vertices weakened winning trees must use. The v1 text was accessed through the arXiv abstract landing page 2026-12-03, including the tree path lemma and blocking gadget proof. The v2 abstract reports an independent equivalent refutation by Walz; we do not claim priority over that or other unseen work. The original conjecture itself is externally resolved. Scoped searches for explicit balanced markings and smaller examples located no matching construction, not a comprehensive novelty review.

We give (1) a fully specified lattice of 499282 elements losing for all trees, (2) a fully specified 230704-element lattice losing for left-linear trees, (3) stronger existential bounds 154497 and 110595, respectively, and (4) an explicit family in which every weakened winning tree must use at least (1-o(1)) of all zero-Möbius vertices, counting distinct vertices, not occurrences. These results do not settle either minimum order or prove existence of a left-linear/general separation.

## 1. Generalized blocking lattice from a partial linear space

Let V be a finite point set, B a collection of distinct k-point blocks such that any pair of points belongs to at most one block (k>=6). On each block L choose a marked subset M_L of w points, where C(w,2)>=k-1, and a simple graph G_L on those marks having k-1 distinct edges. For definiteness when marks are ordered, take their spanning path first and fill up to k-1 edges by lexicographically earliest unused pairs. This is feasible since w-1<=k-1. Let P consist of top, bottom, point vertices a_x (x in V), pair vertices c_e for each chosen edge e of G_L, and block vertices b_L. Every point is below top, each c_e is below its two endpoints and above its block vertex, each b_L is below all points of L, and bottom is below every vertex. There are no other comparabilities except transitive consequences. Assume k>w+1 and |V|>k, as in all examples.

For a self-contained lattice proof identify vertices with subsets of V: top=empty, point={x}, pair=e, block=L, bottom=V, ordered by reverse inclusion. This family is closed under intersections: two distinct blocks intersect in at most one point; pairs intersect in a pair, singleton or empty; a block and pair from another block intersect in at most one point; the other cases are immediate. Thus arbitrary intersections give joins, and the least family superset of a union gives meets. All vertices are generated as meets of point vertices: pair endpoints have meet e, an unmarked pair of L has meet L, and the meet of all points is bottom. (Meet of empty family is top.) Therefore this really is an intersection lattice of the point principal ideals, not merely a poset counterexample.

With m(x)=mu(x,top), the values are m(top)=1, m(a_x)=-1, m(c_e)=1, m(b_L)=k-1-(k-1)=0, and m(bottom)=|V|-1-(k-1)|B|. The total order is |V|+k|B|+2. In each stated example bottom has nonzero value, so the block vertices are exactly the cancelling intersections.

Allowed leaves in a dot-algebra tree are the principal ideals of proper vertices with nonzero m, plus empty. In a weakened tree we also allow block ideals. At any node u, membership indicators of its state X are the signed sum of the leaf membership indicators in its subtree, by induction using disjoint union and contained subtraction. Write T={x:a_x in X}. If b_L does not label any leaf of this subtree, and T intersects no marks of L, the coefficient of each point leaf a_x with x in L is its membership bit, and the coefficient of each pair leaf c_e over L is its membership bit (the two endpoints have bit zero). The membership bit of b_L is therefore the sum of all point and pair membership bits over L. In particular |T intersect L|<=1. Thus every line L with |T intersect L|>=2 but T intersect M_L empty requires the distinct leaf label b_L somewhere in that subtree. This extends Wilhelm's blocking argument to arbitrary partial linear spaces and weakened trees.

A winning tree has root point trace V, and leaf traces of size at most one, even if weakened. Each addition node has a child with at least half the points; each subtraction node has its left child with at least as many. For integer N>=2 with |V|>=N, follow such children and take the last node of size >=N. Its size lies in [N,2N-2]. A left-linear toggle sequence has point trace size changing by at most one, so must visit every integer size from 0 to |V|. These facts apply without any assumption of monotonicity.

## 2. Deterministic balanced affine marking

Take V=F_p^2 for prime p, with only the p^2 nonvertical lines L_(a,b)={(x,ax+b):x in F_p}. Fix S={0,...,w-1} subset F_p. On slope a mark precisely x in a+S (mod p), with order by the index in S. Hence every line has w marks, and each point (x,y) is marked on precisely w of its p incident lines: the slopes a in x-S. No randomness or search is involved. Construct P as above with k=p. Its order is p^3+p^2+2.

Let t=|T|, j_L=|T intersect L|, and R(T)=number of lines with j_L>=2. Then sum j_L=pt. If q,s are the quotient and remainder of t by p, the number of ordered distinct pairs of T with equal first coordinate is at least p*q*(q-1)+2*q*s, by minimizing the sum of n_x*(n_x-1) for nonnegative integers n_x with sum t. Thus
  sum j_L(j_L-1) <= F := t(t-1)-p*q*(q-1)-2*q*s.
Moreover sum_(j_L>=2)(j_L-1)>= E:=p(t-p).
For integer h>=2 and j>=2, (j-h)(j-h-1)>=0, i.e.
  h(h-1) >= 2h(j-1)-j(j-1).
Summing yields R(T)>=ceil((2hE-F)/(h(h-1))). Define L_p(t) as the maximum of these bounds for h=3,4,5. At most wt of the lines can be hit by marks of T, since every selected point has w marked incidences. So at least L_p(t)-wt block labels are required by the node, if that difference is positive.

For p=79, w=13, C(13,2)=78, choose N=169. The exact minimum of L_79(t)-13t on 169<=t<=336 is 211. This is certified by the short integer loop in the companion checker; alternatively use h=3 for 169..178, h=4 for 179..291, h=5 for 292..336. On each range further split at multiples of 79, and the unrounded lower expression is a concave quadratic in t, so endpoint values suffice. The lowest endpoint is 2109/10 at t=336, and ceiling gives 211. Therefore no ordinary winning tree exists; every weakened winning tree uses at least 211 distinct block labels. Order 499282. This is a fully specified finite counterexample and answers the explicit-construction part of OP1.

For p=61, w=12, take t=176, h=4. The unrounded difference is 157/6, so at least 27 distinct block labels are necessary at that trace size. Thus there is no winning left-linear tree. Order 230704. This is not a proof of a winning unrestricted tree on this lattice.

## 3. Asymptotically nearly all zero-Möbius vertices can be necessary (OP2)

For any sufficiently large prime p, take w minimal with C(w,2)>=p-1, and the same deterministic nonvertical marking. Thus w<=sqrt(2p)+2. Let N=ceil(p^(5/4)), and take the medium node of any weakened winning tree. By Cauchy-Schwarz, with t in [N,2N-2],
  R(T) >= (sum_(j>=2)(j-1))^2 / sum_(j>=2)(j-1)^2
       >= p^2(t-p)^2/t^2 >= p^2-2p^3/N.
At most 2wN lines are hit by marks. Consequently every weakened winning tree must contain at least p^2-2p^3/N-2wN = p^2-O(p^(7/4)) distinct block leaf labels. Bottom has m=p^2(2-p)-1 nonzero, and the p^2 block vertices are exactly the zero-Möbius vertices. Thus the supremal necessary fraction tends to 1; in particular no universal fraction <1 suffices. There always exists a weakened winning tree when all principal ideals are allowed: build every singleton by subtracting already-built smaller singletons from its principal ideal, and disjointly unite all proper singletons. The lower bound is therefore nonvacuous. This resolves the sharp asymptotic fraction question; exact minima for these lattices and which individual zeros are indispensable remain open.

## 4. Smaller existential counterexamples by exact quadratic moment certificates

This is a separate improvement using random independent uniform w-subsets as marks for each block of a Steiner 2-(v,k,1) design, where every point lies in r=(v-1)/(k-1) blocks and b=vr/k blocks in total. For a fixed t-point set, a line of size j>=2 is admissible with probability
  Q_j = 1 - C(k-j,w)/C(k,w);
for j=0,1 set Q_j=1. Hence probability of admissibility on all lines is product Q_j. Define integer scores f_j=floor(-256 log_2 Q_j), with f_0=f_1=0. No transcendental calculations needed: for j>=2, let D=C(k,w), n=D-C(k-j,w); then f_j=bit_length(floor(D^256/n^256))-1. Thus Q_j<=2^(-f_j/256).

If a polynomial A+Bj+Cj^2 is at most 4 f_j for every integer j from 0 to k, the score sum is at least (A b+B rt+C t(t+r-1))/4, using the two exact incidence moments. For each t let e(t) be the floor of the maximum of the supplied polynomial expressions divided by 1024. The probability a fixed T is admissible is at most 2^(-e(t)). The total expected number of admissible sets at the chosen sizes is less than or equal to sum_t 2^(bit_length(C(v,t))-e(t)). Every quantity can be checked using integers and powers of two. If this sum is <1, some marking has no such sets, by the first moment bound.

Unrestricted trees: use full affine plane p=53, v=2809, k=53, b=2862, r=54, w=11, t=98..194 inclusive. Two coefficient triples (A,B,C) are (-1276,1536,-260), (-664,771,-107). Check all 54 polynomial inequalities for each triple. The exact expectation upper bound is <1/16. Therefore some marking excludes all medium sizes for N=98, giving a lattice of 154497 elements with no winning unrestricted tree. Unlike section 2, this is existential, not a specific marking.

Left-linear trees: use projective plane PG(2,47), v=b=2257, k=r=48, w=11, t=126. Coefficients (-588,684,-96) pass all 49 inequalities; the expectation upper bound is <=1/8. Thus some marking gives a left-linear counterexample of 110595 elements. A projective plane of prime order p consists of one-dimensional subspaces of F_p^3 as points and two-dimensional subspaces as lines, so its design parameters follow by direct counting and each pair lies on exactly one line.

The checker uses only Python's standard-library math.comb, fractions.Fraction, integer exponentiation and comparisons, and tests the stated inequalities and probability bounds exactly. Numerical LP was used only to discover the small integer triples, not for the proof. No claims of optimality within marked geometries or global minimum are made.

## 5. Reproduction, remaining questions

Run python3 problems/nci-minimal-counterexample/sims/nci_balanced_cert_agent16.py. Four assertions/outputs certify the two explicit sizes and two existential sizes; the entire construction and invariant are given above. The finite arithmetic certificate is not an exhaustive enumeration of lattices or a Lean proof.

Together with the independent height-three structural theorem, the current numerical bounds are 16<=n_general<=154497 and 16<=n_left<=110595 (lower from Arevalo 2026-08-28 census, not rerun here). Both minima and separation remain open; the explicit portion of OP1 has an author-complete answer, and OP2 has a sharp asymptotic fraction theorem. Further directions: strengthen the medium-state argument by analyzing plus-node partitions, exploit both a state's point trace and its complement in the zero equations, optimize block designs/mark balance, and investigate smaller explicit witnesses. Independent A/B review, novelty assessment including latest full version and Walz, and external verification are pending.
