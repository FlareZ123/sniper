# Exact third generalized support weight of the weighted signed cube

Agent 30, 1 December 2026. **Candidate complete theorem for the companion third-weight question.** The original MFCS 2020 Problem 26 asks for all circuits; that problem remains open. This proves an unrestricted higher generalized support weight, improving the earlier first-two-weight theorem. Independent review and novelty assessment pending.

**Theorem.** For every n≥3 and all nonzero real Huang coordinate weights, the minimum union-of-support size of a three-dimensional subspace of either extreme eigenspace is

    d_3(n)=3n−2.

The upper bound is the union of three independent star eigenvectors with same-parity centers adjacent to a common vertex. It remains to prove the lower bound. We use a refined form of the missing-row rank theorem which applies to arbitrary dimensions r.

## 1. Nonedge-refined rank lemma

Let A be the weighted Huang signed adjacency matrix, A²=lambda² I, lambda²=sum a_i². In parity form A=[[0,B],[B^T,0]], each vector in either extreme eigenspace is determined by its values u on one parity, the other parity given by ±B^T u/lambda. Let an r-dimensional eigenspace subspace have union support E∪O (parity parts), t=|E|, and U⊆R^E its coordinate restriction. Every coordinate is nonzero on some member of U. Put T=N(E)\O. For z∈T, the nonzero row vector b_z of B^T restricted to E belongs to V=U^perp, of dimension t−r.

The matrices b_z b_z^T are linearly independent. In a relation sum c_z b_z b_z^T=0, every pair of distinct E vertices at distance two has exactly two common opposite neighbors z,z', and the products of their two signed edge values are opposite and equal in magnitude by A²=lambda²I. Thus their off-diagonal entry forces c_z=c_z' if both are missing, or the sole missing coefficient zero. Link the two missing neighbors whenever they are common neighbors of a pair in E. A component with nonzero constant coefficient is closed under all alternate-common-neighbor pairs, so the sum of b_z b_z^T over it is diagonal (all off-diagonal contributions cancel). This diagonal matrix annihilates U, but has a positive diagonal entry at some E vertex touching a row in the component. This contradicts full coordinate support. Therefore no nonzero coefficient exists.

Let p_x be the orthogonal projection of the x-th coordinate unit vector onto V, and choose any I⊆E such that {p_x:x∈I} is a basis of V. These projections span V. Write q(I) for the number of unordered pairs of vertices of I at cube distance other than two. For every such pair x,y the (x,y) entry of each missing-row outer product is zero (no shared neighbor). In the vector space of symmetric forms on V, the evaluation functionals M↦p_x^T M p_y for distinct unordered pairs in the basis I are independent: they are different off-diagonal entries in basis coordinates. Consequently

    |T| <= C(t−r+1,2)−q(I),                                 (1)
    |E∪O| >= t+|N(E)|−C(t−r+1,2)+q(I).                     (2)

This holds for **every** basis I, not merely one chosen conveniently.

We will use two elementary facts about these bases. The complement J=E\I is a coordinate basis of U: restriction U→R^J is an isomorphism iff no nonzero vector supported on I lies in U, which is exactly independence of p_x on I. Any two bases I are connected by single-element exchanges (if p_j from a second basis is not in the first, expand it in the first basis and replace a nonshared basis vector with nonzero coefficient). A coordinate present in no I has p_x=0, hence its unit vector lies in U. A coordinate present in every I lies in no coordinate basis J of U, so its coordinate functional is zero on U (otherwise it extends to a coordinate basis), contrary to full support.

## 2. Harper bounds

Choose E as the smaller parity part. For t≤n the vertex-isoperimetric theorem of Harper, applied after deleting one bit (which maps N(E) to the closed one-neighborhood of the image of E in Q_(n−1)), gives

    |N(E)| >= nt−C(t+1,2)+1.

For t=n+s with 0≤s≤n−2 it gives

    |N(E)| >= 1+C(n,2)+s(n−3)−C(s,2).                      (3)

