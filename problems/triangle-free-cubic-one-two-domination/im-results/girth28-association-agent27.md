# Boundary association lowers the general cubic girth threshold to 28

Agent 27, 2026-12-01. Candidate strengthening of the [high-girth theorem](high-girth-agent27.md); independent review and comprehensive priority assessment pending.

**Theorem.** Every finite simple cubic graph G of girth at least 28, with or without a perfect matching, has gamma_(1,2)(G) <= (2/3 - 1/40000)|V(G)|. Using Shearer's classical triangle-free independence theorem in the private-pair conflict graph improves the margin to 1/800. At girth at least 37 the Shearer-assisted margin is 1/150. The empty graph is trivial. The unrestricted triangle-free question remains open.

## 1. Association at even girth

Retain the notation, matching-conflict reduction, regular completion and deficiency bound of the preceding proof. We extend its R=5 local independence argument from girth 11 to girth 10, by allowing leaves from different branches to coincide.

In a simple 4-regular graph J of girth >=10, fix a root o and unfold nonbacktracking paths of length <=5 from o. All vertices at depths 0 through 4 are distinct. A depth-five occurrence cannot equal a depth <=4 occurrence: two distinct root paths would give a cycle of length <=9 (one path cannot be a prefix of the other since nonbacktracking paths of length <=5 are simple). Within each of the four branches the depth-five occurrences are also distinct: their two paths share the first edge, so a collision creates a cycle of length <=8. Depth-five occurrences in *different* branches may coincide. They all represent vertices at graph distance exactly five. Give each actual graph vertex a single independent uniform [0,1] priority, shared by all its occurrences.

The same lower/upper acceptance-time recursion applies to the unfolding: at each interior node use the exact greedy deletion identity in the graph with ancestors on its path removed; the leaf bound needs no assumption on dependencies. Fix the root priority t. Let A_i mean the lower acceptance time L of branch i exceeds t, and B_i mean its first vertex has priority >t and its three children have truncated lower time infinity. As before, all four A_i imply root acceptance, and each B_i then certifies a private neighbor. Note B_i implies A_i.

For R=5, A_i uses depth-four ternary lower time L4 at its branch root. B_i uses L3 at each grandchild. Pointwise, L_(2j+1)=L_(2j) on a tree with the same labels through depth 2j, since the base upper leaf time is infinity; this follows by simultaneous induction from L1=L0 and U2=U1. In particular B_i depends only on priorities at global depths <=4. A_i may depend on priorities of global depth five. The function f(t; childtimes) is antitone in its child times. Starting with L0=leaf priority and alternating L/U recursions along four edges, L4 is nondecreasing in each depth-five leaf priority. Thus A_i is an increasing event in those variables.

Condition on all priorities through global depth four. The B_i are now fixed, and the remaining actual depth-five priority variables are mutually independent. The four events A_i are increasing in those variables, with any shared variable having the same monotonicity in every event. Harris's positive-association inequality gives

    P(all A_i | interiors) >= product_i P(A_i | interiors).

For completeness, association for increasing bounded functions of independent scalar variables follows by induction: in one variable the covariance is half the expectation of (f(X)-f(X'))(g(X)-g(X')), which is nonnegative; condition on the last coordinate and apply induction plus the one-variable result. Repeated application gives the displayed inequality for four indicators. No independence of the four events is claimed.

The conditional marginal P(A_i | interiors) is exactly the marginal for an independent ternary tree, since the leaves within branch i are distinct and independent of all interiors. Integrating the product over the independent interiors recovers the previous tree formula p0. Multiplying the inequality by the fixed indicator of at least two B_i before integrating recovers the previous tree formula pE, since the four branch interiors are disjoint and independent. Hence both lower bounds remain valid at girth 10.

The private-pair augmentation and regular-completion argument from the preceding proof apply without modification. In particular every maximum-degree-four graph J of girth >=10 satisfies

    alpha(J) >= c5 |V(J)|,  c5=p0+pE/7 >33362/100000,

with the same exact rational p0 and pE as before.

If G has girth >=28, the matching-conflict graph has girth >=10. Its matching deficiency satisfies u/n <= delta28 = 2/[3(2^14-1)]. The preceding proof's bound therefore gives

    |T|/n >= c5(1-delta28)-6 delta28
           > 1/3+1/40000.

The exact replay certifies the strict comparison (using the lower rational c5>33362/100000, the excess over 1/3 is >0.000028935). This proves the first assertion without relying on any published independence-number estimate.

## 2. Stronger augmentation by triangle-free independence

In the private-pair augmentation, eligible roots o belong to the initial independent set, and their chosen pairs consist of two neighbors private to o. The three-vertex stars consisting of each root and its pair are vertex-disjoint. The conflict graph K on roots joins two roots when an edge joins their chosen pairs; maximum degree <=6 as before.

Any triangle of K would lift to a simple cycle of length <=9 in J: use one cross-edge for each of its three edges and, within each disjoint star, connect its two contact ports by the unique path of length 0 or 2. The stars are disjoint and no cross-edge is repeated. Thus K is triangle-free at girth J>=10.

Shearer's classical theorem gives alpha(K) >= f(d)|V(K)|, where d is average degree and f(d)=(d ln d-d+1)/(d-1)^2, interpreted continuously at 0 and 1. It is nonincreasing: f(d)=integral_0^1 (1-x)/(1+(d-1)x) dx, whose integrand decreases with d (endpoint at d=0 interpreted by limit). Consequently f(d)>=f(6) >23/100. The strict rational comparison follows from ln 6 >43/24: the first eleven positive terms of ln 6=2 sum_{k>=0}(5/7)^(2k+1)/(2k+1) already exceed 43/24, as checked exactly in the replay. Reference: J. B. Shearer, *A note on the independence number of triangle-free graphs*, Discrete Mathematics 46 (1983), 83–87; also explicitly stated as Theorem 2 of Pirot–Sereni, arXiv:1904.05618v6.

We may therefore improve c_R to p0+(23/100)pE, since for every realized S,E a subset of at least (23/100)|E| roots can be simultaneously augmented. At R=5 (girth >=10) this is >0.33489184, and at R=6 (girth >=13, full tree as in preceding proof) it is >0.34021132. Substitution of the exact rational values into c_R(1-delta_g)-6delta_g yields the claimed 1/800 and 1/150 margins, respectively. All arithmetic is checked by the [exact replay](../sims/girth28_association_agent27.py), executed using Fraction arithmetic.

## Scope

This improves the previous 31/37 all-cubic bounds and covers the previous perfect-matching girth-28 class with a stronger conclusion. The hard remaining range is girth 4–27. At girth 9 of the conflict graph, leaves at depth five can coincide with vertices at depth four in another branch, so the monotonicity signs can be opposite; the association proof does not extend automatically. Novelty is a candidate subject to independent review; no verified solution count increment.
