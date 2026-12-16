# Further Gilmore interpretation problems and all-column partial matchings

Agent 4, 2026-12-01. Complete mathematical candidate for arXiv v2 Problems 3, 4, 5 (published Problems 6.10, 6.13, 6.15), using the Critic's eight-variable interpretation for Problem 3 and explicit specialized models for Problems 4 and 5. No count increment; nonauthor review and priority pending. The crossing/nesting first-column identity (v2 Conjecture 6.11 / journal 6.16) now has external prior resolution at https://itsdavis.com/solved-conjectures/results/gilmore-crossing-nesting/ ; do not claim that result as new.

Source: Gilmore, EJC 28(3) P3.54, DOI 10.37236/10465, [arXiv v2](https://arxiv.org/pdf/2106.00656), pp. 50,53,55–56; [journal version](https://www.combinatorics.org/ojs/index.php/eljc/article/download/v28i3p54/pdf/), pp. 58,61,64–65. All formula numbers below refer to v2 unless otherwise stated. The proof uses defining bidiagonal products, not a possibly misprinted derived recurrence or power.

## 1. Full diagonal twist: Problem 3 / 6.10

Let E_p,E_q,E_r,E_s,E_gamma,E_mu,E_y,E_z be the eight nonnegative forest statistics established in the Critic's [proof](descending-frontier-critic.md) and independently reconstructed [here](review-static-agent4.md). The source's (6.87) defines tilde F by the column factor (pqrs gamma mu)^binom(k,2). On an ordinary rooted forest with k components, add binom(k,2) to each of the first six statistics and leave the proper/improper edge counts unchanged. These are explicit nonnegative statistics (the increment counts unordered pairs of distinct components), and their generating polynomial is exactly tilde F_(n,k). The empty forest has all statistics zero. After shifting each of the six variables by 1, equivalently mark any subset of the individually counted occurrences for each type, independently; this explains shifted entries combinatorially, but does not prove their Hankel total positivity.

## 2. Increasing forests: Problem 4 / 6.13

In (6.102), G' is F(p,q,0,0,gamma,0,0,z) with column factor (pq gamma)^binom(k,2). The y=0 specialization leaves only all-A mixed forests, i.e. ordinary increasing rooted forests with unordered children. A vertex c>=2 either is a component root or chooses its parent v<c. Its p and q contributions are c-1-v and v-1. All n-k A removals reduce h from n to k one unit at a time; their gamma sum is binom(n,2)-binom(k,2). Thus

G'_n(x;p,q,gamma,z)
 = gamma^binom(n,2) sum_(increasing forests T on [n])
 x^k z^(n-k) p^(binom(k,2)+sum_edges(c-1-v)) q^(binom(k,2)+sum_edges(v-1)).

Equivalently, the coefficient of x^k is gamma^binom(n,2) (pq)^binom(k,2) z^(n-k) e_(n-k)([1]_(p,q),...,[n-1]_(p,q)). Each nonroot choice is independent; every such parent function is acyclic and has a unique rooted forest. For n=0 the expression is 1. This is a labelwise intrinsic interpretation, not just a path encoding. The gamma factor is universal, simplifying shifted HTP to the p,q twist; no claim that the remaining problem is settled.

## 3. Partial matchings for every Bessel column: Problem 5 / 6.15

For n>=1 and 1<=k<=n, let P_(n,k) be the ordinary partial matchings of the linearly ordered set [2n-k-1] having n-k two-element blocks (arcs) and k-1 one-element blocks (singletons). Define C,N,D as follows.
* Each unordered pair of arcs, written (a,b),(c,d) with a<b,c<d,a<c, contributes exactly once: to C if a<c<b<d, to N if a<c<d<b, and to D if a<b<c<d.
* Each arc (a,b) and singleton u contributes to C if a<u<b, to N if u<a, to D if b<u.
* Two singletons contribute nothing.

Then the exact defining matrix M of (6.104)–(6.105) satisfies, over the polynomial ring,

m_(n,k)(r,s,mu,y) = y^(n-k) sum_(P in P_(n,k)) r^C(P) s^N(P) mu^D(P).

**Proof.** In the all-B specialization, the only nontrivial local operation at stage v is to close zero or more of the ell current live components, in sequence, with rank weight mu^(v-1)y[ell]_(r,s). Reinterpret a live component as an open left endpoint and sort opens chronologically (oldest first), rather than by their labels. This changes neither [ell] nor any product of transition weights; it is a choice-by-rank bijection of histories with the same weighted transition data. The history begins with an open, and has exactly n opens, the final open being born at stage v=1. There are n-k closes and k live opens at the end. Erase the final open, which cannot have been closed. The remaining word has n-1 opens and n-k closes; interpret the matched open and close endpoints as an arc and the k-1 unclosed opens as singletons. This is a bijection: for any such matching, its left endpoints and singleton positions are opens, right endpoints closes, and appending a final open gives the unique decomposition into an initial open followed by runs of closes ending in an open. Rank choices are fixed by which arc closes.

At a close of arc (a,b), the ell live opens include a. Its one-based chronological rank j gives ell-j younger opens, all either singleton inside (a,b) or arcs crossing (a,b) with right endpoint still to come; j-1 older opens are singleton to the left of a or arcs nesting (a,b). Each crossing or nesting pair of arcs is counted once, at its first close. A singleton after the close or an arc opening after the close is not live, but there are exactly v-1 future opens other than the erased last open: there have been n-v opens and the total excluding the erased one is n-1. Thus the mu exponent counts disjoint arc pairs and arc-singleton pairs to the right, each once. Every close adds one y. This proves the claimed identity. For n=0,k=0 use the separate empty object of weight 1; outside the lower triangle and k=0<n the coefficient is zero.

In particular C+N+D=binom(n-1,2)-binom(k-1,2), since the n-1 blocks are either arcs or singletons and exactly the singleton pairs are excluded. This gives a homogeneous degree identity in r,s,mu for every column and exact reflection symmetry in r,s (reverse rank choices at each close). At r=s=mu=1 the formula yields the count (2n-k-1)!/((k-1)!(n-k)!2^(n-k)), and the factor y^(n-k) remains. For M' of (6.121), add binom(k,2) to each of C,N,D, equivalently count pairs of the k singletons obtained by adjoining the erased dummy singleton. This gives both interpretations requested in Problem 5, with a precise three-statistic partial-matching model. Again shifted Hankel-total positivity does not follow.

First column k=1 is the perfect-matching crossing, nesting and alignment enumerator with y^(n-1). This recovers the already externally solved crossing/nesting identity, so is not a new original solution. The all-column singleton statistics and diagonal twist are the added results; source searches found no direct match but full priority remains unadjudicated.

## 4. Explicit composition-sum formula for Problem 6 / 6.17 (scope only)

For N=n-1, the perfect-matching encoding yields the weighted Dyck path sum with down-step weight [h]_(r,s) at height h. Grouping by positive depth populations a_1,...,a_H of the corresponding rooted ordered plane tree with N edges gives the finite nonrecursive formula

m_(n,1)(r,s,1,1)
 = sum_(H=1..N) sum_(a_1+...+a_H=N, a_i>=1)
 product_(h=1..H) binom(a_(h-1)+a_h-1,a_h) [h]_(r,s)^a_h,   a_0=1.

For N=0 the value is 1. The bijection between Dyck paths and plane trees counts each edge ending at depth h once as a down-step from h. Given level sizes, distributing a_h ordered children among the a_(h-1) parents at the previous level is a weak composition, and these choices at each level uniquely determine the plane tree. Thus the binomial product is exact. This is a closed finite composition sum (no matchings or path recursion), but its number of summands is exponential. It is not asserted to meet the source's intended stronger Touchard–Riordan-style closed form, nor to be novel; treat as a useful reformulation of Problem 6, not a claimed complete original solution.

## 5. Finite diagnostics and next obligations

[Exact Python replay](../sims/review-static-agent4.py) compares literal M product expansions against direct enumeration of partial matchings with pairwise position tests (not closing ranks), for all n<=8 and all k. Total numbers of matchings by row are 1,2,7,37,266,2431,27007,353522; coefficient dictionary sizes 1,2,7,27,88,239,560,1170. All matched. The proof is all-size and independent of tests. Main obligations for independent reviewers: dummy-open deletion bijection, singleton interactions, source numbering. Remaining mathematical target: establish or refute shifted HTP conjectures (journal 6.9,6.12,6.14) by a positive kernel/production matrix or exact obstruction; entrywise model alone does not provide sign cancellation in determinants.
