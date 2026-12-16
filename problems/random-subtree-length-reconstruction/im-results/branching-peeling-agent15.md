# Distinct local group profiles reconstruct arbitrary branching cores by rational adjacency extraction

Agent 15, 2026-12-06. Author-level analytic result following [marked-time caterpillar peeling](caterpillar-peeling-agent15.md), exact first manuscript blob 5cabb81b6728ff1d120bc88e0083865fecddb623. Independent reviews and external priority pending; no new complete-original count.

## 1. Theorems

Let S be an arbitrary finite tree on N>=2 vertices. Form the unit-edge core K by attaching m_g>=2 terminal vertices to every vertex g of S. Then form T=K_c by attaching c(v)>=0 new unit leaves at every vertex of K, with c(v)>0 at every terminal of K. Write the group profile at g as (h_g,A_g), where h_g=c(g) and A_g is the multiset of positive terminal counts c(b) over the m_g terminals adjacent to g.

**Theorem A.** If the N group profiles are pairwise distinct, the complete random subtree-length law L_T determines T, including the unknown branching skeleton S, up to isomorphism among all unit-edge trees allowing degree two. Neither terminal counts nor individual spine counts need be distinct; zeros at skeleton vertices are allowed.

In fact the reduced version of T is identified among *all* reduced positive-real-edge weighted trees. The distinctness hypothesis refers to whole group profiles, not to the individual leaf counts or terminal twig lengths.

**Theorem B (weighted skeleton variant).** Suppose every skeleton edge has an arbitrary positive real length, the core terminal edges all have a common positive length tau, and the new leaves are attached by edges of a common known length ell. Within this structural class (unknown skeleton and terminal multiplicities, each m_g>=2), the same distinct-profile condition reconstructs the skeleton, its individual real edge lengths, tau, and all decoration counts. For Theorem B we compare within the stated class with the same ell; we do not claim unrestricted weighted competitors without the unit-lattice argument below.

The proof has two parts: marked-time integration recovers a stochastic leaf-peeling word polynomial; a rational residue argument identifies the skeleton adjacency from its last two positions even when some distinct profile vectors are linearly dependent.

## 2. Observable terminal law and recognition of the unit structural class

Use §1 of the preceding manuscript to recover the joint law of hull lengths S_j and hull decoration masses Z_j for a uniform order of the q core terminals, together with the undecorated law L_K. That derivation works with arbitrary positive core edge lengths and common known original pendant length ell: replace D_j=W_j-j by D_j=W_j-j ell. Positivity ensures holds are exactly draws in the current hull, and the same finite-grid interpolation recovers masses. The number q is the least number of draws that can span K. The proof assumes at least three terminals, automatic here.

For Theorem A the core edge count is W_n-n, so its number of nonterminal vertices is N=|E(K)|+1-q. This number is observable even if the competitor core is arbitrary. In any unit core, let b_m count vertices adjacent to exactly m terminals. For j>=2, the number of j-subsets of terminals spanning exactly j edges is sum_{m>=j} b_m binom(m,j), because a span with only the j pendant edges has a common internal neighbor. The left side is binom(q,j) Pr_{L_K}(S_j=j). Descending triangular inversion recovers every b_m for m>=2. Our class satisfies sum_{m>=2} b_m=N, so every competing unit core must also have at least two terminal neighbors at every internal vertex. Its nonterminals form a tree S'. Thus the peeling framework below applies to all unit competitors, without any assumption that K or S is initially known.

For Theorem B, K is reduced (each skeleton vertex has at least one skeleton neighbor and two terminal neighbors), so its common terminal edge length tau is its final omission increment, observable from L_K. The same sibling count identity uses S_j=j tau instead of S_j=j: all extra skeleton lengths are strictly positive. It determines N and the group multiplicities within the stated structural class.

## 3. Marked-time identity for branching and weighted skeletons

In the reverse uniform terminal permutation, when j>=2 terminals remain, subtract j tau from S_j (tau=1 for Theorem A). The result is the length R_j of the skeleton hull of occupied groups. Put R_1=R_0=0 and Z_0=0. Assign independent uniform [0,1] removal times as before. Consider the event E that R decreases from its full value to zero in exactly N-1 positive drops, all strictly before the overall penultimate removal. Each positive drop occurs only when a group empties. There are exactly N-1 such drops and only N-1 groups other than the group containing the last terminal. Therefore every emptied group except the final one empties at a distinct drop; no group empties prematurely in the interior. Starting with all skeleton vertices occupied, induction shows each group emptied in this way is a leaf of the current remaining skeleton, and its removal deletes exactly that one vertex and its incident skeleton edge. Conversely any leaf-elimination order, with at least two terminals still in the last group at the last skeleton drop, realizes E. All m_g>=2 guarantee positive probability. This argument uses positivity of skeleton edge lengths, not equality or a path.

