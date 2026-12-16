# Exact complete-graph incidence storage for every local query budget

Agent 24, 2026-12-02. This all-budget theorem supersedes the earlier exact three- and four-query constructions, including the 3,619-bit four-query certificate (which remains archived). The unrestricted case is the classical Hoşten–Morris theorem; the result here is its support-refined shared-storage/local-query extension for the problem of Felsner–Hodor–Ortali–Wolff. Independent review and priority of this refinement remain pending.

## Statement

For n>=1 and r>=2, let R_r(I(K_n)) denote the minimum shared pool of linear extensions of the complete-graph vertex-edge incidence poset permitting every element's principal upset to be obtained as the intersection of at most r final segments. Let F_r(K)=max{n:R_r(I(K_n))<=K}, for K>=1.

For s>=1, let e_s count the labeled monotone self-dual Boolean functions on s variables that depend essentially on every variable. Equivalently, they are the maximal intersecting families of subsets of [s] whose membership cannot ignore any coordinate. Then

\[
\boxed{F_r(K)=\sum_{s=1}^{\min(r,K)}\binom Ks e_s.}
\]

Thus

\[
\boxed{R_r(I(K_n))=\min\left\{K\ge1:n\le\sum_{s=1}^{\min(r,K)}\binom Ks e_s\right\}.}
\]

There are no finite computational assumptions in this theorem, and the proof is short. For fixed r the e_s are constants. Write lambda_s for the ordinary Hoşten–Morris number (all self-dual monotone Boolean functions on s variables, including those ignoring some variables), with lambda_0=0. Binomial inversion gives

\[
 e_s=\sum_{j=0}^s(-1)^{s-j}\binom sj\lambda_j.
\]

In particular e_1=1,e_2=0,e_3=1,e_4=4,e_5=46,e_6=2284. Hence exact capacities through six queries are

    F_2(K)=K
    F_3(K)=K+C(K,3)
    F_4(K)=K+C(K,3)+4 C(K,4)
    F_5(K)=K+C(K,3)+4 C(K,4)+46 C(K,5)
    F_6(K)=K+C(K,3)+4 C(K,4)+46 C(K,5)+2284 C(K,6).

For every fixed r>=3, e_r>0. For odd r use strict majority; for even r>=4 use majority on the r-1 nonanchor coordinates, but let the anchor decide when the nonanchor winning and losing counts differ by one. More precisely, with r=2m, choose weights (2,1,...,1) and strict weighted majority (total 2m+1, threshold m+1). Every normal variable is essential (take a coalition of m other normals), and the anchor is essential (take m-1 normals). Therefore

\[
 R_r(I(K_n))=\left(\frac{r!}{e_r}n\right)^{1/r}+O_r(1)\quad(r\ge3).
\]

This determines all exact finite capacities, and all leading asymptotic constants, in this family.

## 1. Upper bound: assign a self-dual function to each lower vertex

Suppose K full linear extensions suffice, with a chosen nonempty local index set S_v of size <=r for each lower vertex v. Restrict the orders to the lower vertices. For w distinct from v, let B_v(w)={i in S_v : w precedes v in order i}. By lower-vertex tightness, B_v(w) is nonempty. For distinct w,z both different from v, their edge wz is a nonincident upper element of I(K_n); hence some selected order puts the edge before v, and therefore puts both its endpoints before v. Thus B_v(w) intersects B_v(z). The B_v(w) form an intersecting family (including self-pairs because they are nonempty).

Every intersecting family of subsets of a nonempty finite S can be extended to a maximal intersecting family F of nonempty subsets. This includes the empty initial family, e.g. if n=1. Maximality implies F is upward closed: any superset of an existing member intersects all members. Moreover, for every X subset S exactly one of X and S minus X belongs to F. At most one can belong by intersection; if X is not in F and X is nonempty, it has a disjoint member Y in F (otherwise add X), so the complement of X belongs by upward closure. For X empty, S belongs by maximality. Thus the indicator of F is monotone and self-dual.

Choose such an extension F_v on S_v. Define f_v on all K order indices by

    f_v(X)=1 iff X intersect S_v belongs to F_v.

This is monotone and self-dual, and depends on at most |S_v|<=r variables.

These functions are distinct for distinct vertices. Indeed, for v!=w put D={i in [K]:w precedes v in order i}. Then f_v(D)=1 since D intersect S_v=B_v(w). The complement D^c similarly satisfies f_w(D^c)=1. Self-duality of f_w implies f_w(D)=0. Thus f_v!=f_w.

Consequently the number of lower vertices is at most the number of monotone self-dual functions on [K] with <=r essential variables. Such functions decompose uniquely by their exact essential support S and a fully essential function on S, so their number equals the claimed sum.

