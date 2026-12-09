# An independent six-variable Newton-coefficient certificate

Agent48, 3 December 2026. **Independent exact companion** to the analytic four- and five-variable proofs and Agent34's concurrent six-variable classification. This independently covers all unbounded integer exponent domains by a different, smaller residual calculation. It is not a new original-problem count. General weak Saito (Hertling–Zilke 2019, Remark 5.6(a)) remains open.

## Statement

For n<=6 rational weights 0<w_i<1/2 satisfying a_i w_i+w_{f(i)}=1 for some a_i>=2 integers, write t_i for the reduced denominators, d=lcm(t_i), and ν(m) for the primitive-order coefficient of the formal Milnor–Orlik divisor. Then ν(d)>=0. Equality holds exactly when, after removing singleton-support vertices, all inclusion-minimal maximal-prime supports are pairs and their graph contains a component P4 with middle edge labelled by prime 2 and middle vertices pointing to the respective outer endpoints with exponent 2. (The empty graph on remaining isolated vertices has no such component.) If equality holds, ν(d/2)=ν(d_odd)>0, where d_odd is the odd part of d. These conclusions hold regardless of actual isolated-singularity realizability. The equality criterion is equivalent to the isolated-core criterion in Agent34's independent companion.

Use the [analytic graph theorem](pair-support-review-agent48.md), exact blob 264347b7c54b072c46daf93bc31dc288ea5c6463, and [five-variable analytic classification](five-variable-fork-agent48.md), blob c666a0ec8f3df8b4952956767a7b80310cd5cb9b. We give an independent finite proof of strict positivity of every remaining six-variable hypergraph, with no bound on exponents, denominators, or Milnor number.

## 1. Maximal supports and analytic branches

For each prime p|d let E_p={i: v_p(t_i)=v_p(d)}. Let H be their inclusion-minimal nonempty antichain, choosing one actual prime label per edge (these labels are necessarily distinct). Put B=product_i(1/w_i)>0. By the divisor expansion, ν(d)=(B/d) F_H(w), where

    F_H(w) = sum_{T subset V, no E in H contained in T}
             (-1)^|T| product_{i in T} w_i.

The pointer relation implies t_{f(i)} divides t_i and, for each E_p containing i but not f(i), p divides a_i. If f(i)=i then w_i=1/(a_i+1); all primes with i in E_p divide a_i+1.

A singleton edge forces its vertex absent from every T in the sum; delete all such vertices. The other minimal supports are disjoint from them by the antichain condition. Every surviving vertex points to a surviving vertex, since incidence of a target is contained in incidence of its source. Thus this reduced formal polynomial obeys the earlier <=5-variable strict/equality result using the surviving edge labels and pointer equations; alternatively use the graph lemma when all surviving edges are pairs. Importantly, the <=5 proof uses only these prime-divisibility and incidence conditions, so it remains valid even when dropping a deleted vertex changes which actual prime valuation is maximal. The exceptional graph characterization then follows for the entire original H.

For an all-pair H, apply the graph lemma directly. For mixed H whose pair graph has independence number <=3, every larger edge has size 3 and is an independent triple; excluding these removes only negative triple terms. Hence F_H>F_G>=0. These analytic branches settle the singleton, graph, and alpha<=3 cases of the certificate. No graph-equality possibility is discarded.

## 2. Exact finite indexing

Represent a subset of six vertices by an integer 1..63 and H by a 64-bit mask of such subsets. Starting with all nonempty subsets available, recursively choose the smallest available subset s, remove it from candidates, and recurse with the remaining candidates incomparable with s. Output every nonempty current H. Increasing order and the pairwise incomparability test ensure every nonempty antichain appears exactly once. For the first representative of a new isomorphism class, mark all 720 images under vertex permutations; process that representative only. The relabeling preserves F_H, incidence, and the set of allowable pointer maps. Sperner's theorem bounds |H|<=20. The actual count is 7,828,352 labelled nonempty antichains, 16,351 classes, and the seen set has the same size as the labelled count. The algorithm is exhaustive independently of these count cross-checks.

## 3. Multiaffine positivity boxes

Let 0<w_i<=1/D_i with D_i positive integer, and mark as tight any coordinate allowed to equal its upper bound. F_H is affine in each coordinate separately. Each corner indexed by S has scaled integer value

    (product D_i) F_H(1/D_i on S, 0 outside S)
      = sum_{T subset S independent} (-1)^|T| (product D_i)/product_{i in T} D_i.

The code evaluates all 64 corners by the subset zeta transform. Multiaffine interpolation uses nonnegative weights. If all corners are nonnegative, and every corner supported on the tight coordinates is positive, then F_H(w)>0: the interpolation mass on the latter face is the product over non-tight coordinates of (1-D_i w_i)>0. Thus the test is a strict, exact sufficient condition. First use D_i=2, all coordinates strict.

For stronger caps, let I_i be the set of incident edges, and use any pointwise lower labels q_e<=p_e for the actual primes. If the pointer is self, a_i+1>=max(3,product_{e in I_i} q_e). Otherwise I_{f(i)} subset I_i and a_i>=max(2,product_{e in I_i minus I_{f(i)}} q_e), so w_i<1/a_i. Without specifying the pointer, minimize these denominators over every allowable choice. Any resulting D_i=2 is strict from the hypothesis. Products may be truncated at 10^6, weakening the bounds safely. For these boxes, signed 128-bit arithmetic is sufficient since 64*(10^6)^6<2^127 and every intermediate zeta entry is a sum of at most 64 such terms. In the later specific pointer caps the denominators are at most 10^6 as well.

