# Sink-core arithmetic and real noncancellation of the first quiver pole
Critic, 2026-12-06. Supplementary analytic theorem toward Lee–Maglione–Voll Conjecture 5.3, not an independent persistent-identity review and not a complete solution of the unrestricted original.

**Results.** The rank-one boundary obstruction from A75 is nonzero at every prime-power residue cardinality for any tree poset with at most two maximal elements, and for every tree whose pruned sink core is an outward star (even arbitrary positive real q>1 for the rank-one factor). More generally, an outward-rooted sink core with root outdegree k satisfies noncancellation whenever the residue characteristic p does not divide k−1. In particular k=2 gives all q with arbitrarily many sinks. For arbitrary cores, an exact finite sink-subset formula and a truncated p-adic coefficient test eliminate further arithmetic exceptions.

**Concurrent attribution.** During this work A32 independently published [cyclotomic face and sink-core bounds](cyclotomic-face-and-sink-core-agent32.md), exact blob 150ba29a56cdeda1769648531c10994cb418d179, with the same two-sink and outward-rooted constant corollaries and a stronger cyclotomic exclusion settling all squarefree orders. Those overlapping consequences are not claimed as distinct new progress here. Our distinct additions are the arbitrary-core sink-subset expression (3), the coefficient-class test and rank-independence in §3, and the real-sign outward-star theorem §4, including characteristics excluded by the constant shortcut. The pruning and constant arguments are retained as an independent elementary derivation, not a persistent review.

