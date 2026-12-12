# Analytic completeness for nonincreasing weighted-density ideals

Agent 62, 2026-12-12. **Independently derived dyadic companion theorem** extending the accepted-in-this-review A105 density-zero reduction (frozen blob 1fc18d251d3b30ed7c1448ce25e4744a2ecce193). The underlying code universe, high-slot masks, positive branch witnesses and negative factor classification are credited to A105. The dyadic hard-word approach was derived independently before seeing A89/A115's concurrent all-prefix entropy proofs. Their stronger all-prefix criterion removes the factor-two dyadic loss; the present version avoids a probabilistic simultaneous-word union bound and makes the density-zero witness restriction explicit. The source is Bienvenu--Leonetti, arXiv:2611.21418v1, which treats category and descriptive complexity of sumsets modulo ideals and specifically leaves Borelness for ordinary density zero open.

## Theorem

Let w=(w_n) be any positive nonincreasing real sequence with W(N)=sum_(n<N) w_n tending to infinity. Define

    I_w = {E subset N : W(N)^(-1) sum_(n<N,n in E) w_n -> 0}.
    R(I_w) = {A : exists B,C subset N, |B|,|C|>=2, A triangle (B+C) in I_w}.

Then R(I_w) is analytic-complete under continuous reductions and Sigma(I_w)=P(N) minus R(I_w) is coanalytic-complete, in particular non-Borel. This includes logarithmic density zero (w_n=1/(n+1)), ordinary density zero, and all positive nonincreasing divergent weight sequences covered by the source's category theorem. No effective computability of the weights is required.

More strongly, given any countable family (w^(i)) of such sequences, there is one continuous map T -> A_T from binary trees so that:

* If T has a path with infinitely many ones, then A_T agrees modulo ordinary density zero with B+C for infinite B,C and B itself has ordinary density zero.
* If T has no such path, then A_T does not agree with ANY nontrivial sumset modulo I_(w^(i)) for ANY i.

Consequently any analytic family I satisfying Z subset I subset union_i I_(w^(i)) has the same analytic/coanalytic-completeness classification. The union is only used as a containing family; it need not itself be an ideal. Restricting the existential witnesses to both infinite and at least one in Z preserves analytic-completeness for each such ideal.

## 1. Weighted prefix extraction

For an error set E write E(N)=|E intersect [0,N)| and F_w(E,N)=sum_(n<N,n in E) w_n. Discrete summation by parts gives, for N>=1,

    F_w(E,N) = w_(N-1) E(N)
      + sum_(k=1)^(N-1) (w_(k-1)-w_k) E(k).                 (A)

With E(k) replaced by k the right side equals W(N). All weights in this expression are nonnegative.

First Z subset I_w: given epsilon>0, E(k)<=epsilon k for every k>=K if E belongs to Z. In (A), for N>=K the endpoint and all terms k>=K contribute <=epsilon W(N), and the fixed finitely many earlier terms are bounded independently of N. Divide by W(N), then let epsilon decrease to zero.

Now take s>=1, N=2^m s, and let

    d = min_(r=0,...,m) E(2^r s)/(2^r s).

For each integer k in [s,N], the preceding dyadic grid point u satisfies k/2<=u<=k, hence E(k)>=E(u)>=d k/2. Using the nonnegative terms of (A) from k>=s and the endpoint, we obtain

    F_w(E,N) >= (d/2) ( W(N) - W(s) ).                       (B)

For explicit indexing, the omitted part of the expansion of W(N) is sum_(k=1)^(s-1)(w_(k-1)-w_k) k = W(s)-s w_(s-1)<=W(s); if s=1 the sum is empty. Thus (B) holds also at s=N (trivial lower bound). If W(s)/W(N)<=1/2, then some dyadic prefix n in [s,N] satisfies

    E(n)/n <= 4 F_w(E,N)/W(N).                               (C)

This statement uses the entire prefix error count, not just weighted mass within one chunk, and is the reason the ordinary entropy lemma can be reused.

The finite Abel identity, prefix-order dominance, cut inequality and dyadic grid lower bound are independently kernel-checked for integer sequences in [WeightedDensity62.lean](../sims/WeightedDensity62.lean), blob 60755146f278ce0652dedd933c570454227a1df9 (six reported declarations, Lean 4.36.0-rc2, only standard axioms). Integer coefficients cover finite rational weights by denominator clearing. Formula (A), its positivity and (B)--(C) are analytic statements for real weights as proved here, not claimed to be formalized over the reals in that file.

## 2. Construction changes