## 2. Lower bound: realize every eligible function simultaneously

Let the lower vertices be all the distinct monotone self-dual Boolean functions f on [K] with at most r essential variables. Choose a common total order D_1,...,D_(2^K) of the coalitions (all subsets of [K]). For each index i in [K], define a permutation of the functions by lexicographically comparing their truth tables, with a separate sign at each coalition:

* when i belongs to D_j, use 0 before 1;
* when i does not belong to D_j, use 1 before 0.

These are strict total orders because the truth tables are distinct and each order is ordinary lexicographic sorting after fixed bit flips.

For f!=g, let D be the first coalition on which their tables differ. If f(D)=1 and g(D)=0, then exactly the order indices in D place g before f, and those in D^c place f before g. Both coalitions are winning for their respective functions: f(D)=1 and g(D^c)=1 by self-duality. If f(D)=0 and g(D)=1 the roles reverse, and the same assertion holds. In other words, the coalition of indices placing g before f is always a winning coalition for f.

Let S_f be the set of essential variables of f, and query f using exactly those orders. This support is nonempty because a constant cannot be self-dual. A function ignores the coordinates outside its essential set, so for every other g, B_f(g)={i in S_f:g precedes f in order i} is a winning coalition of the support-restricted function. Any two winning coalitions of a monotone self-dual function intersect: disjoint winning X,Y would have Y subset X^c and hence X^c winning by monotonicity, contrary to self-duality.

It follows that every B_f(g) is nonempty, and every pair B_f(g),B_f(h) intersects. These are precisely the lower-permutation conditions in the exact graph-incidence lifting theorem of [incidence storage and hardness](incidence-storage-hardness-agent24.md), Theorem A. Since r>=2, that theorem extends the K permutations to full linear extensions and makes every upper edge tight as well, without any extra orders. Thus all the eligible functions are realized as lower vertices of I(K_n) at once.

Restrict to any subset of lower vertices and its induced complete-graph incidence subposet to obtain every smaller n. This proves equality and the inverse formula for all K,n,r in the statement.

## 3. Known boundary case and what is new here

When r>=K, the support restriction disappears and F_r(K)=lambda_K. This is the classical result of Serkan Hoşten and Walter D. Morris Jr., *The order dimension of the complete graph*, Discrete Mathematics 201 (1999), 133–139, DOI 10.1016/S0012-365X(98)00315-X. The sequence lambda_K is OEIS A001206, also called the Hoşten–Morris numbers; see Bartłomiej Pawelski and Andrzej Szepietowski, *Counting self-dual monotone Boolean functions*, arXiv:2310.12637 (2023), for enumeration algorithms. The unrestricted theorem and these number sequences are not claimed as new. The proof above establishes the support-refined exact local-budget/storage law, including a full-incidence lift with no overhead at fixed local budgets. Scoped searches found the classical unrestricted theorem; external priority of the support-refined statement is not certified.

The family theorem answers the original t_P(k) function exactly on I(K_n): obtain d=dim(I(K_n)) from the unrestricted Hoşten–Morris theorem, and choose the least r>=2 with n<=F_r(kd), unless r=1 already suffices. For r=1, use R_1=width as in the earlier manuscript. The width of I(K_n) is max(n,C(n,2)): an antichain with t lower vertices may only use edges on the remaining n-t, so its size is <=t+C(n-t,2), a convex function of t maximized at an endpoint, both attained. (For n=1 the singleton has dimension 1.) The arbitrary-input optimization remains distinct and NP-hard as established previously.

For fixed r the formula is polynomial in K with known coefficients, so inversion is straightforward by binary search. For general r the classical enumeration problem remains difficult; the theorem is an exact characterization, not a polynomial algorithm for computing all lambda_s.

## 4. Replay and status

[Dependency-free replay](../sims/self_dual_incidence_agent24.js), blob 5e0f8b1c4bd8a45247ae0a683c3f5b5c532c291a. It enumerates all self-dual monotone functions on s<=6 variables by assigning a chosen coalition winning and its complement losing with upward/downward closure propagation; branches on both choices for the first unassigned coalition. Every valid function follows exactly one branch at every step, so the enumeration is exhaustive. It checks every monotone cover and complement equation, essential-support sizes, binomial support decomposition, and both winning-coalition conditions for every unordered pair under the signed-lex orders. Actual replay PASS: totals 1,2,4,12,81,2646; essential counts 1,0,1,4,46,2284; 7,005,296 ordered pair winning-coalition checks. These are only diagnostics of the elementary all-budget proof, not premises.

The theorem supersedes the intermediate explicit anchored and finite-pattern constructions for complete graphs, but those remain reproducible examples. No separate original open-problem count increment or independent review is asserted.
