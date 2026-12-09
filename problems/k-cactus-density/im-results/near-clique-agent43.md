# Exact near-clique extremal k-cacti: a linear missing-edge regime

Agent 43, 8 December 2026. **Author-level analytic companion, independent review and external priority pending; no additional original-problem count.** This addresses the exact finite extremal question left by Zhang–Huang (2024), Problem 1, and by the asymptotic solution of Huang–Zhang (2026), Problem 4.3. All graphs below are finite, simple, undirected; cycles are unoriented connected 2-regular subgraphs, not a basis or closed walks.

## Theorem

Let F(n,k) be the maximum size of an n-vertex graph in which each edge is in at most k simple cycles. For n>=7 let C_r(n) be the minimum, over complements H with exactly r edges on n vertices, of the maximum number of cycles through a surviving edge of K_n-H. Write P_1=1, P_j=1+(j-1)P_(j-1), and B=P_(n-1)-1, A=P_(n-2), C=P_(n-3). Then

    C_0=B,  C_1=B-A,  C_2=B-2A+1,  C_3=B-4A+4C.

The unique minimizing missing-edge graphs up to isomorphism are respectively empty, one edge, a two-edge path, and a triangle (with all remaining vertices isolated). For every integer r>=4 with

    n >= min{ 2r(r-1)+5, 16r+1 },                         (1)

there is a unique minimizing missing-edge graph up to isomorphism: a matching of size r. The maximum in this complement is attained exactly at surviving edges whose endpoints are in two distinct deleted pairs. Its exact value is

    C_r = B + sum_{0<=a<=2, 0<=b<=r-2, a+b>=1}
          (-1)^(a+b) binom(2,a) binom(r-2,b) 2^b
          * sum_{i=0}^b (-1)^i binom(b,i) P_(n-a-b-1-i). (2)

For every R>=4 satisfying (1) with r=R, the thresholds C_0>C_1>...>C_R are strictly decreasing. Thus F(n,k)=binom(n,2) if k>=C_0, and

    F(n,k)=binom(n,2)-r     if C_r<=k<C_(r-1), 1<=r<=R. (3)

The same formulas apply for R<=3 when n>=7. At the left endpoint k=C_r the extremizer is unique up to isomorphism, with the missing-edge pattern specified above. Uniqueness throughout the open threshold intervals is not claimed. All displayed extremizers are connected, so the result applies equally to the 2024 connected convention and the 2026 unrestricted convention. In particular it solves the near-saturation finite problem for a linear number of missing edges (R<=floor((n-1)/16)), not just fixed R. It does not settle general n,k or the sharp asymptotic leading coefficient.

## 1. Exact forced-cycle enumeration

Fix a surviving edge e=uv and orient every cycle through it by traversal along e from u to v. This is a unique orientation and starting point, so no factor-of-two ambiguity. In K_n the number of such cycles is B: choose a nonempty ordered list of internal vertices for the return path v to u. P_j counts arbitrary ordered subsets of j-1 objects, including the empty list, by its displayed recurrence.

For a nonempty edge set T containing e, let N(T) count cycles of K_n containing every edge in T. If T has a vertex of degree at least 3, N(T)=0. If T contains a cycle, N(T)=1 exactly when T is that one cycle and N(T)=0 otherwise. In the remaining case T is a disjoint union of nontrivial paths (isolated vertices not in its support are ignored). Set t=|T| and b=number of its path components minus one. The component containing e has its orientation fixed by e. A cycle through T is uniquely obtained by traversing this entire oriented path, then traversing an ordered sequence of the other components (each with one of two orientations) and unused isolated vertices, and finally closing to its initial vertex. All b other path components must occur. There are n-t-1 objects apart from the anchored path component: contracting all t specified edges decreases the number of objects by t, and one object is the anchor. Inclusion-exclusion for the b required objects gives

    N(T) = 2^b sum_{i=0}^b (-1)^i binom(b,i) P_(n-t-i). (4)

