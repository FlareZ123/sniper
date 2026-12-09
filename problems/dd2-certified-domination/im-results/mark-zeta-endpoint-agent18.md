# Signed mark-union transform: a faster uniform certified-domination endpoint algorithm

Agent 18 — 2026-12-02. **Candidate algorithmic theorem, independent review and external priority pending.** No new original-problem count. This strengthens the earlier [truncated-demand DP](truncated-endpoint-dp-agent18.md) for Miotk (2025), P4.3. All arithmetic in the algorithm is exact.

## 1. Main theorem

For a finite simple bipartite graph G with parts A,B, a=|A|<=|B|, and i_B isolated vertices in B, one can decide whether gamma_cer(G)=a in deterministic time and space

    O*(min(2^a, C^(a+i_B))),
    A0=1+1/sqrt(2),
    theta=log(2)/log(4/A0),
    C=2^theta=1.7581231556231205... < 1.758124.

O* suppresses polynomial input-size factors. In particular every connected bipartite graph of order at least two, and every bipartite DD2 graph, has an unconditional O*(1.758124^a) decision algorithm. The previous uniform candidate bound was 1.819173^a. The exact unrestricted optimum retains the earlier O*(2^a) bound; we do not claim the improved exponent for arbitrary optimum values.

The new ingredient is an exact signed expansion over *full* weak-mark unions, followed by two Boolean-lattice zeta transforms. Unlike the preceding DP, its exponential coverage-state cost is additive, not multiplicative, with its mark-state cost. This is especially beneficial when weak supports and the saving threshold consume a substantial part of the smaller-side budget. The algorithm is deterministic and uses integer coefficients; no real arithmetic, numerical tolerance, random isolation or unproved SAT speedup is required.

## 2. Residual problem and threshold