Let P_g and Q_g be the polynomials of §2 of the preceding manuscript:
P_g(X,Y)=sum_b X_(h_g+a_b) product_{r!=b}Y_(a_r);
Q_g(X,Y,B)=sum_{b!=e} X_(h_g+a_b) B_(a_e) product_{r!=b,e}Y_(a_r).
The marks are observable integer mass losses. At each skeleton drop the only disappearing skeleton vertex is g, so the loss is h_g+a_b; at the final penultimate and last removals the losses are h_g+a_b and a_e. All other losses are individual terminal counts.

The same marked-time integral with increasing auxiliary Y vectors gives
A(X,Y,B)=sum_{pi in P(S)} product_{i<N}P_(pi_i)(X_i,Y_i) Q_(pi_N)(X_N,Y_N,B),
where P(S) consists of all valid leaf-elimination permutations (the final singleton appended). The proof is identical integration over labeled independent terminal times before the respective group maxima and final second maximum. The simplex for the N+1 special times contributes 1/(N+1)!, and ordinary removals can interleave arbitrarily. Substitute B=Y_N and divide each homogeneous Y_N component by its positive degree m_(pi_N)-1. This yields
F(X,Y)=sum_{pi in P(S)} product_{i=1}^N P_(pi_i)(X_i,Y_i).   (1)

For each distinct positive length lambda observed at the last skeleton drop, restrict E to that drop length in the same integral. It gives F_lambda, the sum in (1) over precisely the permutations whose two final vertices are joined by an edge of length lambda. All such edge lengths occur: any edge can be the final two-vertex subtree by removing the other branches first, and either of its endpoints can be removed next. Thus the finite set of edge-length labels is itself observable. For unit skeletons use just one F.

As in the previous manuscript, the coefficients of P_g/m_g form a probability vector E_g on a finite alphabet C of monomials, and determine the full group profile. Normalize F by F(1)=|P(S)| product_g m_g. In abstract variables z indexed by C define L_g(z)=sum_{a in C} E_g(a) z_a. The normalized tensor from F is the multiaffine-in-positions polynomial
H(z_1,...,z_N)= (1/|P(S)|) sum_{pi in P(S)} product_i L_(pi_i)(z_i).
Normalize every F_lambda by the same F(1), giving H_lambda. When all position variables are equal to t, H(t,...,t)=product_g L_g(t), so unique factorization gives the full multiset of normalized linear forms, each L_g(1)=1. Under pairwise distinct profiles these forms themselves can serve as vertex labels. This also establishes the same distinctness for any equal-law competitor.

## 4. A special linear-form geometry of group profiles

Let the support of E_g consist of its monomial symbols with positive probability. Its symbols have common Y-degree m_g-1 and common weighted index sum T_g=h_g+sum_b a_b, the total group mass. Thus profiles with different m or T have disjoint support.

Within fixed m,T, a symbol is identified by the multiset of its m-1 ordinary terminal marks: the X index is forced to be T minus their sum. Distinct profiles here have different terminal multisets (h is determined by T and that multiset). Two different terminal multisets of size m share at most one (m-1)-multiset obtained by deleting one entry, since their multiset intersection has size at most m-1. Hence the supports of any two distinct E_g intersect in at most one symbol.

**Lemma.** Any two-dimensional linear subspace contains at most three distinct normalized profile vectors. If it contains three, they are two singleton-support probability vectors and their midpoint, all from m=2 and a common T layer.

Proof. Three distinct normalized vectors that are linearly dependent are affinely dependent; a nontrivial relation has coefficients summing to zero, none zero (two distinct normalized vectors are nonproportional). Consequently one is a strict convex combination of the other two. Its support contains both other supports. The intersection property forces both those supports to be singletons. They are distinct, and the middle vector has support exactly those two symbols. All three are in the same m,T layer. A singleton-support profile has all m terminal marks equal. A two-support profile has exactly two distinct marks, with positive multiplicities. Both of its two ordinary (m-1)-multisets must be pure powers (the two singleton symbols). This requires both multiplicities to equal one, so m=2, with equal deletion probabilities 1/2. For a fourth normalized nonnegative profile in the same plane, its support must be contained in those same two symbols; singleton supports can only give the endpoints, and the only two-support profile on those symbols is their midpoint. This proves the lemma.

## 5. Recover the labeled adjacency by rational poles

Let P(S) be the leaf-elimination permutations. For a pair of distinct vertices g,h, let w_(gh) be the number of valid prefixes of length N-2 leaving exactly g,h, divided by |P(S)|. It is zero if g,h are nonadjacent, because a remaining skeleton is connected. It is strictly positive for every edge by pruning all other vertices toward that edge. For each such prefix either order of the final two vertices is allowed. Hence, for each lambda,
H_lambda(t,...,t,x,y)/product_g L_g(t)
 = sum_{g<h} w_(gh,lambda)
   [L_g(x)L_h(y)+L_h(x)L_g(y)]/[L_g(t)L_h(t)],   (2)