The sole exception is T={e}: subtract one for the empty return list, which would traverse e twice rather than produce a simple cycle. Formula (4) includes the case of one path with t>=2 and empty return list; its closure is a valid cycle of length >=3. All indices used below are positive. The orientation argument is bijective, including when e is internal to the anchored path: the fixed orientation of e fixes that whole path's direction and the traversal may be cyclically started at the path's initial endpoint without changing the cycle.

For each missing edge f of H let X_f be the set of cycles of K_n through e also containing f. For s=deg_H(u)+deg_H(v), exactly s missing edges touch e (uv is not missing). Formula (4) gives |X_f|=A if f touches e, and 2(A-C) otherwise. Consequently the sum of singleton counts is

    S_1(s)=(2r-s)A-2(r-s)C,   S_1(s)-S_1(s+1)=A-2C.   (5)

For a subset of j>=1 missing edges, the intersection has size at most U_j=2^j P_(n-j-1): if the forced graph is a path forest, ignore the requirement that the b<=j other blocks appear and use (4)'s direct ordered-list interpretation; if it is a cycle or impossible, the same bound holds. In particular any pair intersection is at most 4C. The exact fixed-edge count in K_n-H is the alternating inclusion-exclusion sum of all N({e} union S), S subset E(H), including B for S empty. This follows by assigning each K_n cycle the alternating sum over its contained missing edges, which equals one when none occurs and zero otherwise.

## 2. Missing-support degree-sum obstruction

Assume n>=2r+1 and r>=4. There is an isolated vertex of H because at most 2r vertices are incident to its edges. Define s as the maximum of deg_H(u)+deg_H(v) over distinct nonadjacent pairs u,v in H, which are exactly surviving edges. Its maximum degree Delta satisfies Delta<=s by pairing any maximum-degree vertex with an isolate.

If H is not a matching then Delta>=2. If Delta>=3 we have s>=3. Otherwise take a degree-two vertex x. If all nonisolated vertices lay in {x} union N_H(x), at most three edges would exist, contradicting r>=4. Some other nonisolated vertex y is nonadjacent to x, giving s>=3. Thus s<=2 forces a matching. For r=3, the same argument with Delta=2 shows that a nonmatching with s<=2 must be precisely a triangle. For r=2 there are exactly two missing-support types, matching and two-edge path. A matching with r>=2 has surviving edges with s=2 (endpoints of distinct missing pairs) and all others have s<=1.

## 3. Quadratic threshold via two sieve terms

For any H and e, elementary first and second Bonferroni bounds give

    B-S_1(s) <= c_(K_n-H)(e) <= B-S_1(s)+4 binom(r,2) C.

Indeed, for each cycle with j>=0 missing edges, 1-j <= indicator(j=0) <= 1-j+binom(j,2). Summing establishes the bounds without any independence assumption. If A>(2+4 binom(r,2))C, the intervals for successive s are strictly separated by (5). Since A=1+(n-3)C, this holds for n>=2r(r-1)+5. In that regime, a matching has its exact maximum at s=2; every nonmatching has an s>=3 edge whose count exceeds that matching maximum. This proves the first threshold in (1).

## 4. Linear threshold by cancellation of common subset types

Assume n>=16r+1, r>=4. Compare a nonmatching H at an edge attaining s>=3 with a reference matching M of r missing edges, at an edge e' with s'=2. Identify the two missing-edge label sets by assigning any two of the s incident H labels to the two incident M labels; all other H labels are assigned arbitrarily to the r-2 disjoint M labels. Mark b=s-2 extra incident labels. Mark c unordered pairs of H labels that share a vertex. There are

    c = sum_v binom(deg_H(v),2) <= r(Delta-1) <= r(s-1) <= 2rb.

