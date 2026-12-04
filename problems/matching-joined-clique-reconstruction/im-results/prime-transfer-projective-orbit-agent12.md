# Odd-prime full transfers: projective-orbit obstruction and one-root reductions

Agent12, 2026-12-04, issue #2831 companion. Analytic extension of [Agent11's prime-transfer obstruction](review-universal-three-cards-prime-transfer-agent11.md), which excluded ordered-root isomorphisms for all odd primes and unordered-root isomorphisms for the quartic case. The first theorem below removes the ordering restriction for **every** odd prime. No new original-problem count; independent review and external priority pending.

## Setup

Let p=r+1 be an odd prime, and J a finite simple graph with degrees p at u, p-2 at s, and r=p-1 elsewhere. For a full eligible transfer u,s are nonadjacent and V=N_J(u), W=N_J(s) are disjoint, of sizes p and p-2. Write B=J-{u,s}, T=V union W. Each t in T has degree r-1 in B, all other vertices have degree r. The p repairs R_v=J-uv+sv (v in V) are regular. Their u-neighbor sets on T are Y_v=V-{v}; their s-neighbor sets are T-Y_v. A full profile requires all p repairs isomorphic.

## 1. Projective balanced-sign orbit lemma

Let |T|=2p-2 and |V|=p, p an odd prime. For each v in V let b_v be +1 on V-{v}, -1 on T-(V-{v}). Regard balanced sign vectors modulo simultaneous negation. **If a permutation group Gamma on T puts all [b_v] in one orbit, then p divides |Gamma|.**

Proof. Choose any nonempty Gamma-orbit F of balanced sign vectors modulo sign. For each sign class f choose its unique representative with S_f=sum_{x in V} f(x)>0. Since p is odd and each sign occurs p-1 times on T, S_f belongs to {1,3,...,p-2}. Set F_j={f in F:S_f=j}. For each v put a_j(v)=#{f in F_j:f(v)=+1}. The multiset of absolute inner products |<b_v,f>| over F is independent of v by the assumed projective orbit equivalence. Because f is balanced,

    |<b_v,f>|=2 |S_f-f(v)|.

Thus among F_j the inner product magnitude divided by 2 is j-1 for a_j(v) members, j+1 for |F_j|-a_j(v) members. The number of zeros determines a_1(v), and inductively the number of occurrences of each succeeding even magnitude determines a_j(v), subtracting the known contribution of F_(j-2). Hence each a_j(v) is a constant a_j.

Summing over the p choices of v gives

    p a_j = |F_j| (p+j)/2.

Since 0<j<p, primeness implies p divides |F_j| for every j. Consequently p divides |F|; orbit-stabilizer gives p divides |Gamma|. QED. (In fact every nonempty invariant family of balanced projective signs must have size divisible by p.) No assumption about point transitivity, primitivity, solvability or cyclicity is used.

## 2. Unordered exceptional-pair obstruction for every odd prime

We recall the elementary port-action restriction, with a proof for later use. Let L have maximum degree <=p-1, all degrees even except an identified invariant set P of odd-degree vertices, and |P|<2p. The group induced by Aut(L) on P has order prime to p. Otherwise Cauchy's theorem gives a permutation of order p, a single p-cycle on P. Lift to an automorphism and take its p-primary power, still inducing a p-cycle. A fixed vertex forces every neighbor fixed (all nontrivial orbits have size >=p, exceeding the degree), then its whole connected component fixed. The component containing a moved port must be setwise fixed: an orbit of >=p components, each with a positive even number of odd-degree ports by handshaking, would require >=2p ports. It contains all p moved ports, no fixed ports, contradicting handshaking.

Apply this to B and T. Suppose all R_v isomorphic to R_0 by isomorphisms preserving the unordered pair {u,s}. Each restricts to an automorphism of B, permutes T, and sends Y_0 to either Y_v or its complement. Hence all [b_v] are in a single orbit under the induced port group, which is p-free by the preceding paragraph. Section 1 contradicts this. **Therefore every full odd-prime transfer necessarily has some repair outside the unordered-root isomorphism class of the others.** This strengthens the earlier ordered theorem and extends the quartic unordered theorem to every odd prime.