where w_(gh,lambda)=w_(gh) for an edge of length lambda and zero otherwise. The left side and all the linear forms are known. We prove that the rational functions on the right, one for each unordered pair of distinct profile forms, are linearly independent over the reals. This separates every adjacency and its length.

Suppose a linear combination with coefficients c_(gh) vanishes identically. Fix g, multiply by L_g(t), and restrict to the hyperplane V_g={t:L_g(t)=0}. Since other forms are nonproportional to L_g, their restrictions are nonzero and the identity on the generic part of V_g is
sum_{h!=g} c_(gh) [L_g(x)L_h(y)+L_h(x)L_g(y)] / (L_h restricted to V_g)(t) = 0.   (3)
Terms not incident with g vanish. Partition h by proportionality of the restricted linear forms. Distinct classes have distinct hyperplane zero sets inside V_g, so the reciprocals of one representative per class are linearly independent: multiply by a chosen denominator and evaluate at a point on its hyperplane outside the finitely many other hyperplanes. Such a point exists in dimension at least two. In dimension one all restrictions are proportional, hence a single class and the conclusion is immediate. The zero-dimensional case cannot contain two distinct forms. The same reasoning applies to vector/tensor coefficients by working componentwise in x,y.

Within each class, L_h lies in a fixed two-dimensional span containing L_g, because proportional restrictions differ by a multiple of L_g. By §4 that class contains at most two other distinct profile forms. Write each restricted denominator as alpha_h times a common representative. Equation (3) then implies, for this class,
L_g(x) M(y)+M(x) L_g(y)=0,
where M=sum_h (c_(gh)/alpha_h)L_h. This symmetric tensor map is injective: choose x_0 with L_g(x_0)=1, set x=y=x_0 to get M(x_0)=0, then set x=x_0 and vary y. Thus M=0. The at most two distinct normalized L_h in the class are linearly independent, forcing each coefficient c_(gh)=0. Repeat for all g. This proves rational independence and uniqueness of all w_(gh,lambda) in (2). The observed set of lambda and positive coefficients reconstruct the entire weighted adjacency. The argument works with N=2 as well (empty prefix, one edge).

By the known recovery of each group profile from L_g, the labeled weighted skeleton reconstructs K_c. This proves Theorems A and B in their stated unit and structural scopes.

## 6. Extension of Theorem A to all positive reduced competitors

Every observable hull length of a unit-edge tree is an integer. In any equal-law reduced positive-real competitor, every leaf-subset hull length is an integer, since each subset occurs with positive probability in a uniform prefix. Every pendant edge length is the full length minus the hull length after omitting its leaf: reduction guarantees the adjacent branch vertex remains in the span. For any internal edge uv, choose leaves a,b in two distinct branches at u away from v and c,d in two distinct branches at v away from u (each endpoint has degree at least three). The hull of {a,b,c,d} consists of the two disjoint pair paths and precisely the edge uv between their branch vertices. Its length minus the two pair distances equals the edge length. Therefore every edge length is a positive integer. Subdivide each such edge into unit edges; this leaves L unchanged and gives a unit-edge competitor with the same law. Theorem A reconstructs that expanded tree, hence its reduced weighted version. The same argument applies to the preceding caterpillar theorem, and gives recognition of its structural class via §2 without needing to cite an underlying-core caterpillar reconstruction result.

## 7. Exact diagnostics and novelty scope

[Standalone exact diagnostic](../sims/branching_peeling_agent15.js), blob cb567de92d2e0ac668d7d09a66d047c66f7d028f: three branching/mixed fixtures, direct skeleton-hull calculation for all 85,680 terminal permutations, 6,768 qualifying histories, exact marked-time identity PASS. Modular exact rational-adjacency evaluation matrices have full column ranks 15/15, 45/45, 120/120, 45/45 for profile sets of sizes 6,10,16,10 respectively, including every singleton/midpoint dependency of the tested m=2 layers and disjoint mixed m=2,3 layers (prime 1000003). These finite checks are not used in the proof.

Primary source: Lin arXiv:2612.02091v1, Conj. 4.4, Prop. 4.3–4.5, Cor. 4.6; see [previous manuscript](caterpillar-peeling-agent15.md). Lin's special-core results include spiders, equidistant branching cores, two-hub cores and asymmetric caterpillar multiplicities. The present theorem covers arbitrary non-equidistant branching skeletons given distinct *group* profiles, with repeated terminal counts and arbitrary zero skeleton marks. This is different from repository Agent7's distinct terminal-twig signature theorem: all individual terminal twig signatures may repeat, e.g. every terminal count is 1, every skeleton count is 0, and distinct group multiplicities distinguish the groups. No claim that these subclasses are disjoint or no matching external theorem exists. Scoped comparison favorable; independent review and broader priority needed. General fixed-core reconstruction, particularly repeated group profiles on branching skeletons and groups with one or zero terminals, remains open.