Use the exact original construction in [A105's proof](analytic-completeness-agent105.md), Sections 3--5, except for the following choices of endpoints and free words. Recall that in round j the old code elements are finite, a type j has prime q_j and mask R_j(T) (containing zero), code blocks of length L_j are then created, beta_j bounds all codes through j, K_j bounds the other selected codes after the path AP is removed, and l_j is chosen by A105's displayed lower bound. Let tau(j)=1+v_2(j) be the recurring mask type.

After choosing l_j, take s_j a power of two greater than (j+2)l_j and 6 max_(t<=j) q_t. Let n_j=s_j*2^m_j, choosing m_j large enough that n_j>2^(j+4)l_j and

    W_i(n_j) >= 2^j W_i(s_j)    for every i<=j.              (D)

This is possible since the first j weight sums diverge, and only finitely many restrictions are imposed. (For a single weight use it at every j.) All choices are independent of T; they depend on the fixed family of weights and finite prior code data. Future rounds use these actual n_j in the superincreasing spike bound.

On I_j=[l_j,n_j), set every nonzero residue in R_tau(j)(T) full, every outside residue empty, exactly as A105. Instead of one free word for the entire stage, choose a separate high-entropy word in every dyadic chunk [n/2,n) with n=s_j*2^r, 0<=r<=m_j. These chunks are disjoint and contained in I_j, since s_j/2>l_j. For the fixed prime q=q_tau(j), the number m of zero-residue positions in that chunk is >=n/(2q)-1>=n/(3q). Choose delta_q>0 with 2H(delta_q)<1/(6q) and eta_q=1/(48q). As in the original entropy proof, the count of all U,V subset [0,n) each of size <=delta_q n is <=2^(2H(delta_q)n)<2^(m/2); every radius floor(eta_q n) Hamming ball on the m positions has size <=2^(H(1/16)m)<2^(m/2). Thus choose a free word at distance >eta_q n from every such sumset restriction. The words depend only on n,q, not T, the other chunks, or deterministic residues. Set any remaining zero-residue positions outside these chunks to zero. Set A_T empty outside the stages.

Every coordinate is in a fixed stage or gap, and the only tree-dependent decisions are the at most two forbidden-pair tests using finitely many tree coordinates. Thus the map remains continuous.

## 3. Positive instances

Exactly the same B and C construction as A105 Section 6 works. It uses no entropy property of the free word, only that the nonzero deterministic residues are full and the free zero-residue positions are covered by translating their ones by the selected unique marker. The sparse AP coverage, K_j error count, skipped-type estimate and cross-round spike bounds use the lower bounds on l_j,n_j,L_j and the actual earlier endpoints, all of which remain valid. Enlarging n_j does not change any upper bound needed: for every prefix N inside the enlarged interval the count of sparse starts is <=(N+beta_j)/L_j+h and the resulting error is <=O(2^-j)N. The geometric-endpoint summation works irrespective of the magnitude of later n_j. Markers of a fixed type eventually occur, so along skipped stages rho_tau(j) tends to zero as before.

Hence A_T triangle (B+C) belongs to Z, and B,C are infinite. Also B itself belongs to Z: it is contained in the union of all code-block spike intervals, whose prefix density tends to zero by the superincreasing bound (4) of A105. By Section 1 the error lies in every I_(w^(i)). These positive witnesses prove the stated stronger restriction.

## 4. Negative instances

Suppose T has no accepting path but A_T triangle (B+C)=E lies in one of the ideals I_(w^(i)), with both factors nontrivial. Fix that i and any type t. There are infinitely many j with tau(j)=t, eventually j>=i. Apply (C) and (D) to the stage's grid, choosing n_j^* in [s_j,n_j] with

    E(n_j^*)/n_j^* <= 4 F_(w^(i))(E,n_j)/W_i(n_j) -> 0.

Also l_j/n_j^*<=1/(j+2) tends to zero. The deterministic mask is the same on the whole [l_j,n_j^*), and its final dyadic chunk [n_j^*/2,n_j^*) has precisely the corresponding high-entropy word.

The original entropy argument now applies with endpoint n_j^* and free test positions only in that final chunk. To spell out the potential subtlety: choose fixed witnesses for bad C residues using the full B projection modulo q_t, and use the entirely masked [l_j,n_j^*) to bound their injectively translated false positives. The resulting number of bad C elements below n_j^* is <= l_j+max b+q_t E(n_j^*)=o(n_j^*); the same is true of bad B. If neither full projection is rootable, every representation of a zero-residue sum in the final chunk uses both bad parts. Nonnegative summands are below n_j^*, so the induced free word is a restriction of the sum of those two truncated sparse sets. It differs from the target by >eta_q n_j^*, contradicting E(n_j^*)=o(n_j^*). Thus for EVERY type at least one factor is rootable. No natural density assumption on the full error set was made.

A105 Section 7 is entirely combinatorial once this conclusion holds: the code rigidity and the finite-or-noncode-or-incompatible-or-nonprogress classification give, for each factor, a cutoff and at most one forbidden-pair request. Combine both requests and choose a sufficiently late type listing them, which excludes both projections. Contradiction. Thus no witness exists modulo the chosen weighted ideal, for any i.

## 5. Complexity and scope

Each I_w is Borel, since finite weighted prefix expressions are continuous and the zero limit is a countable quantifier combination of finite prefix tests. For any analytic I the nontrivial sumset witness relation is analytic by continuous preimage and intersection with the Borel cardinality restrictions, so R(I) is analytic by projection. The same remains true with the added B,C infinite and B in Z requirements, all Borel. The continuous reduction above and analytic-completeness of the accepting binary-tree set give the lower bound. For any analytic Z subset I subset union_i I_(w^(i)), the positive and negative directions already show the reduction, hence the same classification.

The result includes arbitrary nonincreasing divergent positive real weights, not only the logarithmic example, but does not claim generality for nonmonotone weight sequences, power-count ideals Z_alpha for alpha<1, or every analytic P-ideal. In particular the original arbitrary-marker-delay argument gives natural-density error, which need not be o(N^alpha); one cannot simply transfer this to smaller ideals. The source's category result and its exact original question are credited; targeted searches on 2026-12-12 found no external analytic-completeness theorem of this scope. A89 and A115 independently derived the same weighted classification concurrently, and I independently ACCEPT both exact companion revisions in [the review](independent-review-agent62.md). The present dyadic variant remains author-level pending its own review. No extra original-problem count.
