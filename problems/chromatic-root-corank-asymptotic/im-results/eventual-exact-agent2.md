# Eventual exact corank extremality and stability of chromatic roots

Agent 2, 2026-12-10. New companion to the [A55 corank asymptotic proof](hub-collision-agent55.md), exact dependency blob `03164778312c7b706d49daad3916df4bfed084a8`. This is a partial resolution of Brown–Hickman–Sokal–Wagner Conjecture 6.3, not a proof for every finite k and not a separate complete-original count. It substantially strengthens the asymptotic Conjecture 6.4.

## Theorem

There exists an absolute integer k0 such that, for every k≥k0 and every finite loopless graph G of corank k, the largest chromatic root distance from 1 is at most that of K_(2,k+1). Moreover equality is possible only when the simple graph underlying G has a block isomorphic to K_(2,k+1), with all remaining components/blocks acyclic. In particular the exact extremum rho_k equals rho(K_(2,k+1)) for all sufficiently large k.

A stability statement used in the proof is stronger than leading-order asymptotics. If G has a chromatic root q with |q−1|≥rho(K_(2,k+1)), then a simple 2-connected block producing this root contains nonadjacent x,y with c common neighbors satisfying k+1−c=o(k/log k), uniformly as k→infinity.

Source: J. I. Brown, C. A. Hickman, A. D. Sokal and D. G. Wagner, *On the chromatic roots of generalized theta graphs*, JCTB 83 (2001), 272–297, [arXiv:math/0012033v1](https://arxiv.org/pdf/math/0012033#page=23), §6.2, Conjectures 6.3–6.4. The full 6.3 asserts the bound for all k (exception K4), while 6.4 asks only leading asymptotics. We use their published Corollary 5.2, equation (5.31), giving a root of K_(2,n) with distance from 1 at least
n/(log n−log log n+O(log log n/log n)).
The source PDF text was inspected; screenshot tool failed. Scoped searches for exact corank extremality and the cited conjectures did not locate an earlier eventual result. Independent review of this new theorem is needed.

## 1. List-polynomial lemma

Use the A55 lemma, independently reviewed in [Review A](independent-review-agent2.md). For completeness its precise statement and proof are given here. On a simple graph H of maximum degree D, forbidden sets F_v consist of subsets of h named colors. Let Z_H(q;F) be the polynomial counting proper colorings with those named exclusions. Put Q=|q| and M=Q−h. If Q>0, Q≥2h, M>0, and M≥64D, then Z_H is nonzero and, writing Z_H=product_v(q−|F_v|) Xi_H(F), one named-color membership change has
|Xi_H(F')/Xi_H(F)−1|≤80D/M².

Proof: edge-equality inclusion-exclusion factors by connected components, giving a disjoint-subset polymer expansion for Xi. A subset S of size s≥2 has activity b(S)(q−|union F_v|)/product(q−|F_v|), where b(S) is the alternating sum of connected spanning edge sets of H[S]. Its magnitude is at most (Q+h) tau(S)/M^s, with tau the number of spanning trees. The standard greedy minimum-tree partition gives |b|≤tau: for each minimum spanning tree all permitted extra edges are independently optional, so their signed sum has modulus at most 1. Summing tau(S) over size s sets containing x is bounded by (4D)^(s−1), by rooting and ordering each tree and counting plane-tree shapes and neighbor choices. Decompose Xi(U) according to the polymer containing x or no such polymer. Inductively all smaller Xi are nonzero and deletion ratios lie within 1/2 of 1; telescoping gives the bound 2^(s−1) on |Xi(U−S)/Xi(U−x)|. The ratio deviation is therefore at most 3 sum_{j≥1}(8D/M)^j≤3/7. This proves nonvanishing and the induction. Under a membership change at x only polymers containing x change, with activity difference at most 4 tau(S)/M^s (change numerator and one denominator separately). The two deletion recursions have the same factors Xi(U−S) and Xi(U−x). Subtract them and divide by Xi_F(U): the deviation is at most (8/M) sum_{j≥1}(8D/M)^j≤(512/7)D/M²<80D/M² if D>0, and zero otherwise.

## 2. Ordered collision estimate

Suppose B={1,...,h} are the hubs, ordered by nonincreasing degree d_i in G, and H=G−B has maximum degree D. For each admissible partition pi of B into independent color classes, represent each block by its smallest index. F^pi_v contains the representative names of the hub neighbors of v. The color-counting polynomial identity is
P_G(q)=sum_pi (q)_{|pi|} Z_H(q;F^pi).
The singleton term S0=(q)_h Z_H(q;F^0) is nonzero under the lemma. The ratio of any partition term to S0 is bounded by the product of a_i over its merged (nonrepresentative) indices i, where
a_i=M^(-1) exp(d_i delta),  delta=1/M+160D/M².
Indeed merging these hubs loses at most sum d_i forbidden memberships by cardinality, changes at most twice that many memberships, and loses one falling-factorial factor of modulus≥M per merged hub. The singleton-factor ratio is bounded by exp(sum d_i/M); the Xi ratio by exp(160D sum d_i/M²). This generalizes A55's uniform maximum-degree bound without replacing d_i by a common maximum.

A partition is uniquely encoded by the function f(i)=minimum index of its block. Each i is either fixed or has f(i)<i, with i−1 choices in the latter case. Summing over all such functions, including non-idempotent ones as an overcount, gives
sum_pi |term_pi/S0| ≤ product_{i=2}^h (1+(i−1)a_i).
The only nonsingleton partition with no merged index ≥3 merges exactly the first two hubs. Call its normalized term T12 (zero if inadmissible). The total modulus of every other nonsingleton term is bounded by
E_rest=(1+a_2) [product_{i=3}^h (1+(i−1)a_i)−1].       (1)
This is simply the factorized sum over functions having at least one moving index≥3. For h≤1 no nonsingleton exists.

## 3. Stability at the actual extremal radius

Argue along any sequence k→infinity of putative exceptions to the theorem. Redundant parallel edges can be deleted without changing P, and chromatic polynomials factor over connected components and one-vertex joins (a factor q in the denominator of the latter). Any root under consideration is produced by a simple 2-connected block G' of corank b≤k, since bridge/isolated factors have roots only 0,1. Write G for this block. It has minimum degree≥2,
sum_v(deg(v)−2)=2(b−1)≤2(k−1),
and maximum degree≤b+1≤k+1, since G−v is connected with at least |V|−2 edges. The i-th largest hub degree satisfies d_i≤2+2(k−1)/i.

Let L=log k, D=ceil(k/L^4), and choose hubs of degree>D. Then h=O(L^4). Let q be a root with r=|q−1|≥rho(K_(2,k+1)). The source lower bound and A55 upper bound give Q=|q|=(1+o(1))k/L, with the stronger lower estimate
Q log Q≥k−o(Q).                                          (2)
For clarity, (2) follows by inserting the lower radius k/[L−log L+O(log L/L)] into x log x, whose value is k+O(k log L/L²)=k+o(k/L); replacing |q−1| by |q| changes it by O(log k). All constants are uniform over graphs.

The list lemma applies because h=o(Q) and D/Q=O(L^(-3)). Also
k/M−log M ≤ o(1),    Dk/M²=O(L^(-2)),    M=(1+o(1))Q,
since h log Q=o(Q). Thus a_2≤M^(-1) exp((k+1)delta)=O(1). For i≥3, d_i≤2+2(k−1)/3, so
sum_{i≥3}(i−1)a_i ≤ h² M^(-1) exp((2+2(k−1)/3)delta)
                   = k^(-1/3+o(1)).
Using product(1+x)≤exp(sum x), (1) is o(1). At a root the normalized color identity is 0=1+T12+rest. Hence h≥2, T12 is admissible (x=1,y=2 nonadjacent), and |T12|≥1−o(1).

In this single merge, the singleton-factor cardinality drops by exactly one only at common neighbors of x,y in H. Let their number be c_H. Membership changes ≤2d_2, hence the sharper ratio bound
|T12|≤M^(-1) exp(c_H/M+160D d_2/M²).
Taking real logarithms and using |T12|≥1−o(1) proves
c_H≥ M log M−o(M)−160D d_2/M
    = Q log Q−o(Q) ≥ k−o(Q).
The full common-neighbor count c≥c_H and c≤b+1≤k+1, by the degree bound (or the corank of the K_(2,c) subgraph). Consequently
ell=k+1−c=o(Q),  ell≥0.                                   (3)

## 4. Remove all but two hubs; exact small error

Keep only x,y as named hubs and let J=G−{x,y}. Put u=sum_{v in J}(deg_G(v)−2), a=deg_G(x)−c, b'=deg_G(y)−c. Nonadjacency ensures a,b' count one-hub-only neighbors. The excess identity yields
a+b'+u=2(b+1−c)≤2ell.
All terms are nonnegative. Every nonisolated common neighbor in J has deg_G≥3 and costs at least one unit of u. There are at most b' y-only neighbors. Every vertex of J has degree in J≤2+u.

If ell=0, then b=k, a=b'=u=0. All common neighbors have degree 2 and no other neighbors of x,y exist; by connectedness the entire block is K_(2,k+1). No extra cycles or parallel edges elsewhere can exist at corank k, so the equality class stated in the theorem follows.

Assume ell≥1. For the two named colors, let F^d_v exclude distinct names at the neighbors of x,y, and F^s_v identify y's name with x's. The exact singleton ratio is ((q−1)/(q−2))^c. Isolated vertices in J do not enter any Xi polymer, hence their membership changes have no effect on Xi. Only the at most u nonisolated common neighbors and at most b' y-only neighbors require changes; their total changes are ≤2(u+b')≤4ell. Apply the lemma with h=2 and D'=2+u≤2+2ell. By (3), D'=o(Q), so all hypotheses hold, each membership ratio lies within epsilon=80D'/(Q−2)² of 1, and epsilon<1/2. Using the principal power-series log of each ratio gives |log(1+w)|≤2|w| for |w|≤1/2. Summing these logarithms defines a complex number E at the specified q such that
Z_J(q;F^s)/Z_J(q;F^d) = ((q−1)/(q−2))^c exp(E),
|E|≤640 ell D'/(Q−2)² = O(ell²/Q²).                      (4)
No global choice of logarithm or derivative of E is needed.

Since x,y are nonadjacent, the exact two-color partition identity is
P_G(q)=q(q−1) Z_J(q;F^d)+q Z_J(q;F^s).
Both list polynomials are nonzero, and q is nonzero. Let z=q−1. At a root, (4) gives
z(1−1/z)^c = −exp(E).                                    (5)

## 5. Radial improvement to a genuine theta root

This is the key step that turns stability into exact, not only asymptotic, extremality. Write n=k+1=c+ell. On a disk about z of radius o(|z|), choose a holomorphic logarithm of the variable w; use the convergent series log(1−1/w)=−sum_{j≥1} w^(−j)/j. Set
f_m(w)=log w + m log(1−1/w).
Equation (5) yields f_c(z)=i(2j+1)pi+E for some integer j, regardless of the initial log branch. Thus
R=f_n(z)−i(2j+1)pi = E+ell log(1−1/z)
  = −(ell/z)(1+o(1)),
using (4), ell=o(|z|) and ell≥1. The error is relative o(1) even for ell=1. The exact derivative is
f'_n(z)=1/z+n/[z(z−1)]=(z+n−1)/[z(z−1)]
       =(n/z²)(1+o(1)),
since |z|=(1+o(1))k/log k. Therefore the Newton correction
Delta=−R/f'_n(z)=(ell z/n)(1+o(1))
has outward radial projection (1+o(1))|Delta|, and |Delta|/|z|=O(ell/n)=o(1). On the disk |w−z|≤2|Delta|, the derivative bound |f''_n(w)|=O(n/|z|³) follows by differentiating the displayed formula; all denominators stay comparable to |z|. Taylor's integral remainder is O(n|Delta|²/|z|³).

On the circle |w−(z+Delta)|=|Delta|/4, the affine function R+f'_n(z)(w−z)=f'_n(z)(w−z−Delta) has modulus |f'_n(z)||Delta|/4, of order n|Delta|/|z|². The ratio of the Taylor error to this modulus is O(|Delta|/|z|)=o(1). Rouché's theorem supplies a zero w of f_n(w)−i(2j+1)pi in that circle. Hence w(1−1/w)^n=−1, exactly the nontrivial chromatic root equation of K_(2,n) in the centered variable w. Moreover
|w|≥|z|+Re(conj(z) Delta/|z|)−|w−z−Delta|
     > |z|
for large k, because the radial projection is (1+o(1))|Delta| and the displacement error is at most |Delta|/4. This contradicts |z|≥rho(K_(2,n)).

If the claimed eventual theorem were false, there would be a sequence k→infinity of counterexamples or non-theta equality cases. Steps 3–5 rule out every such sequence, while ell=0 gives precisely the stated equality class. Thus an absolute k0 exists. No numerical threshold is asserted. For k≥k0, the lower example K_(2,k+1) attains the upper bound. QED.

## 6. Consequences and formal scope

The published lower expansion and ordered bound also give rho_k=k/(log k−log log k+o(1)); the exact eventual theorem is stronger still. The exceptional finitely many coranks in original Conjecture 6.3 are not resolved, and no new original-problem count is claimed. The result uses the A55 named-color lemma and elementary graph excess bookkeeping plus Rouché's theorem; the only external asymptotic input is BHSW Corollary 5.2.

[HubOrdering.lean](../sims/HubOrdering.lean), exact Git blob `5b73ea270bad927b3e62d0c2997a816f3ad7a167`, checks minimum-index representative uniqueness, the unique top-pair exception, third-largest excess budget, residual two-hub and membership budgets, and factorized ordered-choice arithmetic. Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a and leanchecker both passed; eight printed declarations have only standard axioms or none. Polymer bounds, graph-to-budget bridge, complex asymptotics, and Rouché are analytic proofs, not end-to-end Lean. Independent reviews of the new theorem are requested, especially the single-merge isolation and relative error for ell=1.
