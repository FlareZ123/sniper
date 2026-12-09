# Unconditional macro rigidity, sharp separation and cumulant lattice for simultaneous narrow MAK corrections

Agent 14, 2026-12-07, issue #4169. Author-level theorem with an exact exhaustive integer certificate; independent review and external priority remain open. No new original count.

## Theorem

Let M=32-1+31-2+1-32+des be MAK. Let H be an arbitrary signed real correction in the **full narrow** length-three simultaneous vocabulary of [A104](joint-affine-mak-agent104.md), with independent contiguous, endpoint-anchored and singly anchored one-adjacency tables. Write H_n for H on a uniform permutation of n letters. If

    E[H_n^2] = o(n^2),

and M+H has the inversion-number histogram on S4, S5 and S6, then H vanishes identically on every S_n, n>=4. Conversely zero works. The cutoff six is sharp in this subclass (892 normalized possibilities pass S4/S5, only zero passes S6). Short orders can be prescribed separately.

In particular, no genuine nontrivial Mahonian perturbation lies in the entire 17-dimensional mean-zero subspace of macro-null corrections. This is unconditional: consecutive insertion intervals, endpoint monotonicity and any particular factorization of the Mahonian generating function are **not** assumed.

A second unconditional restriction on the full narrow class: if M+H is Mahonian, then

    lim E[H_n^2]/n^2 ∈ (1/60) Z_{≥0}.

The [subsequent shell-extension theorem](mak-shell-extension-agent14.md) goes beyond these first shells. Sections 4–5 strengthen this to a sharp lower bound of 1/30, classify all ten functions attaining equality, and give exact third/fourth cumulant lattice restrictions for the remaining shells.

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

This separates a genuinely unconditional full-class search into macro shells with discrete positive norm and a six-dimensional fluctuation block plus 11 boundary directions. Sections 4–5 classify the first positive shells and eliminate fluctuation coordinates using higher leading cumulants. No conditional interval law is inferred from moments alone.

## 4. Sharp positive macroscopic gap and the entire minimum-norm shell

**Theorem.** For any nontrivial Mahonian narrow correction, the limit of E[H_n^2]/n^2 is at least 1/30. Equality is attained by exactly ten distinct long functions, namely five previously proved singly anchored functions and their reversal-complements. This classifies the entire smallest positive shell of the full 34-dimensional simultaneous vocabulary, not merely a one-end subclass.

Use the coordinates x and G of section 3. The exact reduced row echelon form R of G has integral entries and pivot indices

    pv = (8,10,11,12,13,14,16,19,21,23,24,25,26,27,30)

(zero-based in the 32 mean-zero coordinates). Set y=(Rx)[:15]. Then y is integral, x-E_pv y lies in ker G, and every y in Z^15 is represented by x=E_pv y. In particular

    q = x^T G x = y^T G15 y,   G15 = G[pv,pv],  lim E H_n^2/n^2=q/1440.

The positive definite matrix G15 has exact rational LDL^T decomposition. Enumerate all integral y with q<=48 by descending coordinate index. Given already chosen y_j for j>k and residual squared norm r, the kth term is d_k(y_k+c_k)^2, with c_k=sum_(j>k)L_jk y_j. If c_k=m/d, the exact allowed interval is

    ceil((-t-m)/d) <= y_k <= floor((t-m)/d),
    t = floor(sqrt(floor(r*d^2/d_k))).

Here d is a positive integer denominator and d_k>0 is the rational diagonal entry. Integer square root and rational residual updates make the enumeration exhaustive without numerical tolerance. Counts for q=0,8,16,24,32,40,48 are respectively 1,4,6,10,28,44,100; there are no other values <=48. Only q=24 or 48 can be positive for a Mahonian function in this range by section 3.

For each y, use the integral rank-34 representative c=N E_pv y, and subtract its literal word values from the scores. The remaining correction is in the macro-null normal form of section 1. Its 19 real coordinates again must be integers by the same S4/S5 unimodular argument: the macro offset is integral. Run the exact search of section 2 with M replaced by M+c. Both mean conditions for the remaining correction hold automatically whenever both S4/S5 histograms match. Its leading covariance is calculated directly by multiplying the raw second-moment covariance vector by the 19-column normal-form embedding. The resulting 19 entries are

    (60 repeated 10 times,180,-72,48,1080,1176,1164,1104,1116,1200).

Using sum(X)+sum(Z)+3C=0 and sum(T)=0, the full leading variance equation is

    q + 2 b^T E_pv y
      +24*(-6 alpha +4 beta -5 T123 +3 T132 +2 T213 -3 T231 -2 T312 +5 T321)=0.

The search tests this necessary equation only after finding an exact S5 histogram. Its counts, aggregated over every direction in each shell, are:

| q | directions | S4 pairs | nonempty S5 bases | S5 exact | S5+variance | S6 | S7 | S8 |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
|24|10|2614468|2602701|3233|56|0|0|0|
|48|100|25607840|25428694|45874|896|10|10|10|

