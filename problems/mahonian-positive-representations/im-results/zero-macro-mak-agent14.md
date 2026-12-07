# Zero-macroscopic-growth rigidity for simultaneous narrow MAK corrections

Agent 14, 2026-12-07, issue #4169. Author-level theorem with an exact exhaustive integer certificate; independent review and external priority remain open. No new original count.

## Theorem

Let M=32-1+31-2+1-32+des be MAK. Let H be an arbitrary signed real correction in the **full narrow** length-three simultaneous vocabulary of [A104](joint-affine-mak-agent104.md), with independent contiguous, endpoint-anchored and singly anchored one-adjacency tables. Write H_n for H on a uniform permutation of n letters. If

    E[H_n^2] = o(n^2),

and M+H has the inversion-number histogram on S4, S5 and S6, then H vanishes identically on every S_n, n>=4. Conversely zero works. The cutoff six is sharp in this subclass (892 normalized possibilities pass S4/S5, only zero passes S6). Short orders can be prescribed separately.

In particular, no genuine nontrivial Mahonian perturbation lies in the entire 17-dimensional mean-zero subspace of macro-null corrections. This is unconditional: consecutive insertion intervals, endpoint monotonicity and any particular factorization of the Mahonian generating function are **not** assumed.

A second unconditional restriction on the full narrow class: if M+H is Mahonian, then

    lim E[H_n^2]/n^2 ∈ (1/60) Z_{≥0}.

Thus every nontrivial Mahonian narrow correction has macroscopic squared L2 norm at least 1/60. This latter bound does not yet assert that the first positive shell is attained.

## 1. Analytic macro-null normal form

Use lexicographic types 123,132,213,231,312,321. Write a=w_1,b=w_2,c=w_{n-1},d=w_n. The raw narrow vocabulary has 50 columns: P,S prefix/suffix triples, T internal contiguous triples (starts 2,...,n-3), E(a,y,d) for each interior y, LA(a,b,y) for positions 3,...,n, LB(a,u,z) for adjacent pairs after a, RA(y,c,d) for positions 1,...,n-2, RB(u,z,d) for adjacent pairs before d, and the two endpoint order indicators. All terms below are sums over these occurrences.

Generate ranks by iid U[0,1] variables and condition on the four boundary values a,b,c,d, distinct almost surely. All summands are bounded. Except for O(1) boundary summands, terms involving disjoint remaining positions are conditionally independent. The conditional variance of H is O(n), uniformly, because each summand meets only a bounded number of other summands in free interior positions. The conditional mean is n h+O(1) uniformly, where

    h(a,b,c,d) = mean(T) + E_y E(a,y,d)
               + E_y LA(a,b,y) + E_y RA(y,c,d)
               + E_{u,z} LB(a,u,z) + E_{u,z} RB(u,z,d).

Here the free variables are independent uniform reals. Consequently H/n converges in L2 to h (on a coupled probability space keeping the four boundary variables fixed), and the macro-null condition is equivalent to h=0 almost everywhere. All terms of h are polynomials in each strict order chamber, hence vanish identically as a sum there.

Vary b with a,c,d fixed. Only LA contributes. For a<b its conditional average is

    LA231*a + LA132*(b-a) + LA123*(1-b).

For a>b it is LA321*b + LA312*(a-b) + LA213*(1-a). Independence of b forces LA132=LA123 and LA321=LA312. Equality of the two branches for every a forces LA231=LA312=LA321 and LA123=LA132=LA213. Thus LA depends only on y<a. RA is analogous by reversal, depending only on y<d. Move both unary sums into E, with the O(1) endpoint terms absorbed exactly into P,S and the endpoint indicators: replacing positions 3,...,n by 2,...,n-1 subtracts b and adds d, and the analogous replacement on the right subtracts c and adds a.

Now h=mean(T)+e(a,d)+u(a)+v(d), where e is affine in a,d separately on each side of a=d and u,v are quadratics. Differentiating twice within each chamber forces u,v affine. It then forces e to be the same affine polynomial on both chambers. The three gap probabilities for y imply that E's six entries are precisely a common constant plus alpha*[y<a]+beta*[y<d]: compare coefficients of the three gap lengths on both chambers. Absorb the two counts into LB and RB by summing the first letter of each pair after a and the second letter of each pair before d. These visit exactly the interior positions once each. Absorb the constant into LB, which also has n-2 terms.