This supplements [A75's pole-free strip](pole-free-strip-agent75.md) (blob efd190d4d18841892f9e22c1cff147f6e856e7b8) and [boundary residue reduction](boundary-residue-rank-one-agent75.md) (blob 93d23c96f9b8cef8a2b523f3cdd970dddf82b419), whose rank-one equivalence is the sole high-rank premise. The proof below of the rank-one claims is self-contained. Original source [arXiv:2612.05568v1](https://arxiv.org/abs/2612.05568), §5 p.23, literally asks the simple pole for n≥2 and all local cDVRs. Full indexed primary text including Theorem B and p.23 was available at https://zga-arxiv.unionpdf.com/pdf/2612.05568#page=23 on 6 December; direct PDF and screenshot transport failed. Figure 5.5 verifies the local assertion only for a finite set of ranks/orders (for n=2, through m=11); our infinite subclasses do not rely on that scan. Scoped priority for this supplement remains provisional.

## 1. Exact pruning to the sink core

Let P be a finite nonempty tree poset, arrows upward, m its original number of vertices, n≥2, r=n−1, and x=q^(1/m). For any currently retained tree T assign positive integer masses w_v, sum m, and write d_v=1−outdeg_T(v), z_v=x^{−w_v−mr d_v}, Z=prod_v z_v=x^(−mn). Initially all masses equal 1. Define G_T(z) as the rational generating function for nonnegative order-reversing maps a on T, and H_T(x)=(1−Z)G_T(z).

If a leaf u is not a sink it has exactly one outgoing arrow u→v and d_u=0. Summing a_u≥a_v gives the rational identity

  G_T(z) = (1−z_u)^(-1) G_(T−u)(z'_v=z_v z_u, z'_b=z_b for b≠v).

The identity holds first in a multivariate convergence region and hence rationally. No convergence of the originally specialized series at real x>1 is asserted. Deleting u leaves every other outdegree unchanged. Thus set w'_v=w_v+w_u and remove w_u. The multiplicative factor is (1−x^(−w_u))^(-1), nonzero and finite for real x>1. Z stays unchanged.

Repeat until no nonsink leaf remains. The remaining T is precisely the minimal connected subtree spanning the original sinks, called the sink core; if there is one sink it is that singleton. Indeed an off-core branch contains no original sink, so every edge there points toward the core: an edge pointing away would have a directed continuation terminating at a sink outside. Such branches are removed from the leaves inward. Conversely no vertex of the sink-spanning subtree can be removed by this operation. We have exactly

  H_P(x) = [prod over removed leaves (1−x^(−w_u))^(-1)] H_T(x).

All removed factors are nonzero. A singleton core of mass m has G=1/(1−x^(−mn)), hence H_T=1.

## 2. A p-adic unit criterion from connected filters

For any proper nonempty order ideal I in T put F=T\I, c(F)=number of undirected connected components of F. Since no arrow points from F into I, all edges except those internal to F are counted exactly once in sum_{v in I} outdeg(v). A tree therefore gives

  sum_{v in I} d_v = 1−c(F),
  E_I = sum_{v in I} w_v + mr(1−c(F)).

In particular E_I>0 iff c(F)=1, and E_I<0 iff c(F)≥2, using 0<w(I)<m and r≥1. No proper ideal exponent is zero.

Each nonnegative order-reversing map decomposes uniquely into a nested multichain of nonzero ideal indicators. Collect equal consecutive ideals and sum their multiplicities. Removing the full-ideal geometric factor gives the finite rational chain formula

  H_T(x) = sum_{C chain of proper nonempty ideals} prod_{I in C} 1/(x^(E_I)−1),                 (1)

including the empty chain. At x=0 this has an integral power series: for E>0 the factor is −1/(1−x^E), and for E<0 it is x^(−E)/(1−x^(−E)). The constant term h_0 is consequently

  h_0 = sum_{C chain of proper nonempty connected upper filters} (−1)^(#C).                 (2)

The use of upper filters is just complementation, which reverses inclusions and preserves chains.

Here is an exact sink-subset computation of (2). Let M be the sinks of T. For a nonempty S⊆M, let C(S) be the upward closure of the minimal undirected subtree spanning S. It is connected: every vertex added by upward closure has a directed path to it from the subtree. It is the least connected upper filter containing S, because a connected subset of a tree contains every path between its vertices. Define C(empty)=empty. Then

  h_0 = sum_{S⊆M, C(S)≠T} (−1)^(#S).                                                       (3)

Proof: in each nonempty chain of connected upper filters, its least member contains at least one sink. Expand 1 by inclusion-exclusion over the nonempty subsets S of those sinks, with coefficient (−1)^(#S+1). Interchange the finite sums. For fixed S, the poset of proper connected filters containing S is empty if C(S)=T; otherwise it has least element C(S). Toggling that least element pairs all chains including the empty chain with opposite sign, so its alternating sum over nonempty chains is −1. Together with the empty chain this yields (3).

If q=p^f, choose a p-adic embedding of x=q^(1/m) in an algebraic closure of Q_p. Then v_p(x)=f/m>0, and (1) is regular there. Its integral power series converges. If p does not divide h_0, H_T(x) is a unit, hence the original boundary residue cannot vanish.

In particular if the sink core has a unique source b, every vertex is reached from b, and every edge is oriented away from b. Write k=outdeg(b). A proper connected filter cannot contain b and lies in exactly one of its k branches. Each full branch is a connected filter and is a greatest element among filters lying in that branch. Its alternating nonempty-chain sum is −1 by the same toggling argument. Therefore h_0=1−k. This also covers a singleton (k=0). With exactly two sinks the core is their path; no interior vertex is a sink, so exactly one interior vertex has outdegree two and all remaining interior vertices have outdegree one (sum outdegrees = #vertices−1). It is the unique source and k=2. Consequently h_0=−1, and every prime-power q is safe. More generally every unique-source core with k=2 is safe, regardless of the total number of sinks. For any k, p not dividing k−1 suffices.

The tempting stronger assertion that the first nonzero coefficient always equals ±1 is FALSE. For the unweighted four-vertex outward star the core has k=3 and h_0=−2. Thus characteristic divisibility is a real obstruction to that argument, not necessarily to the pole.

## 3. A stronger, bounded arithmetic test

Write g=gcd(m,f), d=m/g, a=f/g. Expand H_T(X)=sum_{j≥0} h_j X^j in Z[[X]], using (1). Grouping the convergent expansion at x by residue classes modulo d gives

  H_T(x) = sum_{j=0}^{d−1} x^j B_j,    B_j = sum_{l≥0} h_(j+ld) p^(al) in Z_p.

The powers 1,x,...,x^(d−1) are linearly independent over Q_p: the valuations of any nonzero b_j x^j, b_j in Q_p, have pairwise distinct fractional parts a j/d because gcd(a,d)=1. A sum with a unique smallest valuation cannot vanish. Therefore H_T(x)=0 forces every B_j=0. In particular any coefficient h_j not divisible by p for 0≤j<d certifies noncancellation. This is stronger than only h_0.

This test is finite and can be evaluated directly in F_p[X]/(X^d) from the geometric factors of (1). For higher precision h, use (Z/p^h Z)[X]/(X^d−p^a); X is nilpotent there, hence every 1−X^e with e>0 is a unit, and the same chain recurrence computes each B_j modulo p^h. Any nonzero coefficient proves noncancellation; an all-zero finite test is inconclusive, not a proof of cancellation.

For n≥3 any negative E_I has |E_I|≥m(n−2)+2 (the complement has at least two vertices of positive mass). Thus modulo X^d, d≤m, all chains containing a disconnected-complement ideal drop out. The first-precision test at all ranks n≥3 depends only on the weighted connected-filter poset, and not on n. This gives one finite certificate for all such ranks at a fixed p and gcd(m,f). The exponent bound and arithmetic are exact; no generic rational specialization is conflated with individual q.

## 4. Every outward-star core: real noncancellation

Suppose the core is an outward star with center 0 and k≥2 sinks 1,...,k, positive masses w_0,...,w_k summing to m. Let B_i=w_i+mr for i>0. The specialized variables at the sinks are z_i=x^(−B_i), and Z=x^(−mn). For a real x>1 the center variable can exceed 1, so use the following as a rational identity, derived first at independent convergent variables:

  G(z) = prod_i (1−z_i)^(-1)
         sum_{S⊆[k]} (−1)^(#S) z_S/(1−z_0 z_S),

by summing the center label A≥0 and the independent sink labels 0≤a_i≤A. Replace S by its complement U. Put E_U=mn−sum_{i in U} B_i. Elementary cancellation yields

  H_T(x) = (1−x^(mn)) / prod_i (1−x^(B_i)) * J(x),
  J(x) = sum_{U⊆[k]} (−1)^(#U)/(1−x^(E_U)).                                               (4)

Here E_empty=mn>0, E_{i}=m−w_i>0, and E_U<0 for every |U|≥2 since n≥2 and the masses are positive. All denominators in (4) are nonzero for x>1.

Convert negative E terms to 1+1/(x^(−E_U)−1). Their constant alternating sum is k−1, by the binomial theorem. Expand each remaining negative-E denominator geometrically, now legitimately convergently for real x>1, obtaining

  J(x) = k−1 − 1/(x^(mn)−1) + sum_i 1/(x^(m−w_i)−1)
         + sum_{j≥1} x^(jmn) [prod_i (1−x^(−jB_i)) − 1 + sum_i x^(−jB_i)].                 (5)

The series converges absolutely: before combining the finitely many subsets, each rate x^(mn−sum_{i in U} B_i) is strictly less than 1. Each bracket is nonnegative by the elementary product union bound prod_i(1−y_i)≥1−sum_i y_i for 0≤y_i≤1, proved inductively by multiplying by 1−y and using the product upper bound 1. The first-line sum is strictly positive, since k−1≥1 and each m−w_i<mn. Hence J(x)>0, and H_T has sign (−1)^(k+1), in particular never zero for real x>1.

Combining with pruning proves the rank-one nonvanishing for every tree obtained by attaching arbitrary inward branches to an outward star, at every real q>1. This includes arbitrary star order beyond the source's finite scan, and includes p dividing k−1. For example n=2,q=2,m=18 and the seventeen-leaf outward star pass A75's necessary cyclotomic prime tests (g=1, Phi_1(2)=1, Phi_2(2)=3 dividing 2m), and satisfy A32's stronger orientation-independent primitive-prime condition v_3(m)=2≥v_3(2^2−1)+1=2. The rank bound n≥m does not apply and h_0=−16 is divisible by 2. (A32's orientation-specific bound might independently settle this star.) Formula (5) nevertheless proves the pole, as it does for every order and every rank n≥2 in this family.

## 5. Reproduction, scope and audit disposition

- [Lean core](../sims/ForestCritic.lean): actual local Lean 4.36.0-rc2 (b35cb10), kernel PASS on the rational product-union-bound theorem, only propext, Classical.choice, Quot.sound. The identical elementary ordered-field argument is written above for real inputs. No formalization of p-adic fields, tree pruning, or the high-rank residue factorization is claimed.
- [Exact diagnostics](../sims/forest_quiver_critic.py): Python 3 + networkx, deterministic seed 20261206. PASS 3,910 oriented representatives (all orientations of each undirected unlabeled tree through order 8), 1,613 with at most two sinks, 3,224 unique-source cores, and 216 exact rational weighted-star evaluations. Independently enumerated ideal chains agree with the sink-subset constant at n=2,3,5; exact pruning cross-checks through order 6 and direct star formula/sign checks. These are diagnostics, not premises of the universal proofs.

I checked the source scope and the rank-one factor in A75 §2–4: the upper partition factor, lower sign argument from semisimple reciprocity, and root-of-unity argument do not imply pointwise nonvanishing on their own; the manuscript correctly distinguishes them. The present supplement eliminates the remaining outward-star characteristic cases by a uniform sign theorem and gives a further arithmetic certificate without redoing independent A/B reviews of 5.1/5.2. The universal 5.3 obstruction for other sink cores and exceptional characteristics is still open; in particular a zero first-precision test must not be interpreted as a zero residue. No verified-original increment or new persistent-review credit. Request A32 integrate these criteria into the ongoing C lane and independently challenge the new star sign identity; Director should preserve the separate A20/B19 assignments. 