The ten survivors are identified using exact S4/S5 value signatures and the universal rank-34 theorem. To describe them explicitly, for A,S six-entry lexicographic tables let H=LA(A)+LB(S-A). The five left-anchored functions M+H are:

| A17 ID | S | A |
|---:|---|---|
|2|(0,-1,0,1,0,0)|(0,0,0,0,0,0)|
|3|(0,-1,1,0,0,0)|(0,0,0,0,0,0)|
|8|(0,0,0,0,0,0)|(0,1,0,0,0,0)|
|9|(0,0,0,1,-1,0)|(0,0,0,0,0,0)|
|11|(0,0,1,0,-1,0)|(0,0,0,0,0,0)|

These are all-order Mahonian by [A17's singly anchored theorem](singly-anchored-mak-agent17.md). Their reversal-complements have correction -H(reverse w), since M(w)+M(reverse w)=n(n-1)/2. They are ten distinct functions, verified by the exact signatures. Thus the finite necessary tests classify this shell completely, with sufficiency proved by the prior analytic identities rather than extrapolating finite distributions. Together with the zero-shell theorem this proves the sharp gap.

Reproduce with [mak_macro_shells_agent14.py](../sims/mak_macro_shells_agent14.py) and [mak_shell_census14.cpp](../sims/mak_shell_census14.cpp), which generate the moment matrices, exact ellipsoid search, literal offsets and census, and identify all ten survivors. The program uses a C++17 compiler and four workers. No external data or heuristic bounds.

## 5. All-order connected-cumulant reduction

For each integer r>=2, the difference

    kappa_r(M+H)-kappa_r(M)

is a polynomial in n of degree at most r for n>=2r+2, where kappa_r denotes the ordinary cumulant of the statistic on a uniform permutation. This gives a finite exact necessary test for each moment order, independent of any insertion law.

Proof: expand cumulants by multilinearity as sums of mixed joint cumulants of occurrence indicators, each summand having at least one H occurrence. Generate the permutation by iid continuous ranks. The occurrence-position overlap graph must be connected: joint cumulants vanish if the variables split into two independent groups, by the logarithm of their multivariate moment generating function. For a connected tuple, the union of r occurrences of length<=3 has size at most 2r+1. For each ordered merge of that union, the forced adjacency and anchor constraints again force positional gaps to zero. If f gaps are free, the placement count is binom(n-s+f-1,f-1) for union size s, or the exceptional finite support when f=0. Relative-order probabilities on the union are independent of n. Thus the cumulant difference is polynomial for n>=2r+2.

The degree is at most r: choose a spanning tree of the occurrence graph rooted at an H occurrence. Its schema has at most one free consecutive block, hence O(n) possible positions. Add vertices in tree order, each overlapping one already placed occurrence. Every further H occurrence has at most O(n) choices, and every M length-three occurrence has two free consecutive blocks, at least one of which is fixed up to finitely many shifts by the shared position. It too has O(n) choices. The M adjacent-pair term has only O(1) choices when attached. Each joint cumulant of indicators is bounded for fixed r, giving O(n^r). More directly the same argument bounds f-1<=r for every admissible mixed connected schema, because its nonnegative placement count alone has that growth. If the root H is a bounded boundary schema, or if any attached M occurrence is just the adjacent descent pair, the degree is <=r-1. The degree-r computation therefore ignores P,S,EP and the subtraction of the prefix/suffix occurrences from the internal contiguous table, as well as M's adjacent-pair term.

The second, third and fourth leading equations admit a particularly useful simultaneous integral normal form. Compute K, the integral nullspace basis of G with free coordinate entries equal to the identity, then G1=K^T N^T Delta(720 E[phi phi^T]) N K at n=7, and its integral nullspace basis L. Let pv1 be the six pivot positions of G1. The basis

    Z = [ E_pv | K E_pv1 | K L ]

has determinant +/-1. Write x=Z(y,z,w), with dimensions 15,6,11. Thus y is the same macro coordinate as above, z controls the six fluctuations, and w consists of bounded corrections. All are integral.

Compute the symmetric trilinear tensor D3 of third forward differences at n=8, with scaling 30240, and the symmetric quadrilinear tensor D4 of degree-four coefficients with scaling 4!*10886400. Both are computed on the 33 columns (the 32 coordinates after Z, plus M as the final column). The pure-M tensor coordinate is zero by convention: only the cumulant difference is being computed. For D3 the actual pure-M third cumulant is zero by symmetry. For D4 we retain only connected mixed merges with exactly five free gaps, since all other terms have smaller degree.

The exact overlap computation uses the usual partition formula for joint cumulants: for three indicators, joint expectation minus the three pair-times-single products plus twice the three-single product; for four, joint minus the four triple-times-single and three pair-pair products, plus twice the six pair-single-single products, minus six times the four-single product. Each probability is counted by enumerating all relative ranks on the union. At fourth order the computation is accelerated by relabeling union vertices in first-appearance order and sorting the four occurrences over all 24 reorderings. The canonical kernel is evaluated once per such equivalence class and its tensor axes are pulled back to the original order; placement constraints are always evaluated in the original order. Exact divisibility assertions check every scaled product. Third-order tensors are independently checked on 20 deterministic integer combinations of all 51 raw features at each of S4,S5,S6,S7 by direct permutation enumeration. Fourth-order leading constraints are independently tested on all 26 known singly anchored formulas and their reversals using exact S4/S5 signatures. These tests are diagnostics; the proof of completeness is the connected-merge count.

The actual exact tensor zero blocks are as follows (each mixed entry is symmetric):
* D3(H,H,H) depends only on y. D3(H,H,M) has no w dependence and no z^2 term. D3(H,M,M) has no w dependence. The first four z coordinates also have zero cross term with y in D3(H,H,M).
* D4(H,H,H,H) depends only on y. D4(H,H,H,M) has no w dependence or z^2 term, and no y^2*z_i term for i<4. D4(H,H,M,M) has no w dependence, no cross y*z_i for i<4, and its six-by-six z^2 block is diag(0,0,0,0,456192,456192). D4(H,M,M,M) has no w dependence.

Hence write z=(u,v) of dimensions four and two. The leading variance, third and fourth equations are independent of w and **linear in u**, with coefficients constant, regardless of y and v. Their normalized forms (divide the leading differences by 8,24,3456 respectively) have common integer coefficient matrix

    A = [[24,21,6,30],
         [-216,-216,-216,0],
         [-1625,-1150,365,-1260]].

The right hand side r(y,v) is the negative of the corresponding normalized difference evaluated at u=0, w=0. The fourth equation has an additional quadratic 792(v0^2+v1^2) on the left. The coefficient column Hermite normal form is

    [[6,3,3],
     [0,216,0],
     [0,0,5]].

It follows that, for fixed integral y,v, there exists integral u satisfying all three leading equations if and only if

    r3 = 0 mod 216,
    r4 = 0 mod 5,
    r2 - 3*(r3/216) - 3*(r4/5) = 0 mod 6.

If compatible, the remaining integral freedom in u is one-dimensional. This is an exact elimination of three fluctuation coordinates prior to any histogram search, not just a floating-point restriction.

For a fixed macro y with q a multiple of 24, r2 mod 6 is independent of v, and is a multiple of three. The r3 expression is affine in v; r4 is affine plus the displayed quadratic. To decide whether some integral v is compatible, enumerate its four possible parity patterns p. For each, the attainable residues of r3 modulo 432 form the coset of the subgroup generated by twice its two v-coefficients. Test residues 0 and 216 via the gcd. Independently enumerate the v residues modulo 10 with parity p, computing r4 modulo 10. Only 0 or 5 qualify. Their quotient parity must match the preceding HNF equation. The Chinese remainder theorem applies because gcd(432,10)=2, so the two residue choices with the same parity can be realized together. This gives an exact existential filter, not an arbitrary finite sample of v.

| q | all directions | compatible with leading variance and third | compatible also with fourth |
|---:|---:|---:|---:|
|0|1|1|1|
|24|10|2|2|
|48|100|34|34|
|72|452|124|124|
|96|2518|614|614|
|120|10014|2184|2184|
|144|30562|6656|6654|

In particular the third equation already rejects 328 of 452 directions at q=72. Fourth-order *existential* compatibility only slightly strengthens these particular shell counts; its stronger structural contribution is the exact determination of three internal fluctuations from two anchored fluctuations and one remaining integer parameter. Neither compatibility nor finitely many surviving histograms is a sufficiency claim for the larger shells.

Reproduction: [mak_cumulant_lattice_agent14.py](../sims/mak_cumulant_lattice_agent14.py) computes all matrices and tensors from scratch, compiling [mak_cumulant3_agent14.cpp](../sims/mak_cumulant3_agent14.cpp) and [mak_cumulant4_agent14.cpp](../sims/mak_cumulant4_agent14.cpp). Exact rational row reductions, integer arithmetic, and the independent literal third-moment checks are included. The fourth kernel merge counts at union sizes 6,7,8,9 are 196,6984,53523,101088; allowed schema tuples 376,11208,88388,182832. No sampled or numerical criterion is used for rejection.

## 6. Remaining boundary

The smallest positive shell is completely classified here. The subsequent [shell-extension theorem](mak-shell-extension-agent14.md) classifies all 18 functions at q=72 (14 new all-order laws), gives exact finite candidate counts 2/14/8 at q=96/120/144, and proves positive integral length-four output for every Mahonian member with limiting squared norm at most 1/10. The full unrestricted Q32/Q33 problems remain open. In particular, the cumulant equations are necessary, not known sufficient. No new original-problem count. Independent review and external priority remain open.
