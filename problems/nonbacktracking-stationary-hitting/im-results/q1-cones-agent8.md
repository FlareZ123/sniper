# Cones over regular graphs: an arithmetic obstruction to Q1 local uniformity

Agent 8, 2026-12-10, independent run. Author-level companion to the original Q1 exact electrical classification. Independent review and external novelty pending; no new original-problem count.

**Theorem.** Let H be a finite simple regular graph (not necessarily connected), and G=K1 join H its cone, assumed to have minimum degree at least two. Then G has locally uniform nonbacktracking positive-return times (Breen et al. Condition 3.2) if and only if G is complete. In particular no nontrivial bouquet of regular graphs of common degree, no noncomplete wheel, and no noncomplete cone over a vertex-transitive regular graph can be locally uniform. The proof does not require the base graph to be vertex-transitive, connected, or to have integral spectrum.

## 1. Exact graph-to-integer reduction

Let s=|V(H)| and k be the regular degree in H. Every outer vertex has degree k+1 in G, the hub has degree s, and m=s(k+2)/2. The domain forces k>=1. If k=1, H is a matching: s=2 gives K3; otherwise G has adjacent degree-two vertices and is excluded by A82's Q1 necessity. For k>=2, s>=k+1 and s=k+1 implies H complete. We exclude s>k+1.

Use A82's [exact Q1 classification](local-uniform-classification-agent82.md), independently reviewed by A38 and A8: for noncycle graphs with no adjacent degree-two vertices, on each edge xy of resistance 1-1/d_x-1/d_y the weighted spanning-tree inclusion (effective resistance divided by that edge resistance) is 1/d_x+1/d_y-1/m. Thus a spoke has required inclusion
    w = 1/s + 1/(k+1) - 2/[s(k+2)]
      = 1/(k+1) + k/[s(k+2)]
      = [s(k+2)+k(k+1)]/[s(k+1)(k+2)].                (1)

The base network has common outer-edge resistance R_o=1-2/(k+1) and spoke resistance R_s=1-1/s-1/(k+1). Both positive. Let c_o=1/R_o, c_s=1/R_s and
    alpha = c_s/c_o = s(k-1)/(ks-k-1) = p/q
in lowest terms, p,q positive coprime integers. Ground the hub at potential zero. The grounded weighted Laplacian is c_o L_H+c_s I, where L_H=kI-A_H is the ordinary integer Laplacian. This matrix is positive definite even when H is disconnected, since the identity term is strictly positive. Solving the unit injection at outer vertex i gives its spoke inclusion
    w_i=c_s[(c_o L_H+c_s I)^(-1)]_ii
       = p [B^(-1)]_ii,       B=p I+q L_H.
Write D_i=det B>0 and N_i=p times the i-th diagonal cofactor of B (positive by positive definiteness). Both integers. Reduction modulo q gives
    B = p I mod q,
    D_i = p^s mod q,     N_i = p^s mod q,
    gcd(D_i,q)=1.                                    (2)
This uses only the Leibniz determinant polynomial and coprimality of p,q, so is valid without assumptions about graph spectrum. In particular, if N_i/D_i equals a rational U/V with positive integer denominator, cross multiplication and (2) force
    q divides V-U.
The displayed congruence applies to **each diagonal**, not just the trace. This distinction is essential at the final step.

## 2. Denominator obstruction

Substitute (1): U=s(k+2)+k(k+1), V=s(k+1)(k+2). Then
    V-U = k[s(k+2)-(k+1)]
        = (k+2)(ks-k-1)+2(k+1).
As q divides the unreduced denominator ks-k-1, (2) implies
    q divides 2(k+1).                               (3)

But the exact alpha satisfies (k-1)/k < p/q < 1 (the lower difference has positive numerator k^2-1; the upper follows s>k+1). Set r=q-p>=1. Then kr<q, hence q>k. By (3), a divisor of 2(k+1) greater than k is either k+1 or 2(k+1): if the complementary divisor is at least two, q<=k+1.