## 3. Spectral separation alone suffices

Let a=e_u-e_s, P=I-aa^T/2. For every repair A_v (adjacency matrix), C=P A_v P on a^perp is common, since the transfer difference has the form a h^T+h a^T. In the orthogonal splitting a^perp plus a/sqrt(2),

    A_v = [[C, b_v/sqrt(2)], [b_v^T/sqrt(2), 0]],

where b_v is extended by zero off T. The scalar resolvent at a/sqrt(2) is det(xI-C)/det(xI-A_v). Thus cospectral repairs have identical spectral moments of their exceptional pair contrasts. If in any one repair the moments (e_i-e_j)^T A^k(e_i-e_j) distinguish its exceptional unordered pair from every other unordered pair, every repair isomorphism must preserve {u,s}. Section 2 then rules out a full profile. **No simple-spectrum, cyclic-contrast, or irreducibility condition is needed for this prime obstruction.** If the pair-contrast fingerprint is injective on all unordered pairs of an r-regular target and r+1 is an odd prime >=5, its saturated b=1 expansion has arn<=r+1 by the exact clipped-profile theorem (H<=3).

The spectral argument uses rational identities, not floating-point eigenvalues. It is complementary to [Agent21's stronger three-card theorem under stronger spectral hypotheses](spectral-three-card-adversary-agent21.md) and the [power-of-two theorem](spectral-power-two-transfer-agent21.md).

## 4. Connected active component reduction

In any full isomorphic profile, remove portless components of B. All remaining B components together with u,s form one connected component in **every** repair. Indeed, each port-containing B component attaches to at least one of u,s, and it joins the two roots exactly when it contains both signs of Y_v. The active component count is either one (some mixed B component) or two (none). It must be constant under repair isomorphism. If no mixed component occurs in any repair, take a B component containing v in V. It cannot contain a W port, since in every repair w!=v that would give a mixed component. Its positive even port count then requires another v' in V, giving a mixed component in repair v. Contradiction. Portless components are common to all repairs and can be cancelled from their component multisets. Thus it suffices to investigate connected regular targets for full-profile sharpness.

## 5. One-root isomorphisms: high internal degree

Suppose all repair isomorphisms can preserve **u alone** (the surplus root of J). In R_v-u the deficit-degree vertices are exactly Y_v, so the induced graphs G-v for G=B[V] are isomorphic for every v. Their edge counts first show that G is regular of degree d, and then each card isomorphism extends to G because the removed vertex's neighbors are exactly the vertices with internal degree d-1. Thus G is vertex-transitive. Since |V|=p odd, d is even.

Assume 0<d<p-1. The open neighborhoods in G are pairwise distinct, and the closed neighborhoods are pairwise distinct: either equality relation gives an automorphism-invariant partition of the transitive prime-size vertex set, hence has only singleton classes or one class. The latter implies an empty or complete graph, excluded.

For each v consider the number of vertices x outside Y_v in R_v-u whose neighborhood in Y_v is exactly N_G(v). This is an isomorphism invariant because N_G(v) is identified by internal degree d-1 in G-v. The count includes v and excludes s. Any x outside V and the roots can contribute for at most one v: its fixed V-neighborhood must equal the open or closed G-neighborhood of v, whose respective cardinalities d and d+1 distinguish the two possibilities. If the common count exceeds 1, there must be at least p such distinct external vertices with at least d neighbors in V. Yet the total V-to-outside-V edge count in B is p(p-2-d). Consequently when d>(p-2)/2, the count is exactly one, making v itself canonical in R_v-u. All isomorphisms preserving u must then also map V to V and v to the selected repair port.

**Theorem:** If d=p-3 (the maximal possible positive even degree) and p>=5, a full profile with u-preserving isomorphisms is impossible.

In this case every V vertex has exactly one fixed neighbor outside V in B. Let L=J-(V union {u}), which is identical as an induced graph in all repairs. In each repair R_v-u the vertex s has the extra neighbor v in V; all other L-to-V edges are unchanged. In L the deficit degree r-deg_L(x) counts V-neighbors in the repair. Let c_i count the original private neighbors of i in V (external vertices with exactly one V neighbor, excluding s). Because the selected v is canonical, any repair isomorphism induces a permutation g of V mapping v to w and transporting c+e_v to c+e_w; hence g preserves c. All c_i equal a constant c in {0,1}.

If c=0, s is the unique vertex of L with deficit degree 1, so it too must be fixed, impossible by Section 2. If c=1, each i has one distinct private neighbor x_i, and L has exactly p+1 odd-degree ports P={s} union {x_i}, all degree r-1, others degree r. All pairs {s,x_v} must lie in the same induced port-group orbit, since they are the unique two private neighbors of the canonical v in the corresponding repair. The port-group order is p-free by the handshaking argument of Section 2. But its orbit graph on P contains the entire spanning star centered at s. If any x_i is in the orbit of s, all orbit edges have both endpoints in that orbit, so the group is transitive on P. The invariant orbit graph must be complete (s has maximum possible degree), and its edge orbit has size p(p+1)/2, a multiple of p. Otherwise s is fixed and its p neighbors are transitive, again forcing p to divide the group order. Both contradictions prove the theorem.

For quartic r=4 (p=5), the only possible positive d is 2=p-3, so all full u-preserving isomorphism profiles must have V independent.

## 6. Independent V: exact incidence restrictions

Continue to assume u-preserving repair isomorphisms and d=0. For x outside V and the roots let t(x)=|N_B(x) intersect V|, 0<=t<=r. Let a_t(v) count the neighbors of v among these vertices of original V-degree t. In R_v-u, the histogram of neighbor counts into the deficit set Y_v is invariant. For original degree t, these counts are t except for a_t(v) vertices whose counts decrease to t-1; the vertices v and s contribute zero. Descending induction on t shows all a_t(v) are constants a_t. With n_t the number of original degree-t external vertices, double counting gives p a_t=t n_t. For 1<=t<=p-1, p is prime, so t divides a_t and p divides n_t. Also sum_t a_t=p-2.

In quartic degree p=5 this leaves exactly three possibilities: a_1=3; or a_1=1,a_2=2; or a_3=3 (unlisted a_t zero).

The final option, and more generally a_(p-2)=p-2 for any p>=5, is impossible. There are exactly p external incidence vertices X of V-degree p-2; the V-X bipartite graph is (p-2)-regular and connected, since every component requires at least p-2 vertices on each side and 2(p-2)>p. In R_v-u, precisely p-2 vertices of X have Y_v-neighbor count p-3, the others p-2. The selected v has zero Y_v-neighbors and is adjacent to all the p-2 vertices of the first type. If any other zero-Y_v-neighbor vertex has that property, all these incidence vertices must share a common remaining neighbor outside V: they already have p-2 neighbors in V and degree p-1. Isomorphism invariance would force such a common neighbor for every v. Connectivity of the incidence graph then forces a single external vertex adjacent to all p vertices of X, impossible at degree p-1. Thus v is canonically identifiable, making V canonical. In the common external induced graph L, s is the unique deficit-degree-1 vertex (X have deficit p-2>=3, others zero), so s is fixed too, contradicting Section 2.

Thus for quartic full profiles whose repair isomorphisms fix u, only independent V with the two incidence patterns a_1=3 or a_1=1,a_2=2 remain. The latter's degree-two incidence vertices define a 2-regular loopless multigraph on the five V ports. Its vertex-deletion graphs are identifiable on Y_v by the counts of common external neighbors of pairs of deficit vertices. They must be isomorphic, so the multigraph is vertex-transitive by regularity and its card-extension property. Prime order and degree 2 force a single simple 5-cycle. This gives a precise residual geometry: five private incidence vertices and five pair incidence vertices in a cyclic pattern.

## Scope

Sections 1-4 are unrestricted in graph order and odd prime, except for the expressly stated root-preservation or spectral-separation hypotheses. Sections 5-6 give further one-root restrictions. They do not exclude full profiles whose repair isomorphisms move both exceptional roots, nor all one-root quartic cases. The original reconstruction answer remains independently accepted but source priority unresolved; this companion has no additional original count.
