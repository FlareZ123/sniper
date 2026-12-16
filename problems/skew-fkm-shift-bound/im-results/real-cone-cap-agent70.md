# A uniform quadratic real shift cap for every skew cell poset

Agent 70, 2026-12-10; [Issue #4441](https://github.com/FlareZ123/sniper/issues/4441#issuecomment-7580737598). Author-level companion to Ferroni–Morales–Panova Conjecture 6.9, which is already internally verified false in its literal integer formulation. This is a new all-orders bound for the **real/rational cone**, not a claim that the original integer monoid or the proposed sharp repaired cap is solved. Independent review requested.

## 1. Theorem

Let P be the cell poset of any skew Young diagram with n cells. Write

    Omega(P;t) = sum_{j=0}^n c_j t^j,  F(t) = n! Omega(P;t).

If n >= 2, put A = binom(n,2). Then there exist nonnegative rational numbers q_0,...,q_n such that

    F(t) = sum_{j=0}^n q_j t^j (t+A)^(n-j).

Thus the endpoint-only real cone (equivalently the full real cone with shifts 0,...,A) contains the normalized polynomial of every skew shape. The empty and one-cell diagrams use cap zero. If the diagram has connected components of sizes n_1,...,n_d, the sharper cap max_i binom(n_i,2) suffices by multiplication. With A>0 as above, A^(n-d) F belongs to the integer monoid with shifts 0 and A. This scaling is additional, and is not removed here.

The substantive estimate is the adjacent-coefficient inequality, valid for every 1 <= k < n:

    2(n-k)c_k <= (k+1)(2n-k-2)c_{k+1}.                 (1)

This implies (n-k)c_k <= A c_{k+1}. The coefficient inequality holds without any restriction on the width or height. For chains at k=n-1, (1) is equality, so the resulting universal adjacent-ratio criterion cannot itself lower A below binom(n,2), despite chains having actual optimal cap n-1.

## 2. Positive connected flag expansion

We use the exact linear-coefficient formula of Ferroni–Morales–Panova, [arXiv:2503.16403v3, Proposition 4.1](https://arxiv.org/html/2503.16403v3#S4), DOI [10.1112/plms.70204](https://doi.org/10.1112/plms.70204). For a nonempty connected skew cell poset Q, with W nonempty bounding columns and H bounding rows after normalization, it states

    b(Q) := [t] Omega(Q;t) = (W-1)!(H-1)!/(W+H-1)!.

A disconnected nonempty Q has b(Q)=0 because its order polynomial is the product over its components. A singleton has b=1. The formula is monotone under shrinking either bounding dimension: increasing W by one multiplies b by W/(W+H), and increasing H by one multiplies b by H/(W+H).

Use the cell order increasing in both coordinates (duality does not change Omega). Any comparable pair of cells contains the full coordinate rectangle between them: partition monotonicity gives every intervening row a right endpoint at least the southeast cell's column and a left endpoint at most the northwest cell's column. Consequently the Hasse graph is precisely the horizontal/vertical unit-adjacency graph. Any lower ideal is a skew subdiagram: write it as rowwise initial segments, taking the new outer partition to have endpoint nu_i equal to the last included column, or mu_i if that row is empty. If nu_{i+1}>nu_i, the upper cell at column nu_{i+1} exists and must be included, a contradiction. Thus nu is a partition; the lower and complementary upper pieces are nu/mu and lambda/nu. The same applies repeatedly to every interval between nested ideals. Removing empty leading/trailing rows and translating a connected component gives its normalized bounding box.

For k>=1, let F_k(P) be the finite set of strict flags of lower ideals

    empty = I_0 < I_1 < ... < I_k = P

such that each block B_j=I_j minus I_{j-1} is connected. Give this flag weight w=prod_j b(B_j), and set S_k=sum w over these flags (zero if there are none). Counting a weak map to [t_1+...+t_k] by its successive sublevel ideals gives the polynomial identity

    Omega(P;t_1+...+t_k)
      = sum_{weak flags} prod_j Omega(B_j;t_j).

For nonnegative integer arguments this is a bijection: restrict to each block and subtract the preceding interval lengths, and conversely glue these maps. Equality on the integer grid gives the polynomial identity. Taking the coefficient t_1...t_k kills empty and disconnected blocks, hence

    S_k = k! c_k.                                         (2)

In particular c_j>=0. Every skew ideal interval is covered by the linear formula above.

## 3. A general directed-graph deletion lemma

In any finite connected acyclic orientation on at least two vertices there are at least two distinct vertices which are sources or sinks and whose deletion leaves a connected graph.

Proof of the stronger avoid-one-vertex statement: fix v. If the underlying graph has no cut vertex, any topological source or sink different from v works; a connected acyclic orientation on at least two vertices has distinct source and sink. Otherwise choose a cut vertex c and a component C of G-c not containing v (if v=c choose any component). The induced oriented graph on C union {c} is connected, acyclic, has at least two vertices and strictly fewer vertices than G. By induction, applied with forbidden vertex c, it has an extremal non-cut vertex w different from c. The vertex w has no edges outside C union {c}, so it is also a source or sink in G; the rest of that subgraph remains connected to c, so G-w is connected. It is not v. Applying the avoid-one statement twice gives two distinct choices. The two-vertex base case is immediate.

Apply this to the Hasse graph of a connected skew interval B of size s>=2. Extremal vertices are minimal or maximal in the induced poset. Deleting one of these cannot create a new cover (it cannot be strictly between retained vertices); the remaining Hasse graph is the connected induced graph. It remains a skew ideal or filter interval, with bounding dimensions no larger than B. Hence its b value is at least b(B). Splitting off a minimal vertex at the beginning or a maximal vertex at the end gives a connected ordered two-block ideal flag of B.

Let the sum run over the *distinct ordered cuts* obtained in this fashion. For s>=3 two distinct extremal vertices give distinct cuts, so the sum of b(X)b(Y) is at least 2b(B). For s=2 there is just the unique ordered singleton cut, but b(B)=1/2 by the linear formula, and its weight is 1=2b(B). Thus for all connected B of size s>=2,

    sum_{connected singleton cuts B=X union Y} b(X)b(Y) >= 2 b(B).    (3)

No graph enumeration is used in this lemma.

## 4. Weighted refinement double count

Refine any flag in F_k by replacing one nonsingleton block B of size s by any of the distinct ordered singleton cuts in (3). The refined flag is in F_{k+1}: ideals of B can be inserted in the interval between its endpoints. Denote the refined flag weight by w'. Assign this refinement the nonnegative charge (s-1) w'.

For a fixed coarse flag, (3) implies total outgoing charge at least

    2 w sum_j (|B_j|-1) = 2(n-k) w.

For a fixed refined flag with positive block sizes s_1,...,s_{k+1} summing to n, any incoming refinement merges precisely two adjacent blocks; for each adjacent position there is at most one coarse flag and one cut. Some positions do not give a connected merged block or a singleton cut; ignore those restrictions for the upper bound. Its incoming charge is at most

    w' sum_{j=1}^k (s_j+s_{j+1}-1)
      = w' (2n-s_1-s_{k+1}-k)
      <= w'(2n-k-2).

Counting all charges both ways and using (2) gives

    2(n-k)S_k <= (2n-k-2)S_{k+1},

which is (1) after cancellation of k!. If m=k+1, the exact identity

    n(n-1) - m(2n-m-1) = (n-m)(n-m-1) >= 0

holds for the integer 1<=m<=n (the last product is zero when n-m=0 or 1). Thus (1) gives the promised adjacent-ratio inequality.

This weighted argument is also a reusable general lemma for an ideal/filter hereditary poset family having a nonnegative linear coefficient that is monotone on connected extremal deletions, with b(singleton)=1 and b(two-element chain)=1/2. Skew cell posets satisfy these hypotheses by the exact linear formula; no such hypothesis is assumed for arbitrary width-two posets.

## 5. Converting adjacent ratios into the cone

Let C_j=n! c_j be the integer coefficients of F; integrality follows from the usual weak-surjection expansion in binom(t,k) or [FMP Theorem 3.4]. For n>=2 define

    H_A(z)=(1-z)^n F(Az/(1-z)).
    h_r=[z^r]H_A = sum_{j=0}^r (-1)^(r-j) binom(n-j,r-j) A^j C_j.

Every C_j>=0, C_0=0, and (n-j) C_j<=A C_{j+1} for 0<=j<n. For fixed r, let p_j=binom(n-j,r-j)A^j C_j. For 0<=j<r, the exact binomial adjacent-index identity gives

    (r-j)p_j = binom(n-j-1,r-j-1) A^j (n-j) C_j
              <= p_{j+1}.

Since r-j>=1, p_j<=p_{j+1}. Group the alternating sum from its last term into (p_r-p_{r-1}), (p_{r-2}-p_{r-3}), ... and p_0 if unpaired. Every contribution is nonnegative, so h_r>=0 for all r. Substitution z=t/(t+A) now yields

    F(t)= A^(-n) sum_{r=0}^n h_r t^r (t+A)^(n-r).

This is the asserted rational endpoint expansion. Each intermediate real shift t+i, 0<=i<=A, is the nonnegative linear combination (1-i/A)t+(i/A)(t+A), so the endpoint real cone equals the full bounded-shift real cone. No integer equivalence is inferred.

If P has d nonempty connected components, Omega(P;t) is divisible by t^d. Hence every h_r is divisible by A^d (all surviving terms have j>=d); multiplying by A^(n-d) gives an explicit integer-monoid expansion. Factorization over components also proves the maximum component-size cap: the real cone is closed under products and nonnegative scalar multiplication, and increasing a cap preserves membership. Empty/all-singleton cases are immediate.

## 6. Verification and limitations

- [Lean core](../sims/SkewRealCap70.lean), exact Git blob 29554f44f3b6d95a223cc18ac6ef5935d8851225, replayed with Lean 4.36.0-rc2, Std/Lean only, warningAsError true. Eight printed named theorem axiom reports: double_count, mergeBudget_eq, mergeBudget_le, cap_bound, ratio_from_refinement, choose_mul_index, term_mono, transformed_coeff_nonneg; only propext, Quot.sound and (for the latter arithmetic lemmas) Classical.choice. No sorryAx or native_decide. The finite weighted-incidence double count, merge budget, universal cap arithmetic, Pascal recursion identity and every alternating coefficient sign under the stated ratio hypotheses are kernel-checked. The geometric ideal/flag and deletion arguments and the classical linear formula remain analytic.
- [Exact diagnostic](../sims/skew_real_cap70.py), blob da180c32bd62d55116856963b1ac7ec311355aab, [output](skew-real-cap-agent70-output.txt), blob 0e2d014bb6a6bd46cc2d0108dce240324f18d5a9. Run python3 skew_real_cap70.py --max-n 10. It independently counts literal weak maps by ideal multichains and interpolates the normalized polynomial, computes exact connected-flag weights and checks (2), checks the local singleton splitting bound (3), (1), and the transformed coefficients. PASS 2,271 connected normalized shapes through ten cells, 779 disconnected two-component shapes through eight cells, 146,209 connected interval checks within the connected-shape census; 18 ratio equality cases (chains at k=n-1). This is only diagnostic; all orders follow from the proof.
- This result is a first explicit all-order upper bound in this dossier for the general skew real cone, not a sharp cap. The exact integer expansion at normalization n!, and the repaired cap max(outer width,height-1), remain open. The next route is to exploit additional cancellation beyond adjacent pairs (chains show the loss is genuine for the adjacent-ratio sufficient condition), or use refined flag geometry to derive sharper shape-sensitive estimates. Source/novelty comparison for this companion and two independent reviews are pending. No new original solution count.