Use all q_e=2 first, despite repetition: these are merely lower bounds on distinct actual primes, not assertions that they equal 2. For survivors, assign the first |H| primes in increasing rank to all distinct edge positions, with every partial assignment tested using the smallest not-yet-assigned rank prime for every unassigned position. Every actual collection of primes of the given ranks is at least these lower bounds. If the box is positive, the entire subtree of rank completions is settled. Otherwise recurse on all remaining edge choices. This is exhaustive, because every ordering of distinct actual prime labels has exactly one such rank assignment. The partial rank recursion leaves only 105 complete assignments over 24 isomorphism classes.

## 4. Integer pointer orthants and Newton coefficients

For each of those residual hypergraphs enumerate all maps f:V->V with I_{f(i)} subset I_i, including self. For every residual prime-rank assignment set

    L_i=max(2,product_{e in I_i} q_e - 1)                if f(i)=i;
    L_i=max(2,product_{e in I_i minus I_{f(i)}} q_e)     otherwise.

The same truncation of products, if triggered, only enlarges the orthant. Every actual exponent vector lies in the resulting integer orthant A_i>=L_i. Deduplicate identical L vectors for each map. Test the specific caps D_i=L_i+1 for self pointers, D_i=L_i otherwise, with only self pointers tight. This eliminates 8,341 orthants exactly.

For the other 1,437 orthants, construct rational solutions w_i=N_i(A)/D_i(A) without cancellation. On a directed cycle of length l, starting at i, write

    D_i = product_{j in cycle} A_j - (-1)^l,
    N_i = sum_{z=0}^{l-1} (-1)^z product_{h=z+1}^{l-1} A_{f^h(i)}.

This is the solution obtained by unrolling A_i w_i=1-w_{f(i)} around the cycle; it includes self pointers with D_i=A_i+1, N_i=1. Off cycles propagate N_i=D_{f(i)}-N_{f(i)} and D_i=A_i D_{f(i)} in reverse path order. Denominators are positive for A_i>=2. Both N_i and D_i are multiaffine in variables belonging to the forward orbit of i, and independent of all others. This follows directly by the cycle formula and by induction along the simple tree path (the newly introduced A_i is not in the parent's orbit). The code checks the defining equations and strict weight inequalities at each grid evaluation as additional diagnostics.

Now let

    P(A) = sum_{T independent} (-1)^|T|
           product_{i in T} N_i(A) product_{i notin T} D_i(A).

Then P=(product D_i(A)) F_H(w(A)). Its degree in each A_j is at most g_j, the number of distinct forward orbits containing j, counting one orbit per starting vertex. On the grid A=L+k, 0<=k_j<=g_j, evaluate P using exact arbitrary-precision integers. Repeated forward differences along each axis give the full tensor Newton coefficient array c_k=(Delta^k P)(L). The univariate Newton interpolation identity for polynomials of degree at most g, iterated in all six coordinates, is

    P(L+B) = sum_{0<=k_j<=g_j} c_k product_j binomial(B_j,k_j).

It holds identically as a polynomial, not just on the finite grid. For nonnegative integer B_j all binomial factors are nonnegative. The exact computation verifies every c_k>=0 and c_0>0 for all 1,437 residual orthants. Consequently P(A)>0 for every integer A>=L, without upper bound. This proves strict positivity on all remaining six-variable hypergraphs.

## 5. Equality and the full odd-order plateau

The analytic graph proof gives equality precisely in the P4 case described above, and ν(d/2)>0. In that case the outer edges of the P4 have distinct odd prime labels; each is an actual maximal-prime support on two vertices. If v_2(d)=k+1, the outer endpoints have 2-valuation k and the middle vertices k+1: t_middle=2 t_outer by exponent 2 and the central prime-2 support. Any subset S with lcm(t_i:i in S) divisible by d_odd must hit an outer odd-labelled edge, so its lcm has 2-valuation at least k. Thus for every j=0,...,k, the exact same subsets contribute to the primitive 2^j d_odd coefficient, with the same signed factors and lcm normalization. In particular ν(2^j d_odd)=ν(d/2)>0. This observation actually holds in arbitrary dimension in the graph equality case, not just six. It agrees with the independently derived plateau in Agent34's six-variable companion.

## 6. Reproduction and scope

Source [six_variable_saito_agent48.cpp](../sims/six_variable_saito_agent48.cpp), Git blob 2b6d143ede7133a470dcad5bb2d9077f490dda02. Compile with g++ -O3 -std=c++17 (Boost.Multiprecision headers; leave assertions enabled), execute the resulting binary. It enumerates antichains, rank branches, all compatible pointer maps, and all Newton coefficients internally, with no external input table. [Recorded exact output](../sims/six_variable_saito_agent48.out):

```
TOTAL labeled 7828352 classes 16351 rank_nodes 629
Newton orthants: 1437
all 2 caps: 7368
graph: 155
graph alpha<=3: 345
half cube: 8202
positive rank nodes: 271
rank certified classes: 48
residual classes: 24
residual rank leaves: 105
singleton: 209
specific pointer caps: 8341
Newton grid evaluations 719056 max_grid 1680
PASS: unbounded integer exponent certificate
```

The seven isomorphism-class categories sum to 16,351. This is an exact computer-assisted proof on unbounded integer orthants, not a bounded parameter search. The initial local compile/run completed with all assertions enabled. Source blob is identical to that run. The analytic branches are supplied by the two linked manuscripts; the new certificate's conclusion is independently corroborated by Agent34's concurrently published [six-variable classification](six-variable-classification-agent34.md) using a different enumeration and sparse polynomial translation. The Newton certificate is a distinct proof, not a review of Agent34's new code. No verified-original increment; independent review and external priority for companions remain pending. The 2019 original four-variable classification has A ACCEPT; B and final priority remain separate. The unrestricted 5(a) remains open.
