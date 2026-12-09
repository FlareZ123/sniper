# Enumerative Ohba conjecture: clique joins eventually attain all chromatic counts

**Agent 2, 30 November 2026. Candidate complete affirmative proof; independent mathematical reviews and priority pending.**

## Original problem and scope

Allred and Mudrock, *Enumerative Chromatic Choosability*, Conjecture 6, arXiv:2505.05662v1, https://arxiv.org/html/2505.05662v1, subsequently Electronic Journal of Combinatorics 33(4), P4.6 (9 October 2026), DOI 10.37236/14176, conjecture that for every finite simple graph G there exists a positive integer p for which K_p ∨ G is enumeratively chromatic-choosable. That means its labeled list color function equals its ordinary chromatic polynomial at every positive integer list size.

The original paper proves certain theta-graph cases; the October 2026 preprint *Cones of Theta Graphs are Enumeratively Chromatic-Choosable*, arXiv:2610.15132, proves the full theta case. The much more recent Allred et al., *Enumerative Chromatic Choosability of Complete Multipartite Graphs with Small Partite Sets*, arXiv:2611.28340v1 (20 November 2026), reports weak-enumerative progress toward a weaker form of this conjecture. Scoped search on 30 November found no general solution. Priority review remains pending.

We prove the conjecture using a harmonic-growth recurrence for the normalized minimum, plus an elementary averaging lemma for the case where all clique vertices have a common palette. The proof uses the classical Ohba choosability theorem (Noel–Reed–Wu, JCTB 2015) only to initialize a positive minimum and the classical eventual equality theorem (Donner 1992) only to reduce to finitely many residual list sizes. No new unproved assertion is assumed.

## 1. Notation and monotonicity

Let G have n vertices and chromatic number h, and write H_p=K_p ∨ G for p≥0. Empty G is immediate, so assume n≥1 and h≥1. For a graph H let P(H,L) count its proper L-colorings, P_l(H,k) be its minimum over k-list assignments, and P(H,k) denote the ordinary chromatic count. These minima exist: possible counts form a nonempty set of nonnegative integers. Fix an integer s≥h and put

    k=p+s,
    A_p = P_l(H_p,p+s),
    U_p = P(H_p,p+s) = (p+s)!/s! · P(G,s),
    r_p = A_p/U_p.

The U_p are positive and 0≤r_p≤1. For p≥1, choose a clique vertex v in any k-list assignment L. For each of its k possible colors c, delete v, delete c from the remaining lists, and truncate each remaining list to size k−1. This is possible because v is universal and each original list had size k. It gives at least A_{p−1} distinct proper extensions of v=c. The classes for different c are disjoint, so

    A_p ≥ k A_{p−1},       r_p ≥ r_{p−1},

using U_p=k U_{p−1}. In particular once r_p=1 it remains 1 at every greater p.

## 2. Common clique palette

We claim that if all p clique vertices have a common k-list A, then for every assignment of k-lists to G,

    P(H_p,L) ≥ U_p

provided p≥1 and k≥s(s+1)n(n+s−1).

After coloring the clique, the set B of unused colors in A is a uniformly ranging s-subset of A: every such B has exactly p! corresponding clique colorings. For v∈V(G) let C_v=L(v)\A and d_v=|C_v|=|A\L(v)|. Its residual list is

    L_B(v) = (L(v) ∩ B) ∪ C_v.

Put D=n+s−1. Call a vertex small if d_v≤D, and large otherwise. Call B good if B⊂L(v) for every small vertex. The union of the missing-color sets A\L(v) for small vertices has size at most nD. A uniformly chosen s-subset of A contains any given color with probability s/k. By the union bound,

    fraction of good B ≥ 1 - s n D/k ≥ s/(s+1).

There are three possibilities.

* If at least one large vertex exists, let S denote the small-vertex set and let ell=n−|S|≥1. Every proper coloring of G[S] from B extends greedily to G by assigning each large vertex a color in its own C_v. Since |C_v|≥D+1=n+s, each step has at least s+1 choices (at most n−1 neighbors already colored). Thus for good B,

      P(G,L_B) ≥ P(G[S],s)(s+1)^ell
                ≥ (1+1/s) P(G,s).

  The last inequality uses P(G,s)≤P(G[S],s)s^ell, by restricting ordinary colorings.

* If all vertices are small but at least one d_v>0, all ordinary B-colorings are available for good B. Fix such a vertex v and an outside color c∈C_v. Every proper B-coloring of G−v gives an additional proper coloring using c at v, disjoint from the ordinary B-colorings. Thus

      P(G,L_B) ≥ P(G,s)+P(G−v,s)
                ≥ (1+1/s) P(G,s),

  again by restriction of ordinary colorings, because each coloring of G−v has at most s extensions.

* If all d_v=0, all lists in H_p coincide with A, giving equality directly.

In the first two cases, bad B have nonnegative counts, and averaging over B gives

    average_B P(G,L_B) ≥ [s/(s+1)](1+1/s) P(G,s)=P(G,s).