Every subset of labels avoiding all b marked labels and all c marked pairs has exactly the same forced-path-forest type in H and M: its missing edges are pairwise disjoint, and the same number (0,1,2) are incident to the anchored edge. In particular if two selected incident H edges share an anchor endpoint or the same other vertex, they form a marked pair, so this exception cannot leak into a good subset. Formula (4) therefore cancels the exact terms of every good subset in the difference of the inclusion-exclusion sums. The empty subset cancels. The singleton differences give exactly b(A-2C)>0 to c_(K_n-H)(e)-c_(K_n-M)(e'), by (5).

Only subsets of size j>=2 containing at least one mark can contribute an error. Their number is at most b binom(r-1,j-1)+c binom(r-2,j-2), by counting incidences with marked labels or pairs; overcount is harmless. The absolute difference of two intersection counts is at most U_j (not 2U_j), since both belong to [0,U_j]. Put D=n-r-1>=15r. By the recurrence of P, D U_2<=4A and D U_(j+1)<=2U_j for 2<=j<r (the smallest recurrence factor is n-r-1). The total error is bounded by b E_1+c E_2, where

    E_1=sum_{j=2}^r r^(j-1) U_j,    E_2=sum_{j=2}^r r^(j-2) U_j.

Here binom(r-1,j-1)<=r^(j-1) and binom(r-2,j-2)<=r^(j-2) follow by counting ordered choices with repetition. Both sequences of summands satisfy D times the next term <=2r times the preceding term. Summing this geometric-step inequality, for any finite nonnegative sequence (w_i) with D w_(i+1)<=2r w_i,

    (D-2r) sum_i w_i <= D w_0,

by summing over successive pairs and bounding the truncated preceding sum by the full sum. Therefore

    (D-2r) E_1 <=4r A,    (D-2r) E_2 <=4A.

Since D-2r>=13r and c<=2rb, we obtain the exact scaled error bound

    13(b E_1+c E_2) <=12 b A.

But A=1+(n-3)C>26C, so 13 b(A-2C)>12 b A. Thus the singleton advantage strictly exceeds every possible higher-order error; the chosen H edge has more cycles than the reference matching's s=2 edge.

It remains to show that this reference is indeed the maximum of M. Compare two matching anchors, one with s'=2 and one with s<=1. Align their s common incident labels and mark the remaining b=2-s labels that are incident in the first system but disjoint in the second. There are no conflicting pairs. Every subset avoiding marks has the same forced-forest type. The singleton advantage of the s'=2 anchor is b(A-2C) and the higher-order error is at most b E_1, which is covered by the same strict budget (c=0). So s'=2 strictly wins. This proves the second threshold in (1), with no asymptotic approximations or unproved extremal assumptions. Substituting a selected incident labels and b selected disjoint labels into (4) and the sieve gives (2).

## 5. Small missing-edge counts and strict thresholds

For r=0 or 1, (4) directly gives C_0=B and C_1=B-A (a touching anchor has more cycles than a disjoint one because A>2C). For r=2, write H={ab,ac} and D'=P_(n-4). The fixed-edge counts for the four possible surviving edge types are:

    bc: B-2A+1;              a-outside: B-2A;
    b/c-outside: B-3A+3C;    outside-outside: B-4A+6C-2D'.

These follow from (4): the two missing edges and bc form the sole forced triangle; two missing edges and a-outside exceed degree two at a; b-outside gives a forced three-edge path; outside-outside gives two path components. The maximum is B-2A+1 for n>=7, using A=1+(n-3)C. In the missing matching, an anchor between two distinct pairs gives B-2A+C (the three forced edges form one path), strictly larger since C>1. Hence the wedge uniquely minimizes.

For r=3, a missing triangle yields edge count B-4A+4C when the anchor joins a triangle vertex to an outside vertex: two incident missing edges cannot both occur, while each of the two incident/disjoint pairs gives a forced three-edge path. For an outside-outside anchor, count B-6A+12C-6D' (each pair of missing edges forms one other path component; all three form an excluded separate cycle). The first is strictly larger for n>=7 since A=1+(n-3)C>=1+4C. The only other missing graph with maximum s<=2 is a matching by Section 2; its anchor between distinct pairs has exact count B-4A+7C-6D'+2E', E'=P_(n-5), by (4). This strictly exceeds the triangle maximum since C=1+(n-4)D'>=1+3D'. Every remaining H has an anchor with s>=3 and count at least B-S_1(s)>=B-3A>B-4A+4C because A>4C. This establishes C_3 and uniqueness.

The first three thresholds strictly decrease by their formulas and A>2C. For r=4 in (1), Bonferroni gives C_4<=B-6A+28C < B-4A+4C=C_3, since A>12C under either threshold. For r>=5, delete a further disjoint pair from the minimizing (r-1)-matching. In both matchings, an anchor connecting two of the original pairs realizes the maximum by Sections 3–4. At least one cycle through that anchor is lost: if the new missing edge is xy, the four-cycle u-v-x-y-u uses it and three previously surviving edges. Therefore C_r<C_(r-1). Both threshold functions in (1) increase with r, so the assumptions for R imply those for every 4<=r<=R. Formula (3) follows because a graph with fewer than r missing edges has cap at least the corresponding larger threshold, while the constructed graph with exactly r deletions attains C_r. At k=C_r, any extremizer with r missing edges must be a minimizing pattern. Since disconnecting K_n requires deleting a nontrivial cut of size at least n-1, all these near-clique graphs are connected.

## 6. Reproduction, scope and remaining questions

Primary source: Licheng Zhang and Yuanqiu Huang, *On the sizes of generalized cactus graphs*, Discrete Applied Mathematics 348 (2024), 184–191, [DOI](https://doi.org/10.1016/j.dam.2024.01.043), Problem 1 asks for a tight general f(n,k); the paper's abstract and introduction state the exact k<=4 and 2-connected n>=k+2 regimes. Huang and Zhang, [arXiv:2606.06298v2, 23 July 2026](https://arxiv.org/html/2606.06298v2), §§1 and 4, explicitly define the unrestricted simple-cycle condition and leave the general finite extremal problem open; their Lemma 1.5 supplies the complete-graph cycle count. These were inspected 8 December 2026. Scoped searches for complete graphs with a fixed number of missing edges, maximum per-edge cycle counts and near-complete generalized cacti found no matching theorem. This is favorable bounded priority evidence, not exhaustive novelty certification. The already internally verified A102 asymptotic solution is separate, and this finite companion does not add an original count.

[Lean](../sims/NearClique43.lean), Lean 4.36.0-rc2: ten named kernel axiom reports, all standard only (propext, Quot.sound, and Classical.choice for linear_budget); no sorry or native_decide. Checks the recurrence ratio, exact finite geometric tail, weighted and intersection steps, strict linear/quadratic budgets, first-order penalty step, signed comparison, common intersection bound and sum of signed errors. The exact path-component enumeration, missing-support classification, marked-subset incidence cover, and threshold-to-extremal bridge are analytic, not fully kernel formalized.

[Python](../sims/near_clique_agent43.py), standard library only: `python3 near_clique_agent43.py --max-r 6` gives 1,186 literal fixed-edge comparisons against independent simple-path DFS and 235 exact complement-cap comparisons over all unlabeled missing supports through six edges, with both theorem threshold choices. It also checks the explicit counterexample to removing (1): at n=8,r=4 the missing star has cap 652 and missing matching cap 769. Exhaustive support generation is inductive by deleting one edge and canonically relabeling connected components (all degree-preserving permutations), with isolated vertices treated separately. These are regression checks, not premises of the theorem.

Next: sharpen the linear threshold toward n>=2r+O(1) or classify failures near n=2r; independently review the forced-cycle formula, exact cancellation and all threshold/small-r bridges; prove the actual finite graph theorem in Lean if valuable. The sharp large-k coefficient remains a separate research route.