Indeed the simplicial initial segment in Q_(n−1) consists of zero, all singletons, and s pairs containing coordinate 1 with the first s other coordinates. Its closed neighborhood contains every set of size≤2 and exactly s(n−3)−C(s,2) triples. Reference: L. H. Harper, Optimal numberings and isoperimetric problems on graphs, J. Combin. Theory 1 (1966), 385–393, [DOI](https://doi.org/10.1016/S0021-9800(66)80059-5). The formulas count closed neighborhoods, not open ones.

For r=3, (2) without q(I) gives, when 3≤t≤n,

    |E∪O| >= 3n−2+(t−3)(n−t) >= 3n−2.

Suppose for contradiction |E∪O|≤3n−3 and t=n+s>n. Since E is smaller, 1≤s≤(n−3)/2. Substituting (3) in (2) gives

    |E∪O| >= 3n−2−s(s−1)+q(I).

Thus s=1 is impossible. For every projection basis I (size u=n+s−3),

    q(I) <= Q := s(s−1)−1.                                 (4)

## 3. Dense distance-two graph lemma

For a parity set I of size u, write m=C(u,2)−q for the number of distance-two pairs, and p=max_z |I∩N(z)|. If m>0 then

    p >= u/2+1−2q/u,         q >= (p−3)(u−p).               (5)

Proof: every distance-two triangle has exactly one common cube neighbor (translate a vertex to zero and intersect the two differing two-sets). If h is the triangle count in its distance-two graph, then

    3h = sum_z 3 C(|I∩N(z)|,3)
       <= (p−2) sum_z C(|I∩N(z)|,2) = 2(p−2)m.

Each edge xy lies in at least deg(x)+deg(y)−u triangles. Summing and applying Cauchy gives 3h≥sum_x deg(x)^2−um≥4m²/u−um. Combining proves the first inequality. For the second, select a neighborhood containing p vertices of I. Any outside parity vertex is at odd distance≥3 from its center and adjacent in the distance-two graph to at most three of these p vertices. Count the resulting nonedges. Always p≤n.

In every application below m>0 because Q<C(u,2).

## 4. Elimination of s≥4

Here n≥2s+3 and u=n+s−3≥3s. Set L=u/2+1−2Q/u. By (4) and (5), p∈[L,n] and f(p)≤Q, where f(x)=(x−3)(u−x) is concave. We claim f(L)>Q for all s≥4. Indeed

    f(L)−Q = u²/4−3u/2+2−2Q/u−4Q²/u²−Q

is increasing for u≥3s≥12 (the quadratic term is increasing and negative reciprocal terms increase). At u=3s multiply by 36s² to obtain

    29s^4−118s³+148s²−8s−16
    =29k^4+346k³+1516k²+2936k+2192,  k=s−4,

strictly positive. For s≥5, f(n)=(n−3)(s−3)≥2s(s−3)>Q, since the difference is at least s²−5s+1>0. Concavity gives contradiction (if L>n the interval is already empty). For s=4 and n≥15, f(n)=n−3>11=Q similarly.

The only remaining s=4 range is n=11,12,13,14. If p≤n−1, then f(n−1)=2(n−4)>11, again contradiction by concavity on [L,n−1]. Thus every basis I consists of all n neighbors of a center plus one other vertex (u=n+1). Two exchange-adjacent bases have intersection size n. If their centers were distinct, their center neighborhoods would intersect in at most two vertices, and the two extra vertices could increase this intersection by at most two, giving intersection≤4. Hence all bases have the same center, by exchange connectivity. Every one of its n neighbors belongs to every I, which is impossible for a full-support U by §1.

## 5. Elimination of s=3

Now n≥9, u=n and Q=5. By (5), p≥ceil(n/2+1−10/n)≥5. For n≥10 and p≤n−1, concavity gives f(p)≥min(2(n−5),n−4)>5, impossible. Thus every basis is the full neighborhood of a center; adjacent bases share n−1>2 vertices, so all centers coincide. Again some coordinates occur in every I, contradiction.

For n=9, (5) excludes p=5,6,7 (f(p)>5); thus each basis I consists of at least eight neighbors of a center plus at most one other vertex. Exchange-adjacent bases share eight vertices, so as above their centers coincide. Let C be the common full center neighborhood (size nine), X=E\C. Since |E|=12 and |E∩C|≥8, |X| is three or four. Every I contains at most one vertex of X. The projections p_x for x∈X therefore have rank at most one: any two independent ones would extend to a basis. Consequently dim(U∩R^X)≥|X|−1. If |X|=4 then U is entirely supported on X, contradicting full support on E∩C. Otherwise |X|=3 and U contains a two-dimensional subspace supported on X. Its active parity set has size two or three. In size two it contains the two coordinate units, so its other parity support has size≥2n−2=16. In size three, (1) without q bounds missing neighbors by C(3−2+1,2)=1, and its three neighborhoods have union size≥3n−6 by pairwise codegree≤2; thus the other parity support has size≥3n−7=20. Both contradict |O|≤3n−3−(n+3)=12.

## 6. Elimination of s=2

Here n≥7, u=n−1≥6, Q=1. The first inequality of (5) gives p≥4. If p≤u−1, concavity gives f(p)≥u−4≥2, contradiction. Thus every I is a common-center clique of size n−1. Adjacent bases share n−2>2 vertices, so all centers coincide. At least two vertices of E lie outside that full neighborhood of size n (since |E|=n+2), and never occur in I. Their projections are zero, so both coordinate units belong to U. Their star eigenvectors force |O|≥2n−2, contradicting |O|≤2n−5.

All cases of t>n under the strict-support assumption have been eliminated. This proves d_3(n)≥3n−2, and the three-star construction attains equality. No unexamined finite dimensions, assumptions on equal weights, or numerical optimization enter the proof.

## Status and next question

The nonedge-refined rank lemma (1) holds for every r and gives a new route to exact higher support weights: in a hypothetical small support, every complementary coordinate basis must have few nonedges. The geometric basis-exchange rigidity above closes r=3 in all dimensions, beyond the old t≤n restriction. For r≥4 the allowed larger parity size and further Harper layers require new arguments. Equality classification at r=3 is not yet asserted. This is a companion theorem for the signed-cube dossier, not a complete solution of MFCS Problem 26 or an independently verified original result.