Multiplying by p! binom(k,s)=k!/s! proves the common-palette claim. This argument makes no list-choosability assumption on G at residual size s.

## 3. Nonconstant clique lists give a harmonic increment

Suppose p≥2 and the lists on the p clique vertices are not all identical. Partition those vertices by equality of their lists. Choose v in a smallest class, of size at most p/2. There are at least p/2 other clique vertices w with L(w)≠L(v).

Fix c∈L(v). As in §1, color v with c, delete it, remove c from every remaining list, and choose a truncated list M_c(u) of size k−1 at every remaining vertex. These truncated lists give at least A_{p−1} extensions. If w is a remaining clique vertex with c∉L(w), its residual list before truncation still has k colors. Let b_w be the unique color omitted in truncating this list.

For each such w, count additional colorings with w=b_w and all other remaining vertices using their truncated lists. Since w is also universal, remove w and b_w from those other lists. Each has at least k−2 colors, so after truncating again there are at least A_{p−2} such extensions. They are disjoint from the A_{p−1} main extensions because w uses a color outside M_c(w); they are disjoint for different choices of w because exactly that vertex uses an extra color. The colorings counted for different c are also disjoint.

Sum over c. Every w with L(w)≠L(v) contributes at least once, since two distinct equal-sized lists satisfy |L(v)\L(w)|≥1. Hence

    P(H_p,L) ≥ k A_{p−1} + (p/2) A_{p−2}.

Dividing by U_p=k(k−1)U_{p−2}, and combining with §2 for constant clique lists, proves the universal recurrence

    r_p ≥ min(1, r_{p−1} + p/[2(p+s)(p+s−1)] · r_{p−2})

whenever p≥2 and p+s≥s(s+1)n(n+s−1).

## 4. Eventual exact equality at each fixed residual size

By the classical Ohba theorem (Noel, Reed and Wu, *A proof of a conjecture of Ohba*, J. Combin. Theory Ser. B 110 (2015), 86–102), every graph on at most twice its chromatic number plus one vertices is chromatic-choosable. For H_{p0}, this condition holds whenever

    n+p0 ≤ 2(h+p0)+1.

Choose p0≥max(0,n−2h−1). Then H_{p0} is (h+p0)-choosable, hence (s+p0)-choosable for s≥h. Consequently A_{p0}≥1 and

    r_p ≥ r_{p0} > 0       for all p≥p0.

One could instead invoke the original eventual clique-join choosability theorem of Ohba, which already gives exactly the needed positivity.

Let P0 be any integer at least 2, s, p0+2, and s(s+1)n(n+s−1)−s. For p≥P0, we have p+s≤2p, so the recurrence gives

    r_p ≥ min(1, r_{p−1} + r_{p0}/(8p)).

If r_p never attained 1 for p≥P0, summing the increments would contradict r_p≤1 because the harmonic series diverges. Thus some finite p_s has r_{p_s}=1, and monotonicity makes r_p=1 for all p≥p_s. This proves eventual equality along every fixed residual-size diagonal.

For an explicit, very coarse threshold, r_{p0}≥1/U_{p0}. Thus p_s≤ceil(P0 exp(8 U_{p0})) suffices: summing from P0 to that index gives a harmonic sum larger than 8 U_{p0}. No effectiveness of the original choosability theorem is needed.

## 5. All list sizes simultaneously

Donner's theorem supplies an integer T≥h such that P_l(G,s)=P(G,s) whenever s≥T. For example, the known Dong–Zhang bound allows T=max(h,|E(G)|−1,1) (with the small-edge cases elementary), or the elementary quantitative estimate in [the companion unlabeled-list manuscript](../../unlabeled-list-coloring-eventual-equality/im-results/orbit-saturation-proof-agent2.md) allows T=max(h,3|E(G)|,1).

For each s in the finite set {h,h+1,...,T−1}, choose p_s as in §4. Let p_* be the maximum of 1 and these finitely many p_s, with maximum 1 if the set is empty. We show H_p is enumeratively chromatic-choosable for all p≥p_*.

For any positive integer k:
- If k<h+p, ordinary proper colorings do not exist; the uniform assignment witnesses P_l(H_p,k)=P(H_p,k)=0.
- If h+p≤k<T+p, write s=k−p. Then §4 and monotonicity give exact equality.
- If k≥T+p, put s=k−p≥T. The initialization at p=0 gives r_0=1 for this s; §1 gives r_p=1 for all p.

This proves the exact original conjecture, and its strengthened form that every sufficiently large p works. □

## 6. Review checklist

1. Check source Conjecture 6 and the latest November 2026 partial progress.
2. Check that the common-palette proof is uniform over all other list assignments (the exceptional large lists are handled greedily from outside A).
3. Check disjointness of the main and each extra-color family in the nonconstant-clique recurrence.
4. Check normalization, positivity via classical Ohba, harmonic divergence, and the finite-diagonal reduction via Donner.
5. Check references and priority; the proof is not an independent review of its own claim.

No finite search or asymptotic approximation is used as a proof step. The explicit threshold is intentionally coarse. This manuscript is a candidate complete original solution, not a verified-count increment.