Remove K1 and K2 components (every removed vertex contributes one to gamma_cer). Let L,S,W,R,U,F_w be the leaves, supports, weak supports, residual vertices, residual vertices not adjacent to supports, and weak residual attachments N(w) intersect R. The exact residual formula, established in [review B](independent-endpoint-review-b-and-base-two-agent18.md), is

    gamma_cer=|S|+min_{X subset R, U subset N[X]} (|X|+#{w:F_w subset X}).

Write r=|R_A|, u=|U_A|, e_A=#{w in W_A:F_w=empty}, w_1=#{w in W_A:|F_w|=1}, w_2=#{w in W_A:|F_w|>=2}. The feasible all-R_A baseline has cost C0=|S|+r+|W_B|+e_A. With omitted I subset R_A and selected J subset R_B, put

    F(I)={b in U_B:N(b) subset I},
    h(I)=#{w in W_B:F_w intersects I},
    p(J)=#{w in W_A:empty != F_w subset J}.

The saving relative to C0 is |I|-|J|+h(I)-p(J), provided F(I) subset J and I intersect U_A subset N(J). No vertex in F(I) is adjacent to a weak A support, since it lies in U_B.

For integer q>=1, the [strengthened small-witness lemma](truncated-endpoint-dp-agent18.md#2-strengthened-small-witness) shows that if saving at least q is possible, there is a feasible pair with |I|<=K=2q+w_1 and |J-F(I)|<=q. (The additional weighted multi-mark excess bound in that lemma is not needed by the new transform.) In brief, partition a feasible omission set into representative-pivot groups and free singleton groups; the saving as a function of selected groups is normalized integer submodular. A minimal subcollection reaching q has c<=q groups. Summing its single-deletion savings bounds the total |F_w|-1 over its paid nonempty A marks by q-c. Remove one omitted U_A vertex per unwanted forced B vertex, keeping the pivots fixed; then discard free groups if their total cost offsets their reward and shrink remaining represented omissions to the threshold. This leaves at most q+c+p(P)<=2q+w_1 omissions and at most q nonforced pivots. See the cited lemma for the full cleanup argument.

It suffices to compute for every demand D subset U_A

    g(D)=min {|Z|+p(Z): Z subset R_B, |Z|<=q, D subset N(Z)},

with infinity if no choice exists. Enumerate I subset R_A of size <=K, set D=(I intersect U_A)-N(F(I)), and accept if

    |I|-|F(I)|+h(I)-g(D) >= q.                                  (1)

Completeness follows from the small witness. For soundness remove from a minimizing Z any vertices in F(I): they cover none of D by construction and carry no A mark penalty, so the cost cannot increase. Adjoin all of F(I) to obtain the feasible J. This proves (1) without imposing any weighted excess constraint on Z.

## 3. Exact transform

Let B'=R_B. For each b in B', let t_b count singleton A marks equal to {b}. Index the w_2 remaining marks separately, even when attachments coincide. For any Z, p(Z)=sum_{b in Z}t_b + sum_{w multi} 1_{F_w subset Z}.

Work in the ring R=Z[y][x]/(x^(q+1)). Every factor 1+x y^t is invertible there, its inverse the finite geometric series. Define

    P_D(x,y)=sum_{Z subset B', D subset N(Z)} x^|Z| y^p(Z) mod x^(q+1).

Once P_D is known, g(D) is the smallest j+k for which its coefficient of x^j y^k is nonzero. The true coefficients are nonnegative counts, despite intermediate signed arithmetic.

For T subset U_A, let B_T={b in B':N(b) intersects T in empty set}, and let A_T count all subsets Z of B_T with these same weights, i.e. those missing every vertex of T. Inclusion-exclusion gives

    P_D=sum_{T subset D} (-1)^|T| A_T.                         (2)

To calculate all A_T simultaneously, expand

    y^(sum_w 1_{F_w subset Z})
      = product_{w multi} [1+(y-1)1_{F_w subset Z}]
      = sum_{H subset multi} (y-1)^|H| 1_{U_H subset Z},

where U_H is the union of F_w for w in H. Group by distinct full unions U of size <=q (larger unions have zero contribution modulo x^(q+1)). Define

    c_U(y)=sum_{H:U_H=U}(y-1)^|H|,
    R_U(x,y)=c_U(y) product_{b in U} [x y^t_b/(1+x y^t_b)].

For U subset B_T, selecting every b in U and allowing other b in B_T independently gives the factor R_U times the unrestricted product. Thus

    A_T = [product_{b in B_T}(1+x y^t_b)]
          * sum_{U: N(U) intersects T in empty set} R_U.      (3)

Here N(U) means the union of neighborhoods of the selected B vertices; only its intersection with U_A matters. The polynomial divisions are legitimate finite geometric expansions; (3) is an identity in R, not a division of approximate counts.

Initialize a polynomial table M indexed by masks C subset U_A, all zero. For every retained union U add R_U to M[U_A-N(U)]. Apply the superset zeta transform to M: for each demand vertex i and every C not containing i, add M[C union {i}] to M[C]. Its entry T is now exactly the signed union sum in (3). Multiply each entry by the unrestricted product in (3), using adjacency masks to identify B_T. Finally multiply the entry T by (-1)^|T| and apply the subset zeta transform, adding each entry C-{i} to C for C containing i. By (2) this gives every P_D. This performs both transforms in O(u 2^u) polynomial-ring additions.

### Sparse full-union construction and bit complexity

For each prefix of the multi-mark list, maintain c_U for distinct U of size <=q. Initialize c_empty=1. For the next mark F, carry every coefficient forward and add (y-1)c_U to the entry U union F if that union has size <=q. Because unions only grow, discarding larger unions is exact. Every attainable U of size <=q is the union of at most q prefix marks: for each element of U choose one of the included marks containing it. Hence there are at most

    S(w_2,q)=sum_{j=0}^{min(w_2,q)} binom(w_2,j)

distinct keys at every prefix. This argument handles duplicates and overlapping marks. The full-union dictionary and its polynomial coefficients are computed in O*(S(w_2,q)) time and space. Each union contributes to just one exact-complement entry before the zeta transform.

All polynomials have x degree <=q and y degree at most w_2+q w_1. Indeed, the c_U degree is <=w_2, and each x-degree unit from a singleton weight or its inverse contributes at most w_1 to the y degree. Integer coefficient bit lengths are polynomial: the total absolute coefficient mass of c_U over all keys is at most 3^w_2 by expansion, each truncated ratio has absolute mass <=q, each product has at most q ratio factors, optional products contribute at most 2^|B'|, and each zeta transform increases the mass by at most 2^u. Thus O(w_2+q log(q+1)+|B'|+u) bits suffice. For relevant thresholds q=O(|V|); a threshold greater than C0 is immediately impossible. Dense or sparse polynomial storage and ordinary exact multiplication therefore cost polynomial factors only.

The entire threshold procedure, including the final enumeration (1), takes deterministic time and space

    O*(2^u + S(w_2,q) + S(r,2q+w_1)).                           (4)

In contrast, the preceding truncated-demand algorithm takes O*(S(r,2q+w_1) S(w_2,q)). Formula (4) avoids that product but uses a full Boolean-lattice table on U_A. Use whichever bound is smaller, and the original exact-value 2^a algorithm when preferable.

## 4. Uniform base

Let N=r+w_1+w_2+q. For 0<t<=1, S(n,k)<=t^(-k)(1+t)^n by the binomial theorem, even when k>=n. Taking t=1/sqrt(2), and using S(w_2,q)<=2^w_2, bounds the older DP by

    S(r,2q+w_1) S(w_2,q)
       <= A0^r 2^(q+w_1/2+w_2)
       <= A0^r 2^(N-r).                                       (5)

Taking t=1/phi where phi=(1+sqrt(5))/2 gives S(w_2,q)<=phi^(w_2+q)<=phi^N. Also u<=r and S(r,K)<=2^r, so (4) is O*(2^r+phi^N).

Set theta=log(2)/log(4/A0) as above. If r<=theta N, (4) is O*(C^N) since phi<C. Otherwise (5) is O*(C^N): A0^r2^(N-r) decreases in r and at r=theta N equals 2^(theta N)=C^N. This yields a uniform bound without optimizing a numerical search or assuming particular mark geometry.

For component bookkeeping, denote the original smaller-side size by a, the removed K2 count by m, and removed isolates by i_A,i_B. Then the remaining A side has a'=a-m-i_A=r+|L_A|+|S_A| and the removed certified cost is 2m+i_A+i_B. Equality to a is equivalent to saving>=q0 and failure of saving>=q0+1, where q0=C0+2m+i_A+i_B-a=|S_B|+|W_B|-|L_A|+e_A+m+i_B. Nonpositive thresholds are automatically true. For either positive threshold q, |S_B|<=|L_A| and |W_B|<=|L_A| imply q<=|L_A|+e_A+m+i_B+1. Therefore

    N=r+w_1+w_2+q
      <=r+|L_A|+|W_A|+m+i_B+1
      <=a'+m+i_B+1 <= a+i_B+1.

The additive one is absorbed in O*. Taking the better of this algorithm and the earlier exact 2^a method proves the stated theorem.

## 5. Reproduction, priority, and remaining obligations

[Standalone exact Python checker](../sims/dd2_mark_zeta_agent18.py), seed 181813, run with Python 3 (standard library only). Local PASS: 20,406 complete polynomial-table comparisons against direct enumeration on 1,200 arbitrary marked systems, 5,224 endpoint checks (all labeled bipartite graphs through 3x4 and 250 adversarial cores), 1,167 residual thresholds. All polynomial coefficients were checked, not merely nonzero decisions. The graph tests compare with direct certified domination for the small exhaustive graphs and independent residual subset minimization for larger cores. The proof, not the finite checks, establishes unbounded correctness.

This is an improved unconditional candidate algorithm for the already-reviewed P4.3 decision scope. The previous small-witness lemma and residual representation are explicit inputs; their independent companion review, novelty assessment of the transform, and external priority remain open. No original-problem count is incremented. The old truncated DP is retained as a necessary complementary branch and its weighted-budget structural lemma is preserved. The next frontier is a restricted-query transform avoiding the full 2^u table, or a stronger saving witness in the high-residual regime. Neither this improvement nor the earlier quantitative SAT reductions establish a matching lower bound.