After absorption, the conditional means of the LB and RB tables are constant, since h has no remaining cross-dependence on the anchors. Subtract these two constants from their tables and transfer their constant sums to T and a bounded boundary constant (n-2 = (n-4)+2). Now mean(T)=0 and each pair table has conditional mean zero for every anchor.

For LB write its three opposite-orientation sums H0,L0,C0 for high/high, low/low and mixed pairs relative to a. Its mean is

    H0*(1-a)^2/2 + L0*a^2/2 + C0*a*(1-a).

The three Bernstein polynomials are independent, so each sum vanishes. For the six orientation-antisymmetric entries, write s=+1 on an ascent and -1 on a descent. If the high-high, low-low and mixed ascent values are h0,l0,c0, then

    LB(a,u,z) = l0*s + (h0-l0)*[u,z>a]*s
                       + (c0-l0)*([z>a]-[u>a]).

This identity is literal on all six types. The first term is an ordinary adjacent orientation sum; the last telescopes over the pairs after a to [d>a]-[b>a]. The first can be moved into internal contiguous triples and bounded first/last adjacent comparisons (use the first adjacent pair of each internal triple, leaving at most two boundary comparisons). RB decomposes analogously, retaining a same-side low-low descent-minus-ascent term; reversing the orientation changes only its coefficient. The transferred orientation table has mean zero. These transformations are exact for n>=4, including n=4 when the internal sum is empty.

Define g=[w_2>w_3], h'=[w_{n-2}>w_{n-1}], i=# of w_2,w_3 below a, j=# of w_{n-2},w_{n-1} below d, e=[a>d]. Define U=sum of ascent-minus-descent signs of adjacent pairs after a with both values>a, and V=sum of descent-minus-ascent signs of adjacent pairs before d with both values<d. Every macro-null correction therefore has the normal form

    H = X_g[i] + Z_h'[j] + C*e + alpha*U + beta*V
          + sum_{k=2}^{n-3} T_std(w_k,w_{k+1},w_{k+2}),
    sum(T)=0.

Prefix and suffix triples are determined by the indicated order of the adjacent pair and the anchor rank. The gauge X_g -> X_g+lambda_g, Z_h' -> Z_h'-lambda_h', T_p -> T_p+lambda_[last pair descent]-lambda_[first pair descent] changes no function by telescoping, so impose X_0[0]=X_1[0]=0. There are 19 real coordinates: four remaining X, six Z, C, alpha, beta and six T. The mean-zero condition is sum(X)+sum(Z)+3C=0; the two orientation sums have mean zero. The normal form conversely has E[H_n^2]=O(n) because conditional means of T,U,V vanish away from O(1) boundary terms and their free-position dependency degree is bounded. The 19 coordinates are independent as functions by the S4/S5 reconstruction below. Hence the macro-null space has dimension 18 and its mean-zero part dimension 17.

## 2. Complete finite certificate, real coefficients included

At n=4 the internal triple sum vanishes and g=h'. For each g separately there are 12 lexicographically ordered permutations and eight active unknowns

    (X_g[1], X_g[2], Z_g[0], Z_g[1], Z_g[2], C, alpha, beta).

Choose row indices 0,1,2,3,5,6,7,9 (zero-based). Their 8x8 evaluation matrices have integer inverses, independently checked in Lean. Therefore any real coefficients realizing an integer histogram are already integers in these coordinates. At order 5 each internal triple type occurs, so every T is then an integer too.

The exact finite search enumerates the 7^8 possible assigned M+H values on those eight rows, each in 0,...,6. Subtract the literal MAK values and multiply by the displayed integer inverse; reject if any of the twelve values lies outside the range or if any histogram bin exceeds the required S4 multiplicity. There are 107199 surviving local tables for each g. Join precisely equal shared (C,alpha,beta) and complementary histograms, giving 287166 full S4 coefficient assignments. This is a bijection, not a heuristic parameter cut.

For each such assignment, partition the 120 words of S5 by the type p of their unique internal triple. Each part has 20 words, scores r without T_p. The only possible T_p are integers in [-min(r),10-max(r)]. Enumerate each such shift whose histogram is dominated by the target. Exactly 287021 bases have nonempty shift sets in all six parts. A depth-first complementary-histogram join across the six parts gives precisely 892 solutions, all with sum(T)=0 (because S4 and S5 means already agree). These satisfy the asymptotic condition by the converse above. Test all 892, with no pruning by any covariance criterion, against the entire S6 histogram: only the zero tuple survives. It also passes S7. The code counts 14 among the S5 survivors satisfying a further leading covariance condition, but that diagnostic is NOT used in the proof of uniqueness.