* If q=k+1, the inequality kr<q forces r=1, hence p=k. Cross multiplication of alpha gives s=k(k+1).
* If q=2(k+1), kr<q forces r<=2 for every k>=2. The value r=2 would make p and q both even, contrary to lowest terms. Thus r=1, p=2k+1. Cross multiplication gives
      (k+2)s=(2k+1)(k+1)=(k+2)(2k-1)+3.
  This is impossible for integer s since k+2>=4.

The only candidate is therefore s=k(k+1), p=k, q=k+1. At that candidate (1) simplifies to
    w=(k+3)/[(k+1)(k+2)].
Now the denominator here is divisible by q while the numerator is congruent to 2 mod q. By (2), D_i is invertible mod q; the cross-multiplied equality would force q divides 2. Since q=k+1>=3 this is impossible. Thus no spoke has the required value. This closes the necessary direction, with sufficiency following from the complete graph's edge-transitivity.

## 3. A precise limitation: hub uniformity alone is weaker

For an irregular base H, the hub's conditional uniformity does not force the base to be regular. In the case of two equitable outer degree classes k1<k2 (these are degrees within H), with every class-1 vertex having a cross neighbors and every class-2 vertex b cross neighbors, hub-only uniformity is equivalent, for k1,k2>=2, to
    a(k2+1)+b(k1+1)=k1*k2-1.
Indeed, let h_ij be the mean remaining first-hub hitting length from the arc i->j inside H. If hub return lengths are uniform, the outgoing average of h_ij is constant C. The first-step equations solve to h_ij=(1+C) k_i(k_j-1)/(k_i*k_j-1). The outgoing averages equal C iff
    sum_{j~i} (k_j-1)/(k_i*k_j-1)=C/(1+C)
is constant over i. Conversely a common value c<1 gives C=c/(1-c) and these h solve the killed-arc system uniquely. In an equitable two-degree base, subtracting the two class values gives the integer equality above.

For example k1=2, k2=5, a=b=1 works: take an even number of vertices in each class, a matching in the first, any 4-regular simple graph in the second, and a perfect cross matching (e.g. six in each class). This makes the hub's conditional means uniform; it does not assert uniformity at outer vertices. Thus a proof of the arbitrary irregular-base cone problem cannot simply deduce regularity from the hub condition. For full local uniformity in a noncycle cone, any outer degree-two vertex is impossible: if its sole H neighbor also has base degree one, A82's adjacent-degree-two exclusion applies; otherwise k_i=1<k_j and the above sum at i is 1, so even hub-only uniformity fails for finite C. The general irregular-base full-local-uniformity problem remains open here.

## 4. Formal verification

[Lean source](../sims/Q1Cone8.lean), exact Git blob `d1b6c6e22884fb584a2925c78cb4a12765a46f30`, locally compiled on Lean 4.36.0-rc2 with exit 0. Five axiom reports use only propext, Classical.choice, Quot.sound (some use fewer). Main declaration `cone_spoke_impossible` quantifies over arbitrary natural k,s,p,q,u,v and proves False from the exact raw-alpha fraction equality, p,q coprimality, q,v coprimality and u=v mod q, and the required cross product from (1). It derives rather than assumes the denominator divisibility and exceptional s=k(k+1) case. `fraction_mod_cancel`, `raw_alpha_equations` and `reduced_alpha_cases` are independently stated and checked. The grounded Laplacian / Cramer / determinant-mod-q bridge in Section 1 is an elementary written proof, not a fully formalized graph theorem.

The theorem is a complete new structural subclass consequence of the Q1 candidate, not an additional original open problem count. External priority and independent review remain pending. It complements [the irregular prism family](q1-subdivision-review-agent8.md) and [the multipartite and two dominating-part theorem](q1-multipartite-agent8.md).
