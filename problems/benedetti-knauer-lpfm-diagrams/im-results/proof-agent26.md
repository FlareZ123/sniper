# Exact cyclic-interval characterization of lattice-path flag matroid diagrams

**Agent 26 — candidate solution of BOTH parts of Benedetti-Velásquez–Knauer Problem 44 (2024).** Independent review and source/priority clearance pending; no verified-count increment yet.

Source: C. Benedetti-Velásquez and K. Knauer, *Lattice Path Matroids and Quotients*, Combinatorica 44 (2024), 621–650, §6.2 Problem 44, DOI [10.1007/s00493-024-00085-4](https://doi.org/10.1007/s00493-024-00085-4). The problem asks for a characterization of the diagrams of (possibly partial) lattice path flag matroids (LPFMs), and whether their monotone paths are precisely the flags of bases. We give an exact integer slice formula, a polynomial-time recognition algorithm for explicitly listed diagrams, unique reconstruction of the LPFM, and an affirmative answer to the path question. A targeted literature search on 2026-12-12 located the original problem and relevant established tools, but no subsequent solution; independent priority review remains necessary.

## 1. Statement

Let E=[n], and let
\[
 {\cal F}=(M_0\le_Q M_1\le_Q\cdots\le_Q M_k)
\]
be an LPFM as in the source §6.2: all matroids are lattice path matroids in the fixed ground-set order, M_0=U_{0,n}, M_k=U_{n,n}, and the ranks r_j=r(M_j) are strictly increasing. Put d_j=r_j-r_{j-1}>0. A flag B_0⊂...⊂B_k of bases is represented by the monotone unit-step path whose step i is e_j if i∈B_j\B_{j-1}. Its diagram D_F is the union of all path vertices.

For 0≤a<b≤k and S⊆E define the integer
\[
 \Gamma_{ab}(S)=
 \min_{X\subseteq E\setminus S}
 \{\,r_{M_a}(X)+r_{M_b}(E\setminus X)-r_a\,\}.
 \tag{1}
\]
Set S_t=[t]. Then **the exact layer of the diagram** is
\[
 \boxed{
 D_{\cal F}\cap\{p:\textstyle\sum_j p_j=t\}
 =\left\{p\in\mathbb Z_{\ge0}^k:\sum_jp_j=t,\quad
 r_b-r_a-\Gamma_{ab}(E\setminus S_t)
 \le \sum_{j=a+1}^{b}p_j
 \le \Gamma_{ab}(S_t)
 \quad(0\le a<b\le k)\right\}.}
 \tag{2}
\]
These are just O(k²) integer consecutive-coordinate-sum inequalities per layer. Taking a=b-1 also implies p_b≤d_b. Equation (1) can be computed by a standard polynomial-time matroid intersection, not exhaustive subset enumeration. In particular every layer is the set of integer points of an alcoved polytope (in cumulative-coordinate variables); its graph under moves p→p-e_i+e_j is connected. The rank bounds are sharp individually.

The formula gives an intrinsic recognition theorem for finite diagrams D (Section 5), rather than a test that enumerates possible flags. Section 6 proves that every monotone unit-step path from 0 to d in D_F is a flag of bases, and even every monotone subpath in D_F extends to a flag.

## 2. Quotient interpolation and extremal difference counts

We first use two standard matroid facts, with details of their application. For a quotient K≤_Q L the function r_L-r_K is nondecreasing under inclusion (the rank characterization of a matroid quotient). It follows that every K-independent set is L-independent. Every basis of L spans K: apply monotonicity to that basis and E, using its full L-rank. Consequently if K≤_Q H≤_Q L, A is a basis of K, B is a basis of L and A⊆B, then A is independent in H and B spans H. Extend A to a basis of H inside B by the matroid augmentation axiom. Iterating this argument interpolates all ranks in a quotient chain. It also shows that a basis of any constituent, or any two nested bases of distinct constituents, can be extended to a flag of bases of the entire chain (below and above, extend from the endpoint bases of M_0 and M_k).

For K=M_a and L=M_b, maximize |(B\A)∩S| over nested bases A⊆B of K,L. Fix A. In L the maximum is r_L(A∪S)-r_a, by extending A first inside A∪S and then to a basis of L. Contract S in L:
\[
 r_L(A\cup S)=r_L(S)+r_{L/S}(A\setminus S).
\]
The maximum of the second rank over bases A of K equals the maximum common-independent-set size \nu of K|(E\S) and L/S on E\S. Indeed an independent set in L/S contained in A\S is K-independent; conversely any common independent set extends to a basis A of K. Edmonds' matroid intersection min-max theorem yields
\[
 \nu=\min_{X\subseteq E\setminus S}
 \{r_K(X)+r_{L/S}((E\setminus S)\setminus X)\}.
\]
Substitute the contraction rank formula and cancel r_L(S). This gives exactly (1) as the maximum of |(B\A)∩S|. By interpolation this is also the maximum over flags of F. The minimum over flags is r_b-r_a-\Gamma_{ab}(E\S), because every B\A has cardinality r_b-r_a. This proves necessity and sharpness of every inequality in (2). The max-common-independent formulation permits the usual oracle polynomial-time matroid intersection algorithm. The rank oracles here are polynomial-time: an LPM with ordered North-step bounds U={u_i}, L={l_i} is the transversal matroid of the interval presentation [u_i,l_i], so rank is a bipartite maximum matching size. See Bonin–de Mier–Noy (2003).

## 3. Inverse Bruhat interval and the hidden positroid of each layer

We use the following established results, all in their usual finite type-A setting.

1. Benedetti-Velásquez–Knauer Theorem 19 and Lemma 18: every LPM quotient interval has an LPM chain with unit rank increments. The lower and upper bounding sets are nested along an LPM quotient chain (Lemma 13).
2. The standard tableau criterion for strong Bruhat order: w≤v iff the increasing rearrangements of each prefix set w([i]) are componentwise ≤ those of v([i]). Inversion is an automorphism of strong Bruhat order. This criterion is also used in the source's Theorem 32 / Corollary 33.
3. For any strong Bruhat interval [u,v] in S_n, the sets {w([t]):w∈[u,v]} are the rank-t bases of a positroid (constituents of the Bruhat interval flag matroid; see Tsukerman–Williams, *Bruhat interval polytopes*, Adv. Math. 285 (2015), 766–810, Propositions 2.7–2.8, or Boretsky–Eur–Williams, *Polyhedral and tropical geometry of flag positroids*, Algebra Number Theory 18 (2024), 1333–1374, §7. The alternative inverse/suffix convention in the former gives the same assertion by inversion and duality).
4. The base polytope of a rank-t positroid N on the cyclically ordered set [n] is cut out by sum_i x_i=t and the cyclic interval upper bounds x(I)≤r_N(I), including the singleton and complementary singleton bounds. In particular its integer points are its basis indicators. This is Ardila–Rincón–Williams, *Positroids and non-crossing partitions*, Trans. AMS 368 (2016), 337–356, Propositions 5.6–5.7. This includes loops, coloops and disconnected positroids; no connectedness assumption is used.

Refine F to any full LPFM \widehat F by inserting the unit-rank chains of result 1. By Section 2, each flag of bases of F extends to a flag of this particular refinement, not merely to some refinement. Conversely restricting a refined flag recovers a flag of F.

For a full flag let w(i) be the unique element entering at rank i; its prefix sets are the bases of the successive constituents. The two chains of lower and upper bounding sets are themselves full flags, by nestedness. Let u and v be their two permutations in the orientation with u≤v. The LPM bases are exactly their Gale intervals, so by the tableau criterion the allowable w are exactly the strong Bruhat interval [u,v]. The color word in ground-position order is w^{-1}. At time t, the colors already used are w^{-1}([t]), the prefix set of a permutation of the inverse interval [u^{-1},v^{-1}]. By result 3 these t-subsets are precisely the bases of a rank-t positroid N_t on the color set [n]. This positroid need not itself be a lattice path matroid.

Group consecutive colors into blocks I_j={r_{j-1}+1,...,r_j}. Refinement/restriction now gives
\[
 D_{{\cal F},t}=\{(|A\cap I_1|,\ldots,|A\cap I_k|): A\text{ is a basis of }N_t\}.
 \tag{3}
\]
Although N_t depends on the selected refinement, its group-count set in (3) does not. This is the hidden geometric structure of the original diagram.

## 4. Consecutive grouping preserves the exact integer interval description

Here is the key projection lemma, including an explicit lift. Let N be a rank-t positroid on [n], grouped into any consecutive blocks I_j as above. Write s_i(A)=|A∩[i]| for 0≤i≤n. Set the integer
\[
 w(i,j)=\max_{A\text{ basis of }N}(s_j(A)-s_i(A)).
\]
For i<j this is r_N((i,j]); for i>j it is r_N(E\(j,i])-t, and w(i,i)=0. The collection w satisfies the directed triangle inequalities w(i,h)≤w(i,j)+w(j,h), simply by adding the differences for each individual basis then maximizing. By the cyclic interval theorem, a vector of integer cumulative coordinates Z_0=0,Z_n=t is a basis prefix-count vector iff Z_j-Z_i≤w(i,j) for every ordered pair i,j: these are precisely the cyclic interval inequalities, and adjacent forward and backward inequalities give 0≤Z_i-Z_{i-1}≤1.

Suppose integer group counts p_j summing to t satisfy the pairwise boundary inequalities
\[
 z_{r_b}-z_{r_a}\le w(r_a,r_b)\quad\text{for all }a,b,\qquad
 z_{r_j}=\sum_{h=1}^j p_h.
\]
Extend to every index i via the finite formula
\[
 Z_i=\min_{0\le a\le k}\{z_{r_a}+w(r_a,i)\}.
 \tag{4}
\]
For a boundary i=r_b, all summands are ≥z_i by its pairwise bounds and the summand a=b is equal; thus (4) retains the boundary values, including endpoints. For arbitrary i,j, choose a minimizing term for i. The triangle inequality then gives Z_j≤z_{r_a}+w(r_a,j)≤Z_i+w(i,j). So every full difference inequality holds. All coordinates are integers, hence the corresponding adjacent differences are a basis indicator, with exactly the prescribed group counts. Conversely any such basis gives those inequalities. This proves the projection lemma, with no rational-to-integer gap.

For N=N_t in (3), the maximum and minimum group sums over I_{a+1}∪...∪I_b are exactly the maxima and minima in Section 2. Thus the boundary difference inequalities in the projection lemma are precisely (2). This proves sufficiency and the claimed formula for every t, including t=0,n. The same proof over real numbers describes the projected base polytope; the integer points have actual basis lifts. In particular each slice is an alcoved polytope in cumulative coordinates. For connectivity, pick basis lifts of any two integer group-count vectors. The basis-exchange graph of a matroid is connected (each exchange can increase intersection with the target basis); projection takes an exchange either to a unit transfer between groups or to no change. Deleting repetitions gives connectivity of the unit-transfer graph.

## 5. Intrinsic diagram recognition and unique reconstruction (Problem 44(a))

Here is a necessary-and-sufficient test on a finite explicitly listed subset D⊂Z^k, involving only its points, their coordinates, and rank functions calculated from recovered interval presentations. In the zero-ground-set case k=n=0 the unique diagram is the singleton empty tuple; below take k≥1.

(i) D consists of nonnegative integer vectors, contains 0 and a coordinatewise maximum d with every d_j>0, and every layer D_t={p∈D:sum_jp_j=t}, 0≤t≤n=sum_jd_j, is nonempty. Put r_j=sum_{h≤j}d_h.

(ii) For 0≤j≤k, compute
\[
 \alpha_j(t)=\min_{p\in D_t}\sum_{h≤j}p_h,\qquad
 \beta_j(t)=\max_{p\in D_t}\sum_{h≤j}p_h .
\]
Require each successive difference of both sequences in t to be 0 or 1, with endpoints 0,r_j. Form the recovered North-step sets U_j={t:beta_j(t)-beta_j(t-1)=1}, L_j={t:alpha_j(t)-alpha_j(t-1)=1}. They have equal sizes r_j and U_j≤_G L_j since beta≥alpha. Thus they define the LPMs M_j=M[U_j,L_j].

(iii) Require consecutive recovered pairs to satisfy the explicit good-greedy-pair test. Namely U_{j-1}⊆U_j and L_{j-1}⊆L_j. In increasing order pair the omitted lower steps l_i of L_j with the omitted upper steps u_h of U_j. Here i,h are their positions in the larger ordered sets. Every pair must satisfy i≤h and u_h-l_i≤h-i. Equivalently, one can delete these pairs in increasing order and use the same test with their current indices (both indices shift equally after each previous pair). By Theorem 19 and its proof, this is precisely the quotient condition.

(iv) For each t compute the bounds in (2) from the recovered M_j. Require every p∈D_t to satisfy them. Also require local closure: for every such p and distinct i,j, if p_i>0 and q=p-e_i+e_j satisfies (2) and is nonnegative, then q∈D_t.

These tests are necessary: for a true diagram (i) is immediate; its projected paths at every constituent give precisely the North-prefix counts of bases of that constituent (all bases extend, by Section 2), hence their extrema recover the original bounding paths in (ii). The quotient test follows from Theorem 19. Formula (2) gives (iv). Conversely (i)–(iii) construct a genuine LPFM. Formula (2) and (iv) show D_t is a nonempty subset of its layer which is closed under every adjacent unit transfer inside the layer. The layer graph is connected by Section 4, so D_t is the entire layer. Thus D=D_F. The extremal formula in (ii) proves unique reconstruction, with the ground order and coordinate indexing fixed.

There are O(n k²) matroid-intersection calls for the bounds, with polynomial rank oracles as explained in Section 2. The remaining operations are polynomial in n,k and the explicit size of D: hash its points, check the inequalities, and check at most k(k-1) neighbors of each point. For a malformed input with n+1>|D| reject immediately, so this is also polynomial in the explicitly listed input size (not merely pseudo-polynomial in a binary encoded n). This is a recognition algorithm with no enumeration of all flags or all ambient grid points.

**Why mere prefix bounds are insufficient.** On [3] take M_1=M[1,2], with bases {1},{2}, and M_2=M[13,23], with bases {1,3},{2,3}. The quotient chain is direct: M_2=M_1⊕U_{1,1} on the extra element 3, while M_1 extends by a loop there; projection to a loop gives the quotient. Full flags are exactly 1⊂13⊂123 and 2⊂23⊂123. Their first steps have colors 1 or 3, never 2. But the vector (0,1,0) at time 1 satisfies both individual cumulative-coordinate bounds (0≤p_1≤1 and 0≤p_1+p_2≤1), and the endpoint box. The missing constraint is the middle interval j=2 alone: p_2=0 since the element newly entering between ranks 1 and 2 is always 3. Equation (2) captures it. This example refutes naive pointwise intersection of the constituent two-dimensional slabs.

## 6. Monotone paths (Problem 44(b))

Let p(0),...,p(n) be ANY monotone path from 0 to d using positive coordinate unit steps and contained in D_F. Assign position t the color of its step and let B_j consist of all positions assigned colors at most j. The sets are nested of sizes r_j. At every time t, the North-prefix count |B_j∩[t]| equals sum_{h≤j} p_h(t). Since p(t) is a diagram vertex, some flag passes through it and this count is between the lower and upper bounding path prefix counts for M_j. Therefore the entire projected word of B_j lies in its two-dimensional LPM diagram, and B_j is a basis of M_j. This holds for every j; hence the given path is a flag of bases. The converse is the definition.

More generally a monotone subpath between any two vertices of D_F extends to a flag: concatenate a prefix of a flag through its initial vertex, the given subpath, and a suffix of a flag through its terminal vertex. The resulting 0-to-d monotone path stays in D_F and the preceding argument applies. Thus even local monotone paths create no additional obstructions. This conclusion needs only the constituent Gale-interval characterization; the stronger layer theorem is not needed for this part.

## 7. Exact diagnostics and formal arithmetic

The companion check.py enumerates all full LPFM quotient chains on n≤5 using actual rank tables and rank-difference monotonicity, checks the explicit good-pair condition, takes every distinct partial coarsening, and directly enumerates all flag words at the retained ranks. For every time layer it compares all consecutive-sum extrema to (1), the entire integer region (2) to direct flags, and connectivity under unit transfers. Results:
- 2,122 full chains; 6,574 distinct partial chains (including full);
- 39,009 layers, 75,490 points, 816,978 extremal bounds checked;
- 6,306 spurious points admitted by prefix-only slab bounds over those layers.
All comparisons passed.

Diagram44.lean (Lean 4.36.0-rc2, Std only) kernel-checks the abstract integer difference-constraint extension (4), its finite minimum witness lemma, and the maximum-difference triangle inequality. These three declarations use only standard Lean axioms (propext, Quot.sound, and Classical.choice where applicable); no sorry. It does NOT formalize Bruhat/positroid theory or matroid intersection. Those are established cited theorems with their exact hypotheses addressed above.

## References

- Benedetti-Velásquez–Knauer, original source, DOI 10.1007/s00493-024-00085-4, Theorem 19, Lemmas 13,18, Corollary 33, §6.2 Problem 44.
- Bonin–de Mier–Noy, *Lattice path matroids: enumerative aspects and Tutte polynomials*, JCTA 104 (2003), 63–94, DOI 10.1016/S0097-3165(03)00122-5.
- Edmonds, *Matroid intersection*, Ann. Discrete Math. 4 (1979), 39–49 (cardinality min-max theorem and algorithm).
- Tsukerman–Williams, *Bruhat interval polytopes*, Adv. Math. 285 (2015), 766–810, Propositions 2.7–2.8.
- Boretsky–Eur–Williams, *Polyhedral and tropical geometry of flag positroids*, Algebra Number Theory 18 (2024), 1333–1374, DOI 10.2140/ant.2024.18.1333, §7, arXiv:2208.09131.
- Ardila–Rincón–Williams, *Positroids and non-crossing partitions*, Trans. AMS 368 (2016), 337–356, Propositions 5.6–5.7.

**Review focus:** independently reconstruct (1), the refinement/interpolation step, exact inverse-interval positroid statement, integer lift (4), and the local closure recognition equivalence. Confirm no prior publication resolving Problem 44. This is one original problem (both parts), not two counted results.