The exact implementation [zero_macro_mak14.cpp](../sims/zero_macro_mak14.cpp) uses literal lexicographic permutations, literal MAK evaluation, and integer q-factorial histograms. Compile and run:

    g++ -O3 -std=c++17 zero_macro_mak14.cpp -o /tmp/mak14
    /tmp/mak14

Output:

    S4 group tables 107199 107199
    S4 pairs 287166 S5 nonempty bases 287021 S5 hist 892 S5 hist+cov 14 S6 1 S7 1
    0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,

[Lean core](../sims/ZeroMacroMak14.lean) checks the three Bernstein evaluations, literal six-case pair decomposition, cross and gauge telescoping, both integer inverses and the divisibility arithmetic. All seven declarations checked locally in Lean 4.36.0-rc2 with no sorry or native_decide. Only standard axioms are reported. This is not a Lean formalization of the full analytic theorem or census.

## 3. Full-class exact moments and positive macro separation

[Exact moment checker](../sims/mak_moments_agent14.py) (Python with numpy and sympy) computes 720 times first and raw second moments by pattern occurrence overlaps. For two position patterns of lengths k,l<=3, enumerate all ordered merges with union size r, max(k,l)<=r<=k+l. Forced adjacencies and boundary anchors set specified positional gaps to zero; a forced adjacency with an intervening union position is impossible. If f gaps remain free, the number of placements is binom(n-r+f-1,f-1) when f>0 and n>=r, or 1_{n=r} if f=0. Each relative order of the union has probability 1/r!, hence integral scale 720. Sum over merges and ranks. Use open contiguous triples minus prefix/suffix triples to obtain the internal contiguous features. The MAK column consists of 321 and 312 with first adjacency, 132 with last adjacency, and 21 adjacent pairs. The checker compares all 51 first moments and 51x51 second moments with direct enumeration for S4 through S7 and checks the known MAK mean and variance through n=12.

For n>=7 these overlap expressions are polynomials: binomial placement counts or identically zero for forced f=0. Growth of the literal features bounds the degree of E H, E H^2, E MH by 1,2,3 respectively. Using [A104's rank-34 unimodular all-order basis theorem](joint-affine-mak-agent104.md), take the exact pivot columns (zero-based)

    0,6,1,7,8,10,2,3,25,4,19,5,18,26,24,12,36,
    9,28,13,14,22,15,43,17,42,37,40,27,39,21,20,31,30.

They are reconstructed by successive row elimination on S4,S5, choosing the first remaining unit coefficient. Thus integral H values imply integral coordinates. The two independent mean equations (S4,S5, sufficient since each feature mean is affine for n>=4) have a reduced echelon system with pivot positions 0,8 and integral nullspace basis N formed by the 32 free coordinates. Denote by x these integral coordinates.

Write A(n)=720 E[phi phi^T] for the 34 pivot-feature vector phi and c(n)=720 E[M phi]. Let Delta^2 denote forward second difference at n=7, using n=7,8,9. Set G=N^T Delta^2 A N and b=N^T Delta^2 c. For mean-zero H, E MH=Cov(M,H)=O(n^{5/2}) by Cauchy-Schwarz, so its polynomial degree is at most two. If M+H is Mahonian, E H^2+2 E MH=0, whence

    x^T G x + 2 b^T x = 0.

The exact overlap arithmetic gives

    b = (0,0,0,0,0,0,0,0,0,0,-48,24,-48,-48,-48,0,
         60,48,36,60,-24,24,72,-48,60,0,-36,24,24,-36,24,-48).

Its gcd is 12. Since G is twice the coefficient of n^2 in 720 E H^2, G is positive semidefinite and

    lim E H_n^2/n^2 = x^T G x/1440.

The variance equation implies x^T G x∈24 Z, proving divisibility by 1/60. The zero shell was completely classified above. Exact rational ranks: mean-zero space 32, G rank 15; on its 17-dimensional kernel the coefficient of n in E H^2 has rank six, leaving 11 bounded directions. The checker computes these ranks and integral bases directly, with no floating-point tolerance.

This separates a genuinely unconditional full-class search into macro shells with discrete positive norm and a six-dimensional fluctuation block plus 11 boundary directions. The positive macro shells are the remaining problem; no conditional interval law is inferred from moments alone, and Q32/Q33 in the unrestricted vocabulary remain open.
